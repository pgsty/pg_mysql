#!/usr/bin/env python3
# Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
"""MySQL UPDATE regressions. Run on a disposable instance using PG* and MYSQL_*."""
from concurrent.futures import ThreadPoolExecutor
from decimal import Decimal
import os
import struct
import time
import uuid

import psycopg2
import pymysql
from pymysql.constants import CLIENT

from tier1_optimizations import RawStmtClient


def connect(schema, found=False):
    return pymysql.connect(host=os.getenv('MYSQL_HOST', '127.0.0.1'),
                           port=int(os.getenv('MYSQL_PORT', '3306')),
                           user=os.getenv('MYSQL_USER', 'dbuser_mysql'),
                           password=os.getenv('MYSQL_PASSWORD', ''),
                           database=schema, autocommit=True, read_timeout=15,
                           client_flag=CLIENT.MULTI_STATEMENTS | (CLIENT.FOUND_ROWS if found else 0))


def one(cur, sql):
    cur.execute(sql)
    return cur.fetchone()


def update(cur, sql, expected):
    actual = cur.execute(sql)
    assert cur.description is None and actual == expected, (sql, actual, expected, cur.description)
    assert one(cur, 'SELECT ROW_COUNT()') == (expected,), sql


def rejected(cur, sql, errno=1235):
    try:
        cur.execute(sql)
    except pymysql.MySQLError as exc:
        assert exc.args[0] == errno, (sql, exc)
        return
    raise AssertionError(sql)


def assignments(cur):
    # covers: SPEC-057/AC-1, SPEC-057/AC-2
    cur.execute('CREATE TABLE inv(id INT PRIMARY KEY, b INT, a INT DEFAULT 7, z INT, '
                'n DECIMAL(6,1), d DECIMAL(8,3))')
    cur.execute('INSERT INTO inv VALUES(1,9,3,0,1,0)')
    update(cur, 'UPDATE inv AS t SET a=t.a+10,b=t.a,z=a+b', 1)
    assert one(cur, 'SELECT a,b,z FROM inv') == (13, 13, 26)
    update(cur, 'UPDATE inv SET b=a+1,a=b,z=b+a', 1)
    assert one(cur, 'SELECT a,b,z FROM inv') == (14, 14, 28)
    update(cur, 'UPDATE inv SET a=DEFAULT,b=a,n=n+0.256,d=n', 1)
    assert one(cur, 'SELECT a,b,n,d FROM inv') == (7, 7, Decimal('1.3'), Decimal('1.300'))
    update(cur, 'UPDATE inv SET a=b+1,b=(SELECT x.a FROM (SELECT 88 AS a) x)', 1)
    assert one(cur, 'SELECT a,b FROM inv') == (8, 88)
    update(cur, 'UPDATE inv SET a=b,b=a', 1)
    assert one(cur, 'SELECT a,b FROM inv') == (88, 88)
    update(cur, 'INSERT INTO inv(id,a) VALUES (1,9) ON DUPLICATE KEY UPDATE '
                'a=a+VALUES(a),b=a,z=VALUES(a)', 2)
    assert one(cur, 'SELECT a,b,z FROM inv') == (97, 97, 9)
    rejected(cur, 'UPDATE inv SET a=a+10,b=(SELECT a)')
    rejected(cur, 'UPDATE inv SET a=FLOOR(RAND()*0)+3,b=a')
    rejected(cur, 'INSERT INTO inv(id) VALUES(1) ON DUPLICATE KEY UPDATE a=FLOOR(RAND()*0)+3,b=a')
    rejected(cur, 'UPDATE inv SET a=a+1,a=a+1,b=a', 1064)
    assert one(cur, 'SELECT a,b,z FROM inv') == (97, 97, 9)
    cur.execute('CREATE TABLE chain(' + ','.join('c%d INT' % i for i in range(10)) + ')')
    cur.execute('INSERT INTO chain(c0) VALUES(1)')
    rejected(cur, 'UPDATE chain SET c0=2,' +
             ','.join(f'c{i}=c{i-1}+c{i-1}' for i in range(1, 10)))
    assert one(cur, 'SELECT c0,c1 FROM chain') == (1, None)
    print('PASS SET order, coercion, input row, subquery scope and copy limits')


def accounting(db, cur, pg, found):
    # covers: SPEC-057/AC-3, SPEC-057/AC-4
    same = int(found)
    cur.execute('TRUNCATE t')
    cur.execute("INSERT INTO t(id,a,b,s) VALUES(1,100,100,'Abc'),(2,110,110,'Def'),(3,NULL,NULL,NULL)")
    update(cur, 'UPDATE t SET a=a+10,b=a WHERE id=1', 1)
    assert one(cur, 'SELECT a,b FROM t WHERE id=1') == (110, 110)
    update(cur, 'UPDATE t SET a=110 WHERE id=1', same)
    update(cur, 'UPDATE t SET a=NULL WHERE id=3', same)
    update(cur, 'UPDATE t SET a=110 ORDER BY id LIMIT 1', same)
    assert one(cur, 'SELECT a FROM t WHERE id=3') == (None,)
    update(cur, 'UPDATE t SET a=110', 3 if found else 1)
    update(cur, 'UPDATE t SET a=a WHERE id=4', 0)
    update(cur, "UPDATE t SET s='abc' WHERE id=1", 1)
    update(cur, "UPDATE t SET s='abc' WHERE id=1", same)
    cur.execute('START TRANSACTION')
    update(cur, 'UPDATE t SET a=1 WHERE id=1', 1)
    rejected(cur, 'UPDATE t SET id=2 WHERE id=1', 1062)
    update(cur, 'UPDATE t SET a=1 WHERE id=1', same)
    cur.execute('ROLLBACK')
    assert one(cur, 'SELECT a FROM t WHERE id=1') == (110,)
    cur.execute('UPDATE t SET a=a; SELECT ROW_COUNT(); UPDATE t SET a=4 WHERE id=1; SELECT ROW_COUNT()')
    for index, expected in enumerate((3 * same, 3 * same, 1, 1)):
        if index:
            assert cur.nextset()
        if index % 2:
            assert cur.fetchone() == (expected,)
        else:
            assert cur.description is None and cur.rowcount == expected
    assert not cur.nextset()
    cur.execute("PREPARE p FROM 'UPDATE t SET a=5,b=a WHERE id=1'")
    update(cur, 'EXECUTE p', 1)
    update(cur, 'EXECUTE p', same)
    cur.execute('DEALLOCATE PREPARE p')
    assert one(cur, 'SELECT a,b FROM t WHERE id=1') == (5, 5)
    client = RawStmtClient(db)
    ps = client.prepare('UPDATE t SET a=?,b=a WHERE id=?')
    assert (ps['nparams'], ps['ncols']) == (2, 0)
    previous = 5
    for i, value in enumerate((6, 6, 7, 7, 8, 8, 9, 9, 9, 10, 10)):
        if i == 8:
            pg.execute('ALTER TABLE t ADD COLUMN extra%d INT' % same)
        expected = 1 if value != previous else same
        result = client.execute(ps['id'], [(3, struct.pack('<i', x)) for x in (value, 1)])
        assert result.get('affected') == expected, (i, result)
        assert one(cur, 'SELECT ROW_COUNT()') == (expected,)
        assert one(cur, 'SELECT a,b FROM t WHERE id=1') == (value, value)
        previous = value
    client.close_stmt(ps['id'])
    print('PASS affected rows, transactions, multi-statement and prepared plans, FOUND_ROWS =', found)


def triggers(cur, pg, schema):
    # covers: SPEC-057/AC-2, SPEC-057/AC-4
    pg.execute(f"""
        CREATE TABLE edge(a int, b int);
        INSERT INTO edge VALUES(3,0);
        CREATE TABLE nested(x int, y int);
        INSERT INTO nested VALUES(10,0);
        CREATE FUNCTION adjust() RETURNS trigger LANGUAGE plpgsql AS $$
        BEGIN
          IF NEW.a = 42 THEN NEW.b = OLD.b + 1; END IF;
          NEW.a = OLD.a;
          RETURN NEW;
        END$$;
        CREATE TRIGGER adjust BEFORE UPDATE ON edge FOR EACH ROW EXECUTE FUNCTION adjust();
        CREATE FUNCTION observe() RETURNS trigger LANGUAGE plpgsql AS $$
        BEGIN
          UPDATE {schema}.nested SET x=x+1,y=x;
          RETURN NULL;
        END$$;
        CREATE TRIGGER observe AFTER UPDATE ON edge FOR EACH ROW EXECUTE FUNCTION observe();
        CREATE TABLE gen(x int, y int generated always as (x+1) stored);
        INSERT INTO gen VALUES(4);
    """)
    update(cur, 'UPDATE edge SET a=41', 0)
    update(cur, 'UPDATE edge SET a=42', 1)
    update(cur, 'UPDATE edge SET a=a', 0)
    assert one(pg, 'SELECT * FROM edge') == (3, 1)
    assert one(pg, 'SELECT * FROM nested') == (13, 12)
    assert one(pg, 'UPDATE nested SET x=x+1,y=x RETURNING x,y') == (14, 13)
    update(cur, 'UPDATE gen SET x=4', 0)
    update(cur, 'UPDATE gen SET x=7', 1)
    assert one(pg, 'SELECT * FROM gen') == (7, 8)
    update(cur, 'UPDATE gen SET y=DEFAULT,x=8', 1)
    update(cur, 'UPDATE gen SET y=DEFAULT', 0)
    rejected(cur, 'UPDATE gen SET y=DEFAULT,x=y')
    assert one(pg, 'SELECT * FROM gen') == (8, 9)
    pg.execute("CREATE FUNCTION keepval(int) RETURNS int LANGUAGE sql IMMUTABLE AS 'SELECT $1'")
    rejected(cur, f'UPDATE nested SET x={schema}.keepval(9),y=x')
    assert one(pg, 'SELECT * FROM nested') == (14, 13)
    cur.execute("SELECT pg_catalog.set_config('mysql.parser','postgres',false)")
    cur.execute('UPDATE nested SET x=x+1,y=x')
    assert one(pg, 'SELECT * FROM nested') == (15, 14)
    print('PASS BEFORE/AFTER, generated values, native SQL and nested UPDATE')


def concurrent(pg, schema):
    # covers: SPEC-057/AC-4
    pg.execute('CREATE TABLE conc(id int PRIMARY KEY,a int,b int); INSERT INTO conc VALUES(1,1,1)')
    with connect(schema) as a, a.cursor() as c, connect(schema) as b, b.cursor() as waiting, \
            ThreadPoolExecutor(1) as pool:
        for expr, count, value in [('10', 0, 10), ('a+1', 1, 11)]:
            c.execute('START TRANSACTION')
            c.execute('UPDATE conc SET a=10,b=10 WHERE id=1')
            pending = pool.submit(update, waiting, f'UPDATE conc SET a={expr},b=a WHERE id=1', count)
            try:
                deadline = time.monotonic() + 10
                while time.monotonic() < deadline:
                    if one(pg, f'SELECT cardinality(pg_blocking_pids({b.thread_id()}))')[0]:
                        break
                    if pending.done():
                        raise AssertionError(('missing wait', pending.result()))
                    time.sleep(.02)
                else:
                    raise AssertionError('row lock wait not observed')
            finally:
                c.execute('COMMIT')
            pending.result(timeout=10)
            assert one(pg, 'SELECT a,b FROM conc') == (value, value)
    print('PASS lock wait and recheck against the committed row')


def main():
    schema = 'upd_' + uuid.uuid4().hex[:12]
    conn = psycopg2.connect(host=os.getenv('PGHOST', '127.0.0.1'), port=os.getenv('PGPORT', '5432'),
                            dbname=os.getenv('PGDATABASE', 'postgres'), user=os.getenv('PGUSER', 'postgres'),
                            connect_timeout=5)
    conn.autocommit = True
    with conn.cursor() as pg:
        pg.execute(f'CREATE SCHEMA {schema}; SET search_path={schema},public')
        try:
            with connect(schema) as db, db.cursor() as cur:
                assignments(cur)
                cur.execute('CREATE TABLE t(id INT PRIMARY KEY, a INT, b INT, '
                            's VARCHAR(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci)')
            for found in (False, True):
                with connect(schema, found) as db, db.cursor() as cur:
                    accounting(db, cur, pg, found)
            with connect(schema) as db, db.cursor() as cur:
                triggers(cur, pg, schema)
            concurrent(pg, schema)
        finally:
            pg.execute(f'DROP SCHEMA {schema} CASCADE')
    conn.close()


if __name__ == '__main__':
    main()
