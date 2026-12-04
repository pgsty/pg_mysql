-- Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
-- Portions Copyright (c) 2019-2026, Halo Tech Co.,Ltd.

SET LOCAL search_path = mysql, pg_catalog, public;

CREATE OR REPLACE FUNCTION mysql.field(t1 mysql.smallint, VARIADIC arr mysql.smallint[])
    RETURNS int LANGUAGE plpgsql AS $$
DECLARE
    i int;
BEGIN
    FOR i IN 1..array_length(arr, 1) LOOP
        IF t1 = arr[i] THEN
            RETURN i;
        END IF;
    END LOOP;

    RETURN 0;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.field(t1 int, VARIADIC arr int[])
    RETURNS int LANGUAGE plpgsql AS $$
DECLARE
    i int;
BEGIN
    FOR i IN 1..array_length(arr, 1) LOOP
        IF t1 = arr[i] THEN
            RETURN i;
        END IF;
    END LOOP;

    RETURN 0;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.field(t1 bigint, VARIADIC arr bigint[])
    RETURNS int LANGUAGE plpgsql AS $$
DECLARE
    i int;
BEGIN
    FOR i IN 1..array_length(arr, 1) LOOP
        IF t1 = arr[i] THEN
            RETURN i;
        END IF;
    END LOOP;

    RETURN 0;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.field(t1 char, VARIADIC arr char[])
    RETURNS int LANGUAGE plpgsql AS $$
DECLARE
    i int;
BEGIN
    FOR i IN 1..array_length(arr, 1) LOOP
        IF t1 = arr[i] THEN
            RETURN i;
        END IF;
    END LOOP;

    RETURN 0;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.field(t1 varchar, VARIADIC arr varchar[])
    RETURNS int LANGUAGE plpgsql AS $$
DECLARE
    i int;
BEGIN
    FOR i IN 1..array_length(arr, 1) LOOP
        IF t1 = arr[i] THEN
            RETURN i;
        END IF;
    END LOOP;

    RETURN 0;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.field(t1 text, VARIADIC arr text[])
    RETURNS int LANGUAGE plpgsql AS $$
DECLARE
    i int;
BEGIN
    FOR i IN 1..array_length(arr, 1) LOOP
        IF t1 = arr[i] THEN
            RETURN i;
        END IF;
    END LOOP;

    RETURN 0;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.field(t1 date, VARIADIC arr date[])
    RETURNS int LANGUAGE plpgsql AS $$
DECLARE
    i int;
BEGIN
    FOR i IN 1..array_length(arr, 1) LOOP
        IF t1 = arr[i] THEN
            RETURN i;
        END IF;
    END LOOP;

    RETURN 0;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.field(t1 time, VARIADIC arr time[])
    RETURNS int LANGUAGE plpgsql AS $$
DECLARE
    i int;
BEGIN
    FOR i IN 1..array_length(arr, 1) LOOP
        IF t1 = arr[i] THEN
            RETURN i;
        END IF;
    END LOOP;

    RETURN 0;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.field(t1 timestamp, VARIADIC arr timestamp[])
    RETURNS int LANGUAGE plpgsql AS $$
DECLARE
    i int;
BEGIN
    FOR i IN 1..array_length(arr, 1) LOOP
        IF t1 = arr[i] THEN
            RETURN i;
        END IF;
    END LOOP;

    RETURN 0;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.mid(str text, pos integer, len integer)
    RETURNS text LANGUAGE sql VOLATILE AS $$
SELECT mysql.substring(str, pos, len)
$$;

CREATE OR REPLACE FUNCTION mysql.length(text) RETURNS integer
    LANGUAGE internal IMMUTABLE STRICT PARALLEL SAFE AS 'textoctetlen';

CREATE OR REPLACE FUNCTION mysql.length(IN num char) RETURNS integer LANGUAGE plpgsql AS $$
DECLARE
    ret integer;
BEGIN
    ret = (SELECT mysql.length(num::text));

    RETURN ret;
END
$$;

CREATE OR REPLACE FUNCTION mysql.length(IN num int) RETURNS integer LANGUAGE plpgsql AS $$
DECLARE
    ret integer;
BEGIN
    ret = (SELECT mysql.length(num::text));

    RETURN ret;
END
$$;

CREATE OR REPLACE FUNCTION mysql.length(IN num mysql.smallint)
    RETURNS integer LANGUAGE plpgsql AS $$
DECLARE
    ret integer;
BEGIN
    ret = (SELECT mysql.length(num::text));

    RETURN ret;
END
$$;

CREATE OR REPLACE FUNCTION mysql.length(IN num bigint) RETURNS integer LANGUAGE plpgsql AS $$
DECLARE
    ret integer;
BEGIN
    ret = (SELECT mysql.length(num::text));

    RETURN ret;
END
$$;

CREATE OR REPLACE FUNCTION mysql.length(IN num numeric) RETURNS integer LANGUAGE plpgsql AS $$
DECLARE
    ret integer;
BEGIN
    ret = (SELECT mysql.length(num::text));

    RETURN ret;
END
$$;

CREATE OR REPLACE FUNCTION mysql.substring(text, int) RETURNS text
    LANGUAGE C IMMUTABLE STRICT PARALLEL SAFE AS '$libdir/pg_mysql', 'text_substr_no_len';

CREATE OR REPLACE FUNCTION mysql.substring(mysql.smallint, int) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.substring($1::text, $2);
END
$$;

CREATE OR REPLACE FUNCTION mysql.substring(int, int) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.substring($1::text, $2);
END
$$;

CREATE OR REPLACE FUNCTION mysql.substring(bigint, int) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.substring($1::text, $2);
END
$$;

CREATE OR REPLACE FUNCTION mysql.substring(date, int) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.substring($1::text, $2);
END
$$;

CREATE OR REPLACE FUNCTION mysql.substring(time, int) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.substring($1::text, $2);
END
$$;

CREATE OR REPLACE FUNCTION mysql.substring(timestamp, int) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.substring($1::text, $2);
END
$$;

CREATE OR REPLACE FUNCTION mysql.substring(timestamptz, int) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.substring($1::text, $2);
END
$$;

CREATE OR REPLACE FUNCTION mysql.substring(text, int, int) RETURNS text
    LANGUAGE C IMMUTABLE STRICT PARALLEL SAFE AS '$libdir/pg_mysql', 'text_substr';

CREATE OR REPLACE FUNCTION mysql.substring(mysql.smallint, int, int)
    RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.substring($1::text, $2, $3);
END
$$;

CREATE OR REPLACE FUNCTION mysql.substring(int, int, int) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.substring($1::text, $2, $3);
END
$$;

CREATE OR REPLACE FUNCTION mysql.substring(bigint, int, int) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.substring($1::text, $2, $3);
END
$$;

CREATE OR REPLACE FUNCTION mysql.substring(date, int, int) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.substring($1::text, $2, $3);
END
$$;

CREATE OR REPLACE FUNCTION mysql.substring(time, int, int) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.substring($1::text, $2, $3);
END
$$;

CREATE OR REPLACE FUNCTION mysql.substring(timestamp, int, int) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.substring($1::text, $2, $3);
END
$$;

CREATE OR REPLACE FUNCTION mysql.substring(timestamptz, int, int)
    RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.substring($1::text, $2, $3);
END
$$;

CREATE OR REPLACE FUNCTION mysql.text_locate2(text, text) RETURNS integer
    LANGUAGE C IMMUTABLE STRICT PARALLEL SAFE AS '$libdir/pg_mysql', 'text_locate2';

CREATE OR REPLACE FUNCTION mysql.locate(text, text) RETURNS integer LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.text_locate2($1, $2);
END
$$;

CREATE OR REPLACE FUNCTION mysql.locate(numeric, text) RETURNS integer LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.text_locate2($1::text, $2);
END
$$;

CREATE OR REPLACE FUNCTION mysql.locate(text, numeric) RETURNS integer LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.text_locate2($1, $2::text);
END
$$;

CREATE OR REPLACE FUNCTION mysql.locate(numeric, numeric) RETURNS integer LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.text_locate2($1::text, $2::text);
END
$$;

CREATE OR REPLACE FUNCTION mysql.locate(text, time) RETURNS integer LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.text_locate2($1, $2::text);
END
$$;

CREATE OR REPLACE FUNCTION mysql.locate(numeric, time) RETURNS integer LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.text_locate2($1::text, $2::text);
END
$$;

CREATE OR REPLACE FUNCTION mysql.locate(text, timestamp) RETURNS integer LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.text_locate2($1, $2::text);
END
$$;

CREATE OR REPLACE FUNCTION mysql.locate(numeric, timestamp) RETURNS integer LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.text_locate2($1::text, $2::text);
END
$$;

CREATE OR REPLACE FUNCTION mysql.locate(text, timestamptz) RETURNS integer LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.text_locate2($1, $2::text);
END
$$;

CREATE OR REPLACE FUNCTION mysql.locate(numeric, timestamptz) RETURNS integer LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.text_locate2($1::text, $2::text);
END
$$;

CREATE OR REPLACE FUNCTION mysql.text_locate3(text, text, bigint) RETURNS integer
    LANGUAGE C IMMUTABLE PARALLEL SAFE AS '$libdir/pg_mysql', 'text_locate3';

CREATE OR REPLACE FUNCTION mysql.locate(text, text, integer) RETURNS integer LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.text_locate3($1, $2, $3);
END
$$;

CREATE OR REPLACE FUNCTION mysql.locate(numeric, text, integer)
    RETURNS integer LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.text_locate3($1::text, $2, $3);
END
$$;

CREATE OR REPLACE FUNCTION mysql.locate(text, numeric, integer)
    RETURNS integer LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.text_locate3($1, $2::text, $3);
END
$$;

CREATE OR REPLACE FUNCTION mysql.locate(numeric, numeric, integer)
    RETURNS integer LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.text_locate3($1::text, $2::text, $3);
END
$$;

CREATE OR REPLACE FUNCTION mysql.locate(text, time, integer)
    RETURNS integer LANGUAGE plpgsql IMMUTABLE STRICT AS $$
BEGIN
    RETURN mysql.text_locate3($1, $2::text, $3);
END
$$;

CREATE OR REPLACE FUNCTION mysql.locate(numeric, time, integer)
    RETURNS integer LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.text_locate3($1::text, $2::text, $3);
END
$$;

CREATE OR REPLACE FUNCTION mysql.locate(text, timestamp, integer)
    RETURNS integer LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.text_locate3($1, $2::text, $3);
END
$$;

CREATE OR REPLACE FUNCTION mysql.locate(numeric, timestamp, integer)
    RETURNS integer LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.text_locate3($1::text, $2::text, $3);
END
$$;

CREATE OR REPLACE FUNCTION mysql.locate(text, timestamptz, integer)
    RETURNS integer LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.text_locate3($1, $2::text, $3);
END
$$;

CREATE OR REPLACE FUNCTION mysql.locate(numeric, timestamptz, integer)
    RETURNS integer LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.text_locate3($1::text, $2::text, $3);
END
$$;

CREATE OR REPLACE FUNCTION mysql.left(text, int) RETURNS text
    LANGUAGE C IMMUTABLE STRICT PARALLEL SAFE AS '$libdir/pg_mysql', 'text_left';

CREATE OR REPLACE FUNCTION mysql.left(mysql.smallint, int) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.left($1::text, $2);
END
$$;

CREATE OR REPLACE FUNCTION mysql.left(int, int) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.left($1::text, $2);
END
$$;

CREATE OR REPLACE FUNCTION mysql.left(bigint, int) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.left($1::text, $2);
END
$$;

CREATE OR REPLACE FUNCTION mysql.left(date, int) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.left($1::text, $2);
END
$$;

CREATE OR REPLACE FUNCTION mysql.left(time, int) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.left($1::text, $2);
END
$$;

CREATE OR REPLACE FUNCTION mysql.left(timestamp, int) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.left($1::text, $2);
END
$$;

CREATE OR REPLACE FUNCTION mysql.left(timestamptz, int) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.left($1::text, $2);
END
$$;

CREATE OR REPLACE FUNCTION mysql.right(text, integer) RETURNS text
    LANGUAGE C IMMUTABLE STRICT PARALLEL SAFE AS '$libdir/pg_mysql', 'text_right';

CREATE OR REPLACE FUNCTION mysql.right(mysql.smallint, integer) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.right($1::text, $2);
END
$$;

CREATE OR REPLACE FUNCTION mysql.right(integer, integer) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.right($1::text, $2);
END
$$;

CREATE OR REPLACE FUNCTION mysql.right(bigint, integer) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.right($1::text, $2);
END
$$;

CREATE OR REPLACE FUNCTION mysql.right(numeric, integer) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.right($1::text, $2);
END
$$;

CREATE OR REPLACE FUNCTION mysql.right(time, integer) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.right($1::text, $2);
END
$$;

CREATE OR REPLACE FUNCTION mysql.right(date, integer) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.right($1::text, $2);
END
$$;

CREATE OR REPLACE FUNCTION mysql.right(timestamp, integer) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.right($1::text, $2);
END
$$;

CREATE OR REPLACE FUNCTION mysql.right(timestamptz, integer) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.right($1::text, $2);
END
$$;

CREATE OR REPLACE FUNCTION mysql.concat(VARIADIC pg_catalog.any) RETURNS text
    LANGUAGE C STABLE PARALLEL SAFE AS '$libdir/pg_mysql', 'text_concat';

CREATE OR REPLACE FUNCTION mysql.lcase(text) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN pg_catalog.lower($1);
END
$$;

CREATE OR REPLACE FUNCTION mysql.lcase(mysql.smallint) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN pg_catalog.lower($1::text);
END
$$;

CREATE OR REPLACE FUNCTION mysql.lcase(integer) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN pg_catalog.lower($1::text);
END
$$;

CREATE OR REPLACE FUNCTION mysql.lcase(bigint) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN pg_catalog.lower($1::text);
END
$$;

CREATE OR REPLACE FUNCTION mysql.lcase(numeric) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN pg_catalog.lower($1::text);
END
$$;

CREATE OR REPLACE FUNCTION mysql.lcase(time) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN pg_catalog.lower($1::text);
END
$$;

CREATE OR REPLACE FUNCTION mysql.lcase(date) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN pg_catalog.lower($1::text);
END
$$;

CREATE OR REPLACE FUNCTION mysql.lcase(timestamp) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN pg_catalog.lower($1::text);
END
$$;

CREATE OR REPLACE FUNCTION mysql.lcase(timestamptz) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN pg_catalog.lower($1::text);
END
$$;

CREATE OR REPLACE FUNCTION mysql.ucase(text) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN pg_catalog.upper($1);
END
$$;

CREATE OR REPLACE FUNCTION mysql.ucase(mysql.smallint) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN pg_catalog.upper($1::text);
END
$$;

CREATE OR REPLACE FUNCTION mysql.ucase(integer) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN pg_catalog.upper($1::text);
END
$$;

CREATE OR REPLACE FUNCTION mysql.ucase(bigint) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN pg_catalog.upper($1::text);
END
$$;

CREATE OR REPLACE FUNCTION mysql.ucase(numeric) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN pg_catalog.upper($1::text);
END
$$;

CREATE OR REPLACE FUNCTION mysql.ucase(time) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN pg_catalog.upper($1::text);
END
$$;

CREATE OR REPLACE FUNCTION mysql.ucase(date) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN pg_catalog.upper($1::text);
END
$$;

CREATE OR REPLACE FUNCTION mysql.ucase(timestamp) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN pg_catalog.upper($1::text);
END
$$;

CREATE OR REPLACE FUNCTION mysql.ucase(timestamptz) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN pg_catalog.upper($1::text);
END
$$;

-- FIND_IN_SET uses the caller's collation, but unlike ordinary equality it
-- must not pad comma-separated items with spaces. Check both directions,
-- including the bigint overload (e.g. FIND_IN_SET(1, '1 ')).
CREATE OR REPLACE FUNCTION mysql.find_in_set(text, text) RETURNS integer
    LANGUAGE sql IMMUTABLE STRICT PARALLEL SAFE AS $$
    SELECT COALESCE(min(pos), 0)::integer
    FROM pg_catalog.unnest(pg_catalog.string_to_array($2, ',')) WITH ORDINALITY AS items(item,pos)
    WHERE item = $1
      AND pg_catalog.octet_length(item) - pg_catalog.octet_length(pg_catalog.rtrim(item, ' '))
        = pg_catalog.octet_length($1) - pg_catalog.octet_length(pg_catalog.rtrim($1, ' '))
$$;

CREATE OR REPLACE FUNCTION mysql.find_in_set(bigint, text) RETURNS integer
    LANGUAGE sql IMMUTABLE STRICT PARALLEL SAFE AS $$
    SELECT mysql.find_in_set($1::text, $2)
$$;

CREATE OR REPLACE FUNCTION mysql.texteq(text, text) RETURNS pg_catalog.bool
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'texteq_mys';

CREATE OR REPLACE FUNCTION mysql.text_instr(text, text) RETURNS integer
    LANGUAGE C IMMUTABLE STRICT PARALLEL SAFE AS '$libdir/pg_mysql', 'text_instr';

CREATE OR REPLACE FUNCTION mysql.instr(text, text) RETURNS integer LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.text_instr($1, $2);
END
$$;

CREATE OR REPLACE FUNCTION mysql.instr(text, numeric) RETURNS integer LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.text_instr($1, $2::text);
END
$$;

CREATE OR REPLACE FUNCTION mysql.instr(numeric, text) RETURNS integer LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.text_instr($1::text, $2);
END
$$;

CREATE OR REPLACE FUNCTION mysql.instr(numeric, numeric) RETURNS integer LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.text_instr($1::text, $2::text);
END
$$;

CREATE OR REPLACE FUNCTION mysql.instr(time, text) RETURNS integer LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.text_instr($1::text, $2);
END
$$;

CREATE OR REPLACE FUNCTION mysql.instr(time, numeric) RETURNS integer LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.text_instr($1::text, $2::text);
END
$$;

CREATE OR REPLACE FUNCTION mysql.instr(timestamp, text) RETURNS integer LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.text_instr($1::text, $2);
END
$$;

CREATE OR REPLACE FUNCTION mysql.instr(timestamp, numeric) RETURNS integer LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.text_instr($1::text, $2::text);
END
$$;

CREATE OR REPLACE FUNCTION mysql.instr(timestamptz, text) RETURNS integer LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.text_instr($1::text, $2);
END
$$;

CREATE OR REPLACE FUNCTION mysql.instr(timestamptz, numeric) RETURNS integer LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.text_instr($1::text, $2::text);
END
$$;

CREATE OR REPLACE FUNCTION mysql.check_set(text, text) RETURNS pg_catalog.bool
    LANGUAGE C IMMUTABLE STRICT PARALLEL SAFE AS '$libdir/pg_mysql', 'check_set';

CREATE OR REPLACE FUNCTION mysql.mid(text, int) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.substring($1, $2);
END
$$;

CREATE OR REPLACE FUNCTION mysql.mid(mysql.smallint, int) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.mid($1::text, $2);
END
$$;

CREATE OR REPLACE FUNCTION mysql.mid(int, int) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.mid($1::text, $2);
END
$$;

CREATE OR REPLACE FUNCTION mysql.mid(bigint, int) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.mid($1::text, $2);
END
$$;

CREATE OR REPLACE FUNCTION mysql.mid(date, int) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.mid($1::text, $2);
END
$$;

CREATE OR REPLACE FUNCTION mysql.mid(time, int) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.mid($1::text, $2);
END
$$;

CREATE OR REPLACE FUNCTION mysql.mid(timestamp, int) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.mid($1::text, $2);
END
$$;

CREATE OR REPLACE FUNCTION mysql.mid(timestamptz, int) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.mid($1::text, $2);
END
$$;

CREATE OR REPLACE FUNCTION mysql.mid(mysql.smallint, int, int) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.mid($1::text, $2, $3);
END
$$;

CREATE OR REPLACE FUNCTION mysql.mid(int, int, int) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.mid($1::text, $2, $3);
END
$$;

CREATE OR REPLACE FUNCTION mysql.mid(bigint, int, int) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.mid($1::text, $2, $3);
END
$$;

CREATE OR REPLACE FUNCTION mysql.mid(date, int, int) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.mid($1::text, $2, $3);
END
$$;

CREATE OR REPLACE FUNCTION mysql.mid(time, int, int) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.mid($1::text, $2, $3);
END
$$;

CREATE OR REPLACE FUNCTION mysql.mid(timestamp, int, int) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.mid($1::text, $2, $3);
END
$$;

CREATE OR REPLACE FUNCTION mysql.mid(timestamptz, int, int) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.mid($1::text, $2, $3);
END
$$;

CREATE OR REPLACE FUNCTION mysql.substr(text, int) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.substring($1, $2);
END
$$;

CREATE OR REPLACE FUNCTION mysql.substr(mysql.smallint, int) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.substr($1::text, $2);
END
$$;

CREATE OR REPLACE FUNCTION mysql.substr(int, int) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.substr($1::text, $2);
END
$$;

CREATE OR REPLACE FUNCTION mysql.substr(bigint, int) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.substr($1::text, $2);
END
$$;

CREATE OR REPLACE FUNCTION mysql.substr(date, int) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.substr($1::text, $2);
END
$$;

CREATE OR REPLACE FUNCTION mysql.substr(time, int) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.substr($1::text, $2);
END
$$;

CREATE OR REPLACE FUNCTION mysql.substr(timestamp, int) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.substr($1::text, $2);
END
$$;

CREATE OR REPLACE FUNCTION mysql.substr(timestamptz, int) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.substr($1::text, $2);
END
$$;

CREATE OR REPLACE FUNCTION mysql.substr(text, int, int) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.substring($1, $2, $3);
END
$$;

CREATE OR REPLACE FUNCTION mysql.substr(mysql.smallint, int, int)
    RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.substr($1::text, $2, $3);
END
$$;

CREATE OR REPLACE FUNCTION mysql.substr(int, int, int) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.substr($1::text, $2, $3);
END
$$;

CREATE OR REPLACE FUNCTION mysql.substr(bigint, int, int) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.substr($1::text, $2, $3);
END
$$;

CREATE OR REPLACE FUNCTION mysql.substr(date, int, int) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.substr($1::text, $2, $3);
END
$$;

CREATE OR REPLACE FUNCTION mysql.substr(time, int, int) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.substr($1::text, $2, $3);
END
$$;

CREATE OR REPLACE FUNCTION mysql.substr(timestamp, int, int) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.substr($1::text, $2, $3);
END
$$;

CREATE OR REPLACE FUNCTION mysql.substr(timestamptz, int, int) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.substr($1::text, $2, $3);
END
$$;

CREATE OR REPLACE FUNCTION mysql.lpad(text, int, text) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    IF ($1 IS NULL) OR ($2 IS NULL) OR ($3 IS NULL) THEN
        RETURN NULL;
    END IF;

    IF $2 = 0 THEN
        RETURN '';
    ELSIF $2 < 0 THEN
        RETURN NULL;
    END IF;

    IF pg_catalog.length($3) = 0 THEN
        IF pg_catalog.length($1) < $2 THEN
            RETURN NULL;
        END IF;
    END IF;

    RETURN pg_catalog.lpad($1, $2, $3);
END
$$;

CREATE OR REPLACE FUNCTION mysql.lpad(bigint, int, text) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    IF ($1 IS NULL) OR ($2 IS NULL) OR ($3 IS NULL) THEN
        RETURN NULL;
    END IF;

    IF $2 = 0 THEN
        RETURN '';
    ELSIF $2 < 0 THEN
        RETURN NULL;
    END IF;

    IF pg_catalog.length($3) = 0 THEN
        IF pg_catalog.length($1::text) < $2 THEN
            RETURN NULL;
        END IF;
    END IF;

    RETURN pg_catalog.lpad($1::text, $2, $3);
END
$$;

CREATE OR REPLACE FUNCTION mysql.rpad(text, int, text) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    IF ($1 IS NULL) OR ($2 IS NULL) OR ($3 IS NULL) THEN
        RETURN NULL;
    END IF;

    IF $2 = 0 THEN
        RETURN '';
    ELSIF $2 < 0 THEN
        RETURN NULL;
    END IF;

    IF pg_catalog.length($3) = 0 THEN
        IF pg_catalog.length($1) < $2 THEN
            RETURN NULL;
        END IF;
    END IF;

    RETURN pg_catalog.rpad($1, $2, $3);
END
$$;

CREATE OR REPLACE FUNCTION mysql.rpad(bigint, int, text) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    IF ($1 IS NULL) OR ($2 IS NULL) OR ($3 IS NULL) THEN
        RETURN NULL;
    END IF;

    IF $2 = 0 THEN
        RETURN '';
    ELSIF $2 < 0 THEN
        RETURN NULL;
    END IF;

    IF pg_catalog.length($3) = 0 THEN
        IF pg_catalog.length($1::text) < $2 THEN
            RETURN NULL;
        END IF;
    END IF;

    RETURN pg_catalog.rpad($1::text, $2, $3);
END
$$;

CREATE FUNCTION mysql.json_unquote(json) RETURNS text LANGUAGE sql AS $$
    SELECT TRIM('"' FROM $1::text);
$$;

CREATE OR REPLACE FUNCTION mysql.concat_ws(text, VARIADIC pg_catalog.any) RETURNS text
    LANGUAGE C STABLE PARALLEL SAFE AS '$libdir/pg_mysql', 'text_concat_ws';

CREATE OR REPLACE FUNCTION mysql.substring_index(pg_catalog.text, pg_catalog.text, pg_catalog.int4)
    RETURNS pg_catalog.text LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'substringIndex';

CREATE OR REPLACE FUNCTION mysql.strcmp(pg_catalog.text, pg_catalog.text)
    RETURNS pg_catalog.int4 LANGUAGE plpgsql STRICT AS $$
BEGIN
    IF $1 = $2 THEN
        RETURN 0;
    ELSIF $1 < $2 THEN
        RETURN -1;
    ELSE
        RETURN 1;
    END IF;
END
$$;

CREATE OR REPLACE FUNCTION mysql.insert(text, int, int, text)
    RETURNS text LANGUAGE plpgsql STRICT AS $$
DECLARE
ret text;
start_index int;
len int;
BEGIN
    start_index = $2;
    len = $3;

    IF 0 < start_index THEN
        IF start_index <= length($1) THEN
            IF len < 0 THEN
                len = length($1) + 1 - start_index;
            END IF;

            ret = (SELECT pg_catalog.overlay($1, $4, start_index, len));
        ELSE
            ret = $1;
        END IF;
    ELSE
        ret = $1;
    END IF;

    RETURN ret;
END
$$;

CREATE OR REPLACE FUNCTION mysql.load_file(text) RETURNS text LANGUAGE plpgsql VOLATILE STRICT AS $$
BEGIN
    RETURN pg_catalog.pg_read_file($1);
END;
$$;
REVOKE ALL ON FUNCTION mysql.load_file(text) FROM PUBLIC;

CREATE OR REPLACE FUNCTION mysql.elt(VARIADIC pg_catalog.any) RETURNS pg_catalog.text
    LANGUAGE C IMMUTABLE AS '$libdir/pg_mysql', 'elt';

CREATE OR REPLACE FUNCTION mysql.space(pg_catalog.int4)
    RETURNS text LANGUAGE sql IMMUTABLE STRICT PARALLEL SAFE AS $$
    SELECT CASE
        WHEN $1 <= 0 THEN ''::pg_catalog.text
        WHEN $1 > 67108864 THEN NULL::pg_catalog.text
        ELSE pg_catalog.repeat(' ', $1)
    END
$$;

CREATE OR REPLACE FUNCTION mysql.bin(pg_catalog.int8)
    RETURNS pg_catalog.text LANGUAGE plpgsql IMMUTABLE STRICT AS $$
BEGIN
    RETURN mysql.cast_bigint_to_varbit($1)::text;
END
$$;

CREATE OR REPLACE FUNCTION mysql.format(pg_catalog.numeric, pg_catalog.int8)
    RETURNS pg_catalog.text LANGUAGE plpgsql IMMUTABLE STRICT AS $$
DECLARE
    ret pg_catalog.text;
BEGIN
    ret := '';

    ret := (pg_catalog.round($1, $2::pg_catalog.int4))::pg_catalog.text;

    RETURN ret;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.export_set(pg_catalog.int8, pg_catalog.text, pg_catalog.text, pg_catalog.text, pg_catalog.int8)
    RETURNS pg_catalog.text LANGUAGE plpgsql IMMUTABLE STRICT AS $$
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
    FOR ind IN 1..binStrLen LOOP
        IF (1 < ind) THEN
            ret := ret OPERATOR(pg_catalog.||) $4;
        END IF;

        tmp := pg_catalog.substring(binStr, ind, 1);
        IF (tmp = '1') THEN
            ret := ret OPERATOR(pg_catalog.||) $2;
        ELSE
            ret := ret OPERATOR(pg_catalog.||) $3;
        END IF;
    END LOOP;

    RETURN ret;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.make_set(pg_catalog.int8, VARIADIC pg_catalog.text[])
    RETURNS pg_catalog.text LANGUAGE plpgsql IMMUTABLE STRICT AS $$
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
    IF (binStrLen < setItemCount) THEN
        retItemCount := binStrLen;
    ELSE
        retItemCount := setItemCount;
    END IF;
    FOR i IN 1..retItemCount LOOP
        tmp := pg_catalog.substring(binStr, i, 1);
        IF ((tmp = '1') AND ($2[i] IS NOT NULL)) THEN
            IF (1 < i) THEN
                ret := ret OPERATOR(pg_catalog.||) ',';
            END IF;
            ret := ret OPERATOR(pg_catalog.||) $2[i];
        END IF;
    END LOOP;

    RETURN ret;
END;
$$;

-- SHA1/SHA, SHA2, TO_BASE64/FROM_BASE64, INET_ATON/INET_NTOA, OCT.
-- Strings are hashed and encoded as their UTF-8 bytes.
CREATE OR REPLACE FUNCTION mysql.sha1(pg_catalog.bytea) RETURNS pg_catalog.text
    LANGUAGE C IMMUTABLE STRICT PARALLEL SAFE AS '$libdir/pg_mysql', 'mysSha1';
CREATE OR REPLACE FUNCTION mysql.sha1(pg_catalog.text) RETURNS pg_catalog.text
    LANGUAGE sql IMMUTABLE STRICT PARALLEL SAFE AS $$
    SELECT mysql.sha1(pg_catalog.convert_to($1, 'UTF8'))
$$;
CREATE OR REPLACE FUNCTION mysql.sha(pg_catalog.bytea) RETURNS pg_catalog.text
    LANGUAGE C IMMUTABLE STRICT PARALLEL SAFE AS '$libdir/pg_mysql', 'mysSha1';
CREATE OR REPLACE FUNCTION mysql.sha(pg_catalog.text) RETURNS pg_catalog.text
    LANGUAGE sql IMMUTABLE STRICT PARALLEL SAFE AS $$
    SELECT mysql.sha1(pg_catalog.convert_to($1, 'UTF8'))
$$;

-- Length 0 means 256; any other unsupported length yields NULL.
CREATE OR REPLACE FUNCTION mysql.sha2(pg_catalog.bytea, pg_catalog.int4) RETURNS pg_catalog.text
    LANGUAGE sql IMMUTABLE STRICT PARALLEL SAFE AS $$
    SELECT pg_catalog.encode(CASE $2
        WHEN 0 THEN pg_catalog.sha256($1)
        WHEN 224 THEN pg_catalog.sha224($1)
        WHEN 256 THEN pg_catalog.sha256($1)
        WHEN 384 THEN pg_catalog.sha384($1)
        WHEN 512 THEN pg_catalog.sha512($1)
    END, 'hex')
$$;
CREATE OR REPLACE FUNCTION mysql.sha2(pg_catalog.text, pg_catalog.int4) RETURNS pg_catalog.text
    LANGUAGE sql IMMUTABLE STRICT PARALLEL SAFE AS $$
    SELECT mysql.sha2(pg_catalog.convert_to($1, 'UTF8'), $2)
$$;

-- Exact numeric arguments are formatted as decimal text before hashing.
CREATE OR REPLACE FUNCTION mysql.sha1(pg_catalog.numeric) RETURNS pg_catalog.text
    LANGUAGE sql IMMUTABLE STRICT PARALLEL SAFE AS $$ SELECT mysql.sha1($1::pg_catalog.text) $$;
CREATE OR REPLACE FUNCTION mysql.sha(pg_catalog.numeric) RETURNS pg_catalog.text
    LANGUAGE sql IMMUTABLE STRICT PARALLEL SAFE AS $$ SELECT mysql.sha1($1::pg_catalog.text) $$;
CREATE OR REPLACE FUNCTION mysql.sha2(pg_catalog.numeric, pg_catalog.int4) RETURNS pg_catalog.text
    LANGUAGE sql IMMUTABLE STRICT PARALLEL SAFE AS $$ SELECT mysql.sha2($1::pg_catalog.text, $2) $$;

-- MySQL inserts a newline between 76-character lines, never after the last line.
CREATE OR REPLACE FUNCTION mysql.to_base64(pg_catalog.bytea) RETURNS pg_catalog.text
    LANGUAGE sql IMMUTABLE STRICT PARALLEL SAFE AS $$
    SELECT pg_catalog.rtrim(pg_catalog.encode($1, 'base64'), pg_catalog.chr(10))
$$;
CREATE OR REPLACE FUNCTION mysql.to_base64(pg_catalog.text) RETURNS pg_catalog.text
    LANGUAGE sql IMMUTABLE STRICT PARALLEL SAFE AS $$
    SELECT mysql.to_base64(pg_catalog.convert_to($1, 'UTF8'))
$$;
CREATE OR REPLACE FUNCTION mysql.to_base64(pg_catalog.numeric) RETURNS pg_catalog.text
    LANGUAGE sql IMMUTABLE STRICT PARALLEL SAFE AS $$ SELECT mysql.to_base64($1::pg_catalog.text) $$;
CREATE OR REPLACE FUNCTION mysql.from_base64(pg_catalog.text) RETURNS pg_catalog.bytea
    LANGUAGE plpgsql IMMUTABLE STRICT PARALLEL SAFE SET search_path = pg_catalog AS $$
DECLARE
    -- A padded quartet ends the whole input. PG decode also accepts more data.
    data text := translate($1, E' \t\n\r\f' || chr(11), '');
BEGIN
    IF data COLLATE "C" !~ '^[A-Za-z0-9+/]*={0,2}$' THEN
        RETURN NULL;
    END IF;
    RETURN decode(data, 'base64');
EXCEPTION WHEN data_exception THEN
    RETURN NULL;
END
$$;
-- Escape encoding preserves Base64 ASCII; non-ASCII bytes produce a rejected backslash.
CREATE OR REPLACE FUNCTION mysql.from_base64(pg_catalog.bytea) RETURNS pg_catalog.bytea
    LANGUAGE sql IMMUTABLE STRICT PARALLEL SAFE AS $$ SELECT mysql.from_base64(pg_catalog.encode($1, 'escape')) $$;
CREATE OR REPLACE FUNCTION mysql.from_base64(pg_catalog.numeric) RETURNS pg_catalog.bytea
    LANGUAGE sql IMMUTABLE STRICT PARALLEL SAFE AS $$ SELECT mysql.from_base64($1::pg_catalog.text) $$;

-- MySQL's parser, including its short forms: 127.1 is 127.0.0.1, 1.2.3 is 1.2.0.3.
CREATE OR REPLACE FUNCTION mysql.inet_aton(pg_catalog.text) RETURNS pg_catalog.int8
    LANGUAGE plpgsql IMMUTABLE STRICT PARALLEL SAFE SET search_path = pg_catalog AS $$
DECLARE
    result int8 := 0;
    part int8 := 0;
    dots int := 0;
    c text := '';
BEGIN
    FOR i IN 1 .. length($1) LOOP
        c := substr($1, i, 1);
        IF ascii(c) BETWEEN 48 AND 57 THEN
            part := part * 10 + (ascii(c) - 48);
            IF part > 255 THEN
                RETURN NULL;
            END IF;
        ELSIF c = '.' THEN
            dots := dots + 1;
            IF dots > 3 THEN
                RETURN NULL;
            END IF;
            result := result * 256 + part;
            part := 0;
        ELSE
            RETURN NULL;
        END IF;
    END LOOP;
    IF c = '' OR c = '.' THEN
        RETURN NULL;
    END IF;
    IF dots = 1 THEN
        result := result * 65536;
    ELSIF dots = 2 THEN
        result := result * 256;
    END IF;
    RETURN result * 256 + part;
END
$$;

CREATE OR REPLACE FUNCTION mysql.inet_ntoa(pg_catalog.int8) RETURNS pg_catalog.text
    LANGUAGE sql IMMUTABLE STRICT PARALLEL SAFE SET search_path = pg_catalog AS $$
    SELECT CASE WHEN $1 < 0 OR $1 > 4294967295 THEN NULL
        ELSE concat_ws('.', ($1 >> 24) & 255, ($1 >> 16) & 255, ($1 >> 8) & 255, $1 & 255) END
$$;

-- OCT reads decimal digits into unsigned 64 bits, including for negative inputs.
CREATE OR REPLACE FUNCTION mysql.oct(pg_catalog.text) RETURNS pg_catalog.text
    LANGUAGE C STABLE STRICT PARALLEL SAFE AS '$libdir/pg_mysql', 'mysOctText';
CREATE OR REPLACE FUNCTION mysql.oct(pg_catalog.numeric) RETURNS pg_catalog.text
    LANGUAGE sql STABLE STRICT PARALLEL SAFE AS $$ SELECT mysql.oct($1::pg_catalog.text) $$;
