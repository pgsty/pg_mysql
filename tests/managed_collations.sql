-- covers: SPEC-021/AC-1, SPEC-021/AC-3, SPEC-021/AC-4, SPEC-021/AC-5
-- Run in a disposable database with pg_mysql and amcheck preinstalled.
BEGIN;
CREATE SCHEMA collation_control;
CREATE COLLATION collation_control.utf8mb4_bin
    (PROVIDER=icu, LOCALE='und', DETERMINISTIC=FALSE);
CREATE TABLE collation_control.sample (
    general text COLLATE mysql.utf8mb4_general_ci UNIQUE,
    binary_value text COLLATE mysql.utf8mb4_bin UNIQUE);
INSERT INTO collation_control.sample VALUES ('a','a'),('b','b');
DO $check$
DECLARE
    item record;
BEGIN
    IF NOT ('a' = 'a ' COLLATE mysql.utf8mb4_general_ci AND
            'a' = 'a ' COLLATE mysql.utf8mb4_bin AND
            'A' = 'a' COLLATE mysql.utf8mb4_general_ci AND
            'A' <> 'a' COLLATE mysql.utf8mb4_bin AND
            'a' <> 'a ' COLLATE collation_control.utf8mb4_bin) THEN
        RAISE EXCEPTION 'collation comparisons differ';
    END IF;
    IF EXISTS (SELECT FROM pg_collation c WHERE c.oid IN
               ('mysql.utf8mb4_bin'::regcollation, 'mysql.utf8mb4_general_ci'::regcollation)
               AND (collversion <> pg_collation_actual_version(oid) OR collversion NOT LIKE 'pg_mysql-%')) THEN
        RAISE EXCEPTION 'incorrect comparator version';
    END IF;
    FOR item IN SELECT indexrelid FROM pg_index WHERE indrelid='collation_control.sample'::regclass LOOP
        PERFORM bt_index_check(item.indexrelid, TRUE, TRUE);
    END LOOP;
    BEGIN
        ALTER COLLATION mysql.utf8mb4_bin RENAME TO renamed_binary;
        RAISE EXCEPTION 'managed collation renamed';
    EXCEPTION WHEN dependent_objects_still_exist THEN NULL;
    END;
    BEGIN
        ALTER COLLATION mysql.utf8mb4_general_ci SET SCHEMA collation_control;
        RAISE EXCEPTION 'managed collation moved';
    EXCEPTION WHEN dependent_objects_still_exist THEN NULL;
    END;
    BEGIN
        ALTER EXTENSION pg_mysql DROP COLLATION mysql.utf8mb4_bin;
        RAISE EXCEPTION 'managed collation detached';
    EXCEPTION WHEN dependent_objects_still_exist THEN NULL;
    END;
END;
$check$;
ALTER COLLATION collation_control.utf8mb4_bin RENAME TO still_icu;
ROLLBACK;
