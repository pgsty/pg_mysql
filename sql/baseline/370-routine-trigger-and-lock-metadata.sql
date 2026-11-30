drop table if exists mys_informa_schema.routines;
create view mys_informa_schema.routines as
    select
        proname::varchar(64) as specific_name,
        'def'::varchar(512) as routine_catalog,
        pronamespace::regnamespace::varchar(64) as routine_schema,
        proname::varchar(64) as routine_name,
        (case when pg_proc.prokind = 'f'::text THEN 'FUNCTION'  else 'PROCEDURE' end)::varchar(9) as routine_type,
        (case
            when pg_proc.prokind = 'f'::text THEN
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
                        when ty.typname='date' then 'date'
                        when ty.typname='time' then 'time'
                        when ty.typname='datetime' then 'datetime'
                        when ty.typname='timestamp' then 'timestamp'
                        when ty.typname='bit' then 'bit'
                        when ty.typname='varbit' then 'bit'
                        when ty.typname='binary' then 'binary'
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
                    where ty.oid = prorettype)
            else ''
        end)::varchar(64) as data_type,
        null::int as CHARACTER_MAXIMUM_LENGTH,
        null::int as CHARACTER_OCTET_LENGTH,
        null::bigint as NUMERIC_PRECISION,
        null::int as NUMERIC_SCALE,
        null::bigint as DATETIME_PRECISION,
        null::varchar(64) as CHARACTER_SET_NAME,
        null::varchar(64) as COLLATION_NAME,
        (case
            when pg_proc.prokind = 'f'::text THEN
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
                        when ty.typname='date' then 'date'
                        when ty.typname='time' then 'time'
                        when ty.typname='datetime' then 'datetime'
                        when ty.typname='timestamp' then 'timestamp'
                        when ty.typname='bit' then 'bit'
                        when ty.typname='varbit' then 'bit'
                        when ty.typname='binary' then 'binary'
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
                    where ty.oid = prorettype)
            else ''
        end)::text as DTD_IDENTIFIER,
        'SQL'::varchar(8) as ROUTINE_BODY,
        prosrc::text as ROUTINE_DEFINITION,
        null::varchar(64) as EXTERNAL_NAME,
        null::varchar(64) as EXTERNAL_LANGUAGE,
        'SQL'::varchar(8) as PARAMETER_STYLE,
        (case
            when provolatile='i' then 'YES'
            else 'NO'
        end)::varchar(3) as IS_DETERMINISTIC,
        'MODIFIES SQL DATA'::varchar(64) as SQL_DATA_ACCESS,
        null::varchar(64) as SQL_PATH,
        'DEFINER'::varchar(7) as SECURITY_TYPE,
        '2024-1-1'::mysql.datetime as CREATED,
        '2024-1-1'::mysql.datetime as LAST_ALTERED,
        'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION'::varchar(8192) as SQL_MODE,
        ''::text as ROUTINE_COMMENT,
        pg_catalog.concat(pg_get_userbyid(proowner), '@%')::varchar(93) as DEFINER,
        'utf8mb4'::varchar(32) as CHARACTER_SET_CLIENT,
        'utf8mb4_general_ci'::varchar(32) as COLLATION_CONNECTION,
        'utf8_general_ci'::varchar(32) as DATABASE_COLLATION
    from pg_proc
    where pronamespace not in('pg_catalog'::regnamespace, 'mysql'::regnamespace) and
          substring(proname from 1 for 21) != 'func_reset_serial_for' and
          prorettype != 2279;
-- 2279: trigger

create view mysql.proc as
    select
        pronamespace::regnamespace::char(64) as db,
        proname::char(64) as name,
        (case when pg_proc.prokind = 'f'::text THEN 'FUNCTION'  else 'PROCEDURE' end)::varchar(9) as type,
        proname::char(64) as specific_name,
        'SQL'::varchar(8) as language,
        'MODIFIES_SQL_DATA'::varchar(64) as sql_data_access,
        (case
            when provolatile='i' then 'YES'
            else 'NO'
        end)::varchar(3) as is_deterministic,
        'DEFINER'::varchar(7) as security_type,
        pg_get_function_arguments(oid)::mysql.blob as param_list,
        pg_get_function_result(oid)::mysql.blob as returns,
        prosrc::mysql.blob as body,
        pg_catalog.concat(pg_get_userbyid(proowner), '@%')::char(93) as definer,
        '2024-1-1'::timestamptz as created,
        '2024-1-1'::timestamptz as modified,
        'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION'::varchar(8192) as sql_mode,
        ''::text as comment,
        'utf8mb4'::char(32) as character_set_client,
        'utf8mb4_general_ci'::char(32) as collation_connection,
        'utf8_general_ci'::char(32) as db_collation,
        prosrc::mysql.blob as body_utf8
    from pg_proc
    where pronamespace not in('pg_catalog'::regnamespace, 'mysql'::regnamespace) and
          substring(proname from 1 for 21) != 'func_reset_serial_for' and
          prorettype != 2279;
-- 2279: trigger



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

drop view if exists mys_informa_schema.parameters;
CREATE view mys_informa_schema.parameters as
    select *
        from mysql.get_funcs_procs_parameters()
            as (
                SPECIFIC_CATALOG varchar(256),
                SPECIFIC_SCHEMA varchar(256),
                SPECIFIC_NAME varchar(256),
                ORDINAL_POSITION int,
                PARAMETER_MODE varchar(256),
                PARAMETER_NAME varchar(256),
                DATA_TYPE varchar(256),
                CHARACTER_MAXIMUM_LENGTH int,
                CHARACTER_OCTET_LENGTH int,
                NUMERIC_PRECISION bigint,
                NUMERIC_SCALE int,
                DATETIME_PRECISION bigint,
                CHARACTER_SET_NAME varchar(256),
                COLLATION_NAME varchar(256),
                DTD_IDENTIFIER text,
                ROUTINE_TYPE varchar(256)
            );

DROP TABLE IF EXISTS mys_sys.innodb_lock_waits;
CREATE TABLE mys_sys.innodb_lock_waits (
    wait_started timestamp,
    wait_age time,
    wait_age_secs bigint,
    locked_table varchar(256),
    locked_index varchar(256),
    locked_type varchar(256),
    waiting_trx_id varchar(256),
    waiting_trx_started timestamp,
    waiting_trx_age time,
    waiting_trx_rows_locked bigint,
    waiting_trx_rows_modified bigint,
    waiting_pid bigint,
    waiting_query bytea,
    waiting_lock_id varchar(256),
    waiting_lock_mode varchar(256),
    blocking_trx_id varchar(256),
    blocking_pid bigint,
    blocking_query bytea,
    blocking_lock_id varchar(256),
    blocking_lock_mode varchar(256),
    blocking_trx_started timestamp,
    blocking_trx_age time,
    blocking_trx_rows_locked bigint,
    blocking_trx_rows_modified bigint,
    sql_kill_blocking_query varchar(256),
    sql_kill_blocking_connection varchar(256)
);

drop table if exists mys_informa_schema.triggers;
create or replace view mys_informa_schema.triggers as
SELECT 'def'::varchar AS trigger_catalog,
        n.nspname::varchar AS trigger_schema,
        t.tgname::varchar AS trigger_name,
        em.text::varchar AS event_manipulation,
        'def'::varchar AS event_object_catalog,
        n.nspname::varchar AS event_object_schema,
        c.relname::varchar AS event_object_table,
        rank() OVER (PARTITION BY (n.nspname::information_schema.sql_identifier), (c.relname::information_schema.sql_identifier), em.num, (t.tgtype::integer & 1), (t.tgtype::integer & 66) ORDER BY t.tgname)::pg_catalog.int4 AS action_order,
        null::varchar AS action_condition,
        (select prosrc from pg_proc where oid=t.tgfoid)::text as action_statement,
        CASE t.tgtype::integer & 1
            WHEN 1 THEN 'ROW'::text
            ELSE 'STATEMENT'::text
        END::varchar AS action_orientation,
        CASE t.tgtype::integer & 66
            WHEN 2 THEN 'BEFORE'::text
            WHEN 64 THEN 'INSTEAD OF'::text
            ELSE 'AFTER'::text
        END::varchar AS action_timing,
        null::varchar AS action_reference_old_table,
        null::varchar AS action_reference_new_table,
        'OLD'::varchar AS action_reference_old_row,
        'NEW'::varchar AS action_reference_new_row,
        NULL::mysql.datetime AS created,
        'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION'::varchar as sql_mode,
        pg_get_userbyid(c.relowner)::varchar as definer,
        'utf8mb4'::varchar as character_set_client,
        'utf8mb4_0900_ai_ci'::varchar as collation_connection,
        'utf8mb4_0900_ai_ci'::varchar as database_collation
    FROM pg_namespace n,
         pg_class c,
         pg_trigger t,
         ( VALUES (4,'INSERT'::text), (8,'DELETE'::text), (16,'UPDATE'::text)) em(num, text)
    WHERE n.oid = c.relnamespace
          AND c.oid = t.tgrelid
          AND (t.tgtype::integer & em.num) <> 0
          AND NOT t.tgisinternal
          AND NOT EXISTS (SELECT FROM pg_catalog.pg_proc p JOIN pg_catalog.pg_namespace ns ON ns.oid=p.pronamespace
                          WHERE p.oid=t.tgfoid AND ns.nspname='mysql' AND p.proname='pending_fk_guard')
          AND NOT pg_is_other_temp_schema(n.oid)
          AND (pg_has_role(c.relowner, 'USAGE'::text)
               OR has_table_privilege(c.oid, 'INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES, TRIGGER'::text)
               OR has_any_column_privilege(c.oid, 'INSERT, UPDATE, REFERENCES'::text));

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

