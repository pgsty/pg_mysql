CREATE OR REPLACE FUNCTION mysql.length(text)
RETURNS integer
AS 'textoctetlen'
LANGUAGE internal
STRICT
IMMUTABLE
PARALLEL SAFE;

CREATE OR REPLACE FUNCTION mysql.length(in num char)
RETURNS integer
AS
$$
DECLARE
    ret integer;
BEGIN
    ret = (select mysql.length(num::text));

    return ret;
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.length(in num int)
RETURNS integer
AS
$$
DECLARE
    ret integer;
BEGIN
    ret = (select mysql.length(num::text));

    return ret;
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.length(in num mysql.smallint)
RETURNS integer
AS
$$
DECLARE
    ret integer;
BEGIN
    ret = (select mysql.length(num::text));

    return ret;
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.length(in num bigint)
RETURNS integer
AS
$$
DECLARE
    ret integer;
BEGIN
    ret = (select mysql.length(num::text));

    return ret;
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.length(in num numeric)
RETURNS integer
AS
$$
DECLARE
    ret integer;
BEGIN
    ret = (select mysql.length(num::text));

    return ret;
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.substring(text, int)
RETURNS text
AS '$libdir/pg_mysql', 'text_substr_no_len'
LANGUAGE C
STRICT
IMMUTABLE
PARALLEL SAFE;

CREATE OR REPLACE FUNCTION mysql.substring(mysql.smallint, int)
RETURNS text
AS
$$
BEGIN
    return mysql.substring($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.substring(int, int)
RETURNS text
AS
$$
BEGIN
    return mysql.substring($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.substring(bigint, int)
RETURNS text
AS
$$
BEGIN
    return mysql.substring($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.substring(date, int)
RETURNS text
AS
$$
BEGIN
    return mysql.substring($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.substring(time, int)
RETURNS text
AS
$$
BEGIN
    return mysql.substring($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.substring(timestamp, int)
RETURNS text
AS
$$
BEGIN
    return mysql.substring($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.substring(timestamptz, int)
RETURNS text
AS
$$
BEGIN
    return mysql.substring($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.substring(text, int, int)
RETURNS text
AS '$libdir/pg_mysql', 'text_substr'
LANGUAGE C
STRICT
IMMUTABLE
PARALLEL SAFE;

CREATE OR REPLACE FUNCTION mysql.substring(mysql.smallint, int, int)
RETURNS text
AS
$$
BEGIN
    return mysql.substring($1::text, $2, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.substring(int, int, int)
RETURNS text
AS
$$
BEGIN
    return mysql.substring($1::text, $2, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.substring(bigint, int, int)
RETURNS text
AS
$$
BEGIN
    return mysql.substring($1::text, $2, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.substring(date, int, int)
RETURNS text
AS
$$
BEGIN
    return mysql.substring($1::text, $2, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.substring(time, int, int)
RETURNS text
AS
$$
BEGIN
    return mysql.substring($1::text, $2, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.substring(timestamp, int, int)
RETURNS text
AS
$$
BEGIN
    return mysql.substring($1::text, $2, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.substring(timestamptz, int, int)
RETURNS text
AS
$$
BEGIN
    return mysql.substring($1::text, $2, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.text_locate2(text, text)
RETURNS integer
AS '$libdir/pg_mysql', 'text_locate2'
LANGUAGE C
STRICT
IMMUTABLE
PARALLEL SAFE;

CREATE OR REPLACE FUNCTION mysql.locate(text, text)
RETURNS integer
AS
$$
BEGIN
    return mysql.text_locate2($1, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.locate(numeric, text)
RETURNS integer
AS
$$
BEGIN
    return mysql.text_locate2($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.locate(text, numeric)
RETURNS integer
AS
$$
BEGIN
    return mysql.text_locate2($1, $2::text);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.locate(numeric, numeric)
RETURNS integer
AS
$$
BEGIN
    return mysql.text_locate2($1::text, $2::text);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.locate(text, time)
RETURNS integer
AS
$$
BEGIN
    return mysql.text_locate2($1, $2::text);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.locate(numeric, time)
RETURNS integer
AS
$$
BEGIN
    return mysql.text_locate2($1::text, $2::text);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.locate(text, timestamp)
RETURNS integer
AS
$$
BEGIN
    return mysql.text_locate2($1, $2::text);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.locate(numeric, timestamp)
RETURNS integer
AS
$$
BEGIN
    return mysql.text_locate2($1::text, $2::text);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.locate(text, timestamptz)
RETURNS integer
AS
$$
BEGIN
    return mysql.text_locate2($1, $2::text);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.locate(numeric, timestamptz)
RETURNS integer
AS
$$
BEGIN
    return mysql.text_locate2($1::text, $2::text);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.text_locate3(text, text, bigint)
RETURNS integer
AS '$libdir/pg_mysql', 'text_locate3'
LANGUAGE C
IMMUTABLE
PARALLEL SAFE;

CREATE OR REPLACE FUNCTION mysql.locate(text, text, integer)
RETURNS integer
AS
$$
BEGIN
    return mysql.text_locate3($1, $2, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.locate(numeric, text, integer)
RETURNS integer
AS
$$
BEGIN
    return mysql.text_locate3($1::text, $2, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.locate(text, numeric, integer)
RETURNS integer
AS
$$
BEGIN
    return mysql.text_locate3($1, $2::text, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.locate(numeric, numeric, integer)
RETURNS integer
AS
$$
BEGIN
    return mysql.text_locate3($1::text, $2::text, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.locate(text, time, integer)
RETURNS integer
AS
$$
BEGIN
    return mysql.text_locate3($1, $2::text, $3);
END
$$
IMMUTABLE STRICT LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.locate(numeric, time, integer)
RETURNS integer
AS
$$
BEGIN
    return mysql.text_locate3($1::text, $2::text, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.locate(text, timestamp, integer)
RETURNS integer
AS
$$
BEGIN
    return mysql.text_locate3($1, $2::text, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.locate(numeric, timestamp, integer)
RETURNS integer
AS
$$
BEGIN
    return mysql.text_locate3($1::text, $2::text, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.locate(text, timestamptz, integer)
RETURNS integer
AS
$$
BEGIN
    return mysql.text_locate3($1, $2::text, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.locate(numeric, timestamptz, integer)
RETURNS integer
AS
$$
BEGIN
    return mysql.text_locate3($1::text, $2::text, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.left(text, int)
RETURNS text
AS '$libdir/pg_mysql', 'text_left'
LANGUAGE C
STRICT
IMMUTABLE
PARALLEL SAFE;

CREATE OR REPLACE FUNCTION mysql.left(mysql.smallint, int)
RETURNS text
AS
$$
BEGIN
    return mysql.left($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.left(int, int)
RETURNS text
AS
$$
BEGIN
    return mysql.left($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.left(bigint, int)
RETURNS text
AS
$$
BEGIN
    return mysql.left($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.left(date, int)
RETURNS text
AS
$$
BEGIN
    return mysql.left($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.left(time, int)
RETURNS text
AS
$$
BEGIN
    return mysql.left($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.left(timestamp, int)
RETURNS text
AS
$$
BEGIN
    return mysql.left($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.left(timestamptz, int)
RETURNS text
AS
$$
BEGIN
    return mysql.left($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.right(text, integer)
RETURNS text
AS '$libdir/pg_mysql', 'text_right'
LANGUAGE C
STRICT
IMMUTABLE
PARALLEL SAFE;

CREATE OR REPLACE FUNCTION mysql.right(mysql.smallint, integer)
RETURNS text
AS
$$
BEGIN
    return mysql.right($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.right(integer, integer)
RETURNS text
AS
$$
BEGIN
    return mysql.right($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.right(bigint, integer)
RETURNS text
AS
$$
BEGIN
    return mysql.right($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.right(numeric, integer)
RETURNS text
AS
$$
BEGIN
    return mysql.right($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.right(time, integer)
RETURNS text
AS
$$
BEGIN
    return mysql.right($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.right(date, integer)
RETURNS text
AS
$$
BEGIN
    return mysql.right($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.right(timestamp, integer)
RETURNS text
AS
$$
BEGIN
    return mysql.right($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.right(timestamptz, integer)
RETURNS text
AS
$$
BEGIN
    return mysql.right($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.concat(VARIADIC pg_catalog.any)
RETURNS text
AS '$libdir/pg_mysql', 'text_concat'
LANGUAGE C
STABLE
PARALLEL SAFE;

CREATE OR REPLACE FUNCTION mysql.lcase(text)
RETURNS text
AS
$$
BEGIN
    return pg_catalog.lower($1);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.lcase(mysql.smallint)
RETURNS text
AS
$$
BEGIN
    return pg_catalog.lower($1::text);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.lcase(integer)
RETURNS text
AS
$$
BEGIN
    return pg_catalog.lower($1::text);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.lcase(bigint)
RETURNS text
AS
$$
BEGIN
    return pg_catalog.lower($1::text);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.lcase(numeric)
RETURNS text
AS
$$
BEGIN
    return pg_catalog.lower($1::text);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.lcase(time)
RETURNS text
AS
$$
BEGIN
    return pg_catalog.lower($1::text);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.lcase(date)
RETURNS text
AS
$$
BEGIN
    return pg_catalog.lower($1::text);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.lcase(timestamp)
RETURNS text
AS
$$
BEGIN
    return pg_catalog.lower($1::text);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.lcase(timestamptz)
RETURNS text
AS
$$
BEGIN
    return pg_catalog.lower($1::text);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.ucase(text)
RETURNS text
AS
$$
BEGIN
    return pg_catalog.upper($1);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.ucase(mysql.smallint)
RETURNS text
AS
$$
BEGIN
    return pg_catalog.upper($1::text);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.ucase(integer)
RETURNS text
AS
$$
BEGIN
    return pg_catalog.upper($1::text);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.ucase(bigint)
RETURNS text
AS
$$
BEGIN
    return pg_catalog.upper($1::text);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.ucase(numeric)
RETURNS text
AS
$$
BEGIN
    return pg_catalog.upper($1::text);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.ucase(time)
RETURNS text
AS
$$
BEGIN
    return pg_catalog.upper($1::text);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.ucase(date)
RETURNS text
AS
$$
BEGIN
    return pg_catalog.upper($1::text);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.ucase(timestamp)
RETURNS text
AS
$$
BEGIN
    return pg_catalog.upper($1::text);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.ucase(timestamptz)
RETURNS text
AS
$$
BEGIN
    return pg_catalog.upper($1::text);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.array_to_string_for_mysql(anyarray, text)
RETURNS text
AS
$$
DECLARE
    ret text;
    x text;
    sep_count int;
    null_count int;
    array_index int;
BEGIN
    ret = '';
    sep_count = 0;
    null_count = 0;
    array_index = 0;

    if $1 is not null then
        foreach x in array $1
        loop
            if x is NULL then
                null_count = null_count + 1;
                --ret = ret || 'NULL';
            elsif length(x) = 0 then
                if 0 < sep_count then
                    ret = ret || $2;
                end if;
                sep_count = sep_count + 1;

                ret = ret || '';
            else
                if 0 < sep_count then
                    ret = ret || $2;
                end if;
                sep_count = sep_count + 1;

                ret = ret || x;
            end if;

            array_index = array_index + 1;
        end loop;

        if array_index <= null_count then
            ret = NULL;
        end if;
    else
        ret = NULL;
    end if;

    return ret;
end
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.strcmp(pg_catalog.text, pg_catalog.text)
RETURNS pg_catalog.int4
AS
$$
BEGIN
    if $1 = $2 then
        return 0;
    elsif $1 < $2 then
        return -1;
    else
        return 1;
    end if;
END
$$
strict language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.insert(text, int, int, text)
RETURNS text
AS
$$
DECLARE
    ret text;
    start_index int;
    len int;
BEGIN
    start_index = $2;
    len = $3;

    if 0 < start_index then
        if start_index <= length($1) then
            if len < 0 then
                len = length($1) + 1 - start_index;
            end if;

            ret = (select pg_catalog.overlay($1, $4, start_index, len));
        else
            ret = $1;
        end if;
    else
        ret = $1;
    end if;

    return ret;
END
$$
strict language 'plpgsql';

