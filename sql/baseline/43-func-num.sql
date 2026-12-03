-- Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
-- Portions Copyright (c) 2019-2026, Halo Tech Co.,Ltd.

SET LOCAL search_path = mysql, pg_catalog, public;

CREATE OR REPLACE FUNCTION mysql.round(integer) RETURNS integer LANGUAGE plpgsql AS $$
BEGIN
    IF $1 IS NOT NULL THEN
        RETURN $1;
    ELSE
        RETURN NULL;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.round(integer, integer) RETURNS integer LANGUAGE plpgsql AS $$
BEGIN
    IF $1 IS NOT NULL THEN
        RETURN $1;
    ELSE
        RETURN NULL;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.round(numeric) RETURNS integer LANGUAGE plpgsql AS $$
BEGIN
    IF $1 IS NOT NULL THEN
        RETURN $1::integer;
    ELSE
        RETURN NULL;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.round(numeric, integer) RETURNS numeric LANGUAGE plpgsql AS $$
BEGIN
    IF ($1 IS NOT NULL) AND ($2 IS NOT NULL) THEN
        RETURN pg_catalog.round($1, $2);
    ELSE
        RETURN NULL;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.round(text) RETURNS numeric LANGUAGE plpgsql AS $$
BEGIN
    IF $1 IS NOT NULL THEN
        RETURN pg_catalog.round(mysql.convert_text_to_digit_text_for_mysql($1)::numeric);
    ELSE
        RETURN NULL;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.round(text, integer) RETURNS numeric LANGUAGE plpgsql AS $$
BEGIN
    IF ($1 IS NOT NULL) AND ($2 IS NOT NULL) THEN

        IF 0 < $2 THEN
            RETURN pg_catalog.round(mysql.convert_text_to_digit_text_for_mysql($1)::numeric, $2);
        ELSIF $2 = 0 THEN
            RETURN pg_catalog.round(mysql.convert_text_to_digit_text_for_mysql($1)::numeric);
        ELSE
            RETURN 0;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.ceil_for_mysql(text) RETURNS bigint
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'ceil_for_mysql';

CREATE OR REPLACE FUNCTION mysql.floor_for_mysql(text) RETURNS bigint
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'floor_for_mysql';

CREATE OR REPLACE FUNCTION mysql.ceil(text) RETURNS bigint LANGUAGE plpgsql AS $$
BEGIN
    IF ($1 IS NOT NULL) THEN
        RAISE NOTICE 'mysql.ceil(text) [%]', $1;
        RETURN mysql.ceil_for_mysql($1);
    ELSE
        RETURN NULL;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.ceiling(text) RETURNS bigint LANGUAGE plpgsql AS $$
BEGIN
    IF ($1 IS NOT NULL) THEN
        RAISE NOTICE 'mysql.ceiling(text) [%]', $1;
        RETURN mysql.ceil_for_mysql($1);
    ELSE
        RETURN NULL;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.floor(text) RETURNS bigint LANGUAGE plpgsql AS $$
BEGIN
    IF ($1 IS NOT NULL) THEN
        RETURN mysql.floor_for_mysql($1);
    ELSE
        RETURN NULL;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.mod(mysql.smallint, mysql.smallint)
    RETURNS mysql.smallint LANGUAGE plpgsql IMMUTABLE STRICT AS $$
BEGIN
    IF ($1 IS NOT NULL) AND ($2 IS NOT NULL) THEN
        IF $2 != 0 THEN
            RETURN pg_catalog.mod($1, $2);
        ELSE
            RETURN NULL;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.mod(integer, integer)
    RETURNS integer LANGUAGE plpgsql IMMUTABLE STRICT AS $$
BEGIN
    IF ($1 IS NOT NULL) AND ($2 IS NOT NULL) THEN
        IF $2 != 0 THEN
            RETURN pg_catalog.mod($1, $2);
        ELSE
            RETURN NULL;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.mod(bigint, bigint)
    RETURNS bigint LANGUAGE plpgsql IMMUTABLE STRICT AS $$
BEGIN
    IF ($1 IS NOT NULL) AND ($2 IS NOT NULL) THEN
        IF $2 != 0 THEN
            RETURN pg_catalog.mod($1, $2);
        ELSE
            RETURN NULL;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.mod(text, mysql.smallint)
    RETURNS numeric LANGUAGE plpgsql IMMUTABLE STRICT AS $$
DECLARE
    tmp1 numeric;
BEGIN
    IF ($1 IS NOT NULL) AND ($2 IS NOT NULL) THEN
        IF $2 != 0 THEN
            tmp1 = mysql.convert_text_to_float8($1);
            RETURN pg_catalog.mod(tmp1, $2::numeric);
        ELSE
            RETURN NULL;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.mod(text, int)
    RETURNS numeric LANGUAGE plpgsql IMMUTABLE STRICT AS $$
DECLARE
    tmp1 numeric;
BEGIN
    IF ($1 IS NOT NULL) AND ($2 IS NOT NULL) THEN
        IF $2 != 0 THEN
            tmp1 = mysql.convert_text_to_float8($1);
            RETURN pg_catalog.mod(tmp1, $2::numeric);
        ELSE
            RETURN NULL;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.mod(text, bigint)
    RETURNS numeric LANGUAGE plpgsql IMMUTABLE STRICT AS $$
DECLARE
    tmp1 numeric;
BEGIN
    IF ($1 IS NOT NULL) AND ($2 IS NOT NULL) THEN
        IF $2 != 0 THEN
            tmp1 = mysql.convert_text_to_float8($1);
            RETURN pg_catalog.mod(tmp1, $2::numeric);
        ELSE
            RETURN NULL;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.mod(mysql.smallint, text)
    RETURNS numeric LANGUAGE plpgsql IMMUTABLE STRICT AS $$
DECLARE
    tmp2 numeric;
BEGIN
    IF ($1 IS NOT NULL) AND ($2 IS NOT NULL) THEN
        tmp2 = mysql.convert_text_to_float8($2);
        IF tmp2 != 0 THEN
            RETURN pg_catalog.mod($1::numeric, tmp2);
        ELSE
            RETURN NULL;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.mod(int, text)
    RETURNS numeric LANGUAGE plpgsql IMMUTABLE STRICT AS $$
DECLARE
    tmp2 numeric;
BEGIN
    IF ($1 IS NOT NULL) AND ($2 IS NOT NULL) THEN
        tmp2 = mysql.convert_text_to_float8($2);
        IF tmp2 != 0 THEN
            RETURN pg_catalog.mod($1::numeric, tmp2);
        ELSE
            RETURN NULL;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.mod(bigint, text)
    RETURNS numeric LANGUAGE plpgsql IMMUTABLE STRICT AS $$
DECLARE
    tmp2 numeric;
BEGIN
    IF ($1 IS NOT NULL) AND ($2 IS NOT NULL) THEN
        tmp2 = mysql.convert_text_to_float8($2);
        IF tmp2 != 0 THEN
            RETURN pg_catalog.mod($1::numeric, tmp2);
        ELSE
            RETURN NULL;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.mod(text, numeric)
    RETURNS numeric LANGUAGE plpgsql IMMUTABLE STRICT AS $$
DECLARE
    tmp1 numeric;
BEGIN
    IF ($1 IS NOT NULL) AND ($2 IS NOT NULL) THEN
        IF $2 != 0 THEN
            tmp1 = mysql.convert_text_to_float8($1);
            RETURN pg_catalog.mod(tmp1, $2);
        ELSE
            RETURN NULL;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.mod(numeric, text)
    RETURNS numeric LANGUAGE plpgsql IMMUTABLE STRICT AS $$
DECLARE
    tmp2 numeric;
BEGIN
    IF ($1 IS NOT NULL) AND ($2 IS NOT NULL) THEN
        tmp2 = mysql.convert_text_to_float8($2);
        IF tmp2 != 0 THEN
            RETURN pg_catalog.mod($1, tmp2);
        ELSE
            RETURN NULL;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.mod(text, text)
    RETURNS numeric LANGUAGE plpgsql IMMUTABLE STRICT AS $$
DECLARE
    tmp1 numeric;
    tmp2 numeric;
BEGIN
    IF ($1 IS NOT NULL) AND ($2 IS NOT NULL) THEN
        tmp1 = mysql.convert_text_to_float8($1);
        tmp2 = mysql.convert_text_to_float8($2);
        IF tmp2 != 0 THEN
            RETURN pg_catalog.mod(tmp1, tmp2);
        ELSE
            RETURN NULL;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.rand() RETURNS numeric LANGUAGE plpgsql AS $$
BEGIN
    RETURN pg_catalog.random();
END
$$;

CREATE OR REPLACE FUNCTION mysql.rand(integer) RETURNS numeric LANGUAGE plpgsql AS $$
BEGIN
    RETURN pg_catalog.random();
END
$$;

CREATE OR REPLACE FUNCTION mysql.rand(bigint) RETURNS numeric LANGUAGE plpgsql AS $$
BEGIN
    RETURN pg_catalog.random();
END
$$;

CREATE OR REPLACE FUNCTION mysql.truncate(numeric, integer)
    RETURNS numeric LANGUAGE plpgsql IMMUTABLE STRICT AS $$
BEGIN
    RETURN pg_catalog.trunc($1, $2);
END
$$;

CREATE OR REPLACE FUNCTION mysql.log(pg_catalog.numeric)
    RETURNS pg_catalog.numeric LANGUAGE plpgsql STRICT AS $$
BEGIN
    IF 0 < $1 THEN
        RETURN pg_catalog.log(2.718281828, $1);
    ELSE
        RETURN NULL;
    END IF;
END
$$;

CREATE OR REPLACE FUNCTION mysql.log(pg_catalog.int8)
    RETURNS pg_catalog.numeric LANGUAGE plpgsql STRICT AS $$
BEGIN
    IF 0 < $1 THEN
        RETURN pg_catalog.log(2.718281828, $1);
    ELSE
        RETURN NULL;
    END IF;
END
$$;

CREATE OR REPLACE FUNCTION mysql.log(pg_catalog.int4)
    RETURNS pg_catalog.numeric LANGUAGE plpgsql STRICT AS $$
BEGIN
    IF 0 < $1 THEN
        RETURN pg_catalog.log(2.718281828, $1);
    ELSE
        RETURN NULL;
    END IF;
END
$$;

CREATE OR REPLACE FUNCTION mysql.log(pg_catalog.int2)
    RETURNS pg_catalog.numeric LANGUAGE plpgsql STRICT AS $$
BEGIN
    IF 0 < $1 THEN
        RETURN pg_catalog.log(2.718281828, $1);
    ELSE
        RETURN NULL;
    END IF;
END
$$;

CREATE OR REPLACE FUNCTION mysql.sqrt(pg_catalog.numeric)
    RETURNS pg_catalog.numeric LANGUAGE plpgsql STRICT AS $$
BEGIN
    IF 0 <= $1 THEN
        RETURN pg_catalog.sqrt($1);
    ELSE
        RETURN NULL;
    END IF;
END
$$;

CREATE OR REPLACE FUNCTION mysql.sqrt(pg_catalog.int8)
    RETURNS pg_catalog.numeric LANGUAGE plpgsql STRICT AS $$
BEGIN
    IF 0 <= $1 THEN
        RETURN pg_catalog.sqrt($1);
    ELSE
        RETURN NULL;
    END IF;
END
$$;

CREATE OR REPLACE FUNCTION mysql.sqrt(pg_catalog.int4)
    RETURNS pg_catalog.numeric LANGUAGE plpgsql STRICT AS $$
BEGIN
    IF 0 <= $1 THEN
        RETURN pg_catalog.sqrt($1);
    ELSE
        RETURN NULL;
    END IF;
END
$$;

CREATE OR REPLACE FUNCTION mysql.sqrt(pg_catalog.int2)
    RETURNS pg_catalog.numeric LANGUAGE plpgsql STRICT AS $$
BEGIN
    IF 0 <= $1 THEN
        RETURN pg_catalog.sqrt($1);
    ELSE
        RETURN NULL;
    END IF;
END
$$;

CREATE OR REPLACE FUNCTION mysql.conv(pg_catalog.int8, pg_catalog.int4, pg_catalog.int4)
    RETURNS pg_catalog.text LANGUAGE plpgsql STRICT AS $$
BEGIN
    IF $2 = 10 THEN
        IF $3 = 2 THEN
            RETURN mysql.convert_bigint_to_varbit($1)::pg_catalog.text;
        ELSIF $3 = 16 THEN
            RETURN to_hex($1);
        ELSIF $3 = 10 THEN
            IF 0 <= $1 THEN
                RETURN $1;
            ELSE
                RAISE EXCEPTION 'unsupport data scope';
            END IF;
        ELSE
            RAISE EXCEPTION 'unsupport number system';
        END IF;
    ELSE
        RAISE EXCEPTION 'unsupport number system';
        RETURN NULL;
    END IF;
END
$$;

CREATE OR REPLACE FUNCTION mysql.is_valid_binary(text) RETURNS pg_catalog.bool
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'isValidBinary';

CREATE OR REPLACE FUNCTION mysql.convert_text_varbit_to_bigint(text) RETURNS pg_catalog.int8
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'convertTextVarbitToBigint';

CREATE OR REPLACE FUNCTION mysql.is_valid_hex(text) RETURNS pg_catalog.bool
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'isValidHex';

CREATE OR REPLACE FUNCTION mysql.is_numeric(pg_catalog.text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql VOLATILE STRICT AS $$
BEGIN
    RETURN $1 ~ '^([+-]?[0-9]+[.]?[0-9]*|[.][0-9]+)$';
END
$$;

CREATE OR REPLACE FUNCTION mysql.convert_text_to_int8(text) RETURNS pg_catalog.int8
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'convertTextToInt8';

CREATE OR REPLACE FUNCTION mysql.convert_text_hex_to_text_varbit(text) RETURNS pg_catalog.text
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'convertTextHexToTextVarbit';

CREATE OR REPLACE FUNCTION mysql.conv(pg_catalog.text, pg_catalog.int4, pg_catalog.int4)
    RETURNS pg_catalog.text LANGUAGE plpgsql STRICT AS $$
DECLARE
    isValidBin pg_catalog.bool;
    isValidHex pg_catalog.bool;
    tmp pg_catalog.int8;
BEGIN
    IF $2 = 2 THEN
        isValidBin = mysql.is_valid_binary($1);
        IF isValidBin = TRUE THEN
            IF $3 = 2 THEN
                RETURN $1;
            ELSIF $3 = 10 THEN
                tmp = mysql.convert_text_varbit_to_bigint($1);
                IF tmp IS NOT NULL THEN
                    RETURN tmp::pg_catalog.text;
                ELSE
                    RAISE EXCEPTION 'unsupport data scope';
                END IF;
            ELSIF $3 = 16 THEN
                RETURN to_hex(mysql.convert_text_varbit_to_bigint($1))::pg_catalog.text;
            ELSE
                RAISE EXCEPTION 'unsupport number system';
            END IF;
        ELSE
            RETURN '0';
        END IF;
    ELSIF $2 = 10 THEN
        tmp = mysql.convert_text_to_int8($1);
        IF $3 = 2 THEN
            RETURN mysql.convert_bigint_to_varbit(tmp)::pg_catalog.text;
        ELSIF $3 = 16 THEN
            RETURN to_hex(tmp);
        ELSIF $3 = 10 THEN
            IF 0 <= tmp THEN
                RETURN tmp;
            ELSE
                RAISE EXCEPTION 'unsupport data scope';
            END IF;
        ELSE
            RAISE EXCEPTION 'unsupport number system';
        END IF;
    ELSIF $2 = 16 THEN
        isValidHex = mysql.is_valid_hex($1);
        IF isValidHex = TRUE THEN
            IF $3 = 2 THEN
                RETURN mysql.convert_text_hex_to_text_varbit($1);
            ELSIF $3 = 10 THEN
                tmp = mysql.convert_text_varbit_to_bigint(mysql.convert_text_hex_to_text_varbit($1));
                IF tmp IS NOT NULL THEN
                    RETURN tmp::pg_catalog.text;
                ELSE
                    RAISE EXCEPTION 'unsupport data scope';
                END IF;
            ELSIF $3 = 16 THEN
                RETURN $1;
            ELSE
                RAISE EXCEPTION 'unsupport number system';
            END IF;
        ELSE
            RETURN '0';
        END IF;
    ELSE
        RAISE EXCEPTION 'unsupport number system';
    END IF;
END
$$;

CREATE OR REPLACE FUNCTION mysql.bit_count(pg_catalog.text)
    RETURNS pg_catalog.int4 LANGUAGE plpgsql VOLATILE STRICT AS $$
BEGIN
    -- for bit_count(NULL)
    RETURN NULL;
END
$$;

CREATE OR REPLACE FUNCTION mysql.bit_count(pg_catalog.int8)
    RETURNS pg_catalog.int4 LANGUAGE plpgsql VOLATILE STRICT AS $$
DECLARE
num pg_catalog.int4;
BEGIN
    num = pg_catalog.bit_count($1::pg_catalog.bit(64));
    RETURN num;
END
$$;

CREATE OR REPLACE FUNCTION mysql.bit_count(pg_catalog.bytea)
    RETURNS pg_catalog.int4 LANGUAGE plpgsql VOLATILE STRICT AS $$
BEGIN
    RETURN mysql.bit_count($1::pg_catalog.int8);
END
$$;

CREATE OR REPLACE FUNCTION mysql.log2(double precision)
    RETURNS pg_catalog.numeric LANGUAGE plpgsql IMMUTABLE STRICT AS $$
BEGIN
    IF ($1 != 0) THEN
        RETURN pg_catalog.log(2, $1::pg_catalog.numeric);
    ELSE
        RETURN NULL;
    END IF;
END
$$;

CREATE OR REPLACE FUNCTION mysql.log2(pg_catalog.numeric)
    RETURNS pg_catalog.numeric LANGUAGE plpgsql IMMUTABLE STRICT AS $$
BEGIN
    IF ($1 != 0) THEN
        RETURN pg_catalog.log(2, $1);
    ELSE
        RETURN NULL;
    END IF;
END
$$;
