-- Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
-- Portions Copyright (c) 2019-2026, Halo Tech Co.,Ltd.

SET LOCAL search_path = mysql, pg_catalog, public;

-- a generated column read by another one: its name and its value, the
-- expression it is computed by (PostgreSQL computes generated columns from
-- the row as written); the planner reduces it to the value
CREATE OR REPLACE FUNCTION mysql.generated_column(pg_catalog.text, anyelement)
RETURNS anyelement
LANGUAGE sql IMMUTABLE PARALLEL SAFE
AS 'SELECT $2';

CREATE OR REPLACE FUNCTION mysql.part_list_columns(VARIADIC pg_catalog.any)
RETURNS pg_catalog.text
AS '$libdir/pg_mysql', 'partListColumns'
IMMUTABLE LANGUAGE C;

create or replace function mysql.setval(regclass, bigint, boolean)
returns pg_catalog.int8
as '$libdir/pg_mysql', 'mysSetval3Oid'
language C
STRICT;
CREATE OR REPLACE FUNCTION mysql.generated_value(anyelement)
RETURNS anyelement LANGUAGE sql IMMUTABLE PARALLEL SAFE AS 'SELECT $1';

CREATE OR REPLACE FUNCTION mysql.generated_varchar(pg_catalog.text, pg_catalog.int4, pg_catalog.bool)
RETURNS pg_catalog.text
AS '$libdir/pg_mysql', 'mys_generated_varchar'
LANGUAGE C STABLE STRICT PARALLEL RESTRICTED;

CREATE OR REPLACE FUNCTION mysql.generated_numeric(pg_catalog.numeric, pg_catalog.int4)
RETURNS pg_catalog.numeric
AS '$libdir/pg_mysql', 'mys_generated_numeric'
LANGUAGE C STABLE STRICT PARALLEL RESTRICTED;

CREATE OR REPLACE FUNCTION mysql.column_default(pg_catalog.oid, pg_catalog.int4)
RETURNS pg_catalog.text
AS '$libdir/pg_mysql', 'mys_column_default'
LANGUAGE C STABLE STRICT;

CREATE FUNCTION mysql.string_literal(text) RETURNS text
AS '$libdir/pg_mysql', 'mys_string_literal' LANGUAGE C STABLE STRICT;
CREATE FUNCTION mysql.check_expression(oid) RETURNS text
AS '$libdir/pg_mysql', 'mys_check_expression' LANGUAGE C STABLE STRICT;
CREATE FUNCTION mysql.auto_increment_value(oid, integer) RETURNS bigint
AS '$libdir/pg_mysql', 'mys_auto_increment_value' LANGUAGE C STABLE STRICT;

CREATE OR REPLACE FUNCTION mysql.pending_fk_guard()
RETURNS trigger AS '$libdir/pg_mysql','mys_pending_fk_guard'
LANGUAGE C;

CREATE OR REPLACE FUNCTION mysql.pending_fk_definitions(pg_catalog.oid)
RETURNS SETOF pg_catalog.text LANGUAGE sql STABLE SET search_path=pg_catalog AS $$
SELECT 'CONSTRAINT `' || replace(f.constraint_name,'`','``') || '` FOREIGN KEY (' ||
       (SELECT string_agg('`'||replace(col,'`','``')||'`',', ' ORDER BY ord)
        FROM unnest(f.column_names) WITH ORDINALITY x(col,ord)) || ') REFERENCES `' ||
       CASE WHEN f.referenced_table_schema = f.table_schema THEN '' ELSE replace(f.referenced_table_schema,'`','``') || '`.`' END ||
       replace(f.referenced_table_name,'`','``') || '`' ||
       CASE WHEN cardinality(f.referenced_column_names)>0 THEN ' (' ||
            (SELECT string_agg('`'||replace(col,'`','``')||'`',', ' ORDER BY ord)
             FROM unnest(f.referenced_column_names) WITH ORDINALITY x(col,ord)) || ')'
            ELSE '' END || ' ON DELETE ' || f.delete_rule || ' ON UPDATE ' || f.update_rule
FROM mysql.pending_foreign_keys f WHERE f.child_oid=$1 ORDER BY f.constraint_name
$$;

-- ---------------------------------------------------------------------------
-- Row triggers created by MySQL DDL (mys_utility.c)
-- ---------------------------------------------------------------------------
-- ON UPDATE CURRENT_TIMESTAMP; arguments: attribute numbers of the columns
CREATE FUNCTION mysql.on_update_current_timestamp() RETURNS trigger
    AS '$libdir/pg_mysql', 'mys_on_update_trigger' LANGUAGE C;

-- AUTO_INCREMENT: explicit values beyond the counter move it forward
CREATE FUNCTION mysql.auto_increment_advance() RETURNS trigger
    AS '$libdir/pg_mysql', 'mys_autoinc_trigger' LANGUAGE C;

-- ---------------------------------------------------------------------------
-- Non-strict sql_mode (no STRICT_TRANS_TABLES / STRICT_ALL_TABLES): literal
-- values of INSERT / UPDATE are converted leniently, with a warning, as in
-- MySQL ('12abc' -> 12, 300 into TINYINT -> 127, 'toolong' into VARCHAR(3)
-- -> 'too').  mys_rewrite.c inserts these calls.
-- ---------------------------------------------------------------------------
CREATE FUNCTION mysql.lenient_int(text, int8, int8) RETURNS int8
    AS '$libdir/pg_mysql', 'mys_lenient_int' LANGUAGE C STABLE STRICT PARALLEL RESTRICTED;
CREATE FUNCTION mysql.lenient_numeric(text, int4) RETURNS numeric
    AS '$libdir/pg_mysql', 'mys_lenient_numeric' LANGUAGE C STABLE STRICT PARALLEL RESTRICTED;
CREATE FUNCTION mysql.lenient_float8(text) RETURNS float8
    AS '$libdir/pg_mysql', 'mys_lenient_float8' LANGUAGE C STABLE STRICT PARALLEL RESTRICTED;
CREATE FUNCTION mysql.lenient_varchar(text, int4) RETURNS text
    AS '$libdir/pg_mysql', 'mys_lenient_varchar' LANGUAGE C STABLE STRICT PARALLEL RESTRICTED;
