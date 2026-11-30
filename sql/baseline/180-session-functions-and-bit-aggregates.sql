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

create function mysql.JSON_UNQUOTE(json)
returns text
as
$$
    select trim('"' FROM $1::text);
$$
language sql;

CREATE OR REPLACE FUNCTION mysql.isnull(val json)
RETURNS integer
LANGUAGE plpgsql
AS $function$
    DECLARE
    ret int;
BEGIN
    if coalesce(val::text) = val::text then
        ret := 0;
    else
        ret := 1;
    end if;

    return ret;
END;
$function$;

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

CREATE OR REPLACE FUNCTION mysql.unix_timestamp()
RETURNS bigint AS $$
    SELECT (EXTRACT(EPOCH FROM LOCALTIMESTAMP::timestamptz at time zone 'UTC'))::bigint
$$ VOLATILE LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.concat_ws(text, VARIADIC pg_catalog.any)
RETURNS text
AS '$libdir/pg_mysql', 'text_concat_ws'
LANGUAGE C
STABLE
PARALLEL SAFE;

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

CREATE OR REPLACE FUNCTION mysql.substring_index(pg_catalog.text, pg_catalog.text, pg_catalog.int4)
RETURNS pg_catalog.text
AS '$libdir/pg_mysql', 'substringIndex'
LANGUAGE C STRICT IMMUTABLE;

CREATE OR REPLACE FUNCTION mysql.bit_count(pg_catalog.text)
RETURNS pg_catalog.int4
AS
$$
BEGIN
    -- for bit_count(NULL)
    return null;
END
$$
VOLATILE STRICT LANGUAGE 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.bit_count(pg_catalog.int8)
RETURNS pg_catalog.int4
AS
$$
DECLARE
    num pg_catalog.int4;
BEGIN
    num = pg_catalog.bit_count($1::pg_catalog.bit(64));
    return num;
END
$$
VOLATILE STRICT LANGUAGE 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.bit_count(pg_catalog.bytea)
RETURNS pg_catalog.int4
AS
$$
BEGIN
    return mysql.bit_count($1::pg_catalog.int8);
END
$$
VOLATILE STRICT LANGUAGE 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.bit_or_varbit(pg_catalog.int8, pg_catalog.varbit)
RETURNS pg_catalog.int8
AS
$$
DECLARE
    tmp pg_catalog.int8;
BEGIN
    if $1 is not null then
        tmp = $1 | ($2::pg_catalog.int8);
    else
        tmp = $2::pg_catalog.int8;
    end if;
    return tmp;
END
$$
LANGUAGE 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.bit_or_varbit_final(pg_catalog.int8)
RETURNS pg_catalog.int8
AS
$$
BEGIN
    return $1;
END
$$
LANGUAGE 'plpgsql';

CREATE AGGREGATE mysql.bit_or(pg_catalog.varbit) (
    SFUNC=mysql.bit_or_varbit,
    STYPE=pg_catalog.int8,
    FINALFUNC=mysql.bit_or_varbit_final
);

CREATE OR REPLACE FUNCTION mysql.bit_and_varbit(pg_catalog.int8, pg_catalog.varbit)
RETURNS pg_catalog.int8
AS
$$
DECLARE
    tmp pg_catalog.int8;
BEGIN
    if $1 is not null then
        tmp = $1 & ($2::pg_catalog.int8);
    else
        tmp = $2::pg_catalog.int8;
    end if;
    return tmp;
END
$$
LANGUAGE 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.bit_and_varbit_final(pg_catalog.int8)
RETURNS pg_catalog.int8
AS
$$
BEGIN
    return $1;
END
$$
LANGUAGE 'plpgsql';

CREATE AGGREGATE mysql.bit_and(pg_catalog.varbit) (
    SFUNC=mysql.bit_and_varbit,
    STYPE=pg_catalog.int8,
    FINALFUNC=mysql.bit_and_varbit_final
);

CREATE OR REPLACE FUNCTION mysql.bit_xor_varbit(pg_catalog.int8, pg_catalog.varbit)
RETURNS pg_catalog.int8
AS
$$
DECLARE
    tmp pg_catalog.int8;
BEGIN
    if $1 is not null then
        tmp = $1 ^ ($2::pg_catalog.int8);
    else
        tmp = $2::pg_catalog.int8;
    end if;
    return tmp;
END
$$
LANGUAGE 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.bit_xor_varbit_final(pg_catalog.int8)
RETURNS pg_catalog.int8
AS
$$
BEGIN
    return $1;
END
$$
LANGUAGE 'plpgsql';

CREATE AGGREGATE mysql.bit_xor(pg_catalog.varbit) (
    SFUNC=mysql.bit_xor_varbit,
    STYPE=pg_catalog.int8,
    FINALFUNC=mysql.bit_xor_varbit_final
);

