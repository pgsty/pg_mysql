-- Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
-- Portions Copyright (c) 2019-2026, Halo Tech Co.,Ltd.

SET LOCAL search_path = mysql, pg_catalog, public;

CREATE OR REPLACE FUNCTION mysql.sleep(IN seconds numeric) RETURNS varchar LANGUAGE plpgsql AS $$
DECLARE
    tmp_ret varchar;
BEGIN
    tmp_ret = (SELECT pg_sleep(seconds));
    RETURN '0';
END
$$;

CREATE OR REPLACE FUNCTION mysql.uuid() RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN gen_random_uuid();
END;
$$;

-- MySQL user-level locks (mys_lock.c)
CREATE OR REPLACE FUNCTION mysql.get_lock(pg_catalog."any", pg_catalog."any") RETURNS pg_catalog.int8
    LANGUAGE C VOLATILE AS '$libdir/pg_mysql', 'mys_get_lock';

CREATE OR REPLACE FUNCTION mysql.release_lock(pg_catalog."any") RETURNS pg_catalog.int8
    LANGUAGE C VOLATILE AS '$libdir/pg_mysql', 'mys_release_lock';

CREATE OR REPLACE FUNCTION mysql.is_free_lock(pg_catalog."any") RETURNS pg_catalog.int8
    LANGUAGE C VOLATILE AS '$libdir/pg_mysql', 'mys_is_free_lock';

CREATE OR REPLACE FUNCTION mysql.is_used_lock(pg_catalog."any") RETURNS pg_catalog.int8
    LANGUAGE C VOLATILE AS '$libdir/pg_mysql', 'mys_is_used_lock';

CREATE OR REPLACE FUNCTION mysql.release_all_locks() RETURNS pg_catalog.int8
    LANGUAGE C VOLATILE AS '$libdir/pg_mysql', 'mys_release_all_locks';

CREATE OR REPLACE FUNCTION mysql.user() RETURNS pg_catalog.text LANGUAGE sql AS $$
    SELECT CURRENT_USER;
$$;

CREATE OR REPLACE FUNCTION mysql.database() RETURNS pg_catalog.text
    LANGUAGE C STABLE AS '$libdir/pg_mysql', 'mys_database';

CREATE OR REPLACE FUNCTION mysql.schema() RETURNS pg_catalog.text
    LANGUAGE C STABLE AS '$libdir/pg_mysql', 'mys_database';

CREATE OR REPLACE FUNCTION mysql.version() RETURNS pg_catalog.text
    LANGUAGE C STABLE STRICT AS '$libdir/pg_mysql', 'mysVersion';

CREATE OR REPLACE FUNCTION mysql.set_user_var(variable_name varchar(64),
                                              variable_value pg_catalog.anycompatible) RETURNS void
    LANGUAGE C VOLATILE AS '$libdir/pg_mysql', 'mysSetUserVar';

CREATE OR REPLACE FUNCTION mysql.set_user_var_in_expr(variable_name varchar(64),
                                                      variable_value pg_catalog.anycompatible)
    RETURNS pg_catalog.bytea LANGUAGE C VOLATILE AS '$libdir/pg_mysql', 'mysSetUserVarInExpr';

CREATE OR REPLACE FUNCTION mysql.get_user_var(variable_name varchar(64)) RETURNS pg_catalog.bytea
    LANGUAGE C VOLATILE STRICT AS '$libdir/pg_mysql', 'mysGetUserVarValue';

CREATE OR REPLACE FUNCTION mysql.clear_user_variables() RETURNS void
    LANGUAGE C VOLATILE STRICT AS '$libdir/pg_mysql', 'mysClearUserVariables';

CREATE OR REPLACE FUNCTION mysql.row_count() RETURNS int8 LANGUAGE C VOLATILE STRICT AS '$libdir/pg_mysql', 'rowCount';

CREATE OR REPLACE FUNCTION mysql.found_rows() RETURNS int8
    LANGUAGE C VOLATILE STRICT AS '$libdir/pg_mysql', 'mysFoundRows';

CREATE OR REPLACE FUNCTION mysql.last_insert_id() RETURNS pg_catalog.int8
    LANGUAGE C VOLATILE STRICT AS '$libdir/pg_mysql', 'mysLastInsertId';

CREATE OR REPLACE FUNCTION mysql.uuid_short() RETURNS pg_catalog.text
    LANGUAGE C VOLATILE AS '$libdir/pg_mysql', 'uuidShort';

CREATE OR REPLACE FUNCTION mysql.current_user() RETURNS text
    LANGUAGE C STABLE STRICT PARALLEL RESTRICTED AS '$libdir/pg_mysql', 'getCurrentUser';

CREATE OR REPLACE FUNCTION mysql.session_user() RETURNS text
    LANGUAGE C STABLE STRICT PARALLEL RESTRICTED AS '$libdir/pg_mysql', 'getSessionUser';

CREATE OR REPLACE FUNCTION mysql.connection_id() RETURNS bigint
    LANGUAGE sql STABLE PARALLEL RESTRICTED AS $$ SELECT pg_catalog.pg_backend_pid()::bigint $$;

-- caching_sha2_password fast-auth cache (shared memory).  MySQL clears it
-- with FLUSH PRIVILEGES; entries also expire by themselves whenever the
-- role's password verifier changes.
CREATE FUNCTION mysql.flush_auth_cache() RETURNS bigint
    LANGUAGE C VOLATILE STRICT AS '$libdir/pg_mysql', 'mys_flush_auth_cache';
REVOKE ALL ON FUNCTION mysql.flush_auth_cache() FROM PUBLIC;
