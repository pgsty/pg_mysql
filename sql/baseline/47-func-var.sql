-- Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
-- Portions Copyright (c) 2019-2026, Halo Tech Co.,Ltd.

SET LOCAL search_path = mysql, pg_catalog, public;

CREATE OR REPLACE FUNCTION mysql.set_system_variable(pg_catalog.text, pg_catalog.text, pg_catalog.bool)
RETURNS pg_catalog.bool
AS '$libdir/pg_mysql', 'setSystemVariable'
LANGUAGE C VOLATILE;

CREATE OR REPLACE FUNCTION mysql.set_system_session_variable(pg_catalog.text, pg_catalog.anycompatible)
RETURNS void
AS
$$
DECLARE
    system_var_name pg_catalog.text;
    system_var_value pg_catalog.text;
    is_session_sys_var pg_catalog.bool;
    set_ret pg_catalog.bool;
BEGIN
    system_var_name := $1;
    system_var_value := $2::text;
    is_session_sys_var := true;
    set_ret := mysql.set_system_variable(system_var_name, system_var_value, is_session_sys_var);
    if set_ret = true then
        -- do nothing;
    else
        raise exception 'Unknown system variable ''%''', system_var_name;
    end if;
END
$$
VOLATILE LANGUAGE 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.set_system_global_variable(pg_catalog.text, pg_catalog.anycompatible)
RETURNS void
AS
$$
DECLARE
    system_var_name pg_catalog.text;
    system_var_value pg_catalog.text;
    is_session_sys_var pg_catalog.bool;
    set_ret pg_catalog.bool;
BEGIN
    system_var_name := $1;
    system_var_value := $2::text;
    is_session_sys_var := false;
    set_ret := mysql.set_system_variable(system_var_name, system_var_value, is_session_sys_var);
    if set_ret = true then
        -- do nothing;
    else
        raise exception 'Unknown system variable ''%''', system_var_name;
    end if;
END
$$
VOLATILE LANGUAGE 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.get_system_variable(pg_catalog.text, pg_catalog.bool)
RETURNS pg_catalog.text
AS '$libdir/pg_mysql', 'getSystemVariable'
LANGUAGE C STRICT STABLE;

CREATE OR REPLACE FUNCTION mysql.get_system_session_variable(pg_catalog.text)
RETURNS text
AS
$$
DECLARE
    get_ret pg_catalog.text;
    system_var_name pg_catalog.text;
    is_session_sys_var pg_catalog.bool;
BEGIN
    system_var_name := $1;
    is_session_sys_var := true;

    get_ret := mysql.get_system_variable(system_var_name, is_session_sys_var);
    return get_ret;
END
$$
STABLE LANGUAGE 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.get_system_global_variable(pg_catalog.text)
RETURNS text
AS
$$
DECLARE
    get_ret pg_catalog.text;
    system_var_name pg_catalog.text;
    is_session_sys_var pg_catalog.bool;
BEGIN
    system_var_name := $1;
    is_session_sys_var := false;

    get_ret := mysql.get_system_variable(system_var_name, is_session_sys_var);
    return get_ret;
END
$$
STABLE LANGUAGE 'plpgsql';

-- issue10
CREATE OR REPLACE FUNCTION mysql.getenv(text)
RETURNS pg_catalog.text
AS '$libdir/pg_mysql', 'getENV'
LANGUAGE C;

-- Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
-- Portions Copyright (c) 2019-2026, Halo Tech Co.,Ltd.
-- Missing-parent/deferred foreign keys can be UNIONed into each public view.
CREATE OR REPLACE FUNCTION mysql.show_system_variable(pg_catalog.text, pg_catalog.bool)
RETURNS pg_catalog.text AS '$libdir/pg_mysql', 'mys_show_system_variable'
LANGUAGE C STABLE STRICT PARALLEL RESTRICTED;

-- ---------------------------------------------------------------------------
-- mysql.getenv() (pg_mysql 1.4, openHalo issue 10) is only needed while the
-- extension script fills @@datadir; it would expose the server's environment
-- to every MySQL user.
-- ---------------------------------------------------------------------------
REVOKE ALL ON FUNCTION mysql.getenv(text) FROM PUBLIC;

-- Keep the one-argument identity for clients and pre-upgrade SQL catalogs.
CREATE OR REPLACE FUNCTION mysql.set_system_names_variable(text) RETURNS void
    AS '$libdir/pg_mysql','mys_set_names' LANGUAGE C VOLATILE STRICT PARALLEL UNSAFE;
CREATE FUNCTION mysql.set_system_names_variable(text,text) RETURNS void
    AS '$libdir/pg_mysql','mys_set_names' LANGUAGE C VOLATILE PARALLEL UNSAFE;
CREATE FUNCTION mysql.set_system_charset_variable(text) RETURNS void
    AS '$libdir/pg_mysql','mys_set_charset' LANGUAGE C VOLATILE STRICT PARALLEL UNSAFE;
