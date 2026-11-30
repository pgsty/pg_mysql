-- Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
-- Portions Copyright (c) 2019-2026, Halo Tech Co.,Ltd.

SET LOCAL search_path = mysql, pg_catalog, public;

CREATE FUNCTION mysql.column_extra(oid, integer) RETURNS text
    AS '$libdir/pg_mysql', 'mys_column_extra' LANGUAGE C STRICT STABLE;

-- A domain guard keeps the original integer type when identity uses its base.
CREATE FUNCTION mysql.column_domain(oid, integer) RETURNS oid
    LANGUAGE sql STRICT STABLE SET search_path = pg_catalog AS $$
    SELECT d.refobjid FROM pg_constraint c JOIN pg_depend d
      ON d.classid = 'pg_constraint'::regclass AND d.objid = c.oid
      AND d.refclassid = 'pg_type'::regclass
      JOIN pg_type t ON t.oid = d.refobjid AND t.typtype = 'd'
    WHERE c.conrelid = $1 AND c.conkey = ARRAY[$2]::int2[]
      AND c.contype = 'c' AND c.conname LIKE 'pg_mysql_domain_%'
    LIMIT 1 $$;

-- MySQL DECIMAL(p,s) of a numeric typmod; DECIMAL(65,30) when MySQL has none.
CREATE OR REPLACE FUNCTION mysql.decimal_ps(pg_catalog.int4)
RETURNS pg_catalog.int4[]
LANGUAGE sql IMMUTABLE STRICT PARALLEL SAFE SET search_path = pg_catalog
AS $$
SELECT CASE WHEN p BETWEEN 1 AND 65 AND s BETWEEN 0 AND 30 AND s <= p
            THEN ARRAY[p, s] ELSE ARRAY[65, 30] END
FROM (SELECT (($1 - 4) >> 16) & 65535 AS p, ((($1 - 4) & 2047) # 1024) - 1024 AS s) AS t
$$;

-- the column type; DECIMAL(65,30) comes with a warning (SHOW WARNINGS): values
-- with more than 35 integer or 30 fractional digits would not survive a replay
CREATE OR REPLACE FUNCTION mysql.decimal_column_type(pg_catalog.int4)
RETURNS pg_catalog.text
AS '$libdir/pg_mysql', 'mys_decimal_column_type'
LANGUAGE C STABLE STRICT PARALLEL RESTRICTED;

-- the MySQL key parts of an index, in order: a column, or a prefix col(n)
CREATE OR REPLACE FUNCTION mysql.index_key_parts(pg_catalog.oid,
    OUT seq pg_catalog.int4, OUT column_name pg_catalog.text, OUT sub_part pg_catalog.int4)
RETURNS SETOF record AS '$libdir/pg_mysql', 'mys_index_key_parts19'
LANGUAGE C STABLE STRICT;

-- the MySQL name of an index: PRIMARY, or its name without a "$<hex>" key suffix
CREATE OR REPLACE FUNCTION mysql.index_key_name(pg_catalog.oid)
RETURNS pg_catalog.text
AS '$libdir/pg_mysql', 'mys_sql_index_key_name'
LANGUAGE C STABLE STRICT;

-- the expression of a generated column as MySQL shows it; NULL for another column
CREATE OR REPLACE FUNCTION mysql.column_generation(pg_catalog.oid, pg_catalog.int4)
RETURNS pg_catalog.text
AS '$libdir/pg_mysql', 'mys_column_generation'
LANGUAGE C STABLE STRICT;

CREATE OR REPLACE FUNCTION mysql.amend_def_val_for_internal(pg_catalog.text)
RETURNS pg_catalog.text
AS
$$
DECLARE
    ret pg_catalog.text;
    tmp pg_catalog.int4;
BEGIN
    tmp := 0;
    tmp := position('nextval' in $1);
    if 1 = tmp then
        ret = $1;
    else
        tmp := 0;
        tmp := position('::' in $1);
        if 0 < tmp then
            ret = substring($1 from 1 for (tmp - 1));
            if lower(ret) = 'null' then
                ret = null;
            end if;
        else
            ret = $1;
        end if;
    end if;
    return ret;
END
$$
strict language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.get_column_key(pg_catalog.text, pg_catalog.text, pg_catalog.text)
RETURNS pg_catalog.text
AS
$$
declare
    ret pg_catalog.text;
    schemaName pg_catalog.varchar(128);
    tableName pg_catalog.varchar(128);
    columnName pg_catalog.varchar(128);
    indexs RECORD;
    columnIndexNum pg_catalog.int4;
BEGIN
    schemaName := $1;
    tableName := $2;
    columnName := $3;

    ret := '';

    FOR indexs IN
        select cl.relname, ind.indrelid, ind.indkey, ind.indnatts,
                ind.indnkeyatts, ind.indisunique, ind.indisprimary
            from pg_catalog.pg_class cl, pg_catalog.pg_index ind
            where (cl.oid = ind.indexrelid) and
                    (ind.indrelid = (select oid
                                        from pg_catalog.pg_class
                                        where (relname = tableName) and
                                                (relnamespace = (select oid
                                                                    from pg_catalog.pg_namespace
                                                                    where nspname = schemaName))))
    LOOP
        select count(*)
            from pg_catalog.pg_attribute
            where attrelid = indexs.indrelid
              and attnum = any(indexs.indkey)
              and attname = columnName
            into columnIndexNum;
        if (1 <= columnIndexNum) then
            if (indexs.indisprimary = 1) then
                ret := 'PRI';
                exit;
            else
                if (indexs.indisunique = 1) then
                    if (1 = array_length(string_to_array(indexs.indkey::text, ' '), 1)) then
                        ret := 'UNI';
                        exit;
                    else
                        ret := 'MUL';
                    end if;
                else
                    ret := 'MUL';
                end if;
            end if;
        end if;
    END LOOP;

    return ret;
END;
$$
STABLE STRICT LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.get_proc_def(funcName text,
                                              proallargtypes oid[],
                                              proargmodes "char"[],
                                              proargnames text[],
                                              prosrc text)
RETURNS text
AS
$$
DECLARE
    ret text;
    allArgNum int;
    argIndex int;
BEGIN
    ret := 'CREATE PROCEDURE';

    ret := ret || ' ';
    ret := ret || funcName;

    ret := ret || '(';
    if (proallargtypes is not null) then
        allArgNum := array_length(proallargtypes, 1);
        argIndex := 1;
        LOOP
            if (1 < argIndex) then
                ret := ret || ',';
            end if;

            if (proargmodes[argIndex] = 'i') then
                ret := ret || ' IN';
            else
                ret := ret || ' OUT';
            end if;

            ret := ret || ' ';
            ret := ret || coalesce(proargnames[argIndex], '');

            ret := ret || ' ';
            ret := ret || proallargtypes[argIndex]::regType::text;

            argIndex := argIndex + 1;
            EXIT WHEN argIndex > allArgNum;
        END LOOP;
    end if;
    ret := ret || E')\n';

    ret := ret || prosrc;

    RETURN ret;
END
$$
IMMUTABLE LANGUAGE PLPGSQL;

CREATE OR REPLACE FUNCTION mysql.get_column_extra(pg_catalog.text)
RETURNS pg_catalog.text
AS
$$
declare
    ret pg_catalog.text;
BEGIN
    ret := '';

    if (($1 is not null) and (0 < position('nextval(' in $1))) then
        ret := "auto_increment";
    end if;

    return ret;
END;
$$
IMMUTABLE LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.get_seq_in_index(pg_catalog.text, pg_catalog.int2vector)
RETURNS pg_catalog.int2
AS
$$
DECLARE
    items pg_catalog.text[];
    itemsNum int;
BEGIN
    items := string_to_array($2::text, ' ');
    itemsNum := array_length(items, 1);
    for i in 1..itemsNum loop
        if ($1 = items[i]) then
            return i;
        end if;
    end loop;

    return 0;
END
$$
strict language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.show_create_function(pg_catalog.text, pg_catalog.text)
RETURNS setof RECORD
AS
$$
DECLARE
    schName pg_catalog.varchar(128);
    funcName pg_catalog.varchar(128);
    func RECORD;
    recordNum pg_catalog.int4;
BEGIN
    schName := $1;
    funcName := $2;
    recordNum := 0;

    FOR func IN
        select
            Name,
            mysql.get_system_session_variable('sql_mode')::varchar(256) as sql_mode,
            Define,
            Character_set_client,
            Collation_connection,
            Database_Collation
        FROM mys_informa_schema.functions
        WHERE Db = schName and Name = funcName
    LOOP
        recordNum := recordNum + 1;
        return next func;
    END LOOP;

    if (recordNum = 0) then
        raise exception 'FUNCTION % does not exist', funcName;
    end if;

    return;
END;
$$
STABLE LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.show_create_procedure(pg_catalog.text, pg_catalog.text)
RETURNS setof RECORD
AS
$$
DECLARE
    schName pg_catalog.varchar(128);
    procName pg_catalog.varchar(128);
    proc RECORD;
    recordNum pg_catalog.int4;
BEGIN
    schName := $1;
    procName := $2;
    recordNum := 0;

    FOR proc IN
        select
            Name,
            mysql.get_system_session_variable('sql_mode')::varchar(256) as sql_mode,
            Define,
            Character_set_client,
            Collation_connection,
            Database_Collation
        FROM mys_informa_schema.procedures
        WHERE Db = schName and Name = procName
    LOOP
        recordNum := recordNum + 1;
        return next proc;
    END LOOP;

    if (recordNum = 0) then
        raise exception 'PROCEDURE % does not exist', procName;
    end if;

    return;
END;
$$
STABLE LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.get_proc_def(procName pg_catalog.text,
                                                procOwner pg_catalog.text,
                                                proargtypes pg_catalog.oidvector,
                                                proallargtypes pg_catalog.oid[],
                                                proargmodes "char"[],
                                                proargnames pg_catalog.text[],
                                                prosrc pg_catalog.text)
RETURNS pg_catalog.text
AS
$$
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
    if (proallargtypes is not null) then
        allArgNum := array_length(proallargtypes, 1);
        argIndex := 1;
        LOOP
            if (1 < argIndex) then
                ret := pg_catalog.concat(ret, ', ');
            end if;

            if (proargmodes[argIndex] = 'i') then
                ret := pg_catalog.concat(ret, 'IN');
            elsif (proargmodes[argIndex] = 'b') then
                ret := pg_catalog.concat(ret, 'INOUT');
            else
                ret := pg_catalog.concat(ret, 'OUT');
            end if;

            ret := pg_catalog.concat(ret, ' ');
            ret := pg_catalog.concat(ret, proargnames[argIndex]);

            ret := pg_catalog.concat(ret, ' ');
            ret := pg_catalog.concat(ret, proallargtypes[argIndex]::regType::pg_catalog.text);

            argIndex := argIndex + 1;

            EXIT WHEN argIndex > allArgNum;
        END LOOP;
    else
        argTypes := string_to_array(proargtypes::text, ' ');
        allArgNum := array_length(argTypes, 1);
        if (0 < allArgNum) then
            argIndex := 1;
            LOOP
                if (1 < argIndex) then
                    ret := pg_catalog.concat(ret, ',');
                end if;

                ret := pg_catalog.concat(ret, ' IN');

                ret := pg_catalog.concat(ret, ' ');
                ret := pg_catalog.concat(ret, proargnames[argIndex]);

                ret := pg_catalog.concat(ret, ' ');
                ret := pg_catalog.concat(ret, argTypes[argIndex]::regType::pg_catalog.text);

                argIndex := argIndex + 1;
                EXIT WHEN argIndex > allArgNum;
            END LOOP;
        end if;
    end if;
    ret := pg_catalog.concat(ret, E')\n');

    ret := pg_catalog.concat(ret, prosrc);

    RETURN ret;
END
$$
IMMUTABLE LANGUAGE PLPGSQL;

CREATE OR REPLACE FUNCTION mysql.get_func_def(funcName text,
                                              procOwner pg_catalog.text,
                                              prorettype pg_catalog.oid,
                                              proargtypes pg_catalog.oidvector,
                                              proargnames pg_catalog.text[],
                                              prosrc text)
RETURNS text
AS
$$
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
    if (0 < allArgNum) then
        LOOP
            if (1 < argIndex) then
                ret := pg_catalog.concat(ret, ', ');
            end if;

            ret := pg_catalog.concat(ret, proargnames[argIndex]);
            ret := pg_catalog.concat(ret, ' ');
            ret := pg_catalog.concat(ret, argTypes[argIndex]::regType::text);

            argIndex := argIndex + 1;
            EXIT WHEN argIndex > allArgNum;
        END LOOP;
    end if;
    ret := pg_catalog.concat(ret, ')');

    ret := pg_catalog.concat(ret, ' ');
    ret := pg_catalog.concat(ret, 'RETURNS ', prorettype::regType::text);

    ret := pg_catalog.concat(ret, E'\n');
    ret := pg_catalog.concat(ret, prosrc);

    RETURN ret;
END
$$
IMMUTABLE LANGUAGE PLPGSQL;

CREATE OR REPLACE FUNCTION mysql.get_column_key(pg_catalog.Oid, pg_catalog.text)
RETURNS pg_catalog.text
AS
$$
declare
    ret pg_catalog.text;
    tabOid pg_catalog.Oid;
    columnName pg_catalog.varchar(128);
    columnNameAttNum pg_catalog.text;
    indkeyAttNums pg_catalog.text[];
    element pg_catalog.text;
    indexs RECORD;
    columnIndexNum pg_catalog.int4;
BEGIN
    tabOid := $1;
    columnName := $2;

    ret := '';

    FOR indexs IN
        select attnum from pg_attribute where attrelid = tabOid and attname = columnName
    LOOP
        columnNameAttNum := indexs.attnum::pg_catalog.text;
    END LOOP;

    FOR indexs IN
        select ind.indrelid, ind.indkey, ind.indnkeyatts, ind.indisunique, ind.indisprimary
            from pg_index ind where (ind.indrelid = tabOid)
    LOOP
        indkeyAttNums := string_to_array(indexs.indkey::pg_catalog.text, ' ');
        FOREACH element IN ARRAY indkeyAttNums LOOP
            if (columnNameAttNum = element) then
                if (indexs.indisprimary = 1) then
                    ret := 'PRI';
                    exit;
                else
                    if (indexs.indisunique = 1) then
                        columnIndexNum := pg_catalog.position(indexs.indkey::text, ' ');
                        if (0 = columnIndexNum) then
                            columnIndexNum := 1;
                        else
                            columnIndexNum := 2;
                        end if;
                        if (1 = columnIndexNum) then
                            ret := 'UNI';
                            exit;
                        else
                            ret := 'MUL';
                        end if;
                    else
                        if (indexs.indkey is not null) and (indexs.indkey::text != '') then
                            ret := 'MUL';
                        end if;
                    end if;
                end if;
            end if;
        END LOOP;

        if (ret != '') then
            exit;
        end if;
    END LOOP;

    return ret;
END;
$$
IMMUTABLE STRICT LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.amend_def_val(pg_catalog.text)
RETURNS pg_catalog.text
AS
$$
DECLARE
    ret pg_catalog.text;
    tmp pg_catalog.int4;
BEGIN
    tmp := 0;
    tmp := position('nextval' in $1);
    if 1 = tmp then
        ret = null;
    else
        tmp := 0;
        tmp := position('::' in $1);
        if 0 < tmp then
            ret = substring($1 from 1 for (tmp - 1));
            if lower(ret) = 'null' then
                ret = null;
            end if;
        else
            ret = $1;
        end if;
    end if;
    return ret;
END
$$
strict language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.show_table_columns(pg_catalog.text, pg_catalog.text)
RETURNS setof RECORD
AS
$$
DECLARE
    schemaName pg_catalog.varchar(128);
    tableName pg_catalog.varchar(128);
    schOid pg_catalog.Oid;
    tabOid pg_catalog.Oid;
    sch RECORD;
    tab RECORD;
    columns RECORD;
BEGIN
    if ($1 is not null) then
        schemaName := $1;
    else
        schemaName := mysql.database();
        if (schemaName is null) then
            raise exception using errcode = 'M1046', message = 'No database selected';
        end if;
    end if;
    if (pg_catalog.lower(schemaName) = 'information_schema') then
        schemaName := 'mys_informa_schema';
    elsif (pg_catalog.lower(schemaName) = 'sys') then
        schemaName := 'mys_sys';
    end if;
    if ($2 is not null) then
        tableName := $2;
    else
        raise EXCEPTION 'invalid table name';
    end if;

    schOid := 0;
    tabOid := 0;

    FOR sch IN
        select oid from pg_namespace where nspname = schemaName
    LOOP
        schOid := sch.oid;
    END LOOP;
    if (schOid = 0) then
        raise EXCEPTION 'invalid schema name';
    end if;

    FOR tab IN
        select oid from pg_class where (16384 <= oid) and (relname = tableName) and (relnamespace = schOid)
    LOOP
        tabOid := tab.oid;
    END LOOP;
    if (tabOid = 0) then
        raise EXCEPTION 'invalid table name';
    end if;

    FOR columns IN
        select
            att.attname::varchar(256) as Field,
            (select
                case
                    when ty.typname='tinyint' then 'tinyint'
                    when ty.typname='tinyint signed' then 'tinyint signed'
                    when ty.typname='tinyint unsigned' then 'tinyint unsigned'
                    when ty.typname='smallint' then 'smallint'
                    when ty.typname='smallint signed' then 'smallint signed'
                    when ty.typname='smallint unsigned' then 'smallint unsigned'
                    when ty.typname='mediumint' then 'mediumint'
                    when ty.typname='mediumint signed' then 'mediumint signed'
                    when ty.typname='mediumint unsigned' then 'mediumint unsigned'
                    when ty.typname='int4' then 'int(11)'
                    when ty.typname='int signed' then 'int signed'
                    when ty.typname='int unsigned' then 'int unsigned'
                    when ty.typname='int8' then 'bigint'
                    when ty.typname='bigint signed' then 'bigint signed'
                    when ty.typname='bigint unsigned' then 'bigint unsigned'
                    when ty.typname='varchar' then pg_catalog.concat('varchar', pg_catalog.replace(format_type(att.atttypid, att.atttypmod), 'character varying', ''))
                    when ty.typname='bpchar' then pg_catalog.concat('char', pg_catalog.replace(format_type(att.atttypid, att.atttypmod), 'character', ''))
                    when ty.typname='text' then 'text'
                    when ty.typname='date' then 'date'
                    when ty.typname='time' then 'time'
                    when ty.typname='datetime' then 'datetime(6)'
                    when ty.typname='timestamp' then (pg_catalog.concat('timestamp(', att.atttypmod, ')'))
                    when ty.typname='bit' then (pg_catalog.concat('bit(', att.atttypmod, ')'))
                    when ty.typname='varbit' and att.atttypmod != -1 then (pg_catalog.concat('bit(', att.atttypmod, ')'))
                    when ty.typname='varbit' and att.atttypmod = -1 then 'bit(1)'
                    when ty.typname='binary_n' then pg_catalog.concat('binary(', att.atttypmod, ')')
            when ty.typname='binary' then 'binary'
                    when ty.typname='varbinary_n' then pg_catalog.concat('varbinary(', att.atttypmod, ')')
            when ty.typname='varbinary' then 'varbinary'
                    when ty.typname='tinyblob' then 'tinyblob'
                    when ty.typname='blob' then 'blob'
                    when ty.typname='mediumblob' then 'mediumblob'
                    when ty.typname='longblob' then 'longblob'
                    when ty.typname='float8' then 'double'
            when mysql.left(ty.typname, 5)='float' then 'float'
                    when ty.typname='double' then 'double'
                    when ty.typname='decimal' then 'decimal'
                    when ty.oid='pg_catalog.numeric'::pg_catalog.regtype then mysql.decimal_column_type(att.atttypmod)
                    when ty.typname='real' then 'double'
                    when ty.typname='year_' then 'year'
                    else ty.typname
                end
                from pg_catalog.pg_type ty
                where att.atttypid = ty.oid)::varchar(64) as Type,
            (case when att.attnotnull then 'NO' else 'YES' end)::varchar(8) as Null,
            (mysql.get_column_key(att.attrelid, att.attname))::varchar(256) as Key,
            (mysql.amend_def_val(pg_get_expr((select ad.adbin from pg_catalog.pg_attrdef ad where ad.adnum = att.attnum and ad.adrelid = att.attrelid and att.attgenerated = ''), tabOid)))::text as Default,
            mysql.column_extra(att.attrelid, att.attnum) COLLATE pg_catalog."C"::text as Extra
        FROM pg_catalog.pg_attribute att
        WHERE att.attrelid = tabOid and att.attname != 'tableoid' and att.attname != 'cmax' and
                att.attname != 'xmax' and att.attname != 'cmin' and att.attname != 'xmin' and
                att.attname != 'ctid' and att.attname not like '%pg.dropped.%'
                order by att.attnum
    LOOP
        return next columns;
    END LOOP;

    return;
END;
$$
STABLE LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.show_table_full_columns(pg_catalog.text, pg_catalog.text)
RETURNS setof RECORD
AS
$$
DECLARE
    schemaName pg_catalog.varchar(128);
    tableName pg_catalog.varchar(128);
    schOid pg_catalog.Oid;
    tabOid pg_catalog.Oid;
    sch RECORD;
    tab RECORD;
    columns RECORD;
BEGIN
    if ($1 is not null) then
        schemaName := $1;
    else
        schemaName := mysql.database();
        if (schemaName is null) then
            raise exception using errcode = 'M1046', message = 'No database selected';
        end if;
    end if;
    if (pg_catalog.lower(schemaName) = 'information_schema') then
        schemaName := 'mys_informa_schema';
    elsif (pg_catalog.lower(schemaName) = 'sys') then
        schemaName := 'mys_sys';
    end if;
    if ($2 is not null) then
        tableName := $2;
    else
        raise EXCEPTION 'invalid table name';
    end if;

    schOid := 0;
    tabOid := 0;

    FOR sch IN
        select oid from pg_namespace where nspname = schemaName
    LOOP
        schOid := sch.oid;
    END LOOP;
    if (schOid = 0) then
        raise EXCEPTION 'invalid schema name';
    end if;

    FOR tab IN
        select oid from pg_class where (16384 <= oid) and (relname = tableName) and (relnamespace = schOid)
    LOOP
        tabOid := tab.oid;
    END LOOP;
    if (tabOid = 0) then
        raise EXCEPTION 'invalid table name';
    end if;

    FOR columns IN
        select
            att.attname::varchar(256) as Field,
            (select
                case
                    when ty.typname='tinyint' then 'tinyint'
                    when ty.typname='tinyint signed' then 'tinyint signed'
                    when ty.typname='tinyint unsigned' then 'tinyint unsigned'
                    when ty.typname='smallint' then 'smallint'
                    when ty.typname='smallint signed' then 'smallint signed'
                    when ty.typname='smallint unsigned' then 'smallint unsigned'
                    when ty.typname='mediumint' then 'mediumint'
                    when ty.typname='mediumint signed' then 'mediumint signed'
                    when ty.typname='mediumint unsigned' then 'mediumint unsigned'
                    when ty.typname='int4' then 'int(11)'
                    when ty.typname='int signed' then 'int signed'
                    when ty.typname='int unsigned' then 'int unsigned'
                    when ty.typname='int8' then 'bigint'
                    when ty.typname='bigint signed' then 'bigint signed'
                    when ty.typname='bigint unsigned' then 'bigint unsigned'
                    when ty.typname='varchar' then pg_catalog.concat('varchar', pg_catalog.replace(format_type(att.atttypid, att.atttypmod), 'character varying', ''))
                    when ty.typname='bpchar' then pg_catalog.concat('char', pg_catalog.replace(format_type(att.atttypid, att.atttypmod), 'character', ''))
                    when ty.typname='text' then 'text'
                    when ty.typname='date' then 'date'
                    when ty.typname='time' then 'time'
                    when ty.typname='datetime' then 'datetime(6)'
                    when ty.typname='timestamp' then (pg_catalog.concat('timestamp(', att.atttypmod, ')'))
                    when ty.typname='bit' then (pg_catalog.concat('bit(', att.atttypmod, ')'))
                    when ty.typname='varbit' and att.atttypmod != -1 then (pg_catalog.concat('bit(', att.atttypmod, ')'))
                    when ty.typname='varbit' and att.atttypmod = -1 then 'bit(1)'
                    when ty.typname='binary_n' then pg_catalog.concat('binary(', att.atttypmod, ')')
            when ty.typname='binary' then 'binary'
                    when ty.typname='varbinary_n' then pg_catalog.concat('varbinary(', att.atttypmod, ')')
            when ty.typname='varbinary' then 'varbinary'
                    when ty.typname='blob' then 'blob'
                    when ty.typname='mediumblob' then 'mediumblob'
                    when ty.typname='longblob' then 'longblob'
                    when ty.typname='float8' then 'double'
            when mysql.left(ty.typname, 5)='float' then 'float'
                    when ty.typname='double' then 'double'
                    when ty.typname='decimal' then 'decimal'
                    when ty.oid='pg_catalog.numeric'::pg_catalog.regtype then mysql.decimal_column_type(att.atttypmod)
                    when ty.typname='real' then 'double'
                    when ty.typname='year_' then 'year'
                    else ty.typname
                end
                from pg_catalog.pg_type ty
                where att.atttypid = ty.oid)::varchar(64) as Type,
            (select colla.collname from pg_catalog.pg_collation colla where colla.oid = att.attcollation)::varchar(256) as Collation,
            (case when att.attnotnull then 'NO' else 'YES' end)::varchar(8) as Null,
            (mysql.get_column_key(att.attrelid, att.attname))::varchar(256) as Key,
            (mysql.amend_def_val(pg_get_expr((select ad.adbin from pg_catalog.pg_attrdef ad where ad.adnum = att.attnum and ad.adrelid = att.attrelid and att.attgenerated = ''), tabOid)))::text as Default,
            mysql.column_extra(att.attrelid, att.attnum) COLLATE pg_catalog."C"::text as Extra,
            'select,insert,update,references'::varchar(256) as Privileges,
            (case when col_description(att.attrelid, att.attnum) is not null then col_description(att.attrelid, att.attnum) else '' end)::varchar(512) as Comment
        FROM pg_catalog.pg_attribute att
        WHERE att.attrelid = tabOid and att.attname != 'tableoid' and att.attname != 'cmax' and
                att.attname != 'xmax' and att.attname != 'cmin' and att.attname != 'xmin' and
                att.attname != 'ctid' and att.attname not like '%pg.dropped.%'
                order by att.attnum
    LOOP
        return next columns;
    END LOOP;

    return;
END;
$$
STABLE LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.show_create_table(pg_catalog.text, pg_catalog.text)
RETURNS pg_catalog.text
LANGUAGE plpgsql STABLE
AS $function$
DECLARE
    schema_name text := coalesce($1, mysql.database());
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

    SELECT c.oid, c.relnamespace, n.nspname, c.relkind, c.relpersistence, a.amname
      INTO rel
      FROM pg_catalog.pg_class c
      JOIN pg_catalog.pg_namespace n ON n.oid = c.relnamespace
      LEFT JOIN pg_catalog.pg_am a ON a.oid = c.relam
     WHERE c.relname = $2
       AND (n.nspname = schema_name OR
            ($1 IS NULL AND n.oid = pg_catalog.pg_my_temp_schema()
                        AND pg_catalog.pg_table_is_visible(c.oid)))
     ORDER BY (n.oid = pg_catalog.pg_my_temp_schema()) DESC
     LIMIT 1;
    IF NOT FOUND THEN
        IF schema_name IS NULL THEN
            RAISE EXCEPTION USING ERRCODE = 'M1046', MESSAGE = 'No database selected';
        END IF;
        RAISE EXCEPTION 'Table ''%.%'' doesn''t exist', schema_name, $2;
    END IF;
    IF rel.relkind = 'v' THEN
        RETURN mysql.show_create_view_impl(rel.nspname, $2);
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
$function$;

CREATE OR REPLACE FUNCTION mysql.show_create_view(pg_catalog.text, pg_catalog.text)
RETURNS pg_catalog.text
AS
$$
declare
    schName pg_catalog.text;
    tabName pg_catalog.text;
    schOid pg_catalog.Oid;
    isTableOrView pg_catalog.int4;
    records RECORD;
BEGIN
    if ($1 is not null) then
        schName := $1;
    else
        schName := mysql.database();
        if (schName is null) then
            raise exception using errcode = 'M1046', message = 'No database selected';
        end if;
    end if;
    if (pg_catalog.lower(schName) = 'information_schema') then
        schName := 'mys_informa_schema';
    elsif (pg_catalog.lower(schName) = 'sys') then
        schName := 'mys_sys';
    end if;
    if ($2 is not null) then
        tabName := $2;
    else
        raise EXCEPTION 'invalid table name';
    end if;

    schOid := 0;
    isTableOrView := 0;

    FOR records IN
        select oid from pg_namespace where nspname = schName
    LOOP
        schOid := records.oid;
    END LOOP;
    if (schOid = 0) then
        raise EXCEPTION 'Table ''%.%'' doesn''t exist', schName, tabName;
    end if;

    FOR records IN
        select viewname from pg_catalog.pg_views where (schemaname = schName) and (viewname = tabName)
    LOOP
        isTableOrView := 2;
    END LOOP;

    if (isTableOrView = 0) then
        FOR records IN
            select oid from pg_class where (relname = tabName) and (relnamespace = schOid)
        LOOP
            isTableOrView := 1;
        END LOOP;
    end if;

    if (isTableOrView = 1) then
        raise EXCEPTION '''%.%'' is not VIEW', schName, tabName;
    elsif (isTableOrView = 2) then
        return mysql.show_create_view_impl(schName, tabName);
    else
        raise EXCEPTION 'Table ''%.%'' doesn''t exist', schName, tabName;
    end if;
END;
$$
STABLE LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.show_table_indexs(pg_catalog.text, pg_catalog.text)
RETURNS setof RECORD
AS
$$
DECLARE
    schName pg_catalog.text;
    tabName pg_catalog.text;
    schOid pg_catalog.Oid;
    tabOid pg_catalog.Oid;
    keys pg_catalog.int4[];
    element pg_catalog.int4;
    records RECORD;
    subRecords RECORD;
BEGIN
    if ($1 is not null) then
        schName := $1;
    else
        schName := mysql.database();
        if (schName is null) then
            raise exception using errcode = 'M1046', message = 'No database selected';
        end if;
    end if;
    if (pg_catalog.lower(schName) = 'information_schema') then
        schName := 'mys_informa_schema';
    elsif (pg_catalog.lower(schName) = 'sys') then
        schName := 'mys_sys';
    end if;
    if ($2 is not null) then
        tabName := $2;
    else
        raise EXCEPTION 'invalid table name';
    end if;

    schOid := 0;
    tabOid := 0;

    FOR records IN
        select oid from pg_namespace where nspname = schName
    LOOP
        schOid := records.oid;
    END LOOP;
    if (schOid = 0) then
        raise EXCEPTION 'Table ''%.%'' doesn''t exist', schName, tabName;
    end if;

    FOR records IN
        select oid from pg_class where (16384 <= oid) and (relname = tabName) and (relnamespace = schOid)
    LOOP
        tabOid := records.oid;
    END LOOP;
    if (tabOid = 0) then
        raise EXCEPTION 'Table ''%.%'' doesn''t exist', schName, tabName;
    end if;

    FOR records IN
        select ind.indexrelid, ind.indkey, ind.indisunique FROM pg_catalog.pg_index ind WHERE ind.indrelid = tabOid
    LOOP
            FOR subRecords IN
                select
                    (select cl.relname from pg_class cl where (cl.oid = tabOid))::varchar(256) as table_name,
                    (case when records.indisunique = 1 then 0 else 1 end)::int as Non_unique,
                    mysql.index_key_name(records.indexrelid)::varchar(256) as key_name,
                    k.seq::int as Seq_in_index,
                    att.attname::varchar(256) as Column_name,
                    'A'::varchar(256) as Collation,
                    0::int as Cardinality,
                    k.sub_part::int as Sub_part,
                    NULL::varchar(256) as Packed,
                    (case when att.attnotnull then '' else 'YES' end)::varchar(8) as _null,
                    pg_catalog.upper((select case when am.amname='mysql_prefix' then 'btree' else am.amname end from pg_am am where am.oid = (select cl.relam from pg_class cl where cl.oid = records.indexrelid)))::varchar(256) as Index_type,
                    ''::varchar(512) as _comment,
                    ''::varchar(512) as Index_comment
                from mysql.index_key_parts(records.indexrelid) k
                    join pg_catalog.pg_attribute att on att.attrelid = tabOid and att.attname = k.column_name
                order by k.seq
            LOOP
                return next subRecords;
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

    return;
END;
$$
STABLE LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.show_create_table_impl(pg_catalog.Oid, pg_catalog.Oid,
                                                        pg_catalog.text, pg_catalog.text)
RETURNS pg_catalog.text
AS
$$
DECLARE
    ret pg_catalog.text;
    schOid pg_catalog.Oid;
    tabOid pg_catalog.Oid;
    schName pg_catalog.text;
    tabName pg_catalog.text;
    columnIndex pg_catalog.int4;
    autoInc pg_catalog.int8;
    tmp pg_catalog.int4;
    tableComment pg_catalog.text;
    columnNames pg_catalog.text;
    columnNums pg_catalog.text;
    records RECORD;
BEGIN
    schOid := $1;
    tabOid := $2;
    schName := $3;
    tabName := $4;
    columnIndex := 0;

    ret := pg_catalog.concat('CREATE TABLE `', replace(tabName, '`', '``'), '` (');

    FOR records IN
        select att.attidentity as identity, mysql.column_extra(att.attrelid, att.attnum) COLLATE pg_catalog."C" as extra, att.attname as column_name,
                mysql.column_default(att.attrelid, att.attnum) as column_default,
                mysql.column_generation(att.attrelid, att.attnum) as generation,
                (case when att.attnotnull then 'NO' else 'YES' end) as is_nullable,
                (select
                    case
                        when ty.typname='tinyint' then 'tinyint'
                        when ty.typname='tinyint signed' then 'tinyint signed'
                        when ty.typname='tinyint unsigned' then 'tinyint unsigned'
                        when ty.typname='smallint' then 'smallint'
                        when ty.typname='smallint signed' then 'smallint signed'
                        when ty.typname='smallint unsigned' then 'smallint unsigned'
                        when ty.typname='mediumint' then 'mediumint'
                        when ty.typname='mediumint signed' then 'mediumint signed'
                        when ty.typname='mediumint unsigned' then 'mediumint unsigned'
                        when ty.typname='int4' then 'int(11)'
                        when ty.typname='int signed' then 'int signed'
                        when ty.typname='int unsigned' then 'int unsigned'
                        when ty.typname='int8' then 'bigint'
                        when ty.typname='bigint signed' then 'bigint signed'
                        when ty.typname='bigint unsigned' then 'bigint unsigned'
                        when ty.typname='varchar' then pg_catalog.concat('varchar', pg_catalog.replace(format_type(att.atttypid, att.atttypmod), 'character varying', ''))
                        when ty.typname='bpchar' then pg_catalog.concat('char', pg_catalog.replace(format_type(att.atttypid, att.atttypmod), 'character', ''))
                        when ty.typname='text' then 'text'
                        when ty.typname='date' then 'date'
                        when ty.typname='time' then 'time'
                        when ty.typname='datetime' then 'datetime(6)'
                        when ty.typname='timestamp' then (pg_catalog.concat('timestamp(', att.atttypmod, ')'))
                        when ty.typname='bit' then (pg_catalog.concat('bit(', att.atttypmod, ')'))
                        when ty.typname='varbit' and att.atttypmod != -1 then (pg_catalog.concat('bit(', att.atttypmod, ')'))
                        when ty.typname='varbit' and att.atttypmod = -1 then 'bit(1)'
                        when ty.typname='binary_n' then pg_catalog.concat('binary(', att.atttypmod, ')')
            when ty.typname='binary' then 'binary'
                        when ty.typname='varbinary_n' then pg_catalog.concat('varbinary(', att.atttypmod, ')')
            when ty.typname='varbinary' then 'varbinary'
                        when ty.typname='tinyblob' then 'tinyblob'
                        when ty.typname='blob' then 'blob'
                        when ty.typname='mediumblob' then 'mediumblob'
                        when ty.typname='longblob' then 'longblob'
                        when ty.typname='float8' then 'double'
            when mysql.left(ty.typname, 5)='float' then 'float'
                        when ty.typname='double' then 'double'
                        when ty.typname='decimal' then 'decimal'
                        when ty.oid='pg_catalog.numeric'::pg_catalog.regtype then mysql.decimal_column_type(att.atttypmod)
                        when ty.typname='real' then 'double'
                        when ty.typname='year_' then 'year'
                        else ty.typname
                    end
                    from pg_catalog.pg_type ty
                    where coalesce(mysql.column_domain(att.attrelid, att.attnum), att.atttypid) = ty.oid)::varchar(64) as column_type,
                col_description(att.attrelid, att.attnum) as column_comment,
                att.attnum::int4 as attnum,
                (select coll.collname from pg_collation coll where coll.oid = att.attcollation)::varchar(128) as column_collation
            from pg_catalog.pg_attribute att
            WHERE att.attrelid = tabOid and 0 < att.attnum and att.attisdropped = false
    LOOP
        if (0 < records.attnum) then
            if (0 < columnIndex) then
                ret := pg_catalog.concat(ret, E',\n  ');
            else
                ret := pg_catalog.concat(ret, E'\n  ');
            end if;

            ret := pg_catalog.concat(ret, '`');
            ret := pg_catalog.concat(ret, replace(records.column_name, '`', '``'));
            ret := pg_catalog.concat(ret, '`');
            ret := pg_catalog.concat(ret, ' ', records.column_type);
            if (records.generation is not null) then
                ret := pg_catalog.concat(ret, ' GENERATED ALWAYS AS (', records.generation, ') ',
                    pg_catalog.split_part(records.extra, ' ', 1));
            end if;
            if (records.is_nullable = 'NO') then
                ret := pg_catalog.concat(ret, ' NOT NULL');
            end if;
            if (records.identity != '') then
                ret := pg_catalog.concat(ret, ' AUTO_INCREMENT');
                BEGIN
                    if (pg_catalog.pg_get_serial_sequence(format('%I.%I', schName, tabName), records.column_name) is not null) then
                        execute format('select last_value + case when is_called then 1 else 0 end from %s',
                            pg_catalog.pg_get_serial_sequence(format('%I.%I', schName, tabName), records.column_name)) into autoInc;
                    end if;
                EXCEPTION WHEN insufficient_privilege THEN
                    autoInc := NULL;
                END;
            elsif (records.column_default is not null) then
                if (0 < position('nextval(' in records.column_default)) then
                    ret := pg_catalog.concat(ret, ' AUTO_INCREMENT');
                    execute format('select max(%I) from %I.%I', records.column_name, schName, tabName)
                    into autoInc;
                else
                    tmp := position('::character varying' in records.column_default);
                    if (0 < tmp) then
                        ret := pg_catalog.concat(ret, ' DEFAULT ', substring(records.column_default from 1 for (tmp - 1)));
                    else
                        ret := pg_catalog.concat(ret, ' DEFAULT ', records.column_default);
                    end if;
                end if;
            else
                if (records.is_nullable != 'NO' and records.generation is null) then
                    ret := pg_catalog.concat(ret, ' DEFAULT NULL');
                end if;
            end if;

            if (position('on update' in records.extra) > 0) then
                ret := pg_catalog.concat(ret, ' ', substring(records.extra from position('on update' in records.extra)));
            end if;
            if (records.column_collation is not null) then
                ret := pg_catalog.concat(ret, ' COLLATE ', records.column_collation);
            end if;

            if (records.column_comment is not null) then
                ret := pg_catalog.concat(ret, ' COMMENT ''', replace(records.column_comment, '''', ''''''), '''');
            end if;

            columnIndex := columnIndex + 1;
        end if;
    END LOOP;

    FOR records IN
        --select cl.relname, ind.indrelid, ind.indkey, ind.indnatts, ind.indnkeyatts, ind.indisunique, ind.indisprimary
        --    from pg_class cl,
        --        (select * from pg_index where indrelid = tabOid) ind
        --    where cl.oid = ind.indexrelid
        select ind.indexrelid, ind.indrelid, ind.indkey, ind.indnatts, ind.indnkeyatts, ind.indisunique, ind.indisprimary, mysql.index_key_name(ind.indexrelid) as indname
            from pg_index ind where ind.indrelid = tabOid
        --select ind.indrelid, ind.indkey, ind.indnatts, ind.indnkeyatts, ind.indisunique, ind.indisprimary, cl.relname
        --    from pg_index ind join pg_class cl on ind.indrelid = cl.oid
        --    where ind.indrelid = tabOid and cl.oid = tabOid
    LOOP
        select pg_catalog.string_agg(pg_catalog.concat('`', replace(k.column_name, '`', '``'), '`',
                case when k.sub_part is not null then pg_catalog.concat('(', k.sub_part, ')') end), ',' order by k.seq)
            from mysql.index_key_parts(records.indexrelid) k into columnNames;
        continue when columnNames is null;
        ret := pg_catalog.concat(ret, E',\n  ');
        --execute format('select GROUP_CONCAT(attname separator \'`,`\')
        --                    from pg_attribute
        --                    where attrelid = %s and attnum in (%s)',
        --               records.indrelid, columnNums)
        if (records.indisprimary = 1) then
            ret := pg_catalog.concat(ret, 'PRIMARY KEY (', columnNames, ')');
        elsif (records.indisunique = 1) then
            ret := pg_catalog.concat(ret, 'UNIQUE KEY `', replace(records.indname, '`', '``'), '` (', columnNames, ')');
        else
            ret := pg_catalog.concat(ret, 'KEY `', replace(records.indname, '`', '``'), '` (', columnNames, ')');
        end if;
    END LOOP;

    FOR records IN
        select
            cons.conname,
            --(select group_concat(att.attname separator ',') from pg_attribute att where (0 < array_position(cons.conkey, att.attnum)) and (att.attrelid = tabOId)) as column_name,
            (select pg_catalog.string_agg(replace(att.attname, '`', '``'), '`,`' order by k.ord) from pg_catalog.unnest(cons.conkey) with ordinality k(num,ord) join pg_catalog.pg_attribute att on att.attnum=k.num and att.attrelid=tabOId) as column_name,
            (select pg_catalog.concat(replace(n.nspname, '`', '``'), '`.`', replace(cl.relname, '`', '``')) from pg_catalog.pg_class cl join pg_catalog.pg_namespace n on n.oid=cl.relnamespace where cl.oid=cons.confrelid) as ref_table_name,
            --(select group_concat(att.attname separator ',') from pg_attribute att where (0 < array_position(cons.confkey, att.attnum)) and (att.attrelid = cons.confrelid)) as ref_column_name,
            (select pg_catalog.string_agg(replace(att.attname, '`', '``'), '`,`' order by k.ord) from pg_catalog.unnest(cons.confkey) with ordinality k(num,ord) join pg_catalog.pg_attribute att on att.attnum=k.num and att.attrelid=cons.confrelid) as ref_column_name,
            cons.confdeltype,
            cons.confupdtype
        from pg_constraint cons
        where (cons.contype = 'f') and (cons.conrelid = tabOid)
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
        if (records.confdeltype = 'a') then
            ret := pg_catalog.concat(ret, 'RESTRICT ');
        elsif (records.confdeltype = 'c') then
            ret := pg_catalog.concat(ret, 'CASCADE ');
        elsif (records.confdeltype = 'd') then
            ret := pg_catalog.concat(ret, 'SET DEFAULT ');
        elsif (records.confdeltype = 'n') then
            ret := pg_catalog.concat(ret, 'SET NULL ');
        else
            ret := pg_catalog.concat(ret, 'RESTRICT ');
        end if;
        ret := pg_catalog.concat(ret, ' ON UPDATE ');
        if (records.confupdtype = 'a') then
            ret := pg_catalog.concat(ret, 'RESTRICT ');
        elsif (records.confupdtype = 'c') then
            ret := pg_catalog.concat(ret, 'CASCADE ');
        elsif (records.confupdtype = 'd') then
            ret := pg_catalog.concat(ret, 'SET DEFAULT ');
        elsif (records.confupdtype = 'n') then
            ret := pg_catalog.concat(ret, 'SET NULL ');
        else
            ret := pg_catalog.concat(ret, 'RESTRICT ');
        end if;
    END LOOP;

    FOR records IN SELECT d AS definition FROM mysql.pending_fk_definitions(tabOid) d LOOP
        ret := pg_catalog.concat(ret, E',\n  ', records.definition);
    END LOOP;

    FOR records IN
        select cons.conname, (select pg_get_constraintdef(cons.oid)) as consrc
        from pg_constraint cons
        where (cons.contype = 'c') and (cons.conrelid = tabOid) and cons.conname not like 'pg_mysql_domain_%'
    LOOP
        ret := pg_catalog.concat(ret, E',\n  ');
        ret := pg_catalog.concat(ret, 'CONSTRAINT ');
        ret := pg_catalog.concat(ret, replace(records.conname, '`', '``'));
        ret := pg_catalog.concat(ret, ' ');
        ret := pg_catalog.concat(ret, records.consrc);
    END LOOP;

    if (0 < autoInc) then
        -- identity metadata already supplies the next value
        ret := pg_catalog.concat(ret, E'\n) ENGINE=InnoDB AUTO_INCREMENT=', autoInc::text, ' DEFAULT CHARSET=utf8mb4');
    else
        ret := pg_catalog.concat(ret, E'\n) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4');
    end if;

    ret := pg_catalog.concat(ret, ' COLLATE=', coalesce((select case label when 'case_insensitive' then 'utf8mb4_general_ci' when 'case_sensitive' then 'utf8mb4_bin' else label end from pg_catalog.pg_seclabel
        where classoid = 'pg_class'::regclass and objoid = tabOid and objsubid = 0 and provider = 'pg_mysql'), 'utf8mb4_general_ci'));
    select coalesce(ds.description, '')
      into tableComment
      from pg_catalog.pg_description ds
     where ds.objoid = tabOid
       and ds.classoid = 'pg_catalog.pg_class'::pg_catalog.regclass
       and ds.objsubid = 0;
    tableComment := coalesce(tableComment, '');
    if (tableComment != '') then
        ret := pg_catalog.concat(ret, ' COMMENT ''', replace(tableComment, '''', ''''''), '''');
    end if;

    return ret;
END;
$$
STABLE LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.show_table_indexs_for_8(pg_catalog.text, pg_catalog.text)
RETURNS setof RECORD
AS
$$
DECLARE
    schName pg_catalog.text;
    tabName pg_catalog.text;
    schOid pg_catalog.Oid;
    tabOid pg_catalog.Oid;
    keys pg_catalog.int4[];
    element pg_catalog.int4;
    records RECORD;
    subRecords RECORD;
BEGIN
    if ($1 is not null) then
        schName := $1;
    else
        schName := mysql.database();
        if (schName is null) then
            raise exception using errcode = 'M1046', message = 'No database selected';
        end if;
    end if;
    if (pg_catalog.lower(schName) = 'information_schema') then
        schName := 'mys_informa_schema';
    elsif (pg_catalog.lower(schName) = 'sys') then
        schName := 'mys_sys';
    end if;
    if ($2 is not null) then
        tabName := $2;
    else
        raise EXCEPTION 'invalid table name';
    end if;

    schOid := 0;
    tabOid := 0;

    FOR records IN
        select oid from pg_namespace where nspname = schName
    LOOP
        schOid := records.oid;
    END LOOP;
    if (schOid = 0) then
        raise EXCEPTION 'Table ''%.%'' doesn''t exist', schName, tabName;
    end if;

    FOR records IN
        select oid from pg_class where (16384 <= oid) and (relname = tabName) and (relnamespace = schOid)
    LOOP
        tabOid := records.oid;
    END LOOP;
    if (tabOid = 0) then
        raise EXCEPTION 'Table ''%.%'' doesn''t exist', schName, tabName;
    end if;

    FOR records IN
        select ind.indexrelid, ind.indkey, ind.indisunique FROM pg_catalog.pg_index ind WHERE ind.indrelid = tabOid
    LOOP
            FOR subRecords IN
                select
                    (select cl.relname from pg_class cl where (cl.oid = tabOid))::varchar(256) as table_name,
                    (case when records.indisunique = 1 then 0 else 1 end)::int as Non_unique,
                    mysql.index_key_name(records.indexrelid)::varchar(256) as key_name,
                    k.seq::int as Seq_in_index,
                    att.attname::varchar(256) as Column_name,
                    'A'::varchar(256) as Collation,
                    0::int as Cardinality,
                    k.sub_part::int as Sub_part,
                    NULL::varchar(256) as Packed,
                    (case when att.attnotnull then '' else 'YES' end)::varchar(8) as _null,
                    pg_catalog.upper((select case when am.amname='mysql_prefix' then 'btree' else am.amname end from pg_am am where am.oid = (select cl.relam from pg_class cl where cl.oid = records.indexrelid)))::varchar(256) as Index_type,
                    ''::varchar(512) as _comment,
                    ''::varchar(512) as Index_comment,
                    'YES'::varchar(64) as Visible,
                    NULL::varchar(512) as Expression
                from mysql.index_key_parts(records.indexrelid) k
                    join pg_catalog.pg_attribute att on att.attrelid = tabOid and att.attname = k.column_name
                order by k.seq
            LOOP
                return next subRecords;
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

    return;
END;
$$
STABLE LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.get_mysql_type_name(pg_catalog.oid)
RETURNS pg_catalog.text
AS
$$
DECLARE
    typeName pg_catalog.text;
BEGIN
    typeName := '';

    select typname into typeName from pg_catalog.pg_type where oid = $1;
    if typeName = 'tinyint' then 
        return 'tinyint';
    elsif typeName = 'tinyint signed' then 
        return 'tinyint signed';
    elsif typeName = 'tinyint unsigned' then  
        return 'tinyint unsigned';
    elsif typeName = 'smallint' then 
        return 'smallint';
    elsif typeName = 'smallint signed' then 
        return 'smallint signed';
    elsif typeName = 'smallint unsigned' then 
        return 'smallint unsigned';
    elsif typeName = 'mediumint' then 
        return 'mediumint';
    elsif typeName = 'mediumint signed' then 
        return 'mediumint signed';
    elsif typeName = 'mediumint unsigned' then 
        return 'mediumint unsigned';
    elsif typeName = 'int4' then 
        return 'int';
    elsif typeName = 'int signed' then 
        return 'int signed';
    elsif typeName = 'int unsigned' then 
        return 'int unsigned';
    elsif typeName = 'int8' then 
        return 'bigint';
    elsif typeName = 'bigint signed' then 
        return 'bigint signed';
    elsif typeName = 'bigint unsigned' then 
        return 'bigint unsigned';
    elsif typeName = 'varchar' then 
        return 'varchar';
    elsif typeName = 'bpchar' then 
        return 'char';
    elsif typeName = 'text' then 
        return 'text';
    elsif typeName = 'date' then 
        return 'date';
    elsif typeName = 'time' then 
        return 'time';
    elsif typeName = 'datetime' then 
        return 'datetime';
    elsif typeName = 'timestamp' then 
        return 'timestamp';
    elsif typeName = 'bit' then 
        return 'bit';
    elsif typeName = 'varbit' then 
        return 'bit';
    elsif typeName = 'binary' then 
        return 'binary';
    elsif typeName = 'varbinary' then 
        return 'varbinary';
    elsif typeName = 'tinyblob' then 
        return 'tinyblob';
    elsif typeName = 'blob' then 
        return 'blob';
    elsif typeName = 'mediumblob' then 
        return 'mediumblob';
    elsif typeName = 'longblob' then 
        return 'longblob';
    elsif mysql.left(typeName, 5) = 'float' then 
        return 'float';
    elsif typeName = 'double' then 
        return 'double';
    elsif typeName = 'decimal' then 
        return 'decimal';
    elsif typeName = 'numeric' then 
        return 'decimal';
    elsif typeName = 'real' then 
        return 'double';
    else  
        return typeName;
    end if;
END;
$$
IMMUTABLE LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.get_mysql_proc_arg_mode(pg_catalog.text)
RETURNS pg_catalog.text
AS
$$
BEGIN
    if $1 = 'i' then
        return 'IN';
    else
        return 'OUT';
    end if;
END;
$$
IMMUTABLE LANGUAGE plpgsql;

create or replace function mysql.get_funcs_procs_parameters()
RETURNS setof RECORD
AS
$$
BEGIN
    RETURN QUERY
    SELECT
        'def'::varchar(256),
        p.pronamespace::regnamespace::text::varchar(256),
        p.proname::varchar(256),
        0::int,
        null::varchar(256),
        null::varchar(256),
        mysql.get_mysql_type_name(p.prorettype)::varchar(256),
        null::int,
        null::int,
        10::bigint,
        0::int,
        null::bigint,
        null::varchar(256),
        null::varchar(256),
        mysql.get_mysql_type_name(p.prorettype)::text,
        'FUNCTION'::varchar(256)
    FROM pg_catalog.pg_proc p
    WHERE 16384 <= p.oid AND p.prokind = 'f'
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
        null::int,
        null::int,
        10::bigint,
        0::int,
        null::bigint,
        null::varchar(256),
        null::varchar(256),
        mysql.get_mysql_type_name(a.typid)::text,
        'FUNCTION'::varchar(256)
    FROM pg_catalog.pg_proc p
    CROSS JOIN LATERAL pg_catalog.unnest(p.proargtypes) WITH ORDINALITY AS a(typid, ord)
    WHERE 16384 <= p.oid AND p.prokind = 'f'
      AND p.pronamespace NOT IN ('pg_catalog'::regnamespace, 'mysql'::regnamespace)
    UNION ALL
    SELECT
        'def'::varchar(256),
        p.pronamespace::regnamespace::text::varchar(256),
        p.proname::varchar(256),
        a.ord::int,
        coalesce(mysql.get_mysql_proc_arg_mode(p.proargmodes[a.ord]), 'IN')::varchar(256),
        p.proargnames[a.ord]::varchar(256),
        mysql.get_mysql_type_name(a.typid)::varchar(256),
        null::int,
        null::int,
        10::bigint,
        0::int,
        null::bigint,
        null::varchar(256),
        null::varchar(256),
        mysql.get_mysql_type_name(a.typid)::text,
        'PROCEDURE'::varchar(256)
    FROM pg_catalog.pg_proc p
    CROSS JOIN LATERAL pg_catalog.unnest(coalesce(p.proallargtypes, p.proargtypes::oid[])) WITH ORDINALITY AS a(typid, ord)
    WHERE 16384 <= p.oid AND p.prokind = 'p'
      AND p.pronamespace NOT IN ('pg_catalog'::regnamespace, 'mysql'::regnamespace);
END;
$$
STABLE LANGUAGE plpgsql;

create or replace function mysql.show_create_trigger(p_schema varchar, p_name varchar,
                                                    out "Trigger" varchar, out sql_mode varchar, out "SQL Original Statement" text,
                                                    out character_set_client varchar, out collation_connection varchar,
                                                    out "Database Collation" varchar, out "Created" mysql.datetime)
returns pg_catalog.record
as $$
    SELECT trigger_name,
           sql_mode,
           pg_catalog.concat('CREATE DEFINER=`', definer, '`@`%` TRIGGER `', trigger_name, '` ', action_timing, ' ', event_manipulation,
                             ' ON `', event_object_table, '` FOR EACH ', action_orientation, ' ', action_statement),
           character_set_client,
           collation_connection,
           database_collation,
           created
        from mys_informa_schema.triggers
        where trigger_schema = p_schema and trigger_name = p_name;
$$
language sql;

CREATE OR REPLACE FUNCTION mysql.show_create_view_impl(pg_catalog.text, pg_catalog.text)
RETURNS pg_catalog.text
AS '$libdir/pg_mysql', 'mys_show_create_view'
LANGUAGE C STABLE STRICT;

-- ==== pg_mysql additions (hand-written, not part of openHalo) ====

CREATE FUNCTION mysql.show_diagnostics(boolean)
    RETURNS TABLE ("Level" text, "Code" integer, "Message" text)
    AS '$libdir/pg_mysql', 'mys_show_diagnostics'
    LANGUAGE C STRICT VOLATILE;
