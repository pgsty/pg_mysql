CREATE OR REPLACE FUNCTION mysql.text_add_text(text, text)
RETURNS bigint
AS
$$
DECLARE
    tmp1 bigint;
    tmp2 bigint;
BEGIN
    if (($1 = null) or ($2 = null)) then
        return null;
    end if;

    tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::bigint;
    tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::bigint;

    if ((tmp1 = null) or (tmp2 = null)) then
        return null;
    end if;

    return tmp1 + tmp2;
END;
$$
LANGUAGE plpgsql;
DROP OPERATOR IF EXISTS mysql.+(pg_catalog.text, pg_catalog.text);
CREATE OPERATOR mysql.+ (
    FUNCTION = mysql.text_add_text,
    LEFTARG = text,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.char_add_char(char, char)
RETURNS bigint
AS
$$
BEGIN
    return mysql.text_add_text($1::text, $2::text);
END;
$$
LANGUAGE plpgsql;
DROP OPERATOR IF EXISTS mysql.+(char, char);
CREATE OPERATOR mysql.+ (
    FUNCTION = mysql.char_add_char,
    LEFTARG = char,
    RIGHTARG = char
);

CREATE OR REPLACE FUNCTION mysql.varchar_add_varchar(varchar, varchar)
RETURNS bigint
AS
$$
BEGIN
    return mysql.text_add_text($1::text, $2::text);
END;
$$
LANGUAGE plpgsql;
DROP OPERATOR IF EXISTS mysql.+(varchar, varchar);
CREATE OPERATOR mysql.+ (
    FUNCTION = mysql.varchar_add_varchar,
    LEFTARG = varchar,
    RIGHTARG = varchar
);

CREATE OR REPLACE FUNCTION mysql.text_add_bigint(text, bigint)
RETURNS bigint
AS
$$
DECLARE
    tmp1 bigint;
BEGIN
    if (($1 = null) or ($2 = null)) then
        return null;
    end if;

    tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::bigint;
    if (tmp1 = null) then
        return null;
    end if;

    return tmp1 + $2;
END;
$$
LANGUAGE plpgsql;
DROP OPERATOR IF EXISTS mysql.+(text, bigint);
CREATE OPERATOR mysql.+ (
    FUNCTION = mysql.text_add_bigint,
    LEFTARG = text,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.char_add_bigint(char, bigint)
RETURNS bigint
AS
$$
BEGIN
    return mysql.text_add_bigint($1::text, $2);
END;
$$
LANGUAGE plpgsql;
DROP OPERATOR IF EXISTS mysql.+(char, bigint);
CREATE OPERATOR mysql.+ (
    FUNCTION = mysql.char_add_bigint,
    LEFTARG = char,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.varchar_add_bigint(varchar, bigint)
RETURNS bigint
AS
$$
BEGIN
    return mysql.text_add_bigint($1::text, $2);
END;
$$
LANGUAGE plpgsql;
DROP OPERATOR IF EXISTS mysql.+(varchar, bigint);
CREATE OPERATOR mysql.+ (
    FUNCTION = mysql.varchar_add_bigint,
    LEFTARG = varchar,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.bigint_add_text(bigint, text)
RETURNS bigint
AS
$$
DECLARE
    tmp2 bigint;
BEGIN
    if (($1 = null) or ($2 = null)) then
        return null;
    end if;

    tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::bigint;
    if (tmp2 = null) then
        return null;
    end if;

    return $1 + tmp2;
END;
$$
LANGUAGE plpgsql;
DROP OPERATOR IF EXISTS mysql.+(bigint, text);
CREATE OPERATOR mysql.+ (
    FUNCTION = mysql.bigint_add_text,
    LEFTARG = bigint,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.bigint_add_varchar(bigint, varchar)
RETURNS bigint
AS
$$
BEGIN
    return mysql.bigint_add_text($1, $2::text);
END;
$$
LANGUAGE plpgsql;
DROP OPERATOR IF EXISTS mysql.+(bigint, varchar);
CREATE OPERATOR mysql.+ (
    FUNCTION = mysql.bigint_add_varchar,
    LEFTARG = bigint,
    RIGHTARG = varchar
);

CREATE OR REPLACE FUNCTION mysql.bigint_add_char(bigint, char)
RETURNS bigint
AS
$$
BEGIN
    return mysql.bigint_add_text($1, $2::text);
END;
$$
LANGUAGE plpgsql;
DROP OPERATOR IF EXISTS mysql.+(bigint, char);
CREATE OPERATOR mysql.+ (
    FUNCTION = mysql.bigint_add_char,
    LEFTARG = bigint,
    RIGHTARG = char
);

CREATE OR REPLACE FUNCTION mysql.text_minus_text(text, text)
RETURNS bigint
AS
$$
DECLARE
    tmp1 bigint;
    tmp2 bigint;
BEGIN
    if (($1 = null) or ($2 = null)) then
        return null;
    end if;

    tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::bigint;
    tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::bigint;

    if ((tmp1 = null) or (tmp2 = null)) then
        return null;
    end if;

    return tmp1 - tmp2;
END;
$$
LANGUAGE plpgsql;
DROP OPERATOR IF EXISTS mysql.-(text, text);
CREATE OPERATOR mysql.- (
    FUNCTION = mysql.text_minus_text,
    LEFTARG = text,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.char_minus_char(char, char)
RETURNS bigint
AS
$$
BEGIN
    return mysql.text_minus_text($1::text, $2::text);
END;
$$
LANGUAGE plpgsql;
DROP OPERATOR IF EXISTS mysql.-(char, char);
CREATE OPERATOR mysql.- (
    FUNCTION = mysql.char_minus_char,
    LEFTARG = char,
    RIGHTARG = char
);

CREATE OR REPLACE FUNCTION mysql.varchar_minus_varchar(varchar, varchar)
RETURNS bigint
AS
$$
BEGIN
    return mysql.text_minus_text($1::text, $2::text);
END;
$$
LANGUAGE plpgsql;
DROP OPERATOR IF EXISTS mysql.-(varchar, varchar);
CREATE OPERATOR mysql.- (
    FUNCTION = mysql.varchar_minus_varchar,
    LEFTARG = varchar,
    RIGHTARG = varchar
);

CREATE OR REPLACE FUNCTION mysql.text_minus_bigint(text, bigint)
RETURNS bigint
AS
$$
DECLARE
    tmp1 bigint;
BEGIN
    if (($1 = null) or ($2 = null)) then
        return null;
    end if;

    tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::bigint;
    if (tmp1 = null) then
        return null;
    end if;

    return tmp1 - $2;
END;
$$
LANGUAGE plpgsql;
DROP OPERATOR IF EXISTS mysql.-(text, bigint);
CREATE OPERATOR mysql.- (
    FUNCTION = mysql.text_minus_bigint,
    LEFTARG = text,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.char_minus_bigint(char, bigint)
RETURNS bigint
AS
$$
BEGIN
    return mysql.text_minus_bigint($1::text, $2);
END;
$$
LANGUAGE plpgsql;
DROP OPERATOR IF EXISTS mysql.-(char, bigint);
CREATE OPERATOR mysql.- (
    FUNCTION = mysql.char_minus_bigint,
    LEFTARG = char,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.varchar_minus_bigint(varchar, bigint)
RETURNS bigint
AS
$$
BEGIN
    return mysql.text_minus_bigint($1::text, $2);
END;
$$
LANGUAGE plpgsql;
DROP OPERATOR IF EXISTS mysql.-(varchar, bigint);
CREATE OPERATOR mysql.- (
    FUNCTION = mysql.varchar_minus_bigint,
    LEFTARG = varchar,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.bigint_minus_text(bigint, text)
RETURNS bigint
AS
$$
DECLARE
    tmp2 bigint;
BEGIN
    if (($1 = null) or ($2 = null)) then
        return null;
    end if;

    tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::bigint;
    if (tmp2 = null) then
        return null;
    end if;

    return $1 - tmp2;
END;
$$
LANGUAGE plpgsql;
DROP OPERATOR IF EXISTS mysql.-(bigint, text);
CREATE OPERATOR mysql.- (
    FUNCTION = mysql.bigint_minus_text,
    LEFTARG = bigint,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.bigint_minus_varchar(bigint, varchar)
RETURNS bigint
AS
$$
BEGIN
    return mysql.bigint_minus_text($1, $2::text);
END;
$$
LANGUAGE plpgsql;
DROP OPERATOR IF EXISTS mysql.-(bigint, varchar);
CREATE OPERATOR mysql.- (
    FUNCTION = mysql.bigint_minus_varchar,
    LEFTARG = bigint,
    RIGHTARG = varchar
);

CREATE OR REPLACE FUNCTION mysql.bigint_minus_char(bigint, char)
RETURNS bigint
AS
$$
BEGIN
    return mysql.bigint_minus_text($1, $2::text);
END;
$$
LANGUAGE plpgsql;
DROP OPERATOR IF EXISTS mysql.-(bigint, char);
CREATE OPERATOR mysql.- (
    FUNCTION = mysql.bigint_minus_char,
    LEFTARG = bigint,
    RIGHTARG = char
);

CREATE OR REPLACE FUNCTION mysql.text_multi_text(text, text)
RETURNS bigint
AS
$$
DECLARE
    tmp1 bigint;
    tmp2 bigint;
BEGIN
    if (($1 = null) or ($2 = null)) then
        return null;
    end if;

    tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::bigint;
    tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::bigint;

    if ((tmp1 = null) or (tmp2 = null)) then
        return null;
    end if;

    return tmp1 * tmp2;
END;
$$
LANGUAGE plpgsql;
CREATE OPERATOR mysql.* (
    FUNCTION = mysql.text_multi_text,
    LEFTARG = text,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.char_multi_char(char, char)
RETURNS bigint
AS
$$
BEGIN
    return mysql.text_multi_text($1::text, $2::text);
END;
$$
LANGUAGE plpgsql;
CREATE OPERATOR mysql.* (
    FUNCTION = mysql.char_multi_char,
    LEFTARG = char,
    RIGHTARG = char
);

CREATE OR REPLACE FUNCTION mysql.varchar_multi_varchar(varchar, varchar)
RETURNS bigint
AS
$$
BEGIN
    return mysql.text_multi_text($1::text, $2::text);
END;
$$
LANGUAGE plpgsql;
CREATE OPERATOR mysql.* (
    FUNCTION = mysql.varchar_multi_varchar,
    LEFTARG = varchar,
    RIGHTARG = varchar
);

CREATE OR REPLACE FUNCTION mysql.text_multi_bigint(text, bigint)
RETURNS bigint
AS
$$
DECLARE
    tmp1 bigint;
BEGIN
    if (($1 = null) or ($2 = null)) then
        return null;
    end if;

    tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::bigint;
    if (tmp1 = null) then
        return null;
    end if;

    return tmp1 * $2;
END;
$$
LANGUAGE plpgsql;
CREATE OPERATOR mysql.* (
    FUNCTION = mysql.text_multi_bigint,
    LEFTARG = text,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.char_multi_bigint(char, bigint)
RETURNS bigint
AS
$$
BEGIN
    return mysql.text_multi_bigint($1::text, $2);
END;
$$
LANGUAGE plpgsql;
CREATE OPERATOR mysql.* (
    FUNCTION = mysql.char_multi_bigint,
    LEFTARG = char,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.varchar_multi_bigint(varchar, bigint)
RETURNS bigint
AS
$$
BEGIN
    return mysql.text_multi_bigint($1::text, $2);
END;
$$
LANGUAGE plpgsql;
CREATE OPERATOR mysql.* (
    FUNCTION = mysql.varchar_multi_bigint,
    LEFTARG = varchar,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.bigint_multi_text(bigint, text)
RETURNS bigint
AS
$$
DECLARE
    tmp2 bigint;
BEGIN
    if (($1 = null) or ($2 = null)) then
        return null;
    end if;

    tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::bigint;
    if (tmp2 = null) then
        return null;
    end if;

    return $1 * tmp2;
END;
$$
LANGUAGE plpgsql;
CREATE OPERATOR mysql.* (
    FUNCTION = mysql.bigint_multi_text,
    LEFTARG = bigint,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.bigint_multi_varchar(bigint, varchar)
RETURNS bigint
AS
$$
BEGIN
    return mysql.bigint_multi_text($1, $2::text);
END;
$$
LANGUAGE plpgsql;
CREATE OPERATOR mysql.* (
    FUNCTION = mysql.bigint_multi_varchar,
    LEFTARG = bigint,
    RIGHTARG = varchar
);

CREATE OR REPLACE FUNCTION mysql.bigint_multi_char(bigint, char)
RETURNS bigint
AS
$$
BEGIN
    return mysql.bigint_multi_text($1, $2::text);
END;
$$
LANGUAGE plpgsql;
CREATE OPERATOR mysql.* (
    FUNCTION = mysql.bigint_multi_char,
    LEFTARG = bigint,
    RIGHTARG = char
);

CREATE OR REPLACE FUNCTION mysql.text_divide_text(text, text)
RETURNS bigint
AS
$$
DECLARE
    tmp1 bigint;
    tmp2 bigint;
BEGIN
    if (($1 = null) or ($2 = null)) then
        return null;
    end if;

    tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::bigint;
    tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::bigint;

    if ((tmp1 = null) or (tmp2 = null) or (tmp2 = 0)) then
        return null;
    end if;

    return tmp1 / tmp2;
END;
$$
LANGUAGE plpgsql;
CREATE OPERATOR mysql./ (
    FUNCTION = mysql.text_divide_text,
    LEFTARG = text,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.char_divide_char(char, char)
RETURNS bigint
AS
$$
BEGIN
    return mysql.text_divide_text($1::text, $2::text);
END;
$$
LANGUAGE plpgsql;
CREATE OPERATOR mysql./ (
    FUNCTION = mysql.char_divide_char,
    LEFTARG = char,
    RIGHTARG = char
);

CREATE OR REPLACE FUNCTION mysql.varchar_divide_varchar(varchar, varchar)
RETURNS bigint
AS
$$
BEGIN
    return mysql.text_divide_text($1::text, $2::text);
END;
$$
LANGUAGE plpgsql;
CREATE OPERATOR mysql./ (
    FUNCTION = mysql.varchar_divide_varchar,
    LEFTARG = varchar,
    RIGHTARG = varchar
);

CREATE OR REPLACE FUNCTION mysql.text_divide_bigint(text, bigint)
RETURNS bigint
AS
$$
DECLARE
    tmp1 bigint;
BEGIN
    if (($1 = null) or ($2 = null) or ($2 = 0)) then
        return null;
    end if;

    tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::bigint;
    if (tmp1 = null) then
        return null;
    end if;

    return tmp1 / $2;
END;
$$
LANGUAGE plpgsql;
CREATE OPERATOR mysql./ (
    FUNCTION = mysql.text_divide_bigint,
    LEFTARG = text,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.char_divide_bigint(char, bigint)
RETURNS bigint
AS
$$
BEGIN
    return mysql.text_divide_bigint($1::text, $2);
END;
$$
LANGUAGE plpgsql;
CREATE OPERATOR mysql./ (
    FUNCTION = mysql.char_divide_bigint,
    LEFTARG = char,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.varchar_divide_bigint(varchar, bigint)
RETURNS bigint
AS
$$
BEGIN
    return mysql.text_divide_bigint($1::text, $2);
END;
$$
LANGUAGE plpgsql;
CREATE OPERATOR mysql./ (
    FUNCTION = mysql.varchar_divide_bigint,
    LEFTARG = varchar,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.bigint_divide_text(bigint, text)
RETURNS bigint
AS
$$
DECLARE
    tmp2 bigint;
BEGIN
    if (($1 = null) or ($2 = null)) then
        return null;
    end if;

    tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::bigint;
    if ((tmp2 = null) or (tmp2 = 0)) then
        return null;
    end if;

    return $1 / tmp2;
END;
$$
LANGUAGE plpgsql;
CREATE OPERATOR mysql./ (
    FUNCTION = mysql.bigint_divide_text,
    LEFTARG = bigint,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.bigint_divide_varchar(bigint, varchar)
RETURNS bigint
AS
$$
BEGIN
    return mysql.bigint_divide_text($1, $2::text);
END;
$$
LANGUAGE plpgsql;
CREATE OPERATOR mysql./ (
    FUNCTION = mysql.bigint_divide_varchar,
    LEFTARG = bigint,
    RIGHTARG = varchar
);

CREATE OR REPLACE FUNCTION mysql.bigint_divide_char(bigint, char)
RETURNS bigint
AS
$$
BEGIN
    return mysql.bigint_divide_text($1, $2::text);
END;
$$
LANGUAGE plpgsql;
CREATE OPERATOR mysql./ (
    FUNCTION = mysql.bigint_divide_char,
    LEFTARG = bigint,
    RIGHTARG = char
);

CREATE OR REPLACE FUNCTION mysql.text_mod_text(text, text)
RETURNS bigint
AS
$$
DECLARE
    tmp1 bigint;
    tmp2 bigint;
BEGIN
    if (($1 = null) or ($2 = null)) then
        return null;
    end if;

    tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::bigint;
    tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::bigint;

    if ((tmp1 = null) or (tmp2 = null) or (tmp2 = 0)) then
        return null;
    end if;

    return tmp1 % tmp2;
END;
$$
LANGUAGE plpgsql;
CREATE OPERATOR mysql.% (
    FUNCTION = mysql.text_mod_text,
    LEFTARG = text,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.char_mod_char(char, char)
RETURNS bigint
AS
$$
BEGIN
    return mysql.text_mod_text($1::text, $2::text);
END;
$$
LANGUAGE plpgsql;
CREATE OPERATOR mysql.% (
    FUNCTION = mysql.char_mod_char,
    LEFTARG = char,
    RIGHTARG = char
);

CREATE OR REPLACE FUNCTION mysql.varchar_mod_varchar(varchar, varchar)
RETURNS bigint
AS
$$
BEGIN
    return mysql.text_mod_text($1::text, $2::text);
END;
$$
LANGUAGE plpgsql;
CREATE OPERATOR mysql.% (
    FUNCTION = mysql.varchar_mod_varchar,
    LEFTARG = varchar,
    RIGHTARG = varchar
);

CREATE OR REPLACE FUNCTION mysql.text_mod_bigint(text, bigint)
RETURNS bigint
AS
$$
DECLARE
    tmp1 bigint;
BEGIN
    if (($1 = null) or ($2 = null) or ($2 = 0)) then
        return null;
    end if;

    tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::bigint;
    if (tmp1 = null) then
        return null;
    end if;

    return tmp1 % $2;
END;
$$
LANGUAGE plpgsql;
CREATE OPERATOR mysql.% (
    FUNCTION = mysql.text_mod_bigint,
    LEFTARG = text,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.char_mod_bigint(char, bigint)
RETURNS bigint
AS
$$
BEGIN
    return mysql.text_mod_bigint($1::text, $2);
END;
$$
LANGUAGE plpgsql;
CREATE OPERATOR mysql.% (
    FUNCTION = mysql.char_mod_bigint,
    LEFTARG = char,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.varchar_mod_bigint(varchar, bigint)
RETURNS bigint
AS
$$
BEGIN
    return mysql.text_mod_bigint($1::text, $2);
END;
$$
LANGUAGE plpgsql;
CREATE OPERATOR mysql.% (
    FUNCTION = mysql.varchar_mod_bigint,
    LEFTARG = varchar,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.bigint_mod_text(bigint, text)
RETURNS bigint
AS
$$
DECLARE
    tmp2 bigint;
BEGIN
    if (($1 = null) or ($2 = null)) then
        return null;
    end if;

    tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::bigint;
    if ((tmp2 = null) or (tmp2 = 0)) then
        return null;
    end if;

    return $1 % tmp2;
END;
$$
LANGUAGE plpgsql;
CREATE OPERATOR mysql.% (
    FUNCTION = mysql.bigint_mod_text,
    LEFTARG = bigint,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.bigint_mod_varchar(bigint, varchar)
RETURNS bigint
AS
$$
BEGIN
    return mysql.bigint_mod_text($1, $2::text);
END;
$$
LANGUAGE plpgsql;
CREATE OPERATOR mysql.% (
    FUNCTION = mysql.bigint_mod_varchar,
    LEFTARG = bigint,
    RIGHTARG = varchar
);

CREATE OR REPLACE FUNCTION mysql.bigint_mod_char(bigint, char)
RETURNS bigint
AS
$$
BEGIN
    return mysql.bigint_mod_text($1, $2::text);
END;
$$
LANGUAGE plpgsql;
CREATE OPERATOR mysql.% (
    FUNCTION = mysql.bigint_mod_char,
    LEFTARG = bigint,
    RIGHTARG = char
);

CREATE OR REPLACE FUNCTION mysql.convert_time_text_to_numeric_for_mysql(text)
RETURNS float8
AS '$libdir/pg_mysql', 'convert_time_text_to_numeric_for_mysql'
LANGUAGE C STRICT IMMUTABLE;

CREATE OR REPLACE FUNCTION mysql.time_add_bigint(time, bigint)
RETURNS float8
AS
$$
DECLARE
    tmp1 float8;
BEGIN
    if (($1 = null) or ($2 = null)) then
        return null;
    end if;

    tmp1 = mysql.convert_time_text_to_numeric_for_mysql($1::text);

    if (tmp1 = null) then
        return null;
    end if;

    return tmp1 + $2;
END;
$$
LANGUAGE plpgsql;
DROP OPERATOR IF EXISTS mysql.+(time, bigit);
CREATE OPERATOR mysql.+ (
    FUNCTION = mysql.time_add_bigint,
    LEFTARG = time,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.date_add_smallint(pg_catalog.date, pg_catalog.int2)
RETURNS int
AS
$$
BEGIN
    return mysql.date_add_int($1, $2);
END;
$$
LANGUAGE plpgsql;
DROP OPERATOR IF EXISTS mysql.+(pg_catalog.date, pg_catalog.int2);
CREATE OPERATOR mysql.+ (
    FUNCTION = mysql.date_add_smallint,
    LEFTARG = pg_catalog.date,
    RIGHTARG = pg_catalog.int2
);

CREATE OR REPLACE FUNCTION mysql.date_add_int(date, int)
RETURNS int
AS
$$
DECLARE
    tmp1 int;
BEGIN
    if (($1 = null) or ($2 = null)) then
        return null;
    end if;

    tmp1 = mysql.convert_time_text_to_numeric_for_mysql($1::text)::int;

    if (tmp1 = null) then
        return null;
    end if;

    return tmp1 + $2;
END;
$$
LANGUAGE plpgsql;
DROP OPERATOR IF EXISTS mysql.+(date, int);
CREATE OPERATOR mysql.+ (
    FUNCTION = mysql.date_add_int,
    LEFTARG = date,
    RIGHTARG = int
);

CREATE OR REPLACE FUNCTION mysql.date_add_bigint(date, bigint)
RETURNS bigint
AS
$$
DECLARE
    tmp1 bigint;
BEGIN
    if (($1 = null) or ($2 = null)) then
        return null;
    end if;

    tmp1 = mysql.convert_time_text_to_numeric_for_mysql($1::text)::bigint;

    if (tmp1 = null) then
        return null;
    end if;

    return tmp1 + $2;
END;
$$
LANGUAGE plpgsql;
DROP OPERATOR IF EXISTS mysql.+(date, bigint);
CREATE OPERATOR mysql.+ (
    FUNCTION = mysql.date_add_bigint,
    LEFTARG = date,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.timestamp_add_bigint(timestamp, bigint)
RETURNS float8
AS
$$
DECLARE
    tmp1 float8;
BEGIN
    if (($1 = null) or ($2 = null)) then
        return null;
    end if;

    tmp1 = mysql.convert_time_text_to_numeric_for_mysql($1::text);

    if (tmp1 = null) then
        return null;
    end if;

    return tmp1 + $2;
END;
$$
LANGUAGE plpgsql;
DROP OPERATOR IF EXISTS mysql.+(timestamp, bigint);
CREATE OPERATOR mysql.+ (
    FUNCTION = mysql.timestamp_add_bigint,
    LEFTARG = timestamp,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.time_minus_bigint(time, bigint)
RETURNS float8
AS
$$
DECLARE
    tmp1 float8;
BEGIN
    if (($1 = null) or ($2 = null)) then
        return null;
    end if;

    tmp1 = mysql.convert_time_text_to_numeric_for_mysql($1::text);

    if (tmp1 = null) then
        return null;
    end if;

    return tmp1 - $2;
END;
$$
LANGUAGE plpgsql;
DROP OPERATOR IF EXISTS mysql.-(time, bigint);
CREATE OPERATOR mysql.- (
    FUNCTION = mysql.time_minus_bigint,
    LEFTARG = time,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.date_minus_smallint(pg_catalog.date, pg_catalog.int2)
RETURNS pg_catalog.int4
AS
$$
BEGIN
    return mysql.date_minus_int($1, $2);
END;
$$
LANGUAGE plpgsql;
DROP OPERATOR IF EXISTS mysql.-(pg_catalog.date, pg_catalog.int2);
CREATE OPERATOR mysql.- (
    FUNCTION = mysql.date_minus_smallint,
    LEFTARG = pg_catalog.date,
    RIGHTARG = pg_catalog.int2
);

CREATE OR REPLACE FUNCTION mysql.date_minus_int(date, int)
RETURNS int
AS
$$
DECLARE
    tmp1 int;
BEGIN
    if (($1 = null) or ($2 = null)) then
        return null;
    end if;

    tmp1 = mysql.convert_time_text_to_numeric_for_mysql($1::text)::int;

    if (tmp1 = null) then
        return null;
    end if;

    return tmp1 - $2;
END;
$$
LANGUAGE plpgsql;
DROP OPERATOR IF EXISTS mysql.-(date, int);
CREATE OPERATOR mysql.- (
    FUNCTION = mysql.date_minus_int,
    LEFTARG = date,
    RIGHTARG = int
);

CREATE OR REPLACE FUNCTION mysql.date_minus_bigint(date, bigint)
RETURNS bigint
AS
$$
DECLARE
    tmp1 bigint;
BEGIN
    if (($1 = null) or ($2 = null)) then
        return null;
    end if;

    tmp1 = mysql.convert_time_text_to_numeric_for_mysql($1::text)::bigint;

    if (tmp1 = null) then
        return null;
    end if;

    return tmp1 - $2;
END;
$$
LANGUAGE plpgsql;
DROP OPERATOR IF EXISTS mysql.-(date, bigint);
CREATE OPERATOR mysql.- (
    FUNCTION = mysql.date_minus_bigint,
    LEFTARG = date,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.timestamp_minus_bigint(timestamp, bigint)
RETURNS float8
AS
$$
DECLARE
    tmp1 float8;
BEGIN
    if (($1 = null) or ($2 = null)) then
        return null;
    end if;

    tmp1 = mysql.convert_time_text_to_numeric_for_mysql($1::text);

    if (tmp1 = null) then
        return null;
    end if;

    return tmp1 - $2;
END;
$$
LANGUAGE plpgsql;
DROP OPERATOR IF EXISTS mysql.-(timestamp, bigint);
CREATE OPERATOR mysql.- (
    FUNCTION = mysql.timestamp_minus_bigint,
    LEFTARG = timestamp,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.text_pl_interval(text, pg_catalog.interval)
RETURNS timestamp without time zone
LANGUAGE plpgsql
AS $function$
begin
    return $1::timestamp(6) + $2;
end;
$function$;
DROP OPERATOR IF EXISTS mysql.+(text, pg_catalog.interval);
CREATE OPERATOR mysql.+(
    function = mysql.text_pl_interval,
    leftarg = text,
    rightarg = pg_catalog.interval
);

CREATE OR REPLACE FUNCTION mysql.interval_pl_text(pg_catalog.interval, text)
RETURNS timestamp without time zone
LANGUAGE plpgsql
AS $function$
begin
    return $1 + $2::timestamp(6);
end;
$function$;
DROP OPERATOR IF EXISTS mysql.+(pg_catalog.interval, text);
CREATE OPERATOR mysql.+(
    function = mysql.interval_pl_text,
    leftarg = pg_catalog.interval,
    rightarg = text
);

CREATE OR REPLACE FUNCTION mysql.text_mi_interval(text, pg_catalog.interval)
RETURNS timestamp without time zone
LANGUAGE plpgsql
AS $function$
begin
    return $1::timestamp(6) - $2;
end;
$function$;
DROP OPERATOR IF EXISTS mysql.-(text, pg_catalog.interval);
CREATE OPERATOR mysql.-(
    function = mysql.text_mi_interval,
    leftarg = text,
    rightarg = pg_catalog.interval
);

CREATE OR REPLACE FUNCTION mysql.json_object_field(from_json json, field_name text)
RETURNS json
LANGUAGE sql
IMMUTABLE PARALLEL SAFE STRICT
AS $function$
    select pg_catalog.json_object_field($1, ltrim($2, '$.'));
$function$;
DROP OPERATOR IF EXISTS mysql.->(json, text);
CREATE OPERATOR mysql.-> (
    FUNCTION = mysql.json_object_field,
    LEFTARG = json,
    RIGHTARG = text
);

