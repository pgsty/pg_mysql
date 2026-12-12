# Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
"""SPEC-037: application compatibility, first batch (IDEA-0037).

Runs against one pg_mysql endpoint; the server version (5.7 or 8.0 setting)
selects the version-dependent expectations.  Exit 0 when every check passes.

Environment: MYSQL_HOST, MYSQL_PORT, MYSQL_USER, MYSQL_PASSWORD, MYSQL_SSL=1.
"""
import base64
import datetime
import hashlib
import json
import os
import ssl
import sys
import time
from pathlib import Path

import pymysql
from pymysql.constants import CLIENT
from pymysql.protocol import MysqlPacket

_raise = MysqlPacket.raise_for_error


def _keep_state(packet):
    raw = packet.get_all_data()
    try:
        _raise(packet)
    except pymysql.MySQLError as err:
        err.sqlstate = raw[4:9].decode('ascii') if raw[3:4] == b'#' else None
        raise


MysqlPacket.raise_for_error = _keep_state

DB = 'compat0037'
OPTS = dict(host=os.environ.get('MYSQL_HOST', '127.0.0.1'),
            port=int(os.environ.get('MYSQL_PORT', '3306')),
            user=os.environ.get('MYSQL_USER', 'dbuser_mysql'),
            password=os.environ.get('MYSQL_PASSWORD', 'Mysql.123'),
            charset='utf8mb4', autocommit=True, client_flag=CLIENT.MULTI_STATEMENTS)
if os.environ.get('MYSQL_SSL') == '1':
    OPTS['ssl'] = {'check_hostname': False, 'verify_mode': ssl.CERT_NONE}

failures = []
checks = 0


def check(name, actual, expected):
    global checks
    checks += 1
    if actual != expected:
        failures.append(name)
        print(f'FAIL {name}: got {actual!r}, expected {expected!r}')


def connect():
    return pymysql.connect(database=DB, **OPTS)


def rows(cur, sql, args=None):
    cur.execute(sql, args)
    return [tuple(r) for r in cur.fetchall()]


def one(cur, sql, args=None):
    return rows(cur, sql, args)[0]


def error(cur, sql, args=None):
    """(errno, sqlstate) of a failing statement, or None."""
    try:
        cur.execute(sql, args)
    except pymysql.MySQLError as err:
        return err.args[0], getattr(err, 'sqlstate', None)
    return None


setup = pymysql.connect(**OPTS)
with setup.cursor() as c:
    c.execute(f'DROP DATABASE IF EXISTS {DB}')
    c.execute(f'CREATE DATABASE {DB}')
setup.close()
conn = connect()
cur = conn.cursor()
version = one(cur, 'SELECT VERSION()')[0]
row_alias_supported = tuple(map(int, version.split('-')[0].split('.')[:3])) >= (8, 0, 19)
print('server:', version)


def test_row_alias():
    # covers: SPEC-037/AC-1, SPEC-037/AC-2
    cur.execute('CREATE TABLE ra (id INT PRIMARY KEY, v INT)')
    cur.execute('INSERT INTO ra VALUES (1, 5)')
    if not row_alias_supported:
        check('AC-2 version rejects row alias',
              error(cur, 'INSERT INTO ra VALUES (1, 24) AS new ON DUPLICATE KEY UPDATE v = new.v'),
              (1064, '42000'))
        return
    cur.execute('INSERT INTO ra VALUES (1, 24) AS new ON DUPLICATE KEY UPDATE v = new.v')
    check('AC-1 update rowcount', cur.rowcount, 2)
    check('AC-1 updated value', rows(cur, 'SELECT * FROM ra'), [(1, 24)])
    cur.execute('INSERT INTO ra (id, v) VALUES (2, 7), (1, 30) AS n ON DUPLICATE KEY UPDATE v = n.v + 1')
    check('AC-1 multi-row rowcount', cur.rowcount, 3)
    check('AC-1 multi-row values', rows(cur, 'SELECT * FROM ra ORDER BY id'), [(1, 31), (2, 7)])
    cur.execute('INSERT INTO ra VALUE (2, 7) AS n ON DUPLICATE KEY UPDATE v = n.v')
    check('AC-1 VALUE with implicit columns, same value rowcount', cur.rowcount, 0)
    # SQLAlchemy 2.0 shape with parameters
    cur.execute('INSERT INTO ra (id, v) VALUES (%s, %s) AS new ON DUPLICATE KEY UPDATE v = new.v', (3, 9))
    check('AC-1 parameter insert rowcount', cur.rowcount, 1)
    check('AC-1 old VALUES() still works',
          error(cur, 'INSERT INTO ra VALUES (3, 10) ON DUPLICATE KEY UPDATE v = VALUES(v)'), None)
    check('AC-1 final', rows(cur, 'SELECT * FROM ra ORDER BY id'), [(1, 31), (2, 7), (3, 10)])
    check('AC-2 column aliases refused',
          error(cur, 'INSERT INTO ra VALUES (1, 1) AS new(a, b) ON DUPLICATE KEY UPDATE v = b'),
          (1235, '42000'))
    check('AC-2 nothing changed', rows(cur, 'SELECT v FROM ra WHERE id = 1'), [(31,)])

    cur.execute('CREATE TABLE lu (id INT PRIMARY KEY, v INT)')
    cur.execute('INSERT INTO lu VALUES (1, 77)')
    for inner in ('n', 'x'):
        sql = ('INSERT INTO ra VALUES (1, 24) AS n ON DUPLICATE KEY UPDATE '
               f'v=(SELECT n.v FROM lu AS {inner} WHERE {inner}.id=1)')
        check(f'AC-1 subquery with local alias {inner}', error(cur, sql), (1235, '42000'))
    check('AC-1 internal name cannot bind an undeclared row',
          error(cur, 'INSERT INTO ra VALUES (1, 42) AS n ON DUPLICATE KEY UPDATE v=excluded.v'),
          (1054, '42S22'))
    check('AC-1 omitted insert column is absent from new row alias',
          error(cur, 'INSERT INTO ra(id) VALUES(1) AS n ON DUPLICATE KEY UPDATE v=n.v'), (1054, '42S22'))
    check('AC-1 bare name visible in both rows',
          error(cur, 'INSERT INTO ra(id,v) VALUES(1,42) AS n ON DUPLICATE KEY UPDATE v=v+1'), (1052, '23000'))
    check('AC-1 implicit column list requires qualified references',
          error(cur, 'INSERT INTO ra VALUES(1,42) AS n ON DUPLICATE KEY UPDATE v=v+1'), (1235, '42000'))
    for rhs in ('VALUES(n.v)', 'VALUES(another.v)'):
        check('AC-1 VALUES requires the target table ' + rhs,
              error(cur, f'INSERT INTO ra(id,v) VALUES(1,42) AS n ON DUPLICATE KEY UPDATE v={rhs}'),
              (1054, '42S22'))
    for rhs in ('ra.v', 'compat0037.ra.v'):
        check('AC-1 later target reads an earlier assignment ' + rhs,
              error(cur, f'INSERT INTO ra(id,v) VALUES(1,42) AS n ON DUPLICATE KEY UPDATE v=n.v,id={rhs}'),
              (1235, '42000'))
    check('AC-1 unqualified old column reads an earlier assignment',
          error(cur, 'INSERT INTO ra(id) VALUES(1) AS n ON DUPLICATE KEY UPDATE v=7,id=v'), (1235, '42000'))
    with connect() as reader:
        check('AC-1 rejected writes preserve stored row', one(reader.cursor(), 'SELECT v FROM ra WHERE id=1'), (31,))

    cur.execute('INSERT INTO ra(id,v) VALUES(1,11) AS n ON DUPLICATE KEY UPDATE id=n.id,v=VALUES(v)+n.v')
    check('AC-1 independent assignments with VALUES() and alias', one(cur, 'SELECT v FROM ra WHERE id=1'), (22,))
    cur.execute('INSERT INTO ra(id,v) VALUE(1,9) AS n ON DUPLICATE KEY UPDATE id=n.id,v=VALUES(ra.v)')
    check('AC-1 target-qualified VALUES()', one(cur, 'SELECT v FROM ra WHERE id=1'), (9,))


def test_limit():
    # covers: SPEC-037/AC-3
    cur.execute('CREATE TABLE li (id INT PRIMARY KEY)')
    cur.execute('INSERT INTO li VALUES (1), (2), (3)')
    check('AC-3 LIMIT o, max', rows(cur, 'SELECT id FROM li ORDER BY id LIMIT 1, 18446744073709551615'),
          [(2,), (3,)])
    check('AC-3 LIMIT max OFFSET o', rows(cur, 'SELECT id FROM li ORDER BY id LIMIT 18446744073709551615 OFFSET 2'),
          [(3,)])
    check('AC-3 decimal count with leading zeros',
          one(cur, 'SELECT COUNT(*) FROM (SELECT id FROM li ORDER BY id LIMIT 1, 0009223372036854775808) t'), (2,))
    check('AC-3 bigint max unchanged', rows(cur, 'SELECT id FROM li ORDER BY id LIMIT 9223372036854775807'),
          [(1,), (2,), (3,)])

    for n in ('18446744073709551616', '(18446744073709551615)'):
        for stmt in ('SELECT id FROM li', 'UPDATE li SET id=id+10', 'DELETE FROM li'):
            check(f'AC-3 {stmt} rejects invalid count {n}', error(cur, f'{stmt} ORDER BY id LIMIT {n}'), (1064, '42000'))
    with connect() as reader:
        check('AC-3 committed rows after rejected DML', rows(reader.cursor(), 'SELECT id FROM li ORDER BY id'),
              [(1,), (2,), (3,)])


def test_shared_lock():
    # covers: SPEC-037/AC-4
    cur.execute('CREATE TABLE lk (id INT PRIMARY KEY, v INT)')
    cur.execute('INSERT INTO lk VALUES (1, 1), (2, 2)')
    other = connect()
    ocur = other.cursor()
    conn.begin()
    check('AC-4 lock in share mode', rows(cur, 'SELECT id FROM lk WHERE id = 1 LOCK IN SHARE MODE'), [(1,)])
    check('AC-4 after a bare table name', sorted(rows(cur, 'SELECT id FROM lk lock IN SHARE MODE')),
          [(1,), (2,)])
    other.begin()
    check('AC-4 concurrent share allowed', rows(ocur, 'SELECT id FROM lk WHERE id = 1 LOCK IN SHARE MODE'), [(1,)])
    other.rollback()
    other.begin()
    check('AC-4 exclusive NOWAIT blocked',
          error(ocur, 'SELECT id FROM lk WHERE id = 1 FOR UPDATE NOWAIT') is not None, True)
    other.rollback()
    conn.commit()
    other.begin()
    check('AC-4 exclusive after commit', rows(ocur, 'SELECT id FROM lk WHERE id = 1 FOR UPDATE NOWAIT'), [(1,)])
    other.rollback()
    other.close()

    check('AC-4 bare LOCK predicate keeps its meaning',
          one(cur, 'SELECT lock IN /* ordinary predicate */ (1) FROM (SELECT 1 AS `lock`) t'), (1,))
    check('AC-4 LOCK as a qualified identifier', one(cur, 'SELECT t.lock IN (1) FROM (SELECT 1 AS `lock`) t'), (1,))


def test_delete_target():
    # covers: SPEC-037/AC-5, SPEC-037/AC-6, SPEC-044/AC-2, SPEC-044/AC-3, SPEC-044/AC-4, SPEC-044/AC-6
    cur.execute('CREATE TABLE dt (id INT PRIMARY KEY, g INT)')
    cur.execute('CREATE TABLE dh (id INT)')
    cur.execute('INSERT INTO dt VALUES (1, 0), (2, 0), (3, 0), (4, 1), (5, 1)')
    cur.execute('INSERT INTO dh VALUES (1), (1), (3), (4)')
    # Laravel 12: delete `d` from `t` as `d` inner join ... where ...
    cur.execute('delete `d` from `dt` as `d` inner join `dh` as `h` on `h`.`id` = `d`.`id` where `d`.`id` < %s', (4,))
    check('AC-5 duplicate right match counted once', cur.rowcount, 2)
    check('AC-5 remaining', rows(cur, 'SELECT id FROM dt ORDER BY id'), [(2,), (4,), (5,)])
    # Preserved side of outer joins is rejected with 1235/42000 for both syntaxes.
    check('AC-6 left join preserved side (DELETE t FROM)',
          error(cur, 'DELETE dt FROM dt LEFT JOIN dh ON dh.id = dt.id WHERE dh.id IS NULL AND dt.g = 1'),
          (1235, '42000'))
    check('AC-6 right join preserved side (DELETE t FROM)',
          error(cur, 'DELETE dt FROM dh RIGHT JOIN dt ON dh.id = dt.id WHERE dh.id IS NULL AND dt.g = 1'),
          (1235, '42000'))
    check('AC-6 left join preserved side (DELETE FROM t USING)',
          error(cur, 'DELETE FROM dt USING dt LEFT JOIN dh ON dh.id = dt.id WHERE dh.id IS NULL AND dt.g = 1'),
          (1235, '42000'))
    check('AC-6 right join preserved side (DELETE FROM t USING)',
          error(cur, 'DELETE FROM dt USING dh RIGHT JOIN dt ON dh.id = dt.id WHERE dh.id IS NULL AND dt.g = 1'),
          (1235, '42000'))
    check('AC-6 preserved outer-join rejections leave dt unchanged',
          rows(cur, 'SELECT id FROM dt ORDER BY id'), [(2,), (4,), (5,)])
    # Nullable side of LEFT / RIGHT JOIN deletes cleanly.
    cur.execute('DELETE h FROM dt AS d LEFT JOIN dh AS h ON h.id = d.id WHERE d.id = 4')
    check('AC-4 nullable side of LEFT JOIN', cur.rowcount, 1)
    cur.execute('INSERT INTO dh VALUES (4)')
    cur.execute('DELETE h FROM dh AS h RIGHT JOIN dt AS d ON h.id = d.id WHERE d.id = 4')
    check('AC-4 nullable side of RIGHT JOIN', cur.rowcount, 1)
    cur.execute('INSERT INTO dh VALUES (4)')
    # Remove id=5 via single-table multi-syntax DELETE before self-join assertion.
    cur.execute('DELETE d FROM dt AS d WHERE id = 5')
    check('AC-3 single-table DELETE d FROM dt AS d with bare column', cur.rowcount, 1)
    cur.execute('DELETE a FROM dt AS a JOIN dt AS b ON b.id = a.id + 2')
    check('AC-5 self join deletes the alias side', rows(cur, 'SELECT id FROM dt ORDER BY id'), [(4,)])
    cur.execute('INSERT INTO dt VALUES (6, 2), (7, 2)')
    cur.execute('DELETE d FROM dt d, dh WHERE dh.id = 4 AND d.g = 2')
    check('AC-5 comma join', rows(cur, 'SELECT id FROM dt ORDER BY id'), [(4,)])
    check('AC-2 unknown target (1109/42S02)',
          error(cur, 'DELETE x FROM dt AS d JOIN dh AS h ON h.id = d.id'), (1109, '42S02'))
    check('AC-6 two targets', error(cur, 'DELETE d, h FROM dt AS d JOIN dh AS h ON h.id = d.id')[0], 1064)
    check('AC-6 nothing deleted', rows(cur, 'SELECT id FROM dt ORDER BY id'), [(4,)])
    check('AC-5 QUICK still an option', error(cur, 'DELETE QUICK FROM dh WHERE id = 99'), None)

    check('AC-2 quoted quick requires a visible target (1109/42S02)',
          error(cur, 'DELETE `quick` FROM dt WHERE id=4'), (1109, '42S02'))
    check('AC-6 FULL JOIN cannot delete rows',
          error(cur, 'DELETE d FROM dt AS d FULL JOIN dh ON d.id=dh.id'), (1064, '42000'))
    check('AC-6 quoted target cannot be followed by an option',
          error(cur, 'DELETE `quick` IGNORE FROM dt WHERE id=4'), (1064, '42000'))
    check('AC-5 combined DELETE options', error(cur, 'DELETE LOW_PRIORITY QUICK IGNORE FROM dh WHERE id=99'), None)
    with connect() as reader:
        check('AC-6 committed row survives', one(reader.cursor(), 'SELECT id FROM dt'), (4,))
    cur.execute('DELETE `quick` FROM dt AS `quick` JOIN dh ON `quick`.id=dh.id')
    check('AC-5 valid quoted target', cur.rowcount, 1)

    # AC-3: native single-table DELETE, 1054 on undeclared qualifier, ORDER BY/LIMIT refusal,
    # missing table 1146, user-declared __aux_delete_0 alias.
    cur.execute('CREATE TABLE ds (id INT PRIMARY KEY, v INT)')
    cur.execute('INSERT INTO ds VALUES (1, 10), (2, 20), (3, 30)')
    cur.execute('DELETE d FROM ds AS d WHERE id = 1')
    check('AC-3 native single-table delete by bare col',
          (cur.rowcount, rows(cur, 'SELECT id FROM ds ORDER BY id')), (1, [(2,), (3,)]))
    check('AC-3 undeclared qualifier __aux_delete_0.id returns 1054/42S22',
          error(cur, 'DELETE d FROM ds AS d WHERE __aux_delete_0.id = 2'), (1054, '42S22'))
    check('AC-3 ORDER BY rejected on single-table multi-syntax DELETE',
          error(cur, 'DELETE d FROM ds AS d ORDER BY id'), (1235, '42000'))
    check('AC-3 LIMIT rejected on single-table multi-syntax DELETE',
          error(cur, 'DELETE d FROM ds AS d LIMIT 1'), (1235, '42000'))
    check('AC-3 LIMIT rejected on single-table USING syntax',
          error(cur, 'DELETE FROM d USING ds AS d LIMIT 1'), (1235, '42000'))
    check('AC-3 truly missing table still returns 1146/42S02',
          error(cur, 'DELETE d FROM ds_missing AS d WHERE d.id = 2'), (1146, '42S02'))
    with connect() as reader:
        check('AC-3 rejected single-table writes preserve rows',
              rows(reader.cursor(), 'SELECT id FROM ds ORDER BY id'), [(2,), (3,)])
    cur.execute('DELETE __aux_delete_0 FROM ds AS __aux_delete_0 WHERE __aux_delete_0.id = 2')
    check('AC-3 user-declared __aux_delete_0 alias (DELETE t FROM)', cur.rowcount, 1)
    cur.execute('DELETE FROM __aux_delete_0 USING ds AS __aux_delete_0 WHERE __aux_delete_0.id = 3')
    check('AC-3 user-declared __aux_delete_0 alias (DELETE FROM t USING)', cur.rowcount, 1)

    # AC-4: ON clauses bind within their join scope before moving to WHERE.
    cur.execute('CREATE TABLE da (id INT PRIMARY KEY, k INT)')
    cur.execute('CREATE TABLE db (hid INT, k INT)')
    cur.execute('CREATE TABLE dc (id INT, hid INT)')
    cur.execute('INSERT INTO da VALUES (1, 10), (2, 20)')
    cur.execute('INSERT INTO db VALUES (100, 10), (200, 20)')
    cur.execute('INSERT INTO dc VALUES (1, 100)')
    check('AC-4 forward reference in earlier ON is rejected with zero writes',
          error(cur, 'DELETE a FROM da AS a JOIN db AS b ON c.id = a.id JOIN dc AS c ON c.hid = b.hid'),
          (1054, '42S22'))
    with connect() as reader:
        check('AC-4 forward reference preserves rows',
              rows(reader.cursor(), 'SELECT id FROM da ORDER BY id'), [(1,), (2,)])
    cur.execute('DELETE a FROM da AS a JOIN db AS b ON id = 1 AND b.k = a.k JOIN dc AS c ON c.hid = b.hid')
    check('AC-4 later table same-name column does not make earlier ON bare column ambiguous',
          (cur.rowcount, rows(cur, 'SELECT id FROM da ORDER BY id')), (1, [(2,)]))
    check('AC-4 genuine ambiguity in ON still fails with 1052',
          error(cur, 'DELETE a FROM da AS a JOIN db AS b ON k = 20 JOIN dc AS c ON c.hid = b.hid'),
          (1052, '23000'))
    cur.execute('DELETE FROM a USING da AS a INNER JOIN (db AS b LEFT JOIN dc AS c ON c.hid = b.hid) '
                'ON a.k = b.k WHERE c.hid IS NULL')
    check('AC-4 non-target sibling outer join preserved',
          (cur.rowcount, rows(cur, 'SELECT id FROM da ORDER BY id')), (1, []))

    # P1: ON correlated subquery with inner shadowing alias lacking the column,
    # and non-target aliased JOIN subtree preserving join alias visibility.
    cur.execute('CREATE TABLE dk (x INT)')
    cur.execute('INSERT INTO dk VALUES (1), (2)')
    cur.execute('DELETE FROM da')
    cur.execute('INSERT INTO da VALUES (1, 10), (2, 20)')
    cur.execute('DELETE d FROM da AS d JOIN db AS h ON EXISTS (SELECT 1 FROM dk AS d WHERE d.x = id) '
                'JOIN dc AS c ON c.hid = h.hid AND c.id = d.id')
    with connect() as reader:
        rc = reader.cursor()
        check('P1(a) ON subquery outer column shadowed by inner alias',
              (cur.rowcount, rows(rc, 'SELECT id, k FROM da ORDER BY id'),
               rows(rc, 'SELECT hid, k FROM db ORDER BY hid'),
               rows(rc, 'SELECT id, hid FROM dc ORDER BY id'),
               rows(rc, 'SELECT x FROM dk ORDER BY x')),
              (1, [(2, 20)], [(100, 10), (200, 20)], [(1, 100)], [(1,), (2,)]))
    cur.execute('INSERT INTO da VALUES (1, 10)')
    cur.execute('DELETE da FROM da JOIN db AS h ON EXISTS (SELECT 1 FROM dk AS da WHERE da.x = id) '
                'JOIN dc AS c ON c.hid = h.hid AND c.id = da.id')
    with connect() as reader:
        check('P1(a) ON subquery unaliased outer column with inner alias da',
              (cur.rowcount, rows(reader.cursor(), 'SELECT id, k FROM da ORDER BY id')),
              (1, [(2, 20)]))
    cur.execute('INSERT INTO da VALUES (1, 10)')
    cur.execute('DELETE d FROM da AS d JOIN db AS h ON EXISTS (SELECT 1 FROM dk AS d WHERE id BETWEEN d.x AND d.x) '
                'JOIN dc AS c ON c.hid = h.hid AND c.id = d.id')
    with connect() as reader:
        rc = reader.cursor()
        check('P1 (R3) ON subquery outer column copied by BETWEEN (aliased)',
              (cur.rowcount, rows(rc, 'SELECT id, k FROM da ORDER BY id')),
              (1, [(2, 20)]))
    cur.execute('INSERT INTO da VALUES (1, 10)')
    cur.execute('DELETE da FROM da JOIN db AS h ON EXISTS (SELECT 1 FROM dk AS da WHERE id BETWEEN da.x AND da.x) '
                'JOIN dc AS c ON c.hid = h.hid AND c.id = da.id')
    with connect() as reader:
        rc = reader.cursor()
        check('P1 (R3) ON subquery outer column copied by BETWEEN (unaliased)',
              (cur.rowcount, rows(rc, 'SELECT id, k FROM da ORDER BY id')),
              (1, [(2, 20)]))
    cur.execute('DELETE FROM da WHERE id = 2')
    cur.execute('INSERT INTO da VALUES (2, 20)')

    cur.execute('CREATE TABLE dj (k INT, tag INT)')
    cur.execute('INSERT INTO dj VALUES (20, 7)')
    cur.execute('DELETE FROM a USING da AS a JOIN (db AS h JOIN dj AS x ON x.k = h.k) AS j '
                'ON a.k = tag * 2 + 6')
    with connect() as reader:
        rc = reader.cursor()
        check('P1(b) ON reference to non-target aliased JOIN subtree',
              (cur.rowcount, rows(rc, 'SELECT id, k FROM da ORDER BY id'),
               rows(rc, 'SELECT k, tag FROM dj ORDER BY k')),
              (1, [], [(20, 7)]))
    cur.execute('INSERT INTO da VALUES (1, 10), (2, 20)')
    cur.execute('DELETE FROM a USING da AS a JOIN (db JOIN dj ON dj.k = db.k) AS j '
                'ON a.k = tag + 13 JOIN dc AS c ON c.hid = j.hid')
    with connect() as reader:
        rc = reader.cursor()
        check('P1(b) unaliased inner tables hidden behind JOIN alias with later table',
              (cur.rowcount, rows(rc, 'SELECT id, k FROM da ORDER BY id')),
              (0, [(1, 10), (2, 20)]))

    # AC-6: nested preserved outer-join multi-table DELETE is rejected (1235/42000) with zero writes.
    check('AC-6 nested preserved LEFT JOIN (DELETE t FROM)',
          error(cur, 'DELETE a FROM da AS a JOIN db AS b ON a.k = b.k LEFT JOIN dc AS c ON c.id = a.id'),
          (1235, '42000'))
    check('AC-6 nested preserved LEFT JOIN (DELETE FROM t USING)',
          error(cur, 'DELETE FROM a USING (da AS a INNER JOIN db AS b ON a.k = b.k) LEFT JOIN dc AS c ON c.id = a.id'),
          (1235, '42000'))
    check('AC-6 nested preserved RIGHT JOIN (DELETE FROM t USING)',
          error(cur, 'DELETE FROM a USING dc AS c RIGHT JOIN (da AS a INNER JOIN db AS b ON a.k = b.k) ON c.id = a.id'),
          (1235, '42000'))
    check('AC-6 nested LEFT JOIN under INNER JOIN (DELETE t FROM)',
          error(cur, 'DELETE a FROM da AS a LEFT JOIN db AS b ON a.k = b.k JOIN dc AS c ON c.id = a.id'),
          (1235, '42000'))
    with connect() as reader:
        rc = reader.cursor()
        check('AC-6 nested preserved outer-join rejections leave da/db/dc intact',
              (rows(rc, 'SELECT id, k FROM da ORDER BY id'),
               rows(rc, 'SELECT hid, k FROM db ORDER BY hid'),
               rows(rc, 'SELECT id, hid FROM dc ORDER BY id')),
              ([(1, 10), (2, 20)], [(100, 10), (200, 20)], [(1, 100)]))

    # P0-1: CTE matching physical table name must be rejected without touching the base table.
    cur.execute('CREATE TABLE cte_phys (id INT PRIMARY KEY, v INT)')
    cur.execute('INSERT INTO cte_phys VALUES (1, 10), (2, 20)')
    check('P0-1 single-source CTE matching physical table rejected',
          error(cur, 'WITH cte_phys AS (SELECT 1 AS id WHERE false) DELETE cte_phys FROM cte_phys'),
          (1288, 'HY000'))
    check('P0-1 single-source USING CTE matching physical table rejected',
          error(cur, 'WITH cte_phys AS (SELECT 1 AS id) DELETE FROM cte_phys USING cte_phys'),
          (1288, 'HY000'))
    check('P0-1 aliased CTE matching physical table rejected',
          error(cur, 'WITH cte_phys AS (SELECT 1 AS id) DELETE x FROM cte_phys AS x'),
          (1288, 'HY000'))
    check('P0-1 multi-table CTE target matching physical table rejected',
          error(cur, 'WITH cte_phys AS (SELECT 1 AS id) DELETE cte_phys FROM cte_phys JOIN da ON cte_phys.id = da.id'),
          (1288, 'HY000'))
    with connect() as reader:
        rc = reader.cursor()
        check('P0-1 CTE rejections preserve full cte_phys and da rowsets',
              (rows(rc, 'SELECT id, v FROM cte_phys ORDER BY id'),
               rows(rc, 'SELECT id, k FROM da ORDER BY id')),
              ([(1, 10), (2, 20)], [(1, 10), (2, 20)]))
    cur.execute('WITH helper AS (SELECT 1 AS id) DELETE cte_phys FROM cte_phys JOIN helper ON cte_phys.id = helper.id')
    with connect() as reader:
        check('P0-1 valid physical target joined to CTE succeeds',
              (cur.rowcount, rows(reader.cursor(), 'SELECT id, v FROM cte_phys ORDER BY id')),
              (1, [(2, 20)]))

    # P0-3: illegal alias declaration at target slot of DELETE FROM ... USING must fail cleanly.
    cur.execute('CREATE TABLE actual_tbl (id INT PRIMARY KEY, v INT)')
    cur.execute('INSERT INTO actual_tbl VALUES (1, 100), (2, 200)')
    check('P0-3 illegal alias declaration with AS at DELETE FROM target rejected',
          error(cur, 'DELETE FROM old_name AS d USING actual_tbl AS d WHERE d.id = 1'),
          (1064, '42000'))
    check('P0-3 illegal bare alias declaration at DELETE FROM target rejected',
          error(cur, 'DELETE FROM actual_tbl d USING actual_tbl AS d WHERE d.id = 1'),
          (1064, '42000'))
    with connect() as reader:
        check('P0-3 rejected alias declarations preserve actual_tbl',
              rows(reader.cursor(), 'SELECT id, v FROM actual_tbl ORDER BY id'),
              [(1, 100), (2, 200)])
    cur.execute('DELETE FROM d USING actual_tbl AS d WHERE d.id = 1')
    with connect() as reader:
        check('P0-3 valid DELETE FROM d USING actual_tbl AS d succeeds',
              (cur.rowcount, rows(reader.cursor(), 'SELECT id, v FROM actual_tbl ORDER BY id')),
              (1, [(2, 200)]))

    # P0-2: effective schema matching prevents cross-schema deletion and false 1066.
    other_db = f'{DB}_b'
    try:
        cur.execute(f'DROP DATABASE IF EXISTS {other_db}')
        cur.execute(f'CREATE DATABASE {other_db}')
        cur.execute(f'CREATE TABLE {DB}.xt (id INT PRIMARY KEY, v INT)')
        cur.execute(f'CREATE TABLE {other_db}.xt (id INT PRIMARY KEY, v INT)')
        cur.execute(f'INSERT INTO {DB}.xt VALUES (1, 10), (2, 20), (3, 30)')
        cur.execute(f'INSERT INTO {other_db}.xt VALUES (1, 100), (2, 200), (3, 300)')
        check('P0-2 unqualified target cannot delete another schema table (DELETE t FROM b.t)',
              error(cur, f'DELETE xt FROM {other_db}.xt'),
              (1109, '42S02'))
        check('P0-2 unqualified target cannot delete another schema table (DELETE FROM t USING b.t)',
              error(cur, f'DELETE FROM xt USING {other_db}.xt'),
              (1109, '42S02'))
        with connect() as reader:
            rc = reader.cursor()
            check('P0-2 rejected cross-schema deletes preserve both tables',
                  (rows(rc, f'SELECT id, v FROM {DB}.xt ORDER BY id'),
                   rows(rc, f'SELECT id, v FROM {other_db}.xt ORDER BY id')),
                  ([(1, 10), (2, 20), (3, 30)], [(1, 100), (2, 200), (3, 300)]))
        cur.execute(f'DELETE {DB}.xt FROM {DB}.xt JOIN {other_db}.xt ON {DB}.xt.id = {other_db}.xt.id '
                    f'WHERE {DB}.xt.id = 1')
        with connect() as reader:
            rc = reader.cursor()
            check('P0-2 explicit current schema target avoids false 1066 and deletes only a.xt',
                  (cur.rowcount,
                   rows(rc, f'SELECT id, v FROM {DB}.xt ORDER BY id'),
                   rows(rc, f'SELECT id, v FROM {other_db}.xt ORDER BY id')),
                  (1, [(2, 20), (3, 30)], [(1, 100), (2, 200), (3, 300)]))
        cur.execute(f'DELETE {other_db}.xt FROM {DB}.xt JOIN {other_db}.xt ON {DB}.xt.id = {other_db}.xt.id '
                    f'WHERE {other_db}.xt.id = 2')
        with connect() as reader:
            rc = reader.cursor()
            check('P0-2 explicit other schema target deletes only b.xt',
                  (cur.rowcount,
                   rows(rc, f'SELECT id, v FROM {DB}.xt ORDER BY id'),
                   rows(rc, f'SELECT id, v FROM {other_db}.xt ORDER BY id')),
                  (1, [(2, 20), (3, 30)], [(1, 100), (3, 300)]))
        cur.execute(f'DELETE {DB}.xt FROM {other_db}.xt JOIN {DB}.xt ON {DB}.xt.id = {other_db}.xt.id '
                    f'WHERE {DB}.xt.id = 3')
        with connect() as reader:
            rc = reader.cursor()
            check('P0-2 explicit target second in FROM deletes only a.xt',
                  (cur.rowcount,
                   rows(rc, f'SELECT id, v FROM {DB}.xt ORDER BY id'),
                   rows(rc, f'SELECT id, v FROM {other_db}.xt ORDER BY id')),
                  (1, [(2, 20)], [(1, 100), (3, 300)]))
        cur.execute(f'INSERT INTO {DB}.xt VALUES (1, 10)')
        cur.execute(f'DELETE xt FROM {DB}.xt JOIN {other_db}.xt ON {DB}.xt.id = {other_db}.xt.id '
                    f'WHERE {DB}.xt.id = 1')
        with connect() as reader:
            rc = reader.cursor()
            check('P0-2 unqualified target with current-db and other-db sources deletes only current-db',
                  (cur.rowcount,
                   rows(rc, f'SELECT id, v FROM {DB}.xt ORDER BY id'),
                   rows(rc, f'SELECT id, v FROM {other_db}.xt ORDER BY id')),
                  (1, [(2, 20)], [(1, 100), (3, 300)]))
        check('P0-2 genuine duplicate same-schema table still raises 1066',
              error(cur, f'DELETE xt FROM {DB}.xt JOIN xt ON {DB}.xt.id = xt.id')[0],
              1066)

        # P0-1 (R2): three-part catalog.schema.table must be rejected in multi-table DELETE
        # without dropping catalogname and mutating local schema.table.
        check('P0-1 three-part target rejected (DELETE FROM cat.db.t USING db.t)',
              error(cur, f'DELETE FROM foreign_catalog.{DB}.xt USING {DB}.xt WHERE {DB}.xt.id = 2'),
              (1064, '42000'))
        check('P0-1 three-part source rejected (DELETE db.t FROM cat.db.t JOIN ...)',
              error(cur, f'DELETE {DB}.xt FROM foreign_catalog.{DB}.xt JOIN {DB}.xt AS x2 ON {DB}.xt.id = x2.id'),
              (1064, '42000'))
        check('P0-1 three-part single source rejected (DELETE t FROM cat.db.t)',
              error(cur, f'DELETE xt FROM foreign_catalog.{DB}.xt WHERE xt.id = 2'),
              (1064, '42000'))
        with connect() as reader:
            check('P0-1 three-part rejections preserve local xt rowset',
                  rows(reader.cursor(), f'SELECT id, v FROM {DB}.xt ORDER BY id'),
                  [(2, 20)])

        # P0-2 (R2): explicit target schema must survive even when matching source is
        # unqualified, preventing fallback along search_path (e.g. mysql.t) when cur_db.t
        # does not exist; unqualified temp-table deletes remain valid.
        probe_tbl = 'codex044_probe_t'
        cur.execute(f'DROP TABLE IF EXISTS mysql.{probe_tbl}')
        cur.execute(f'CREATE TABLE mysql.{probe_tbl} (id INT PRIMARY KEY, v INT)')
        try:
            cur.execute(f'INSERT INTO mysql.{probe_tbl} VALUES (1, 100), (2, 200)')
            check('P0-2 explicit target schema preserved on single-source missing table',
                  error(cur, f'DELETE {DB}.{probe_tbl} FROM {probe_tbl} WHERE id = 2'),
                  (1146, '42S02'))
            check('P0-2 explicit target schema preserved on JOIN missing table',
                  error(cur, f'DELETE {DB}.{probe_tbl} FROM {probe_tbl} JOIN {DB}.xt ON {probe_tbl}.id = {DB}.xt.id'),
                  (1146, '42S02'))
            check('P0-2 explicit target schema preserved on USING missing table',
                  error(cur, f'DELETE FROM {DB}.{probe_tbl} USING {probe_tbl} JOIN {DB}.xt ON {probe_tbl}.id = {DB}.xt.id'),
                  (1146, '42S02'))
            with connect() as reader:
                check('P0-2 missing current-db table never deletes search_path table',
                      rows(reader.cursor(), f'SELECT id, v FROM mysql.{probe_tbl} ORDER BY id'),
                      [(1, 100), (2, 200)])
        finally:
            cur.execute(f'DROP TABLE IF EXISTS mysql.{probe_tbl}')

        cur.execute('CREATE TEMPORARY TABLE tmp_p02 (id INT PRIMARY KEY, v INT)')
        try:
            cur.execute('INSERT INTO tmp_p02 VALUES (2, 20), (3, 30)')
            cur.execute(f'DELETE tmp_p02 FROM tmp_p02 JOIN {DB}.xt ON {DB}.xt.id = tmp_p02.id')
            check('P0-2 unqualified temporary table target still deletes via search_path',
                  (cur.rowcount, rows(cur, 'SELECT id, v FROM tmp_p02 ORDER BY id')),
                  (1, [(3, 30)]))
            cur.execute('DELETE t FROM tmp_p02 AS t WHERE t.id = 3')
            check('P0-2 aliased temporary table single-source delete works',
                  (cur.rowcount, rows(cur, 'SELECT id, v FROM tmp_p02 ORDER BY id')),
                  (1, []))
        finally:
            cur.execute('DROP TEMPORARY TABLE IF EXISTS tmp_p02')

        # P0 (R3): explicit cur_db.t matching unqualified source t when a session temporary
        # table shadows persistent cur_db.t must route to pg_temp and never mutate cur_db.t.
        cur.execute(f'CREATE TABLE {DB}.tmp_shadow (id INT PRIMARY KEY, v INT)')
        cur.execute(f'INSERT INTO {DB}.tmp_shadow VALUES (1, 10), (2, 20)')
        cur.execute('CREATE TEMPORARY TABLE tmp_shadow (id INT PRIMARY KEY, v INT)')
        try:
            cur.execute('INSERT INTO tmp_shadow VALUES (1, 100), (2, 200)')
            cur.execute(f'DELETE {DB}.tmp_shadow FROM tmp_shadow WHERE id = 1')
            with connect() as reader:
                check('P0 (R3) explicit cur_db.t with shadowing temp deletes temp only (single-source)',
                      (cur.rowcount,
                       rows(cur, 'SELECT id, v FROM tmp_shadow ORDER BY id'),
                       rows(reader.cursor(), f'SELECT id, v FROM {DB}.tmp_shadow ORDER BY id')),
                      (1, [(2, 200)], [(1, 10), (2, 20)]))
            cur.execute(f'DELETE {DB}.tmp_shadow FROM tmp_shadow JOIN {DB}.xt ON {DB}.xt.id = tmp_shadow.id')
            with connect() as reader:
                check('P0 (R3) explicit cur_db.t with shadowing temp deletes temp only (JOIN)',
                      (cur.rowcount,
                       rows(cur, 'SELECT id, v FROM tmp_shadow ORDER BY id'),
                       rows(reader.cursor(), f'SELECT id, v FROM {DB}.tmp_shadow ORDER BY id')),
                      (1, [], [(1, 10), (2, 20)]))
        finally:
            cur.execute('DROP TEMPORARY TABLE IF EXISTS tmp_shadow')
            cur.execute(f'DROP TABLE IF EXISTS {DB}.tmp_shadow')
    finally:
        cur.execute(f'DROP DATABASE IF EXISTS {other_db}')

    # P0-3 (R2): bare relation/alias in ON must fail with 1054 in ON scope instead of
    # parsing as whole-row Var/RowExpr and rebinding to a later table column in WHERE.
    cur.execute('CREATE TABLE dc_d (id INT, d INT, j INT)')
    cur.execute('INSERT INTO dc_d VALUES (1, NULL, NULL), (2, NULL, NULL)')
    cur.execute('DELETE FROM da')
    cur.execute('INSERT INTO da VALUES (1, 10), (2, 20)')
    check('P0-3 (R2) bare table alias d IS NULL in early ON rejected cleanly',
          error(cur, 'DELETE d FROM da AS d JOIN db AS b ON d IS NULL JOIN dc_d AS c ON c.id = d.id'),
          (1054, '42S22'))
    check('P0-3 (R2) bare join alias j IS NULL in early ON rejected cleanly',
          error(cur, 'DELETE FROM a USING da AS a JOIN (db AS h JOIN dj AS x ON x.k = h.k) AS j '
                     'ON j IS NULL JOIN dc_d AS c ON c.id = a.id'),
          (1054, '42S22'))
    with connect() as reader:
        check('P0-3 (R2) rejected ON whole-row refs preserve da rowset',
              rows(reader.cursor(), 'SELECT id, k FROM da ORDER BY id'),
              [(1, 10), (2, 20)])

    # P1 (R2/R3): client-forged 5-field internal marker must not invoke outer column resolution
    # in ordinary SELECT or outside the active DELETE ON rewrite nodes (both bare and nonce forms).
    forged_outer = '`\x01pg_mysql outer col`.`1`.`' + DB + '`.`da`.`k`'
    forged_nonce = '`\x01pg_mysql outer col:0000000000000000`.`1`.`' + DB + '`.`da`.`k`'
    check('P1 (R2) forged 5-field marker in ordinary SELECT is rejected',
          error(cur, f'SELECT {forged_outer} FROM da'),
          (1064, '42000'))
    check('P1 (R3) forged nonce 5-field marker in ordinary SELECT is rejected',
          error(cur, f'SELECT {forged_nonce} FROM da'),
          (1064, '42000'))
    check('P1 (R2) forged 5-field marker in SELECT subquery is rejected (no outer lookup)',
          error(cur, f'SELECT 1 FROM da WHERE EXISTS (SELECT {forged_outer} FROM dk AS da)'),
          (1064, '42000'))
    check('P1 (R2) forged 5-field marker in DELETE WHERE alongside active ON SubLink is rejected',
          error(cur, 'DELETE d FROM da AS d JOIN db AS h ON EXISTS (SELECT 1 FROM dk AS d WHERE d.x = id) '
                     f'JOIN dc AS c ON c.hid = h.hid WHERE EXISTS (SELECT 1 FROM dk AS x WHERE x.x = {forged_outer})'),
          (1064, '42000'))
    check('P1 (R3) forged nonce 5-field marker in DELETE WHERE alongside active ON SubLink is rejected',
          error(cur, 'DELETE d FROM da AS d JOIN db AS h ON EXISTS (SELECT 1 FROM dk AS d WHERE d.x = id) '
                     f'JOIN dc AS c ON c.hid = h.hid WHERE EXISTS (SELECT 1 FROM dk AS x WHERE x.x = {forged_nonce})'),
          (1064, '42000'))
    with connect() as reader:
        check('P1 (R2) forged marker rejection leaves da rowset intact',
              rows(reader.cursor(), 'SELECT id, k FROM da ORDER BY id'),
              [(1, 10), (2, 20)])


def test_group_levels():
    # covers: SPEC-037/AC-7, SPEC-037/AC-8
    cur.execute('CREATE TABLE gl (g INT, v INT)')
    cur.execute('INSERT INTO gl VALUES (1,10),(1,20),(2,30)')
    check('AC-7 scalar and untyped literal stay per row',
          rows(cur, "SELECT ANY_VALUE(v),ANY_VALUE('abc') FROM gl ORDER BY v"),
          [(10, 'abc'), (20, 'abc'), (30, 'abc')])
    check('AC-7 HAVING alone cannot fabricate a single arbitrary row',
          error(cur, 'SELECT ANY_VALUE(v) FROM gl HAVING TRUE')[0], 1105)
    check('AC-8 grouped column versus aggregate alias',
          rows(cur, 'SELECT COUNT(*) AS g FROM gl GROUP BY g HAVING g=1'), [(2,)])


def test_microsecond_week():
    # covers: SPEC-037/AC-9, SPEC-037/AC-10
    check('AC-9 time string', one(cur, "SELECT MICROSECOND('13:14:15.123456')"), (123456,))
    check('AC-9 datetime string', one(cur, "SELECT MICROSECOND('2024-01-01 10:00:59.000001')"), (1,))
    check('AC-9 whole second', one(cur, "SELECT MICROSECOND('10:00:59')"), (0,))
    check('AC-9 date, negative TIME, extended hours and fractional carry',
          one(cur, "SELECT MICROSECOND('2024-02-29'),MICROSECOND('-01:02:03.123456'),"
                   "MICROSECOND('51:02:03.1234565'),MICROSECOND('838:59:59.1')"), (0, 123456, 123457, 0))
    cur.execute('CREATE TABLE mt (t TIME(6), d DATETIME(6))')
    cur.execute("INSERT INTO mt VALUES ('01:02:03.5', '2024-01-01 00:00:07.25')")
    check('AC-9 columns', one(cur, 'SELECT MICROSECOND(t), MICROSECOND(d) FROM mt'), (500000, 250000))
    grid = json.loads((Path(__file__).parent / 'expected' / 'week_grid_0037.json').read_text())['weeks']
    bad = 0
    for day, want in sorted(grid.items()):
        got = list(one(cur, 'SELECT ' + ', '.join(f"WEEK('{day}', {m})" for m in range(8))))
        if got != want:
            bad += 1
            print(f'  week {day}: got {got} want {want}')
        week_year, = one(cur, f"SELECT WEEKOFYEAR('{day}')")
        if week_year != want[3]:
            bad += 1
            print(f'  weekofyear {day}: got {week_year} want {want[3]}')
        y, mo = int(day[:4]), int(day[5:7])
        for mode, week in ((0, want[2]), (1, want[3])):
            year = y - 1 if mo == 1 and week >= 52 else y + 1 if mo == 12 and week == 1 else y
            got_yw, = one(cur, f"SELECT YEARWEEK('{day}', {mode})")
            if got_yw != year * 100 + week:
                bad += 1
                print(f'  yearweek {day} mode {mode}: got {got_yw} want {year * 100 + week}')
    check('AC-10 week grid mismatches (88 dates x 8 modes, WEEKOFYEAR, YEARWEEK)', bad, 0)
    check('AC-10 report example', one(cur, "SELECT WEEK('2024-02-29')"), (8,))

    cur.execute("CREATE TABLE weekstored(d DATETIME, w INT AS (WEEK(d,0)) STORED, "
                "u VARCHAR(2) AS (DATE_FORMAT(d,'%U')) STORED)")
    cur.execute("INSERT INTO weekstored(d) VALUES ('2024-02-29')")
    check('AC-10 generated week and DATE_FORMAT', one(cur, 'SELECT w,u FROM weekstored'), (8, '08'))


def test_statement_clock():
    # covers: SPEC-037/AC-11, SPEC-037/AC-12
    cur.execute('CREATE TABLE ck (id INT, a DATETIME DEFAULT CURRENT_TIMESTAMP, '
                'b TIMESTAMP(6) DEFAULT CURRENT_TIMESTAMP(6), c DATETIME(6) DEFAULT NOW(6), '
                'd DATETIME(3) DEFAULT LOCALTIMESTAMP(3))')
    probe = ('SELECT NOW(6), CURRENT_TIMESTAMP(6), LOCALTIMESTAMP(6), LOCALTIME(6), CURTIME(6), CURRENT_TIME(6), '
             'CURDATE(), CURRENT_DATE, UTC_TIMESTAMP(6), UNIX_TIMESTAMP(), SYSDATE(6)')
    conn.begin()
    first = one(cur, probe)
    cur.execute('INSERT INTO ck (id) VALUES (1)')
    time.sleep(1.25)
    second = one(cur, probe)
    cur.execute('INSERT INTO ck (id) VALUES (2)')
    conn.commit()
    now1, now2 = first[0], second[0]
    check('AC-11 NOW advances between statements', now2 - now1 >= datetime.timedelta(seconds=1.2), True)
    check('AC-11 one clock per statement', first[1:4], (now1, now1, now1))
    check('AC-11 CURTIME and CURRENT_TIME', (first[4], first[5]),
          (datetime.timedelta(hours=now1.hour, minutes=now1.minute, seconds=now1.second,
                              microseconds=now1.microsecond),) * 2)
    check('AC-11 CURDATE and CURRENT_DATE', (first[6], first[7]), (now1.date(), now1.date()))
    check('AC-11 UTC_TIMESTAMP advances', second[8] - first[8] >= datetime.timedelta(seconds=1.2), True)
    check('AC-11 UNIX_TIMESTAMP advances', second[9] - first[9] >= 1, True)
    check('AC-11 SYSDATE is not before NOW', second[10] >= now2, True)
    r1, r2 = rows(cur, 'SELECT a, b, c, d FROM ck ORDER BY id')
    for i, name in enumerate('abcd'):
        check(f'AC-12 default {name} per statement', r2[i] - r1[i] >= datetime.timedelta(seconds=1), True)
    check('AC-12 precision of DATETIME default', r1[0].microsecond, 0)
    check('AC-12 precision of DATETIME(3) default', r1[3].microsecond % 1000, 0)

    conn.begin()
    cur.execute('INSERT INTO ck(id) VALUES(3); SELECT SLEEP(0.12); INSERT INTO ck(id) VALUES(4)')
    while cur.nextset():
        pass
    conn.commit()
    with connect() as reader:
        a, b = rows(reader.cursor(), 'SELECT b,c FROM ck WHERE id IN(3,4) ORDER BY id')
    check('AC-12 defaults stable within each INSERT', (a[0], b[0]), (a[1], b[1]))
    check('AC-12 same packet inside one transaction', b[0] - a[0] >= datetime.timedelta(milliseconds=100), True)
    cur.execute('CREATE TABLE projected AS SELECT CURRENT_TIMESTAMP(3) AS t,CURRENT_TIME AS h')
    check('AC-11 derived column precision',
          rows(cur, "SELECT DATETIME_PRECISION FROM information_schema.columns WHERE table_schema=DATABASE() "
                    "AND table_name='projected' ORDER BY ordinal_position"), [(3,), (0,)])
    ddl = one(cur, 'SHOW CREATE TABLE ck')[1]
    check('AC-12 default uses replayable MySQL syntax', '::' in ddl, False)
    coarse, fine = one(cur, 'SELECT NOW(3),NOW(6)')
    check('AC-11 precision truncates', coarse, fine.replace(microsecond=fine.microsecond // 1000 * 1000))


def test_greatest_least():
    # covers: SPEC-037/AC-13
    cur.execute('CREATE TABLE gr(a DECIMAL(10,2), b DECIMAL(10,2), '
                'c DECIMAL(10,2) GENERATED ALWAYS AS (GREATEST(a,b)) STORED)')
    cur.execute('INSERT INTO gr(a,b) VALUES(1.75,2.50)')
    check('AC-13 generated column', one(cur, 'SELECT c FROM gr'), (2.5,))
    cur.execute('CREATE TABLE price AS SELECT GREATEST(a,b) AS highest FROM gr')
    check('AC-13 CTAS preserves decimal typmod', one(cur, "SELECT numeric_precision,numeric_scale FROM "
          "information_schema.columns WHERE table_schema=DATABASE() AND table_name='price'"), (10, 2))
    check('AC-13 more than 100 arguments', one(cur, 'SELECT LEAST(' + ','.join(map(str, range(101))) + ')'), (0,))


def test_assignment_order():
    # covers: SPEC-037/AC-14, SPEC-037/AC-15
    cur.execute('CREATE TABLE inv(id INT PRIMARY KEY,a INT DEFAULT 7,b INT DEFAULT 99)')
    cur.execute('INSERT INTO inv VALUES(1,3,4)')
    cur.execute('UPDATE inv SET a=DEFAULT,b=a WHERE id=1')
    with connect() as reader:
        check('AC-14 DEFAULT stays on its original column, b sees the new value',
              one(reader.cursor(), 'SELECT a,b FROM inv'), (7, 7))
    cur.execute('UPDATE inv SET a=3,b=4')
    cur.execute('INSERT INTO inv(id) VALUES(1) ON DUPLICATE KEY UPDATE a=DEFAULT,b=a')
    check('AC-14 upsert reads assigned value', one(cur, 'SELECT a,b FROM inv'), (7, 7))
    check('AC-15 reject dependent volatile expression',
          error(cur, 'UPDATE inv SET a=FLOOR(RAND()*0)+5,b=a'), (1235, '42000'))
    check('AC-15 rejected before writing', one(cur, 'SELECT a,b FROM inv'), (7, 7))
    cur.execute('UPDATE inv SET a=FLOOR(RAND()*0)+5,b=8')
    check('AC-15 independent volatile expression', one(cur, 'SELECT a,b FROM inv'), (5, 8))


def test_sqlstate():
    # covers: SPEC-037/AC-16
    cur.execute('CREATE TABLE ss (id INT PRIMARY KEY, n INT NOT NULL, s VARCHAR(2))')
    cur.execute('CREATE TABLE sc (id INT PRIMARY KEY, p INT, FOREIGN KEY (p) REFERENCES ss (id))')
    cur.execute('INSERT INTO ss VALUES (1, 1, NULL)')
    for name, sql, want in (
            ('1062 duplicate key', 'INSERT INTO ss VALUES (1, 1, NULL)', (1062, '23000')),
            ('1048 not null', 'INSERT INTO ss VALUES (2, NULL, NULL)', (1048, '23000')),
            ('1452 foreign key', 'INSERT INTO sc VALUES (1, 99)', (1452, '23000')),
            ('1406 too long', "INSERT INTO ss VALUES (3, 1, 'abc')", (1406, '22001')),
            ('1054 unknown column', 'SELECT nosuch FROM ss', (1054, '42S22')),
            ('1146 unknown table', 'SELECT * FROM nosuch', (1146, '42S02')),
            ('1064 syntax', 'SELEC 1', (1064, '42000')),
            ('1305 unknown function', 'SELECT nosuch_function(1)', (1305, '42000')),
            ('1050 table exists', 'CREATE TABLE ss (id INT)', (1050, '42S01')),
            ('1060 duplicate column', 'CREATE TABLE sd (a INT, a INT)', (1060, '42S21'))):
        check(f'AC-16 {name}', error(cur, sql), want)

    cur.execute('CREATE TABLE bounds(i INT,v DECIMAL(2,0) AS (i) STORED)')
    check('AC-16 native M1264 uses the wire errno', error(cur, 'INSERT INTO bounds(i) VALUES(123)'), (1264, '22003'))


def test_last_insert_id():
    # covers: SPEC-037/AC-17, SPEC-037/AC-18
    cur.execute('CREATE TABLE up(id INT AUTO_INCREMENT PRIMARY KEY,k INT UNIQUE)')
    cur.execute('INSERT INTO up(k) VALUES(10)')
    check('AC-17 generated id', cur.lastrowid, 1)
    check('AC-17 explicit setter is unsupported', error(cur, 'SELECT LAST_INSERT_ID(88)'), (1305, '42000'))
    check('AC-18 reject the whole mixed batch', error(cur, 'INSERT INTO up(k) VALUES(20),(10) '
          'ON DUPLICATE KEY UPDATE id=LAST_INSERT_ID(id)'), (1305, '42000'))
    check('AC-17 session id survives rejection', one(cur, 'SELECT LAST_INSERT_ID()'), (1,))
    with connect() as reader:
        check('AC-18 committed rows after rejection', rows(reader.cursor(), 'SELECT * FROM up'), [(1, 10)])


def test_functions():
    # covers: SPEC-037/AC-19
    text = 'a中'
    raw = text.encode()
    for n in (224, 256, 384, 512):
        check(f'AC-19 SHA2 {n}', one(cur, 'SELECT SHA2(%s, %s)', (text, n)),
              (hashlib.new(f'sha{n}', raw).hexdigest(),))
    check('AC-19 SHA2 0 is 256', one(cur, 'SELECT SHA2(%s, 0)', (text,)), (hashlib.sha256(raw).hexdigest(),))
    check('AC-19 SHA2 bad length', one(cur, 'SELECT SHA2(%s, 1)', (text,)), (None,))
    check('AC-19 SHA1 SHA', one(cur, 'SELECT SHA1(%s), SHA(%s)', (text, text)), (hashlib.sha1(raw).hexdigest(),) * 2)
    check('AC-19 numeric hash and base64 input', one(cur, 'SELECT SHA1(123),SHA2(123,256),TO_BASE64(123)'),
          (hashlib.sha1(b'123').hexdigest(), hashlib.sha256(b'123').hexdigest(), 'MTIz'))
    cur.execute('CREATE TABLE bl (b BLOB)')
    cur.execute('INSERT INTO bl VALUES (%s)', (b'\x00\xff\x10',))
    check('AC-19 SHA1 of BLOB', one(cur, 'SELECT SHA1(b) FROM bl'), (hashlib.sha1(b'\x00\xff\x10').hexdigest(),))
    long = 'x' * 60
    b64 = base64.b64encode(long.encode()).decode()
    check('AC-19 TO_BASE64 wraps at 76', one(cur, 'SELECT TO_BASE64(%s)', (long,)),
          ('\n'.join(b64[i:i + 76] for i in range(0, len(b64), 76)),))
    check('AC-19 TO_BASE64 utf8', one(cur, 'SELECT TO_BASE64(%s)', (text,)), (base64.b64encode(raw).decode(),))
    check('AC-19 FROM_BASE64', one(cur, "SELECT FROM_BASE64('YQ=='), FROM_BASE64('!!'), FROM_BASE64(NULL)"),
          (b'a', None, None))
    check('AC-19 binary and numeric Base64 input',
          one(cur, "SELECT FROM_BASE64(_binary 'YQ=='), FROM_BASE64(UNHEX('FF')), FROM_BASE64(1234)"),
          (b'a', None, base64.b64decode('1234')))
    check('AC-19 INET_ATON', one(cur, "SELECT INET_ATON('1.2.3.4'), INET_ATON('127.1'), INET_ATON('1.2.3'), "
                                      "INET_ATON('1.2.3.256'), INET_ATON('1.2.3.4.5'), INET_ATON('1.2.3.'), INET_ATON('a')"),
          (16909060, 2130706433, 16908291, None, None, None, None))
    check('AC-19 INET_NTOA', one(cur, 'SELECT INET_NTOA(16909060), INET_NTOA(4294967296), INET_NTOA(NULL)'),
          ('1.2.3.4', None, None))
    check('AC-19 OCT', one(cur, 'SELECT OCT(8), OCT(0), OCT(-1), OCT(NULL)'), ('10', '0', '1777777777777777777777', None))

    check('AC-19 exact lines lack a final newline',
          one(cur, "SELECT LENGTH(TO_BASE64(REPEAT('a',57))),LENGTH(TO_BASE64(REPEAT('a',114)))"), (76, 153))
    for encoded, decoded in [('YQ==Yg==', None), ('YQ=A', None), ('YQ', None), ('YT==', b'a'),
                             ('YQ\v=\f=', b'a'), ('', b'')]:
        check(f'AC-19 base64 {encoded!r}', one(cur, 'SELECT FROM_BASE64(%s)', (encoded,)), (decoded,))
    check('AC-19 empty IPv4', one(cur, "SELECT INET_ATON('')"), (None,))
    check('AC-19 unsigned OCT', one(cur, 'SELECT OCT(18446744073709551615),OCT(9223372036854775808)'),
          (format(2**64 - 1, 'o'), format(2**63, 'o')))


for test in (test_row_alias, test_limit, test_shared_lock, test_delete_target, test_group_levels,
             test_microsecond_week, test_statement_clock, test_greatest_least, test_assignment_order,
             test_sqlstate, test_last_insert_id, test_functions):
    try:
        test()
    except Exception as exc:  # a crash in one group must not hide the others
        failures.append(test.__name__)
        print(f'FAIL {test.__name__}: {type(exc).__name__}: {exc}')
        try:
            conn.rollback()
        except pymysql.MySQLError:
            pass

print(f'{checks - len(failures)}/{checks} checks passed on {version}')
sys.exit(1 if failures else 0)
