-- Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
-- Portions Copyright (c) 2019-2026, Halo Tech Co.,Ltd.

SET LOCAL search_path = mysql, pg_catalog, public;

CREATE FUNCTION mysql.column_extra(oid, integer) RETURNS text
    LANGUAGE C STABLE STRICT AS '$libdir/pg_mysql', 'mys_column_extra';

-- A domain guard keeps the original integer type when identity uses its base.
CREATE FUNCTION mysql.column_domain(oid, integer) RETURNS oid
    LANGUAGE C STABLE STRICT AS '$libdir/pg_mysql', 'mys_column_domain';
CREATE FUNCTION mysql.domain_guard(oid, integer) RETURNS oid
    LANGUAGE C STABLE STRICT AS '$libdir/pg_mysql', 'mys_domain_guard_oid';

-- MySQL DECIMAL(p,s) of a numeric typmod; DECIMAL(65,30) when MySQL has none.
CREATE OR REPLACE FUNCTION mysql.decimal_ps(pg_catalog.int4)
    RETURNS pg_catalog.int4[] LANGUAGE sql IMMUTABLE STRICT PARALLEL SAFE SET search_path = pg_catalog AS $$
SELECT CASE WHEN p BETWEEN 1 AND 65 AND s BETWEEN 0 AND 30 AND s <= p
            THEN ARRAY[p, s] ELSE ARRAY[65, 30] END
FROM (SELECT (($1 - 4) >> 16) & 65535 AS p, ((($1 - 4) & 2047) # 1024) - 1024 AS s) AS t
$$;

-- the column type; DECIMAL(65,30) comes with a warning (SHOW WARNINGS): values
-- with more than 35 integer or 30 fractional digits would not survive a replay
CREATE OR REPLACE FUNCTION mysql.decimal_column_type(pg_catalog.int4) RETURNS pg_catalog.text
    LANGUAGE C STABLE STRICT PARALLEL RESTRICTED AS '$libdir/pg_mysql', 'mys_decimal_column_type';

-- Bind the formatter's names at installation so catalog scans can inline it.
SET LOCAL search_path = pg_catalog;
CREATE FUNCTION mysql.column_type_row(oid, integer) RETURNS TABLE (type_name text)
    LANGUAGE sql STABLE ROWS 1
BEGIN ATOMIC
    SELECT
    CASE
        WHEN ty.typname='tinyint' THEN 'tinyint'
        WHEN ty.typname='tinyint signed' THEN 'tinyint signed'
        WHEN ty.typname='tinyint unsigned' THEN 'tinyint unsigned'
        WHEN ty.typname='smallint' THEN 'smallint'
        WHEN ty.typname='smallint signed' THEN 'smallint signed'
        WHEN ty.typname='smallint unsigned' THEN 'smallint unsigned'
        WHEN ty.typname='mediumint' THEN 'mediumint'
        WHEN ty.typname='mediumint signed' THEN 'mediumint signed'
        WHEN ty.typname='mediumint unsigned' THEN 'mediumint unsigned'
        WHEN ty.typname='int4' THEN 'int(11)'
        WHEN ty.typname='int signed' THEN 'int signed'
        WHEN ty.typname='int unsigned' THEN 'int unsigned'
        WHEN ty.typname='int8' THEN 'bigint'
        WHEN ty.typname='bigint signed' THEN 'bigint signed'
        WHEN ty.typname='bigint unsigned' THEN 'bigint unsigned'
        WHEN ty.typname='varchar' THEN pg_catalog.concat('varchar', pg_catalog.replace(format_type($1, $2), 'character varying', ''))
        WHEN ty.typname='bpchar' THEN pg_catalog.concat('char', pg_catalog.replace(format_type($1, $2), 'character', ''))
        WHEN ty.typname='text' THEN 'text'
        WHEN ty.typname='date' THEN 'date'
        WHEN ty.typname IN ('time','datetime','timestamp','timestamptz') THEN pg_catalog.concat(
            CASE ty.typname WHEN 'timestamp' THEN 'datetime' WHEN 'timestamptz' THEN 'timestamp'
                 ELSE ty.typname END,
            CASE WHEN $2 <> 0 THEN pg_catalog.concat('(', CASE WHEN $2 < 0 THEN 6 ELSE $2 END, ')') END)
        WHEN ty.typname IN ('tinyint1','tinyint1 signed','tinyint1 unsigned') THEN replace(ty.typname,'tinyint1','tinyint(1)')
        WHEN ty.typname='int2' THEN 'smallint'
        WHEN ty.typname='bit' THEN (pg_catalog.concat('bit(', $2, ')'))
        WHEN ty.typname='varbit' AND $2 != -1 THEN (pg_catalog.concat('bit(', $2, ')'))
        WHEN ty.typname='varbit' AND $2 = -1 THEN 'bit(1)'
        WHEN ty.typname='binary_n' THEN pg_catalog.concat('binary(', $2, ')')
        WHEN ty.typname='binary' THEN 'binary'
        WHEN ty.typname='varbinary_n' THEN pg_catalog.concat('varbinary(', $2, ')')
        WHEN ty.typname='varbinary' THEN 'varbinary'
        WHEN ty.typname='tinyblob' THEN 'tinyblob'
        WHEN ty.typname='blob' THEN 'blob'
        WHEN ty.typname='mediumblob' THEN 'mediumblob'
        WHEN ty.typname='longblob' THEN 'longblob'
        WHEN ty.typname='float8' THEN 'double'
        WHEN mysql.left(ty.typname, 5)='float' THEN 'float'
        WHEN ty.typname='double' THEN 'double'
        WHEN ty.typname='decimal' THEN 'decimal'
        WHEN ty.oid='pg_catalog.numeric'::pg_catalog.regtype THEN mysql.decimal_column_type($2)
        WHEN ty.typname='real' THEN 'double'
        WHEN ty.typname='year_' THEN 'year'
        ELSE ty.typname
    END
    FROM pg_catalog.pg_type ty WHERE ty.oid = $1;
END;
SET LOCAL search_path = mysql, pg_catalog, public;

CREATE FUNCTION mysql.column_type(oid, integer) RETURNS text
    LANGUAGE sql STABLE STRICT SET search_path = pg_catalog AS $$
    SELECT type_name FROM mysql.column_type_row($1, $2)
$$;

-- the MySQL key parts of an index, in order: a column, or a prefix col(n)
CREATE OR REPLACE FUNCTION mysql.index_key_parts(pg_catalog.oid,
    OUT seq pg_catalog.int4, OUT column_name pg_catalog.text, OUT sub_part pg_catalog.int4)
    RETURNS SETOF record LANGUAGE C STABLE STRICT AS '$libdir/pg_mysql', 'mys_index_key_parts19';

-- the MySQL name of an index: PRIMARY, or its name without a "$<hex>" key suffix
CREATE OR REPLACE FUNCTION mysql.index_key_name(pg_catalog.oid) RETURNS pg_catalog.text
    LANGUAGE C STABLE STRICT AS '$libdir/pg_mysql', 'mys_sql_index_key_name';

-- the expression of a generated column as MySQL shows it; NULL for another column
CREATE OR REPLACE FUNCTION mysql.column_generation(pg_catalog.oid, pg_catalog.int4) RETURNS pg_catalog.text
    LANGUAGE C STABLE STRICT AS '$libdir/pg_mysql', 'mys_column_generation';

CREATE OR REPLACE FUNCTION mysql.amend_def_val_for_internal(pg_catalog.text)
    RETURNS pg_catalog.text LANGUAGE plpgsql STRICT AS $$
DECLARE
    ret pg_catalog.text;
    tmp pg_catalog.int4;
BEGIN
    tmp := 0;
    tmp := POSITION('nextval' IN $1);
    IF 1 = tmp THEN
        ret = $1;
    ELSE
        tmp := 0;
        tmp := POSITION('::' IN $1);
        IF 0 < tmp THEN
            ret = SUBSTRING($1 FROM 1 FOR (tmp - 1));
            IF lower(ret) = 'null' THEN
                ret = NULL;
            END IF;
        ELSE
            ret = $1;
        END IF;
    END IF;
    RETURN ret;
END
$$;

CREATE OR REPLACE FUNCTION mysql.get_column_key(pg_catalog.text, pg_catalog.text, pg_catalog.text)
    RETURNS pg_catalog.text LANGUAGE plpgsql STABLE STRICT AS $$
DECLARE
    ret pg_catalog.text;
    schemaName pg_catalog.varchar(128);
    tableName pg_catalog.varchar(128);
    columnName pg_catalog.varchar(128);
    indexs record;
    columnIndexNum pg_catalog.int4;
BEGIN
    schemaName := $1;
    tableName := $2;
    columnName := $3;

    ret := '';

    FOR indexs IN
        SELECT cl.relname, ind.indrelid, ind.indkey, ind.indnatts,
                ind.indnkeyatts, ind.indisunique, ind.indisprimary
            FROM pg_catalog.pg_class cl, pg_catalog.pg_index ind
            WHERE (cl.oid = ind.indexrelid) AND
                    (ind.indrelid = (SELECT oid
                                        FROM pg_catalog.pg_class
                                        WHERE (relname = tableName) AND
                                                (relnamespace = (SELECT oid
                                                                    FROM pg_catalog.pg_namespace
                                                                    WHERE nspname = schemaName))))
    LOOP
        SELECT count(*)
            FROM pg_catalog.pg_attribute
            WHERE attrelid = indexs.indrelid
              AND attnum = ANY(indexs.indkey)
              AND attname = columnName
            INTO columnIndexNum;
        IF (1 <= columnIndexNum) THEN
            IF (indexs.indisprimary = 1) THEN
                ret := 'PRI';
                EXIT;
            ELSE
                IF (indexs.indisunique = 1) THEN
                    IF (1 = array_length(string_to_array(indexs.indkey::text, ' '), 1)) THEN
                        ret := 'UNI';
                        EXIT;
                    ELSE
                        ret := 'MUL';
                    END IF;
                ELSE
                    ret := 'MUL';
                END IF;
            END IF;
        END IF;
    END LOOP;

    RETURN ret;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.get_proc_def(funcName text,
                                              proallargtypes oid[],
                                              proargmodes "char"[],
                                              proargnames text[],
                                              prosrc text)
    RETURNS text LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    ret text;
    allArgNum int;
    argIndex int;
BEGIN
    ret := 'CREATE PROCEDURE';

    ret := ret || ' ';
    ret := ret || funcName;

    ret := ret || '(';
    IF (proallargtypes IS NOT NULL) THEN
        allArgNum := array_length(proallargtypes, 1);
        argIndex := 1;
        LOOP
            IF (1 < argIndex) THEN
                ret := ret || ',';
            END IF;

            IF (proargmodes[argIndex] = 'i') THEN
                ret := ret || ' IN';
            ELSE
                ret := ret || ' OUT';
            END IF;

            ret := ret || ' ';
            ret := ret || COALESCE(proargnames[argIndex], '');

            ret := ret || ' ';
            ret := ret || proallargtypes[argIndex]::regtype::text;

            argIndex := argIndex + 1;
            EXIT WHEN argIndex > allArgNum;
        END LOOP;
    END IF;
    ret := ret || E')\n';

    ret := ret || prosrc;

    RETURN ret;
END
$$;

CREATE OR REPLACE FUNCTION mysql.get_column_extra(pg_catalog.text)
RETURNS pg_catalog.text
LANGUAGE sql IMMUTABLE
RETURN CASE WHEN pg_catalog.strpos($1, 'nextval(') > 0 THEN 'auto_increment' ELSE '' END;

CREATE OR REPLACE FUNCTION mysql.get_seq_in_index(pg_catalog.text, pg_catalog.int2vector)
    RETURNS pg_catalog.int2 LANGUAGE plpgsql STRICT AS $$
DECLARE
    items pg_catalog.text[];
    itemsNum int;
BEGIN
    items := string_to_array($2::text, ' ');
    itemsNum := array_length(items, 1);
    FOR i IN 1..itemsNum LOOP
        IF ($1 = items[i]) THEN
            RETURN i;
        END IF;
    END LOOP;

    RETURN 0;
END
$$;

CREATE OR REPLACE FUNCTION mysql.show_create_function(pg_catalog.text, pg_catalog.text)
    RETURNS SETOF record LANGUAGE plpgsql STABLE AS $$
DECLARE
    schName pg_catalog.varchar(128);
    funcName pg_catalog.varchar(128);
    func record;
    recordNum pg_catalog.int4;
BEGIN
    schName := $1;
    funcName := $2;
    recordNum := 0;

    FOR func IN
        SELECT
            name,
            mysql.get_system_session_variable('sql_mode')::varchar(256) AS sql_mode,
            Define,
            Character_set_client,
            Collation_connection,
            Database_Collation
        FROM mys_informa_schema.functions
        WHERE Db = schName AND name = funcName
    LOOP
        recordNum := recordNum + 1;
        RETURN NEXT func;
    END LOOP;

    IF (recordNum = 0) THEN
        RAISE EXCEPTION 'FUNCTION % does not exist', funcName;
    END IF;

    RETURN;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.show_create_procedure(pg_catalog.text, pg_catalog.text)
    RETURNS SETOF record LANGUAGE plpgsql STABLE AS $$
DECLARE
    schName pg_catalog.varchar(128);
    procName pg_catalog.varchar(128);
    proc record;
    recordNum pg_catalog.int4;
BEGIN
    schName := $1;
    procName := $2;
    recordNum := 0;

    FOR proc IN
        SELECT
            name,
            mysql.get_system_session_variable('sql_mode')::varchar(256) AS sql_mode,
            Define,
            Character_set_client,
            Collation_connection,
            Database_Collation
        FROM mys_informa_schema.procedures
        WHERE Db = schName AND name = procName
    LOOP
        recordNum := recordNum + 1;
        RETURN NEXT proc;
    END LOOP;

    IF (recordNum = 0) THEN
        RAISE EXCEPTION 'PROCEDURE % does not exist', procName;
    END IF;

    RETURN;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.get_proc_def(procName pg_catalog.text,
                                                procOwner pg_catalog.text,
                                                proargtypes pg_catalog.oidvector,
                                                proallargtypes pg_catalog.oid[],
                                                proargmodes "char"[],
                                                proargnames pg_catalog.text[],
                                                prosrc pg_catalog.text)
    RETURNS pg_catalog.text LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    ret pg_catalog.text;
    allArgNum pg_catalog.int4;
    argIndex pg_catalog.int4;
    argTypes pg_catalog.int4[];
BEGIN
    ret := 'CREATE DEFINER=`';
    ret := pg_catalog.concat(ret, replace(procOwner, '`', '``'));
    ret := pg_catalog.concat(ret, '`@`%` PROCEDURE `');
    ret := pg_catalog.concat(ret, replace(procName, '`', '``'));
    ret := pg_catalog.concat(ret, '`(');
    IF (proallargtypes IS NOT NULL) THEN
        allArgNum := array_length(proallargtypes, 1);
        argIndex := 1;
        LOOP
            IF (1 < argIndex) THEN
                ret := pg_catalog.concat(ret, ', ');
            END IF;

            IF (proargmodes[argIndex] = 'i') THEN
                ret := pg_catalog.concat(ret, 'IN');
            ELSIF (proargmodes[argIndex] = 'b') THEN
                ret := pg_catalog.concat(ret, 'INOUT');
            ELSE
                ret := pg_catalog.concat(ret, 'OUT');
            END IF;

            ret := pg_catalog.concat(ret, ' ');
            ret := pg_catalog.concat(ret, proargnames[argIndex]);

            ret := pg_catalog.concat(ret, ' ');
            ret := pg_catalog.concat(ret, proallargtypes[argIndex]::regtype::pg_catalog.text);

            argIndex := argIndex + 1;

            EXIT WHEN argIndex > allArgNum;
        END LOOP;
    ELSE
        argTypes := string_to_array(proargtypes::text, ' ');
        allArgNum := array_length(argTypes, 1);
        IF (0 < allArgNum) THEN
            argIndex := 1;
            LOOP
                IF (1 < argIndex) THEN
                    ret := pg_catalog.concat(ret, ',');
                END IF;

                ret := pg_catalog.concat(ret, ' IN');

                ret := pg_catalog.concat(ret, ' ');
                ret := pg_catalog.concat(ret, proargnames[argIndex]);

                ret := pg_catalog.concat(ret, ' ');
                ret := pg_catalog.concat(ret, argTypes[argIndex]::regtype::pg_catalog.text);

                argIndex := argIndex + 1;
                EXIT WHEN argIndex > allArgNum;
            END LOOP;
        END IF;
    END IF;
    ret := pg_catalog.concat(ret, E')\n');

    ret := pg_catalog.concat(ret, prosrc);

    RETURN ret;
END
$$;

CREATE OR REPLACE FUNCTION mysql.get_func_def(funcName text,
                                              procOwner pg_catalog.text,
                                              prorettype pg_catalog.oid,
                                              proargtypes pg_catalog.oidvector,
                                              proargnames pg_catalog.text[],
                                              prosrc text)
    RETURNS text LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    ret pg_catalog.text;
    argTypes pg_catalog.int4[];
    allArgNum pg_catalog.int4;
    argIndex pg_catalog.int4;
BEGIN
    ret := 'CREATE DEFINER=`';
    ret := pg_catalog.concat(ret, replace(procOwner, '`', '``'));
    ret := pg_catalog.concat(ret, '`@`%` FUNCTION `');
    ret := pg_catalog.concat(ret, replace(funcName, '`', '``'));
    ret := pg_catalog.concat(ret, '`(');
    argTypes := string_to_array(proargtypes::text, ' ');
    allArgNum := array_length(argTypes, 1);
    argIndex := 1;
    IF (0 < allArgNum) THEN
        LOOP
            IF (1 < argIndex) THEN
                ret := pg_catalog.concat(ret, ', ');
            END IF;

            ret := pg_catalog.concat(ret, proargnames[argIndex]);
            ret := pg_catalog.concat(ret, ' ');
            ret := pg_catalog.concat(ret, argTypes[argIndex]::regtype::text);

            argIndex := argIndex + 1;
            EXIT WHEN argIndex > allArgNum;
        END LOOP;
    END IF;
    ret := pg_catalog.concat(ret, ')');

    ret := pg_catalog.concat(ret, ' ');
    ret := pg_catalog.concat(ret, 'RETURNS ', prorettype::regtype::text);

    ret := pg_catalog.concat(ret, E'\n');
    ret := pg_catalog.concat(ret, prosrc);

    RETURN ret;
END
$$;

CREATE OR REPLACE FUNCTION mysql.get_column_key(pg_catalog.oid, pg_catalog.text)
    RETURNS pg_catalog.text LANGUAGE plpgsql IMMUTABLE STRICT AS $$
DECLARE
    ret pg_catalog.text;
    tabOid pg_catalog.oid;
    columnName pg_catalog.varchar(128);
    columnNameAttNum pg_catalog.text;
    indkeyAttNums pg_catalog.text[];
    element pg_catalog.text;
    indexs record;
    columnIndexNum pg_catalog.int4;
BEGIN
    tabOid := $1;
    columnName := $2;

    ret := '';

    FOR indexs IN
        SELECT attnum FROM pg_attribute WHERE attrelid = tabOid AND attname = columnName
    LOOP
        columnNameAttNum := indexs.attnum::pg_catalog.text;
    END LOOP;

    FOR indexs IN
        SELECT ind.indrelid, ind.indkey, ind.indnkeyatts, ind.indisunique, ind.indisprimary
            FROM pg_index ind WHERE (ind.indrelid = tabOid)
    LOOP
        indkeyAttNums := string_to_array(indexs.indkey::pg_catalog.text, ' ');
        FOREACH element IN ARRAY indkeyAttNums LOOP
            IF (columnNameAttNum = element) THEN
                IF (indexs.indisprimary = 1) THEN
                    ret := 'PRI';
                    EXIT;
                ELSE
                    IF (indexs.indisunique = 1) THEN
                        columnIndexNum := pg_catalog.position(indexs.indkey::text, ' ');
                        IF (0 = columnIndexNum) THEN
                            columnIndexNum := 1;
                        ELSE
                            columnIndexNum := 2;
                        END IF;
                        IF (1 = columnIndexNum) THEN
                            ret := 'UNI';
                            EXIT;
                        ELSE
                            ret := 'MUL';
                        END IF;
                    ELSE
                        IF (indexs.indkey IS NOT NULL) AND (indexs.indkey::text != '') THEN
                            ret := 'MUL';
                        END IF;
                    END IF;
                END IF;
            END IF;
        END LOOP;

        IF (ret != '') THEN
            EXIT;
        END IF;
    END LOOP;

    RETURN ret;
END;
$$;

SET LOCAL search_path = pg_catalog;

-- pg_get_expr prints a typed constant in the session zone. Expose just the
-- calendar value in SHOW COLUMNS and INFORMATION_SCHEMA, as in SHOW CREATE.
CREATE OR REPLACE FUNCTION mysql.amend_def_val(pg_catalog.text) RETURNS pg_catalog.text
    LANGUAGE sql STABLE STRICT
RETURN CASE
    WHEN pg_catalog.strpos($1, 'nextval') = 1 THEN NULL
    WHEN pg_catalog.strpos($1, '::') = 0 THEN $1
    WHEN pg_catalog.lower(pg_catalog.split_part($1, '::', 1)) = 'null' THEN NULL
    ELSE COALESCE(
        pg_catalog.substring($1, $rx$^'([0-9-]+ [0-9:.]+)(?:[+-][0-9:]+)?'::timestamp(?:[(][0-6][)])? (?:with|without) time zone$$rx$),
        pg_catalog.split_part($1, '::', 1))
END;

-- Metadata visibility follows the effective PostgreSQL role. Membership with
-- inheritance can expose an owner's definition; EXECUTE alone exposes its name.
SET LOCAL search_path = pg_catalog, mysql, pg_temp;

CREATE FUNCTION mysql.metadata_table_visible(relation_oid pg_catalog.oid)
RETURNS boolean LANGUAGE sql STABLE STRICT PARALLEL SAFE
RETURN EXISTS (
    SELECT FROM pg_catalog.pg_class c
    WHERE c.oid = relation_oid
      AND NOT pg_catalog.pg_is_other_temp_schema(c.relnamespace)
      AND pg_catalog.has_schema_privilege(c.relnamespace, 'USAGE')
      AND (pg_catalog.pg_has_role(c.relowner, 'USAGE')
           OR pg_catalog.has_table_privilege(c.oid, 'SELECT, INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES, TRIGGER, MAINTAIN')
           OR pg_catalog.has_any_column_privilege(c.oid, 'SELECT, INSERT, UPDATE, REFERENCES'))
);

CREATE FUNCTION mysql.metadata_routine_visible(routine_oid pg_catalog.oid, owner_oid pg_catalog.oid, namespace_oid pg_catalog.oid)
RETURNS boolean LANGUAGE sql STABLE STRICT PARALLEL SAFE
RETURN NOT pg_catalog.pg_is_other_temp_schema(namespace_oid)
       AND pg_catalog.has_schema_privilege(namespace_oid, 'USAGE')
       AND (pg_catalog.pg_has_role(owner_oid, 'USAGE') OR pg_catalog.has_function_privilege(routine_oid, 'EXECUTE'));

CREATE FUNCTION mysql.metadata_column_privileges(relation_oid pg_catalog.oid, column_num smallint)
RETURNS pg_catalog.text LANGUAGE sql STABLE STRICT PARALLEL SAFE
RETURN pg_catalog.concat_ws(',',
    CASE WHEN pg_catalog.has_column_privilege(relation_oid, column_num, 'SELECT') THEN 'select' END,
    CASE WHEN pg_catalog.has_column_privilege(relation_oid, column_num, 'INSERT') THEN 'insert' END,
    CASE WHEN pg_catalog.has_column_privilege(relation_oid, column_num, 'UPDATE') THEN 'update' END,
    CASE WHEN pg_catalog.has_column_privilege(relation_oid, column_num, 'REFERENCES') THEN 'references' END);

-- SHOW uses the session temporary table only for an unqualified name.
CREATE FUNCTION mysql.show_relation_oid(schema_name text, table_name text, use_temp boolean)
    RETURNS oid LANGUAGE plpgsql STABLE SET search_path = pg_catalog AS $$
DECLARE
    target oid;
    persistence "char";
BEGIN
    SELECT c.oid, c.relpersistence INTO target, persistence
      FROM pg_catalog.pg_class c
      JOIN pg_catalog.pg_namespace n ON n.oid = c.relnamespace
     WHERE c.relname = table_name AND mysql.metadata_table_visible(c.oid)
       AND (n.nspname = schema_name OR (use_temp AND n.oid = pg_catalog.pg_my_temp_schema()))
     ORDER BY (n.oid = pg_catalog.pg_my_temp_schema()) DESC
     LIMIT 1;
    IF persistence = 't' AND EXISTS
        (SELECT FROM pg_catalog.pg_seclabel s WHERE s.classoid = 'pg_catalog.pg_class'::pg_catalog.regclass
           AND s.objoid = target AND s.objsubid = 0 AND s.provider = 'pg_mysql_temp_db'
           AND s.label <> COALESCE(schema_name, '')) THEN
        RAISE EXCEPTION USING ERRCODE = '0A000', MESSAGE = 'temporary table belongs to another logical database';
    END IF;
    RETURN target;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.show_table_columns(pg_catalog.text, pg_catalog.text)
    RETURNS SETOF record LANGUAGE plpgsql STABLE AS $$
DECLARE
    schemaName pg_catalog.varchar(128);
    tableName pg_catalog.varchar(128);
    tabOid pg_catalog.oid;
    columns record;
BEGIN
    IF ($1 IS NOT NULL) THEN
        schemaName := $1;
    ELSE
        schemaName := mysql.database();
        IF (schemaName IS NULL) THEN
            RAISE EXCEPTION USING ERRCODE = 'M1046', MESSAGE = 'No database selected';
        END IF;
    END IF;
    IF (pg_catalog.lower(schemaName) = 'information_schema') THEN
        schemaName := 'mys_informa_schema';
    ELSIF (pg_catalog.lower(schemaName) = 'sys') THEN
        schemaName := 'mys_sys';
    END IF;
    IF ($2 IS NOT NULL) THEN
        tableName := $2;
    ELSE
        RAISE EXCEPTION 'invalid table name';
    END IF;

    IF NOT EXISTS (SELECT FROM pg_catalog.pg_namespace n WHERE n.nspname = schemaName) THEN
        RAISE EXCEPTION 'invalid schema name';
    END IF;
    tabOid := mysql.show_relation_oid(schemaName, tableName, $1 IS NULL);
    IF tabOid IS NULL OR tabOid < 16384 THEN
        RAISE EXCEPTION 'invalid table name';
    END IF;

    FOR columns IN
        SELECT
            att.attname::varchar(256) AS Field,
            mysql.column_type(CASE WHEN att.attidentity <> '' THEN COALESCE(mysql.column_domain(att.attrelid, att.attnum), att.atttypid) ELSE att.atttypid END, att.atttypmod)::varchar(64) AS Type,
            (CASE WHEN att.attnotnull THEN 'NO' ELSE 'YES' END)::varchar(8) AS NULL,
            (mysql.get_column_key(att.attrelid, att.attname))::varchar(256) AS Key,
            (mysql.amend_def_val(pg_get_expr((SELECT ad.adbin FROM pg_catalog.pg_attrdef ad WHERE ad.adnum = att.attnum AND ad.adrelid = att.attrelid AND att.attgenerated = ''), tabOid)))::text AS DEFAULT,
            mysql.column_extra(att.attrelid, att.attnum) COLLATE pg_catalog."C"::text AS Extra
        FROM pg_catalog.pg_attribute att
        WHERE att.attnum > 0 AND NOT att.attisdropped AND pg_catalog.has_column_privilege(att.attrelid, att.attnum, 'SELECT, INSERT, UPDATE, REFERENCES')
          AND att.attrelid = tabOid AND att.attname != 'tableoid' AND att.attname != 'cmax' AND
                att.attname != 'xmax' AND att.attname != 'cmin' AND att.attname != 'xmin' AND
                att.attname != 'ctid' AND att.attname NOT LIKE '%pg.dropped.%'
                ORDER BY att.attnum
    LOOP
        RETURN NEXT columns;
    END LOOP;

    RETURN;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.show_table_full_columns(pg_catalog.text, pg_catalog.text)
    RETURNS SETOF record LANGUAGE plpgsql STABLE AS $$
DECLARE
    schemaName pg_catalog.varchar(128);
    tableName pg_catalog.varchar(128);
    tabOid pg_catalog.oid;
    columns record;
BEGIN
    IF ($1 IS NOT NULL) THEN
        schemaName := $1;
    ELSE
        schemaName := mysql.database();
        IF (schemaName IS NULL) THEN
            RAISE EXCEPTION USING ERRCODE = 'M1046', MESSAGE = 'No database selected';
        END IF;
    END IF;
    IF (pg_catalog.lower(schemaName) = 'information_schema') THEN
        schemaName := 'mys_informa_schema';
    ELSIF (pg_catalog.lower(schemaName) = 'sys') THEN
        schemaName := 'mys_sys';
    END IF;
    IF ($2 IS NOT NULL) THEN
        tableName := $2;
    ELSE
        RAISE EXCEPTION 'invalid table name';
    END IF;

    IF NOT EXISTS (SELECT FROM pg_catalog.pg_namespace n WHERE n.nspname = schemaName) THEN
        RAISE EXCEPTION 'invalid schema name';
    END IF;
    tabOid := mysql.show_relation_oid(schemaName, tableName, $1 IS NULL);
    IF tabOid IS NULL OR tabOid < 16384 THEN
        RAISE EXCEPTION 'invalid table name';
    END IF;

    FOR columns IN
        SELECT
            att.attname::varchar(256) AS Field,
            mysql.column_type(CASE WHEN att.attidentity <> '' THEN COALESCE(mysql.column_domain(att.attrelid, att.attnum), att.atttypid) ELSE att.atttypid END, att.atttypmod)::varchar(64) AS Type,
            (SELECT colla.collname FROM pg_catalog.pg_collation colla WHERE colla.oid = att.attcollation)::varchar(256) AS Collation,
            (CASE WHEN att.attnotnull THEN 'NO' ELSE 'YES' END)::varchar(8) AS NULL,
            (mysql.get_column_key(att.attrelid, att.attname))::varchar(256) AS Key,
            (mysql.amend_def_val(pg_get_expr((SELECT ad.adbin FROM pg_catalog.pg_attrdef ad WHERE ad.adnum = att.attnum AND ad.adrelid = att.attrelid AND att.attgenerated = ''), tabOid)))::text AS DEFAULT,
            mysql.column_extra(att.attrelid, att.attnum) COLLATE pg_catalog."C"::text AS Extra,
            mysql.metadata_column_privileges(att.attrelid, att.attnum)::varchar(256) AS Privileges,
            (CASE WHEN col_description(att.attrelid, att.attnum) IS NOT NULL THEN col_description(att.attrelid, att.attnum) ELSE '' END)::varchar(512) AS Comment
        FROM pg_catalog.pg_attribute att
        WHERE att.attnum > 0 AND NOT att.attisdropped AND pg_catalog.has_column_privilege(att.attrelid, att.attnum, 'SELECT, INSERT, UPDATE, REFERENCES')
          AND att.attrelid = tabOid AND att.attname != 'tableoid' AND att.attname != 'cmax' AND
                att.attname != 'xmax' AND att.attname != 'cmin' AND att.attname != 'xmin' AND
                att.attname != 'ctid' AND att.attname NOT LIKE '%pg.dropped.%'
                ORDER BY att.attnum
    LOOP
        RETURN NEXT columns;
    END LOOP;

    RETURN;
END;
$$;

SET LOCAL search_path = mysql, pg_catalog, public;

CREATE OR REPLACE FUNCTION mysql.show_create_table(pg_catalog.text, pg_catalog.text)
    RETURNS pg_catalog.text LANGUAGE plpgsql STABLE AS $$
DECLARE
    schema_name text := COALESCE($1, mysql.database());
    rel record;
    ddl text;
BEGIN
    IF $2 IS NULL THEN
        RAISE EXCEPTION 'invalid table name';
    END IF;
    CASE pg_catalog.lower(schema_name)
        WHEN 'information_schema' THEN schema_name := 'mys_informa_schema';
        WHEN 'sys' THEN schema_name := 'mys_sys';
        ELSE NULL;
    END CASE;

    SELECT c.oid, c.relnamespace, n.nspname, c.relkind, c.relpersistence, c.relispartition, c.relrowsecurity, a.amname
      INTO rel
      FROM pg_catalog.pg_class c
      JOIN pg_catalog.pg_namespace n ON n.oid = c.relnamespace
      LEFT JOIN pg_catalog.pg_am a ON a.oid = c.relam
     WHERE c.oid = mysql.show_relation_oid(schema_name, $2, $1 IS NULL);
    IF NOT FOUND THEN
        IF schema_name IS NULL THEN
            RAISE EXCEPTION USING ERRCODE = 'M1046', MESSAGE = 'No database selected';
        END IF;
        RAISE EXCEPTION 'Table ''%.%'' doesn''t exist', schema_name, $2;
    END IF;
    IF rel.relkind = 'p' OR rel.relispartition OR EXISTS
        (SELECT FROM pg_catalog.pg_inherits WHERE inhparent = rel.oid OR inhrelid = rel.oid) THEN
        RAISE EXCEPTION USING ERRCODE = '0A000', MESSAGE = 'MySQL DDL cannot represent PostgreSQL partitions or inheritance; use pg_dump for this table';
    END IF;
    IF rel.relkind = 'v' THEN
        RETURN mysql.show_create_view_impl(rel.nspname, $2);
    END IF;
    IF rel.relkind <> 'r' OR rel.amname NOT IN ('heap', 'tde_heap') THEN
        RAISE EXCEPTION USING ERRCODE = '0A000', MESSAGE = 'MySQL DDL cannot represent this PostgreSQL relation; use pg_dump';
    END IF;
    IF rel.relrowsecurity OR EXISTS (SELECT FROM pg_catalog.pg_policy WHERE polrelid = rel.oid) THEN
        RAISE EXCEPTION USING ERRCODE = '0A000', MESSAGE = 'MySQL DDL cannot represent PostgreSQL row policies; use pg_dump';
    END IF;

    ddl := mysql.show_create_table_impl(rel.relnamespace, rel.oid, rel.nspname, $2);
    IF rel.relpersistence = 't' THEN
        ddl := pg_catalog.regexp_replace(ddl, '^CREATE TABLE ', 'CREATE TEMPORARY TABLE ');
    END IF;
    CASE rel.amname
        WHEN 'tde_heap' THEN RETURN pg_catalog.concat(ddl, ' ENCRYPTION=''Y''');
        WHEN 'heap'     THEN RETURN pg_catalog.concat(ddl, ' ENCRYPTION=''N''');
        ELSE RETURN ddl;
    END CASE;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.show_create_view(pg_catalog.text, pg_catalog.text)
    RETURNS pg_catalog.text LANGUAGE plpgsql STABLE AS $$
DECLARE
    schName pg_catalog.text;
    tabName pg_catalog.text;
    schOid pg_catalog.oid;
    isTableOrView pg_catalog.int4;
    records record;
BEGIN
    IF ($1 IS NOT NULL) THEN
        schName := $1;
    ELSE
        schName := mysql.database();
        IF (schName IS NULL) THEN
            RAISE EXCEPTION USING ERRCODE = 'M1046', MESSAGE = 'No database selected';
        END IF;
    END IF;
    IF (pg_catalog.lower(schName) = 'information_schema') THEN
        schName := 'mys_informa_schema';
    ELSIF (pg_catalog.lower(schName) = 'sys') THEN
        schName := 'mys_sys';
    END IF;
    IF ($2 IS NOT NULL) THEN
        tabName := $2;
    ELSE
        RAISE EXCEPTION 'invalid table name';
    END IF;

    schOid := 0;
    isTableOrView := 0;

    FOR records IN
        SELECT oid FROM pg_namespace WHERE nspname = schName
    LOOP
        schOid := records.oid;
    END LOOP;
    IF (schOid = 0) THEN
        RAISE EXCEPTION 'Table ''%.%'' doesn''t exist', schName, tabName;
    END IF;

    FOR records IN
        SELECT viewname FROM pg_catalog.pg_views WHERE (schemaname = schName) AND (viewname = tabName)
    LOOP
        isTableOrView := 2;
    END LOOP;

    IF (isTableOrView = 0) THEN
        FOR records IN
            SELECT oid FROM pg_class WHERE (relname = tabName) AND (relnamespace = schOid)
        LOOP
            isTableOrView := 1;
        END LOOP;
    END IF;

    IF (isTableOrView = 1) THEN
        RAISE EXCEPTION '''%.%'' is not VIEW', schName, tabName;
    ELSIF (isTableOrView = 2) THEN
        RETURN mysql.show_create_view_impl(schName, tabName);
    ELSE
        RAISE EXCEPTION 'Table ''%.%'' doesn''t exist', schName, tabName;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.show_table_indexs(pg_catalog.text, pg_catalog.text)
    RETURNS SETOF record LANGUAGE plpgsql STABLE AS $$
DECLARE
    schName pg_catalog.text;
    tabName pg_catalog.text;
    schOid pg_catalog.oid;
    tabOid pg_catalog.oid;
    keys pg_catalog.int4[];
    element pg_catalog.int4;
    records record;
    subRecords record;
BEGIN
    IF ($1 IS NOT NULL) THEN
        schName := $1;
    ELSE
        schName := mysql.database();
        IF (schName IS NULL) THEN
            RAISE EXCEPTION USING ERRCODE = 'M1046', MESSAGE = 'No database selected';
        END IF;
    END IF;
    IF (pg_catalog.lower(schName) = 'information_schema') THEN
        schName := 'mys_informa_schema';
    ELSIF (pg_catalog.lower(schName) = 'sys') THEN
        schName := 'mys_sys';
    END IF;
    IF ($2 IS NOT NULL) THEN
        tabName := $2;
    ELSE
        RAISE EXCEPTION 'invalid table name';
    END IF;

    schOid := 0;
    tabOid := 0;

    FOR records IN
        SELECT oid FROM pg_namespace WHERE nspname = schName
    LOOP
        schOid := records.oid;
    END LOOP;
    IF (schOid = 0) THEN
        RAISE EXCEPTION 'Table ''%.%'' doesn''t exist', schName, tabName;
    END IF;

    FOR records IN
        SELECT oid FROM pg_class WHERE (16384 <= oid) AND (relname = tabName) AND (relnamespace = schOid)
    LOOP
        tabOid := records.oid;
    END LOOP;
    IF (tabOid = 0) THEN
        RAISE EXCEPTION 'Table ''%.%'' doesn''t exist', schName, tabName;
    END IF;

    FOR records IN
        SELECT ind.indexrelid, ind.indkey, ind.indisunique FROM pg_catalog.pg_index ind WHERE ind.indrelid = tabOid
    LOOP
            FOR subRecords IN
                SELECT
                    (SELECT cl.relname FROM pg_class cl WHERE (cl.oid = tabOid))::varchar(256) AS table_name,
                    (CASE WHEN records.indisunique = 1 THEN 0 ELSE 1 END)::int AS Non_unique,
                    mysql.index_key_name(records.indexrelid)::varchar(256) AS key_name,
                    k.seq::int AS Seq_in_index,
                    att.attname::varchar(256) AS Column_name,
                    'A'::varchar(256) AS Collation,
                    0::int AS Cardinality,
                    k.sub_part::int AS Sub_part,
                    NULL::varchar(256) AS Packed,
                    (CASE WHEN att.attnotnull THEN '' ELSE 'YES' END)::varchar(8) AS _null,
                    pg_catalog.upper((SELECT CASE WHEN am.amname='mysql_prefix' THEN 'btree' ELSE am.amname END FROM pg_am am WHERE am.oid = (SELECT cl.relam FROM pg_class cl WHERE cl.oid = records.indexrelid)))::varchar(256) AS Index_type,
                    ''::varchar(512) AS _comment,
                    ''::varchar(512) AS Index_comment
                FROM mysql.index_key_parts(records.indexrelid) k
                    JOIN pg_catalog.pg_attribute att ON att.attrelid = tabOid AND att.attname = k.column_name
                ORDER BY k.seq
            LOOP
                RETURN NEXT subRecords;
            END LOOP;
    END LOOP;

    --XFOR records IN
    --X    select con.conrelid, con.conname, con.conkey FROM pg_catalog.pg_constraint con WHERE con.conrelid = tabOid and con.contype = 'f'
    --XLOOP
    --X    FOREACH element IN ARRAY records.conkey LOOP
    --X        FOR subRecords IN
    --X            select
    --X                (select cl.relname from pg_class cl where (cl.oid = records.conrelid))::varchar(256) as table_name,
    --X                1::int as Non_unique,
    --X                records.conname::varchar(256) as key_name,
    --X                1::int as Seq_in_index,
    --X                (select att.attname from pg_attribute att where (att.attnum = records.conkey[1]) and (att.attrelid = tabOid))::varchar(256) as Column_name,
    --X                'A'::varchar(256) as Collation,
    --X                0::int as Cardinality,
    --X                NULL::int as Sub_part,
    --X                NULL::varchar(256) as Packed,
    --X                ''::varchar(8) as _null,
    --X                'BTREE'::varchar(256) as Index_type,
    --X                ''::varchar(512) as _comment,
    --X                ''::varchar(512) as Index_comment
    --X            from pg_catalog.pg_attribute att
    --X            where att.attrelid = tabOid and att.attnum = element
    --X        LOOP
    --X            return next subRecords;
    --X        END LOOP;
    --X    END LOOP;
    --XEND LOOP;

    RETURN;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.show_create_table_impl(pg_catalog.oid, pg_catalog.oid,
                                                        pg_catalog.text, pg_catalog.text)
    RETURNS pg_catalog.text LANGUAGE plpgsql STABLE AS $$
DECLARE
    ret pg_catalog.text;
    schOid pg_catalog.oid;
    tabOid pg_catalog.oid;
    schName pg_catalog.text;
    tabName pg_catalog.text;
    columnIndex pg_catalog.int4;
    autoInc pg_catalog.int8;
    tableComment pg_catalog.text;
    columnNames pg_catalog.text;
    columnNums pg_catalog.text;
    records record;
BEGIN
    schOid := $1;
    tabOid := $2;
    schName := $3;
    tabName := $4;
    columnIndex := 0;

    ret := pg_catalog.concat('CREATE TABLE `', replace(tabName, '`', '``'), '` (');

    FOR records IN
        SELECT mysql.auto_increment_value(att.attrelid, att.attnum) AS next_id, mysql.column_extra(att.attrelid, att.attnum) COLLATE pg_catalog."C" AS extra, att.attname AS column_name,
                mysql.column_default(att.attrelid, att.attnum) AS column_default,
                mysql.column_generation(att.attrelid, att.attnum) AS generation,
                (CASE WHEN att.attnotnull THEN 'NO' ELSE 'YES' END) AS is_nullable,
                mysql.column_type(CASE WHEN att.attidentity <> '' THEN COALESCE(mysql.column_domain(att.attrelid, att.attnum), att.atttypid) ELSE att.atttypid END, att.atttypmod)::varchar(64) AS column_type,
                col_description(att.attrelid, att.attnum) AS column_comment,
                att.attnum::int4 AS attnum,
                (SELECT coll.collname FROM pg_collation coll WHERE coll.oid = att.attcollation)::varchar(128) AS column_collation
            FROM pg_catalog.pg_attribute att
            WHERE att.attrelid = tabOid AND 0 < att.attnum AND att.attisdropped = FALSE
            ORDER BY att.attnum
    LOOP
        IF (0 < records.attnum) THEN
            IF (0 < columnIndex) THEN
                ret := pg_catalog.concat(ret, E',\n  ');
            ELSE
                ret := pg_catalog.concat(ret, E'\n  ');
            END IF;

            ret := pg_catalog.concat(ret, '`');
            ret := pg_catalog.concat(ret, replace(records.column_name, '`', '``'));
            ret := pg_catalog.concat(ret, '`');
            ret := pg_catalog.concat(ret, ' ', records.column_type);
            IF (records.generation IS NOT NULL) THEN
                ret := pg_catalog.concat(ret, ' GENERATED ALWAYS AS (', records.generation, ') ',
                    pg_catalog.split_part(records.extra, ' ', 1));
            END IF;
            IF (records.is_nullable = 'NO') THEN
                ret := pg_catalog.concat(ret, ' NOT NULL');
            END IF;
            IF records.next_id IS NOT NULL THEN
                autoInc := records.next_id;
                ret := pg_catalog.concat(ret, ' AUTO_INCREMENT');
            ELSIF records.column_default IS NOT NULL THEN
                ret := pg_catalog.concat(ret, ' DEFAULT ', records.column_default);
            ELSE
                IF (records.is_nullable != 'NO' AND records.generation IS NULL) THEN
                    ret := pg_catalog.concat(ret, ' DEFAULT NULL');
                END IF;
            END IF;

            IF (POSITION('on update' IN records.extra) > 0) THEN
                ret := pg_catalog.concat(ret, ' ', SUBSTRING(records.extra FROM POSITION('on update' IN records.extra)));
            END IF;
            IF (records.column_collation IS NOT NULL) THEN
                ret := pg_catalog.concat(ret, ' COLLATE ', records.column_collation);
            END IF;

            IF (records.column_comment IS NOT NULL) THEN
                ret := pg_catalog.concat(ret, ' COMMENT ', mysql.string_literal(records.column_comment));
            END IF;

            columnIndex := columnIndex + 1;
        END IF;
    END LOOP;

    FOR records IN
        --select cl.relname, ind.indrelid, ind.indkey, ind.indnatts, ind.indnkeyatts, ind.indisunique, ind.indisprimary
        --    from pg_class cl,
        --        (select * from pg_index where indrelid = tabOid) ind
        --    where cl.oid = ind.indexrelid
        SELECT ind.indexrelid, ind.indrelid, ind.indkey, ind.indnatts, ind.indnkeyatts, ind.indisunique, ind.indisprimary, mysql.index_key_name(ind.indexrelid) AS indname
            FROM pg_index ind WHERE ind.indrelid = tabOid
            ORDER BY ind.indisprimary DESC, ind.indexrelid
        --select ind.indrelid, ind.indkey, ind.indnatts, ind.indnkeyatts, ind.indisunique, ind.indisprimary, cl.relname
        --    from pg_index ind join pg_class cl on ind.indrelid = cl.oid
        --    where ind.indrelid = tabOid and cl.oid = tabOid
    LOOP
        SELECT pg_catalog.string_agg(pg_catalog.concat('`', replace(k.column_name, '`', '``'), '`',
                CASE WHEN k.sub_part IS NOT NULL THEN pg_catalog.concat('(', k.sub_part, ')') END), ',' ORDER BY k.seq)
            FROM mysql.index_key_parts(records.indexrelid) k INTO columnNames;
        CONTINUE WHEN columnNames IS NULL;
        ret := pg_catalog.concat(ret, E',\n  ');
        --execute format('select GROUP_CONCAT(attname separator \'`,`\')
        --                    from pg_attribute
        --                    where attrelid = %s and attnum in (%s)',
        --               records.indrelid, columnNums)
        IF (records.indisprimary = 1) THEN
            ret := pg_catalog.concat(ret, 'PRIMARY KEY (', columnNames, ')');
        ELSIF (records.indisunique = 1) THEN
            ret := pg_catalog.concat(ret, 'UNIQUE KEY `', replace(records.indname, '`', '``'), '` (', columnNames, ')');
        ELSE
            ret := pg_catalog.concat(ret, 'KEY `', replace(records.indname, '`', '``'), '` (', columnNames, ')');
        END IF;
    END LOOP;

    FOR records IN
        SELECT
            cons.conname,
            --(select group_concat(att.attname separator ',') from pg_attribute att where (0 < array_position(cons.conkey, att.attnum)) and (att.attrelid = tabOId)) as column_name,
            (SELECT pg_catalog.string_agg(replace(att.attname, '`', '``'), '`,`' ORDER BY k.ord) FROM pg_catalog.unnest(cons.conkey) WITH ORDINALITY k(num,ord) JOIN pg_catalog.pg_attribute att ON att.attnum=k.num AND att.attrelid=tabOId) AS column_name,
            (SELECT pg_catalog.concat(CASE WHEN cl.relnamespace <> schOid THEN pg_catalog.concat(replace(n.nspname, '`', '``'), '`.`') END, replace(cl.relname, '`', '``')) FROM pg_catalog.pg_class cl JOIN pg_catalog.pg_namespace n ON n.oid=cl.relnamespace WHERE cl.oid=cons.confrelid) AS ref_table_name,
            --(select group_concat(att.attname separator ',') from pg_attribute att where (0 < array_position(cons.confkey, att.attnum)) and (att.attrelid = cons.confrelid)) as ref_column_name,
            (SELECT pg_catalog.string_agg(replace(att.attname, '`', '``'), '`,`' ORDER BY k.ord) FROM pg_catalog.unnest(cons.confkey) WITH ORDINALITY k(num,ord) JOIN pg_catalog.pg_attribute att ON att.attnum=k.num AND att.attrelid=cons.confrelid) AS ref_column_name,
            cons.confdeltype,
            cons.confupdtype
        FROM pg_constraint cons
        WHERE (cons.contype = 'f') AND (cons.conrelid = tabOid) ORDER BY cons.conname
    LOOP
        ret := pg_catalog.concat(ret, E',\n  ');
        ret := pg_catalog.concat(ret, 'CONSTRAINT `');
        ret := pg_catalog.concat(ret, replace(records.conname, '`', '``'));
        ret := pg_catalog.concat(ret, '` FOREIGN KEY (`');
        ret := pg_catalog.concat(ret, records.column_name);
        ret := pg_catalog.concat(ret, '`) REFERENCES `');
        ret := pg_catalog.concat(ret, records.ref_table_name);
        ret := pg_catalog.concat(ret, '` (`');
        ret := pg_catalog.concat(ret, records.ref_column_name);
        ret := pg_catalog.concat(ret, '`) ON DELETE ');
        IF (records.confdeltype = 'a') THEN
            ret := pg_catalog.concat(ret, 'RESTRICT ');
        ELSIF (records.confdeltype = 'c') THEN
            ret := pg_catalog.concat(ret, 'CASCADE ');
        ELSIF (records.confdeltype = 'd') THEN
            ret := pg_catalog.concat(ret, 'SET DEFAULT ');
        ELSIF (records.confdeltype = 'n') THEN
            ret := pg_catalog.concat(ret, 'SET NULL ');
        ELSE
            ret := pg_catalog.concat(ret, 'RESTRICT ');
        END IF;
        ret := pg_catalog.concat(ret, ' ON UPDATE ');
        IF (records.confupdtype = 'a') THEN
            ret := pg_catalog.concat(ret, 'RESTRICT ');
        ELSIF (records.confupdtype = 'c') THEN
            ret := pg_catalog.concat(ret, 'CASCADE ');
        ELSIF (records.confupdtype = 'd') THEN
            ret := pg_catalog.concat(ret, 'SET DEFAULT ');
        ELSIF (records.confupdtype = 'n') THEN
            ret := pg_catalog.concat(ret, 'SET NULL ');
        ELSE
            ret := pg_catalog.concat(ret, 'RESTRICT ');
        END IF;
    END LOOP;

    FOR records IN SELECT d AS definition FROM mysql.pending_fk_definitions(tabOid) d LOOP
        ret := pg_catalog.concat(ret, E',\n  ', records.definition);
    END LOOP;

    FOR records IN
        SELECT cons.conname, mysql.check_expression(cons.oid) AS expression, cons.conenforced
        FROM pg_catalog.pg_constraint cons
        WHERE cons.contype = 'c' AND cons.conrelid = tabOid
          AND cons.oid IS DISTINCT FROM mysql.domain_guard(tabOid, cons.conkey[1])
        ORDER BY cons.conname
    LOOP
        ret := pg_catalog.concat(ret, E',\n  CONSTRAINT `', replace(records.conname, '`', '``'),
                    '` CHECK (', records.expression, ')', CASE WHEN records.conenforced THEN ' ENFORCED' END);
    END LOOP;

    IF (0 < autoInc) THEN
        -- identity metadata already supplies the next value
        ret := pg_catalog.concat(ret, E'\n) ENGINE=InnoDB AUTO_INCREMENT=', autoInc::text, ' DEFAULT CHARSET=utf8mb4');
    ELSE
        ret := pg_catalog.concat(ret, E'\n) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4');
    END IF;

    ret := pg_catalog.concat(ret, ' COLLATE=', COALESCE((SELECT CASE label WHEN 'case_insensitive' THEN 'utf8mb4_general_ci' WHEN 'case_sensitive' THEN 'utf8mb4_bin' ELSE label END FROM pg_catalog.pg_seclabel
        WHERE classoid = 'pg_class'::regclass AND objoid = tabOid AND objsubid = 0 AND PROVIDER = 'pg_mysql'), 'utf8mb4_general_ci'));
    SELECT COALESCE(ds.description, '')
      INTO tableComment
      FROM pg_catalog.pg_description ds
     WHERE ds.objoid = tabOid
       AND ds.classoid = 'pg_catalog.pg_class'::pg_catalog.regclass
       AND ds.objsubid = 0;
    tableComment := COALESCE(tableComment, '');
    IF (tableComment != '') THEN
        ret := pg_catalog.concat(ret, ' COMMENT ', mysql.string_literal(tableComment));
    END IF;

    RETURN ret;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.show_table_indexs_for_8(pg_catalog.text, pg_catalog.text)
    RETURNS SETOF record LANGUAGE plpgsql STABLE AS $$
DECLARE
    schName pg_catalog.text;
    tabName pg_catalog.text;
    schOid pg_catalog.oid;
    tabOid pg_catalog.oid;
    keys pg_catalog.int4[];
    element pg_catalog.int4;
    records record;
    subRecords record;
BEGIN
    IF ($1 IS NOT NULL) THEN
        schName := $1;
    ELSE
        schName := mysql.database();
        IF (schName IS NULL) THEN
            RAISE EXCEPTION USING ERRCODE = 'M1046', MESSAGE = 'No database selected';
        END IF;
    END IF;
    IF (pg_catalog.lower(schName) = 'information_schema') THEN
        schName := 'mys_informa_schema';
    ELSIF (pg_catalog.lower(schName) = 'sys') THEN
        schName := 'mys_sys';
    END IF;
    IF ($2 IS NOT NULL) THEN
        tabName := $2;
    ELSE
        RAISE EXCEPTION 'invalid table name';
    END IF;

    schOid := 0;
    tabOid := 0;

    FOR records IN
        SELECT oid FROM pg_namespace WHERE nspname = schName
    LOOP
        schOid := records.oid;
    END LOOP;
    IF (schOid = 0) THEN
        RAISE EXCEPTION 'Table ''%.%'' doesn''t exist', schName, tabName;
    END IF;

    FOR records IN
        SELECT oid FROM pg_class WHERE (16384 <= oid) AND (relname = tabName) AND (relnamespace = schOid)
    LOOP
        tabOid := records.oid;
    END LOOP;
    IF (tabOid = 0) THEN
        RAISE EXCEPTION 'Table ''%.%'' doesn''t exist', schName, tabName;
    END IF;

    FOR records IN
        SELECT ind.indexrelid, ind.indkey, ind.indisunique FROM pg_catalog.pg_index ind WHERE ind.indrelid = tabOid
    LOOP
            FOR subRecords IN
                SELECT
                    (SELECT cl.relname FROM pg_class cl WHERE (cl.oid = tabOid))::varchar(256) AS table_name,
                    (CASE WHEN records.indisunique = 1 THEN 0 ELSE 1 END)::int AS Non_unique,
                    mysql.index_key_name(records.indexrelid)::varchar(256) AS key_name,
                    k.seq::int AS Seq_in_index,
                    att.attname::varchar(256) AS Column_name,
                    'A'::varchar(256) AS Collation,
                    0::int AS Cardinality,
                    k.sub_part::int AS Sub_part,
                    NULL::varchar(256) AS Packed,
                    (CASE WHEN att.attnotnull THEN '' ELSE 'YES' END)::varchar(8) AS _null,
                    pg_catalog.upper((SELECT CASE WHEN am.amname='mysql_prefix' THEN 'btree' ELSE am.amname END FROM pg_am am WHERE am.oid = (SELECT cl.relam FROM pg_class cl WHERE cl.oid = records.indexrelid)))::varchar(256) AS Index_type,
                    ''::varchar(512) AS _comment,
                    ''::varchar(512) AS Index_comment,
                    'YES'::varchar(64) AS Visible,
                    NULL::varchar(512) AS Expression
                FROM mysql.index_key_parts(records.indexrelid) k
                    JOIN pg_catalog.pg_attribute att ON att.attrelid = tabOid AND att.attname = k.column_name
                ORDER BY k.seq
            LOOP
                RETURN NEXT subRecords;
            END LOOP;
    END LOOP;

    --XFOR records IN
    --X    select con.conrelid, con.conname, con.conkey FROM pg_catalog.pg_constraint con WHERE con.conrelid = tabOid and con.contype = 'f'
    --XLOOP
    --X    FOREACH element IN ARRAY records.conkey LOOP
    --X        FOR subRecords IN
    --X            select
    --X                (select cl.relname from pg_class cl where (cl.oid = records.conrelid))::varchar(256) as table_name,
    --X                1::int as Non_unique,
    --X                records.conname::varchar(256) as key_name,
    --X                1::int as Seq_in_index,
    --X                (select att.attname from pg_attribute att where (att.attnum = records.conkey[1]) and (att.attrelid = tabOid))::varchar(256) as Column_name,
    --X                'A'::varchar(256) as Collation,
    --X                0::int as Cardinality,
    --X                NULL::int as Sub_part,
    --X                NULL::varchar(256) as Packed,
    --X                ''::varchar(8) as _null,
    --X                'BTREE'::varchar(256) as Index_type,
    --X                ''::varchar(512) as _comment,
    --X                ''::varchar(512) as Index_comment
    --X            from pg_catalog.pg_attribute att
    --X            where att.attrelid = tabOid and att.attnum = element
    --X        LOOP
    --X            return next subRecords;
    --X        END LOOP;
    --X    END LOOP;
    --XEND LOOP;

    RETURN;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.get_mysql_type_name(pg_catalog.oid)
    RETURNS pg_catalog.text LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    typeName pg_catalog.text;
BEGIN
    typeName := '';

    SELECT typname INTO typeName FROM pg_catalog.pg_type WHERE oid = $1;
    IF typeName = 'tinyint' THEN
        RETURN 'tinyint';
    ELSIF typeName = 'tinyint signed' THEN
        RETURN 'tinyint signed';
    ELSIF typeName = 'tinyint unsigned' THEN
        RETURN 'tinyint unsigned';
    ELSIF typeName = 'smallint' THEN
        RETURN 'smallint';
    ELSIF typeName = 'smallint signed' THEN
        RETURN 'smallint signed';
    ELSIF typeName = 'smallint unsigned' THEN
        RETURN 'smallint unsigned';
    ELSIF typeName = 'mediumint' THEN
        RETURN 'mediumint';
    ELSIF typeName = 'mediumint signed' THEN
        RETURN 'mediumint signed';
    ELSIF typeName = 'mediumint unsigned' THEN
        RETURN 'mediumint unsigned';
    ELSIF typeName = 'int4' THEN
        RETURN 'int';
    ELSIF typeName = 'int signed' THEN
        RETURN 'int signed';
    ELSIF typeName = 'int unsigned' THEN
        RETURN 'int unsigned';
    ELSIF typeName = 'int8' THEN
        RETURN 'bigint';
    ELSIF typeName = 'bigint signed' THEN
        RETURN 'bigint signed';
    ELSIF typeName = 'bigint unsigned' THEN
        RETURN 'bigint unsigned';
    ELSIF typeName = 'varchar' THEN
        RETURN 'varchar';
    ELSIF typeName = 'bpchar' THEN
        RETURN 'char';
    ELSIF typeName = 'text' THEN
        RETURN 'text';
    ELSIF typeName = 'date' THEN
        RETURN 'date';
    ELSIF typeName = 'time' THEN
        RETURN 'time';
    ELSIF typeName = 'datetime' THEN
        RETURN 'datetime';
    ELSIF typeName = 'timestamp' THEN
        RETURN 'timestamp';
    ELSIF typeName = 'bit' THEN
        RETURN 'bit';
    ELSIF typeName = 'varbit' THEN
        RETURN 'bit';
    ELSIF typeName = 'binary' THEN
        RETURN 'binary';
    ELSIF typeName = 'varbinary' THEN
        RETURN 'varbinary';
    ELSIF typeName = 'tinyblob' THEN
        RETURN 'tinyblob';
    ELSIF typeName = 'blob' THEN
        RETURN 'blob';
    ELSIF typeName = 'mediumblob' THEN
        RETURN 'mediumblob';
    ELSIF typeName = 'longblob' THEN
        RETURN 'longblob';
    ELSIF mysql.left(typeName, 5) = 'float' THEN
        RETURN 'float';
    ELSIF typeName = 'double' THEN
        RETURN 'double';
    ELSIF typeName = 'decimal' THEN
        RETURN 'decimal';
    ELSIF typeName = 'numeric' THEN
        RETURN 'decimal';
    ELSIF typeName = 'real' THEN
        RETURN 'double';
    ELSE
        RETURN typeName;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.get_mysql_proc_arg_mode(pg_catalog.text)
    RETURNS pg_catalog.text LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF $1 = 'i' THEN
        RETURN 'IN';
    ELSE
        RETURN 'OUT';
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.get_funcs_procs_parameters()
    RETURNS SETOF record LANGUAGE plpgsql STABLE AS $$
BEGIN
    RETURN QUERY
    SELECT
        'def'::varchar(256),
        p.pronamespace::regnamespace::text::varchar(256),
        p.proname::varchar(256),
        0::int,
        NULL::varchar(256),
        NULL::varchar(256),
        mysql.get_mysql_type_name(p.prorettype)::varchar(256),
        NULL::int,
        NULL::int,
        10::bigint,
        0::int,
        NULL::bigint,
        NULL::varchar(256),
        NULL::varchar(256),
        mysql.get_mysql_type_name(p.prorettype)::text,
        'FUNCTION'::varchar(256)
    FROM pg_catalog.pg_proc p
    WHERE mysql.metadata_routine_visible(p.oid, p.proowner, p.pronamespace)
      AND 16384 <= p.oid AND p.prokind = 'f'
      AND p.pronamespace NOT IN ('pg_catalog'::regnamespace, 'mysql'::regnamespace)
    UNION ALL
    SELECT
        'def'::varchar(256),
        p.pronamespace::regnamespace::text::varchar(256),
        p.proname::varchar(256),
        a.ord::int,
        'IN'::varchar(256),
        p.proargnames[a.ord]::varchar(256),
        mysql.get_mysql_type_name(a.typid)::varchar(256),
        NULL::int,
        NULL::int,
        10::bigint,
        0::int,
        NULL::bigint,
        NULL::varchar(256),
        NULL::varchar(256),
        mysql.get_mysql_type_name(a.typid)::text,
        'FUNCTION'::varchar(256)
    FROM pg_catalog.pg_proc p
    CROSS JOIN LATERAL pg_catalog.unnest(p.proargtypes) WITH ORDINALITY AS a(typid, ord)
    WHERE mysql.metadata_routine_visible(p.oid, p.proowner, p.pronamespace)
      AND 16384 <= p.oid AND p.prokind = 'f'
      AND p.pronamespace NOT IN ('pg_catalog'::regnamespace, 'mysql'::regnamespace)
    UNION ALL
    SELECT
        'def'::varchar(256),
        p.pronamespace::regnamespace::text::varchar(256),
        p.proname::varchar(256),
        a.ord::int,
        COALESCE(mysql.get_mysql_proc_arg_mode(p.proargmodes[a.ord]), 'IN')::varchar(256),
        p.proargnames[a.ord]::varchar(256),
        mysql.get_mysql_type_name(a.typid)::varchar(256),
        NULL::int,
        NULL::int,
        10::bigint,
        0::int,
        NULL::bigint,
        NULL::varchar(256),
        NULL::varchar(256),
        mysql.get_mysql_type_name(a.typid)::text,
        'PROCEDURE'::varchar(256)
    FROM pg_catalog.pg_proc p
    CROSS JOIN LATERAL pg_catalog.unnest(COALESCE(p.proallargtypes, p.proargtypes::oid[])) WITH ORDINALITY AS a(typid, ord)
    WHERE mysql.metadata_routine_visible(p.oid, p.proowner, p.pronamespace)
      AND 16384 <= p.oid AND p.prokind = 'p'
      AND p.pronamespace NOT IN ('pg_catalog'::regnamespace, 'mysql'::regnamespace);
END;
$$;

CREATE OR REPLACE FUNCTION mysql.show_create_trigger(p_schema varchar, p_name varchar,
                                                    OUT "Trigger" varchar, OUT sql_mode varchar, OUT "SQL Original Statement" text,
                                                    OUT character_set_client varchar, OUT collation_connection varchar,
                                                    OUT "Database Collation" varchar, OUT "Created" mysql.datetime)
    RETURNS pg_catalog.record LANGUAGE sql AS $$
    SELECT trigger_name,
           sql_mode,
           pg_catalog.concat('CREATE DEFINER=`', DEFINER, '`@`%` TRIGGER `', trigger_name, '` ', action_timing, ' ', event_manipulation,
                             ' ON `', event_object_table, '` FOR EACH ', action_orientation, ' ', action_statement),
           character_set_client,
           collation_connection,
           database_collation,
           created
        FROM mys_informa_schema.triggers
        WHERE trigger_schema = p_schema AND trigger_name = p_name;
$$;

CREATE OR REPLACE FUNCTION mysql.show_create_view_impl(pg_catalog.text, pg_catalog.text)
    RETURNS pg_catalog.text LANGUAGE C STABLE STRICT AS '$libdir/pg_mysql', 'mys_show_create_view';

-- ==== pg_mysql SHOW helpers ====

CREATE FUNCTION mysql.show_diagnostics(boolean) RETURNS TABLE ("Level" text, "Code" integer, "Message" text)
    LANGUAGE C VOLATILE STRICT AS '$libdir/pg_mysql', 'mys_show_diagnostics';
