CREATE OR REPLACE FUNCTION mysql.field(t1 mysql.smallint, VARIADIC arr mysql.smallint[])
RETURNS int
AS
$$
DECLARE
    i int;
BEGIN
    for i in 1..array_length(arr, 1) loop
        if t1 = arr[i] then
            return i;
        end if;
    end loop;

    return 0;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.field(t1 int, VARIADIC arr int[])
RETURNS int
AS
$$
DECLARE
    i int;
BEGIN
    for i in 1..array_length(arr, 1) loop
        if t1 = arr[i] then
            return i;
        end if;
    end loop;

    return 0;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.field(t1 bigint, VARIADIC arr bigint[])
RETURNS int
AS
$$
DECLARE
    i int;
BEGIN
    for i in 1..array_length(arr, 1) loop
        if t1 = arr[i] then
            return i;
        end if;
    end loop;

    return 0;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.field(t1 char, VARIADIC arr char[])
RETURNS int
AS
$$
DECLARE
    i int;
BEGIN
    for i in 1..array_length(arr, 1) loop
        if t1 = arr[i] then
            return i;
        end if;
    end loop;

    return 0;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.field(t1 varchar, VARIADIC arr varchar[])
RETURNS int
AS
$$
DECLARE
    i int;
BEGIN
    for i in 1..array_length(arr, 1) loop
        if t1 = arr[i] then
            return i;
        end if;
    end loop;

    return 0;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.field(t1 text, VARIADIC arr text[])
RETURNS int
AS
$$
DECLARE
    i int;
BEGIN
    for i in 1..array_length(arr, 1) loop
        if t1 = arr[i] then
            return i;
        end if;
    end loop;

    return 0;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.field(t1 date, VARIADIC arr date[])
RETURNS int
AS
$$
DECLARE
    i int;
BEGIN
    for i in 1..array_length(arr, 1) loop
        if t1 = arr[i] then
            return i;
        end if;
    end loop;

    return 0;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.field(t1 time, VARIADIC arr time[])
RETURNS int
AS
$$
DECLARE
    i int;
BEGIN
    for i in 1..array_length(arr, 1) loop
        if t1 = arr[i] then
            return i;
        end if;
    end loop;

    return 0;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.field(t1 timestamp, VARIADIC arr timestamp[])
RETURNS int
AS
$$
DECLARE
    i int;
BEGIN
    for i in 1..array_length(arr, 1) loop
        if t1 = arr[i] then
            return i;
        end if;
    end loop;

    return 0;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.round(integer)
RETURNS integer
AS
$$
BEGIN
    if $1 is not null then
        return $1;
    else
        return null;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.round(integer, integer)
RETURNS integer
AS
$$
BEGIN
    if $1 is not null then
        return $1;
    else
        return null;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.round(numeric)
RETURNS integer
AS
$$
BEGIN
    if $1 is not null then
        return $1::integer;
    else
        return null;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.round(numeric, integer)
RETURNS numeric
AS
$$
BEGIN
    if ($1 is not null) and ($2 is not null) then
        return pg_catalog.round($1, $2);
    else
        return null;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.round(text)
RETURNS numeric
AS
$$
BEGIN
    if $1 is not null then
        return pg_catalog.round(mysql.convert_text_to_digit_text_for_mysql($1)::numeric);
    else
        return null;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.round(text, integer)
RETURNS numeric
AS
$$
BEGIN
    if ($1 is not null) and ($2 is not null) then

        if 0 < $2 then
            return pg_catalog.round(mysql.convert_text_to_digit_text_for_mysql($1)::numeric, $2);
        elsif $2 = 0 then
            return pg_catalog.round(mysql.convert_text_to_digit_text_for_mysql($1)::numeric);
        else
            return 0;
        end if;
    else
        return null;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.ceil_for_mysql(text)
RETURNS bigint
AS '$libdir/pg_mysql', 'ceil_for_mysql'
LANGUAGE C STRICT IMMUTABLE;

CREATE OR REPLACE FUNCTION mysql.floor_for_mysql(text)
RETURNS bigint
AS '$libdir/pg_mysql', 'floor_for_mysql'
LANGUAGE C STRICT IMMUTABLE;

CREATE OR REPLACE FUNCTION mysql.ceil(text)
RETURNS bigint
AS
$$
BEGIN
    if ($1 is not null) then
        raise notice 'mysql.ceil(text) [%]', $1;
        return mysql.ceil_for_mysql($1);
    else
        return null;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.ceiling(text)
RETURNS bigint
AS
$$
BEGIN
    if ($1 is not null) then
        raise notice 'mysql.ceiling(text) [%]', $1;
        return mysql.ceil_for_mysql($1);
    else
        return null;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.floor(text)
RETURNS bigint
AS
$$
BEGIN
    if ($1 is not null) then
        return mysql.floor_for_mysql($1);
    else
        return null;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.mod(mysql.smallint, mysql.smallint)
RETURNS mysql.smallint
AS
$$
BEGIN
    if ($1 is not null) and ($2 is not null) then
        if $2 != 0 then
            return pg_catalog.mod($1, $2);
        else
            return null;
        end if;
    else
        return null;
    end if;
END;
$$
LANGUAGE plpgsql IMMUTABLE STRICT;

CREATE OR REPLACE FUNCTION mysql.mod(integer, integer)
RETURNS integer
AS
$$
BEGIN
    if ($1 is not null) and ($2 is not null) then
        if $2 != 0 then
            return pg_catalog.mod($1, $2);
        else
            return null;
        end if;
    else
        return null;
    end if;
END;
$$
LANGUAGE plpgsql IMMUTABLE STRICT;

CREATE OR REPLACE FUNCTION mysql.mod(bigint, bigint)
RETURNS bigint
AS
$$
BEGIN
    if ($1 is not null) and ($2 is not null) then
        if $2 != 0 then
            return pg_catalog.mod($1, $2);
        else
            return null;
        end if;
    else
        return null;
    end if;
END;
$$
LANGUAGE plpgsql IMMUTABLE STRICT;

CREATE OR REPLACE FUNCTION mysql.mod(text, mysql.smallint)
RETURNS numeric
AS
$$
DECLARE
    tmp1 numeric;
BEGIN
    if ($1 is not null) and ($2 is not null) then
        if $2 != 0 then
            tmp1 = mysql.convert_text_to_float8($1);
            return pg_catalog.mod(tmp1, $2::numeric);
        else
            return null;
        end if;
    else
        return null;
    end if;
END;
$$
LANGUAGE plpgsql IMMUTABLE STRICT;

CREATE OR REPLACE FUNCTION mysql.mod(text, int)
RETURNS numeric
AS
$$
DECLARE
    tmp1 numeric;
BEGIN
    if ($1 is not null) and ($2 is not null) then
        if $2 != 0 then
            tmp1 = mysql.convert_text_to_float8($1);
            return pg_catalog.mod(tmp1, $2::numeric);
        else
            return null;
        end if;
    else
        return null;
    end if;
END;
$$
LANGUAGE PLPGSQL IMMUTABLE STRICT;

CREATE OR REPLACE FUNCTION mysql.mod(text, bigint)
RETURNS numeric
AS
$$
DECLARE
    tmp1 numeric;
BEGIN
    if ($1 is not null) and ($2 is not null) then
        if $2 != 0 then
            tmp1 = mysql.convert_text_to_float8($1);
            return pg_catalog.mod(tmp1, $2::numeric);
        else
            return null;
        end if;
    else
        return null;
    end if;
END;
$$
LANGUAGE plpgsql IMMUTABLE STRICT;

CREATE OR REPLACE FUNCTION mysql.mod(mysql.smallint, text)
RETURNS numeric
AS
$$
DECLARE
    tmp2 numeric;
BEGIN
    if ($1 is not null) and ($2 is not null) then
        tmp2 = mysql.convert_text_to_float8($2);
        if tmp2 != 0 then
            return pg_catalog.mod($1::numeric, tmp2);
        else
            return null;
        end if;
    else
        return null;
    end if;
END;
$$
LANGUAGE plpgsql IMMUTABLE STRICT;

CREATE OR REPLACE FUNCTION mysql.mod(int, text)
RETURNS numeric
AS
$$
DECLARE
    tmp2 numeric;
BEGIN
    if ($1 is not null) and ($2 is not null) then
        tmp2 = mysql.convert_text_to_float8($2);
        if tmp2 != 0 then
            return pg_catalog.mod($1::numeric, tmp2);
        else
            return null;
        end if;
    else
        return null;
    end if;
END;
$$
LANGUAGE plpgsql IMMUTABLE STRICT;

CREATE OR REPLACE FUNCTION mysql.mod(bigint, text)
RETURNS numeric
AS
$$
DECLARE
    tmp2 numeric;
BEGIN
    if ($1 is not null) and ($2 is not null) then
        tmp2 = mysql.convert_text_to_float8($2);
        if tmp2 != 0 then
            return pg_catalog.mod($1::numeric, tmp2);
        else
            return null;
        end if;
    else
        return null;
    end if;
END;
$$
LANGUAGE plpgsql IMMUTABLE STRICT;

CREATE OR REPLACE FUNCTION mysql.mod(text, numeric)
RETURNS numeric
AS
$$
DECLARE
    tmp1 numeric;
BEGIN
    if ($1 is not null) and ($2 is not null) then
        if $2 != 0 then
            tmp1 = mysql.convert_text_to_float8($1);
            return pg_catalog.mod(tmp1, $2);
        else
            return null;
        end if;
    else
        return null;
    end if;
END;
$$
LANGUAGE plpgsql IMMUTABLE STRICT;

CREATE OR REPLACE FUNCTION mysql.mod(numeric, text)
RETURNS numeric
AS
$$
DECLARE
    tmp2 numeric;
BEGIN
    if ($1 is not null) and ($2 is not null) then
        tmp2 = mysql.convert_text_to_float8($2);
        if tmp2 != 0 then
            return pg_catalog.mod($1, tmp2);
        else
            return null;
        end if;
    else
        return null;
    end if;
END;
$$
LANGUAGE plpgsql IMMUTABLE STRICT;

CREATE OR REPLACE FUNCTION mysql.mod(text, text)
RETURNS numeric
AS
$$
DECLARE
    tmp1 numeric;
    tmp2 numeric;
BEGIN
    if ($1 is not null) and ($2 is not null) then
        tmp1 = mysql.convert_text_to_float8($1);
        tmp2 = mysql.convert_text_to_float8($2);
        if tmp2 != 0 then
            return pg_catalog.mod(tmp1, tmp2);
        else
            return null;
        end if;
    else
        return null;
    end if;
END;
$$
LANGUAGE plpgsql IMMUTABLE STRICT;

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

