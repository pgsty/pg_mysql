#!/usr/bin/env python3
# Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
"""Run against a disposable PG19 database with pg_mysql, pg_tde and a database key.

Use the PG* and MYSQL_* connection variables from point_write_concurrency.py.
"""
import secrets

import pymysql

from point_write_concurrency import Suite, query


def check(suite):
    mysql, pg, schema = suite.admin, suite.pg, suite.schema
    tde = query(pg, """SELECT format('%I.pg_tde_is_encrypted', n.nspname)
                       FROM pg_extension e JOIN pg_namespace n ON n.oid=e.extnamespace
                       WHERE e.extname='pg_tde'""")[0][0]

    def encrypted(name):
        return query(pg, f'SELECT {tde}(%s::regclass)', (f'{schema}.{name}',))[0][0]

    def storage(name):
        # Query every physical object, including both kinds of index and the owned sequence.
        relation = f'{schema}.{name}'
        return query(pg, f"""
            WITH t AS (SELECT oid, reltoastrelid FROM pg_class WHERE oid=%s::regclass),
            objects(oid) AS (
                SELECT oid FROM t UNION ALL SELECT reltoastrelid FROM t
                UNION ALL SELECT indexrelid FROM pg_index, t WHERE indrelid IN (t.oid,t.reltoastrelid)
                UNION ALL SELECT pg_get_serial_sequence(%s,'id')::regclass::oid)
            SELECT c.relname, {tde}(c.oid) FROM objects JOIN pg_class c USING (oid)
            ORDER BY c.relname""", (relation, relation))

    def reject(statement, message):
        try:
            query(mysql, statement)
        except pymysql.MySQLError as error:
            assert message in str(error), (statement, error)
        else:
            raise AssertionError(('unexpected success', statement))

    def configure(setting, value):
        query(mysql, 'SELECT pg_catalog.set_config(%s, %s, false)', (setting, value))

    # covers: SPEC-005/AC-1, SPEC-005/AC-2
    for suffix, option, default, expect in [('y', 'Y', 'heap', True), ('n', 'N', 'tde_heap', False)]:
        configure('default_table_access_method', default)
        src = 'src_' + suffix
        query(mysql, f"CREATE TABLE {src}(id INT PRIMARY KEY) ENGINE=InnoDB ENCRYPTION='{option}'")
        assert encrypted(src) == expect
        ddl = query(mysql, 'SHOW CREATE TABLE ' + src)[0][1]
        assert f"ENCRYPTION='{option}'" in ddl, ddl
        query(mysql, ddl.replace(f'`{src}`', f'`replay_{suffix}`', 1))
        query(mysql, f'CREATE TABLE like_{suffix} LIKE {src}')
        assert encrypted('replay_' + suffix) == encrypted('like_' + suffix) == expect

        for idx, form in enumerate([
            f"ENGINE=InnoDB ENCRYPTION='{option}' AS SELECT 1 AS n",
            f"() ENCRYPTION='{option.lower()}' AS SELECT 1 AS n",
            f"ENCRYPTION='{option}' SELECT 1 AS n",
        ]):
            name = f'ct_{suffix}_{idx}'
            query(mysql, f'CREATE TABLE IF NOT EXISTS {name} {form}')
            assert encrypted(name) == expect and query(mysql, f'SELECT n FROM {name}') == ((1,),)
        query(mysql, f'CREATE TABLE implicit_{suffix} AS SELECT 1 AS n')
        assert encrypted('implicit_' + suffix) != expect

    # Unqualified SHOW and LIKE must resolve the same table as an unqualified read.
    with suite.connect() as session:
        query(session, 'USE ' + schema)
        for name, option, permanent, expect in [('src_n', 'Y', 'N', True), ('src_y', 'N', 'Y', False)]:
            default = 'heap' if expect else 'tde_heap'
            query(session, "SELECT pg_catalog.set_config('default_table_access_method', %s, false)", (default,))
            query(session, f"CREATE TEMPORARY TABLE {name}(session_id INT) ENCRYPTION='{option}'")
            ddl = query(session, 'SHOW CREATE TABLE ' + name)[0][1]
            assert ddl.startswith('CREATE TEMPORARY TABLE ') and '`session_id`' in ddl, ddl
            assert f"ENCRYPTION='{option}'" in ddl, ddl
            qualified = query(session, f'SHOW CREATE TABLE {schema}.{name}')[0][1]
            assert qualified.startswith('CREATE TABLE ') and f"ENCRYPTION='{permanent}'" in qualified, qualified
            assert '`id`' in qualified and '`session_id`' not in qualified, qualified
            query(session, f'CREATE TABLE qualified_{name} LIKE {schema}.{name}')
            assert encrypted('qualified_' + name) == (permanent == 'Y')
            copied = 'tmp_' + name
            query(session, ddl.replace(f'`{name}`', f'`{copied}`', 1))
            actual = query(session, f'SELECT {tde}(pg_catalog.to_regclass(%s))', ('pg_temp.' + copied,))
            assert actual[0][0] == expect, actual
            query(session, f'CREATE TABLE from_{name} LIKE {name}')
            assert encrypted('from_' + name) == expect

    configure('default_table_access_method', 'heap')
    query(mysql, """CREATE TABLE toggle_t(id INT AUTO_INCREMENT PRIMARY KEY, k VARCHAR(40),
                      payload TEXT, UNIQUE KEY prefix_key(k(4))) ENCRYPTION='n'""")
    payload = secrets.token_hex(12000)
    query(mysql, "INSERT INTO toggle_t(k,payload) VALUES ('prefix-value',%s)", (payload,))
    for option, expect in [('Y', True), ('N', False), ('Y', True)]:
        query(mysql, f"ALTER TABLE toggle_t ENCRYPTION='{option}'")
        objects = storage('toggle_t')
        assert len(objects) == 6 and all(v == expect for _, v in objects), objects
        assert query(mysql, 'SELECT id,payload FROM toggle_t') == ((1, payload),)
        assert f"ENCRYPTION='{option}'" in query(mysql, 'SHOW CREATE TABLE toggle_t')[0][1]
    reject("CREATE TABLE bad () ENCRYPTION='yes' AS SELECT 1 AS n", "must be 'Y' or 'N'")
    reject("CREATE TABLE bad ENGINE=heap ENCRYPTION='Y' AS SELECT 1 AS n", 'two storage engines')
    reject("CREATE TABLE bad (id INT) ENCRYPTION='N' ENGINE=tde_heap", 'two storage engines')
    reject("ALTER TABLE toggle_t ENCRYPTION='N' ENCRYPTION='Y'", 'two storage engines')
    configure('pg_tde.enforce_encryption', 'on')
    reject("CREATE TABLE blocked ENCRYPTION='N' AS SELECT 1 AS n", 'enforce_encryption')
    reject('CREATE TABLE blocked LIKE src_n', 'enforce_encryption')
    reject("ALTER TABLE toggle_t ENCRYPTION='N'", 'enforce_encryption')
    assert encrypted('toggle_t') and query(pg, 'SELECT to_regclass(%s)', (schema + '.blocked',)) == [(None,)]
    assert query(pg, 'SELECT to_regclass(%s)', (schema + '.bad',)) == [(None,)]
    configure('pg_tde.enforce_encryption', 'off')

    # covers: SPEC-005/AC-3
    for option in ('N', 'Y'):
        tab = 'race_' + option.lower()
        query(mysql, f"CREATE TABLE {tab}(id INT PRIMARY KEY, v INT) ENCRYPTION='{option}'")
        replace = [f'DELETE FROM {tab} WHERE id=1', f'INSERT INTO {tab} VALUES(1,10)']
        suite.race('current read on ENCRYPTION=' + option, replace, f'UPDATE {tab} SET v=v+1 WHERE id=1',
                   1, ((1, 11),), table=tab, isolation='READ COMMITTED')
    query(pg, f'CREATE TABLE {schema}.part_race(id INT PRIMARY KEY, v INT) PARTITION BY RANGE (id)')
    query(pg, f'CREATE TABLE {schema}.part_low PARTITION OF {schema}.part_race '
              'FOR VALUES FROM (0) TO (10) USING tde_heap')
    query(pg, f'CREATE TABLE {schema}.part_high PARTITION OF {schema}.part_race '
              'FOR VALUES FROM (10) TO (20) USING heap')
    suite.race('current read on encrypted partition of mixed hierarchy',
               ['DELETE FROM part_race WHERE id=1', 'INSERT INTO part_race VALUES(1,10)'],
               'UPDATE part_race SET v=v+1 WHERE id=1 LIMIT 1', 1, ((1, 11),),
               table='part_race', isolation='READ COMMITTED')
    print('PASS mixed encryption, DDL replay, CTAS, LIKE, dependent storage and enforcement')


if __name__ == '__main__':
    suite = Suite(reference=False)
    try:
        check(suite)
    finally:
        suite.close()
