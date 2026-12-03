"""Check actor-specific foreign key handling over two authenticated MySQL sessions."""

# covers: SPEC-021/AC-6, SPEC-021/AC-7, SPEC-021/AC-8, SPEC-023/AC-5
import os


def verify(pg, owner, writer):
    # Use a private, freshly initialized test database. All rows initially satisfy both FKs.
    pg("""CREATE SCHEMA fk_review AUTHORIZATION fk_owner;
          GRANT USAGE ON SCHEMA fk_review TO fk_writer;
          SET ROLE fk_owner;
          CREATE TABLE fk_review.p(id int PRIMARY KEY);
          CREATE TABLE fk_review.c(id int PRIMARY KEY, pid int REFERENCES fk_review.p ON DELETE SET NULL);
          INSERT INTO fk_review.p VALUES (1),(2),(3),(4);
          GRANT SELECT,INSERT,UPDATE,DELETE ON ALL TABLES IN SCHEMA fk_review TO fk_writer;""")
    for run in (owner, writer):
        run("USE fk_review")
        run("SET FOREIGN_KEY_CHECKS=0")
    writer("INSERT INTO c VALUES (1,1),(2,2),(3,3)")
    warnings = writer("SHOW WARNINGS")
    assert len(warnings) == 1 and "fk_review.c" in warnings[0][-1], warnings
    writer("UPDATE c SET pid=2 WHERE id IN (1,3)")
    warnings = writer("SHOW WARNINGS")
    assert len(warnings) == 1 and "ownership" in warnings[0][-1], warnings
    writer("DELETE FROM p WHERE id=2")
    assert pg("SELECT count(*) FROM fk_review.c WHERE pid IS NULL") == "3"
    owner("INSERT INTO c VALUES (4,4)")
    assert not owner("SHOW WARNINGS")
    owner("DELETE FROM p WHERE id=4")
    assert pg("SELECT pid FROM fk_review.c WHERE id=4") == "4"
    owner("INSERT INTO p VALUES (4)")
    owner("SET FOREIGN_KEY_CHECKS=1")
    owner("DELETE FROM p WHERE id=4")
    assert pg("SELECT count(*) FROM fk_review.c WHERE pid IS NULL") == "4"
    # The partition root and the leaf may have different owners and constraints.
    pg("""CREATE TABLE fk_review.parents(k int PRIMARY KEY);
          CREATE TABLE fk_review.parts(id int, inherited_key int, leaf_key int,
              FOREIGN KEY (inherited_key) REFERENCES fk_review.parents ON DELETE SET NULL)
              PARTITION BY RANGE (id);
          CREATE TABLE fk_review.part0 PARTITION OF fk_review.parts FOR VALUES FROM (0) TO (10);
          ALTER TABLE fk_review.part0 ADD FOREIGN KEY (leaf_key)
              REFERENCES fk_review.parents ON DELETE SET NULL;
          ALTER TABLE fk_review.parts OWNER TO fk_owner;
          ALTER TABLE fk_review.part0 OWNER TO fk_writer;
          GRANT SELECT,INSERT,UPDATE,DELETE ON fk_review.parents TO fk_owner,fk_writer;
          INSERT INTO fk_review.parents VALUES (1),(2);
          INSERT INTO fk_review.parts VALUES (1,1,1),(2,2,2);""")
    owner("SET FOREIGN_KEY_CHECKS=0")
    owner("DELETE FROM parents WHERE k=1")
    warnings = owner("SHOW WARNINGS")
    assert len(warnings) == 1 and "fk_review.part0" in warnings[0][-1], warnings
    assert pg("SELECT inherited_key,leaf_key IS NULL FROM fk_review.parts WHERE id=1") == "1|t"
    writer("DELETE FROM parents WHERE k=2")
    warnings = writer("SHOW WARNINGS")
    assert len(warnings) == 1 and "fk_review.parts" in warnings[0][-1], warnings
    assert pg("SELECT inherited_key IS NULL,leaf_key FROM fk_review.parts WHERE id=2") == "t|2"
    pg("INSERT INTO fk_review.parents VALUES(1),(2);")
    # Deferred checks use the original operation; a later SET does not undo them.
    pg("""CREATE TABLE fk_review.deferred_child(id int PRIMARY KEY, pid int
              REFERENCES fk_review.parents(k) DEFERRABLE INITIALLY DEFERRED);
          ALTER TABLE fk_review.deferred_child OWNER TO fk_owner;
          GRANT SELECT,INSERT,DELETE ON fk_review.deferred_child TO fk_writer;""")
    writer("START TRANSACTION")
    writer("INSERT INTO deferred_child VALUES(1,1)")
    warnings = writer("SHOW WARNINGS")
    assert len(warnings) == 1 and "deferred_child" in warnings[0][-1], warnings
    writer("SET FOREIGN_KEY_CHECKS=1")
    writer("COMMIT")
    assert pg("SELECT pid FROM fk_review.deferred_child") == "1"
    # A SECURITY DEFINER function retains RI checks even when its caller owns the FK.
    pg("""CREATE TABLE fk_review.s_parent(k int PRIMARY KEY);
          CREATE TABLE fk_review.s_child(k int REFERENCES fk_review.s_parent ON DELETE CASCADE);
          ALTER TABLE fk_review.s_child OWNER TO fk_owner;
          INSERT INTO fk_review.s_parent VALUES(7);
          INSERT INTO fk_review.s_child VALUES(7);
          CREATE FUNCTION fk_review.remove_parent() RETURNS integer LANGUAGE plpgsql SECURITY DEFINER
              SET search_path=pg_catalog AS $$ BEGIN DELETE FROM fk_review.s_parent WHERE k=7;
              RETURN 1; END $$;""")
    assert owner("SELECT fk_review.remove_parent()")[0][0] == 1
    assert pg("SELECT count(*) FROM fk_review.s_child") == "0"
    print(
        "PASS child owner and writer, parent SET NULL, partition root and leaf ownership, "
        "per-statement warnings, deferred check, SECURITY DEFINER cascade and row readback"
    )


if __name__ == "__main__":
    import subprocess
    import pymysql

    def pg(query):
        return subprocess.check_output(
            ["psql", "-XqAt", "-v", "ON_ERROR_STOP=1", "-c", query], text=True
        ).strip()

    def execute(connection):
        def sql(statement):
            with connection.cursor() as cursor:
                cursor.execute(statement)
                return cursor.fetchall() if cursor.description else ()

        return sql

    args = dict(
        host=os.getenv("MYSQL_HOST", "127.0.0.1"),
        port=int(os.environ["MYSQL_PORT"]),
        password=os.environ["MYSQL_PWD"],
        autocommit=True,
    )
    with (
        pymysql.connect(user="fk_owner", **args) as owner,
        pymysql.connect(user="fk_writer", **args) as writer,
    ):
        verify(pg, execute(owner), execute(writer))
