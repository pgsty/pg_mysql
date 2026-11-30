-- Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
-- Portions Copyright (c) 2019-2026, Halo Tech Co.,Ltd.

SET LOCAL search_path = mysql, pg_catalog, public;

-- Keep the generic array identity: a bool[] overload alone makes integer[]
-- resolution ambiguous against the existing polymorphic function.
CREATE OR REPLACE FUNCTION mysql.array_to_string_for_mysql(anyarray,text) RETURNS text
    AS '$libdir/pg_mysql','mys_group_concat_binary' LANGUAGE C STABLE STRICT PARALLEL RESTRICTED;

CREATE OR REPLACE FUNCTION mysql.dummy_min_sfunc_for_bytea(bytea, bytea)
RETURNS bytea
LANGUAGE plpgsql
AS $$
BEGIN
    return $2;
END
$$;

CREATE OR REPLACE FUNCTION mysql.dummy_min_finalfunc_for_bytea(bytea)
RETURNS bytea
LANGUAGE plpgsql
AS $$
BEGIN
    RETURN $1;
END
$$;

CREATE AGGREGATE mysql.dummy_min_for_bytea(bytea) (
    SFUNC=mysql.dummy_min_sfunc_for_bytea,
    STYPE=bytea,
    FINALFUNC=mysql.dummy_min_finalfunc_for_bytea
);

CREATE OR REPLACE FUNCTION mysql.sum_text(numeric, text)
RETURNS numeric
AS
$$
DECLARE
    tmp numeric;
BEGIN
    tmp = mysql.convert_text_to_float8($2)::numeric;
    IF $1 IS NOT NULL THEN
        IF tmp IS NOT NULL THEN
            return ($1 + tmp);
        ELSE
            return $1;
        END IF;
    ELSE
        return tmp;
    END IF;
END
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.sum_text_final(numeric)
RETURNS numeric
AS
$$
BEGIN
    return $1;
END
$$
LANGUAGE plpgsql;

CREATE AGGREGATE mysql.sum(text) (
    SFUNC=mysql.sum_text,
    STYPE=numeric,
    FINALFUNC=mysql.sum_text_final
);

CREATE OR REPLACE FUNCTION mysql.bit_or_varbit(pg_catalog.int8, pg_catalog.varbit)
RETURNS pg_catalog.int8
AS 
$$
DECLARE
tmp pg_catalog.int8;
BEGIN
    if $1 is not null then
        tmp = $1 | ($2::pg_catalog.int8);
    else
        tmp = $2::pg_catalog.int8;
    end if;
    return tmp;
END
$$
LANGUAGE 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.bit_or_varbit_final(pg_catalog.int8)
RETURNS pg_catalog.int8
AS 
$$
BEGIN
    return $1;
END
$$
LANGUAGE 'plpgsql';

CREATE AGGREGATE mysql.bit_or(pg_catalog.varbit) (
    SFUNC=mysql.bit_or_varbit,
    STYPE=pg_catalog.int8,
    FINALFUNC=mysql.bit_or_varbit_final
);

CREATE OR REPLACE FUNCTION mysql.bit_and_varbit(pg_catalog.int8, pg_catalog.varbit)
RETURNS pg_catalog.int8
AS 
$$
DECLARE
tmp pg_catalog.int8;
BEGIN
    if $1 is not null then
        tmp = $1 & ($2::pg_catalog.int8);
    else
        tmp = $2::pg_catalog.int8;
    end if;
    return tmp;
END
$$
LANGUAGE 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.bit_and_varbit_final(pg_catalog.int8)
RETURNS pg_catalog.int8
AS 
$$
BEGIN
    return $1;
END
$$
LANGUAGE 'plpgsql';

CREATE AGGREGATE mysql.bit_and(pg_catalog.varbit) (
    SFUNC=mysql.bit_and_varbit,
    STYPE=pg_catalog.int8,
    FINALFUNC=mysql.bit_and_varbit_final
);

CREATE OR REPLACE FUNCTION mysql.bit_xor_varbit(pg_catalog.int8, pg_catalog.varbit)
RETURNS pg_catalog.int8
AS 
$$
DECLARE
tmp pg_catalog.int8;
BEGIN
    if $1 is not null then
        tmp = $1 ^ ($2::pg_catalog.int8);
    else
        tmp = $2::pg_catalog.int8;
    end if;
    return tmp;
END
$$
LANGUAGE 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.bit_xor_varbit_final(pg_catalog.int8)
RETURNS pg_catalog.int8
AS 
$$
BEGIN
    return $1;
END
$$
LANGUAGE 'plpgsql';

CREATE AGGREGATE mysql.bit_xor(pg_catalog.varbit) (
    SFUNC=mysql.bit_xor_varbit,
    STYPE=pg_catalog.int8,
    FINALFUNC=mysql.bit_xor_varbit_final
);

CREATE OR REPLACE FUNCTION mysql.sum_bool(bigint, pg_catalog.bool)
RETURNS bigint
AS
$$
BEGIN
    if $2 is not null then
        if $1 is not null then
            return $1 + $2::bigint;
        else
            return $2::bigint;
        end if;
    else
        return $1;
    end if;
END
$$
LANGUAGE plpgsql;

create or replace aggregate mysql.sum(pg_catalog.bool) (
    SFUNC=mysql.sum_bool,
    STYPE=bigint
);

CREATE OR REPLACE FUNCTION mysql.text_avg_accum(internal, pg_catalog.text)
RETURNS internal
AS '$libdir/pg_mysql', 'textAvgAccum'
LANGUAGE C;

create or replace aggregate mysql.avg(pg_catalog.text) (
    SFUNC=mysql.text_avg_accum,
    STYPE=pg_catalog.internal,
    FINALFUNC=pg_catalog.numeric_avg
);
