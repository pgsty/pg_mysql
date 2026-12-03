-- Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
-- Portions Copyright (c) 2019-2026, Halo Tech Co.,Ltd.

SET LOCAL search_path = mysql, pg_catalog, public;

-- Keep the generic array identity: a bool[] overload alone makes integer[]
-- resolution ambiguous against the existing polymorphic function.
CREATE OR REPLACE FUNCTION mysql.array_to_string_for_mysql(anyarray, text) RETURNS text
    LANGUAGE C STABLE STRICT PARALLEL RESTRICTED AS '$libdir/pg_mysql', 'mys_group_concat_binary';

CREATE OR REPLACE FUNCTION mysql.dummy_min_sfunc_for_bytea(bytea, bytea)
    RETURNS bytea LANGUAGE plpgsql AS $$
BEGIN
    RETURN $2;
END
$$;

CREATE OR REPLACE FUNCTION mysql.dummy_min_finalfunc_for_bytea(bytea)
    RETURNS bytea LANGUAGE plpgsql AS $$
BEGIN
    RETURN $1;
END
$$;

CREATE AGGREGATE mysql.dummy_min_for_bytea(bytea) (
    SFUNC=mysql.dummy_min_sfunc_for_bytea,
    STYPE=bytea,
    FINALFUNC=mysql.dummy_min_finalfunc_for_bytea
);

CREATE OR REPLACE FUNCTION mysql.sum_text(numeric, text) RETURNS numeric LANGUAGE plpgsql AS $$
DECLARE
    tmp numeric;
BEGIN
    tmp = mysql.convert_text_to_float8($2)::numeric;
    IF $1 IS NOT NULL THEN
        IF tmp IS NOT NULL THEN
            RETURN ($1 + tmp);
        ELSE
            RETURN $1;
        END IF;
    ELSE
        RETURN tmp;
    END IF;
END
$$;

CREATE OR REPLACE FUNCTION mysql.sum_text_final(numeric) RETURNS numeric LANGUAGE plpgsql AS $$
BEGIN
    RETURN $1;
END
$$;

CREATE AGGREGATE mysql.sum(text) (
    SFUNC=mysql.sum_text,
    STYPE=numeric,
    FINALFUNC=mysql.sum_text_final
);

CREATE OR REPLACE FUNCTION mysql.bit_or_varbit(pg_catalog.int8, pg_catalog.varbit)
    RETURNS pg_catalog.int8 LANGUAGE plpgsql AS $$
DECLARE
tmp pg_catalog.int8;
BEGIN
    IF $1 IS NOT NULL THEN
        tmp = $1 | ($2::pg_catalog.int8);
    ELSE
        tmp = $2::pg_catalog.int8;
    END IF;
    RETURN tmp;
END
$$;

CREATE OR REPLACE FUNCTION mysql.bit_or_varbit_final(pg_catalog.int8)
    RETURNS pg_catalog.int8 LANGUAGE plpgsql AS $$
BEGIN
    RETURN $1;
END
$$;

CREATE AGGREGATE mysql.bit_or(pg_catalog.varbit) (
    SFUNC=mysql.bit_or_varbit,
    STYPE=pg_catalog.int8,
    FINALFUNC=mysql.bit_or_varbit_final
);

CREATE OR REPLACE FUNCTION mysql.bit_and_varbit(pg_catalog.int8, pg_catalog.varbit)
    RETURNS pg_catalog.int8 LANGUAGE plpgsql AS $$
DECLARE
tmp pg_catalog.int8;
BEGIN
    IF $1 IS NOT NULL THEN
        tmp = $1 & ($2::pg_catalog.int8);
    ELSE
        tmp = $2::pg_catalog.int8;
    END IF;
    RETURN tmp;
END
$$;

CREATE OR REPLACE FUNCTION mysql.bit_and_varbit_final(pg_catalog.int8)
    RETURNS pg_catalog.int8 LANGUAGE plpgsql AS $$
BEGIN
    RETURN $1;
END
$$;

CREATE AGGREGATE mysql.bit_and(pg_catalog.varbit) (
    SFUNC=mysql.bit_and_varbit,
    STYPE=pg_catalog.int8,
    FINALFUNC=mysql.bit_and_varbit_final
);

CREATE OR REPLACE FUNCTION mysql.bit_xor_varbit(pg_catalog.int8, pg_catalog.varbit)
    RETURNS pg_catalog.int8 LANGUAGE plpgsql AS $$
DECLARE
tmp pg_catalog.int8;
BEGIN
    IF $1 IS NOT NULL THEN
        tmp = $1 ^ ($2::pg_catalog.int8);
    ELSE
        tmp = $2::pg_catalog.int8;
    END IF;
    RETURN tmp;
END
$$;

CREATE OR REPLACE FUNCTION mysql.bit_xor_varbit_final(pg_catalog.int8)
    RETURNS pg_catalog.int8 LANGUAGE plpgsql AS $$
BEGIN
    RETURN $1;
END
$$;

CREATE AGGREGATE mysql.bit_xor(pg_catalog.varbit) (
    SFUNC=mysql.bit_xor_varbit,
    STYPE=pg_catalog.int8,
    FINALFUNC=mysql.bit_xor_varbit_final
);

CREATE OR REPLACE FUNCTION mysql.sum_bool(bigint, pg_catalog.bool)
    RETURNS bigint LANGUAGE plpgsql AS $$
BEGIN
    IF $2 IS NOT NULL THEN
        IF $1 IS NOT NULL THEN
            RETURN $1 + $2::bigint;
        ELSE
            RETURN $2::bigint;
        END IF;
    ELSE
        RETURN $1;
    END IF;
END
$$;

CREATE OR REPLACE AGGREGATE mysql.sum(pg_catalog.bool) (
    SFUNC=mysql.sum_bool,
    STYPE=bigint
);

CREATE OR REPLACE FUNCTION mysql.text_avg_accum(internal, pg_catalog.text) RETURNS internal
    LANGUAGE C AS '$libdir/pg_mysql', 'textAvgAccum';

CREATE OR REPLACE AGGREGATE mysql.avg(pg_catalog.text) (
    SFUNC=mysql.text_avg_accum,
    STYPE=pg_catalog.internal,
    FINALFUNC=pg_catalog.numeric_avg
);
