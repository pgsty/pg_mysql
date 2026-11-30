drop view if exists mys_informa_schema.tables cascade;
create view mys_informa_schema.tables as
select
    'def'::varchar(256) as TABLE_CATALOG,
    (select ns.nspname from pg_catalog.pg_namespace ns where ns.oid = cl.relnamespace)::varchar(256) as Table_Schema,
    cl.relname::varchar(256) as Table_Name,
    (case when cl.relkind='v' then 'VIEW' else 'BASE TABLE' end)::varchar(256) as Table_Type,
    (case when cl.relkind<>'v' then 'InnoDB' end)::varchar(256) as Engine,
    (case when cl.relkind<>'v' then 10 end)::bigint as Version,
    (case when cl.relkind<>'v' then 'Dynamic' end)::varchar(256) as Row_format,
    (case when cl.relkind<>'v' then cl.reltuples end)::bigint as Table_Rows,
    (case when cl.relkind<>'v' then 100 end)::bigint as Avg_row_length,
    (case when cl.relkind<>'v' then 16384 end)::bigint as Data_length,
    (case when cl.relkind<>'v' then 16384 end)::bigint as Max_data_length,
    (case when cl.relkind<>'v' then 16384 end)::bigint as Index_length,
    (case when cl.relkind<>'v' then 16384 end)::bigint as Data_free,
    (case when cl.relkind<>'v' then (select count(*) from pg_class where relname like concat(cl.relname, '%') and relkind = 'S') end)::bigint as Auto_increment,
    NULL::bigint as Create_time,
    NULL::bigint as Update_time,
    NULL::timestamp as Check_time,
    (case when cl.relkind<>'v' then 'utf8mb4_general_ci' end)::varchar(256) as Table_Collation,
    NULL::bigint as Checksum,
    (case when cl.relkind<>'v' then '' end)::varchar(256) as Create_options,
    (case when cl.relkind='v' then 'VIEW' else (select ds.description from pg_catalog.pg_description ds where ds.objoid = cl.oid and ds.classoid = 'pg_catalog.pg_class'::pg_catalog.regclass and ds.objsubid = 0) end)::varchar(512) as Table_Comment
from pg_catalog.pg_class cl
where cl.oid >= 16384 and cl.relkind in ('r', 'p', 'v')
order by 1;

DROP FUNCTION IF EXISTS mysql.show_create_function(pg_catalog.text, pg_catalog.text) cascade;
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

DROP FUNCTION IF EXISTS mysql.show_create_procedure(pg_catalog.text, pg_catalog.text) cascade;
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

DROP VIEW IF EXISTS mys_informa_schema.functions;
CREATE VIEW mys_informa_schema.functions AS
SELECT
    (select ns.nspname from pg_namespace ns where ns.oid = pc.pronamespace)::varchar(256) as Db,
    pc.proname::varchar(256) as Name,
    'FUNCTION'::varchar(256) as Type,
    (mysql.get_func_def(pc.proname, pc.proowner::regrole::pg_catalog.text, pc.prorettype, pc.proargtypes, pc.proargnames, pc.prosrc))::text as Define,
    pg_catalog.pg_get_userbyid(pc.proowner)::varchar(256) as Definer,
    null::varchar(256) as Modified,
    null::varchar(256) as Created,
    'DEFINER'::varchar(256) as Security_type,
    ''::varchar(512) as Comment,
    'utf8mb4'::varchar(128) as Character_set_client,
    'utf8mb4_general_ci'::varchar(128) as Collation_connection,
    'utf8mb4_general_ci'::varchar(128) as Database_Collation
FROM pg_proc pc
WHERE pc.prokind = 'f' and substring(pc.proname from 1 for 21) != 'func_reset_serial_for';

DROP VIEW IF EXISTS mys_informa_schema.procedures;
CREATE VIEW mys_informa_schema.procedures AS
SELECT
    (select ns.nspname from pg_namespace ns where ns.oid = pc.pronamespace)::varchar(256) as Db,
    pc.proname::varchar(256) as Name,
    'PROCEDURE'::varchar(256) as Type,
    (mysql.get_proc_def(pc.proname, pc.proowner::regrole::pg_catalog.text, pc.proargtypes, pc.proallargtypes, pc.proargmodes, pc.proargnames, pc.prosrc))::text as Define,
    pg_catalog.pg_get_userbyid(pc.proowner)::varchar(256) as Definer,
    '2022-10-21 10:20:30'::varchar(256) as Modified,
    '2022-10-20 10:20:30'::varchar(256) as Created,
    'DEFINER'::varchar(256) as Security_type,
    ''::varchar(512) as Comment,
    'utf8mb4'::varchar(128) as Character_set_client,
    'utf8mb4_general_ci'::varchar(128) as Collation_connection,
    'utf8mb4_general_ci'::varchar(128) as Database_Collation
FROM pg_proc pc
WHERE pc.prokind = 'p' and substring(pc.proname from 1 for 21) != 'func_reset_serial_for';

