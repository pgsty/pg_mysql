-- Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
-- Portions Copyright (c) 2019-2026, Halo Tech Co.,Ltd.

SET LOCAL search_path = mysql, pg_catalog, public;

CREATE OR REPLACE FUNCTION mysql.text_pl_interval(text, pg_catalog.interval)
    RETURNS timestamp without time zone LANGUAGE C IMMUTABLE STRICT
    AS '$libdir/pg_mysql', 'mys_textPlInterval';

CREATE OR REPLACE FUNCTION mysql.interval_pl_text(pg_catalog.interval, text)
    RETURNS timestamp without time zone LANGUAGE C IMMUTABLE STRICT
    AS '$libdir/pg_mysql', 'mys_intervalPlText';

CREATE OR REPLACE FUNCTION mysql.text_mi_interval(text, pg_catalog.interval)
    RETURNS timestamp without time zone LANGUAGE C IMMUTABLE STRICT
    AS '$libdir/pg_mysql', 'mys_textMiInterval';

CREATE OR REPLACE FUNCTION mysql.text_add_text(text, text) RETURNS bigint LANGUAGE plpgsql AS $$
DECLARE
    tmp1 bigint;
    tmp2 bigint;
BEGIN
    IF (($1 = NULL) OR ($2 = NULL)) THEN
        RETURN NULL;
    END IF;

    tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::bigint;
    tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::bigint;

    IF ((tmp1 = NULL) OR (tmp2 = NULL)) THEN
        RETURN NULL;
    END IF;

    RETURN tmp1 + tmp2;
END;
$$;

CREATE OPERATOR mysql.+ (
    FUNCTION = mysql.text_add_text,
    LEFTARG = text,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.char_add_char(char, char) RETURNS bigint LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.text_add_text($1::text, $2::text);
END;
$$;

CREATE OPERATOR mysql.+ (
    FUNCTION = mysql.char_add_char,
    LEFTARG = char,
    RIGHTARG = char
);

CREATE OR REPLACE FUNCTION mysql.varchar_add_varchar(varchar, varchar)
    RETURNS bigint LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.text_add_text($1::text, $2::text);
END;
$$;

CREATE OPERATOR mysql.+ (
    FUNCTION = mysql.varchar_add_varchar,
    LEFTARG = varchar,
    RIGHTARG = varchar
);

CREATE OR REPLACE FUNCTION mysql.text_add_bigint(text, bigint) RETURNS bigint LANGUAGE plpgsql AS $$
DECLARE
    tmp1 bigint;
BEGIN
    IF (($1 = NULL) OR ($2 = NULL)) THEN
        RETURN NULL;
    END IF;

    tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::bigint;
    IF (tmp1 = NULL) THEN
        RETURN NULL;
    END IF;

    RETURN tmp1 + $2;
END;
$$;

CREATE OPERATOR mysql.+ (
    FUNCTION = mysql.text_add_bigint,
    LEFTARG = text,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.char_add_bigint(char, bigint) RETURNS bigint LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.text_add_bigint($1::text, $2);
END;
$$;

CREATE OPERATOR mysql.+ (
    FUNCTION = mysql.char_add_bigint,
    LEFTARG = char,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.varchar_add_bigint(varchar, bigint)
    RETURNS bigint LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.text_add_bigint($1::text, $2);
END;
$$;

CREATE OPERATOR mysql.+ (
    FUNCTION = mysql.varchar_add_bigint,
    LEFTARG = varchar,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.bigint_add_text(bigint, text) RETURNS bigint LANGUAGE plpgsql AS $$
DECLARE
    tmp2 bigint;
BEGIN
    IF (($1 = NULL) OR ($2 = NULL)) THEN
        RETURN NULL;
    END IF;

    tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::bigint;
    IF (tmp2 = NULL) THEN
        RETURN NULL;
    END IF;

    RETURN $1 + tmp2;
END;
$$;

CREATE OPERATOR mysql.+ (
    FUNCTION = mysql.bigint_add_text,
    LEFTARG = bigint,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.bigint_add_varchar(bigint, varchar)
    RETURNS bigint LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.bigint_add_text($1, $2::text);
END;
$$;

CREATE OPERATOR mysql.+ (
    FUNCTION = mysql.bigint_add_varchar,
    LEFTARG = bigint,
    RIGHTARG = varchar
);

CREATE OR REPLACE FUNCTION mysql.bigint_add_char(bigint, char) RETURNS bigint LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.bigint_add_text($1, $2::text);
END;
$$;

CREATE OPERATOR mysql.+ (
    FUNCTION = mysql.bigint_add_char,
    LEFTARG = bigint,
    RIGHTARG = char
);

CREATE OR REPLACE FUNCTION mysql.text_minus_text(text, text) RETURNS bigint LANGUAGE plpgsql AS $$
DECLARE
    tmp1 bigint;
    tmp2 bigint;
BEGIN
    IF (($1 = NULL) OR ($2 = NULL)) THEN
        RETURN NULL;
    END IF;

    tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::bigint;
    tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::bigint;

    IF ((tmp1 = NULL) OR (tmp2 = NULL)) THEN
        RETURN NULL;
    END IF;

    RETURN tmp1 - tmp2;
END;
$$;

CREATE OPERATOR mysql.- (
    FUNCTION = mysql.text_minus_text,
    LEFTARG = text,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.char_minus_char(char, char) RETURNS bigint LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.text_minus_text($1::text, $2::text);
END;
$$;

CREATE OPERATOR mysql.- (
    FUNCTION = mysql.char_minus_char,
    LEFTARG = char,
    RIGHTARG = char
);

CREATE OR REPLACE FUNCTION mysql.varchar_minus_varchar(varchar, varchar)
    RETURNS bigint LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.text_minus_text($1::text, $2::text);
END;
$$;

CREATE OPERATOR mysql.- (
    FUNCTION = mysql.varchar_minus_varchar,
    LEFTARG = varchar,
    RIGHTARG = varchar
);

CREATE OR REPLACE FUNCTION mysql.text_minus_bigint(text, bigint)
    RETURNS bigint LANGUAGE plpgsql AS $$
DECLARE
    tmp1 bigint;
BEGIN
    IF (($1 = NULL) OR ($2 = NULL)) THEN
        RETURN NULL;
    END IF;

    tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::bigint;
    IF (tmp1 = NULL) THEN
        RETURN NULL;
    END IF;

    RETURN tmp1 - $2;
END;
$$;

CREATE OPERATOR mysql.- (
    FUNCTION = mysql.text_minus_bigint,
    LEFTARG = text,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.char_minus_bigint(char, bigint)
    RETURNS bigint LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.text_minus_bigint($1::text, $2);
END;
$$;

CREATE OPERATOR mysql.- (
    FUNCTION = mysql.char_minus_bigint,
    LEFTARG = char,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.varchar_minus_bigint(varchar, bigint)
    RETURNS bigint LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.text_minus_bigint($1::text, $2);
END;
$$;

CREATE OPERATOR mysql.- (
    FUNCTION = mysql.varchar_minus_bigint,
    LEFTARG = varchar,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.bigint_minus_text(bigint, text)
    RETURNS bigint LANGUAGE plpgsql AS $$
DECLARE
    tmp2 bigint;
BEGIN
    IF (($1 = NULL) OR ($2 = NULL)) THEN
        RETURN NULL;
    END IF;

    tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::bigint;
    IF (tmp2 = NULL) THEN
        RETURN NULL;
    END IF;

    RETURN $1 - tmp2;
END;
$$;

CREATE OPERATOR mysql.- (
    FUNCTION = mysql.bigint_minus_text,
    LEFTARG = bigint,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.bigint_minus_varchar(bigint, varchar)
    RETURNS bigint LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.bigint_minus_text($1, $2::text);
END;
$$;

CREATE OPERATOR mysql.- (
    FUNCTION = mysql.bigint_minus_varchar,
    LEFTARG = bigint,
    RIGHTARG = varchar
);

CREATE OR REPLACE FUNCTION mysql.bigint_minus_char(bigint, char)
    RETURNS bigint LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.bigint_minus_text($1, $2::text);
END;
$$;

CREATE OPERATOR mysql.- (
    FUNCTION = mysql.bigint_minus_char,
    LEFTARG = bigint,
    RIGHTARG = char
);

CREATE OR REPLACE FUNCTION mysql.text_multi_text(text, text) RETURNS bigint LANGUAGE plpgsql AS $$
DECLARE
    tmp1 bigint;
    tmp2 bigint;
BEGIN
    IF (($1 = NULL) OR ($2 = NULL)) THEN
        RETURN NULL;
    END IF;

    tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::bigint;
    tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::bigint;

    IF ((tmp1 = NULL) OR (tmp2 = NULL)) THEN
        RETURN NULL;
    END IF;

    RETURN tmp1 * tmp2;
END;
$$;
CREATE OPERATOR mysql.* (
    FUNCTION = mysql.text_multi_text,
    LEFTARG = text,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.char_multi_char(char, char) RETURNS bigint LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.text_multi_text($1::text, $2::text);
END;
$$;
CREATE OPERATOR mysql.* (
    FUNCTION = mysql.char_multi_char,
    LEFTARG = char,
    RIGHTARG = char
);

CREATE OR REPLACE FUNCTION mysql.varchar_multi_varchar(varchar, varchar)
    RETURNS bigint LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.text_multi_text($1::text, $2::text);
END;
$$;
CREATE OPERATOR mysql.* (
    FUNCTION = mysql.varchar_multi_varchar,
    LEFTARG = varchar,
    RIGHTARG = varchar
);

CREATE OR REPLACE FUNCTION mysql.text_multi_bigint(text, bigint)
    RETURNS bigint LANGUAGE plpgsql AS $$
DECLARE
    tmp1 bigint;
BEGIN
    IF (($1 = NULL) OR ($2 = NULL)) THEN
        RETURN NULL;
    END IF;

    tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::bigint;
    IF (tmp1 = NULL) THEN
        RETURN NULL;
    END IF;

    RETURN tmp1 * $2;
END;
$$;
CREATE OPERATOR mysql.* (
    FUNCTION = mysql.text_multi_bigint,
    LEFTARG = text,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.char_multi_bigint(char, bigint)
    RETURNS bigint LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.text_multi_bigint($1::text, $2);
END;
$$;
CREATE OPERATOR mysql.* (
    FUNCTION = mysql.char_multi_bigint,
    LEFTARG = char,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.varchar_multi_bigint(varchar, bigint)
    RETURNS bigint LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.text_multi_bigint($1::text, $2);
END;
$$;
CREATE OPERATOR mysql.* (
    FUNCTION = mysql.varchar_multi_bigint,
    LEFTARG = varchar,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.bigint_multi_text(bigint, text)
    RETURNS bigint LANGUAGE plpgsql AS $$
DECLARE
    tmp2 bigint;
BEGIN
    IF (($1 = NULL) OR ($2 = NULL)) THEN
        RETURN NULL;
    END IF;

    tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::bigint;
    IF (tmp2 = NULL) THEN
        RETURN NULL;
    END IF;

    RETURN $1 * tmp2;
END;
$$;
CREATE OPERATOR mysql.* (
    FUNCTION = mysql.bigint_multi_text,
    LEFTARG = bigint,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.bigint_multi_varchar(bigint, varchar)
    RETURNS bigint LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.bigint_multi_text($1, $2::text);
END;
$$;
CREATE OPERATOR mysql.* (
    FUNCTION = mysql.bigint_multi_varchar,
    LEFTARG = bigint,
    RIGHTARG = varchar
);

CREATE OR REPLACE FUNCTION mysql.bigint_multi_char(bigint, char)
    RETURNS bigint LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.bigint_multi_text($1, $2::text);
END;
$$;
CREATE OPERATOR mysql.* (
    FUNCTION = mysql.bigint_multi_char,
    LEFTARG = bigint,
    RIGHTARG = char
);

CREATE OR REPLACE FUNCTION mysql.text_divide_text(text, text) RETURNS bigint LANGUAGE plpgsql AS $$
DECLARE
    tmp1 bigint;
    tmp2 bigint;
BEGIN
    IF (($1 = NULL) OR ($2 = NULL)) THEN
        RETURN NULL;
    END IF;

    tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::bigint;
    tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::bigint;

    IF ((tmp1 = NULL) OR (tmp2 = NULL) OR (tmp2 = 0)) THEN
        RETURN NULL;
    END IF;

    RETURN tmp1 / tmp2;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.char_divide_char(char, char) RETURNS bigint LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.text_divide_text($1::text, $2::text);
END;
$$;

CREATE OR REPLACE FUNCTION mysql.varchar_divide_varchar(varchar, varchar)
    RETURNS bigint LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.text_divide_text($1::text, $2::text);
END;
$$;

CREATE OR REPLACE FUNCTION mysql.text_divide_bigint(text, bigint)
    RETURNS bigint LANGUAGE plpgsql AS $$
DECLARE
    tmp1 bigint;
BEGIN
    IF (($1 = NULL) OR ($2 = NULL) OR ($2 = 0)) THEN
        RETURN NULL;
    END IF;

    tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::bigint;
    IF (tmp1 = NULL) THEN
        RETURN NULL;
    END IF;

    RETURN tmp1 / $2;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.char_divide_bigint(char, bigint)
    RETURNS bigint LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.text_divide_bigint($1::text, $2);
END;
$$;

CREATE OR REPLACE FUNCTION mysql.varchar_divide_bigint(varchar, bigint)
    RETURNS bigint LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.text_divide_bigint($1::text, $2);
END;
$$;

CREATE OR REPLACE FUNCTION mysql.bigint_divide_text(bigint, text)
    RETURNS bigint LANGUAGE plpgsql AS $$
DECLARE
    tmp2 bigint;
BEGIN
    IF (($1 = NULL) OR ($2 = NULL)) THEN
        RETURN NULL;
    END IF;

    tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::bigint;
    IF ((tmp2 = NULL) OR (tmp2 = 0)) THEN
        RETURN NULL;
    END IF;

    RETURN $1 / tmp2;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.bigint_divide_varchar(bigint, varchar)
    RETURNS bigint LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.bigint_divide_text($1, $2::text);
END;
$$;

CREATE OR REPLACE FUNCTION mysql.bigint_divide_char(bigint, char)
    RETURNS bigint LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.bigint_divide_text($1, $2::text);
END;
$$;

CREATE OR REPLACE FUNCTION mysql.text_mod_text(text, text) RETURNS bigint LANGUAGE plpgsql AS $$
DECLARE
    tmp1 bigint;
    tmp2 bigint;
BEGIN
    IF (($1 = NULL) OR ($2 = NULL)) THEN
        RETURN NULL;
    END IF;

    tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::bigint;
    tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::bigint;

    IF ((tmp1 = NULL) OR (tmp2 = NULL) OR (tmp2 = 0)) THEN
        RETURN NULL;
    END IF;

    RETURN tmp1 % tmp2;
END;
$$;
CREATE OPERATOR mysql.% (
    FUNCTION = mysql.text_mod_text,
    LEFTARG = text,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.char_mod_char(char, char) RETURNS bigint LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.text_mod_text($1::text, $2::text);
END;
$$;
CREATE OPERATOR mysql.% (
    FUNCTION = mysql.char_mod_char,
    LEFTARG = char,
    RIGHTARG = char
);

CREATE OR REPLACE FUNCTION mysql.varchar_mod_varchar(varchar, varchar)
    RETURNS bigint LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.text_mod_text($1::text, $2::text);
END;
$$;
CREATE OPERATOR mysql.% (
    FUNCTION = mysql.varchar_mod_varchar,
    LEFTARG = varchar,
    RIGHTARG = varchar
);

CREATE OR REPLACE FUNCTION mysql.text_mod_bigint(text, bigint) RETURNS bigint LANGUAGE plpgsql AS $$
DECLARE
    tmp1 bigint;
BEGIN
    IF (($1 = NULL) OR ($2 = NULL) OR ($2 = 0)) THEN
        RETURN NULL;
    END IF;

    tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::bigint;
    IF (tmp1 = NULL) THEN
        RETURN NULL;
    END IF;

    RETURN tmp1 % $2;
END;
$$;
CREATE OPERATOR mysql.% (
    FUNCTION = mysql.text_mod_bigint,
    LEFTARG = text,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.char_mod_bigint(char, bigint) RETURNS bigint LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.text_mod_bigint($1::text, $2);
END;
$$;
CREATE OPERATOR mysql.% (
    FUNCTION = mysql.char_mod_bigint,
    LEFTARG = char,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.varchar_mod_bigint(varchar, bigint)
    RETURNS bigint LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.text_mod_bigint($1::text, $2);
END;
$$;
CREATE OPERATOR mysql.% (
    FUNCTION = mysql.varchar_mod_bigint,
    LEFTARG = varchar,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.bigint_mod_text(bigint, text) RETURNS bigint LANGUAGE plpgsql AS $$
DECLARE
    tmp2 bigint;
BEGIN
    IF (($1 = NULL) OR ($2 = NULL)) THEN
        RETURN NULL;
    END IF;

    tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::bigint;
    IF ((tmp2 = NULL) OR (tmp2 = 0)) THEN
        RETURN NULL;
    END IF;

    RETURN $1 % tmp2;
END;
$$;
CREATE OPERATOR mysql.% (
    FUNCTION = mysql.bigint_mod_text,
    LEFTARG = bigint,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.bigint_mod_varchar(bigint, varchar)
    RETURNS bigint LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.bigint_mod_text($1, $2::text);
END;
$$;
CREATE OPERATOR mysql.% (
    FUNCTION = mysql.bigint_mod_varchar,
    LEFTARG = bigint,
    RIGHTARG = varchar
);

CREATE OR REPLACE FUNCTION mysql.bigint_mod_char(bigint, char) RETURNS bigint LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.bigint_mod_text($1, $2::text);
END;
$$;
CREATE OPERATOR mysql.% (
    FUNCTION = mysql.bigint_mod_char,
    LEFTARG = bigint,
    RIGHTARG = char
);

CREATE OR REPLACE FUNCTION mysql.convert_time_text_to_numeric_for_mysql(text) RETURNS float8
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'convert_time_text_to_numeric_for_mysql';

CREATE OR REPLACE FUNCTION mysql.time_add_bigint(time, bigint) RETURNS float8 LANGUAGE plpgsql AS $$
DECLARE
    tmp1 float8;
BEGIN
    IF (($1 = NULL) OR ($2 = NULL)) THEN
        RETURN NULL;
    END IF;

    tmp1 = mysql.convert_time_text_to_numeric_for_mysql($1::text);

    IF (tmp1 = NULL) THEN
        RETURN NULL;
    END IF;

    RETURN tmp1 + $2;
END;
$$;

CREATE OPERATOR mysql.+ (
    FUNCTION = mysql.time_add_bigint,
    LEFTARG = time,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.date_add_smallint(pg_catalog.date, pg_catalog.int2)
    RETURNS int LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.date_add_int($1, $2);
END;
$$;

CREATE OPERATOR mysql.+ (
    FUNCTION = mysql.date_add_smallint,
    LEFTARG = pg_catalog.date,
    RIGHTARG = pg_catalog.int2
);

CREATE OR REPLACE FUNCTION mysql.date_add_int(date, int) RETURNS int LANGUAGE plpgsql AS $$
DECLARE
    tmp1 int;
BEGIN
    IF (($1 = NULL) OR ($2 = NULL)) THEN
        RETURN NULL;
    END IF;

    tmp1 = mysql.convert_time_text_to_numeric_for_mysql($1::text)::int;

    IF (tmp1 = NULL) THEN
        RETURN NULL;
    END IF;

    RETURN tmp1 + $2;
END;
$$;

CREATE OPERATOR mysql.+ (
    FUNCTION = mysql.date_add_int,
    LEFTARG = date,
    RIGHTARG = int
);

CREATE OR REPLACE FUNCTION mysql.date_add_bigint(date, bigint) RETURNS bigint LANGUAGE plpgsql AS $$
DECLARE
    tmp1 bigint;
BEGIN
    IF (($1 = NULL) OR ($2 = NULL)) THEN
        RETURN NULL;
    END IF;

    tmp1 = mysql.convert_time_text_to_numeric_for_mysql($1::text)::bigint;

    IF (tmp1 = NULL) THEN
        RETURN NULL;
    END IF;

    RETURN tmp1 + $2;
END;
$$;

CREATE OPERATOR mysql.+ (
    FUNCTION = mysql.date_add_bigint,
    LEFTARG = date,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.timestamp_add_bigint(timestamp, bigint)
    RETURNS float8 LANGUAGE plpgsql AS $$
DECLARE
    tmp1 float8;
BEGIN
    IF (($1 = NULL) OR ($2 = NULL)) THEN
        RETURN NULL;
    END IF;

    tmp1 = mysql.convert_time_text_to_numeric_for_mysql($1::text);

    IF (tmp1 = NULL) THEN
        RETURN NULL;
    END IF;

    RETURN tmp1 + $2;
END;
$$;

CREATE OPERATOR mysql.+ (
    FUNCTION = mysql.timestamp_add_bigint,
    LEFTARG = timestamp,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.time_minus_bigint(time, bigint)
    RETURNS float8 LANGUAGE plpgsql AS $$
DECLARE
    tmp1 float8;
BEGIN
    IF (($1 = NULL) OR ($2 = NULL)) THEN
        RETURN NULL;
    END IF;

    tmp1 = mysql.convert_time_text_to_numeric_for_mysql($1::text);

    IF (tmp1 = NULL) THEN
        RETURN NULL;
    END IF;

    RETURN tmp1 - $2;
END;
$$;

CREATE OPERATOR mysql.- (
    FUNCTION = mysql.time_minus_bigint,
    LEFTARG = time,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.date_minus_smallint(pg_catalog.date, pg_catalog.int2)
    RETURNS pg_catalog.int4 LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.date_minus_int($1, $2);
END;
$$;

CREATE OPERATOR mysql.- (
    FUNCTION = mysql.date_minus_smallint,
    LEFTARG = pg_catalog.date,
    RIGHTARG = pg_catalog.int2
);

CREATE OR REPLACE FUNCTION mysql.date_minus_int(date, int) RETURNS int LANGUAGE plpgsql AS $$
DECLARE
    tmp1 int;
BEGIN
    IF (($1 = NULL) OR ($2 = NULL)) THEN
        RETURN NULL;
    END IF;

    tmp1 = mysql.convert_time_text_to_numeric_for_mysql($1::text)::int;

    IF (tmp1 = NULL) THEN
        RETURN NULL;
    END IF;

    RETURN tmp1 - $2;
END;
$$;

CREATE OPERATOR mysql.- (
    FUNCTION = mysql.date_minus_int,
    LEFTARG = date,
    RIGHTARG = int
);

CREATE OR REPLACE FUNCTION mysql.date_minus_bigint(date, bigint)
    RETURNS bigint LANGUAGE plpgsql AS $$
DECLARE
    tmp1 bigint;
BEGIN
    IF (($1 = NULL) OR ($2 = NULL)) THEN
        RETURN NULL;
    END IF;

    tmp1 = mysql.convert_time_text_to_numeric_for_mysql($1::text)::bigint;

    IF (tmp1 = NULL) THEN
        RETURN NULL;
    END IF;

    RETURN tmp1 - $2;
END;
$$;

CREATE OPERATOR mysql.- (
    FUNCTION = mysql.date_minus_bigint,
    LEFTARG = date,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.timestamp_minus_bigint(timestamp, bigint)
    RETURNS float8 LANGUAGE plpgsql AS $$
DECLARE
    tmp1 float8;
BEGIN
    IF (($1 = NULL) OR ($2 = NULL)) THEN
        RETURN NULL;
    END IF;

    tmp1 = mysql.convert_time_text_to_numeric_for_mysql($1::text);

    IF (tmp1 = NULL) THEN
        RETURN NULL;
    END IF;

    RETURN tmp1 - $2;
END;
$$;

CREATE OPERATOR mysql.- (
    FUNCTION = mysql.timestamp_minus_bigint,
    LEFTARG = timestamp,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.byteaplbytea(bytea, bytea) RETURNS numeric
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'byteaPlByteaCImp';

CREATE OPERATOR mysql.+ (
    FUNCTION = mysql.byteaplbytea,
    LEFTARG = bytea,
    RIGHTARG = bytea
);

CREATE OR REPLACE FUNCTION mysql.byteamibytea(bytea, bytea) RETURNS numeric
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'byteaMiByteaCImp';

CREATE OPERATOR mysql.- (
    FUNCTION = mysql.byteamibytea,
    LEFTARG = bytea,
    RIGHTARG = bytea
);

CREATE OR REPLACE FUNCTION mysql.byteamulbytea(bytea, bytea) RETURNS numeric
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'byteaMulByteaCImp';

CREATE OPERATOR mysql.* (
    FUNCTION = mysql.byteamulbytea,
    LEFTARG = bytea,
    RIGHTARG = bytea
);

CREATE OR REPLACE FUNCTION mysql.byteadivbytea(bytea, bytea) RETURNS numeric
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'byteaDivByteaCImp';

CREATE OPERATOR mysql./ (
    FUNCTION = mysql.byteadivbytea,
    LEFTARG = bytea,
    RIGHTARG = bytea
);

CREATE OR REPLACE FUNCTION mysql.byteamodbytea(bytea, bytea) RETURNS numeric
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'byteaModByteaCImp';

CREATE OPERATOR mysql.% (
    FUNCTION = mysql.byteamodbytea,
    LEFTARG = bytea,
    RIGHTARG = bytea
);

CREATE OR REPLACE FUNCTION mysql.anycompatibleplbytea(pg_catalog.anycompatible, bytea) RETURNS numeric
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'anycompatiblePlByteaCImp';

CREATE OPERATOR mysql.+ (
    FUNCTION = mysql.anycompatibleplbytea,
    LEFTARG = pg_catalog.anycompatible,
    RIGHTARG = bytea
);

CREATE OR REPLACE FUNCTION mysql.byteaplanycompatible(bytea, pg_catalog.anycompatible) RETURNS numeric
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'byteaPlAnycompatibleCImp';

CREATE OPERATOR mysql.+ (
    FUNCTION = mysql.byteaplanycompatible,
    LEFTARG = bytea,
    RIGHTARG = pg_catalog.anycompatible
);

CREATE OR REPLACE FUNCTION mysql.anycompatiblemibytea(pg_catalog.anycompatible, bytea) RETURNS numeric
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'anycompatibleMiByteaCImp';

CREATE OPERATOR mysql.- (
    FUNCTION = mysql.anycompatiblemibytea,
    LEFTARG = pg_catalog.anycompatible,
    RIGHTARG = bytea
);

CREATE OR REPLACE FUNCTION mysql.byteamianycompatible(bytea, pg_catalog.anycompatible) RETURNS numeric
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'byteaMiAnycompatibleCImp';

CREATE OPERATOR mysql.- (
    FUNCTION = mysql.byteamianycompatible,
    LEFTARG = bytea,
    RIGHTARG = pg_catalog.anycompatible
);

CREATE OR REPLACE FUNCTION mysql.anycompatiblemulbytea(pg_catalog.anycompatible, bytea) RETURNS numeric
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'anycompatibleMulByteaCImp';

CREATE OPERATOR mysql.* (
    FUNCTION = mysql.anycompatiblemulbytea,
    LEFTARG = pg_catalog.anycompatible,
    RIGHTARG = bytea
);

CREATE OR REPLACE FUNCTION mysql.byteamulanycompatible(bytea, pg_catalog.anycompatible) RETURNS numeric
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'byteaMulAnycompatibleCImp';

CREATE OPERATOR mysql.* (
    FUNCTION = mysql.byteamulanycompatible,
    LEFTARG = bytea,
    RIGHTARG = pg_catalog.anycompatible
);

CREATE OR REPLACE FUNCTION mysql.anycompatibledivbytea(pg_catalog.anycompatible, bytea) RETURNS numeric
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'anycompatibleDivByteaCImp';

CREATE OPERATOR mysql./ (
    FUNCTION = mysql.anycompatibledivbytea,
    LEFTARG = pg_catalog.anycompatible,
    RIGHTARG = bytea
);

CREATE OR REPLACE FUNCTION mysql.byteadivanycompatible(bytea, pg_catalog.anycompatible) RETURNS numeric
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'byteaDivAnycompatibleCImp';

CREATE OPERATOR mysql./ (
    FUNCTION = mysql.byteadivanycompatible,
    LEFTARG = bytea,
    RIGHTARG = pg_catalog.anycompatible
);

CREATE OR REPLACE FUNCTION mysql.anycompatiblemodbytea(pg_catalog.anycompatible, bytea) RETURNS numeric
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'anycompatibleModByteaCImp';

CREATE OPERATOR mysql.% (
    FUNCTION = mysql.anycompatiblemodbytea,
    LEFTARG = pg_catalog.anycompatible,
    RIGHTARG = bytea
);

CREATE OR REPLACE FUNCTION mysql.byteamodanycompatible(bytea, pg_catalog.anycompatible) RETURNS numeric
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'byteaModAnycompatibleCImp';

CREATE OPERATOR mysql.% (
    FUNCTION = mysql.byteamodanycompatible,
    LEFTARG = bytea,
    RIGHTARG = pg_catalog.anycompatible
);

CREATE OR REPLACE FUNCTION mysql._add_bool(pg_catalog.bool)
    RETURNS pg_catalog.int2 LANGUAGE plpgsql IMMUTABLE STRICT AS $$
BEGIN
    RETURN $1::pg_catalog.int2;
END;
$$;

CREATE OPERATOR mysql.+ (
    FUNCTION = mysql._add_bool,
    RIGHTARG = pg_catalog.bool
);

CREATE OR REPLACE FUNCTION mysql._add_null(pg_catalog.text)
    RETURNS pg_catalog.int2 LANGUAGE plpgsql IMMUTABLE STRICT AS $$
BEGIN
    RAISE EXCEPTION 'invalid parameters';
END;
$$;

CREATE OPERATOR mysql.+ (
    FUNCTION = mysql._add_null,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql._sub_bool(pg_catalog.bool)
    RETURNS pg_catalog.int2 LANGUAGE plpgsql IMMUTABLE STRICT AS $$
BEGIN
    RETURN 0 - $1::pg_catalog.int2;
END;
$$;

CREATE OPERATOR mysql.- (
    FUNCTION = mysql._sub_bool,
    RIGHTARG = pg_catalog.bool
);

CREATE OR REPLACE FUNCTION mysql._sub_null(pg_catalog.text)
    RETURNS pg_catalog.int2 LANGUAGE plpgsql IMMUTABLE STRICT AS $$
BEGIN
    RAISE EXCEPTION 'invalid parameters';
END;
$$;

CREATE OPERATOR mysql.- (
    FUNCTION = mysql._sub_null,
    RIGHTARG = pg_catalog.text
);

CREATE OPERATOR mysql.+(
    FUNCTION = mysql.text_pl_interval,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.interval
);

CREATE OPERATOR mysql.+(
    FUNCTION = mysql.interval_pl_text,
    LEFTARG = pg_catalog.interval,
    RIGHTARG = pg_catalog.text
);

CREATE OPERATOR mysql.-(
    FUNCTION = mysql.text_mi_interval,
    LEFTARG = text,
    RIGHTARG = pg_catalog.interval
);

-- ---------------------------------------------------------------------------
-- MySQL arithmetic (mys_semantics.c)
--   "/" on exact numbers yields DECIMAL: int / int has scale 4 (5/2 = 2.5000),
--   decimal / x has the dividend's scale + 4; float operands give DOUBLE.
--   Division and modulo by 0 yield NULL with warning 1365 (an error for
--   INSERT / UPDATE in strict mode with ERROR_FOR_DIVISION_BY_ZERO).
--   DIV is integer division (the grammar maps it to mysql.int_div()).
-- Only MySQL sessions see these: schema mysql precedes pg_catalog on their
-- search_path.  An operator is needed for every exact signature that
-- pg_catalog has, since an exact match is looked up first.
-- ---------------------------------------------------------------------------
CREATE FUNCTION mysql.mys_div_int8(int8, int8) RETURNS numeric
    LANGUAGE C STABLE STRICT PARALLEL RESTRICTED AS '$libdir/pg_mysql', 'mys_div_int8';
CREATE FUNCTION mysql.mys_div_numeric(numeric, numeric) RETURNS numeric
    LANGUAGE C STABLE STRICT PARALLEL RESTRICTED AS '$libdir/pg_mysql', 'mys_div_numeric';
CREATE FUNCTION mysql.mys_div_float8(float8, float8) RETURNS float8
    LANGUAGE C STABLE STRICT PARALLEL RESTRICTED AS '$libdir/pg_mysql', 'mys_div_float8';
CREATE FUNCTION mysql.mys_mod_int8(int8, int8) RETURNS int8
    LANGUAGE C STABLE STRICT PARALLEL RESTRICTED AS '$libdir/pg_mysql', 'mys_mod_int8';
CREATE FUNCTION mysql.mys_mod_numeric(numeric, numeric) RETURNS numeric
    LANGUAGE C STABLE STRICT PARALLEL RESTRICTED AS '$libdir/pg_mysql', 'mys_mod_numeric';

DO $do$
DECLARE
    l text;
    r text;
BEGIN
    FOREACH l IN ARRAY ARRAY['int2', 'int4', 'int8'] LOOP
        FOREACH r IN ARRAY ARRAY['int2', 'int4', 'int8'] LOOP
            EXECUTE format($f$CREATE FUNCTION mysql.div_%1$s_%2$s(%1$s, %2$s) RETURNS numeric
                LANGUAGE sql STABLE STRICT PARALLEL RESTRICTED AS 'SELECT mysql.mys_div_int8($1, $2)'$f$, l, r);
            EXECUTE format('CREATE OPERATOR mysql./ (FUNCTION = mysql.div_%1$s_%2$s, LEFTARG = %1$s, RIGHTARG = %2$s)', l, r);
            EXECUTE format($f$CREATE FUNCTION mysql.mod_%1$s_%2$s(%1$s, %2$s) RETURNS int8
                LANGUAGE sql STABLE STRICT PARALLEL RESTRICTED AS 'SELECT mysql.mys_mod_int8($1, $2)'$f$, l, r);
            EXECUTE format('CREATE OPERATOR mysql.%% (FUNCTION = mysql.mod_%1$s_%2$s, LEFTARG = %1$s, RIGHTARG = %2$s)', l, r);
        END LOOP;
    END LOOP;
    FOREACH l IN ARRAY ARRAY['float4', 'float8'] LOOP
        FOREACH r IN ARRAY ARRAY['float4', 'float8'] LOOP
            EXECUTE format($f$CREATE FUNCTION mysql.div_%1$s_%2$s(%1$s, %2$s) RETURNS float8
                LANGUAGE sql STABLE STRICT PARALLEL RESTRICTED AS 'SELECT mysql.mys_div_float8($1, $2)'$f$, l, r);
            EXECUTE format('CREATE OPERATOR mysql./ (FUNCTION = mysql.div_%1$s_%2$s, LEFTARG = %1$s, RIGHTARG = %2$s)', l, r);
        END LOOP;
    END LOOP;
END
$do$;

CREATE OPERATOR mysql./ (FUNCTION = mysql.mys_div_numeric, LEFTARG = numeric, RIGHTARG = numeric);
CREATE OPERATOR mysql.% (FUNCTION = mysql.mys_mod_numeric, LEFTARG = numeric, RIGHTARG = numeric);
CREATE FUNCTION mysql.mod(numeric, numeric) RETURNS numeric
    LANGUAGE sql STABLE STRICT PARALLEL RESTRICTED AS 'SELECT mysql.mys_mod_numeric($1, $2)';

-- (pg_mysql already has MOD() for integers returning NULL for 0)

-- DIV: integer part of the DECIMAL quotient, NULL for 0
CREATE FUNCTION mysql.int_div(numeric, numeric) RETURNS int8
    LANGUAGE sql STABLE STRICT PARALLEL RESTRICTED AS 'SELECT trunc(mysql.mys_div_numeric($1, $2))::int8';

-- pg_mysql's string "/" returned bigint ('5'/'2' = 2); MySQL converts
-- strings to DOUBLE ('5'/'2' = 2.5)
CREATE FUNCTION mysql.str_to_double(text) RETURNS float8 LANGUAGE sql STABLE STRICT PARALLEL RESTRICTED
    AS 'SELECT mysql.convert_text_to_digit_text_for_mysql($1)::float8';
CREATE FUNCTION mysql.div_text_text(text, text) RETURNS float8 LANGUAGE sql STABLE STRICT PARALLEL RESTRICTED
    AS 'SELECT mysql.mys_div_float8(mysql.str_to_double($1), mysql.str_to_double($2))';
CREATE FUNCTION mysql.div_text_float8(text, float8) RETURNS float8 LANGUAGE sql STABLE STRICT PARALLEL RESTRICTED
    AS 'SELECT mysql.mys_div_float8(mysql.str_to_double($1), $2)';
CREATE FUNCTION mysql.div_float8_text(float8, text) RETURNS float8 LANGUAGE sql STABLE STRICT PARALLEL RESTRICTED
    AS 'SELECT mysql.mys_div_float8($1, mysql.str_to_double($2))';
CREATE OPERATOR mysql./ (FUNCTION = mysql.div_text_text, LEFTARG = text, RIGHTARG = text);
CREATE OPERATOR mysql./ (FUNCTION = mysql.div_text_float8, LEFTARG = text, RIGHTARG = float8);
CREATE OPERATOR mysql./ (FUNCTION = mysql.div_float8_text, LEFTARG = float8, RIGHTARG = text);
