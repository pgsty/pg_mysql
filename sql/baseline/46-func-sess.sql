-- Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
-- Portions Copyright (c) 2019-2026, Halo Tech Co.,Ltd.

SET LOCAL search_path = mysql, pg_catalog, public;

CREATE OR REPLACE FUNCTION mysql.sleep(in seconds numeric)
RETURNS varchar
AS
$$
DECLARE
    tmp_ret varchar;
BEGIN
    tmp_ret = (select pg_sleep(seconds));
    return '0';
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.uuid()
RETURNS text
AS
$$
BEGIN
    return gen_random_uuid();
END;
$$
LANGUAGE plpgsql;

-- MySQL user-level locks (mys_lock.c)
CREATE OR REPLACE FUNCTION mysql.get_lock(pg_catalog."any", pg_catalog."any")
RETURNS pg_catalog.int8
AS '$libdir/pg_mysql', 'mys_get_lock'
LANGUAGE C VOLATILE;

CREATE OR REPLACE FUNCTION mysql.release_lock(pg_catalog."any")
RETURNS pg_catalog.int8
AS '$libdir/pg_mysql', 'mys_release_lock'
LANGUAGE C VOLATILE;

CREATE OR REPLACE FUNCTION mysql.is_free_lock(pg_catalog."any")
RETURNS pg_catalog.int8
AS '$libdir/pg_mysql', 'mys_is_free_lock'
LANGUAGE C VOLATILE;

CREATE OR REPLACE FUNCTION mysql.is_used_lock(pg_catalog."any")
RETURNS pg_catalog.int8
AS '$libdir/pg_mysql', 'mys_is_used_lock'
LANGUAGE C VOLATILE;

CREATE OR REPLACE FUNCTION mysql.release_all_locks()
RETURNS pg_catalog.int8
AS '$libdir/pg_mysql', 'mys_release_all_locks'
LANGUAGE C VOLATILE;

create or replace function mysql.user()
returns pg_catalog.text
as
$$
    select current_user;
$$
language sql;

create or replace function mysql.database()
returns pg_catalog.text
as '$libdir/pg_mysql', 'mys_database'
language c stable;

create or replace function mysql.schema()
returns pg_catalog.text
as '$libdir/pg_mysql', 'mys_database'
language c stable;

CREATE OR REPLACE FUNCTION mysql.version()
RETURNS pg_catalog.text
AS '$libdir/pg_mysql', 'mysVersion'
LANGUAGE C STRICT IMMUTABLE;

create or replace function mysql.set_user_var(variable_name varchar(64),
                                              variable_value pg_catalog.anycompatible)
returns void
as '$libdir/pg_mysql', 'mysSetUserVar'
LANGUAGE C VOLATILE;

create or replace function mysql.set_user_var_in_expr(variable_name varchar(64),
                                                      variable_value pg_catalog.anycompatible)
returns pg_catalog.bytea
as '$libdir/pg_mysql', 'mysSetUserVarInExpr'
LANGUAGE C VOLATILE;

create or replace function mysql.get_user_var(variable_name varchar(64))
returns pg_catalog.bytea
as '$libdir/pg_mysql', 'mysGetUserVarValue'
LANGUAGE C STRICT VOLATILE;

create or replace function mysql.clear_user_variables()
returns void
as '$libdir/pg_mysql', 'mysClearUserVariables'
LANGUAGE C STRICT VOLATILE;

CREATE OR REPLACE FUNCTION mysql.row_count()
RETURNS int8
AS '$libdir/pg_mysql', 'rowCount'
LANGUAGE C STRICT VOLATILE;

CREATE OR REPLACE FUNCTION mysql.found_rows()
RETURNS int8
AS '$libdir/pg_mysql', 'mysFoundRows'
LANGUAGE C STRICT VOLATILE;

CREATE OR REPLACE FUNCTION mysql.last_insert_id()
RETURNS pg_catalog.int8
AS '$libdir/pg_mysql', 'mysLastInsertId'
LANGUAGE C STRICT VOLATILE;

CREATE OR REPLACE FUNCTION mysql.uuid_short()
RETURNS pg_catalog.text
AS '$libdir/pg_mysql', 'uuidShort'
LANGUAGE C VOLATILE;

CREATE OR REPLACE FUNCTION mysql.current_user()
RETURNS text
AS '$libdir/pg_mysql', 'getCurrentUser'
LANGUAGE C STRICT STABLE PARALLEL RESTRICTED;

CREATE OR REPLACE FUNCTION mysql.session_user()
RETURNS text
AS '$libdir/pg_mysql', 'getSessionUser'
LANGUAGE C STRICT STABLE PARALLEL RESTRICTED;

CREATE OR REPLACE FUNCTION mysql.connection_id() RETURNS bigint
    LANGUAGE sql STABLE PARALLEL RESTRICTED AS $$ SELECT pg_catalog.pg_backend_pid()::bigint $$;

-- caching_sha2_password fast-auth cache (shared memory).  MySQL clears it
-- with FLUSH PRIVILEGES; entries also expire by themselves whenever the
-- role's password verifier changes.
CREATE FUNCTION mysql.flush_auth_cache() RETURNS bigint
    AS '$libdir/pg_mysql', 'mys_flush_auth_cache'
    LANGUAGE C VOLATILE STRICT;
REVOKE ALL ON FUNCTION mysql.flush_auth_cache() FROM PUBLIC;
