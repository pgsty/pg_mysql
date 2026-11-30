-- Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
-- Portions Copyright (c) 2019-2026, Halo Tech Co.,Ltd.
--
-- pg_mysql 1.0: MySQL compatibility extension for OpenHalo 19.0
\echo Use "CREATE EXTENSION pg_mysql" to load this file. \quit

CREATE SCHEMA IF NOT EXISTS mysql;

-- unqualified references inside the pg_mysql objects resolve to mysql first
SET LOCAL search_path = mysql, pg_catalog, public;

-- pg_mysql has forward references between SQL functions (as in a pg_dump)
SET LOCAL check_function_bodies = off;

GRANT USAGE ON SCHEMA mysql TO PUBLIC;

CREATE SCHEMA IF NOT EXISTS mys_informa_schema;
GRANT USAGE ON SCHEMA mys_informa_schema TO PUBLIC;

CREATE SCHEMA IF NOT EXISTS performance_schema;
GRANT USAGE ON SCHEMA performance_schema TO PUBLIC;

-- (no "sys" schema: MySQL's sys is mys_sys, see port_aux_sql.py)

CREATE SCHEMA IF NOT EXISTS mys_sys;
GRANT USAGE ON SCHEMA mys_sys TO PUBLIC;
