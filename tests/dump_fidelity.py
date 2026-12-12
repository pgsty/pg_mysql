#!/usr/bin/env python3
# Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
"""SHOW CREATE TABLE fidelity for MySQL text dumps.

Run only against a disposable pg_mysql instance: it switches the GLOBAL
sql_mode and creates an account.  MYSQL_* selects a MySQL-protocol superuser;
PG* selects a PostgreSQL superuser on the same database (PGDATABASE).  Both
default to the run.sh conventions.  The in-session part needs nothing else.

MYSQLDUMP and MYSQL_CLIENT list Oracle MySQL 5.7 clients, colon-separated and
paired by position; each pair must report the same version.  Every pair dumps
with its default options and replays into another schema name.
MYSQL_REFERENCE_PORT names an Oracle MySQL 5.7.44 server with the same
credentials, where the AUTO_INCREMENT states are built natively.  Acceptance
needs the 5.7.32 and 5.7.44 pairs and the reference; without them the run is
incomplete.

Every check prints one JSON line with its expected and actual value.
Exit 0 = all passed, 1 = failures, 2 = incomplete (acceptance inputs or modules missing).
"""
# covers: SPEC-031/AC-1, SPEC-031/AC-2, SPEC-031/AC-3, SPEC-031/AC-4
# covers: SPEC-031/AC-5, SPEC-031/AC-6, SPEC-031/AC-7, SPEC-031/AC-8, SPEC-031/AC-9
import json
import os
import re
import subprocess
import sys
import uuid

try:
    import psycopg2
    from psycopg2 import sql
    import pymysql
except ImportError as exc:
    print(json.dumps({'check': 'setup', 'passed': None, 'skip': str(exc)}))
    sys.exit(2)

HOST = os.getenv('MYSQL_HOST', '127.0.0.1')
PORT = int(os.getenv('MYSQL_PORT', '3306'))
USER = os.getenv('MYSQL_USER', 'postgres')
PASSWORD = os.getenv('MYSQL_PASSWORD', '')
MYSQLDUMP = os.getenv('MYSQLDUMP', '')
MYSQL_CLIENT = os.getenv('MYSQL_CLIENT', '')
REFERENCE_PORT = os.getenv('MYSQL_REFERENCE_PORT')
SCHEMA = 'dump031_' + uuid.uuid4().hex[:10]
SCRATCH = SCHEMA + '_s'        # in-session replays; the dumped schema stays untouched
BACKUP = 'bk' + SCHEMA[-10:]   # an account with SELECT on the dumped schema only
BACKUP_PASSWORD = 'Bk-' + uuid.uuid4().hex[:12]

# One set of awkward strings for defaults, column comments and table comments.
STRINGS = {'bs': 'two\\new', 'q': "it's", 'crlf': 'a\r\nb',
           'cast': 'a::character varying example', 'seq': 'nextval('}
COMMENTS = dict(STRINGS, long=('x\\\r\n\'' * 200))   # 1,000 characters, past any varchar(512) view
# One table per default, so a SHOW CREATE failure on one hides no other; CHAR is
# compared with the source row, VARCHAR and binary also with fixed bytes.
DEFAULTS = dict({'df_' + k: {'v': v.encode().hex().upper()} for k, v in STRINGS.items()},
                df_bin={'b': '00FF'}, df_null={})
DEFAULT_COLUMNS = {'df_bin': ['b'], 'df_null': ['v']}   # others: ['v', 'c']; pg_mysql has no HEX(timestamp)
TIME_VALUE = '12:34:56.123456'  # rounds to a different value at every precision 0..6
TEMPORAL = dict([('id', 'int(11)'), ('t_bare', 'time')]
                + [('t%d' % p, 'time(%d)' % p if p else 'time') for p in range(7)]
                + [('dt_bare', 'datetime'), ('ts_bare', 'timestamp')]
                + [('%s%d' % (k, p), name + ('(%d)' % p if p else ''))
                   for k, name in [('dt', 'datetime'), ('ts', 'timestamp')] for p in range(7)])
TIME_DEFAULTS = ['ts6', 'ts3', 't6', 'd']   # tdf031 constants; cur is CURRENT_TIMESTAMP(3)
NATIVE = {'id': 'int(11)', 't': 'time(6)', 'ts': 'datetime(6)', 'dtd': 'datetime(6)'}   # PG DDL, typmod -1
TYPES = {'types031': {'id': 'int(11)', 'tu': 'tinyint unsigned', 'tb': 'tinyint(1)',
                      'tbu': 'tinyint(1) unsigned', 'iu': 'int unsigned', 'bi': 'bigint',
                      'v': 'varchar(10)'},
         'ai_uint_max': {'id': 'int unsigned', 'note': 'int(11)'},
         'temporal': TEMPORAL, 'native_time': NATIVE}
BOUNDS = {'smallint': 32767, 'int': 2147483647, 'bigint': 9223372036854775807}
SERIAL = {'smallint': 'smallserial', 'int': 'serial', 'bigint': 'bigserial'}
STATES = ('max', 'near', 'gone')   # max allocated / max-1 allocated / max allocated then deleted
AUTO_TABLES = ['%s_%s_%s' % (kind, t, s) for kind in ('ai', 'ser') for t in BOUNDS for s in STATES]
# A refused allocation: duplicate key, out of range, or an exhausted sequence.  A domain
# CHECK failure (3819) counts only on the UNSIGNED table, where the domain is the bound.
REFUSED = {1062, 1264, 1467, 1690}
EXHAUSTED = 'reached maximum value of sequence'
DOMAIN_BOUND = {'ai_uint_max'}
# The one stderr line a default mysqldump prints on pg_mysql (IDEA-0030); exit code unaffected.
TABLESPACES = re.compile(r"mysqldump: Error: 'column \"files\.\w+\" must appear in the GROUP BY clause "
                         r"or be used in an aggregate function' when trying to dump tablespaces")
REQUIRED = ('5.7.32', '5.7.44')
DYNAMIC = re.compile(r'(CURRENT_TIMESTAMP|LOCALTIMESTAMP|now)\(3\)')
CHECK_LITERAL = 'a\r\nb\\c'
HEAP = {'enable_indexscan': 'off', 'enable_indexonlyscan': 'off', 'enable_bitmapscan': 'off'}
PLANS = {'default': {}, 'heap': HEAP,
         'bitmap': {'enable_seqscan': 'off', 'enable_indexscan': 'off', 'enable_indexonlyscan': 'off'},
         'generic': {'plan_cache_mode': 'force_generic_plan'},
         'generic_heap': dict(HEAP, plan_cache_mode='force_generic_plan')}
CHECKS = {'ord_alter': ['chk 031', 'ck_a', 'ck_z', 'pg_mysql_domain_user', 'pgxmysqlxdomainx031'],
          'ck031': ['ck_s'], 'aig031': ['pg_mysql_domain_deadbeef']}   # MySQL-syntax CHECKs, by name
CONSTRAINT_TABLES = ['ord_alter', 'xfk031', 'ck031', 'pfk031', 'aig031']   # AC-9 round-trip comparison
codes = {}         # AC-5: raw error codes of the last probe per table
failures = 0
allocations = {}   # AC-5: pg_mysql allocations after the 5.7.44 round trip, for the reference


def report(check, expected, actual, **extra):
    global failures
    passed = actual == expected
    failures += not passed
    print(json.dumps(dict(check=check, passed=passed, expected=expected, actual=actual, **extra),
                     default=str, ensure_ascii=False), flush=True)
    return passed


def guarded(check, fn, *args):
    try:
        return fn(*args)
    except Exception as exc:     # report and continue with the next check
        report(check, 'no error', repr(exc))
        return None


def mysql(port=PORT, database=None, sql_mode=None, user=USER, password=PASSWORD):
    conn = pymysql.connect(host=HOST, port=port, user=user, password=password,
                           charset='utf8mb4', autocommit=True)
    if database:
        run(conn, 'USE `%s`' % database)
    if sql_mode is not None:
        run(conn, 'SET SESSION sql_mode=%s', (sql_mode,))
    return conn


def run(conn, statement, args=None):
    with conn.cursor() as cur:
        cur.execute(statement, args)
        return cur.fetchall()


pg = psycopg2.connect(dbname=os.getenv('PGDATABASE', 'postgres'))
pg.autocommit = True


def pgq(statement, args=None):
    with pg.cursor() as cur:
        cur.execute(statement, args)
        return cur.fetchall() if cur.description else []


def guard_name(column):
    """The name make_identity_column gives a column's domain guard (hashtext == hash_bytes)."""
    return pgq("SELECT 'pg_mysql_domain_' || lpad(to_hex(hashtext(%s)), 8, '0')", (column,))[0][0]


def pg_table(schema, ddl):
    """Native PG DDL on schema {}: typmod -1 columns, serial defaults, CHECKs."""
    pgq(sql.SQL(ddl).format(sql.Identifier(schema)))


def show_create(conn, table, schema=None):
    name = '`%s`.`%s`' % (schema, table) if schema else '`%s`' % table
    return run(conn, 'SHOW CREATE TABLE ' + name)[0][1]


def replay(conn, table, copy, schema=SCRATCH):
    """Execute the DDL SHOW CREATE TABLE printed in this session, under a new name."""
    ddl = show_create(conn, table)
    head = 'CREATE TABLE `%s`' % table
    if not ddl.startswith(head):
        raise ValueError(ddl)
    run(conn, 'CREATE TABLE `%s`.`%s`%s' % (schema, copy, ddl[len(head):]))
    return ddl


def column_names(ddl):
    return [n.replace('``', '`') for n in re.findall(r'^  `((?:[^`]|``)+)` ', ddl, re.M)]


def ddl_column(ddl, column):
    """The DDL text of one column after its name, or None."""
    prefix = '  `%s` ' % column
    return next((l[len(prefix):].rstrip(',') for l in ddl.splitlines() if l.startswith(prefix)), None)


def ddl_type(ddl, column):
    """The column's type: its DDL text up to the first column attribute."""
    line = ddl_column(ddl, column)
    if line is None:
        return None
    return re.match(r'(.*?)(?: (?:NOT NULL|NULL|DEFAULT|AUTO_INCREMENT|COMMENT|COLLATE|'
                    r'CHARACTER SET|GENERATED|ON UPDATE)\b.*)?$', line).group(1)


def precision(type_text):
    if re.match(r'(time|timestamp|datetime)\b', type_text):
        m = re.search(r'\((\d)\)', type_text)
        return int(m.group(1)) if m else 0
    return None


def rows(conn, schema, table):
    with conn.cursor() as cur:
        cur.execute('SELECT * FROM `%s`.`%s`' % (schema, table))
        names = [d[0] for d in cur.description]
        return sorted((dict(zip(names, r)) for r in cur.fetchall()), key=repr)


def hex_defaults(conn, schema, table, row_id):
    cols = next((c for name, c in DEFAULT_COLUMNS.items() if table.startswith(name)),   # copies
                ['v', 'c'])                                                             # carry a suffix
    got = run(conn, 'SELECT %s FROM `%s`.`%s` WHERE id=%d'
              % (','.join('HEX(%s)' % c for c in cols), schema, table, row_id))
    return dict(zip(cols, got[0])) if got else None


def expected_defaults(conn, table):
    """The source's default row, with the fixed bytes where they are known."""
    return dict(hex_defaults(conn, SCHEMA, table, 1) or {}, **DEFAULTS[table])


def comments(schema):
    """Full table and column comments from the PG catalog (the views cut them at 512)."""
    found = {}
    for table, comment in pgq("SELECT c.relname, obj_description(c.oid, 'pg_class') FROM pg_class c "
                              "JOIN pg_namespace n ON n.oid = c.relnamespace "
                              "WHERE n.nspname = %s AND c.relkind IN ('r', 'p')", (schema,)):
        found[table] = {'table': comment, 'columns': {}}
    for table, column, comment in pgq(
            "SELECT c.relname, a.attname, col_description(c.oid, a.attnum) FROM pg_attribute a "
            "JOIN pg_class c ON c.oid = a.attrelid JOIN pg_namespace n ON n.oid = c.relnamespace "
            "WHERE n.nspname = %s AND c.relkind IN ('r', 'p') AND a.attnum > 0 AND NOT a.attisdropped",
            (schema,)):
        found[table]['columns'][column] = comment
    return found


def constraints(schema, table):
    """Each user CHECK's enforcement and text; each foreign key's state and referenced table."""
    # A fixture's real domain guard is the enforced CHECK on an identity column named as
    # make_identity_column names it (hash_bytes of the column name, which hashtext computes).
    found = pgq("SELECT k.contype, k.conname, rn.nspname, r.relname, k.conenforced, pg_get_constraintdef(k.oid), "
                "EXISTS (SELECT FROM pg_attribute a WHERE a.attrelid = k.conrelid AND a.attnum = k.conkey[1] "
                "  AND a.attidentity <> '' AND k.contype = 'c' AND k.conenforced "
                "  AND k.conname = 'pg_mysql_domain_' || lpad(to_hex(hashtext(a.attname::text)), 8, '0')) "
                "FROM pg_constraint k "
                "JOIN pg_class c ON c.oid = k.conrelid JOIN pg_namespace n ON n.oid = c.relnamespace "
                "LEFT JOIN pg_class r ON r.oid = k.confrelid LEFT JOIN pg_namespace rn ON rn.oid = r.relnamespace "
                "WHERE n.nspname = %s AND c.relname = %s AND k.contype IN ('c', 'f')", (schema, table))
    pending = pgq('SELECT constraint_name, referenced_table_schema, referenced_table_name '
                  'FROM mysql.pending_foreign_keys WHERE table_schema = %s AND table_name = %s', (schema, table))
    return {'checks': {n: [e, d] for t, n, _, _, e, d, g in found if t == 'c' and not g},
            'foreign keys': dict([(n, ['bound', s, r]) for t, n, s, r, _, _, _ in found if t == 'f']
                                 + [(n, ['pending', s, r]) for n, s, r in pending])}


def retarget(found, target):
    """The expected constraints after a replay into target: same-schema references move."""
    found['foreign keys'] = {k: [st, target if s == SCHEMA else s, r]
                             for k, (st, s, r) in found['foreign keys'].items()}
    return found


def typmods(schema):
    return {'%s.%s' % (r[0], r[1]): [r[2], r[3]] for r in pgq(
        "SELECT c.relname, a.attname, format_type(a.atttypid, NULL), a.atttypmod "
        "FROM pg_attribute a JOIN pg_class c ON c.oid = a.attrelid "
        "JOIN pg_namespace n ON n.oid = c.relnamespace WHERE n.nspname = %s "
        "AND c.relkind IN ('r', 'p') AND a.attnum > 0 AND NOT a.attisdropped", (schema,))}


def replayed(mods):
    """A restored column keeps its effective precision: PG typmod -1 becomes 6, and the
    mysql.datetime domain comes back as its base type."""
    base = {'mysql.datetime': 'timestamp without time zone', 'datetime': 'timestamp without time zone'}
    native = ('time without time zone', 'timestamp without time zone', 'timestamp with time zone')
    return {k: [base.get(t, t), 6 if m < 0 and base.get(t, t) in native else m] for k, (t, m) in mods.items()}


def sequences(schema):
    names = [r[0] for r in pgq('SELECT sequencename FROM pg_sequences WHERE schemaname = %s '
                               'ORDER BY 1', (schema,))]
    return {n: list(pgq(sql.SQL('SELECT last_value, is_called FROM {}').format(
        sql.Identifier(schema, n)))[0]) for n in names}


def refused(code, message, domain):
    return code in REFUSED or EXHAUSTED in message or (domain and code == 3819)


def probe(conn, qualified, domain=False):
    """Two automatic allocations: the new id, or 'error' when one was refused with no row.
    The raw error codes are kept in codes[qualified]."""
    codes[qualified] = []
    outcome = []
    for _ in range(2):
        before = {r[0] for r in run(conn, 'SELECT id FROM ' + qualified)}
        try:
            run(conn, 'INSERT INTO %s(note) VALUES(9)' % qualified)
            error = None
        except pymysql.MySQLError as exc:
            error = list(exc.args[:2])
            codes[qualified].append(error[0])
        added = sorted({r[0] for r in run(conn, 'SELECT id FROM ' + qualified)} - before)
        if error is not None and not added and refused(*error, domain):
            outcome.append('error')
        elif error is None and len(added) == 1:
            outcome.append(added[0])
        else:
            outcome.append({'error': error, 'added': added})
    return outcome


def expected_probe(table):
    kind, t, state = table.split('_')
    return ['error', 'error'] if state == 'max' else [BOUNDS[t], 'error']


def build(c):
    run(c, 'CREATE DATABASE `%s`' % SCHEMA)
    run(c, 'CREATE DATABASE `%s`' % SCRATCH)
    run(c, 'USE `%s`' % SCHEMA)
    # AC-1: a rewritten first column, a dropped middle column, a wide table;
    # several indexes, foreign keys and CHECKs so every catalog loop has an order.
    run(c, 'CREATE TABLE ord_parent(id INT PRIMARY KEY)')
    run(c, 'INSERT INTO ord_parent VALUES(11),(33)')
    run(c, 'CREATE TABLE ord_alter(z INT NOT NULL, m INT NOT NULL, a INT NOT NULL, PRIMARY KEY(m), '
           'KEY k_z(z), KEY k_a(a), UNIQUE KEY u_za(z,a), '
           'CONSTRAINT fk_z FOREIGN KEY(z) REFERENCES ord_parent(id), '
           'CONSTRAINT fk_a FOREIGN KEY(a) REFERENCES ord_parent(id))')
    run(c, 'INSERT INTO ord_alter VALUES(11,22,33)')
    run(c, 'ALTER TABLE ord_alter MODIFY z INT NOT NULL DEFAULT 0')
    # AC-9: MySQL-syntax CHECKs (pg_mysql makes them NOT ENFORCED), some with awkward names.
    for name, expr in (('ck_z', 'z > 0'), ('ck_a', 'a > 0'), ('chk 031', 'm > 0'),
                       ('pgxmysqlxdomainx031', 'a < 1000'), ('pg_mysql_domain_user', 'z < 1000')):
        run(c, 'ALTER TABLE ord_alter ADD CONSTRAINT `%s` CHECK (%s)' % (name, expr))
    run(c, 'CREATE TABLE ck031(id INT PRIMARY KEY, `div` VARCHAR(20), CONSTRAINT ck_s CHECK (`div` <> %s))',
        (CHECK_LITERAL,))   # a reserved column name and an awkward literal
    # AC-9: a user CHECK named like a domain guard, next to the real guard of an UNSIGNED identity.
    run(c, 'CREATE TABLE aig031(id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY, note INT, '
           'CONSTRAINT pg_mysql_domain_deadbeef CHECK (id > 0))')
    run(c, 'INSERT INTO aig031(note) VALUES(1)')
    # AC-9: a pending foreign key to a same-schema table that does not exist yet.
    run(c, 'SET FOREIGN_KEY_CHECKS=0')
    run(c, 'CREATE TABLE pfk031(id INT PRIMARY KEY, pid INT, '
           'CONSTRAINT fk_pending FOREIGN KEY(pid) REFERENCES missing031(id))')
    run(c, 'INSERT INTO pfk031 VALUES(1,999)')
    run(c, 'SET FOREIGN_KEY_CHECKS=1')
    # AC-9: a foreign key into another schema keeps its schema after replay.
    run(c, 'CREATE TABLE `%s`.xparent(id INT PRIMARY KEY)' % SCRATCH)
    run(c, 'INSERT INTO `%s`.xparent VALUES(5)' % SCRATCH)
    run(c, 'CREATE TABLE xfk031(id INT PRIMARY KEY, p INT, '
           'CONSTRAINT fk_x FOREIGN KEY(p) REFERENCES `%s`.xparent(id))' % SCRATCH)
    run(c, 'INSERT INTO xfk031 VALUES(1,5)')
    run(c, 'CREATE TABLE ord_gap(a INT, b INT, c INT)')
    run(c, 'ALTER TABLE ord_gap DROP COLUMN b')
    run(c, 'ALTER TABLE ord_gap ADD COLUMN d INT')
    run(c, 'INSERT INTO ord_gap VALUES(1,3,4)')
    run(c, 'ALTER TABLE ord_gap MODIFY a INT DEFAULT 0')
    run(c, 'CREATE TABLE ord_wide(%s)' % ', '.join('c%03d INT' % i for i in range(1, 385)))
    run(c, 'INSERT INTO ord_wide VALUES(%s)' % ','.join(str(i) for i in range(1, 385)))
    run(c, 'ALTER TABLE ord_wide MODIFY c001 INT DEFAULT 0')
    # AC-2
    spec = {'t': 'TIME', 'dt': 'DATETIME', 'ts': 'TIMESTAMP'}
    null = {'t': '', 'dt': '', 'ts': ' NULL DEFAULT NULL'}
    cols = [(col, '%s%s%s' % (spec[k], '(%s)' % col[len(k):] if col[len(k):].isdigit() else '', null[k]))
            for col in list(TEMPORAL)[1:] for k in [re.match('[a-z]+', col).group(0)]]
    run(c, 'CREATE TABLE temporal(id INT PRIMARY KEY, %s)' % ', '.join('%s %s' % kv for kv in cols))
    run(c, 'INSERT INTO temporal(id, %s) VALUES(1, %s)' % (
        ', '.join(col for col, _ in cols),
        ', '.join("'%s'" % TIME_VALUE if col.startswith('t') and not col.startswith('ts')
                  else "'2026-12-02 %s'" % TIME_VALUE for col, _ in cols)))
    pg_table(SCHEMA, 'CREATE TABLE {}.native_time(id int PRIMARY KEY, t time, ts timestamp, dtd mysql.datetime)')
    pgq(sql.SQL('INSERT INTO {}.native_time VALUES (1, %s, %s, %s)').format(sql.Identifier(SCHEMA)),
        (TIME_VALUE, '2026-12-02 ' + TIME_VALUE, '2026-12-02 ' + TIME_VALUE))
    # AC-3, AC-4
    for k, v in STRINGS.items():
        run(c, 'CREATE TABLE df_%s(id INT PRIMARY KEY, v VARCHAR(40) DEFAULT %%s, c CHAR(40) DEFAULT %%s)' % k,
            (v, v))
    for k, v in COMMENTS.items():
        run(c, 'CREATE TABLE cm_%s(id INT PRIMARY KEY COMMENT %%s, v INT COMMENT %%s) COMMENT=%%s' % k,
            (v, v, v))
    run(c, "CREATE TABLE df_bin(id INT PRIMARY KEY, b VARBINARY(4) DEFAULT X'00ff')")
    run(c, 'CREATE TABLE df_null(id INT PRIMARY KEY, ts TIMESTAMP NULL DEFAULT NULL, v VARCHAR(10) DEFAULT NULL)')
    for table in DEFAULTS:
        run(c, 'INSERT INTO %s(id) VALUES(1)' % table)
    run(c, "CREATE TABLE tdf031(id INT PRIMARY KEY, "
           "ts6 TIMESTAMP(6) NOT NULL DEFAULT '2026-12-02 12:34:56.123456', "
           "ts3 TIMESTAMP(3) NOT NULL DEFAULT '2026-12-02 12:34:56.123', "
           "t6 TIME(6) DEFAULT '12:34:56.123456', d DATE DEFAULT '2026-12-02', "
           "cur TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3))")
    run(c, 'INSERT INTO tdf031(id) VALUES(1)')
    # AC-6: every byte value through the default (non-hex) data escaping.
    run(c, 'CREATE TABLE bin031(id INT PRIMARY KEY, b VARBINARY(256), lb BLOB, s VARCHAR(64))')
    run(c, "INSERT INTO bin031 VALUES(1, X'{0}', X'{0}', %s)".format(bytes(range(256)).hex()),
        ('%s|%s|%s' % (STRINGS['bs'], STRINGS['q'], STRINGS['crlf']),))
    # AC-5: identity columns through MySQL, serial columns through PG.
    for t, top in BOUNDS.items():
        for state in STATES:
            value = top - 1 if state == 'near' else top
            ai, ser = 'ai_%s_%s' % (t, state), 'ser_%s_%s' % (t, state)
            run(c, 'CREATE TABLE %s(id %s AUTO_INCREMENT PRIMARY KEY, note INT)' % (ai, t.upper()))
            run(c, 'INSERT INTO %s VALUES(1,0),(%d,0)' % (ai, value))   # the trigger advances the identity
            pg_table(SCHEMA, 'CREATE TABLE {}.%s(id %s PRIMARY KEY, note int)' % (ser, SERIAL[t]))
            target = sql.Identifier(SCHEMA, ser)
            pgq(sql.SQL('INSERT INTO {} VALUES (1, 0), (%s, 0)').format(target), (value,))
            pgq('SELECT setval(pg_get_serial_sequence(%s, %s), %s, true)', ('%s.%s' % (SCHEMA, ser), 'id', value))
            if state == 'gone':
                run(c, 'DELETE FROM %s WHERE id=%d' % (ai, top))
                pgq(sql.SQL('DELETE FROM {} WHERE id = %s').format(target), (top,))
    run(c, 'CREATE TABLE ai_uint_max(id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY, note INT)')
    run(c, 'INSERT INTO ai_uint_max VALUES(1,0),(4294967295,0)')
    # AC-7
    run(c, 'CREATE TABLE types031(id INT PRIMARY KEY, tu TINYINT UNSIGNED, tb TINYINT(1), '
           'tbu TINYINT(1) UNSIGNED, iu INT UNSIGNED, bi BIGINT, v VARCHAR(10))')
    # AC-8: an ON UPDATE CURRENT_TIMESTAMP table without AUTO_INCREMENT.
    run(c, 'CREATE TABLE ou031(id INT PRIMARY KEY, '
           'ts TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP)')
    run(c, 'INSERT INTO ou031(id) VALUES(1)')
    # AC-6: a serial column on an unindexed table; lives in the scratch schema.
    pg_table(SCRATCH, 'CREATE TABLE {}.scan031(id serial, note int)')
    pgq(sql.SQL('INSERT INTO {}.scan031(note) SELECT g FROM generate_series(1, 1000) g').format(
        sql.Identifier(SCRATCH)))
    # AC-3: a default that uses the column's own sequence but is not AUTO_INCREMENT.
    pg_table(SCRATCH, 'CREATE TABLE {}.ai_expr031(id bigserial, note int)')
    pgq(sql.SQL('ALTER TABLE {} ALTER COLUMN id SET DEFAULT nextval({}::regclass) + 100').format(
        sql.Identifier(SCRATCH, 'ai_expr031'), sql.Literal('%s.ai_expr031_id_seq' % SCRATCH)))
    # AC-9: enforced CHECKs, which only PG DDL can create; one is named like a domain guard and
    # casts an expression of the identity column, not the column itself.
    pg_table(SCRATCH, 'CREATE TABLE {}.nck031(id bigint GENERATED BY DEFAULT AS IDENTITY, a int, '
                      'CONSTRAINT nck CHECK (a > 0), CONSTRAINT %s '
                      'CHECK (NULLIF(id, 7)::mysql."int unsigned" IS NOT NULL))' % guard_name('id'))
    # ... and domain CHECKs of the guard's form: beside a TINYINT identity's real guard, and on a
    # BIGINT identity that has no guard at all.
    for table, mysql_type, domain in (('tgd031', 'TINYINT', 'tinyint unsigned'), ('bgd031', 'BIGINT', 'int unsigned')):
        run(c, 'CREATE TABLE `%s`.%s(id %s AUTO_INCREMENT PRIMARY KEY, note INT)' % (SCRATCH, table, mysql_type))
        pg_table(SCRATCH, 'ALTER TABLE {}.%s ADD CONSTRAINT pg_mysql_domain_deadbeef '
                          'CHECK ((id)::mysql."%s" IS NOT NULL)' % (table, domain))
    # AC-9: the guard's name follows RENAME COLUMN; CHANGE keeps the column's user CHECKs.
    run(c, 'CREATE TABLE `%s`.ren031(old_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY, note INT)' % SCRATCH)
    run(c, 'ALTER TABLE `%s`.ren031 RENAME COLUMN old_id TO id' % SCRATCH)
    run(c, 'CREATE TABLE `%s`.chg031(id TINYINT AUTO_INCREMENT PRIMARY KEY, note INT)' % SCRATCH)
    pg_table(SCRATCH, 'ALTER TABLE {}.chg031 ADD CONSTRAINT pg_mysql_domain_deadbeef '
                      'CHECK ((id)::mysql."tinyint unsigned" IS NOT NULL)')
    run(c, 'ALTER TABLE `%s`.chg031 CHANGE id new_id TINYINT AUTO_INCREMENT' % SCRATCH)
    # AC-8: a user trigger, kept out of the dumped schema (its body is PG, not MySQL).
    pg_table(SCRATCH, 'CREATE TABLE {}.trg031(id int)')
    pg_table(SCRATCH, 'CREATE FUNCTION {}.user_trg() RETURNS trigger LANGUAGE plpgsql '
                      'AS $$BEGIN RETURN NEW; END$$')
    for name in ('user_trg', 'pg_mysql_auto_increment'):   # a user trigger may take an internal name
        pgq(sql.SQL('CREATE TRIGGER {} BEFORE INSERT ON {} FOR EACH ROW EXECUTE FUNCTION {}()').format(
            sql.Identifier(name), sql.Identifier(SCRATCH, 'trg031'), sql.Identifier(SCRATCH, 'user_trg')))
    for schema in (SCHEMA, SCRATCH):
        for (table,) in pgq("SELECT relname FROM pg_class c JOIN pg_namespace n ON n.oid = c.relnamespace "
                            "WHERE n.nspname = %s AND c.relkind = 'r'", (schema,)):
            pgq(sql.SQL('ALTER TABLE {} OWNER TO {}').format(
                sql.Identifier(schema, table), sql.Identifier(USER)))


def check_order():
    """AC-1: one DDL text under every plan, columns in SELECT * order."""
    for table in ('ord_alter', 'ord_gap', 'ord_wide'):
        texts, wrong = set(), {}
        for plan, settings in PLANS.items():
            conn = mysql(database=SCHEMA)
            try:
                for name, value in settings.items():
                    run(conn, 'SELECT set_config(%s, %s, false)', (name, value))
                # 7 default calls pass plpgsql's custom-plan phase; heap settings disable
                # catalog index scans, so the wide table takes ~45 s per call there.
                calls = 7 if plan == 'default' else 1 if table == 'ord_wide' and 'heap' in plan else 2
                ddls = [show_create(conn, table) for _ in range(calls)]
                with conn.cursor() as cur:
                    cur.execute('SELECT * FROM `%s` LIMIT 0' % table)
                    names = [d[0] for d in cur.description]
            finally:
                conn.close()
            texts.update(ddls)
            for ddl in ddls:
                if column_names(ddl) != names:
                    wrong[plan] = column_names(ddl)[:8]
        report('AC-1 %s: SHOW CREATE identical across plans and calls' % table, 1, len(texts))
        report('AC-1 %s: DDL column order equals SELECT *' % table, {}, wrong)


def check_temporal(c):
    """AC-2: SHOW CREATE keeps the precision; replay keeps typmod and value."""
    for table, types in (('temporal', TEMPORAL), ('native_time', NATIVE)):
        ddl = show_create(c, table)
        report('AC-2 %s: temporal types in SHOW CREATE' % table, types,
               {col: ddl_type(ddl, col) for col in types})
        if guarded('AC-2 %s: in-session replay' % table, replay, c, table, table) is None:
            continue
        run(c, 'INSERT INTO `%s`.`%s` SELECT * FROM `%s`' % (SCRATCH, table, table))
        source = {k.split('.', 1)[1]: v for k, v in replayed(typmods(SCHEMA)).items()
                  if k.startswith(table + '.')}
        copy = {k.split('.', 1)[1]: v for k, v in typmods(SCRATCH).items() if k.startswith(table + '.')}
        report('AC-2 %s: replayed typmods' % table, source, copy)
        report('AC-2 %s: replayed values' % table, rows(c, SCHEMA, table), rows(c, SCRATCH, table))


def time_defaults(conn, schema, table, row_id):
    got = run(conn, 'SELECT %s FROM `%s`.`%s` WHERE id=%d' % (', '.join(TIME_DEFAULTS), schema, table, row_id))
    return dict(zip(TIME_DEFAULTS, got[0])) if got else None


def compare_time_defaults(conn, label, schema, table):
    """AC-3: constant time defaults keep their microseconds; CURRENT_TIMESTAMP(3) stays dynamic."""
    line = ddl_column(show_create(conn, table, schema), 'cur')
    default = re.search(r'\bDEFAULT (.+)$', line or '')   # the default ends the column definition
    report('AC-3 %s tdf031: dynamic default after replay' % label,
           [ddl_column(show_create(conn, 'tdf031', SCHEMA), 'cur'), True],
           [line, bool(default and DYNAMIC.fullmatch(default.group(1)))])
    run(conn, 'INSERT INTO `%s`.`%s`(id) VALUES(2)' % (schema, table))
    report('AC-3 %s tdf031: constant time defaults after replay' % label,
           time_defaults(conn, SCHEMA, 'tdf031', 1), time_defaults(conn, schema, table, 2))


def check_literals(label, sql_mode):
    """AC-3, AC-4: defaults and comments survive SHOW CREATE executed in the same session."""
    conn = mysql(database=SCHEMA, sql_mode=sql_mode)
    try:
        for table in DEFAULTS:
            copy = '%s_%s' % (table, label)
            ddl = guarded('AC-3 %s: replay %s' % (label, table), replay, conn, table, copy)
            if ddl is None:
                continue
            report('AC-3 %s %s: no AUTO_INCREMENT' % (label, table), False, 'AUTO_INCREMENT' in ddl)
            if table == 'df_null':
                lines = {col: ddl_column(ddl, col) for col in ('ts', 'v')}
                report('AC-3 %s df_null: explicit DEFAULT NULL without a cast' % label,
                       {col: True for col in lines},
                       {col: 'DEFAULT NULL' in (l or '') and '::' not in (l or '') for col, l in lines.items()},
                       lines=lines)
            run(conn, 'INSERT INTO `%s`.`%s`(id) VALUES(1)' % (SCRATCH, copy))
            report('AC-3 %s %s: replayed default bytes' % (label, table), expected_defaults(conn, table),
                   hex_defaults(conn, SCRATCH, copy, 1))
        copy = 'tdf031_' + label
        ddl = guarded('AC-3 %s: replay tdf031' % label, replay, conn, 'tdf031', copy)
        if ddl is not None:
            report('AC-3 %s tdf031: no PG cast in DDL' % label, False, '::' in ddl, ddl=ddl)
            guarded('AC-3 %s: tdf031 defaults' % label, compare_time_defaults, conn, label, SCRATCH, copy)
        for k, v in COMMENTS.items():
            copy = 'cm_%s_%s' % (k, label)
            guarded('AC-4 %s: replay cm_%s' % (label, k), replay, conn, 'cm_' + k, copy)
            report('AC-4 %s: comments of cm_%s' % (label, k),
                   {'table': v, 'columns': {'id': v, 'v': v}}, comments(SCRATCH).get(copy))
    finally:
        conn.close()


def auto_increment_option(conn, table):
    try:
        m = re.search(r'AUTO_INCREMENT=(\d+)', show_create(conn, table, SCHEMA))
        return int(m.group(1)) if m else None
    except pymysql.MySQLError as exc:
        return repr(exc)


def check_auto_increment(c):
    """AC-5: the table option stays within the sequence; replay keeps the exhausted state."""
    for table in AUTO_TABLES + ['ai_uint_max']:
        ddl = guarded('AC-5 %s: SHOW CREATE' % table, show_create, c, table)
        if ddl is None:
            continue
        if table != 'ai_uint_max':   # domain columns may show the base sequence's next value
            m = re.search(r'AUTO_INCREMENT=(\d+)', ddl)
            report('AC-5 %s: AUTO_INCREMENT option' % table, BOUNDS[table.split('_')[1]],
                   int(m.group(1)) if m else None)
        if guarded('AC-5 %s: in-session replay' % table, replay, c, table, table) is None:
            continue
        run(c, 'INSERT INTO `%s`.`%s` SELECT * FROM `%s`' % (SCRATCH, table, table))
        copy = '`%s`.`%s`' % (SCRATCH, table)
        report('AC-5 %s: allocations after replay' % table,
               ['error', 'error'] if table == 'ai_uint_max' else expected_probe(table),
               probe(c, copy, table in DOMAIN_BOUND), codes=codes[copy])
    ddl = show_create(c, 'ai_expr031', SCRATCH)
    report('AC-3 nextval(own sequence) + 100: a DEFAULT, not AUTO_INCREMENT', [False, True],
           ['AUTO_INCREMENT' in ddl, 'DEFAULT' in (ddl_column(ddl, 'id') or '')], ddl=ddl)


def check_backup(c):
    """AC-5: an account with SELECT on the schema reads the owner's AUTO_INCREMENT."""
    # pg_mysql's GRANT takes PG syntax: the schema and its tables, no sequence.
    run(c, 'CREATE USER %s IDENTIFIED BY %%s' % BACKUP, (BACKUP_PASSWORD,))
    run(c, 'GRANT USAGE ON SCHEMA %s TO %s' % (SCHEMA, BACKUP))
    run(c, 'GRANT SELECT ON ALL TABLES IN SCHEMA %s TO %s' % (SCHEMA, BACKUP))
    conn = mysql(database=SCHEMA, user=BACKUP, password=BACKUP_PASSWORD)
    try:
        report('AC-5 SELECT-only account: AUTO_INCREMENT equals the owner\'s',
               {t: auto_increment_option(c, t) for t in AUTO_TABLES},
               {t: auto_increment_option(conn, t) for t in AUTO_TABLES})
    finally:
        conn.close()


def check_types(c):
    """AC-7: one type text across SHOW CREATE, SHOW [FULL] COLUMNS and information_schema."""
    for table, types in TYPES.items():
        ddl = show_create(c, table)
        short = {r[0]: r[1] for r in run(c, 'SHOW COLUMNS FROM `%s`' % table)}
        full = {r[0]: r[1] for r in run(c, 'SHOW FULL COLUMNS FROM `%s`' % table)}
        info = {r[0]: list(r[1:]) for r in run(
            c, 'SELECT column_name, column_type, data_type, datetime_precision FROM '
               'information_schema.columns WHERE table_schema=%s AND table_name=%s', (SCHEMA, table))}
        expected = {col: [t, t, t, t, re.match(r'[a-z]+', t).group(0), precision(t)]
                    for col, t in types.items()}
        actual = {col: [ddl_type(ddl, col), short.get(col), full.get(col)]
                  + info.get(col, [None, None, None]) for col in types}
        report('AC-7 %s: type text per surface' % table, expected, actual,
               order='SHOW CREATE, SHOW COLUMNS, SHOW FULL COLUMNS, COLUMN_TYPE, DATA_TYPE, DATETIME_PRECISION')


def outcome(conn, statement):
    try:
        return ['rows', [list(r) for r in run(conn, statement)]]
    except pymysql.MySQLError as exc:
        return ['error', exc.args[0]]


def check_triggers(c):
    """AC-8: internal triggers stay hidden; trigger collations follow the session."""
    report('AC-8 SHOW TRIGGERS on AUTO_INCREMENT and ON UPDATE tables', [],
           [r[0] for r in run(c, 'SHOW TRIGGERS')])
    report('AC-8 information_schema.TRIGGERS on AUTO_INCREMENT and ON UPDATE tables', [], [r[0] for r in run(
        c, 'SELECT trigger_name FROM information_schema.triggers WHERE trigger_schema=%s', (SCHEMA,))])
    report('AC-8 SHOW CREATE TRIGGER on an internal name', outcome(c, 'SHOW CREATE TRIGGER no_such_trigger_031'),
           outcome(c, 'SHOW CREATE TRIGGER pg_mysql_auto_increment'))
    conn = mysql(database=SCRATCH)
    try:
        run(conn, 'SET NAMES utf8mb4 COLLATE utf8mb4_bin')
        server = list(run(conn, 'SELECT @@collation_database, @@collation_connection')[0])
        report('AC-8 precondition: database and connection collations differ', True,
               server[0] != server[1], server=server)
        names = ['pg_mysql_auto_increment', 'user_trg']
        with conn.cursor() as cur:
            cur.execute('SHOW TRIGGERS')
            cols = [d[0].lower() for d in cur.description]
            listed = cur.fetchall()
        report('AC-8 user triggers are listed', names, sorted(r[cols.index('trigger')] for r in listed))
        report('AC-8 SHOW TRIGGERS collations', [server] * len(listed),
               [[r[cols.index('database collation')], r[cols.index('collation_connection')]] for r in listed])
        for name in names:
            row = run(conn, 'SHOW CREATE TRIGGER `%s`' % name)[0]
            report('AC-8 SHOW CREATE TRIGGER %s collations' % name, server, [row[5], row[4]])
        report('AC-8 information_schema.TRIGGERS collations', [server] * len(names), [list(r) for r in run(
            conn, 'SELECT database_collation, collation_connection FROM information_schema.triggers '
                  'WHERE trigger_schema=%s ORDER BY trigger_name', (SCRATCH,))])
    finally:
        conn.close()


def check_lines(ddl):
    """CHECK lines of a DDL by their exact constraint name, quoted or not."""
    found = {}
    for line in ddl.splitlines():
        m = re.match(r'\s*CONSTRAINT (?:`((?:[^`]|``)+)`|(\S+)) CHECK ', line)
        if m:
            found[(m.group(1) or '').replace('``', '`') or m.group(2)] = line.rstrip(',')
    return found


def check_constraints(c):
    """AC-9: CHECKs keep name, enforcement and text through an in-session replay; an
    enforced CHECK says so."""
    for table, names in CHECKS.items():
        source = constraints(SCHEMA, table)['checks']
        report('AC-9 %s: fixture CHECKs present' % table, sorted(names), sorted(source))
        if guarded('AC-9 %s: in-session replay' % table, replay, c, table, table + '_c') is not None:
            report('AC-9 %s: CHECKs after in-session replay' % table, source,
                   constraints(SCRATCH, table + '_c')['checks'])
    for table, names, column, id_type in (('nck031', ['nck', guard_name('id')], 'id', 'bigint'),
                                          ('tgd031', ['pg_mysql_domain_deadbeef'], 'id', 'tinyint'),
                                          ('bgd031', ['pg_mysql_domain_deadbeef'], 'id', 'bigint'),
                                          ('ren031', [], 'id', 'int unsigned'),
                                          ('chg031', ['pg_mysql_domain_deadbeef'], 'new_id', 'tinyint')):
        ddl = show_create(c, table, SCRATCH)
        shown = check_lines(ddl)
        report('AC-9 %s: exactly the user CHECKs are shown, each as ENFORCED' % table,
               {n: True for n in names},
               {n: l.endswith(' ENFORCED') and 'NOT ENFORCED' not in l for n, l in shown.items()},
               lines=shown)
        report('AC-9 %s: the identity column keeps its type' % table, id_type, ddl_type(ddl, column))
    for table, column, user in (('ren031', 'id', []), ('chg031', 'new_id', ['pg_mysql_domain_deadbeef'])):
        report('AC-9 %s: the guard follows its column; user CHECKs stay' % table,
               sorted([guard_name(column)] + user),
               sorted(r[0] for r in pgq("SELECT conname FROM pg_constraint WHERE conrelid = %s::regclass "
                                        "AND contype = 'c'", ('%s.%s' % (SCRATCH, table),))))


def check_side_effects(c, before):
    """AC-6: SHOW CREATE neither moves a sequence nor scans the table."""
    report('AC-6 SHOW CREATE leaves sequences unchanged', before, sequences(SCHEMA))
    oid = pgq(sql.SQL('SELECT {}::regclass::oid').format(
        sql.Literal('%s.scan031' % SCRATCH)))[0][0]
    run(c, 'BEGIN')
    try:
        scans = lambda: run(c, 'SELECT pg_catalog.pg_stat_get_xact_numscans(%s)', (oid,))[0][0]
        start = scans()
        show_create(c, 'scan031', SCRATCH)
        report('AC-6 SHOW CREATE scans no table data', 0, scans() - start)
    finally:
        run(c, 'ROLLBACK')


def client(port):
    return ['-h', HOST, '-P', str(port), '-u', USER]


def version(binary):
    try:
        out = subprocess.run([binary, '--version'], capture_output=True, text=True).stdout
    except OSError:
        return None
    m = re.search(r'Distrib (\d+\.\d+\.\d+)', out)
    return m.group(1) if m and 'MariaDB' not in out else None


def client_pairs():
    """(mysqldump, mysql, version) for each configured pair of one Oracle 5.7 version."""
    dumps = [d for d in MYSQLDUMP.split(':') if d]
    clients = [m for m in MYSQL_CLIENT.split(':') if m]
    report('AC-6 one mysql client per mysqldump', len(dumps), len(clients))
    pairs = []
    for d, m in zip(dumps, clients):
        vd, vm = version(d), version(m)
        ok = bool(vd) and vd == vm and vd.startswith('5.7.')
        report('AC-6 client pair %s: one Oracle 5.7 version' % d, True, ok, mysqldump=vd, mysql=vm)
        if ok:
            pairs.append((d, m, vd))
    return pairs


def dump(dumper, port, schema):
    """Default options: only where to connect.  Returns the whole stderr."""
    env = dict(os.environ, MYSQL_PWD=PASSWORD)
    done = subprocess.run([dumper, *client(port), schema], capture_output=True, env=env)
    return done.returncode, done.stdout, done.stderr.decode(errors='replace')


def load(client_bin, port, schema, data):
    conn = mysql(port)
    try:
        run(conn, 'CREATE DATABASE `%s`' % schema)
    finally:
        conn.close()
    env = dict(os.environ, MYSQL_PWD=PASSWORD)
    done = subprocess.run([client_bin, *client(port), schema], input=data,
                          capture_output=True, env=env)
    return done.returncode, done.stderr.decode(errors='replace')[-800:]


def roundtrip(label, pair):
    """AC-6 with AC-2..AC-5, AC-9: a default Oracle mysqldump replayed under another schema name."""
    dumper, client_bin, ver = pair
    name = '%s %s' % (label, ver)
    target = '%s_%s_%s' % (SCHEMA, label, ver.replace('.', ''))
    before = sequences(SCHEMA)
    code, data, err = dump(dumper, PORT, SCHEMA)
    lines = [l for l in err.splitlines() if l]
    first = next((i for i, l in enumerate(lines) if TABLESPACES.fullmatch(l)), None)
    report('AC-6 %s: mysqldump exit code' % name, 0, code, stderr=err[-800:])
    report('AC-6 %s: no mysqldump error but one FILES diagnostic' % name, [],
           [l for i, l in enumerate(lines) if i != first])
    report('AC-6 %s: dump leaves sequences unchanged' % name, before, sequences(SCHEMA))
    if code:
        return
    code, err = load(client_bin, PORT, target, data)
    report('AC-6 %s: replay exit code' % name, 0, code, stderr=err)
    if code:
        return
    conn = mysql()   # an independent connection reads both schemas back by column name
    try:
        tables = [r[0] for r in run(conn, 'SELECT table_name FROM information_schema.tables '
                                          'WHERE table_schema=%s ORDER BY 1', (SCHEMA,))]
        for table in tables:
            report('AC-6 %s %s: values by column name' % (name, table),
                   rows(conn, SCHEMA, table), guarded('AC-6 %s %s: read back' % (name, table),
                                                      rows, conn, target, table))
        report('AC-2 %s: typmods after replay' % name, replayed(typmods(SCHEMA)), typmods(target))
        report('AC-4 %s: comments after replay' % name, comments(SCHEMA), comments(target))
        for table in DEFAULTS:
            run(conn, 'INSERT INTO `%s`.`%s`(id) VALUES(2)' % (target, table))
            report('AC-3 %s %s: default bytes after replay' % (name, table),
                   expected_defaults(conn, table), hex_defaults(conn, target, table, 2))
        guarded('AC-3 %s: tdf031 defaults' % name, compare_time_defaults, conn, name, target, 'tdf031')
        for table in CONSTRAINT_TABLES:
            report('AC-9 %s %s: constraints after replay' % (name, table),
                   retarget(constraints(SCHEMA, table), target), constraints(target, table))
        for table in AUTO_TABLES:
            copy = '`%s`.`%s`' % (target, table)
            got = probe(conn, copy)
            report('AC-5 %s %s: allocations after replay' % (name, table), expected_probe(table), got,
                   codes=codes[copy])
            if label == 'plain' and ver == '5.7.44':
                allocations[table] = got
    finally:
        conn.close()


def reference(pair):
    """AC-5: the same states built natively on Oracle MySQL, dumped and replayed there."""
    dumper, client_bin, ver = pair
    port = int(REFERENCE_PORT)
    source, target = SCHEMA + '_refsrc', SCHEMA + '_ref'
    conn = mysql(port)
    server = list(run(conn, 'SELECT @@version, @@version_comment')[0])
    if not report('AC-5 reference server is Oracle MySQL 5.7.44', True,
                  server[0].split('-')[0] == '5.7.44' and 'MySQL Community Server' in server[1], server=server):
        conn.close()
        return
    try:
        run(conn, 'CREATE DATABASE `%s`' % source)
        for t, top in BOUNDS.items():
            for state in STATES:
                table = '`%s`.`ai_%s_%s`' % (source, t, state)
                run(conn, 'CREATE TABLE %s(id %s AUTO_INCREMENT PRIMARY KEY, note INT)' % (table, t.upper()))
                run(conn, 'INSERT INTO %s VALUES(1,0),(%d,0)' % (table, top - 1 if state == 'near' else top))
                if state == 'gone':
                    run(conn, 'DELETE FROM %s WHERE id=%d' % (table, top))
        code, data, err = dump(dumper, port, source)
        report('AC-5 reference %s: Oracle mysqldump exit code' % ver, 0, code, stderr=err)
        if code:
            return
        code, err = load(client_bin, port, target, data)
        report('AC-5 reference %s: Oracle replay exit code' % ver, 0, code, stderr=err)
        if code:
            return
        oracle = {(t, s): probe(conn, '`%s`.`ai_%s_%s`' % (target, t, s)) for t in BOUNDS for s in STATES}
    finally:
        for schema in (source, target):
            run(conn, 'DROP DATABASE IF EXISTS `%s`' % schema)
        conn.close()
    report('AC-5 reference %s: the pg_mysql round trip ran' % ver, True, bool(allocations))
    if not allocations:
        return
    for table in AUTO_TABLES:
        kind, t, state = table.split('_')
        report('AC-5 reference %s: %s allocates like Oracle MySQL' % (ver, table),
               oracle[(t, state)], allocations.get(table))


def main():
    c = mysql()
    incomplete = False
    try:
        build(c)
        before = sequences(SCHEMA)
        guarded('AC-1', check_order)
        guarded('AC-2', check_temporal, c)
        for label, mode in (('plain', ''), ('nbe', 'NO_BACKSLASH_ESCAPES')):
            guarded('AC-3/AC-4 %s' % label, check_literals, label, mode)
        guarded('AC-5', check_auto_increment, c)
        guarded('AC-5 SELECT-only account', check_backup, c)
        guarded('AC-7', check_types, c)
        guarded('AC-8', check_triggers, c)
        guarded('AC-9', check_constraints, c)
        guarded('AC-6', check_side_effects, c, before)
        pairs = client_pairs()
        missing = [v for v in REQUIRED if v not in [p[2] for p in pairs]] + ([] if REFERENCE_PORT else ['reference'])
        if missing:
            print(json.dumps({'check': 'acceptance inputs', 'passed': None,
                              'skip': 'missing: ' + ', '.join(missing)}))
            incomplete = True
        if pairs:
            original = run(c, 'SELECT @@GLOBAL.sql_mode')[0][0]
            flags = [f for f in original.split(',') if f and f != 'NO_BACKSLASH_ESCAPES']
            for pair in pairs:
                for label, mode in (('plain', flags), ('nbe', flags + ['NO_BACKSLASH_ESCAPES'])):
                    run(c, 'SET GLOBAL sql_mode=%s', (','.join(mode),))
                    try:
                        guarded('AC-6 %s %s' % (label, pair[2]), roundtrip, label, pair)
                    finally:
                        run(c, 'SET GLOBAL sql_mode=%s', (original,))
            if REFERENCE_PORT:
                guarded('AC-5 reference', reference, next((p for p in pairs if p[2] == '5.7.44'), pairs[-1]))
    finally:
        c.close()
        for (schema,) in pgq('SELECT nspname FROM pg_namespace WHERE nspname LIKE %s', (SCHEMA + '%',)):
            pgq(sql.SQL('DROP SCHEMA IF EXISTS {} CASCADE').format(sql.Identifier(schema)))
        conn = mysql()
        try:
            run(conn, 'DROP USER IF EXISTS %s' % BACKUP)
        finally:
            conn.close()
        pg.close()
    return 2 if incomplete else 1 if failures else 0


if __name__ == '__main__':
    sys.exit(main())
