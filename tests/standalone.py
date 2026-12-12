#!/usr/bin/env python3
# Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
"""Exercise a fresh PGXS installation using PG_CONFIG and PyMySQL."""
import os
from pathlib import Path
import secrets
import socket
import subprocess
import tempfile
import time

import pymysql

from point_write_concurrency import Prepared


def check_compat_version(psql, connect, data):
    # covers: SPEC-004/AC-4, SPEC-004/AC-5
    def reload_as(cur, version):
        psql(f"ALTER SYSTEM SET mysql.compat_version = '{version}'")
        psql("SELECT pg_reload_conf()")
        deadline = time.monotonic() + 10
        while True:
            cur.execute("SELECT @@version")
            if cur.fetchone() == (version,):
                return
            if time.monotonic() >= deadline:
                raise AssertionError(f"MySQL session did not see compatibility version {version}")
            time.sleep(0.05)

    def expect_reprepare(execute, *args):
        try:
            execute(*args)
        except pymysql.MySQLError as error:
            assert error.args[0] == 1615, error
        else:
            raise AssertionError("EXECUTE used a stale parameter layout")

    assert psql("SELECT provolatile FROM pg_proc WHERE oid = 'mysql.version()'::regprocedure") == "s"
    with connect("wire_reader") as reader, reader.cursor() as cur:
        assert (reader.get_server_info(), reader.server_language) == ("5.7.32-log", 45)
        cur.execute("PREPARE v FROM 'SELECT VERSION(), @@version, @@version_comment, 1 /*!80000 + 1 */'")
        cur.execute("EXECUTE v")
        assert cur.fetchone() == ("5.7.32-log", "5.7.32-log", "mimus", 1)
        prepare = "PREPARE p FROM 'SELECT ? /*!80000 + ? */'"
        cur.execute("SET @a=3, @b=7")
        cur.execute(prepare)
        cur.execute("EXECUTE p USING @a")
        assert cur.fetchone() == (3,)

        reload_as(cur, "10.0.1")
        expect_reprepare(cur.execute, "EXECUTE p USING @a")
        cur.execute(prepare)
        cur.execute("EXECUTE p USING @a,@b")
        assert cur.fetchone() == (10,)
        binary = Prepared(reader, "SET @probe=1 /*!80000 + ? */")
        binary.execute(7)
        cur.execute("SELECT @probe + 0")
        assert cur.fetchone() == (8,)
        cur.execute("EXECUTE v")
        assert cur.fetchone() == ("10.0.1", "10.0.1", "mimus", 2)
        for scope in ("", "GLOBAL ", "SESSION "):
            cur.execute(f"SHOW {scope}VARIABLES LIKE 'version'")
            assert cur.fetchall() == (("version", "10.0.1"),)
            cur.execute(f"SHOW {scope}VARIABLES LIKE 'version_comment'")
            assert cur.fetchall() == (("version_comment", "mimus"),)

        # Reload an invalid value after the valid ALTER SYSTEM entry. A new
        # connection must inherit the previous setting from the postmaster.
        with (data / "postgresql.auto.conf").open("a") as f:
            f.write("\nmysql.compat_version = '8.x'\n")
        loaded_at = psql("SELECT pg_conf_load_time()")
        psql("SELECT pg_reload_conf()")
        deadline = time.monotonic() + 10
        while psql("SELECT pg_conf_load_time()") == loaded_at:
            if time.monotonic() >= deadline:
                raise AssertionError("postmaster did not process the configuration reload")
            time.sleep(0.05)
        assert psql("""SELECT count(*) FROM pg_file_settings
                       WHERE name='mysql.compat_version' AND error IS NOT NULL""") == "1"
        with connect("wire_reader") as fresh:
            assert (fresh.get_server_info(), fresh.server_language) == ("10.0.1", 255)
        cur.execute("EXECUTE v")
        assert cur.fetchone() == ("10.0.1", "10.0.1", "mimus", 2)
        assert psql("SELECT mysql.version()") == "10.0.1"

        reload_as(cur, "5.7.32-log")
        expect_reprepare(cur.execute, "EXECUTE p USING @a,@b")
        expect_reprepare(binary.execute, 7)
        binary.close()
        cur.execute("SELECT @probe + 0")
        assert cur.fetchone() == (8,)
        cur.execute(prepare)
        cur.execute("EXECUTE p USING @a")
        assert cur.fetchone() == (3,)
        cur.execute("EXECUTE v")
        assert cur.fetchone() == ("5.7.32-log", "5.7.32-log", "mimus", 1)
    print("PASS compatibility version reload, prepared parameter layouts, handshake collation and ordinary role reads")


def check_boolean_casts(psql, cursor, bindir, root):
    # covers: SPEC-018/AC-2, SPEC-018/AC-3
    contexts = """SELECT castcontext FROM pg_cast
                  WHERE (castsource,casttarget) IN ((16,23),(23,16)) ORDER BY castsource"""
    assert psql(contexts) == "e\ne"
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
    assert psql(contexts, "cast_restore") == "e\ne"

    for db in ("postgres", "cast_restore"):
        rejected = subprocess.run([bindir / "psql", *args, "-Xq", "-v", "VERBOSITY=sqlstate",
                                   "-d", db, "-c", "SELECT 42 WHERE 1"], capture_output=True, text=True)
        assert rejected.returncode and "42804" in rejected.stderr, rejected
    psql("DROP EXTENSION pg_mysql", "manual_install")
    assert psql(contexts, "manual_install") == "e\ne"
    print("PASS MySQL predicates and assignments, native scope, uninstall and strict logical restore")


def check(root, bindir):
    data = root / "data"
    password = secrets.token_hex(16)
    pwfile = root / "password"
    pwfile.write_text(password + "\n")
    subprocess.run([bindir / "initdb", "-D", data, "-U", "postgres", "-E", "UTF8",
                    "--no-locale", "--auth-local=trust", "--auth-host=scram-sha-256",
                    "--pwfile", pwfile], check=True, stdout=subprocess.DEVNULL)
    pwfile.unlink()
    with socket.socket() as sock:
        sock.bind(("127.0.0.1", 0))
        mysql_port = sock.getsockname()[1]
    with (data / "postgresql.conf").open("a") as config:
        config.write(f"\nlisten_addresses = ''\nport = 5432\nunix_socket_directories = '{root}'\n")

    ctl = [bindir / "pg_ctl", "-D", data, "-l", root / "server.log", "-w"]

    def psql(query, database="postgres"):
        return subprocess.check_output([bindir / "psql", "-XAtq", "-v", "ON_ERROR_STOP=1",
                                        "-h", root, "-p", "5432", "-U", "postgres",
                                        "-d", database, "-c", query], text=True).strip()

    def connect(user="postgres"):
        return pymysql.connect(host="127.0.0.1", port=mysql_port, user=user, password=password,
                               autocommit=True, connect_timeout=5, read_timeout=30)

    try:
        # covers: SPEC-002/AC-2
        subprocess.run([*ctl, "start"], check=True, stdout=subprocess.DEVNULL)
        assert psql("SHOW shared_preload_libraries") == ""
        # covers: SPEC-053/AC-2
        assert psql("SELECT default_version FROM pg_available_extensions WHERE name='pg_mysql'") == "1.0"
        assert psql("SELECT version FROM pg_available_extension_versions WHERE name='pg_mysql'") == "1.0"
        assert psql("SELECT count(*) FROM pg_extension_update_paths('pg_mysql')") == "0"
        assert psql("SELECT count(*) FROM pg_extension WHERE extname='pg_mysql'") == "0"
        psql("CREATE DATABASE manual_install")
        psql(f"CREATE ROLE wire_reader LOGIN PASSWORD '{password}'")
        with (data / "postgresql.conf").open("a") as config:
            config.write("shared_preload_libraries = 'pg_mysql'\nmysql.listen_addresses = '127.0.0.1'\n")
            config.write(f"mysql.port = {mysql_port}\n")
        subprocess.run([*ctl, "-m", "fast", "restart"], check=True, stdout=subprocess.DEVNULL)

        # covers: SPEC-007/AC-3
        psql("""ALTER DEFAULT PRIVILEGES GRANT INSERT ON TABLES TO PUBLIC;
                ALTER DEFAULT PRIVILEGES GRANT UPDATE ON TABLES TO wire_reader;
                CREATE TABLE public.acl_control (id integer)""", "manual_install")

        # covers: SPEC-002/AC-3, SPEC-006/AC-3, SPEC-007/AC-2, SPEC-010/AC-5
        psql("SET client_min_messages=warning; CREATE EXTENSION pg_mysql", "manual_install")
        assert psql("SELECT extversion FROM pg_extension WHERE extname='pg_mysql'", "manual_install") == "1.0"
        assert psql("""SELECT has_table_privilege('wire_reader', 'mys_informa_schema.base_variables', 'SELECT'),
                              has_table_privilege('wire_reader', 'mys_informa_schema.base_variables', 'INSERT'),
                              has_table_privilege('wire_reader', 'mys_informa_schema.base_variables', 'UPDATE'),
                              has_table_privilege('wire_reader', 'mysql.dual', 'REFERENCES'),
                              has_table_privilege('wire_reader', 'public.acl_control', 'INSERT')""",
                    "manual_install") == "t|f|t|t|t"
        print("PASS metadata grants with custom PUBLIC and named-role defaults")
        assert psql("""SET DateStyle='SQL, DMY';
                       SELECT mysql.timediff(timestamp '2026-03-11 00:00:00',
                                             timestamp '2026-03-12 01:00:00.123')""",
                    "manual_install") == "-25:00:00.123"
        try:
            connect("wire_reader").close()
        except pymysql.MySQLError as error:
            assert "superuser must install pg_mysql" in str(error), error
        else:
            raise AssertionError("ordinary role installed pg_mysql")
        assert psql("SELECT count(*) FROM pg_extension WHERE extname='pg_mysql'") == "0"
        with connect() as mysql, mysql.cursor() as cursor:
            assert psql("SELECT extversion FROM pg_extension WHERE extname='pg_mysql'") == "1.0"
            assert psql("SELECT version FROM pg_get_loaded_modules() WHERE module_name='pg_mysql'") == "1.0"
            members = """SELECT pg_describe_object(classid, objid, objsubid)
                         FROM pg_depend WHERE refclassid='pg_extension'::regclass AND deptype='e'
                         AND refobjid=(SELECT oid FROM pg_extension WHERE extname='pg_mysql') ORDER BY 1"""
            automatic = psql(members)
            assert automatic and automatic == psql(members, "manual_install")
            with connect("wire_reader") as reader, reader.cursor() as ordinary:
                ordinary.execute("SELECT 1")
                assert ordinary.fetchone() == (1,)
            print(f"PASS explicit and first-login installation ({len(automatic.splitlines())} members)")

            # covers: SPEC-002/AC-4
            cursor.execute("CREATE DATABASE wirecheck")
            cursor.execute("USE wirecheck")
            # covers: SPEC-005/AC-1
            # A Y request with no pg_tde installed must fail before creating storage.
            try:
                cursor.execute("CREATE TABLE no_key ENCRYPTION='Y' AS SELECT 1 AS n")
            except pymysql.MySQLError as error:
                assert "requires the pg_tde extension" in str(error), error
            else:
                raise AssertionError("encrypted CTAS succeeded without pg_tde")
            assert psql("SELECT to_regclass('wirecheck.no_key') IS NULL") == "t"
            cursor.execute("CREATE TABLE items(id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY, value INT)")
            cursor.execute("SHOW CREATE TABLE items")
            assert "ENCRYPTION='N'" in cursor.fetchone()[1]
            cursor.execute("INSERT INTO items(value) VALUES (17)")
            assert psql("SELECT id, value FROM wirecheck.items") == "1|17"
            psql("UPDATE wirecheck.items SET value=19 WHERE id=1")
            cursor.execute("SELECT value FROM items WHERE id=1")
            assert cursor.fetchone() == (19,)
            guard = """SELECT count(*) FROM pg_constraint WHERE conrelid='wirecheck.items'::regclass
                       AND starts_with(conname::text,'pg_mysql_domain_')"""
            assert psql(guard) == "1"
            cursor.execute("ALTER TABLE items MODIFY id INT NOT NULL AUTO_INCREMENT")
            assert psql(guard) == "0"
            print("PASS bidirectional reads and writes, unsigned identity domain guard")
            check_boolean_casts(psql, cursor, bindir, root)
        check_compat_version(psql, connect, data)
    except Exception:
        if (root / "server.log").is_file():
            print((root / "server.log").read_text()[-4000:])
        raise
    finally:
        if (data / "postmaster.pid").exists():
            subprocess.run([*ctl, "-m", "fast", "stop"], check=True, stdout=subprocess.DEVNULL)


if __name__ == "__main__":
    pg_config = os.environ.get("PG_CONFIG", "pg_config")
    bindir = Path(subprocess.check_output([pg_config, "--bindir"], text=True).strip())
    with tempfile.TemporaryDirectory(prefix="pg-mysql-") as temp:
        check(Path(temp), bindir)
