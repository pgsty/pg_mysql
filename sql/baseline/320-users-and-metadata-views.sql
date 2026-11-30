-- 因为mysql是一个公共schema，
-- 所以将mysql schema下的非表对象都移到mys_informa_schema下
create type mysql.enum_mysql_user as enum('N','Y');
create type mysql.enum_mysql_user_ssl_type as enum('','ANY','X509','SPECIFIED');
DROP TABLE IF EXISTS mysql.user;
CREATE TABLE mysql.user (
  Host char(255) NOT NULL DEFAULT '',
  "user" char(32) NOT NULL DEFAULT '',
  Select_priv mysql.enum_mysql_user NOT NULL DEFAULT 'N',
  Insert_priv mysql.enum_mysql_user NOT NULL DEFAULT 'N',
  Update_priv mysql.enum_mysql_user NOT NULL DEFAULT 'N',
  Delete_priv mysql.enum_mysql_user NOT NULL DEFAULT 'N',
  Create_priv mysql.enum_mysql_user NOT NULL DEFAULT 'N',
  Drop_priv mysql.enum_mysql_user NOT NULL DEFAULT 'N',
  Reload_priv mysql.enum_mysql_user NOT NULL DEFAULT 'N',
  Shutdown_priv mysql.enum_mysql_user NOT NULL DEFAULT 'N',
  Process_priv mysql.enum_mysql_user NOT NULL DEFAULT 'N',
  File_priv mysql.enum_mysql_user NOT NULL DEFAULT 'N',
  Grant_priv mysql.enum_mysql_user NOT NULL DEFAULT 'N',
  References_priv mysql.enum_mysql_user NOT NULL DEFAULT 'N',
  Index_priv mysql.enum_mysql_user NOT NULL DEFAULT 'N',
  Alter_priv mysql.enum_mysql_user NOT NULL DEFAULT 'N',
  Show_db_priv mysql.enum_mysql_user NOT NULL DEFAULT 'N',
  Super_priv mysql.enum_mysql_user NOT NULL DEFAULT 'N',
  Create_tmp_table_priv mysql.enum_mysql_user NOT NULL DEFAULT 'N',
  Lock_tables_priv mysql.enum_mysql_user NOT NULL DEFAULT 'N',
  Execute_priv mysql.enum_mysql_user NOT NULL DEFAULT 'N',
  Repl_slave_priv mysql.enum_mysql_user NOT NULL DEFAULT 'N',
  Repl_client_priv mysql.enum_mysql_user NOT NULL DEFAULT 'N',
  Create_view_priv mysql.enum_mysql_user NOT NULL DEFAULT 'N',
  Show_view_priv mysql.enum_mysql_user NOT NULL DEFAULT 'N',
  Create_routine_priv mysql.enum_mysql_user NOT NULL DEFAULT 'N',
  Alter_routine_priv mysql.enum_mysql_user NOT NULL DEFAULT 'N',
  Create_user_priv mysql.enum_mysql_user NOT NULL DEFAULT 'N',
  Event_priv mysql.enum_mysql_user NOT NULL DEFAULT 'N',
  Trigger_priv mysql.enum_mysql_user NOT NULL DEFAULT 'N',
  Create_tablespace_priv mysql.enum_mysql_user NOT NULL DEFAULT 'N',
  ssl_type mysql.enum_mysql_user_ssl_type NOT NULL DEFAULT '',
  --ssl_type enum('','ANY','X509','SPECIFIED') NOT NULL DEFAULT '',
  ssl_cipher bytea NOT NULL,
  x509_issuer bytea NOT NULL,
  x509_subject bytea NOT NULL,
  max_questions int NOT NULL DEFAULT '0',
  max_updates int NOT NULL DEFAULT '0',
  max_connections int NOT NULL DEFAULT '0',
  max_user_connections int NOT NULL DEFAULT '0',
  plugin char(64) NOT NULL DEFAULT 'caching_sha2_password',
  authentication_string text,
  password_expired mysql.enum_mysql_user NOT NULL DEFAULT 'N',
  password_last_changed timestamp NULL DEFAULT NULL,
  password_lifetime mysql.smallint DEFAULT NULL,
  account_locked mysql.enum_mysql_user NOT NULL DEFAULT 'N',
  Create_role_priv mysql.enum_mysql_user NOT NULL DEFAULT 'N',
  Drop_role_priv mysql.enum_mysql_user NOT NULL DEFAULT 'N',
  Password_reuse_history mysql.smallint DEFAULT NULL,
  Password_reuse_time mysql.smallint DEFAULT NULL,
  Password_require_current mysql.enum_mysql_user DEFAULT NULL,
  User_attributes varchar(1024) DEFAULT NULL
  --PRIMARY KEY (Host,User)
);

drop view if exists mys_informa_schema.views;
create view mys_informa_schema.views as
select
    'def'::varchar(256) as TABLE_CATALOG,
    vw.schemaname::varchar(256) as Table_Schema,
    vw.viewname::varchar(256) as Table_Name,
    'VIEW'::varchar(256) as Table_Type,
    vw.definition::varchar(256) as VIEW_DEFINITION,
    'NONE'::varchar(256) as Check_option,
    'YES'::varchar(256) as IS_UPDATABLE,
    (vw.viewowner || '@%')::varchar(256) as Definer,
    'DEFINER'::varchar(256) as Security_type,
    'utf8mb4'::varchar(256) as CHARACTER_SET_CLIENT,
    'utf8mb4_general_ci'::varchar(256) as COLLATION_CONNECTION
from pg_views vw
order by 1;

create table mys_informa_schema.events(
    EVENT_CATALOG varchar(256),
    EVENT_SCHEMA varchar(256),
    EVENT_NAME varchar(256),
    DEFINER varchar(256),
    TIME_ZONE varchar(256),
    EVENT_BODY varchar(256),
    EVENT_DEFINITION varchar(256),
    EVENT_TYPE varchar(256),
    EXECUTE_AT varchar(256),
    INTERVAL_VALUE varchar(256),
    INTERVAL_FIELD varchar(256),
    SQL_MODE varchar(256),
    STARTS varchar(256),
    ENDS varchar(256),
    STATUS varchar(256),
    ON_COMPLETION varchar(256),
    CREATED varchar(256),
    LAST_ALTERED varchar(256),
    LAST_EXECUTED varchar(256),
    EVENT_COMMENT varchar(256),
    ORIGINATOR varchar(256),
    CHARACTER_SET_CLIENT varchar(256),
    COLLATION_CONNECTION varchar(256),
    DATABASE_COLLATION varchar(256)
);

create table performance_schema.user_variables_by_thread(
    THREAD_ID bigint,
    VARIABLE_NAME varchar(256),
    VARIABLE_VALUE text
);

create table mys_informa_schema.table_constraints(
    CONSTRAINT_CATALOG varchar(256),
    CONSTRAINT_SCHEMA varchar(256),
    CONSTRAINT_NAME varchar(256),
    TABLE_SCHEMA varchar(256),
    TABLE_NAME varchar(256),
    CONSTRAINT_TYPE varchar(256)
);

create table mys_informa_schema.charsets(
    Charset varchar(64),
    Description varchar(256),
    "default collation" varchar(256),
    Maxlen int
);
insert into mys_informa_schema.charsets values('utf8mb4', 'UTF-8 Unicode', 'utf8mb4_general_ci', 4);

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

drop view if exists mys_informa_schema.views;
create view mys_informa_schema.views as
select
    'def'::varchar(256) as TABLE_CATALOG,
    ns.nspname::varchar(256) as Table_Schema,
    cl.relname::varchar(256) as Table_Name,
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

create table mys_informa_schema.engines(
    ENGINE varchar(256),
    SUPPORT varchar(256),
    COMMENT varchar(256),
    TRANSACTIONS varchar(256),
    XA varchar(256),
    SAVEPOINTS varchar(256)
);
insert into mys_informa_schema.engines values('InnoDB', 'DEFAULT', 'Supports transactions, row-level locking, and foreign keys', 'YES', 'YES', 'YES');
insert into mys_informa_schema.engines values('MRG_MYISAM', 'YES', 'Collection of identical MyISAM tables', 'NO', 'NO', 'NO');
insert into mys_informa_schema.engines values('MEMORY', 'YES', 'Hash based, stored in memory, useful for temporary tables', 'NO', 'NO', 'NO');
insert into mys_informa_schema.engines values('BLACKHOLE', 'YES', '/dev/null storage engine (anything you write to it disappears)', 'NO', 'NO', 'NO');
insert into mys_informa_schema.engines values('MyISAM', 'YES', 'MyISAM storage engine', 'NO', 'NO', 'NO');
insert into mys_informa_schema.engines values('CSV', 'YES', 'CSV storage engine', 'NO', 'NO', 'NO');
insert into mys_informa_schema.engines values('ARCHIVE', 'YES', 'Archive storage engine', 'NO', 'NO', 'NO');
insert into mys_informa_schema.engines values('PERFORMANCE_SCHEMA', 'YES', 'Performance Schema', 'NO', 'NO', 'NO');
insert into mys_informa_schema.engines values('FEDERATED', 'NO', 'Federated MySQL storage engine', 'NULL', 'NULL', 'NULL');

create table mys_informa_schema.plugins(
    Name varchar(256),
    Status varchar(256),
    Type varchar(256),
    Library varchar(256),
    License varchar(256)
);

create table mys_informa_schema.profiling(
    QUERY_ID int,
    SEQ int,
    STATE varchar(256),
    DURATION decimal,
    CPU_USER decimal,
    CPU_SYSTEM decimal,
    CONTEXT_VOLUNTARY int,
    CONTEXT_INVOLUNTARY int,
    BLOCK_OPS_IN int,
    BLOCK_OPS_OUT int,
    MESSAGES_SENT int,
    MESSAGES_RECEIVED int,
    PAGE_FAULTS_MAJOR int,
    PAGE_FAULTS_MINOR int,
    SWAPS int,
    SOURCE_FUNCTION varchar(256),
    SOURCE_FILE varchar(256),
    SOURCE_LINE int
);

drop view if exists mys_informa_schema.views;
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

DROP FUNCTION IF EXISTS mysql.get_seq_in_index(pg_catalog.text, pg_catalog.int2vector);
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

drop view if exists mys_informa_schema.indexs cascade;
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

DROP VIEW IF EXISTS mys_informa_schema.partitions cascade;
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

