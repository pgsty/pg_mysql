# Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
"""Exercise cast ownership, dialect scope, and logical restore in a disposable cluster."""
import subprocess

import pymysql


CONTEXTS = """SELECT castcontext FROM pg_cast
              WHERE (castsource,casttarget) IN ((16,23),(23,16)) ORDER BY castsource"""


def check_conflicts(psql, connect):
    # covers: SPEC-018/AC-1
    pairs = psql("""SELECT format('(%L,%L)', s.oid::regtype::text, t.oid::regtype::text)
                    FROM pg_depend d JOIN pg_extension e ON e.oid=d.refobjid
                    JOIN pg_cast c ON c.oid=d.objid JOIN pg_type s ON s.oid=c.castsource
                    JOIN pg_type t ON t.oid=c.casttarget
                    WHERE e.extname='pg_mysql' AND d.deptype='e' AND d.classid='pg_cast'::regclass
                    AND d.refclassid='pg_extension'::regclass
                    AND s.typnamespace='pg_catalog'::regnamespace AND s.typnamespace=t.typnamespace
                    ORDER BY s.oid,t.oid""", "manual_install").splitlines()
    assert len(pairs) == 51, pairs
    psql("CREATE DATABASE cast_conflicts")
    # Each trial supplies just one synthetic cast. Check that it survives the failed install.
    psql(f"""DO $test$ DECLARE s text; t text; original oid; BEGIN
               FOR s,t IN VALUES {','.join(pairs)} LOOP
                 EXECUTE format('CREATE CAST (%s AS %s) WITH INOUT',s,t);
                 SELECT oid INTO STRICT original FROM pg_cast WHERE castsource=s::regtype AND casttarget=t::regtype;
                 BEGIN
                   CREATE EXTENSION pg_mysql;
                   RAISE EXCEPTION 'accepted a pre-existing cast from % to %',s,t;
                 EXCEPTION WHEN duplicate_object THEN NULL; END;
                 IF NOT EXISTS (SELECT FROM pg_cast WHERE oid=original AND castmethod='i')
                     OR EXISTS (SELECT FROM pg_extension WHERE extname='pg_mysql') THEN
                   RAISE EXCEPTION 'failed installation changed the catalog for % to %',s,t;
                 END IF;
                 EXECUTE format('DROP CAST (%s AS %s)',s,t);
               END LOOP;
             END $test$""", "cast_conflicts")
    print("PASS individual conflicts for all 51 casts between built-in types")

    # The optional external provider is the original pg_comparator extension.
    if psql("SELECT EXISTS (SELECT FROM pg_available_extensions WHERE name='pgcmp')") == "t":
        psql("CREATE EXTENSION pgcmp")
        try:
            connect().close()
        except pymysql.MySQLError as error:
            assert "already exists" in str(error), error
        else:
            raise AssertionError("first-login installation accepted pgcmp's cast")
        assert psql("SELECT count(*) FROM pg_extension WHERE extname='pg_mysql'") == "0"
        assert psql("SELECT encode(B'101'::bytea,'hex')") == "a0"
        psql("""DO $test$ BEGIN
                  CREATE EXTENSION pgcmp;
                  RAISE EXCEPTION 'pgcmp unexpectedly replaced a pg_mysql cast';
                EXCEPTION WHEN dependent_objects_still_exist THEN NULL; END $test$""", "manual_install")
        assert psql("SELECT encode(B'101'::bytea,'hex')", "manual_install") == "05"
        psql("DROP EXTENSION pgcmp")
        print("PASS real pgcmp conflicts in both orders, including first login")


def check_scope(psql, cursor, bindir, root):
    # covers: SPEC-018/AC-2, SPEC-018/AC-3
    assert psql(CONTEXTS) == "e\ne"
    cursor.execute("CREATE TABLE cast_values (v INT)")
    cursor.execute("INSERT INTO cast_values VALUES (-2),(0),(3),(NULL),(1=1),(1=2)")
    cursor.execute("CREATE TABLE cast_defaults(v INT DEFAULT (1=1), CHECK (v))")
    cursor.execute("CREATE VIEW active_values AS SELECT v FROM cast_values WHERE v")
    cursor.execute("SELECT v FROM active_values ORDER BY v")
    assert cursor.fetchall() == ((-2,), (1,), (3,))
    assert psql("SELECT count(*) FROM wirecheck.cast_values WHERE v=0") == "2"
    cursor.execute("SELECT pg_catalog.set_config('mysql.parser','postgres',false)")
    try:
        cursor.execute("SELECT 42 WHERE 1")
    except pymysql.MySQLError as error:
        assert "boolean" in str(error), error
    else:
        raise AssertionError("MySQL wire with postgres parser accepted integer predicate")
    cursor.execute("SELECT pg_catalog.set_config('mysql.parser','mysql',false)")
    cursor.execute("SELECT 42 WHERE 1")
    assert cursor.fetchone() == (42,)

    args = ["-h", root, "-p", "5432", "-U", "postgres"]
    psql("CREATE DATABASE cast_restore")
    archive = root / "cast.pgdump"
    subprocess.run([bindir / "pg_dump", *args, "-Fc", "-f", archive, "postgres"], check=True)
    subprocess.run([bindir / "pg_restore", *args, "--single-transaction", "--exit-on-error",
                    "-d", "cast_restore", archive], check=True)
    assert psql("SELECT v FROM wirecheck.active_values ORDER BY v", "cast_restore") == "-2\n1\n3"
    assert psql("INSERT INTO wirecheck.cast_defaults DEFAULT VALUES RETURNING v", "cast_restore") == "1"
    assert psql(CONTEXTS, "cast_restore") == "e\ne"

    for db in ("postgres", "cast_restore"):
        rejected = subprocess.run([bindir / "psql", *args, "-Xq", "-v", "VERBOSITY=sqlstate",
                                   "-d", db, "-c", "SELECT 42 WHERE 1"], capture_output=True, text=True)
        assert rejected.returncode and "42804" in rejected.stderr, rejected
    psql("DROP EXTENSION pg_mysql", "manual_install")
    assert psql(CONTEXTS, "manual_install") == "e\ne"
    print("PASS MySQL predicates and assignments, native scope, uninstall and strict logical restore")
