-- Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
-- Portions Copyright (c) 2019-2026, Halo Tech Co.,Ltd.

SET LOCAL search_path = mysql, pg_catalog, public;

CREATE OR REPLACE FUNCTION mysql.set_system_variable(pg_catalog.text, pg_catalog.text, pg_catalog.bool)
    RETURNS pg_catalog.bool LANGUAGE C VOLATILE AS '$libdir/pg_mysql', 'setSystemVariable';

CREATE OR REPLACE FUNCTION mysql.set_system_session_variable(pg_catalog.text, pg_catalog.anycompatible)
    RETURNS void LANGUAGE plpgsql VOLATILE AS $$
DECLARE
    system_var_name pg_catalog.text;
    system_var_value pg_catalog.text;
    is_session_sys_var pg_catalog.bool;
    set_ret pg_catalog.bool;
BEGIN
    system_var_name := $1;
    system_var_value := $2::text;
    is_session_sys_var := TRUE;
    set_ret := mysql.set_system_variable(system_var_name, system_var_value, is_session_sys_var);
    IF set_ret = TRUE THEN
        -- do nothing;
    ELSE
        RAISE EXCEPTION 'Unknown system variable ''%''', system_var_name;
    END IF;
END
$$;

CREATE OR REPLACE FUNCTION mysql.set_system_global_variable(pg_catalog.text, pg_catalog.anycompatible)
    RETURNS void LANGUAGE plpgsql VOLATILE AS $$
DECLARE
    system_var_name pg_catalog.text;
    system_var_value pg_catalog.text;
    is_session_sys_var pg_catalog.bool;
    set_ret pg_catalog.bool;
BEGIN
    system_var_name := $1;
    system_var_value := $2::text;
    is_session_sys_var := FALSE;
    set_ret := mysql.set_system_variable(system_var_name, system_var_value, is_session_sys_var);
    IF set_ret = TRUE THEN
        -- do nothing;
    ELSE
        RAISE EXCEPTION 'Unknown system variable ''%''', system_var_name;
    END IF;
END
$$;

CREATE OR REPLACE FUNCTION mysql.get_system_variable(pg_catalog.text, pg_catalog.bool)
    RETURNS pg_catalog.text LANGUAGE C STABLE STRICT AS '$libdir/pg_mysql', 'getSystemVariable';

CREATE OR REPLACE FUNCTION mysql.get_system_session_variable(pg_catalog.text)
    RETURNS text LANGUAGE plpgsql STABLE AS $$
DECLARE
    get_ret pg_catalog.text;
    system_var_name pg_catalog.text;
    is_session_sys_var pg_catalog.bool;
BEGIN
    system_var_name := $1;
    is_session_sys_var := TRUE;

    get_ret := mysql.get_system_variable(system_var_name, is_session_sys_var);
    RETURN get_ret;
END
$$;

CREATE OR REPLACE FUNCTION mysql.get_system_global_variable(pg_catalog.text)
    RETURNS text LANGUAGE plpgsql STABLE AS $$
DECLARE
    get_ret pg_catalog.text;
    system_var_name pg_catalog.text;
    is_session_sys_var pg_catalog.bool;
BEGIN
    system_var_name := $1;
    is_session_sys_var := FALSE;

    get_ret := mysql.get_system_variable(system_var_name, is_session_sys_var);
    RETURN get_ret;
END
$$;

-- issue10
CREATE OR REPLACE FUNCTION mysql.getenv(text) RETURNS pg_catalog.text LANGUAGE C AS '$libdir/pg_mysql', 'getENV';

-- Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
-- Portions Copyright (c) 2019-2026, Halo Tech Co.,Ltd.
-- Missing-parent/deferred foreign keys can be UNIONed into each public view.
CREATE OR REPLACE FUNCTION mysql.show_system_variable(pg_catalog.text, pg_catalog.bool)
    RETURNS pg_catalog.text LANGUAGE C STABLE STRICT PARALLEL RESTRICTED
    AS '$libdir/pg_mysql', 'mys_show_system_variable';

-- ---------------------------------------------------------------------------
-- mysql.getenv() is only needed while the
-- extension script fills @@datadir; it would expose the server's environment
-- to every MySQL user.
-- ---------------------------------------------------------------------------
REVOKE ALL ON FUNCTION mysql.getenv(text) FROM PUBLIC;

-- Keep the one-argument identity for clients and pre-upgrade SQL catalogs.
CREATE OR REPLACE FUNCTION mysql.set_system_names_variable(text) RETURNS void
    LANGUAGE C VOLATILE STRICT PARALLEL UNSAFE AS '$libdir/pg_mysql', 'mys_set_names';
CREATE FUNCTION mysql.set_system_names_variable(text, text) RETURNS void
    LANGUAGE C VOLATILE PARALLEL UNSAFE AS '$libdir/pg_mysql', 'mys_set_names';
CREATE FUNCTION mysql.set_system_charset_variable(text) RETURNS void
    LANGUAGE C VOLATILE STRICT PARALLEL UNSAFE AS '$libdir/pg_mysql', 'mys_set_charset';
