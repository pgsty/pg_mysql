-- Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
-- Portions Copyright (c) 2019-2026, Halo Tech Co.,Ltd.

SET LOCAL search_path = mysql, pg_catalog, public;

-- Provide TIME -> TIMESTAMP coercion (MySQL uses the current date)
CREATE OR REPLACE FUNCTION mysql.time_to_timestamp(time) RETURNS timestamp
    LANGUAGE sql STABLE STRICT PARALLEL SAFE AS $$ SELECT CURRENT_DATE + $1 $$;
CREATE CAST (time AS timestamp) WITH FUNCTION mysql.time_to_timestamp(time) AS ASSIGNMENT;

CREATE OR REPLACE FUNCTION mysql.cast_boolean_to_tinyint(pg_catalog.bool)
    RETURNS int2 LANGUAGE plpgsql STRICT AS $$
BEGIN
    IF $1 THEN
        RETURN 1;
    ELSE
        RETURN 0;
    END IF;
END;
$$;
CREATE CAST (pg_catalog.bool AS int2) WITH FUNCTION mysql.cast_boolean_to_tinyint AS ASSIGNMENT;

CREATE OR REPLACE FUNCTION mysql.cast_boolean_to_bigint(pg_catalog.bool)
    RETURNS int8 LANGUAGE plpgsql STRICT AS $$
BEGIN
    IF $1 THEN
        RETURN 1;
    ELSE
        RETURN 0;
    END IF;
END;
$$;
CREATE CAST (pg_catalog.bool AS int8) WITH FUNCTION mysql.cast_boolean_to_bigint AS ASSIGNMENT;

CREATE OR REPLACE FUNCTION mysql.interval(text, integer) RETURNS pg_catalog.interval
    LANGUAGE C IMMUTABLE STRICT PARALLEL SAFE AS '$libdir/pg_mysql', 'text_interval';
CREATE CAST (text AS pg_catalog.interval) WITH FUNCTION mysql.interval(text, integer) AS IMPLICIT;

CREATE OR REPLACE FUNCTION mysql.bit_to_text(pg_catalog.bit) RETURNS text
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'mys_bit_to_text';
CREATE CAST (pg_catalog.bit AS text) WITH FUNCTION mysql.bit_to_text AS ASSIGNMENT;

CREATE OR REPLACE FUNCTION mysql.cast_bit_to_bytea(pg_catalog.bit) RETURNS bytea
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'cast_bittext_to_bytea';
CREATE CAST (pg_catalog.bit AS bytea) WITH FUNCTION mysql.cast_bit_to_bytea AS ASSIGNMENT;

CREATE OR REPLACE FUNCTION mysql.convert_text_to_bigint_for_mysql(text) RETURNS int8
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'convert_text_to_bigint_for_mysql';

CREATE OR REPLACE FUNCTION mysql.cast_char_to_tinyint(char) RETURNS int2 LANGUAGE plpgsql AS $$
DECLARE
    tmp int2;
BEGIN
    IF $1 IS NOT NULL THEN
        tmp = (mysql.convert_text_to_bigint_for_mysql($1::text));
        IF (tmp IS NOT NULL) THEN
            RETURN tmp::int2;
        ELSE
            RAISE EXCEPTION 'Data truncated';
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END;
$$;
CREATE CAST (char AS int2) WITH FUNCTION mysql.cast_char_to_tinyint AS ASSIGNMENT;

CREATE OR REPLACE FUNCTION mysql.cast_char_to_int(char) RETURNS int4 LANGUAGE plpgsql AS $$
DECLARE
    tmp int4;
BEGIN
    IF $1 IS NOT NULL THEN
        tmp = (mysql.convert_text_to_bigint_for_mysql($1::text));
        IF (tmp IS NOT NULL) THEN
            RETURN tmp::int4;
        ELSE
            RAISE EXCEPTION 'Data truncated';
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END;
$$;
CREATE CAST (char AS int4) WITH FUNCTION mysql.cast_char_to_int AS ASSIGNMENT;

CREATE OR REPLACE FUNCTION mysql.cast_char_to_bigint(char) RETURNS int8 LANGUAGE plpgsql AS $$
DECLARE
    tmp int8;
BEGIN
    IF $1 IS NOT NULL THEN
        tmp = (mysql.convert_text_to_bigint_for_mysql($1::text));
        IF (tmp IS NOT NULL) THEN
            RETURN tmp;
        ELSE
            RAISE EXCEPTION 'Data truncated';
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END;
$$;
CREATE CAST (char AS int8) WITH FUNCTION mysql.cast_char_to_bigint AS ASSIGNMENT;

CREATE OR REPLACE FUNCTION mysql.cast_varchar_to_tinyint(varchar)
    RETURNS int2 LANGUAGE plpgsql AS $$
DECLARE
    tmp int2;
BEGIN
    IF $1 IS NOT NULL THEN
        tmp = (mysql.convert_text_to_bigint_for_mysql($1::text));
        IF (tmp IS NOT NULL) THEN
            RETURN tmp::int2;
        ELSE
            RAISE EXCEPTION 'Data truncated';
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END;
$$;
CREATE CAST (varchar AS int2) WITH FUNCTION mysql.cast_varchar_to_tinyint AS ASSIGNMENT;

CREATE OR REPLACE FUNCTION mysql.cast_varchar_to_int(varchar) RETURNS int4 LANGUAGE plpgsql AS $$
DECLARE
    tmp int4;
BEGIN
    IF $1 IS NOT NULL THEN
        tmp = (mysql.convert_text_to_bigint_for_mysql($1::text));
        IF (tmp IS NOT NULL) THEN
            RETURN tmp::int4;
        ELSE
            RAISE EXCEPTION 'Data truncated';
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END;
$$;
CREATE CAST (varchar AS int4) WITH FUNCTION mysql.cast_varchar_to_int AS ASSIGNMENT;

CREATE OR REPLACE FUNCTION mysql.cast_varchar_to_bigint(varchar) RETURNS int8 LANGUAGE plpgsql AS $$
DECLARE
    tmp int8;
BEGIN
    IF $1 IS NOT NULL THEN
        tmp = (mysql.convert_text_to_bigint_for_mysql($1::text));
        IF (tmp IS NOT NULL) THEN
            RETURN tmp;
        ELSE
            RAISE EXCEPTION 'Data truncated';
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END;
$$;
CREATE CAST (varchar AS int8) WITH FUNCTION mysql.cast_varchar_to_bigint AS ASSIGNMENT;

CREATE OR REPLACE FUNCTION mysql.cast_text_to_tinyint(text) RETURNS int2 LANGUAGE plpgsql AS $$
DECLARE
    tmp int2;
BEGIN
    IF $1 IS NOT NULL THEN
        tmp = (mysql.convert_text_to_bigint_for_mysql($1));
        IF (tmp IS NOT NULL) THEN
            RETURN tmp::int2;
        ELSE
            RAISE EXCEPTION 'Data truncated';
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END;
$$;
CREATE CAST (text AS int2) WITH FUNCTION mysql.cast_text_to_tinyint AS ASSIGNMENT;

CREATE OR REPLACE FUNCTION mysql.cast_text_to_int(text) RETURNS int4 LANGUAGE plpgsql AS $$
DECLARE
    tmp int4;
BEGIN
    IF $1 IS NOT NULL THEN
        tmp = (mysql.convert_text_to_bigint_for_mysql($1));
        IF (tmp IS NOT NULL) THEN
            RETURN tmp::int4;
        ELSE
            RAISE EXCEPTION 'Data truncated';
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END;
$$;
CREATE CAST (text AS int4) WITH FUNCTION mysql.cast_text_to_int AS ASSIGNMENT;

CREATE OR REPLACE FUNCTION mysql.cast_text_to_bigint(text) RETURNS int8 LANGUAGE plpgsql AS $$
DECLARE
    tmp int8;
BEGIN
    IF $1 IS NOT NULL THEN
        tmp = (mysql.convert_text_to_bigint_for_mysql($1));
        IF (tmp IS NOT NULL) THEN
            RETURN tmp;
        ELSE
            RAISE EXCEPTION 'Data truncated';
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END;
$$;
CREATE CAST (text AS int8) WITH FUNCTION mysql.cast_text_to_bigint AS ASSIGNMENT;

CREATE OR REPLACE FUNCTION mysql.bytea2int8(pg_catalog.bytea) RETURNS pg_catalog.int8
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'mys_bytea2int8';
-- PG18 has a built-in bytea -> int8 cast
-- CREATE CAST (pg_catalog.bytea AS pg_catalog.int8) WITH FUNCTION mysql.bytea2int8(pg_catalog.bytea) AS ASSIGNMENT;

CREATE OR REPLACE FUNCTION mysql.bytea2int4(pg_catalog.bytea) RETURNS pg_catalog.int4
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'mys_bytea2int4';
-- PG18 has a built-in bytea -> int4 cast
-- CREATE CAST (pg_catalog.bytea AS pg_catalog.int4) WITH FUNCTION mysql.bytea2int4(pg_catalog.bytea) AS ASSIGNMENT;

CREATE OR REPLACE FUNCTION mysql.bytea2int2(pg_catalog.bytea) RETURNS pg_catalog.int2
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'mys_bytea2int2';
-- PG18 has a built-in bytea -> int2 cast
-- CREATE CAST (pg_catalog.bytea AS pg_catalog.int2) WITH FUNCTION mysql.bytea2int2(pg_catalog.bytea) AS ASSIGNMENT;

CREATE OR REPLACE FUNCTION mysql.bytea2numeric(pg_catalog.bytea) RETURNS pg_catalog.numeric
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'mys_bytea2numeric';
CREATE CAST (pg_catalog.bytea AS pg_catalog.numeric) WITH FUNCTION mysql.bytea2numeric(pg_catalog.bytea) AS ASSIGNMENT;

CREATE OR REPLACE FUNCTION mysql.bytea2float8(pg_catalog.bytea) RETURNS pg_catalog.float8
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'mys_bytea2float8';
CREATE CAST (pg_catalog.bytea AS pg_catalog.float8) WITH FUNCTION mysql.bytea2float8(pg_catalog.bytea) AS ASSIGNMENT;

CREATE OR REPLACE FUNCTION mysql.bytea2float4(pg_catalog.bytea) RETURNS pg_catalog.float4
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'mys_bytea2float4';
CREATE CAST (pg_catalog.bytea AS pg_catalog.float4) WITH FUNCTION mysql.bytea2float4(pg_catalog.bytea) AS ASSIGNMENT;

CREATE OR REPLACE FUNCTION mysql.bytea2text(pg_catalog.bytea) RETURNS pg_catalog.text
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'mys_bytea2text';
CREATE CAST (pg_catalog.bytea AS pg_catalog.text) WITH FUNCTION mysql.bytea2text(pg_catalog.bytea) AS ASSIGNMENT;

CREATE OR REPLACE FUNCTION mysql.bytea2varchar(pg_catalog.bytea) RETURNS pg_catalog.varchar
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'mys_bytea2varchar';
CREATE CAST (pg_catalog.bytea AS pg_catalog.varchar) WITH FUNCTION mysql.bytea2varchar(pg_catalog.bytea) AS ASSIGNMENT;

CREATE OR REPLACE FUNCTION mysql.bytea2bpchar(pg_catalog.bytea) RETURNS pg_catalog.bpchar
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'mys_bytea2bpchar';
CREATE CAST (pg_catalog.bytea AS pg_catalog.bpchar) WITH FUNCTION mysql.bytea2bpchar(pg_catalog.bytea) AS ASSIGNMENT;

CREATE OR REPLACE FUNCTION mysql.bytea2date(pg_catalog.bytea) RETURNS pg_catalog.date
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'mys_bytea2date';
CREATE CAST (pg_catalog.bytea AS pg_catalog.date) WITH FUNCTION mysql.bytea2date(pg_catalog.bytea) AS ASSIGNMENT;

CREATE OR REPLACE FUNCTION mysql.bytea2time(pg_catalog.bytea) RETURNS pg_catalog.time
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'mys_bytea2time';
CREATE CAST (pg_catalog.bytea AS pg_catalog.time) WITH FUNCTION mysql.bytea2time(pg_catalog.bytea) AS ASSIGNMENT;

CREATE OR REPLACE FUNCTION mysql.bytea2timetz(pg_catalog.bytea) RETURNS pg_catalog.timetz
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'mys_bytea2timetz';
CREATE CAST (pg_catalog.bytea AS pg_catalog.timetz) WITH FUNCTION mysql.bytea2timetz(pg_catalog.bytea) AS ASSIGNMENT;

CREATE OR REPLACE FUNCTION mysql.bytea2timestamp(pg_catalog.bytea) RETURNS pg_catalog.timestamp
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'mys_bytea2timestamp';
CREATE CAST (pg_catalog.bytea AS pg_catalog.timestamp) WITH FUNCTION mysql.bytea2timestamp(pg_catalog.bytea) AS ASSIGNMENT;

CREATE OR REPLACE FUNCTION mysql.bytea2timestamptz(pg_catalog.bytea) RETURNS pg_catalog.timestamptz
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'mys_bytea2timestamptz';
CREATE CAST (pg_catalog.bytea AS pg_catalog.timestamptz) WITH FUNCTION mysql.bytea2timestamptz(pg_catalog.bytea) AS ASSIGNMENT;

CREATE OR REPLACE FUNCTION mysql.bytea2bool(pg_catalog.bytea) RETURNS pg_catalog.bool
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'mys_bytea2bool';
CREATE CAST (pg_catalog.bytea AS pg_catalog.bool) WITH FUNCTION mysql.bytea2bool(pg_catalog.bytea) AS ASSIGNMENT;

CREATE OR REPLACE FUNCTION mysql.bytea2bit(pg_catalog.bytea) RETURNS pg_catalog.bit
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'mys_bytea2bit';
CREATE CAST (pg_catalog.bytea AS pg_catalog.bit) WITH FUNCTION mysql.bytea2bit(pg_catalog.bytea) AS ASSIGNMENT;

CREATE OR REPLACE FUNCTION mysql.bytea2varbit(pg_catalog.bytea) RETURNS pg_catalog.varbit
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'mys_bytea2varbit';
CREATE CAST (pg_catalog.bytea AS pg_catalog.varbit) WITH FUNCTION mysql.bytea2varbit(pg_catalog.bytea) AS ASSIGNMENT;

CREATE OR REPLACE FUNCTION mysql.cast_smallint_to_boolean(int2)
    RETURNS pg_catalog.bool LANGUAGE plpgsql STRICT AS $$
BEGIN
    IF $1 != 0 THEN
        RETURN TRUE;
    ELSE
        RETURN FALSE;
    END IF;
END;
$$;
CREATE CAST (int2 AS pg_catalog.bool) WITH FUNCTION mysql.cast_smallint_to_boolean AS IMPLICIT;

CREATE OR REPLACE FUNCTION mysql.cast_bigint_to_boolean(int8)
    RETURNS pg_catalog.bool LANGUAGE plpgsql STRICT AS $$
BEGIN
    IF $1 != 0 THEN
        RETURN TRUE;
    ELSE
        RETURN FALSE;
    END IF;
END;
$$;
CREATE CAST (int8 AS pg_catalog.bool) WITH FUNCTION mysql.cast_bigint_to_boolean AS IMPLICIT;

CREATE OR REPLACE FUNCTION mysql.cast_bit_to_boolean(pg_catalog.bit)
    RETURNS pg_catalog.bool LANGUAGE plpgsql STRICT AS $$
BEGIN
    IF pg_catalog.int8($1) != 0 THEN
        RETURN TRUE;
    ELSE
        RETURN FALSE;
    END IF;
END;
$$;
CREATE CAST (pg_catalog.bit AS pg_catalog.bool) WITH FUNCTION mysql.cast_bit_to_boolean AS IMPLICIT;

CREATE OR REPLACE FUNCTION mysql.cast_varbit_to_boolean(pg_catalog.varbit)
    RETURNS pg_catalog.bool LANGUAGE plpgsql STRICT AS $$
BEGIN
    IF pg_catalog.int8($1) != 0 THEN
        RETURN TRUE;
    ELSE
        RETURN FALSE;
    END IF;
END;
$$;
CREATE CAST (pg_catalog.varbit AS pg_catalog.bool) WITH FUNCTION mysql.cast_varbit_to_boolean AS IMPLICIT;

CREATE OR REPLACE FUNCTION mysql.convert_varbit_to_smallint(pg_catalog.varbit) RETURNS pg_catalog.int2
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'convertVarbitToSmallint';

CREATE OR REPLACE FUNCTION mysql.cast_varbit_to_smallint(pg_catalog.varbit)
    RETURNS pg_catalog.int2 LANGUAGE plpgsql STRICT AS $$
DECLARE
tmp pg_catalog.int2;
BEGIN
    tmp = mysql.convert_varbit_to_smallint($1);
    IF tmp IS NOT NULL THEN
        RETURN tmp;
    ELSE
        RAISE EXCEPTION 'Out of range';
    END IF;
END;
$$;
CREATE CAST (pg_catalog.varbit AS pg_catalog.int2) WITH FUNCTION mysql.cast_varbit_to_smallint AS ASSIGNMENT;

CREATE OR REPLACE FUNCTION mysql.convert_varbit_to_int(pg_catalog.varbit) RETURNS pg_catalog.int4
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'convertVarbitToInt';

CREATE OR REPLACE FUNCTION mysql.cast_varbit_to_int(pg_catalog.varbit)
    RETURNS pg_catalog.int4 LANGUAGE plpgsql STRICT AS $$
DECLARE
tmp pg_catalog.int4;
BEGIN
    tmp = mysql.convert_varbit_to_int($1);
    IF tmp IS NOT NULL THEN
        RETURN tmp;
    ELSE
        RAISE EXCEPTION 'Out of range';
    END IF;
END;
$$;
CREATE CAST (pg_catalog.varbit AS pg_catalog.int4) WITH FUNCTION mysql.cast_varbit_to_int AS ASSIGNMENT;

CREATE OR REPLACE FUNCTION mysql.convert_varbit_to_bigint(pg_catalog.varbit) RETURNS pg_catalog.int8
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'convertVarbitToBigint';

CREATE OR REPLACE FUNCTION mysql.cast_varbit_to_bigint(pg_catalog.varbit)
    RETURNS pg_catalog.int8 LANGUAGE plpgsql STRICT AS $$
DECLARE
tmp pg_catalog.int8;
BEGIN
    tmp = mysql.convert_varbit_to_bigint($1);
    IF tmp IS NOT NULL THEN
        RETURN tmp;
    ELSE
        RAISE EXCEPTION 'Out of range';
    END IF;
END;
$$;
CREATE CAST (pg_catalog.varbit AS pg_catalog.int8) WITH FUNCTION mysql.cast_varbit_to_bigint AS ASSIGNMENT;

CREATE OR REPLACE FUNCTION mysql.convert_smallint_to_varbit(pg_catalog.int2) RETURNS pg_catalog.varbit
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'convertSmallintToVarbit';

CREATE OR REPLACE FUNCTION mysql.cast_smallint_to_varbit(pg_catalog.int2)
    RETURNS pg_catalog.varbit LANGUAGE plpgsql STRICT AS $$
BEGIN
    RETURN mysql.convert_smallint_to_varbit($1);
END;
$$;
CREATE CAST (pg_catalog.int2 AS pg_catalog.varbit) WITH FUNCTION mysql.cast_smallint_to_varbit AS ASSIGNMENT;

CREATE OR REPLACE FUNCTION mysql.convert_int_to_varbit(pg_catalog.int4) RETURNS pg_catalog.varbit
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'convertIntToVarbit';

CREATE OR REPLACE FUNCTION mysql.cast_int_to_varbit(pg_catalog.int4)
    RETURNS pg_catalog.varbit LANGUAGE plpgsql STRICT AS $$
BEGIN
    RETURN mysql.convert_int_to_varbit($1);
END;
$$;
CREATE CAST (pg_catalog.int4 AS pg_catalog.varbit) WITH FUNCTION mysql.cast_int_to_varbit AS ASSIGNMENT;

CREATE OR REPLACE FUNCTION mysql.convert_bigint_to_varbit(pg_catalog.int8) RETURNS pg_catalog.varbit
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'convertBigintToVarbit';

CREATE OR REPLACE FUNCTION mysql.cast_bigint_to_varbit(pg_catalog.int8)
    RETURNS pg_catalog.varbit LANGUAGE plpgsql STRICT AS $$
BEGIN
    RETURN mysql.convert_bigint_to_varbit($1);
END;
$$;
CREATE CAST (pg_catalog.int8 AS pg_catalog.varbit) WITH FUNCTION mysql.cast_bigint_to_varbit AS ASSIGNMENT;

CREATE OR REPLACE FUNCTION mysql.cast_bool_to_varbit(pg_catalog.bool)
    RETURNS pg_catalog.varbit LANGUAGE plpgsql STRICT AS $$
BEGIN
    IF $1 THEN
        RETURN b'1';
    ELSE
        RETURN b'0';
    END IF;
END;
$$;
CREATE CAST (pg_catalog.bool AS pg_catalog.varbit) WITH FUNCTION mysql.cast_bool_to_varbit AS ASSIGNMENT;

CREATE OR REPLACE FUNCTION mysql.cast_text_to_time(pg_catalog.text)
    RETURNS pg_catalog.time LANGUAGE plpgsql STRICT AS $$
BEGIN
    RETURN pg_catalog.time_in($1::cstring, 0::oid, -1);
END;
$$;
CREATE CAST (pg_catalog.text AS pg_catalog.time) WITH FUNCTION mysql.cast_text_to_time AS ASSIGNMENT;

CREATE OR REPLACE FUNCTION mysql.cast_text_to_date(pg_catalog.text)
    RETURNS pg_catalog.date LANGUAGE plpgsql STRICT AS $$
BEGIN
    RETURN pg_catalog.date_in($1::cstring);
END;
$$;
CREATE CAST (pg_catalog.text AS pg_catalog.date) WITH FUNCTION mysql.cast_text_to_date AS ASSIGNMENT;

CREATE OR REPLACE FUNCTION mysql.cast_text_to_timestamp(pg_catalog.text)
    RETURNS pg_catalog.timestamp LANGUAGE plpgsql STRICT AS $$
BEGIN
    RETURN pg_catalog.timestamp_in($1::cstring, 0::oid, -1);
END;
$$;
CREATE CAST (pg_catalog.text AS pg_catalog.timestamp) WITH FUNCTION mysql.cast_text_to_timestamp AS ASSIGNMENT;

CREATE OR REPLACE FUNCTION mysql.cast_text_to_timestamptz(pg_catalog.text)
    RETURNS pg_catalog.timestamptz LANGUAGE plpgsql STRICT AS $$
BEGIN
    RETURN pg_catalog.timestamptz_in($1::cstring, 0::oid, -1);
END;
$$;
CREATE CAST (pg_catalog.text AS pg_catalog.timestamptz) WITH FUNCTION mysql.cast_text_to_timestamptz AS ASSIGNMENT;

CREATE OR REPLACE FUNCTION mysql.convert_text_to_float8(pg_catalog.text) RETURNS pg_catalog.float8
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'convertTextToDouble';
CREATE CAST (pg_catalog.text AS pg_catalog.float8) WITH FUNCTION mysql.convert_text_to_float8 AS ASSIGNMENT;

CREATE OR REPLACE FUNCTION mysql.convert_varchar_to_float8(pg_catalog.varchar)
    RETURNS pg_catalog.float8 LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.convert_text_to_float8($1::text);
END;
$$;
CREATE CAST (pg_catalog.varchar AS pg_catalog.float8) WITH FUNCTION mysql.convert_varchar_to_float8 AS ASSIGNMENT;

CREATE OR REPLACE FUNCTION mysql.convert_char_to_float8(pg_catalog.char)
    RETURNS pg_catalog.float8 LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.convert_text_to_float8($1::text);
END;
$$;
CREATE CAST (pg_catalog.char AS pg_catalog.float8) WITH FUNCTION mysql.convert_char_to_float8 AS ASSIGNMENT;
