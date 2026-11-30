-- Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
-- Portions Copyright (c) 2019-2026, Halo Tech Co.,Ltd.

SET LOCAL search_path = mysql, pg_catalog, public;

CREATE OR REPLACE FUNCTION mysql.text_pl_interval(text, pg_catalog.interval)
RETURNS timestamp without time zone
AS '$libdir/pg_mysql', 'mys_textPlInterval'
LANGUAGE C
STRICT
IMMUTABLE;

CREATE OR REPLACE FUNCTION mysql.interval_pl_text(pg_catalog.interval, text)
RETURNS timestamp without time zone
AS '$libdir/pg_mysql', 'mys_intervalPlText'
LANGUAGE C
STRICT
IMMUTABLE;

CREATE OR REPLACE FUNCTION mysql.text_mi_interval(text, pg_catalog.interval)
RETURNS timestamp without time zone
AS '$libdir/pg_mysql', 'mys_textMiInterval'
LANGUAGE C
STRICT
IMMUTABLE;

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

CREATE OR REPLACE FUNCTION mysql.char_divide_char(char, char)
RETURNS bigint
AS
$$
BEGIN
    return mysql.text_divide_text($1::text, $2::text);
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.varchar_divide_varchar(varchar, varchar)
RETURNS bigint
AS
$$
BEGIN
    return mysql.text_divide_text($1::text, $2::text);
END;
$$
LANGUAGE plpgsql;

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

CREATE OR REPLACE FUNCTION mysql.char_divide_bigint(char, bigint)
RETURNS bigint
AS
$$
BEGIN
    return mysql.text_divide_bigint($1::text, $2);
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.varchar_divide_bigint(varchar, bigint)
RETURNS bigint
AS
$$
BEGIN
    return mysql.text_divide_bigint($1::text, $2);
END;
$$
LANGUAGE plpgsql;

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

CREATE OR REPLACE FUNCTION mysql.bigint_divide_varchar(bigint, varchar)
RETURNS bigint
AS
$$
BEGIN
    return mysql.bigint_divide_text($1, $2::text);
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.bigint_divide_char(bigint, char)
RETURNS bigint
AS
$$
BEGIN
    return mysql.bigint_divide_text($1, $2::text);
END;
$$
LANGUAGE plpgsql;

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

CREATE OPERATOR mysql.- (
    FUNCTION = mysql.timestamp_minus_bigint,
    LEFTARG = timestamp,
    RIGHTARG = bigint
);

create or replace function mysql.byteaPlBytea(bytea, bytea)
returns numeric
as '$libdir/pg_mysql', 'byteaPlByteaCImp'
language c immutable strict;

create operator mysql.+ (
    function = mysql.byteaPlBytea,
    leftarg = bytea,
    rightarg = bytea
);

create or replace function mysql.byteaMiBytea(bytea, bytea)
returns numeric
as '$libdir/pg_mysql', 'byteaMiByteaCImp'
language c immutable strict;

create operator mysql.- (
    function = mysql.byteaMiBytea,
    leftarg = bytea,
    rightarg = bytea
);

create or replace function mysql.byteaMulBytea(bytea, bytea)
returns numeric
as '$libdir/pg_mysql', 'byteaMulByteaCImp'
language c immutable strict;

create operator mysql.* (
    function = mysql.byteaMulBytea,
    leftarg = bytea,
    rightarg = bytea
);

create or replace function mysql.byteaDivBytea(bytea, bytea)
returns numeric
as '$libdir/pg_mysql', 'byteaDivByteaCImp'
language c immutable strict;

create operator mysql./ (
    function = mysql.byteaDivBytea,
    leftarg = bytea,
    rightarg = bytea
);

create or replace function mysql.byteaModBytea(bytea, bytea)
returns numeric
as '$libdir/pg_mysql', 'byteaModByteaCImp'
language c immutable strict;

create operator mysql.% (
    function = mysql.byteaModBytea,
    leftarg = bytea,
    rightarg = bytea
);

create or replace function mysql.anycompatiblePlBytea(pg_catalog.anycompatible, bytea)
returns numeric
as '$libdir/pg_mysql', 'anycompatiblePlByteaCImp'
language c immutable strict;

create operator mysql.+ (
    function = mysql.anycompatiblePlBytea,
    leftarg = pg_catalog.anycompatible,
    rightarg = bytea
);

create or replace function mysql.byteaPlAnycompatible(bytea, pg_catalog.anycompatible)
returns numeric
as '$libdir/pg_mysql', 'byteaPlAnycompatibleCImp'
language c immutable strict;

create operator mysql.+ (
    function = mysql.byteaPlAnycompatible,
    leftarg = bytea,
    rightarg = pg_catalog.anycompatible
);

create or replace function mysql.anycompatibleMiBytea(pg_catalog.anycompatible, bytea)
returns numeric
as '$libdir/pg_mysql', 'anycompatibleMiByteaCImp'
language c immutable strict;

create operator mysql.- (
    function = mysql.anycompatibleMiBytea,
    leftarg = pg_catalog.anycompatible,
    rightarg = bytea
);

create or replace function mysql.byteaMiAnycompatible(bytea, pg_catalog.anycompatible)
returns numeric
as '$libdir/pg_mysql', 'byteaMiAnycompatibleCImp'
language c immutable strict;

create operator mysql.- (
    function = mysql.byteaMiAnycompatible,
    leftarg = bytea,
    rightarg = pg_catalog.anycompatible
);

create or replace function mysql.anycompatibleMulBytea(pg_catalog.anycompatible, bytea)
returns numeric
as '$libdir/pg_mysql', 'anycompatibleMulByteaCImp'
language c immutable strict;

create operator mysql.* (
    function = mysql.anycompatibleMulBytea,
    leftarg = pg_catalog.anycompatible,
    rightarg = bytea
);

create or replace function mysql.byteaMulAnycompatible(bytea, pg_catalog.anycompatible)
returns numeric
as '$libdir/pg_mysql', 'byteaMulAnycompatibleCImp'
language c immutable strict;

create operator mysql.* (
    function = mysql.byteaMulAnycompatible,
    leftarg = bytea,
    rightarg = pg_catalog.anycompatible
);

create or replace function mysql.anycompatibleDivBytea(pg_catalog.anycompatible, bytea)
returns numeric
as '$libdir/pg_mysql', 'anycompatibleDivByteaCImp'
language c immutable strict;

create operator mysql./ (
    function = mysql.anycompatibleDivBytea,
    leftarg = pg_catalog.anycompatible,
    rightarg = bytea
);

create or replace function mysql.byteaDivAnycompatible(bytea, pg_catalog.anycompatible)
returns numeric
as '$libdir/pg_mysql', 'byteaDivAnycompatibleCImp'
language c immutable strict;

create operator mysql./ (
    function = mysql.byteaDivAnycompatible,
    leftarg = bytea,
    rightarg = pg_catalog.anycompatible
);

create or replace function mysql.anycompatibleModBytea(pg_catalog.anycompatible, bytea)
returns numeric
as '$libdir/pg_mysql', 'anycompatibleModByteaCImp'
language c immutable strict;

create operator mysql.% (
    function = mysql.anycompatibleModBytea,
    leftarg = pg_catalog.anycompatible,
    rightarg = bytea
);

create or replace function mysql.byteaModAnycompatible(bytea, pg_catalog.anycompatible)
returns numeric
as '$libdir/pg_mysql', 'byteaModAnycompatibleCImp'
language c immutable strict;

create operator mysql.% (
    function = mysql.byteaModAnycompatible,
    leftarg = bytea,
    rightarg = pg_catalog.anycompatible
);

CREATE OR REPLACE FUNCTION mysql._add_bool(pg_catalog.bool)
returns pg_catalog.int2
AS
$$
BEGIN
    return $1::pg_catalog.int2;
END;
$$
immutable strict language 'plpgsql';

CREATE OPERATOR mysql.+ (
    FUNCTION = mysql._add_bool,
    RIGHTARG = pg_catalog.bool
);

CREATE OR REPLACE FUNCTION mysql._add_null(pg_catalog.text)
returns pg_catalog.int2
AS
$$
BEGIN
    raise EXCEPTION 'invalid parameters';
END;
$$
immutable strict language 'plpgsql';

CREATE OPERATOR mysql.+ (
    FUNCTION = mysql._add_null,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql._sub_bool(pg_catalog.bool)
returns pg_catalog.int2
AS
$$
BEGIN
    return 0 - $1::pg_catalog.int2;
END;
$$
immutable strict language 'plpgsql';

CREATE OPERATOR mysql.- (
    FUNCTION = mysql._sub_bool,
    RIGHTARG = pg_catalog.bool
);

CREATE OR REPLACE FUNCTION mysql._sub_null(pg_catalog.text)
returns pg_catalog.int2
AS
$$
BEGIN
    raise EXCEPTION 'invalid parameters';
END;
$$
immutable strict language 'plpgsql';

CREATE OPERATOR mysql.- (
    FUNCTION = mysql._sub_null,
    RIGHTARG = pg_catalog.text
);

CREATE OPERATOR mysql.+(
    function = mysql.text_pl_interval,
    leftarg = pg_catalog.text,
    rightarg = pg_catalog.interval
);

CREATE OPERATOR mysql.+(
    function = mysql.interval_pl_text,
    leftarg = pg_catalog.interval,
    rightarg = pg_catalog.text
);

CREATE OPERATOR mysql.-(
    function = mysql.text_mi_interval,
    leftarg = text,
    rightarg = pg_catalog.interval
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
    AS '$libdir/pg_mysql', 'mys_div_int8' LANGUAGE C STABLE STRICT PARALLEL RESTRICTED;
CREATE FUNCTION mysql.mys_div_numeric(numeric, numeric) RETURNS numeric
    AS '$libdir/pg_mysql', 'mys_div_numeric' LANGUAGE C STABLE STRICT PARALLEL RESTRICTED;
CREATE FUNCTION mysql.mys_div_float8(float8, float8) RETURNS float8
    AS '$libdir/pg_mysql', 'mys_div_float8' LANGUAGE C STABLE STRICT PARALLEL RESTRICTED;
CREATE FUNCTION mysql.mys_mod_int8(int8, int8) RETURNS int8
    AS '$libdir/pg_mysql', 'mys_mod_int8' LANGUAGE C STABLE STRICT PARALLEL RESTRICTED;
CREATE FUNCTION mysql.mys_mod_numeric(numeric, numeric) RETURNS numeric
    AS '$libdir/pg_mysql', 'mys_mod_numeric' LANGUAGE C STABLE STRICT PARALLEL RESTRICTED;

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
    LANGUAGE sql STABLE STRICT PARALLEL RESTRICTED
    AS 'SELECT trunc(mysql.mys_div_numeric($1, $2))::int8';

-- pg_mysql's string "/" returned bigint ('5'/'2' = 2); MySQL converts
-- strings to DOUBLE ('5'/'2' = 2.5)
CREATE FUNCTION mysql.str_to_double(text) RETURNS float8
    LANGUAGE sql STABLE STRICT PARALLEL RESTRICTED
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
