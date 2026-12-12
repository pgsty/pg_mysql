-- Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
-- Portions Copyright (c) 2019-2026, Halo Tech Co.,Ltd.

SET LOCAL search_path = mysql, pg_catalog, public;

CREATE OR REPLACE VIEW mysql.dual AS SELECT 'X'::varchar AS dummy;
REVOKE ALL ON mysql.dual FROM PUBLIC;
GRANT SELECT, REFERENCES ON mysql.dual TO PUBLIC;

SET LOCAL search_path = pg_catalog, mysql, pg_temp;

-- the key parts of the tables' indexes, as SHOW INDEX shows them
CREATE VIEW mys_informa_schema.statistics AS
SELECT
    'def'::varchar(256) AS TABLE_CATALOG,
    ns.nspname::varchar(256) AS TABLE_SCHEMA,
    tc.relname::varchar(256) AS TABLE_NAME,
    (CASE WHEN ind.indisunique THEN 0 ELSE 1 END)::bigint AS NON_UNIQUE,
    ns.nspname::varchar(256) AS INDEX_SCHEMA,
    mysql.index_key_name(ind.indexrelid)::varchar(256) AS INDEX_NAME,
    k.seq::bigint AS SEQ_IN_INDEX,
    k.column_name::varchar(256) AS COLUMN_NAME,
    'A'::varchar(256) AS "collation",
    0::bigint AS CARDINALITY,
    k.sub_part::bigint AS SUB_PART,
    NULL::varchar(256) AS PACKED,
    (CASE WHEN att.attnotnull THEN '' ELSE 'YES' END)::varchar(256) AS NULLABLE,
    pg_catalog.upper(CASE WHEN am.amname='mysql_prefix' THEN 'btree' ELSE am.amname END)::varchar(256) AS INDEX_TYPE,
    ''::varchar(256) AS COMMENT,
    ''::varchar(256) AS INDEX_COMMENT
FROM pg_catalog.pg_index ind
    JOIN pg_catalog.pg_class tc ON tc.oid = ind.indrelid
    JOIN pg_catalog.pg_namespace ns ON ns.oid = tc.relnamespace
    JOIN pg_catalog.pg_class ic ON ic.oid = ind.indexrelid
    JOIN pg_catalog.pg_am am ON am.oid = ic.relam
    CROSS JOIN LATERAL mysql.index_key_parts(ind.indexrelid) k
    JOIN pg_catalog.pg_attribute att ON att.attrelid = ind.indrelid AND att.attname = k.column_name
WHERE mysql.metadata_table_visible(tc.oid) AND pg_catalog.has_column_privilege(tc.oid, att.attnum, 'SELECT, INSERT, UPDATE, REFERENCES') AND tc.oid >= 16384 AND tc.relkind IN ('r', 'p');

CREATE VIEW mys_informa_schema.schemata AS
SELECT
    'def'::varchar(256) AS CATALOG_NAME,
    sch.nspname::varchar(256) AS SCHEMA_NAME,
    'utf8mb4'::varchar(256) AS DEFAULT_CHARACTER_SET_NAME,
    'utf8mb4_general_ci'::varchar(256) AS DEFAULT_COLLATION_NAME,
    'NULL'::varchar(256) AS SQL_PATH
FROM pg_catalog.pg_namespace sch
WHERE sch.nspname !~ '^pg_' AND pg_catalog.has_schema_privilege(sch.oid, 'USAGE')
ORDER BY 1;

CREATE VIEW mys_informa_schema.views AS
SELECT
    'def'::varchar(256) AS TABLE_CATALOG,
    ns.nspname::varchar(256) AS Table_Schema,
    cl.relname::varchar(256) AS Table_Name,
    'VIEW'::varchar(256) AS Table_Type,
    ' '::text AS VIEW_DEFINITION,
    (CASE WHEN 'check_option=local' = ANY(cl.reloptions) THEN 'LOCAL'
          WHEN 'check_option=cascaded' = ANY(cl.reloptions) THEN 'CASCADED'
          ELSE 'NONE' END)::varchar(256) AS Check_option,
    'YES'::varchar(256) AS IS_UPDATABLE,
    'user1@%'::varchar(256) AS DEFINER,
    'DEFINER'::varchar(256) AS Security_type,
    'utf8mb4'::varchar(256) AS CHARACTER_SET_CLIENT,
    'utf8mb4_general_ci'::varchar(256) AS COLLATION_CONNECTION
FROM pg_catalog.pg_namespace ns, pg_catalog.pg_class cl
WHERE mysql.metadata_table_visible(cl.oid) AND cl.relnamespace = ns.oid AND cl.relname !~ '^pg_' AND cl.relname !~ '^sys_' AND cl.relkind = 'v'
ORDER BY 1;

CREATE VIEW mys_informa_schema.indexs AS
SELECT
    (SELECT ns.nspname
        FROM pg_namespace ns
        WHERE ns.oid = (SELECT cl_sub.relnamespace
                            FROM pg_class cl_sub
                            WHERE cl_sub.oid = ind.indrelid)
        )::varchar(256) AS schema_name,
    (SELECT cl_sub.relname
        FROM pg_class cl_sub
        WHERE (cl_sub.oid = ind.indrelid)
        )::varchar(256) AS table_name,
    (CASE WHEN ind.indisunique = 1 THEN 0 ELSE 1 END)::int AS Non_unique,
    mysql.index_key_name(ind.indexrelid)::varchar(256) AS key_name,
    (mysql.get_seq_in_index(att.attnum::pg_catalog.text, ind.indkey))::int AS Seq_in_index,
    att.attname::varchar(256) AS Column_name,
    'A'::varchar(256) AS Collation,
    0::int AS Cardinality,
    NULL::int AS Sub_part,
    NULL::varchar(256) AS Packed,
    (CASE WHEN att.attnotnull THEN '' ELSE 'YES' END) AS _null,
    pg_catalog.upper((SELECT CASE WHEN am.amname='mysql_prefix' THEN 'btree' ELSE am.amname END
        FROM pg_am am, pg_class cl_sub
        WHERE am.oid = cl_sub.relam AND cl_sub.oid = ind.indexrelid
        ))::varchar(256) AS Index_type,
    ''::varchar(256) AS _comment,
    (SELECT ds.description
        FROM pg_catalog.pg_description ds
        WHERE ds.objoid = cl.oid AND ds.classoid = 'pg_catalog.pg_class'::pg_catalog.regclass AND ds.objsubid = 0
        )::varchar(512) AS Index_comment
FROM pg_attribute att, pg_index ind, pg_class cl
WHERE mysql.metadata_table_visible(cl.oid) AND pg_catalog.has_column_privilege(att.attrelid, att.attnum, 'SELECT, INSERT, UPDATE, REFERENCES')
  AND (att.attnum = ANY(ind.indkey)) AND (att.attrelid = cl.oid) AND (ind.indrelid = cl.oid)
UNION
SELECT
    (SELECT ns.nspname
        FROM pg_namespace ns
        WHERE ns.oid = cons.connamespace
        )::varchar(256) AS schema_name,
    (SELECT cl.relname
        FROM pg_class cl
        WHERE (cl.oid = cons.conrelid)
        )::varchar(256) AS table_name,
    1::int AS Non_unique,
    cons.conname::varchar(256) AS key_name,
    1::int AS Seq_in_index,
    (SELECT att.attname
        FROM pg_attribute att
        WHERE (att.attnum = cons.conkey[1]) AND (att.attrelid = cons.conrelid)
        )::varchar(256) AS Column_name,
    'A'::varchar(256) AS Collation,
    0::int AS Cardinality,
    NULL::int AS Sub_part,
    NULL::varchar(256) AS Packed,
    '' AS _null,
    'BTREE'::varchar(256) AS Index_type,
    ''::varchar(256) AS _comment,
    ''::varchar(256) AS Index_comment
FROM pg_constraint cons
WHERE cons.contype = 'f' AND mysql.metadata_table_visible(cons.conrelid)
  AND pg_catalog.has_column_privilege(cons.conrelid, cons.conkey[1], 'SELECT, INSERT, UPDATE, REFERENCES');

CREATE OR REPLACE VIEW mys_informa_schema.partitions AS
SELECT
'def'::varchar(512) AS TABLE_CATALOG,
n.nspname::varchar(64) AS TABLE_SCHEMA,
p.relname::varchar(64) AS TABLE_NAME,
c.relname::varchar(64) AS PARTITION_NAME,
NULL::varchar(64) AS SUBPARTITION_NAME,
rank() OVER(PARTITION BY p.relname ORDER BY c.oid) AS PARTITION_ORDINAL_POSITION,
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
COALESCE(t.spcname::text, 'PG_DEFAULT')::varchar(64) AS TABLESPACE_NAME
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
    GROUP BY parent.oid, parent.relname, parent.relkind) par ON par.oid = i.inhrelid
LEFT JOIN pg_tablespace t ON p.reltablespace = t.oid
LEFT JOIN (SELECT i.inhparent,  sum(c.relpages) AS blocks
    FROM pg_class c LEFT JOIN pg_inherits i ON c.oid=i.inhrelid
    WHERE c.relispartition IS TRUE GROUP BY 1) s ON c.oid = s.inhparent
LEFT JOIN (SELECT schemaname, tablename, sum(avg_width) AS stawidth
    FROM pg_catalog.pg_stats
    GROUP BY schemaname, tablename) avg_row
    ON n.nspname = avg_row.schemaname AND c.relname = avg_row.tablename
WHERE mysql.metadata_table_visible(p.oid) AND p.relispartition = FALSE AND p.relkind NOT IN ('i', 'I') ORDER BY 1, 2, 3;

-- The historical names are kept because the raw grammar references them.
CREATE OR REPLACE VIEW mys_informa_schema.empty_session_variables AS
SELECT variable_name::varchar(128) AS variable_name,
       mysql.show_system_variable(variable_name, sess_global_type <> 1)::varchar(1024) AS value
FROM mys_informa_schema.base_variables;

CREATE OR REPLACE VIEW mys_informa_schema.empty_global_variables AS
SELECT variable_name::varchar(128) AS variable_name,
       mysql.show_system_variable(variable_name, FALSE)::varchar(1024) AS value
FROM mys_informa_schema.base_variables WHERE sess_global_type IN (0, 1, 3);

CREATE VIEW mys_informa_schema.tables AS
SELECT
    'def'::varchar(256) AS TABLE_CATALOG,
    (SELECT ns.nspname FROM pg_catalog.pg_namespace ns WHERE ns.oid = cl.relnamespace)::varchar(256) AS Table_Schema,
    cl.relname::varchar(256) AS Table_Name,
    (CASE WHEN cl.relkind='v' THEN 'VIEW' ELSE 'BASE TABLE' END)::varchar(256) AS Table_Type,
    (CASE WHEN cl.relkind<>'v' THEN 'InnoDB' END)::varchar(256) AS Engine,
    (CASE WHEN cl.relkind<>'v' THEN 10 END)::bigint AS Version,
    (CASE WHEN cl.relkind<>'v' THEN 'Dynamic' END)::varchar(256) AS Row_format,
    (CASE WHEN cl.relkind<>'v' THEN cl.reltuples END)::bigint AS Table_Rows,
    (CASE WHEN cl.relkind<>'v' THEN 100 END)::bigint AS Avg_row_length,
    (CASE WHEN cl.relkind<>'v' THEN 16384 END)::bigint AS Data_length,
    (CASE WHEN cl.relkind<>'v' THEN 16384 END)::bigint AS Max_data_length,
    (CASE WHEN cl.relkind<>'v' THEN 16384 END)::bigint AS Index_length,
    (CASE WHEN cl.relkind<>'v' THEN 16384 END)::bigint AS Data_free,
    (CASE WHEN cl.relkind<>'v' THEN (SELECT count(*) FROM pg_class WHERE relname LIKE concat(cl.relname, '%') AND relkind = 'S') END)::bigint AS Auto_increment,
    NULL::bigint AS Create_time,
    NULL::bigint AS Update_time,
    NULL::timestamp AS Check_time,
    (CASE WHEN cl.relkind<>'v' THEN 'utf8mb4_general_ci' END)::varchar(256) AS Table_Collation,
    NULL::bigint AS Checksum,
    (CASE WHEN cl.relkind<>'v' THEN '' END)::varchar(256) AS Create_options,
    (CASE WHEN cl.relkind='v' THEN 'VIEW' ELSE (SELECT ds.description FROM pg_catalog.pg_description ds WHERE ds.objoid = cl.oid AND ds.classoid = 'pg_catalog.pg_class'::pg_catalog.regclass AND ds.objsubid = 0) END)::varchar(512) AS Table_Comment
FROM pg_catalog.pg_class cl
WHERE mysql.metadata_table_visible(cl.oid) AND cl.oid >= 16384 AND cl.relkind IN ('r', 'p', 'v')
ORDER BY 1;

CREATE VIEW mys_informa_schema.functions AS
SELECT
    (SELECT ns.nspname FROM pg_namespace ns WHERE ns.oid = pc.pronamespace)::varchar(256) AS Db,
    pc.proname::varchar(256) AS name,
    'FUNCTION'::varchar(256) AS Type,
    CASE WHEN pg_catalog.pg_has_role(pc.proowner, 'USAGE') THEN
        (mysql.get_func_def(pc.proname, pc.proowner::regrole::pg_catalog.text, pc.prorettype, pc.proargtypes, pc.proargnames, pc.prosrc))::text END AS Define,
    pg_catalog.pg_get_userbyid(pc.proowner)::varchar(256) AS DEFINER,
    NULL::varchar(256) AS Modified,
    NULL::varchar(256) AS Created,
    'DEFINER'::varchar(256) AS Security_type,
    ''::varchar(512) AS Comment,
    'utf8mb4'::varchar(128) AS Character_set_client,
    'utf8mb4_general_ci'::varchar(128) AS Collation_connection,
    'utf8mb4_general_ci'::varchar(128) AS Database_Collation
FROM pg_proc pc
WHERE mysql.metadata_routine_visible(pc.oid, pc.proowner, pc.pronamespace) AND pc.prokind = 'f' AND SUBSTRING(pc.proname FROM 1 FOR 21) != 'func_reset_serial_for';

CREATE VIEW mys_informa_schema.procedures AS
SELECT
    (SELECT ns.nspname FROM pg_namespace ns WHERE ns.oid = pc.pronamespace)::varchar(256) AS Db,
    pc.proname::varchar(256) AS name,
    'PROCEDURE'::varchar(256) AS Type,
    CASE WHEN pg_catalog.pg_has_role(pc.proowner, 'USAGE') THEN
        (mysql.get_proc_def(pc.proname, pc.proowner::regrole::pg_catalog.text, pc.proargtypes, pc.proallargtypes, pc.proargmodes, pc.proargnames, pc.prosrc))::text END AS Define,
    pg_catalog.pg_get_userbyid(pc.proowner)::varchar(256) AS DEFINER,
    '2022-10-21 10:20:30'::varchar(256) AS Modified,
    '2022-10-20 10:20:30'::varchar(256) AS Created,
    'DEFINER'::varchar(256) AS Security_type,
    ''::varchar(512) AS Comment,
    'utf8mb4'::varchar(128) AS Character_set_client,
    'utf8mb4_general_ci'::varchar(128) AS Collation_connection,
    'utf8mb4_general_ci'::varchar(128) AS Database_Collation
FROM pg_proc pc
WHERE mysql.metadata_routine_visible(pc.oid, pc.proowner, pc.pronamespace) AND pc.prokind = 'p' AND SUBSTRING(pc.proname FROM 1 FOR 21) != 'func_reset_serial_for';

CREATE OR REPLACE VIEW mys_informa_schema.columns AS
SELECT
    'def'::varchar(256) AS TABLE_CATALOG,
    ns.nspname::varchar(256) AS TABLE_SCHEMA,
    cl.relname::varchar(256) AS TABLE_NAME,
    att.attname::varchar(256) AS COLUMN_NAME,
    att.attnum::bigint AS ORDINAL_POSITION,
    (mysql.amend_def_val(pg_get_expr((SELECT ad.adbin FROM pg_catalog.pg_attrdef ad WHERE ad.adnum = att.attnum AND ad.adrelid = att.attrelid AND att.attgenerated = ''), att.attrelid)))::text AS COLUMN_DEFAULT,
    (CASE WHEN att.attnotnull THEN 'NO' ELSE 'YES' END)::varchar(8) AS IS_NULLABLE,
    split_part(split_part(ct.type_name,'(',1),' ',1)::varchar(64) AS DATA_TYPE,
    (SELECT CASE WHEN ty.typname IN ('binary_n','varbinary_n') THEN att.atttypmod WHEN ty.typname IN ('varchar','bpchar') AND att.atttypmod>=4 THEN (att.atttypmod-4) WHEN ty.typname IN ('text','blob') THEN 65535 END FROM pg_catalog.pg_type ty WHERE ty.oid=att.atttypid)::bigint AS CHARACTER_MAXIMUM_LENGTH,
    (SELECT CASE WHEN ty.typname IN ('binary_n','varbinary_n') THEN att.atttypmod WHEN ty.typname IN ('varchar','bpchar') AND att.atttypmod>=4 THEN (att.atttypmod-4) * 4 WHEN ty.typname IN ('text','blob') THEN 65535 END FROM pg_catalog.pg_type ty WHERE ty.oid=att.atttypid)::bigint AS CHARACTER_OCTET_LENGTH,
    (CASE WHEN att.atttypid='pg_catalog.numeric'::pg_catalog.regtype THEN (mysql.decimal_ps(att.atttypmod))[1] END)::bigint AS NUMERIC_PRECISION,
    (CASE WHEN att.atttypid='pg_catalog.numeric'::pg_catalog.regtype THEN (mysql.decimal_ps(att.atttypmod))[2] END)::bigint AS NUMERIC_SCALE,
    (CASE WHEN att.atttypid IN ('pg_catalog.time'::regtype,'pg_catalog.timestamp'::regtype,'pg_catalog.timestamptz'::regtype,'mysql.datetime'::regtype) THEN CASE WHEN att.atttypmod < 0 THEN 6 ELSE att.atttypmod END END)::bigint AS DATETIME_PRECISION,
    (CASE WHEN att.attcollation<>0 THEN 'utf8mb4' END)::varchar(256) AS CHARACTER_SET_NAME,
    (SELECT
        CASE
            WHEN ty.typname='tinyint' THEN NULL
            WHEN ty.typname='tinyint signed' THEN NULL
            WHEN ty.typname='tinyint unsigned' THEN NULL
            WHEN ty.typname='smallint' THEN NULL
            WHEN ty.typname='smallint signed' THEN NULL
            WHEN ty.typname='smallint unsigned' THEN NULL
            WHEN ty.typname='mediumint' THEN NULL
            WHEN ty.typname='mediumint signed' THEN NULL
            WHEN ty.typname='mediumint unsigned' THEN NULL
            WHEN ty.typname='int4' THEN NULL
            WHEN ty.typname='int signed' THEN NULL
            WHEN ty.typname='int unsigned' THEN NULL
            WHEN ty.typname='int8' THEN NULL
            WHEN ty.typname='bigint signed' THEN NULL
            WHEN ty.typname='bigint unsigned' THEN NULL
            WHEN ty.typname='date' THEN NULL
            WHEN ty.typname='time' THEN NULL
            WHEN ty.typname='datetime' THEN NULL
            WHEN ty.typname IN ('timestamp','timestamptz') THEN NULL
            WHEN ty.typname='bit' THEN NULL
            WHEN ty.typname='varbit' THEN NULL
            WHEN ty.typname IN ('binary','binary_n','varbinary_n') THEN NULL
            WHEN ty.typname='varbinary' THEN NULL
            WHEN ty.typname='tinyblob' THEN NULL
            WHEN ty.typname='blob' THEN NULL
            WHEN ty.typname='mediumblob' THEN NULL
            WHEN ty.typname='longblob' THEN NULL
            WHEN mysql.left(ty.typname, 5)='float' THEN NULL
            WHEN ty.typname='double' THEN NULL
            WHEN ty.typname='decimal' THEN NULL
            WHEN ty.typname='numeric' THEN NULL
            WHEN ty.typname='real' THEN NULL
            WHEN ty.typname='year_' THEN NULL
            ELSE 'utf8mb4_0900_ai_ci'
        END
        FROM pg_catalog.pg_type ty
        WHERE att.atttypid = ty.oid)::varchar(256) AS COLLATION_NAME,
    ct.type_name::text AS COLUMN_TYPE,
    (mysql.get_column_key(att.attrelid, att.attname))::varchar(256) AS COLUMN_KEY,
    mysql.column_extra(att.attrelid, att.attnum) COLLATE pg_catalog."C"::text AS EXTRA,
    mysql.metadata_column_privileges(att.attrelid, att.attnum)::varchar(256) AS PRIVILEGES,
    col_description(att.attrelid, att.attnum)::varchar(512) AS COLUMN_COMMENT,
    (CASE WHEN att.attgenerated <> '' THEN mysql.column_generation(att.attrelid, att.attnum)
          ELSE '' END)::text AS GENERATION_EXPRESSION,
    1::int AS SRS_ID
FROM pg_catalog.pg_attribute att
JOIN pg_catalog.pg_class cl ON cl.oid = att.attrelid
JOIN pg_catalog.pg_namespace ns ON ns.oid = cl.relnamespace
-- Both type fields share this result, including one precision warning per column.
CROSS JOIN LATERAL (
    SELECT (SELECT type_name FROM mysql.column_type_row(
        CASE WHEN att.attidentity <> '' THEN COALESCE(mysql.column_domain(att.attrelid, att.attnum), att.atttypid)
             ELSE att.atttypid END, att.atttypmod)) AS type_name
    OFFSET 0
) ct
WHERE mysql.metadata_table_visible(cl.oid) AND att.attnum > 0 AND NOT att.attisdropped
  AND pg_catalog.has_column_privilege(att.attrelid, att.attnum, 'SELECT, INSERT, UPDATE, REFERENCES')
  AND 16384 <= att.attrelid AND att.attname != 'tableoid' AND att.attname != 'cmax' AND
      att.attname != 'xmax' AND att.attname != 'cmin' AND att.attname != 'xmin' AND
      att.attname != 'ctid' AND att.attname NOT LIKE '%pg.dropped.%'
ORDER BY att.attnum;

CREATE VIEW mys_informa_schema.routines AS
    SELECT
        proname::varchar(64) AS specific_name,
        'def'::varchar(512) AS routine_catalog,
        pronamespace::regnamespace::varchar(64) AS routine_schema,
        proname::varchar(64) AS routine_name,
        (CASE WHEN pg_proc.prokind = 'f'::text THEN 'FUNCTION'  ELSE 'PROCEDURE' END)::varchar(9) AS routine_type,
        (CASE
            WHEN pg_proc.prokind = 'f'::text THEN
                (SELECT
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
                        WHEN ty.typname='int4' THEN 'int'
                        WHEN ty.typname='int signed' THEN 'int signed'
                        WHEN ty.typname='int unsigned' THEN 'int unsigned'
                        WHEN ty.typname='int8' THEN 'bigint'
                        WHEN ty.typname='bigint signed' THEN 'bigint signed'
                        WHEN ty.typname='bigint unsigned' THEN 'bigint unsigned'
                        WHEN ty.typname='varchar' THEN 'varchar'
                        WHEN ty.typname='bpchar' THEN 'char'
                        WHEN ty.typname='text' THEN 'text'
                        WHEN ty.typname='date' THEN 'date'
                        WHEN ty.typname='time' THEN 'time'
                        WHEN ty.typname='datetime' THEN 'datetime'
                        WHEN ty.typname='timestamp' THEN 'timestamp'
                        WHEN ty.typname='bit' THEN 'bit'
                        WHEN ty.typname='varbit' THEN 'bit'
                        WHEN ty.typname='binary' THEN 'binary'
                        WHEN ty.typname='varbinary' THEN 'varbinary'
                        WHEN ty.typname='tinyblob' THEN 'tinyblob'
                        WHEN ty.typname='blob' THEN 'blob'
                        WHEN ty.typname='mediumblob' THEN 'mediumblob'
                        WHEN ty.typname='longblob' THEN 'longblob'
                        WHEN ty.typname='float8' THEN 'double'
            WHEN mysql.left(ty.typname, 5)='float' THEN 'float'
                        WHEN ty.typname='double' THEN 'double'
                        WHEN ty.typname='decimal' THEN 'decimal'
                        WHEN ty.typname='numeric' THEN 'decimal'
                        WHEN ty.typname='real' THEN 'double'
                        WHEN ty.typname='year_' THEN 'year'
                        ELSE ty.typname
                    END
                    FROM pg_catalog.pg_type ty
                    WHERE ty.oid = prorettype)
            ELSE ''
        END)::varchar(64) AS data_type,
        NULL::int AS CHARACTER_MAXIMUM_LENGTH,
        NULL::int AS CHARACTER_OCTET_LENGTH,
        NULL::bigint AS NUMERIC_PRECISION,
        NULL::int AS NUMERIC_SCALE,
        NULL::bigint AS DATETIME_PRECISION,
        NULL::varchar(64) AS CHARACTER_SET_NAME,
        NULL::varchar(64) AS COLLATION_NAME,
        (CASE
            WHEN pg_proc.prokind = 'f'::text THEN
                (SELECT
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
                        WHEN ty.typname='int4' THEN 'int'
                        WHEN ty.typname='int signed' THEN 'int signed'
                        WHEN ty.typname='int unsigned' THEN 'int unsigned'
                        WHEN ty.typname='int8' THEN 'bigint'
                        WHEN ty.typname='bigint signed' THEN 'bigint signed'
                        WHEN ty.typname='bigint unsigned' THEN 'bigint unsigned'
                        WHEN ty.typname='varchar' THEN 'varchar'
                        WHEN ty.typname='bpchar' THEN 'char'
                        WHEN ty.typname='text' THEN 'text'
                        WHEN ty.typname='date' THEN 'date'
                        WHEN ty.typname='time' THEN 'time'
                        WHEN ty.typname='datetime' THEN 'datetime'
                        WHEN ty.typname='timestamp' THEN 'timestamp'
                        WHEN ty.typname='bit' THEN 'bit'
                        WHEN ty.typname='varbit' THEN 'bit'
                        WHEN ty.typname='binary' THEN 'binary'
                        WHEN ty.typname='varbinary' THEN 'varbinary'
                        WHEN ty.typname='tinyblob' THEN 'tinyblob'
                        WHEN ty.typname='blob' THEN 'blob'
                        WHEN ty.typname='mediumblob' THEN 'mediumblob'
                        WHEN ty.typname='longblob' THEN 'longblob'
                        WHEN ty.typname='float8' THEN 'double'
            WHEN mysql.left(ty.typname, 5)='float' THEN 'float'
                        WHEN ty.typname='double' THEN 'double'
                        WHEN ty.typname='decimal' THEN 'decimal'
                        WHEN ty.typname='numeric' THEN 'decimal'
                        WHEN ty.typname='real' THEN 'double'
                        WHEN ty.typname='year_' THEN 'year'
                        ELSE ty.typname
                    END
                    FROM pg_catalog.pg_type ty
                    WHERE ty.oid = prorettype)
            ELSE ''
        END)::text AS DTD_IDENTIFIER,
        'SQL'::varchar(8) AS ROUTINE_BODY,
        (CASE WHEN pg_catalog.pg_has_role(proowner, 'USAGE') THEN prosrc END)::text AS ROUTINE_DEFINITION,
        NULL::varchar(64) AS EXTERNAL_NAME,
        NULL::varchar(64) AS EXTERNAL_LANGUAGE,
        'SQL'::varchar(8) AS PARAMETER_STYLE,
        (CASE
            WHEN provolatile='i' THEN 'YES'
            ELSE 'NO'
        END)::varchar(3) AS IS_DETERMINISTIC,
        'MODIFIES SQL DATA'::varchar(64) AS SQL_DATA_ACCESS,
        NULL::varchar(64) AS SQL_PATH,
        'DEFINER'::varchar(7) AS SECURITY_TYPE,
        '2024-1-1'::mysql.datetime AS CREATED,
        '2024-1-1'::mysql.datetime AS LAST_ALTERED,
        'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION'::varchar(8192) AS SQL_MODE,
        ''::text AS ROUTINE_COMMENT,
        pg_catalog.concat(pg_get_userbyid(proowner), '@%')::varchar(93) AS DEFINER,
        'utf8mb4'::varchar(32) AS CHARACTER_SET_CLIENT,
        'utf8mb4_general_ci'::varchar(32) AS COLLATION_CONNECTION,
        'utf8_general_ci'::varchar(32) AS DATABASE_COLLATION
    FROM pg_proc
    WHERE mysql.metadata_routine_visible(pg_proc.oid, pg_proc.proowner, pg_proc.pronamespace) AND
          pronamespace NOT IN('pg_catalog'::regnamespace, 'mysql'::regnamespace) AND
          SUBSTRING(proname FROM 1 FOR 21) != 'func_reset_serial_for' AND
          prorettype != 2279;
-- 2279: trigger

CREATE VIEW mysql.proc AS
    SELECT
        pronamespace::regnamespace::char(64) AS db,
        proname::char(64) AS name,
        (CASE WHEN pg_proc.prokind = 'f'::text THEN 'FUNCTION'  ELSE 'PROCEDURE' END)::varchar(9) AS type,
        proname::char(64) AS specific_name,
        'SQL'::varchar(8) AS LANGUAGE,
        'MODIFIES_SQL_DATA'::varchar(64) AS sql_data_access,
        (CASE
            WHEN provolatile='i' THEN 'YES'
            ELSE 'NO'
        END)::varchar(3) AS is_deterministic,
        'DEFINER'::varchar(7) AS security_type,
        pg_get_function_arguments(oid)::mysql.blob AS param_list,
        pg_get_function_result(oid)::mysql.blob AS RETURNS,
        (CASE WHEN pg_catalog.pg_has_role(proowner, 'USAGE') THEN prosrc END)::mysql.blob AS body,
        pg_catalog.concat(pg_get_userbyid(proowner), '@%')::char(93) AS DEFINER,
        '2024-1-1'::timestamptz AS created,
        '2024-1-1'::timestamptz AS modified,
        'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION'::varchar(8192) AS sql_mode,
        ''::text AS comment,
        'utf8mb4'::char(32) AS character_set_client,
        'utf8mb4_general_ci'::char(32) AS collation_connection,
        'utf8_general_ci'::char(32) AS db_collation,
        (CASE WHEN pg_catalog.pg_has_role(proowner, 'USAGE') THEN prosrc END)::mysql.blob AS body_utf8
    FROM pg_proc
    WHERE mysql.metadata_routine_visible(pg_proc.oid, pg_proc.proowner, pg_proc.pronamespace) AND
          pronamespace NOT IN('pg_catalog'::regnamespace, 'mysql'::regnamespace) AND
          SUBSTRING(proname FROM 1 FOR 21) != 'func_reset_serial_for' AND
          prorettype != 2279;
-- 2279: trigger

CREATE VIEW mys_informa_schema.parameters AS
    SELECT *
        FROM mysql.get_funcs_procs_parameters()
            AS (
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

CREATE OR REPLACE VIEW mys_informa_schema.triggers AS
SELECT 'def'::varchar AS trigger_catalog,
        n.nspname::varchar AS trigger_schema,
        t.tgname::varchar AS trigger_name,
        em.text::varchar AS event_manipulation,
        'def'::varchar AS event_object_catalog,
        n.nspname::varchar AS event_object_schema,
        c.relname::varchar AS event_object_table,
        rank() OVER (PARTITION BY (n.nspname::information_schema.sql_identifier), (c.relname::information_schema.sql_identifier), em.num, (t.tgtype::integer & 1), (t.tgtype::integer & 66) ORDER BY t.tgname)::pg_catalog.int4 AS action_order,
        NULL::varchar AS action_condition,
        (SELECT prosrc FROM pg_proc WHERE oid=t.tgfoid AND pg_catalog.pg_has_role(proowner, 'USAGE'))::text AS action_statement,
        CASE t.tgtype::integer & 1
            WHEN 1 THEN 'ROW'::text
            ELSE 'STATEMENT'::text
        END::varchar AS action_orientation,
        CASE t.tgtype::integer & 66
            WHEN 2 THEN 'BEFORE'::text
            WHEN 64 THEN 'INSTEAD OF'::text
            ELSE 'AFTER'::text
        END::varchar AS action_timing,
        NULL::varchar AS action_reference_old_table,
        NULL::varchar AS action_reference_new_table,
        'OLD'::varchar AS action_reference_old_row,
        'NEW'::varchar AS action_reference_new_row,
        NULL::mysql.datetime AS created,
        'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION'::varchar AS sql_mode,
        pg_get_userbyid(c.relowner)::varchar AS DEFINER,
        'utf8mb4'::varchar AS character_set_client,
        mysql.get_system_session_variable('collation_connection')::varchar AS collation_connection,
        mysql.get_system_session_variable('collation_database')::varchar AS database_collation
    FROM pg_namespace n,
         pg_class c,
         pg_trigger t,
         ( VALUES (4,'INSERT'::text), (8,'DELETE'::text), (16,'UPDATE'::text)) em(num, text)
    WHERE pg_catalog.has_schema_privilege(n.oid, 'USAGE') AND n.oid = c.relnamespace
          AND c.oid = t.tgrelid
          AND (t.tgtype::integer & em.num) <> 0
          AND NOT t.tgisinternal
          AND NOT EXISTS (SELECT FROM pg_catalog.pg_depend d JOIN pg_catalog.pg_extension e ON e.oid = d.refobjid
                          WHERE d.classid = 'pg_catalog.pg_proc'::regclass AND d.objid = t.tgfoid
                            AND d.refclassid = 'pg_catalog.pg_extension'::regclass AND d.deptype = 'e'
                            AND e.extname = 'pg_mysql')
          AND NOT pg_is_other_temp_schema(n.oid)
          AND (pg_has_role(c.relowner, 'USAGE'::text)
               OR has_table_privilege(c.oid, 'INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES, TRIGGER'::text)
               OR has_any_column_privilege(c.oid, 'INSERT, UPDATE, REFERENCES'::text));

SET LOCAL search_path = mysql, pg_catalog, public;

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
