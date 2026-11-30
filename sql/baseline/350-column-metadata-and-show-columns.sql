DROP FUNCTION IF EXISTS mysql.current_user() cascade;
CREATE OR REPLACE FUNCTION mysql.current_user()
RETURNS text
AS '$libdir/pg_mysql', 'getCurrentUser'
LANGUAGE C STRICT STABLE PARALLEL RESTRICTED;

DROP FUNCTION IF EXISTS mysql.session_user() cascade;
CREATE OR REPLACE FUNCTION mysql.session_user()
RETURNS text
AS '$libdir/pg_mysql', 'getSessionUser'
LANGUAGE C STRICT STABLE PARALLEL RESTRICTED;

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

DROP VIEW IF EXISTS mys_informa_schema.columns CASCADE;
CREATE OR REPLACE VIEW mys_informa_schema.columns AS
SELECT
    'def'::varchar(256) as TABLE_CATALOG,
    (select ns.nspname from pg_catalog.pg_namespace ns where ns.oid = (select cl.relnamespace from pg_catalog.pg_class cl where cl.oid = att.attrelid))::varchar(256) as TABLE_SCHEMA,
    (select cl.relname from pg_catalog.pg_class cl where cl.oid = att.attrelid)::varchar(256) as TABLE_NAME,
    att.attname::varchar(256) as COLUMN_NAME,
    att.attnum::bigint as ORDINAL_POSITION,
    (mysql.amend_def_val(pg_get_expr((select ad.adbin from pg_catalog.pg_attrdef ad where ad.adnum = att.attnum and ad.adrelid = att.attrelid and att.attgenerated = ''), att.attrelid)))::text as COLUMN_DEFAULT,
    (case when att.attnotnull then 'NO' else 'YES' end)::varchar(8) as IS_NULLABLE,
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
            when ty.typname='int4' then 'int'
            when ty.typname='int signed' then 'int signed'
            when ty.typname='int unsigned' then 'int unsigned'
            when ty.typname='int8' then 'bigint'
            when ty.typname='bigint signed' then 'bigint signed'
            when ty.typname='bigint unsigned' then 'bigint unsigned'
            when ty.typname='varchar' then 'varchar'
            when ty.typname='bpchar' then 'char'
            when ty.typname='text' then 'text'
            when ty.typname='blob' then 'blob'
            when ty.typname='time' then 'time'
            when ty.typname='date' then 'date'
            when ty.typname='datetime' then 'datetime'
            when ty.typname='timestamp' then 'timestamp'
            when ty.typname='bit' then 'bit'
            when ty.typname='varbit' then 'bit'
            when ty.typname='binary_n' then 'binary'
            when ty.typname='binary' then 'binary'
            when ty.typname='varbinary_n' then 'varbinary'
            when ty.typname='varbinary' then 'varbinary'
            when ty.typname='tinyblob' then 'tinyblob'
            when ty.typname='blob' then 'blob'
            when ty.typname='mediumblob' then 'mediumblob'
            when ty.typname='longblob' then 'longblob'
            when ty.typname='float8' then 'double'
            when mysql.left(ty.typname, 5)='float' then 'float'
            when ty.typname='double' then 'double'
            when ty.typname='decimal' then 'decimal'
            when ty.typname='numeric' then 'decimal'
            when ty.typname='real' then 'double'
            when ty.typname='year_' then 'year'
            else ty.typname
        end
        from pg_catalog.pg_type ty
        where att.atttypid = ty.oid)::varchar(64) as DATA_TYPE,
    (select case when ty.typname in ('binary_n','varbinary_n') then att.atttypmod when ty.typname in ('varchar','bpchar') and att.atttypmod>=4 then (att.atttypmod-4) when ty.typname in ('text','blob') then 65535 end from pg_catalog.pg_type ty where ty.oid=att.atttypid)::bigint as CHARACTER_MAXIMUM_LENGTH,
    (select case when ty.typname in ('binary_n','varbinary_n') then att.atttypmod when ty.typname in ('varchar','bpchar') and att.atttypmod>=4 then (att.atttypmod-4) * 4 when ty.typname in ('text','blob') then 65535 end from pg_catalog.pg_type ty where ty.oid=att.atttypid)::bigint as CHARACTER_OCTET_LENGTH,
    (case when att.atttypid='pg_catalog.numeric'::pg_catalog.regtype then (mysql.decimal_ps(att.atttypmod))[1] end)::bigint as NUMERIC_PRECISION,
    (case when att.atttypid='pg_catalog.numeric'::pg_catalog.regtype then (mysql.decimal_ps(att.atttypmod))[2] end)::bigint as NUMERIC_SCALE,
    NULL::bigint as DATETIME_PRECISION,
    (case when att.attcollation<>0 then 'utf8mb4' end)::varchar(256) as CHARACTER_SET_NAME,
    (select
        case
            when ty.typname='tinyint' then NULL
            when ty.typname='tinyint signed' then NULL
            when ty.typname='tinyint unsigned' then NULL
            when ty.typname='smallint' then NULL
            when ty.typname='smallint signed' then NULL
            when ty.typname='smallint unsigned' then NULL
            when ty.typname='mediumint' then NULL
            when ty.typname='mediumint signed' then NULL
            when ty.typname='mediumint unsigned' then NULL
            when ty.typname='int4' then NULL
            when ty.typname='int signed' then NULL
            when ty.typname='int unsigned' then NULL
            when ty.typname='int8' then NULL
            when ty.typname='bigint signed' then NULL
            when ty.typname='bigint unsigned' then NULL
            when ty.typname='date' then NULL
            when ty.typname='time' then NULL
            when ty.typname='datetime' then NULL
            when ty.typname='timestamp' then NULL
            when ty.typname='bit' then NULL
            when ty.typname='varbit' then NULL
            when ty.typname in ('binary','binary_n','varbinary_n') then NULL
            when ty.typname='varbinary' then NULL
            when ty.typname='tinyblob' then NULL
            when ty.typname='blob' then NULL
            when ty.typname='mediumblob' then NULL
            when ty.typname='longblob' then NULL
            when mysql.left(ty.typname, 5)='float' then NULL
            when ty.typname='double' then NULL
            when ty.typname='decimal' then NULL
            when ty.typname='numeric' then NULL
            when ty.typname='real' then NULL
            when ty.typname='year_' then NULL
            else 'utf8mb4_0900_ai_ci'
        end
        from pg_catalog.pg_type ty
        where att.atttypid = ty.oid)::varchar(256) as COLLATION_NAME,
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
        where att.atttypid = ty.oid)::text as COLUMN_TYPE,
    (mysql.get_column_key(att.attrelid, att.attname))::varchar(256) as COLUMN_KEY,
    mysql.column_extra(att.attrelid, att.attnum) COLLATE pg_catalog."C"::text as EXTRA,
    'select,insert,update,references'::varchar(256) as PRIVILEGES,
    col_description(att.attrelid, att.attnum)::varchar(512) as COLUMN_COMMENT,
    (case when att.attgenerated <> '' then mysql.column_generation(att.attrelid, att.attnum)
          else '' end)::text as GENERATION_EXPRESSION,
    1::int as SRS_ID
FROM pg_catalog.pg_attribute att
WHERE 16384 <= att.attrelid and att.attname != 'tableoid' and att.attname != 'cmax' and
      att.attname != 'xmax' and att.attname != 'cmin' and att.attname != 'xmin' and
      att.attname != 'ctid' and att.attname not like '%pg.dropped.%'
order by att.attnum;

DROP FUNCTION IF EXISTS mysql.show_table_columns(pg_catalog.text, pg_catalog.text) cascade;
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

DROP FUNCTION IF EXISTS mysql.show_table_full_columns(pg_catalog.text, pg_catalog.text) cascade;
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

