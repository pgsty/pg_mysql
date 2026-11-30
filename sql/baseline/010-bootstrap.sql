-- Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
-- Portions Copyright (c) 2019-2026, Halo Tech Co.,Ltd.
--
-- pg_mysql 1.0: MySQL compatibility extension for OpenHalo 19.0
\echo Use "CREATE EXTENSION pg_mysql" to load this file. \quit

CREATE SCHEMA IF NOT EXISTS mysql;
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
-- unqualified references inside the pg_mysql objects resolve to mysql first
SET LOCAL search_path = mysql, pg_catalog, public;
-- pg_mysql has forward references between SQL functions (as in a pg_dump)
SET LOCAL check_function_bodies = off;

-- openHalo's analyzer resolved DATE(text) as a cast; stock PG18 has only
-- date(timestamp[tz]) functions, so provide the text variant explicitly.
CREATE OR REPLACE FUNCTION pg_catalog.date(text) RETURNS date
    LANGUAGE sql IMMUTABLE STRICT PARALLEL SAFE AS $$ SELECT $1::date $$;

-- openHalo allowed TIME -> TIMESTAMP coercion (MySQL uses the current date)
CREATE OR REPLACE FUNCTION mysql.time_to_timestamp(time) RETURNS timestamp
    LANGUAGE sql STABLE STRICT PARALLEL SAFE AS $$ SELECT current_date + $1 $$;
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'time'::regtype AND casttarget = 'timestamp'::regtype) THEN
        CREATE CAST (time AS timestamp) WITH FUNCTION mysql.time_to_timestamp(time) AS ASSIGNMENT;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (time AS timestamp)';
    END IF;
END $cast$;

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
CREATE OR REPLACE FUNCTION mysql.index_key_parts(pg_catalog.oid, OUT seq pg_catalog.int4,
    OUT column_name pg_catalog.text, OUT sub_part pg_catalog.int4)
RETURNS SETOF record
AS '$libdir/pg_mysql', 'mys_index_key_parts'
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
-- a generated column read by another one: its name and its value, the
-- expression it is computed by (PostgreSQL computes generated columns from
-- the row as written); the planner reduces it to the value
CREATE OR REPLACE FUNCTION mysql.generated_column(pg_catalog.text, anyelement)
RETURNS anyelement
LANGUAGE sql IMMUTABLE PARALLEL SAFE
AS 'SELECT $2';


CREATE SCHEMA IF NOT EXISTS mysql;
GRANT USAGE ON SCHEMA mysql TO PUBLIC;

CREATE SCHEMA IF NOT EXISTS mys_informa_schema;
GRANT USAGE ON SCHEMA mys_informa_schema TO PUBLIC;

CREATE SCHEMA IF NOT EXISTS performance_schema;
GRANT USAGE ON SCHEMA performance_schema TO PUBLIC;

-- (no "sys" schema: MySQL's sys is mys_sys, see port_aux_sql.py)

CREATE SCHEMA IF NOT EXISTS mys_sys;
GRANT USAGE ON SCHEMA mys_sys TO PUBLIC;


