-- Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
-- Portions Copyright (c) 2019-2026, Halo Tech Co.,Ltd.

SET LOCAL search_path = mysql, pg_catalog, public;

CREATE OR REPLACE FUNCTION mysql.is_and_eq(arg1 mysql.smallint, arg2 mysql.smallint)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
BEGIN
    IF arg1 IS NULL THEN
        IF arg2 IS NULL THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        IF arg2 IS NULL THEN
            RETURN FALSE;
        ELSE
            IF arg1 = arg2 THEN
                RETURN TRUE;
            ELSE
                RETURN FALSE;
            END IF;
        END IF;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.is_and_eq(arg1 int, arg2 int)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
BEGIN
    IF arg1 IS NULL THEN
        IF arg2 IS NULL THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        IF arg2 IS NULL THEN
            RETURN FALSE;
        ELSE
            IF arg1 = arg2 THEN
                RETURN TRUE;
            ELSE
                RETURN FALSE;
            END IF;
        END IF;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.is_and_eq(arg1 bigint, arg2 bigint)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
BEGIN
    IF arg1 IS NULL THEN
        IF arg2 IS NULL THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        IF arg2 IS NULL THEN
            RETURN FALSE;
        ELSE
            IF arg1 = arg2 THEN
                RETURN TRUE;
            ELSE
                RETURN FALSE;
            END IF;
        END IF;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.is_and_eq(arg1 char, arg2 char)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
BEGIN
    IF arg1 IS NULL THEN
        IF arg2 IS NULL THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        IF arg2 IS NULL THEN
            RETURN FALSE;
        ELSE
            IF arg1 = arg2 THEN
                RETURN TRUE;
            ELSE
                RETURN FALSE;
            END IF;
        END IF;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.is_and_eq(arg1 varchar, arg2 varchar)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
BEGIN
    IF arg1 IS NULL THEN
        IF arg2 IS NULL THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        IF arg2 IS NULL THEN
            RETURN FALSE;
        ELSE
            IF arg1 = arg2 THEN
                RETURN TRUE;
            ELSE
                RETURN FALSE;
            END IF;
        END IF;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.is_and_eq(arg1 text, arg2 text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
BEGIN
    IF arg1 IS NULL THEN
        IF arg2 IS NULL THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        IF arg2 IS NULL THEN
            RETURN FALSE;
        ELSE
            IF arg1 = arg2 THEN
                RETURN TRUE;
            ELSE
                RETURN FALSE;
            END IF;
        END IF;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.is_and_eq(arg1 name, arg2 name)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
BEGIN
    IF arg1 IS NULL THEN
        IF arg2 IS NULL THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        IF arg2 IS NULL THEN
            RETURN FALSE;
        ELSE
            IF arg1 = arg2 THEN
                RETURN TRUE;
            ELSE
                RETURN FALSE;
            END IF;
        END IF;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.is_and_eq(arg1 time, arg2 time)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
BEGIN
    IF arg1 IS NULL THEN
        IF arg2 IS NULL THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        IF arg2 IS NULL THEN
            RETURN FALSE;
        ELSE
            IF arg1 = arg2 THEN
                RETURN TRUE;
            ELSE
                RETURN FALSE;
            END IF;
        END IF;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.is_and_eq(arg1 timestamp, arg2 timestamp)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
BEGIN
    IF arg1 IS NULL THEN
        IF arg2 IS NULL THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        IF arg2 IS NULL THEN
            RETURN FALSE;
        ELSE
            IF arg1 = arg2 THEN
                RETURN TRUE;
            ELSE
                RETURN FALSE;
            END IF;
        END IF;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.is_and_eq(arg1 date, arg2 date)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
BEGIN
    IF arg1 IS NULL THEN
        IF arg2 IS NULL THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        IF arg2 IS NULL THEN
            RETURN FALSE;
        ELSE
            IF arg1 = arg2 THEN
                RETURN TRUE;
            ELSE
                RETURN FALSE;
            END IF;
        END IF;
    END IF;
END;
$$;

CREATE OPERATOR mysql.<=> (
    FUNCTION = mysql.is_and_eq,
    LEFTARG = mysql.smallint,
    RIGHTARG = mysql.smallint
);

CREATE OPERATOR mysql.<=> (
    FUNCTION = mysql.is_and_eq,
    LEFTARG = int,
    RIGHTARG = int
);

CREATE OPERATOR mysql.<=> (
    FUNCTION = mysql.is_and_eq,
    LEFTARG = bigint,
    RIGHTARG = bigint
);

CREATE OPERATOR mysql.<=> (
    FUNCTION = mysql.is_and_eq,
    LEFTARG = char,
    RIGHTARG = char
);

CREATE OPERATOR mysql.<=> (
    FUNCTION = mysql.is_and_eq,
    LEFTARG = varchar,
    RIGHTARG = varchar
);

CREATE OPERATOR mysql.<=> (
    FUNCTION = mysql.is_and_eq,
    LEFTARG = text,
    RIGHTARG = text
);

CREATE OPERATOR mysql.<=> (
    FUNCTION = mysql.is_and_eq,
    LEFTARG = name,
    RIGHTARG = name
);

CREATE OPERATOR mysql.<=> (
    FUNCTION = mysql.is_and_eq,
    LEFTARG = time,
    RIGHTARG = time
);

CREATE OPERATOR mysql.<=> (
    FUNCTION = mysql.is_and_eq,
    LEFTARG = timestamp,
    RIGHTARG = timestamp
);

CREATE OPERATOR mysql.<=> (
    FUNCTION = mysql.is_and_eq,
    LEFTARG = date,
    RIGHTARG = date
);

CREATE OR REPLACE FUNCTION mysql.int4eqbool(int, pg_catalog.bool)
    RETURNS pg_catalog.bool LANGUAGE plpgsql STRICT AS $$
BEGIN
    IF ($1 = 1) AND ($2 = TRUE) THEN
        RETURN TRUE;
    ELSIF ($1 = 0) AND ($2 = FALSE) THEN
        RETURN TRUE;
    ELSE
        RETURN FALSE;
    END IF;
END;
$$;
CREATE OPERATOR mysql.= (
    FUNCTION = mysql.int4eqbool,
    LEFTARG = int,
    RIGHTARG = pg_catalog.bool
);

CREATE OR REPLACE FUNCTION mysql.booleqint4(pg_catalog.bool, int)
    RETURNS pg_catalog.bool LANGUAGE plpgsql STRICT AS $$
BEGIN
    IF ($1 = TRUE) AND ($2 = 1) THEN
        RETURN TRUE;
    ELSIF ($1 = FALSE) AND ($2 = 0) THEN
        RETURN TRUE;
    ELSE
        RETURN FALSE;
    END IF;
END;
$$;
CREATE OPERATOR mysql.= (
    FUNCTION = mysql.booleqint4,
    LEFTARG = pg_catalog.bool,
    RIGHTARG = int
);

CREATE OR REPLACE FUNCTION mysql.int4nebool(int, pg_catalog.bool)
    RETURNS pg_catalog.bool LANGUAGE plpgsql STRICT AS $$
BEGIN
    IF ($1 = 1) AND ($2 = TRUE) THEN
        RETURN FALSE;
    ELSIF ($1 = 0) AND ($2 = FALSE) THEN
        RETURN FALSE;
    ELSE
        RETURN TRUE;
    END IF;
END;
$$;
CREATE OPERATOR mysql.<> (
    FUNCTION = mysql.int4nebool,
    LEFTARG = int,
    RIGHTARG = pg_catalog.bool
);

CREATE OR REPLACE FUNCTION mysql.boolneint4(pg_catalog.bool, int)
    RETURNS pg_catalog.bool LANGUAGE plpgsql STRICT AS $$
BEGIN
    IF ($1 = TRUE) AND ($2 = 1) THEN
        RETURN FALSE;
    ELSIF ($1 = FALSE) AND ($2 = 0) THEN
        RETURN FALSE;
    ELSE
        RETURN TRUE;
    END IF;
END;
$$;
CREATE OPERATOR mysql.<> (
    FUNCTION = mysql.boolneint4,
    LEFTARG = pg_catalog.bool,
    RIGHTARG = int
);

CREATE OR REPLACE FUNCTION mysql.int8eqbool(bigint, pg_catalog.bool)
    RETURNS pg_catalog.bool LANGUAGE plpgsql STRICT AS $$
BEGIN
    IF ($1 = 1) AND ($2 = TRUE) THEN
        RETURN TRUE;
    ELSIF ($1 = 0) AND ($2 = FALSE) THEN
        RETURN TRUE;
    ELSE
        RETURN FALSE;
    END IF;
END;
$$;
CREATE OPERATOR mysql.= (
    FUNCTION = mysql.int8eqbool,
    LEFTARG = bigint,
    RIGHTARG = pg_catalog.bool
);

CREATE OR REPLACE FUNCTION mysql.booleqint8(pg_catalog.bool, bigint)
    RETURNS pg_catalog.bool LANGUAGE plpgsql STRICT AS $$
BEGIN
    IF ($1 = TRUE) AND ($2 = 1) THEN
        RETURN TRUE;
    ELSIF ($1 = FALSE) AND ($2 = 0) THEN
        RETURN TRUE;
    ELSE
        RETURN FALSE;
    END IF;
END;
$$;
CREATE OPERATOR mysql.= (
    FUNCTION = mysql.booleqint8,
    LEFTARG = pg_catalog.bool,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.int8nebool(bigint, pg_catalog.bool)
    RETURNS pg_catalog.bool LANGUAGE plpgsql STRICT AS $$
BEGIN
    IF ($1 = 1) AND ($2 = TRUE) THEN
        RETURN FALSE;
    ELSIF ($1 = 0) AND ($2 = FALSE) THEN
        RETURN FALSE;
    ELSE
        RETURN TRUE;
    END IF;
END;
$$;
CREATE OPERATOR mysql.<> (
    FUNCTION = mysql.int8nebool,
    LEFTARG = bigint,
    RIGHTARG = pg_catalog.bool
);

CREATE OR REPLACE FUNCTION mysql.boolneint8(pg_catalog.bool, bigint)
    RETURNS pg_catalog.bool LANGUAGE plpgsql STRICT AS $$
BEGIN
    IF ($1 = TRUE) AND ($2 = 1) THEN
        RETURN FALSE;
    ELSIF ($1 = FALSE) AND ($2 = 0) THEN
        RETURN FALSE;
    ELSE
        RETURN TRUE;
    END IF;
END;
$$;
CREATE OPERATOR mysql.<> (
    FUNCTION = mysql.boolneint8,
    LEFTARG = pg_catalog.bool,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.convert_digit_text_to_text_for_mysql(text) RETURNS text
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'convert_digit_text_to_text_for_mysql';

CREATE OR REPLACE FUNCTION mysql.convert_text_to_digit_text_for_mysql(text) RETURNS text
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'convert_text_to_digit_text_for_mysql';

-- operators for text and smallint
CREATE OR REPLACE FUNCTION mysql.smallintbgtext(mysql.smallint, text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 mysql.smallint;
    tmp2 mysql.smallint;
BEGIN
    IF $1 IS NOT NULL AND $2 IS NOT NULL THEN
        tmp1 = $1;
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::mysql.smallint;
        IF tmp1 > tmp2 THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END
$$;

-- operators for text and integer
CREATE OR REPLACE FUNCTION mysql.integerbgtext(integer, text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 integer;
    tmp2 integer;
BEGIN
    IF $1 IS NOT NULL AND $2 IS NOT NULL THEN
        tmp1 = $1;
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::integer;
        IF tmp1 > tmp2 THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END
$$;

-- operators for text and bigint
CREATE OR REPLACE FUNCTION mysql.bigintbgtext(bigint, text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 bigint;
    tmp2 bigint;
BEGIN
    IF $1 IS NOT NULL AND $2 IS NOT NULL THEN
        tmp1 = $1;
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::bigint;
        IF tmp1 > tmp2 THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END
$$;

CREATE OR REPLACE FUNCTION mysql.textbgsmallint(text, mysql.smallint)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 mysql.smallint;
    tmp2 mysql.smallint;
BEGIN
    IF $1 IS NOT NULL AND $2 IS NOT NULL THEN
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::mysql.smallint;
        tmp2 = $2;
        IF tmp1 > tmp2 THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END
$$;

CREATE OR REPLACE FUNCTION mysql.textbginteger(text, integer)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 integer;
    tmp2 integer;
BEGIN
    IF $1 IS NOT NULL AND $2 IS NOT NULL THEN
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::integer;
        tmp2 = $2;
        IF tmp1 > tmp2 THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END
$$;

CREATE OR REPLACE FUNCTION mysql.textbgbigint(text, bigint)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 bigint;
    tmp2 bigint;
BEGIN
    IF $1 IS NOT NULL AND $2 IS NOT NULL THEN
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::bigint;
        tmp2 = $2;
        IF tmp1 > tmp2 THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END
$$;

CREATE OR REPLACE FUNCTION mysql.smallintbgeqtext(mysql.smallint, text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 mysql.smallint;
    tmp2 mysql.smallint;
BEGIN
    IF $1 IS NOT NULL AND $2 IS NOT NULL THEN
        tmp1 = $1;
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::mysql.smallint;
        IF tmp1 >= tmp2 THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END
$$;

CREATE OR REPLACE FUNCTION mysql.integerbgeqtext(integer, text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 integer;
    tmp2 integer;
BEGIN
    IF $1 IS NOT NULL AND $2 IS NOT NULL THEN
        tmp1 = $1;
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::integer;
        IF tmp1 >= tmp2 THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END
$$;

CREATE OR REPLACE FUNCTION mysql.bigintbgeqtext(bigint, text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 bigint;
    tmp2 bigint;
BEGIN
    IF $1 IS NOT NULL AND $2 IS NOT NULL THEN
        tmp1 = $1;
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::bigint;
        IF tmp1 >= tmp2 THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END
$$;

CREATE OR REPLACE FUNCTION mysql.textbgeqsmallint(text, mysql.smallint)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 mysql.smallint;
    tmp2 mysql.smallint;
BEGIN
    IF $1 IS NOT NULL AND $2 IS NOT NULL THEN
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::mysql.smallint;
        tmp2 = $2;
        IF tmp1 >= tmp2 THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END
$$;

CREATE OR REPLACE FUNCTION mysql.textbgeqinteger(text, integer)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 integer;
    tmp2 integer;
BEGIN
    IF $1 IS NOT NULL AND $2 IS NOT NULL THEN
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::integer;
        tmp2 = $2;
        IF tmp1 >= tmp2 THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END
$$;

CREATE OR REPLACE FUNCTION mysql.textbgeqbigint(text, bigint)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 bigint;
    tmp2 bigint;
BEGIN
    IF $1 IS NOT NULL AND $2 IS NOT NULL THEN
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::bigint;
        tmp2 = $2;
        IF tmp1 >= tmp2 THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END
$$;

CREATE OR REPLACE FUNCTION mysql.smallintletext(mysql.smallint, text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 mysql.smallint;
    tmp2 mysql.smallint;
BEGIN
    IF $1 IS NOT NULL AND $2 IS NOT NULL THEN
        tmp1 = $1;
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::mysql.smallint;
        IF tmp1 < tmp2 THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END
$$;

CREATE OR REPLACE FUNCTION mysql.integerletext(integer, text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 integer;
    tmp2 integer;
BEGIN
    IF $1 IS NOT NULL AND $2 IS NOT NULL THEN
        tmp1 = $1;
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::integer;
        IF tmp1 < tmp2 THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END
$$;

CREATE OR REPLACE FUNCTION mysql.bigintletext(bigint, text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 bigint;
    tmp2 bigint;
BEGIN
    IF $1 IS NOT NULL AND $2 IS NOT NULL THEN
        tmp1 = $1;
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::bigint;
        IF tmp1 < tmp2 THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END
$$;

CREATE OR REPLACE FUNCTION mysql.textlesmallint(text, mysql.smallint)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 mysql.smallint;
    tmp2 mysql.smallint;
BEGIN
    IF $1 IS NOT NULL AND $2 IS NOT NULL THEN
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::mysql.smallint;
        tmp2 = $2;
        IF tmp1 < tmp2 THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END
$$;

CREATE OR REPLACE FUNCTION mysql.textleinteger(text, integer)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 integer;
    tmp2 integer;
BEGIN
    IF $1 IS NOT NULL AND $2 IS NOT NULL THEN
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::integer;
        tmp2 = $2;
        IF tmp1 < tmp2 THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END
$$;

CREATE OR REPLACE FUNCTION mysql.textlebigint(text, bigint)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 bigint;
    tmp2 bigint;
BEGIN
    IF $1 IS NOT NULL AND $2 IS NOT NULL THEN
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::bigint;
        tmp2 = $2;
        IF tmp1 < tmp2 THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END
$$;

CREATE OR REPLACE FUNCTION mysql.smallintleeqtext(mysql.smallint, text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 mysql.smallint;
    tmp2 mysql.smallint;
BEGIN
    IF $1 IS NOT NULL AND $2 IS NOT NULL THEN
        tmp1 = $1;
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::mysql.smallint;
        IF tmp1 <= tmp2 THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END
$$;

CREATE OR REPLACE FUNCTION mysql.integerleeqtext(integer, text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 integer;
    tmp2 integer;
BEGIN
    IF $1 IS NOT NULL AND $2 IS NOT NULL THEN
        tmp1 = $1;
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::integer;
        IF tmp1 <= tmp2 THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END
$$;

CREATE OR REPLACE FUNCTION mysql.bigintleeqtext(bigint, text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 bigint;
    tmp2 bigint;
BEGIN
    IF $1 IS NOT NULL AND $2 IS NOT NULL THEN
        tmp1 = $1;
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::bigint;
        IF tmp1 <= tmp2 THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END
$$;

CREATE OR REPLACE FUNCTION mysql.textleeqsmallint(text, mysql.smallint)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 mysql.smallint;
    tmp2 mysql.smallint;
BEGIN
    IF $1 IS NOT NULL AND $2 IS NOT NULL THEN
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::mysql.smallint;
        tmp2 = $2;
        IF tmp1 <= tmp2 THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END
$$;

CREATE OR REPLACE FUNCTION mysql.textleeqinteger(text, integer)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 integer;
    tmp2 integer;
BEGIN
    IF $1 IS NOT NULL AND $2 IS NOT NULL THEN
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::integer;
        tmp2 = $2;
        IF tmp1 <= tmp2 THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END
$$;

CREATE OR REPLACE FUNCTION mysql.textleeqbigint(text, bigint)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 bigint;
    tmp2 bigint;
BEGIN
    IF $1 IS NOT NULL AND $2 IS NOT NULL THEN
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::bigint;
        tmp2 = $2;
        IF tmp1 <= tmp2 THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END
$$;

CREATE OR REPLACE FUNCTION mysql.numericeqtext(numeric, text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    IF $1 IS NOT NULL AND $2 IS NOT NULL THEN
        tmp1 = mysql.convert_digit_text_to_text_for_mysql($1::text);
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2);
        IF tmp1 = tmp2 THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END
$$;
CREATE OPERATOR mysql.= (
    FUNCTION = mysql.numericeqtext,
    LEFTARG = numeric,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.timeeqtext(time, text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
BEGIN
    RETURN $1 = str_to_date($2, '%H:%i:%s');
END
$$;

CREATE OR REPLACE FUNCTION mysql.dateeqtext(date, text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
BEGIN
    RETURN $1 = str_to_date($2, '%Y-%m-%d');
END
$$;

CREATE OR REPLACE FUNCTION mysql.timestampeqtext(timestamp, text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
BEGIN
    RETURN $1 = str_to_date($2, '%Y-%m-%d %H:%i:%s');
END
$$;

CREATE OR REPLACE FUNCTION mysql.texteqtime(text, time)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
BEGIN
    RETURN str_to_date($1, '%H:%i:%s') = $2;
END
$$;

CREATE OR REPLACE FUNCTION mysql.texteqdate(text, date)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
BEGIN
    RETURN (str_to_date($1, '%Y-%m-%d')) = $2;
END
$$;

CREATE OR REPLACE FUNCTION mysql.texteqtimestamp(text, timestamp)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
BEGIN
    RETURN str_to_date($1, '%Y-%m-%d %H:%i:%s') = $2;
END
$$;

CREATE OR REPLACE FUNCTION mysql.textne(text, text) RETURNS pg_catalog.bool
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'textne_mys';

CREATE OR REPLACE FUNCTION mysql.numericnetext(numeric, text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    IF $1 IS NOT NULL AND $2 IS NOT NULL THEN
        tmp1 = mysql.convert_digit_text_to_text_for_mysql($1::text);
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2);
        IF tmp1 != tmp2 THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END
$$;
CREATE OPERATOR mysql.!= (
    FUNCTION = mysql.numericnetext,
    LEFTARG = numeric,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.timenetext(time, text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
BEGIN
    RETURN $1 != str_to_date($2, '%H:%i:%s');
END
$$;

CREATE OR REPLACE FUNCTION mysql.datenetext(date, text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
BEGIN
    RETURN $1 != str_to_date($2, '%Y-%m-%d');
END
$$;

CREATE OR REPLACE FUNCTION mysql.timestampnetext(timestamp, text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
BEGIN
    RETURN $1 != str_to_date($2, '%Y-%m-%d %H:%i:%s');
END
$$;

CREATE OR REPLACE FUNCTION mysql.textnenumeric(text, numeric)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    IF $1 IS NOT NULL AND $2 IS NOT NULL THEN
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1);
        tmp2 = mysql.convert_digit_text_to_text_for_mysql($2::text);
        IF tmp1 != tmp2 THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END
$$;
CREATE OPERATOR mysql.!= (
    FUNCTION = mysql.textnenumeric,
    LEFTARG = text,
    RIGHTARG = numeric
);

CREATE OR REPLACE FUNCTION mysql.textlenumeric(text, numeric)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 numeric;
    tmp2 numeric;
BEGIN
    IF $1 IS NOT NULL AND $2 IS NOT NULL THEN
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::numeric;
        tmp2 = $2;
        IF tmp1 < tmp2 THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END
$$;

CREATE OR REPLACE FUNCTION mysql.textleeqnumeric(text, numeric)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 numeric;
    tmp2 numeric;
BEGIN
    IF $1 IS NOT NULL AND $2 IS NOT NULL THEN
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::numeric;
        tmp2 = $2;
        IF tmp1 <= tmp2 THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END
$$;

CREATE OR REPLACE FUNCTION mysql.textbgnumeric(text, numeric)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 numeric;
    tmp2 numeric;
BEGIN
    IF $1 IS NOT NULL AND $2 IS NOT NULL THEN
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::numeric;
        tmp2 = $2;
        IF tmp1 > tmp2 THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END
$$;

CREATE OR REPLACE FUNCTION mysql.textbgeqnumeric(text, numeric)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 numeric;
    tmp2 numeric;
BEGIN
    IF $1 IS NOT NULL AND $2 IS NOT NULL THEN
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::numeric;
        tmp2 = $2;
        IF tmp1 >= tmp2 THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END
$$;

CREATE OR REPLACE FUNCTION mysql.numericletext(numeric, text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 numeric;
    tmp2 numeric;
BEGIN
    IF $1 IS NOT NULL AND $2 IS NOT NULL THEN
        tmp1 = $1;
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::numeric;
        IF tmp1 < tmp2 THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END
$$;

CREATE OR REPLACE FUNCTION mysql.numericleeqtext(numeric, text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 numeric;
    tmp2 numeric;
BEGIN
    IF $1 IS NOT NULL AND $2 IS NOT NULL THEN
        tmp1 = $1;
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::numeric;
        IF tmp1 <= tmp2 THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END
$$;

CREATE OR REPLACE FUNCTION mysql.numericbgtext(numeric, text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 numeric;
    tmp2 numeric;
BEGIN
    IF $1 IS NOT NULL AND $2 IS NOT NULL THEN
        tmp1 = $1;
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::numeric;
        IF tmp1 > tmp2 THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END
$$;

CREATE OR REPLACE FUNCTION mysql.numericbgeqtext(numeric, text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 numeric;
    tmp2 numeric;
BEGIN
    IF $1 IS NOT NULL AND $2 IS NOT NULL THEN
        tmp1 = $1;
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::numeric;
        IF tmp1 >= tmp2 THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END
$$;

CREATE OR REPLACE FUNCTION mysql.textnetime(text, time)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
BEGIN
    RETURN str_to_date($1, '%H:%i:%s') != $2;
END
$$;

CREATE OR REPLACE FUNCTION mysql.textnedate(text, date)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
BEGIN
    RETURN str_to_date($1, '%Y-%m-%d') != $2;
END
$$;

CREATE OR REPLACE FUNCTION mysql.textnetimestamp(text, timestamp)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
BEGIN
    RETURN str_to_date($1, '%Y-%m-%d %H:%i:%s') != $2;
END
$$;

-- Compare DATE_FORMAT specifiers case-sensitively.
CREATE OR REPLACE FUNCTION mysql.char_eq_char_for_date_format(character, character) RETURNS pg_catalog.bool
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'char_eq_char_for_date_format';

-- operators for text and numeric
CREATE OR REPLACE FUNCTION mysql.texteqnumeric(text, numeric)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 numeric;
    tmp2 numeric;
BEGIN
    IF $1 IS NOT NULL AND $2 IS NOT NULL THEN
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::numeric;
        tmp2 = $2;
        IF tmp1 = tmp2 THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END
$$;

CREATE OPERATOR mysql.=# (
    FUNCTION = mysql.char_eq_char_for_date_format,
    LEFTARG = character,
    RIGHTARG = character
);

CREATE OPERATOR mysql.= (
    FUNCTION = mysql.texteqnumeric,
    LEFTARG = text,
    RIGHTARG = numeric
);

CREATE OPERATOR mysql.< (
    FUNCTION = mysql.textlenumeric,
    LEFTARG = text,
    RIGHTARG = numeric
);

CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.textleeqnumeric,
    LEFTARG = text,
    RIGHTARG = numeric
);

CREATE OPERATOR mysql.> (
    FUNCTION = mysql.textbgnumeric,
    LEFTARG = text,
    RIGHTARG = numeric
);

CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.textbgeqnumeric,
    LEFTARG = text,
    RIGHTARG = numeric
);

CREATE OPERATOR mysql.< (
    FUNCTION = mysql.numericletext,
    LEFTARG = numeric,
    RIGHTARG = text
);

CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.numericleeqtext,
    LEFTARG = numeric,
    RIGHTARG = text
);

CREATE OPERATOR mysql.> (
    FUNCTION = mysql.numericbgtext,
    LEFTARG = numeric,
    RIGHTARG = text
);

CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.numericbgeqtext,
    LEFTARG = numeric,
    RIGHTARG = text
);

CREATE OPERATOR mysql.> (
    FUNCTION = mysql.smallintbgtext,
    LEFTARG = mysql.smallint,
    RIGHTARG = text
);

CREATE OPERATOR mysql.> (
    FUNCTION = mysql.textbgsmallint,
    LEFTARG = text,
    RIGHTARG = mysql.smallint
);

CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.smallintbgeqtext,
    LEFTARG = mysql.smallint,
    RIGHTARG = text
);

CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.textbgeqsmallint,
    LEFTARG = text,
    RIGHTARG = mysql.smallint
);

CREATE OPERATOR mysql.< (
    FUNCTION = mysql.smallintletext,
    LEFTARG = mysql.smallint,
    RIGHTARG = text
);

CREATE OPERATOR mysql.< (
    FUNCTION = mysql.textlesmallint,
    LEFTARG = text,
    RIGHTARG = mysql.smallint
);

CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.smallintleeqtext,
    LEFTARG = mysql.smallint,
    RIGHTARG = text
);

CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.textleeqsmallint,
    LEFTARG = text,
    RIGHTARG = mysql.smallint
);

CREATE OPERATOR mysql.> (
    FUNCTION = mysql.integerbgtext,
    LEFTARG = integer,
    RIGHTARG = text
);

CREATE OPERATOR mysql.> (
    FUNCTION = mysql.textbginteger,
    LEFTARG = text,
    RIGHTARG = integer
);

CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.integerbgeqtext,
    LEFTARG = integer,
    RIGHTARG = text
);

CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.textbgeqinteger,
    LEFTARG = text,
    RIGHTARG = integer
);

CREATE OPERATOR mysql.< (
    FUNCTION = mysql.integerletext,
    LEFTARG = integer,
    RIGHTARG = text
);

CREATE OPERATOR mysql.< (
    FUNCTION = mysql.textleinteger,
    LEFTARG = text,
    RIGHTARG = integer
);

CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.integerleeqtext,
    LEFTARG = integer,
    RIGHTARG = text
);

CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.textleeqinteger,
    LEFTARG = text,
    RIGHTARG = integer
);

CREATE OPERATOR mysql.> (
    FUNCTION = mysql.bigintbgtext,
    LEFTARG = bigint,
    RIGHTARG = text
);

CREATE OPERATOR mysql.> (
    FUNCTION = mysql.textbgbigint,
    LEFTARG = text,
    RIGHTARG = bigint
);

CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.bigintbgeqtext,
    LEFTARG = bigint,
    RIGHTARG = text
);

CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.textbgeqbigint,
    LEFTARG = text,
    RIGHTARG = bigint
);

CREATE OPERATOR mysql.< (
    FUNCTION = mysql.bigintletext,
    LEFTARG = bigint,
    RIGHTARG = text
);

CREATE OPERATOR mysql.< (
    FUNCTION = mysql.textlebigint,
    LEFTARG = text,
    RIGHTARG = bigint
);

CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.bigintleeqtext,
    LEFTARG = bigint,
    RIGHTARG = text
);

CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.textleeqbigint,
    LEFTARG = text,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.byteagtbytea(bytea, bytea) RETURNS pg_catalog.bool
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'byteaGtByteaCImp';

CREATE OPERATOR mysql.> (
    FUNCTION = mysql.byteagtbytea,
    LEFTARG = bytea,
    RIGHTARG = bytea
);

CREATE OR REPLACE FUNCTION mysql.byteagebytea(bytea, bytea) RETURNS pg_catalog.bool
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'byteaGeByteaCImp';

CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.byteagebytea,
    LEFTARG = bytea,
    RIGHTARG = bytea
);

CREATE OR REPLACE FUNCTION mysql.bytealtbytea(bytea, bytea) RETURNS pg_catalog.bool
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'byteaLtByteaCImp';

CREATE OPERATOR mysql.< (
    FUNCTION = mysql.bytealtbytea,
    LEFTARG = bytea,
    RIGHTARG = bytea
);

CREATE OR REPLACE FUNCTION mysql.bytealebytea(bytea, bytea) RETURNS pg_catalog.bool
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'byteaLeByteaCImp';

CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.bytealebytea,
    LEFTARG = bytea,
    RIGHTARG = bytea
);

CREATE OR REPLACE FUNCTION mysql.anycompatibleeqbytea(pg_catalog.anycompatible, bytea)
    RETURNS pg_catalog.bool LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'anycompatibleEqByteaCImp';

CREATE OPERATOR mysql.= (
    FUNCTION = mysql.anycompatibleeqbytea,
    LEFTARG = pg_catalog.anycompatible,
    RIGHTARG = bytea
);

CREATE OR REPLACE FUNCTION mysql.byteaeqanycompatible(bytea, pg_catalog.anycompatible)
    RETURNS pg_catalog.bool LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'byteaEqAnycompatibleCImp';

CREATE OPERATOR mysql.= (
    FUNCTION = mysql.byteaeqanycompatible,
    LEFTARG = bytea,
    RIGHTARG = pg_catalog.anycompatible
);

CREATE OR REPLACE FUNCTION mysql.anycompatiblenebytea(pg_catalog.anycompatible, bytea)
    RETURNS pg_catalog.bool LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'anycompatibleNeByteaCImp';

CREATE OPERATOR mysql.<> (
    FUNCTION = mysql.anycompatiblenebytea,
    LEFTARG = pg_catalog.anycompatible,
    RIGHTARG = bytea
);

CREATE OR REPLACE FUNCTION mysql.byteaneanycompatible(bytea, pg_catalog.anycompatible)
    RETURNS pg_catalog.bool LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'byteaNeAnycompatibleCImp';

CREATE OPERATOR mysql.<> (
    FUNCTION = mysql.byteaneanycompatible,
    LEFTARG = bytea,
    RIGHTARG = pg_catalog.anycompatible
);

CREATE OR REPLACE FUNCTION mysql.anycompatiblegtbytea(pg_catalog.anycompatible, bytea)
    RETURNS pg_catalog.bool LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'anycompatibleGtByteaCImp';

CREATE OPERATOR mysql.> (
    FUNCTION = mysql.anycompatiblegtbytea,
    LEFTARG = pg_catalog.anycompatible,
    RIGHTARG = bytea
);

CREATE OR REPLACE FUNCTION mysql.byteagtanycompatible(bytea, pg_catalog.anycompatible)
    RETURNS pg_catalog.bool LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'byteaGtAnycompatibleCImp';

CREATE OPERATOR mysql.> (
    FUNCTION = mysql.byteagtanycompatible,
    LEFTARG = bytea,
    RIGHTARG = pg_catalog.anycompatible
);

CREATE OR REPLACE FUNCTION mysql.anycompatiblegebytea(pg_catalog.anycompatible, bytea)
    RETURNS pg_catalog.bool LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'anycompatibleGeByteaCImp';

CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.anycompatiblegebytea,
    LEFTARG = pg_catalog.anycompatible,
    RIGHTARG = bytea
);

CREATE OR REPLACE FUNCTION mysql.byteageanycompatible(bytea, pg_catalog.anycompatible)
    RETURNS pg_catalog.bool LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'byteaGeAnycompatibleCImp';

CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.byteageanycompatible,
    LEFTARG = bytea,
    RIGHTARG = pg_catalog.anycompatible
);

CREATE OR REPLACE FUNCTION mysql.anycompatibleltbytea(pg_catalog.anycompatible, bytea)
    RETURNS pg_catalog.bool LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'anycompatibleLtByteaCImp';

CREATE OPERATOR mysql.< (
    FUNCTION = mysql.anycompatibleltbytea,
    LEFTARG = pg_catalog.anycompatible,
    RIGHTARG = bytea
);

CREATE OR REPLACE FUNCTION mysql.bytealtanycompatible(bytea, pg_catalog.anycompatible)
    RETURNS pg_catalog.bool LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'byteaLtAnycompatibleCImp';

CREATE OPERATOR mysql.< (
    FUNCTION = mysql.bytealtanycompatible,
    LEFTARG = bytea,
    RIGHTARG = pg_catalog.anycompatible
);

CREATE OR REPLACE FUNCTION mysql.anycompatiblelebytea(pg_catalog.anycompatible, bytea)
    RETURNS pg_catalog.bool LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'anycompatibleLeByteaCImp';

CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.anycompatiblelebytea,
    LEFTARG = pg_catalog.anycompatible,
    RIGHTARG = bytea
);

CREATE OR REPLACE FUNCTION mysql.bytealeanycompatible(bytea, pg_catalog.anycompatible)
    RETURNS pg_catalog.bool LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'byteaLeAnycompatibleCImp';

CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.bytealeanycompatible,
    LEFTARG = bytea,
    RIGHTARG = pg_catalog.anycompatible
);

CREATE OR REPLACE FUNCTION mysql.bit_eq_boolean(pg_catalog.bit, pg_catalog.bool)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
BEGIN
    IF $2 = TRUE THEN
        IF pg_catalog.int8($1) = 1 THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        IF pg_catalog.int8($1) = 0 THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    END IF;
END;
$$;
CREATE OPERATOR mysql.= (
    FUNCTION = mysql.bit_eq_boolean,
    LEFTARG = pg_catalog.bit,
    RIGHTARG = pg_catalog.bool
);

CREATE OR REPLACE FUNCTION mysql.boolean_eq_bit(pg_catalog.bool, pg_catalog.bit)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
BEGIN
    IF $1 = TRUE THEN
        IF pg_catalog.int8($2) = 1 THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        IF pg_catalog.int8($2) = 0 THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    END IF;
END;
$$;
CREATE OPERATOR mysql.= (
    FUNCTION = mysql.boolean_eq_bit,
    LEFTARG = pg_catalog.bool,
    RIGHTARG = pg_catalog.bit
);

CREATE OR REPLACE FUNCTION mysql.varbit_eq_boolean(pg_catalog.varbit, pg_catalog.bool)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
BEGIN
    IF $2 = TRUE THEN
        IF pg_catalog.int8($1) = 1 THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        IF pg_catalog.int8($1) = 0 THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    END IF;
END;
$$;
CREATE OPERATOR mysql.= (
    FUNCTION = mysql.varbit_eq_boolean,
    LEFTARG = pg_catalog.varbit,
    RIGHTARG = pg_catalog.bool
);

CREATE OR REPLACE FUNCTION mysql.boolean_eq_varbit(pg_catalog.bool, pg_catalog.varbit)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
BEGIN
    IF $1 = TRUE THEN
        IF pg_catalog.int8($2) = 1 THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        IF pg_catalog.int8($2) = 0 THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    END IF;
END;
$$;
CREATE OPERATOR mysql.= (
    FUNCTION = mysql.boolean_eq_varbit,
    LEFTARG = pg_catalog.bool,
    RIGHTARG = pg_catalog.varbit
);

CREATE OR REPLACE FUNCTION mysql.int2eqbool(pg_catalog.int2, pg_catalog.bool)
    RETURNS pg_catalog.bool LANGUAGE plpgsql STRICT AS $$
BEGIN
    IF ($1 = 1) AND ($2 = TRUE) THEN
        RETURN TRUE;
    ELSIF ($1 = 0) AND ($2 = FALSE) THEN
        RETURN TRUE;
    ELSE
        RETURN FALSE;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.booleqint2(pg_catalog.bool, pg_catalog.int2)
    RETURNS pg_catalog.bool LANGUAGE plpgsql STRICT AS $$
BEGIN
    IF ($1 = TRUE) AND ($2 = 1) THEN
        RETURN TRUE;
    ELSIF ($1 = FALSE) AND ($2 = 0) THEN
        RETURN TRUE;
    ELSE
        RETURN FALSE;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.int2nebool(pg_catalog.int2, pg_catalog.bool)
    RETURNS pg_catalog.bool LANGUAGE plpgsql STRICT AS $$
BEGIN
    IF ($1 = 1) AND ($2 = TRUE) THEN
        RETURN FALSE;
    ELSIF ($1 = 0) AND ($2 = FALSE) THEN
        RETURN FALSE;
    ELSE
        RETURN TRUE;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.boolneint2(pg_catalog.bool, pg_catalog.int2)
    RETURNS pg_catalog.bool LANGUAGE plpgsql STRICT AS $$
BEGIN
    IF ($1 = TRUE) AND ($2 = 1) THEN
        RETURN FALSE;
    ELSIF ($1 = FALSE) AND ($2 = 0) THEN
        RETURN FALSE;
    ELSE
        RETURN TRUE;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.varbit_eq_int4(pg_catalog.varbit, pg_catalog.int4)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
BEGIN
    IF pg_catalog.int8($1) = $2::pg_catalog.int8 THEN
        RETURN TRUE;
    ELSE
        RETURN FALSE;
    END IF;
END;
$$;
CREATE OPERATOR mysql.= (
    FUNCTION = mysql.varbit_eq_int4,
    LEFTARG = pg_catalog.varbit,
    RIGHTARG = pg_catalog.int4
);

CREATE OR REPLACE FUNCTION mysql.int4_eq_varbit(pg_catalog.int4, pg_catalog.varbit)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
BEGIN
    IF $1::pg_catalog.int8 = pg_catalog.int8($2) THEN
        RETURN TRUE;
    ELSE
        RETURN FALSE;
    END IF;
END;
$$;
CREATE OPERATOR mysql.= (
    FUNCTION = mysql.int4_eq_varbit,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.varbit
);

CREATE OR REPLACE FUNCTION mysql.varbit_eq_int2(pg_catalog.varbit, pg_catalog.int2)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
BEGIN
    IF pg_catalog.int8($1) = $2::pg_catalog.int8 THEN
        RETURN TRUE;
    ELSE
        RETURN FALSE;
    END IF;
END;
$$;
CREATE OPERATOR mysql.= (
    FUNCTION = mysql.varbit_eq_int2,
    LEFTARG = pg_catalog.varbit,
    RIGHTARG = pg_catalog.int2
);

CREATE OR REPLACE FUNCTION mysql.int2_eq_varbit(pg_catalog.int2, pg_catalog.varbit)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
BEGIN
    IF $1::pg_catalog.int8 = pg_catalog.int8($2) THEN
        RETURN TRUE;
    ELSE
        RETURN FALSE;
    END IF;
END;
$$;
CREATE OPERATOR mysql.= (
    FUNCTION = mysql.int2_eq_varbit,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.varbit
);

CREATE OR REPLACE FUNCTION mysql.varbit_eq_int8(pg_catalog.varbit, pg_catalog.int8)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
BEGIN
    IF pg_catalog.int8($1) = $2 THEN
        RETURN TRUE;
    ELSE
        RETURN FALSE;
    END IF;
END;
$$;
CREATE OPERATOR mysql.= (
    FUNCTION = mysql.varbit_eq_int8,
    LEFTARG = pg_catalog.varbit,
    RIGHTARG = pg_catalog.int8
);

CREATE OR REPLACE FUNCTION mysql.int8_eq_varbit(pg_catalog.int8, pg_catalog.varbit)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
BEGIN
    IF $1 = pg_catalog.int8($2) THEN
        RETURN TRUE;
    ELSE
        RETURN FALSE;
    END IF;
END;
$$;
CREATE OPERATOR mysql.= (
    FUNCTION = mysql.int8_eq_varbit,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.varbit
);

CREATE OPERATOR mysql.= (
    FUNCTION = mysql.int2eqbool,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.bool
);

CREATE OPERATOR mysql.= (
    FUNCTION = mysql.booleqint2,
    LEFTARG = pg_catalog.bool,
    RIGHTARG = pg_catalog.int2
);

CREATE OPERATOR mysql.<> (
    FUNCTION = mysql.int2nebool,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.bool
);

CREATE OPERATOR mysql.<> (
    FUNCTION = mysql.boolneint2,
    LEFTARG = pg_catalog.bool,
    RIGHTARG = pg_catalog.int2
);

CREATE OR REPLACE FUNCTION mysql.timestamp_gt_text(pg_catalog.timestamp, pg_catalog.text)
    RETURNS pg_catalog.bool LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'mys_timestampGtText';

CREATE OR REPLACE FUNCTION mysql.timestamptz_gt_text(pg_catalog.timestamptz, pg_catalog.text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 pg_catalog.text;
    tmp2 pg_catalog.timestamptz;
BEGIN
    tmp2 := $2::pg_catalog.timestamptz;
    RETURN ($1 > tmp2);

    EXCEPTION
        WHEN OTHERS THEN
            tmp1 := $1::pg_catalog.text;
            RETURN (tmp1 > $2);
END
$$;

CREATE OPERATOR mysql.> (
    FUNCTION = mysql.timestamptz_gt_text,
    LEFTARG = pg_catalog.timestamptz,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.timestamp_ge_text(pg_catalog.timestamp, pg_catalog.text)
    RETURNS pg_catalog.bool LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'mys_timestampGeText';

CREATE OR REPLACE FUNCTION mysql.timestamp_lt_text(pg_catalog.timestamp, pg_catalog.text)
    RETURNS pg_catalog.bool LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'mys_timestampLtText';

CREATE OR REPLACE FUNCTION mysql.timestamp_le_text(pg_catalog.timestamp, pg_catalog.text)
    RETURNS pg_catalog.bool LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'mys_timestampLeText';

CREATE OR REPLACE FUNCTION mysql.timestamp_eq_text(pg_catalog.timestamp, pg_catalog.text)
    RETURNS pg_catalog.bool LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'mys_timestampEqText';

CREATE OR REPLACE FUNCTION mysql.timestamp_ne_text(pg_catalog.timestamp, pg_catalog.text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 pg_catalog.text;
    tmp2 pg_catalog.timestamp;
BEGIN
    tmp2 := $2::pg_catalog.timestamp;
    RETURN ($1 != tmp2);

    EXCEPTION
        WHEN OTHERS THEN
            tmp1 := $1::pg_catalog.text;
            RETURN (tmp1 != $2);
END
$$;

CREATE OPERATOR mysql.!= (
    FUNCTION = mysql.timestamp_ne_text,
    LEFTARG = pg_catalog.timestamp,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.timestamptz_ge_text(pg_catalog.timestamptz, pg_catalog.text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 pg_catalog.text;
    tmp2 pg_catalog.timestamptz;
BEGIN
    tmp2 := $2::pg_catalog.timestamptz;
    RETURN ($1 >= tmp2);

    EXCEPTION
        WHEN OTHERS THEN
            tmp1 := $1::pg_catalog.text;
            RETURN (tmp1 >= $2);
END
$$;

CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.timestamptz_ge_text,
    LEFTARG = pg_catalog.timestamptz,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.timestamptz_lt_text(pg_catalog.timestamptz, pg_catalog.text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 pg_catalog.text;
    tmp2 pg_catalog.timestamptz;
BEGIN
    tmp2 := $2::pg_catalog.timestamptz;
    RETURN ($1 < tmp2);

    EXCEPTION
        WHEN OTHERS THEN
            tmp1 := $1::pg_catalog.text;
            RETURN (tmp1 < $2);
END
$$;

CREATE OPERATOR mysql.< (
    FUNCTION = mysql.timestamptz_lt_text,
    LEFTARG = pg_catalog.timestamptz,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.timestamptz_le_text(pg_catalog.timestamptz, pg_catalog.text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 pg_catalog.text;
    tmp2 pg_catalog.timestamptz;
BEGIN
    tmp2 := $2::pg_catalog.timestamptz;
    RETURN ($1 <= tmp2);

    EXCEPTION
        WHEN OTHERS THEN
            tmp1 := $1::pg_catalog.text;
            RETURN (tmp1 <= $2);
END
$$;

CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.timestamptz_le_text,
    LEFTARG = pg_catalog.timestamptz,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.timestamptz_eq_text(pg_catalog.timestamptz, pg_catalog.text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 pg_catalog.text;
    tmp2 pg_catalog.timestamptz;
BEGIN
    tmp2 := $2::pg_catalog.timestamptz;
    RETURN ($1 = tmp2);

    EXCEPTION
        WHEN OTHERS THEN
            tmp1 := $1::pg_catalog.text;
            RETURN (tmp1 = $2);
END
$$;

CREATE OPERATOR mysql.= (
    FUNCTION = mysql.timestamptz_eq_text,
    LEFTARG = pg_catalog.timestamptz,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.timestamptz_ne_text(pg_catalog.timestamptz, pg_catalog.text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 pg_catalog.text;
    tmp2 pg_catalog.timestamptz;
BEGIN
    tmp2 := $2::pg_catalog.timestamptz;
    RETURN ($1 != tmp2);

    EXCEPTION
        WHEN OTHERS THEN
            tmp1 := $1::pg_catalog.text;
            RETURN (tmp1 != $2);
END
$$;

CREATE OPERATOR mysql.!= (
    FUNCTION = mysql.timestamptz_ne_text,
    LEFTARG = pg_catalog.timestamptz,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.time_gt_text(pg_catalog.time, pg_catalog.text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 pg_catalog.text;
    tmp2 pg_catalog.time;
BEGIN
    tmp2 := $2::pg_catalog.time;
    RETURN ($1 > tmp2);

    EXCEPTION
        WHEN OTHERS THEN
            tmp1 := $1::pg_catalog.text;
            RETURN (tmp1 > $2);
END
$$;

CREATE OPERATOR mysql.> (
    FUNCTION = mysql.time_gt_text,
    LEFTARG = pg_catalog.time,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.time_ge_text(pg_catalog.time, pg_catalog.text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 pg_catalog.text;
    tmp2 pg_catalog.time;
BEGIN
    tmp2 := $2::pg_catalog.time;
    RETURN ($1 >= tmp2);

    EXCEPTION
        WHEN OTHERS THEN
            tmp1 := $1::pg_catalog.text;
            RETURN (tmp1 >= $2);
END
$$;

CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.time_ge_text,
    LEFTARG = pg_catalog.time,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.time_lt_text(pg_catalog.time, pg_catalog.text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 pg_catalog.text;
    tmp2 pg_catalog.time;
BEGIN
    tmp2 := $2::pg_catalog.time;
    RETURN ($1 < tmp2);

    EXCEPTION
        WHEN OTHERS THEN
            tmp1 := $1::pg_catalog.text;
            RETURN (tmp1 < $2);
END
$$;

CREATE OPERATOR mysql.< (
    FUNCTION = mysql.time_lt_text,
    LEFTARG = pg_catalog.time,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.time_le_text(pg_catalog.time, pg_catalog.text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 pg_catalog.text;
    tmp2 pg_catalog.time;
BEGIN
    tmp2 := $2::pg_catalog.time;
    RETURN ($1 <= tmp2);

    EXCEPTION
        WHEN OTHERS THEN
            tmp1 := $1::pg_catalog.text;
            RETURN (tmp1 <= $2);
END
$$;

CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.time_le_text,
    LEFTARG = pg_catalog.time,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.time_eq_text(pg_catalog.time, pg_catalog.text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 pg_catalog.text;
    tmp2 pg_catalog.time;
BEGIN
    tmp2 := $2::pg_catalog.time;
    RETURN ($1 = tmp2);

    EXCEPTION
        WHEN OTHERS THEN
            tmp1 := $1::pg_catalog.text;
            RETURN (tmp1 = $2);
END
$$;

CREATE OPERATOR mysql.= (
    FUNCTION = mysql.time_eq_text,
    LEFTARG = pg_catalog.time,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.time_ne_text(pg_catalog.time, pg_catalog.text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 pg_catalog.text;
    tmp2 pg_catalog.time;
BEGIN
    tmp2 := $2::pg_catalog.time;
    RETURN ($1 != tmp2);

    EXCEPTION
        WHEN OTHERS THEN
            tmp1 := $1::pg_catalog.text;
            RETURN (tmp1 != $2);
END
$$;

CREATE OPERATOR mysql.!= (
    FUNCTION = mysql.time_ne_text,
    LEFTARG = pg_catalog.time,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.date_gt_text(pg_catalog.date, pg_catalog.text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 pg_catalog.text;
    tmp2 pg_catalog.date;
BEGIN
    tmp2 := $2::pg_catalog.date;
    RETURN ($1 > tmp2);

    EXCEPTION
        WHEN OTHERS THEN
            tmp1 := $1::pg_catalog.text;
            RETURN (tmp1 > $2);
END
$$;

CREATE OPERATOR mysql.> (
    FUNCTION = mysql.date_gt_text,
    LEFTARG = pg_catalog.date,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.date_ge_text(pg_catalog.date, pg_catalog.text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 pg_catalog.text;
    tmp2 pg_catalog.date;
BEGIN
    tmp2 := $2::pg_catalog.date;
    RETURN ($1 >= tmp2);

    EXCEPTION
        WHEN OTHERS THEN
            tmp1 := $1::pg_catalog.text;
            RETURN (tmp1 >= $2);
END
$$;

CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.date_ge_text,
    LEFTARG = pg_catalog.date,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.date_lt_text(pg_catalog.date, pg_catalog.text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 pg_catalog.text;
    tmp2 pg_catalog.date;
BEGIN
    tmp2 := $2::pg_catalog.date;
    RETURN ($1 < tmp2);

    EXCEPTION
        WHEN OTHERS THEN
            tmp1 := $1::pg_catalog.text;
            RETURN (tmp1 < $2);
END
$$;

CREATE OPERATOR mysql.< (
    FUNCTION = mysql.date_lt_text,
    LEFTARG = pg_catalog.date,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.date_le_text(pg_catalog.date, pg_catalog.text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 pg_catalog.text;
    tmp2 pg_catalog.date;
BEGIN
    tmp2 := $2::pg_catalog.date;
    RETURN ($1 <= tmp2);

    EXCEPTION
        WHEN OTHERS THEN
            tmp1 := $1::pg_catalog.text;
            RETURN (tmp1 <= $2);
END
$$;

CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.date_le_text,
    LEFTARG = pg_catalog.date,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.date_eq_text(pg_catalog.date, pg_catalog.text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 pg_catalog.text;
    tmp2 pg_catalog.date;
BEGIN
    tmp2 := $2::pg_catalog.date;
    RETURN ($1 = tmp2);

    EXCEPTION
        WHEN OTHERS THEN
            tmp1 := $1::pg_catalog.text;
            RETURN (tmp1 = $2);
END
$$;

CREATE OPERATOR mysql.= (
    FUNCTION = mysql.date_eq_text,
    LEFTARG = pg_catalog.date,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.date_ne_text(pg_catalog.date, pg_catalog.text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 pg_catalog.text;
    tmp2 pg_catalog.date;
BEGIN
    tmp2 := $2::pg_catalog.date;
    RETURN ($1 != tmp2);

    EXCEPTION
        WHEN OTHERS THEN
            tmp1 := $1::pg_catalog.text;
            RETURN (tmp1 != $2);
END
$$;

CREATE OPERATOR mysql.!= (
    FUNCTION = mysql.date_ne_text,
    LEFTARG = pg_catalog.date,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.text_gt_timestamp(pg_catalog.text, pg_catalog.timestamp)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 pg_catalog.timestamp;
    tmp2 pg_catalog.text;
BEGIN
    tmp1 := $1::pg_catalog.timestamp;
    RETURN (tmp1 > $2);

    EXCEPTION
        WHEN OTHERS THEN
            tmp2 := $2::pg_catalog.text;
            RETURN ($1 > tmp2);
END
$$;

CREATE OPERATOR mysql.> (
    FUNCTION = mysql.text_gt_timestamp,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.timestamp
);

CREATE OR REPLACE FUNCTION mysql.text_ge_timestamp(pg_catalog.text, pg_catalog.timestamp)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 pg_catalog.timestamp;
    tmp2 pg_catalog.text;
BEGIN
    tmp1 := $1::pg_catalog.timestamp;
    RETURN (tmp1 >= $2);

    EXCEPTION
        WHEN OTHERS THEN
            tmp2 := $2::pg_catalog.text;
            RETURN ($1 >= tmp2);
END
$$;

CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.text_ge_timestamp,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.timestamp
);

CREATE OR REPLACE FUNCTION mysql.text_lt_timestamp(pg_catalog.text, pg_catalog.timestamp)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 pg_catalog.timestamp;
    tmp2 pg_catalog.text;
BEGIN
    tmp1 := $1::pg_catalog.timestamp;
    RETURN (tmp1 < $2);

    EXCEPTION
        WHEN OTHERS THEN
            tmp2 := $2::pg_catalog.text;
            RETURN ($1 < tmp2);
END
$$;

CREATE OPERATOR mysql.< (
    FUNCTION = mysql.text_lt_timestamp,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.timestamp
);

CREATE OR REPLACE FUNCTION mysql.text_le_timestamp(pg_catalog.text, pg_catalog.timestamp)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 pg_catalog.timestamp;
    tmp2 pg_catalog.text;
BEGIN
    tmp1 := $1::pg_catalog.timestamp;
    RETURN (tmp1 <= $2);

    EXCEPTION
        WHEN OTHERS THEN
            tmp2 := $2::pg_catalog.text;
            RETURN ($1 <= tmp2);
END
$$;

CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.text_le_timestamp,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.timestamp
);

CREATE OR REPLACE FUNCTION mysql.text_eq_timestamp(pg_catalog.text, pg_catalog.timestamp)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 pg_catalog.timestamp;
    tmp2 pg_catalog.text;
BEGIN
    tmp1 := $1::pg_catalog.timestamp;
    RETURN (tmp1 = $2);

    EXCEPTION
        WHEN OTHERS THEN
            tmp2 := $2::pg_catalog.text;
            RETURN ($1 = tmp2);
END
$$;

CREATE OPERATOR mysql.= (
    FUNCTION = mysql.text_eq_timestamp,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.timestamp
);

CREATE OR REPLACE FUNCTION mysql.text_ne_timestamp(pg_catalog.text, pg_catalog.timestamp)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 pg_catalog.timestamp;
    tmp2 pg_catalog.text;
BEGIN
    tmp1 := $1::pg_catalog.timestamp;
    RETURN (tmp1 != $2);

    EXCEPTION
        WHEN OTHERS THEN
            tmp2 := $2::pg_catalog.text;
            RETURN ($1 != tmp2);
END
$$;

CREATE OPERATOR mysql.!= (
    FUNCTION = mysql.text_ne_timestamp,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.timestamp
);

CREATE OR REPLACE FUNCTION mysql.text_gt_timestamptz(pg_catalog.text, pg_catalog.timestamptz)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 pg_catalog.timestamptz;
    tmp2 pg_catalog.text;
BEGIN
    tmp1 := $1::pg_catalog.timestamptz;
    RETURN (tmp1 > $2);

    EXCEPTION
        WHEN OTHERS THEN
            tmp2 := $2::pg_catalog.text;
            RETURN ($1 > tmp2);
END
$$;

CREATE OPERATOR mysql.> (
    FUNCTION = mysql.text_gt_timestamptz,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.timestamptz
);

CREATE OR REPLACE FUNCTION mysql.text_ge_timestamptz(pg_catalog.text, pg_catalog.timestamptz)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 pg_catalog.timestamptz;
    tmp2 pg_catalog.text;
BEGIN
    tmp1 := $1::pg_catalog.timestamptz;
    RETURN (tmp1 >= $2);

    EXCEPTION
        WHEN OTHERS THEN
            tmp2 := $2::pg_catalog.text;
            RETURN ($1 >= tmp2);
END
$$;

CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.text_ge_timestamptz,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.timestamptz
);

CREATE OR REPLACE FUNCTION mysql.text_lt_timestamptz(pg_catalog.text, pg_catalog.timestamptz)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 pg_catalog.timestamptz;
    tmp2 pg_catalog.text;
BEGIN
    tmp1 := $1::pg_catalog.timestamptz;
    RETURN (tmp1 < $2);

    EXCEPTION
        WHEN OTHERS THEN
            tmp2 := $2::pg_catalog.text;
            RETURN ($1 < tmp2);
END
$$;

CREATE OPERATOR mysql.< (
    FUNCTION = mysql.text_lt_timestamptz,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.timestamptz
);

CREATE OR REPLACE FUNCTION mysql.text_le_timestamptz(pg_catalog.text, pg_catalog.timestamptz)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 pg_catalog.timestamptz;
    tmp2 pg_catalog.text;
BEGIN
    tmp1 := $1::pg_catalog.timestamptz;
    RETURN (tmp1 <= $2);

    EXCEPTION
        WHEN OTHERS THEN
            tmp2 := $2::pg_catalog.text;
            RETURN ($1 <= tmp2);
END
$$;

CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.text_le_timestamptz,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.timestamptz
);

CREATE OR REPLACE FUNCTION mysql.text_eq_timestamptz(pg_catalog.text, pg_catalog.timestamptz)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 pg_catalog.timestamptz;
    tmp2 pg_catalog.text;
BEGIN
    tmp1 := $1::pg_catalog.timestamptz;
    RETURN (tmp1 = $2);

    EXCEPTION
        WHEN OTHERS THEN
            tmp2 := $2::pg_catalog.text;
            RETURN ($1 = tmp2);
END
$$;

CREATE OPERATOR mysql.= (
    FUNCTION = mysql.text_eq_timestamptz,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.timestamptz
);

CREATE OR REPLACE FUNCTION mysql.text_ne_timestamptz(pg_catalog.text, pg_catalog.timestamptz)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 pg_catalog.timestamptz;
    tmp2 pg_catalog.text;
BEGIN
    tmp1 := $1::pg_catalog.timestamptz;
    RETURN (tmp1 != $2);

    EXCEPTION
        WHEN OTHERS THEN
            tmp2 := $2::pg_catalog.text;
            RETURN ($1 != tmp2);
END
$$;

CREATE OPERATOR mysql.!= (
    FUNCTION = mysql.text_ne_timestamptz,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.timestamptz
);

CREATE OR REPLACE FUNCTION mysql.text_gt_time(pg_catalog.text, pg_catalog.time)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 pg_catalog.time;
    tmp2 pg_catalog.text;
BEGIN
    tmp1 := $1::pg_catalog.time;
    RETURN (tmp1 > $2);

    EXCEPTION
        WHEN OTHERS THEN
            tmp2 := $2::pg_catalog.text;
            RETURN ($1 > tmp2);
END
$$;

CREATE OPERATOR mysql.> (
    FUNCTION = mysql.text_gt_time,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.time
);

CREATE OR REPLACE FUNCTION mysql.text_ge_time(pg_catalog.text, pg_catalog.time)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 pg_catalog.time;
    tmp2 pg_catalog.text;
BEGIN
    tmp1 := $1::pg_catalog.time;
    RETURN (tmp1 >= $2);

    EXCEPTION
        WHEN OTHERS THEN
            tmp2 := $2::pg_catalog.text;
            RETURN ($1 >= tmp2);
END
$$;

CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.text_ge_time,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.time
);

CREATE OR REPLACE FUNCTION mysql.text_lt_time(pg_catalog.text, pg_catalog.time)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 pg_catalog.time;
    tmp2 pg_catalog.text;
BEGIN
    tmp1 := $1::pg_catalog.time;
    RETURN (tmp1 < $2);

    EXCEPTION
        WHEN OTHERS THEN
            tmp2 := $2::pg_catalog.text;
            RETURN ($1 < tmp2);
END
$$;

CREATE OPERATOR mysql.< (
    FUNCTION = mysql.text_lt_time,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.time
);

CREATE OR REPLACE FUNCTION mysql.text_le_time(pg_catalog.text, pg_catalog.time)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 pg_catalog.time;
    tmp2 pg_catalog.text;
BEGIN
    tmp1 := $1::pg_catalog.time;
    RETURN (tmp1 <= $2);

    EXCEPTION
        WHEN OTHERS THEN
            tmp2 := $2::pg_catalog.text;
            RETURN ($1 <= tmp2);
END
$$;

CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.text_le_time,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.time
);

CREATE OR REPLACE FUNCTION mysql.text_eq_time(pg_catalog.text, pg_catalog.time)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 pg_catalog.time;
    tmp2 pg_catalog.text;
BEGIN
    tmp1 := $1::pg_catalog.time;
    RETURN (tmp1 = $2);

    EXCEPTION
        WHEN OTHERS THEN
            tmp2 := $2::pg_catalog.text;
            RETURN ($1 = tmp2);
END
$$;

CREATE OPERATOR mysql.= (
    FUNCTION = mysql.text_eq_time,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.time
);

CREATE OR REPLACE FUNCTION mysql.text_ne_time(pg_catalog.text, pg_catalog.time)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 pg_catalog.time;
    tmp2 pg_catalog.text;
BEGIN
    tmp1 := $1::pg_catalog.time;
    RETURN (tmp1 != $2);

    EXCEPTION
        WHEN OTHERS THEN
            tmp2 := $2::pg_catalog.text;
            RETURN ($1 != tmp2);
END
$$;

CREATE OPERATOR mysql.!= (
    FUNCTION = mysql.text_ne_time,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.time
);

CREATE OR REPLACE FUNCTION mysql.text_gt_date(pg_catalog.text, pg_catalog.date)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 pg_catalog.date;
    tmp2 pg_catalog.text;
BEGIN
    tmp1 := $1::pg_catalog.date;
    RETURN (tmp1 > $2);

    EXCEPTION
        WHEN OTHERS THEN
            tmp2 := $2::pg_catalog.text;
            RETURN ($1 > tmp2);
END
$$;

CREATE OPERATOR mysql.> (
    FUNCTION = mysql.text_gt_date,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.date
);

CREATE OR REPLACE FUNCTION mysql.text_ge_date(pg_catalog.text, pg_catalog.date)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 pg_catalog.date;
    tmp2 pg_catalog.text;
BEGIN
    tmp1 := $1::pg_catalog.date;
    RETURN (tmp1 >= $2);

    EXCEPTION
        WHEN OTHERS THEN
            tmp2 := $2::pg_catalog.text;
            RETURN ($1 >= tmp2);
END
$$;

CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.text_ge_date,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.date
);

CREATE OR REPLACE FUNCTION mysql.text_lt_date(pg_catalog.text, pg_catalog.date)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 pg_catalog.date;
    tmp2 pg_catalog.text;
BEGIN
    tmp1 := $1::pg_catalog.date;
    RETURN (tmp1 < $2);

    EXCEPTION
        WHEN OTHERS THEN
            tmp2 := $2::pg_catalog.text;
            RETURN ($1 < tmp2);
END
$$;

CREATE OPERATOR mysql.< (
    FUNCTION = mysql.text_lt_date,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.date
);

CREATE OR REPLACE FUNCTION mysql.text_le_date(pg_catalog.text, pg_catalog.date)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 pg_catalog.date;
    tmp2 pg_catalog.text;
BEGIN
    tmp1 := $1::pg_catalog.date;
    RETURN (tmp1 <= $2);

    EXCEPTION
        WHEN OTHERS THEN
            tmp2 := $2::pg_catalog.text;
            RETURN ($1 <= tmp2);
END
$$;

CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.text_le_date,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.date
);

CREATE OR REPLACE FUNCTION mysql.text_eq_date(pg_catalog.text, pg_catalog.date)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 pg_catalog.date;
    tmp2 pg_catalog.text;
BEGIN
    tmp1 := $1::pg_catalog.date;
    RETURN (tmp1 = $2);

    EXCEPTION
        WHEN OTHERS THEN
            tmp2 := $2::pg_catalog.text;
            RETURN ($1 = tmp2);
END
$$;

CREATE OPERATOR mysql.= (
    FUNCTION = mysql.text_eq_date,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.date
);

CREATE OR REPLACE FUNCTION mysql.text_ne_date(pg_catalog.text, pg_catalog.date)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
DECLARE
    tmp1 pg_catalog.date;
    tmp2 pg_catalog.text;
BEGIN
    tmp1 := $1::pg_catalog.date;
    RETURN (tmp1 != $2);

    EXCEPTION
        WHEN OTHERS THEN
            tmp2 := $2::pg_catalog.text;
            RETURN ($1 != tmp2);
END
$$;

CREATE OPERATOR mysql.!= (
    FUNCTION = mysql.text_ne_date,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.date
);

CREATE OPERATOR mysql.> (
    FUNCTION = mysql.timestamp_gt_text,
    LEFTARG = pg_catalog.timestamp,
    RIGHTARG = pg_catalog.text
);

CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.timestamp_ge_text,
    LEFTARG = pg_catalog.timestamp,
    RIGHTARG = pg_catalog.text
);

CREATE OPERATOR mysql.< (
    FUNCTION = mysql.timestamp_lt_text,
    LEFTARG = pg_catalog.timestamp,
    RIGHTARG = pg_catalog.text
);

CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.timestamp_le_text,
    LEFTARG = pg_catalog.timestamp,
    RIGHTARG = pg_catalog.text
);

CREATE OPERATOR mysql.= (
    FUNCTION = mysql.timestamp_eq_text,
    LEFTARG = pg_catalog.timestamp,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.convert_time_to_float8(time) RETURNS float8
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'convertTimeToDouble';

CREATE OR REPLACE FUNCTION mysql.convert_date_to_float8(date) RETURNS float8
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'convertDateToDouble';

CREATE OR REPLACE FUNCTION mysql.convert_timestamp_to_float8(timestamp) RETURNS float8
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'convertTimestampToDouble';
