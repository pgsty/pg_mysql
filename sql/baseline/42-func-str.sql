-- Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
-- Portions Copyright (c) 2019-2026, Halo Tech Co.,Ltd.

SET LOCAL search_path = mysql, pg_catalog, public;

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

CREATE OR REPLACE FUNCTION mysql.mid(str text, pos integer, len integer)
RETURNS text
AS
$$
select mysql.substring(str, pos, len)
$$
VOLATILE LANGUAGE SQL;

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

-- FIND_IN_SET uses the caller's collation, but unlike ordinary equality it
-- must not pad comma-separated items with spaces. Check both directions,
-- including the bigint overload (e.g. FIND_IN_SET(1, '1 ')).
CREATE OR REPLACE FUNCTION mysql.find_in_set(text,text) RETURNS integer
LANGUAGE sql IMMUTABLE STRICT PARALLEL SAFE AS $$
    SELECT coalesce(min(pos), 0)::integer
    FROM pg_catalog.unnest(pg_catalog.string_to_array($2, ',')) WITH ORDINALITY AS items(item,pos)
    WHERE item = $1
      AND pg_catalog.octet_length(item) - pg_catalog.octet_length(pg_catalog.rtrim(item, ' '))
        = pg_catalog.octet_length($1) - pg_catalog.octet_length(pg_catalog.rtrim($1, ' '))
$$;

CREATE OR REPLACE FUNCTION mysql.find_in_set(bigint,text) RETURNS integer
LANGUAGE sql IMMUTABLE STRICT PARALLEL SAFE AS $$
    SELECT mysql.find_in_set($1::text, $2)
$$;

CREATE OR REPLACE FUNCTION mysql.texteq(text, text)
returns pg_catalog.bool
AS '$libdir/pg_mysql', 'texteq_mys'
LANGUAGE C STRICT IMMUTABLE;

CREATE OR REPLACE FUNCTION mysql.text_instr(text, text)
RETURNS integer
AS '$libdir/pg_mysql', 'text_instr'
LANGUAGE C
STRICT
IMMUTABLE
PARALLEL SAFE;

CREATE OR REPLACE FUNCTION mysql.instr(text, text)
RETURNS integer
AS
$$
BEGIN
    return mysql.text_instr($1, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.instr(text, numeric)
RETURNS integer
AS
$$
BEGIN
    return mysql.text_instr($1, $2::text);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.instr(numeric, text)
RETURNS integer
AS
$$
BEGIN
    return mysql.text_instr($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.instr(numeric, numeric)
RETURNS integer
AS
$$
BEGIN
    return mysql.text_instr($1::text, $2::text);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.instr(time, text)
RETURNS integer
AS
$$
BEGIN
    return mysql.text_instr($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.instr(time, numeric)
RETURNS integer
AS
$$
BEGIN
    return mysql.text_instr($1::text, $2::text);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.instr(timestamp, text)
RETURNS integer
AS
$$
BEGIN
    return mysql.text_instr($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.instr(timestamp, numeric)
RETURNS integer
AS
$$
BEGIN
    return mysql.text_instr($1::text, $2::text);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.instr(timestamptz, text)
RETURNS integer
AS
$$
BEGIN
    return mysql.text_instr($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.instr(timestamptz, numeric)
RETURNS integer
AS
$$
BEGIN
    return mysql.text_instr($1::text, $2::text);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.check_set(text, text)
returns pg_catalog.bool
AS '$libdir/pg_mysql', 'check_set'
LANGUAGE C
STRICT
IMMUTABLE
PARALLEL SAFE;

CREATE OR REPLACE FUNCTION mysql.mid(text, int)
RETURNS text
AS
$$
BEGIN
    return mysql.substring($1, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.mid(mysql.smallint, int)
RETURNS text
AS
$$
BEGIN
    return mysql.mid($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.mid(int, int)
RETURNS text
AS
$$
BEGIN
    return mysql.mid($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.mid(bigint, int)
RETURNS text
AS
$$
BEGIN
    return mysql.mid($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.mid(date, int)
RETURNS text
AS
$$
BEGIN
    return mysql.mid($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.mid(time, int)
RETURNS text
AS
$$
BEGIN
    return mysql.mid($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.mid(timestamp, int)
RETURNS text
AS
$$
BEGIN
    return mysql.mid($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.mid(timestamptz, int)
RETURNS text
AS
$$
BEGIN
    return mysql.mid($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.mid(mysql.smallint, int, int)
RETURNS text
AS
$$
BEGIN
    return mysql.mid($1::text, $2, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.mid(int, int, int)
RETURNS text
AS
$$
BEGIN
    return mysql.mid($1::text, $2, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.mid(bigint, int, int)
RETURNS text
AS
$$
BEGIN
    return mysql.mid($1::text, $2, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.mid(date, int, int)
RETURNS text
AS
$$
BEGIN
    return mysql.mid($1::text, $2, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.mid(time, int, int)
RETURNS text
AS
$$
BEGIN
    return mysql.mid($1::text, $2, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.mid(timestamp, int, int)
RETURNS text
AS
$$
BEGIN
    return mysql.mid($1::text, $2, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.mid(timestamptz, int, int)
RETURNS text
AS
$$
BEGIN
    return mysql.mid($1::text, $2, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.substr(text, int)
RETURNS text
AS
$$
BEGIN
    return mysql.substring($1, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.substr(mysql.smallint, int)
RETURNS text
AS
$$
BEGIN
    return mysql.substr($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.substr(int, int)
RETURNS text
AS
$$
BEGIN
    return mysql.substr($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.substr(bigint, int)
RETURNS text
AS
$$
BEGIN
    return mysql.substr($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.substr(date, int)
RETURNS text
AS
$$
BEGIN
    return mysql.substr($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.substr(time, int)
RETURNS text
AS
$$
BEGIN
    return mysql.substr($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.substr(timestamp, int)
RETURNS text
AS
$$
BEGIN
    return mysql.substr($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.substr(timestamptz, int)
RETURNS text
AS
$$
BEGIN
    return mysql.substr($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.substr(text, int, int)
RETURNS text
AS
$$
BEGIN
    return mysql.substring($1, $2, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.substr(mysql.smallint, int, int)
RETURNS text
AS
$$
BEGIN
    return mysql.substr($1::text, $2, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.substr(int, int, int)
RETURNS text
AS
$$
BEGIN
    return mysql.substr($1::text, $2, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.substr(bigint, int, int)
RETURNS text
AS
$$
BEGIN
    return mysql.substr($1::text, $2, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.substr(date, int, int)
RETURNS text
AS
$$
BEGIN
    return mysql.substr($1::text, $2, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.substr(time, int, int)
RETURNS text
AS
$$
BEGIN
    return mysql.substr($1::text, $2, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.substr(timestamp, int, int)
RETURNS text
AS
$$
BEGIN
    return mysql.substr($1::text, $2, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.substr(timestamptz, int, int)
RETURNS text
AS
$$
BEGIN
    return mysql.substr($1::text, $2, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.lpad(text, int, text)
RETURNS text
AS
$$
BEGIN
    if ($1 is null) or ($2 is null) or ($3 is null) then
        return null;
    end if;

    if $2 = 0 then
        return '';
    elsif $2 < 0 then
        return null;
    end if;

    if pg_catalog.length($3) = 0 then
        if pg_catalog.length($1) < $2 then
            return null;
        end if;
    end if;

    return pg_catalog.lpad($1, $2, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.lpad(bigint, int, text)
RETURNS text
AS
$$
BEGIN
    if ($1 is null) or ($2 is null) or ($3 is null) then
        return null;
    end if;

    if $2 = 0 then
        return '';
    elsif $2 < 0 then
        return null;
    end if;

    if pg_catalog.length($3) = 0 then
        if pg_catalog.length($1::text) < $2 then
            return null;
        end if;
    end if;

    return pg_catalog.lpad($1::text, $2, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.rpad(text, int, text)
RETURNS text
AS
$$
BEGIN
    if ($1 is null) or ($2 is null) or ($3 is null) then
        return null;
    end if;

    if $2 = 0 then
        return '';
    elsif $2 < 0 then
        return null;
    end if;

    if pg_catalog.length($3) = 0 then
        if pg_catalog.length($1) < $2 then
            return null;
        end if;
    end if;

    return pg_catalog.rpad($1, $2, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.rpad(bigint, int, text)
RETURNS text
AS
$$
BEGIN
    if ($1 is null) or ($2 is null) or ($3 is null) then
        return null;
    end if;

    if $2 = 0 then
        return '';
    elsif $2 < 0 then
        return null;
    end if;

    if pg_catalog.length($3) = 0 then
        if pg_catalog.length($1::text) < $2 then
            return null;
        end if;
    end if;

    return pg_catalog.rpad($1::text, $2, $3);
END
$$
language 'plpgsql';

create function mysql.JSON_UNQUOTE(json)
returns text
as
$$
    select trim('"' FROM $1::text);
$$
language sql;

CREATE OR REPLACE FUNCTION mysql.concat_ws(text, VARIADIC pg_catalog.any)
RETURNS text
AS '$libdir/pg_mysql', 'text_concat_ws'
LANGUAGE C
STABLE
PARALLEL SAFE;

CREATE OR REPLACE FUNCTION mysql.substring_index(pg_catalog.text, pg_catalog.text, pg_catalog.int4)
RETURNS pg_catalog.text
AS '$libdir/pg_mysql', 'substringIndex'
LANGUAGE C STRICT IMMUTABLE;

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

create or replace function mysql.load_file(text)
returns text
AS
$$
BEGIN
    return pg_catalog.pg_read_file($1);
END;
$$
VOLATILE STRICT LANGUAGE plpgsql;
REVOKE ALL ON FUNCTION mysql.load_file(text) FROM PUBLIC;

CREATE OR REPLACE FUNCTION mysql.elt(VARIADIC pg_catalog.any)
RETURNS pg_catalog.text
AS '$libdir/pg_mysql', 'elt'
IMMUTABLE LANGUAGE C;

CREATE OR REPLACE FUNCTION mysql.space(pg_catalog.int4)
RETURNS text
LANGUAGE sql
IMMUTABLE STRICT PARALLEL SAFE
AS
$$
    SELECT CASE
        WHEN $1 <= 0 THEN ''::pg_catalog.text
        WHEN $1 > 67108864 THEN NULL::pg_catalog.text
        ELSE pg_catalog.repeat(' ', $1)
    END
$$;

CREATE OR REPLACE FUNCTION mysql.bin(pg_catalog.int8)
RETURNS pg_catalog.text
AS
$$
BEGIN
    return mysql.cast_bigint_to_varbit($1)::text;
END
$$
IMMUTABLE STRICT LANGUAGE PLPGSQL;

create or replace function mysql.format(pg_catalog.numeric, pg_catalog.int8)
RETURNS pg_catalog.text
AS
$$
DECLARE
    ret pg_catalog.text;
BEGIN
    ret := '';

    ret := (pg_catalog.round($1, $2::pg_catalog.int4))::pg_catalog.text;

    return ret;
END;
$$
IMMUTABLE STRICT LANGUAGE 'plpgsql';

create or replace function mysql.export_set(pg_catalog.int8, pg_catalog.text, pg_catalog.text, pg_catalog.text, pg_catalog.int8)
RETURNS pg_catalog.text
AS
$$
DECLARE
    ret pg_catalog.text;
    binStr pg_catalog.text;
    binStrLen pg_catalog.int4;
    tmp pg_catalog.text;
BEGIN
    ret := '';

    binStr := mysql.cast_bigint_to_varbit($1)::pg_catalog.text;
    binStr := pg_catalog.lpad(binStr, $5::pg_catalog.int4, '0');
    binStr := pg_catalog.reverse(binStr);
    binStrLen := pg_catalog.length(binStr);
    for ind in 1..binStrLen loop
        if (1 < ind) then
            ret := ret operator(pg_catalog.||) $4;
        end if;

        tmp := pg_catalog.substring(binStr, ind, 1);
        if (tmp = '1') then
            ret := ret operator(pg_catalog.||) $2;
        else
            ret := ret operator(pg_catalog.||) $3;
        end if;
    end loop;

    return ret;
END;
$$
IMMUTABLE STRICT LANGUAGE 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.make_set(pg_catalog.int8, VARIADIC pg_catalog.text[])
RETURNS pg_catalog.text
AS
$$
DECLARE
    ret pg_catalog.text;
    binStr pg_catalog.text;
    binStrLen pg_catalog.int4;
    setItemCount pg_catalog.int4;
    retItemCount pg_catalog.int4;
    tmp pg_catalog.text;
BEGIN
    ret := '';

    binStr := mysql.cast_bigint_to_varbit($1)::pg_catalog.text;
    binStr := pg_catalog.reverse(binStr);
    binStrLen := pg_catalog.length(binStr);
    setItemCount := array_length($2, 1);
    if (binStrLen < setItemCount) then
        retItemCount := binStrLen;
    else
        retItemCount := setItemCount;
    end if;
    for i in 1..retItemCount loop
        tmp := pg_catalog.substring(binStr, i, 1);
        if ((tmp = '1') and ($2[i] is not null)) then
            if (1 < i) then
                ret := ret operator(pg_catalog.||) ',';
            end if;
            ret := ret operator(pg_catalog.||) $2[i];
        end if;
    end loop;

    return ret;
END;
$$
IMMUTABLE STRICT LANGUAGE 'plpgsql';
