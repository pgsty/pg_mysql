-- Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
-- Portions Copyright (c) 2019-2026, Halo Tech Co.,Ltd.

SET LOCAL search_path = mysql, pg_catalog, public;

CREATE OR REPLACE VIEW mysql.dual AS SELECT 'X'::varchar AS dummy;
REVOKE ALL ON mysql.dual FROM PUBLIC;
GRANT SELECT, REFERENCES ON mysql.dual TO PUBLIC;

-- the key parts of the tables' indexes, as SHOW INDEX shows them
create view mys_informa_schema.statistics as
select
    'def'::varchar(256) as TABLE_CATALOG,
    ns.nspname::varchar(256) as TABLE_SCHEMA,
    tc.relname::varchar(256) as TABLE_NAME,
    (case when ind.indisunique then 0 else 1 end)::bigint as NON_UNIQUE,
    ns.nspname::varchar(256) as INDEX_SCHEMA,
    mysql.index_key_name(ind.indexrelid)::varchar(256) as INDEX_NAME,
    k.seq::bigint as SEQ_IN_INDEX,
    k.column_name::varchar(256) as COLUMN_NAME,
    'A'::varchar(256) as "collation",
    0::bigint as CARDINALITY,
    k.sub_part::bigint as SUB_PART,
    NULL::varchar(256) as PACKED,
    (case when att.attnotnull then '' else 'YES' end)::varchar(256) as NULLABLE,
    pg_catalog.upper(case when am.amname='mysql_prefix' then 'btree' else am.amname end)::varchar(256) as INDEX_TYPE,
    ''::varchar(256) as COMMENT,
    ''::varchar(256) as INDEX_COMMENT
from pg_catalog.pg_index ind
    join pg_catalog.pg_class tc on tc.oid = ind.indrelid
    join pg_catalog.pg_namespace ns on ns.oid = tc.relnamespace
    join pg_catalog.pg_class ic on ic.oid = ind.indexrelid
    join pg_catalog.pg_am am on am.oid = ic.relam
    cross join lateral mysql.index_key_parts(ind.indexrelid) k
    join pg_catalog.pg_attribute att on att.attrelid = ind.indrelid and att.attname = k.column_name
where tc.oid >= 16384 and tc.relkind in ('r', 'p');

create view mys_informa_schema.schemata as
select
    'def'::varchar(256) as CATALOG_NAME,
    sch.nspname::varchar(256) as SCHEMA_NAME,
    'utf8mb4'::varchar(256) as DEFAULT_CHARACTER_SET_NAME,
    'utf8mb4_general_ci'::varchar(256) as DEFAULT_COLLATION_NAME,
    'NULL'::varchar(256) as SQL_PATH
from pg_catalog.pg_namespace sch
WHERE sch.nspname !~ '^pg_'
ORDER BY 1;

create view mys_informa_schema.views as
select
    'def'::varchar(256) as TABLE_CATALOG,
    ns.nspname::varchar(256) as Table_Schema,
    cl.relname::varchar(256) as Table_Name,
    'VIEW'::varchar(256) as Table_Type, 
    ' '::text as VIEW_DEFINITION,
    'NONE'::varchar(256) as Check_option,
    'YES'::varchar(256) as IS_UPDATABLE,
    'user1@%'::varchar(256) as Definer,
    'DEFINER'::varchar(256) as Security_type,
    'utf8mb4'::varchar(256) as CHARACTER_SET_CLIENT,
    'utf8mb4_general_ci'::varchar(256) as COLLATION_CONNECTION
from pg_catalog.pg_namespace ns, pg_catalog.pg_class cl 
where cl.relnamespace = ns.oid and cl.relname !~ '^pg_' and cl.relname !~ '^sys_' and cl.relkind = 'v'
order by 1;

create view mys_informa_schema.indexs as
select
    (select ns.nspname
        from pg_namespace ns
        where ns.oid = (select cl_sub.relnamespace
                            from pg_class cl_sub
                            where cl_sub.oid = ind.indrelid)
        )::varchar(256) as schema_name,
    (select cl_sub.relname
        from pg_class cl_sub
        where (cl_sub.oid = ind.indrelid)
        )::varchar(256) as table_name,
    (case when ind.indisunique = 1 then 0 else 1 end)::int as Non_unique,
    mysql.index_key_name(ind.indexrelid)::varchar(256) as key_name,
    (mysql.get_seq_in_index(att.attnum::pg_catalog.text, ind.indkey))::int as Seq_in_index,
    att.attname::varchar(256) as Column_name,
    'A'::varchar(256) as Collation,
    0::int as Cardinality,
    NULL::int as Sub_part,
    NULL::varchar(256) as Packed,
    (case when att.attnotnull then '' else 'YES' end) as _null,
    pg_catalog.upper((select case when am.amname='mysql_prefix' then 'btree' else am.amname end
        from pg_am am, pg_class cl_sub
        where am.oid = cl_sub.relam and cl_sub.oid = ind.indexrelid
        ))::varchar(256) as Index_type,
    ''::varchar(256) as _comment,
    (select ds.description
        from pg_catalog.pg_description ds
        where ds.objoid = cl.oid and ds.classoid = 'pg_catalog.pg_class'::pg_catalog.regclass and ds.objsubid = 0
        )::varchar(512) as Index_comment
from pg_attribute att, pg_index ind, pg_class cl
where (att.attnum = any(ind.indkey)) and (att.attrelid = cl.oid) and (ind.indrelid = cl.oid)
union
select
    (select ns.nspname
        from pg_namespace ns
        where ns.oid = cons.connamespace
        )::varchar(256) as schema_name,
    (select cl.relname
        from pg_class cl
        where (cl.oid = cons.conrelid)
        )::varchar(256) as table_name,
    1::int as Non_unique,
    cons.conname::varchar(256) as key_name,
    1::int as Seq_in_index,
    (select att.attname
        from pg_attribute att
        where (att.attnum = cons.conkey[1]) and (att.attrelid = cons.conrelid)
        )::varchar(256) as Column_name,
    'A'::varchar(256) as Collation,
    0::int as Cardinality,
    NULL::int as Sub_part,
    NULL::varchar(256) as Packed,
    '' as _null,
    'BTREE'::varchar(256) as Index_type,
    ''::varchar(256) as _comment,
    ''::varchar(256) as Index_comment
from pg_constraint cons
where (cons.contype = 'f');

CREATE OR REPLACE VIEW mys_informa_schema.partitions AS
SELECT
'def'::varchar(512) as TABLE_CATALOG,
n.nspname::varchar(64) AS TABLE_SCHEMA,
p.relname::varchar(64) AS TABLE_NAME,
c.relname::varchar(64) AS PARTITION_NAME,
NULL::varchar(64) AS SUBPARTITION_NAME,
rank() over(partition by p.relname order by c.oid) AS PARTITION_ORDINAL_POSITION,
NULL::bigint AS SUBPARTITION_ORDINAL_POSITION,
CASE pg_partitioned_table.partstrat
WHEN 'r'::char THEN 'RANGE'::varchar(18)
WHEN 'l'::char THEN 'LIST'::varchar(18)
WHEN 'h'::char THEN 'HASH'::varchar(18)
ELSE 'UNKNOWN'::varchar(18)
END AS PARTITION_METHOD,
NULL::varchar(12) AS SUBPARTITION_METHOD,
NULL::text AS PARTITION_EXPRESSION,
NULL::text AS SUBPARTITION_EXPRESSION,
NULL::text AS PARTITION_DESCRIPTION,
c.reltuples::bigint AS TABLE_ROWS,
avg_row.stawidth::bigint AS AVG_ROW_LENGTH,
0::bigint AS DATA_LENGTH,
NULL::bigint AS MAX_DATA_LENGTH,
0::bigint AS INDEX_LENGTH,
0::bigint AS DATA_FREE,
NULL::mysql.datetime AS CREATE_TIME,
NULL::mysql.datetime AS UPDATE_TIME,
NULL::mysql.datetime AS CHECK_TIME,
NULL::bigint AS CHECKSUM,
''::varchar(80) AS PARTITION_COMMENT,
'default'::varchar(12) AS NODEGROUP,
coalesce(t.spcname::text, 'PG_DEFAULT')::varchar(64) as TABLESPACE_NAME
FROM pg_inherits i
JOIN pg_partitioned_table ON i.inhparent = pg_partitioned_table.partrelid
JOIN pg_class p ON i.inhparent = p.oid
JOIN pg_class c ON i.inhrelid = c.oid
LEFT JOIN pg_namespace n ON n.oid = c.relnamespace
LEFT JOIN (SELECT parent.oid, parent.relname AS partitioned_table_name,
    count(child.oid) AS num_partitions
    FROM pg_class parent
    LEFT JOIN pg_inherits ON pg_inherits.inhparent = parent.oid
    LEFT JOIN pg_class child ON pg_inherits.inhrelid = child.oid
    WHERE parent.relkind = 'p'
    GROUP BY parent.oid, parent.relname, parent.relkind) par on par.oid = i.inhrelid
LEFT JOIN pg_tablespace t on p.reltablespace = t.oid
LEFT JOIN (select i.inhparent,  sum(c.relpages) as blocks
    from pg_class c LEFT JOIN pg_inherits i ON c.oid=i.inhrelid
    where c.relispartition is true group by 1) s on c.oid = s.inhparent
LEFT JOIN (select schemaname, tablename, sum(avg_width) as stawidth
    FROM pg_catalog.pg_stats
    group by schemaname, tablename) avg_row
    on n.nspname = avg_row.schemaname and c.relname = avg_row.tablename
WHERE p.relispartition = false AND p.relkind NOT IN ('i', 'I') order by 1, 2, 3;

-- The historical names are kept because the raw grammar references them.
CREATE OR REPLACE VIEW mys_informa_schema.empty_session_variables AS
SELECT variable_name::varchar(128) AS variable_name,
       mysql.show_system_variable(variable_name, sess_global_type <> 1)::varchar(1024) AS value
FROM mys_informa_schema.base_variables;

CREATE OR REPLACE VIEW mys_informa_schema.empty_global_variables AS
SELECT variable_name::varchar(128) AS variable_name,
       mysql.show_system_variable(variable_name, false)::varchar(1024) AS value
FROM mys_informa_schema.base_variables WHERE sess_global_type IN (0, 1, 3);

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

-- The guard's argument belongs to the child table and is dumped POST_DATA.
-- This preserves historical unchecked rows during normal pg_dump/restore.
-- OIDs here are resolved at query time, never saved in dump metadata.
CREATE OR REPLACE VIEW mysql.pending_foreign_keys AS
SELECT t.oid AS child_oid, n.nspname::text AS table_schema, t.relname::text AS table_name,
       k.value->>'name' AS constraint_name,
       k.value->>'schema' AS referenced_table_schema, k.value->>'table' AS referenced_table_name,
       ARRAY(SELECT pg_catalog.jsonb_array_elements_text(k.value->'columns')) AS column_names,
       ARRAY(SELECT pg_catalog.jsonb_array_elements_text(k.value->'refcolumns')) AS referenced_column_names,
       CASE k.value->>'update' WHEN 'c' THEN 'CASCADE' WHEN 'n' THEN 'SET NULL'
            WHEN 'd' THEN 'SET DEFAULT' ELSE 'RESTRICT' END AS update_rule,
       CASE k.value->>'delete' WHEN 'c' THEN 'CASCADE' WHEN 'n' THEN 'SET NULL'
            WHEN 'd' THEN 'SET DEFAULT' ELSE 'RESTRICT' END AS delete_rule,
       CASE k.value->>'match' WHEN 'f' THEN 'FULL' WHEN 'p' THEN 'PARTIAL' ELSE 'NONE' END AS match_option
FROM pg_catalog.pg_trigger tr
JOIN pg_catalog.pg_class t ON t.oid=tr.tgrelid
JOIN pg_catalog.pg_namespace n ON n.oid=t.relnamespace
CROSS JOIN LATERAL pg_catalog.jsonb_array_elements(
    (pg_catalog.convert_from(pg_catalog.substr(tr.tgargs,1,pg_catalog.octet_length(tr.tgargs)-1),
                             pg_catalog.getdatabaseencoding())::jsonb)->'keys') k(value)
WHERE tr.tgfoid='mysql.pending_fk_guard()'::regprocedure AND tr.tgnargs=1 AND tr.tgparentid=0
  AND (pg_catalog.pg_has_role(t.relowner, 'USAGE')
       OR pg_catalog.has_table_privilege(t.oid, 'SELECT, INSERT, UPDATE, DELETE, REFERENCES, TRIGGER')
       OR pg_catalog.has_any_column_privilege(t.oid, 'SELECT, INSERT, UPDATE, REFERENCES'));

GRANT SELECT ON mysql.pending_foreign_keys TO PUBLIC;

CREATE OR REPLACE VIEW mys_informa_schema.table_constraints AS
SELECT 'def'::varchar(256) AS constraint_catalog,
       n.nspname::varchar(256) AS constraint_schema,
       mysql.index_key_name(i.indexrelid)::varchar(256) AS constraint_name,
       n.nspname::varchar(256) AS table_schema, t.relname::varchar(256) AS table_name,
       (CASE WHEN i.indisprimary THEN 'PRIMARY KEY' ELSE 'UNIQUE' END)::varchar(256) AS constraint_type
FROM pg_catalog.pg_index i
JOIN pg_catalog.pg_class t ON t.oid=i.indrelid
JOIN pg_catalog.pg_namespace n ON n.oid=t.relnamespace
WHERE i.indisunique AND i.indisvalid AND i.indisready AND i.indpred IS NULL
  AND n.nspname NOT IN ('pg_catalog','information_schema','mysql','mys_informa_schema','mys_sys','sys')
  AND n.nspname !~ '^pg_(toast|temp)'
  AND (pg_catalog.pg_has_role(t.relowner, 'USAGE')
       OR pg_catalog.has_table_privilege(t.oid, 'SELECT, INSERT, UPDATE, DELETE, REFERENCES, TRIGGER')
       OR pg_catalog.has_any_column_privilege(t.oid, 'SELECT, INSERT, UPDATE, REFERENCES'))
UNION ALL
SELECT 'def'::varchar(256), n.nspname::varchar(256), c.conname::varchar(256),
       n.nspname::varchar(256), t.relname::varchar(256), 'FOREIGN KEY'::varchar(256)
FROM pg_catalog.pg_constraint c
JOIN pg_catalog.pg_class t ON t.oid=c.conrelid
JOIN pg_catalog.pg_namespace n ON n.oid=t.relnamespace
WHERE c.contype='f' AND c.conparentid=0
  AND (pg_catalog.pg_has_role(t.relowner, 'USAGE')
       OR pg_catalog.has_table_privilege(t.oid, 'SELECT, INSERT, UPDATE, DELETE, REFERENCES, TRIGGER')
       OR pg_catalog.has_any_column_privilege(t.oid, 'SELECT, INSERT, UPDATE, REFERENCES'))
UNION ALL
SELECT 'def'::varchar(256), f.table_schema::varchar(256), f.constraint_name::varchar(256),
       f.table_schema::varchar(256), f.table_name::varchar(256), 'FOREIGN KEY'::varchar(256)
FROM mysql.pending_foreign_keys f;

CREATE OR REPLACE VIEW mys_informa_schema.key_column_usage AS
SELECT 'def'::varchar(256) AS constraint_catalog, n.nspname::varchar(256) AS constraint_schema,
       mysql.index_key_name(i.indexrelid)::varchar(256) AS constraint_name,
       'def'::varchar(256) AS table_catalog, n.nspname::varchar(256) AS table_schema,
       t.relname::varchar(256) AS table_name, k.column_name::varchar(256) AS column_name,
       k.seq::bigint AS ordinal_position, NULL::bigint AS position_in_unique_constraint,
       NULL::varchar(256) AS referenced_table_schema, NULL::varchar(256) AS referenced_table_name,
       NULL::varchar(256) AS referenced_column_name
FROM pg_catalog.pg_index i
JOIN pg_catalog.pg_class t ON t.oid=i.indrelid
JOIN pg_catalog.pg_namespace n ON n.oid=t.relnamespace
CROSS JOIN LATERAL mysql.index_key_parts(i.indexrelid) k
WHERE i.indisunique AND i.indisvalid AND i.indisready AND i.indpred IS NULL
  AND n.nspname NOT IN ('pg_catalog','information_schema','mysql','mys_informa_schema','mys_sys','sys')
  AND n.nspname !~ '^pg_(toast|temp)'
  AND (pg_catalog.pg_has_role(t.relowner, 'USAGE')
       OR pg_catalog.has_table_privilege(t.oid, 'SELECT, INSERT, UPDATE, DELETE, REFERENCES, TRIGGER')
       OR pg_catalog.has_any_column_privilege(t.oid, 'SELECT, INSERT, UPDATE, REFERENCES'))
UNION ALL
SELECT 'def'::varchar(256), n.nspname::varchar(256), c.conname::varchar(256),
       'def'::varchar(256), n.nspname::varchar(256), t.relname::varchar(256), a.attname::varchar(256),
       pos.n::bigint,
       (SELECT x.ord FROM pg_catalog.unnest(i.indkey) WITH ORDINALITY x(attnum,ord)
        WHERE x.attnum=c.confkey[pos.n] AND x.ord<=i.indnkeyatts LIMIT 1)::bigint,
       rn.nspname::varchar(256), rt.relname::varchar(256), ra.attname::varchar(256)
FROM pg_catalog.pg_constraint c
JOIN pg_catalog.pg_class t ON t.oid=c.conrelid
JOIN pg_catalog.pg_namespace n ON n.oid=t.relnamespace
JOIN pg_catalog.pg_class rt ON rt.oid=c.confrelid
JOIN pg_catalog.pg_namespace rn ON rn.oid=rt.relnamespace
JOIN pg_catalog.pg_index i ON i.indexrelid=c.conindid
CROSS JOIN LATERAL pg_catalog.generate_subscripts(c.conkey,1) pos(n)
JOIN pg_catalog.pg_attribute a ON a.attrelid=t.oid AND a.attnum=c.conkey[pos.n]
JOIN pg_catalog.pg_attribute ra ON ra.attrelid=rt.oid AND ra.attnum=c.confkey[pos.n]
WHERE c.contype='f' AND c.conparentid=0
  AND (pg_catalog.pg_has_role(t.relowner, 'USAGE')
       OR pg_catalog.has_table_privilege(t.oid, 'SELECT, INSERT, UPDATE, DELETE, REFERENCES, TRIGGER')
       OR pg_catalog.has_any_column_privilege(t.oid, 'SELECT, INSERT, UPDATE, REFERENCES'))
UNION ALL
SELECT 'def'::varchar(256),f.table_schema::varchar(256),f.constraint_name::varchar(256),
       'def'::varchar(256),f.table_schema::varchar(256),f.table_name::varchar(256),
       f.column_names[pos.n]::varchar(256),pos.n::bigint,pos.n::bigint,
       f.referenced_table_schema::varchar(256),f.referenced_table_name::varchar(256),
       f.referenced_column_names[pos.n]::varchar(256)
FROM mysql.pending_foreign_keys f
CROSS JOIN LATERAL pg_catalog.generate_subscripts(f.column_names,1) pos(n);

CREATE OR REPLACE VIEW mys_informa_schema.referential_constraints AS
SELECT 'def'::varchar(64) AS constraint_catalog, n.nspname::varchar(64) AS constraint_schema,
       c.conname::varchar(64) AS constraint_name, 'def'::varchar(64) AS unique_constraint_catalog,
       rn.nspname::varchar(64) AS unique_constraint_schema,
       mysql.index_key_name(c.conindid)::varchar(64) AS unique_constraint_name,
       (CASE c.confmatchtype WHEN 'f' THEN 'FULL' WHEN 'p' THEN 'PARTIAL' ELSE 'NONE' END)::varchar(64) AS match_option,
       (CASE c.confupdtype WHEN 'a' THEN 'RESTRICT' WHEN 'r' THEN 'RESTRICT' WHEN 'c' THEN 'CASCADE'
                          WHEN 'n' THEN 'SET NULL' WHEN 'd' THEN 'SET DEFAULT' END)::varchar(64) AS update_rule,
       (CASE c.confdeltype WHEN 'a' THEN 'RESTRICT' WHEN 'r' THEN 'RESTRICT' WHEN 'c' THEN 'CASCADE'
                          WHEN 'n' THEN 'SET NULL' WHEN 'd' THEN 'SET DEFAULT' END)::varchar(64) AS delete_rule,
       t.relname::varchar(64) AS table_name, rt.relname::varchar(64) AS referenced_table_name
FROM pg_catalog.pg_constraint c
JOIN pg_catalog.pg_class t ON t.oid=c.conrelid
JOIN pg_catalog.pg_namespace n ON n.oid=t.relnamespace
JOIN pg_catalog.pg_class rt ON rt.oid=c.confrelid
JOIN pg_catalog.pg_namespace rn ON rn.oid=rt.relnamespace
WHERE c.contype='f' AND c.conparentid=0
  AND (pg_catalog.pg_has_role(t.relowner, 'USAGE')
       OR pg_catalog.has_table_privilege(t.oid, 'SELECT, INSERT, UPDATE, DELETE, REFERENCES, TRIGGER')
       OR pg_catalog.has_any_column_privilege(t.oid, 'SELECT, INSERT, UPDATE, REFERENCES'))
UNION ALL
SELECT 'def'::varchar(64),f.table_schema::varchar(64),f.constraint_name::varchar(64),
       'def'::varchar(64),f.referenced_table_schema::varchar(64),NULL::varchar(64),
       f.match_option::varchar(64),f.update_rule::varchar(64),f.delete_rule::varchar(64),
       f.table_name::varchar(64),f.referenced_table_name::varchar(64)
FROM mysql.pending_foreign_keys f;

GRANT SELECT ON mys_informa_schema.table_constraints,
    mys_informa_schema.key_column_usage, mys_informa_schema.referential_constraints TO PUBLIC;
