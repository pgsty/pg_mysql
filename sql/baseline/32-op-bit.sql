-- Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
-- Portions Copyright (c) 2019-2026, Halo Tech Co.,Ltd.

SET LOCAL search_path = mysql, pg_catalog, public;

CREATE OR REPLACE FUNCTION mysql.byteacondandbytea(bytea, bytea) RETURNS pg_catalog.bool
    LANGUAGE C IMMUTABLE AS '$libdir/pg_mysql', 'byteaCondAndByteaCImp';

CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.byteacondandbytea,
    LEFTARG = bytea,
    RIGHTARG = bytea
);

CREATE OR REPLACE FUNCTION mysql.byteacondorbytea(bytea, bytea) RETURNS pg_catalog.bool
    LANGUAGE C IMMUTABLE AS '$libdir/pg_mysql', 'byteaCondOrByteaCImp';

CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.byteacondorbytea,
    LEFTARG = bytea,
    RIGHTARG = bytea
);

CREATE OR REPLACE FUNCTION mysql.byteaandbytea(bytea, bytea) RETURNS pg_catalog.int8
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'byteaAndByteaCImp';

CREATE OPERATOR mysql.& (
    FUNCTION = mysql.byteaandbytea,
    LEFTARG = bytea,
    RIGHTARG = bytea
);

CREATE OR REPLACE FUNCTION mysql.byteaorbytea(bytea, bytea) RETURNS pg_catalog.int8
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'byteaOrByteaCImp';

CREATE OPERATOR mysql.| (
    FUNCTION = mysql.byteaorbytea,
    LEFTARG = bytea,
    RIGHTARG = bytea
);

CREATE OR REPLACE FUNCTION mysql.anycompatiblecondandbytea(pg_catalog.anycompatible, bytea)
    RETURNS pg_catalog.bool LANGUAGE C IMMUTABLE AS '$libdir/pg_mysql', 'anycompatibleCondAndByteaCImp';

CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.anycompatiblecondandbytea,
    LEFTARG = pg_catalog.anycompatible,
    RIGHTARG = bytea
);

CREATE OR REPLACE FUNCTION mysql.byteacondandanycompatible(bytea, pg_catalog.anycompatible)
    RETURNS pg_catalog.bool LANGUAGE C IMMUTABLE AS '$libdir/pg_mysql', 'byteaCondAndAnycompatibleCImp';

CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.byteacondandanycompatible,
    LEFTARG = bytea,
    RIGHTARG = pg_catalog.anycompatible
);

CREATE OR REPLACE FUNCTION mysql.anycompatiblecondorbytea(pg_catalog.anycompatible, bytea)
    RETURNS pg_catalog.bool LANGUAGE C IMMUTABLE AS '$libdir/pg_mysql', 'anycompatibleCondOrByteaCImp';

CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.anycompatiblecondorbytea,
    LEFTARG = pg_catalog.anycompatible,
    RIGHTARG = bytea
);

CREATE OR REPLACE FUNCTION mysql.byteacondoranycompatible(bytea, pg_catalog.anycompatible)
    RETURNS pg_catalog.bool LANGUAGE C IMMUTABLE AS '$libdir/pg_mysql', 'byteaCondOrAnycompatibleCImp';

CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.byteacondoranycompatible,
    LEFTARG = bytea,
    RIGHTARG = pg_catalog.anycompatible
);

CREATE OR REPLACE FUNCTION mysql.anycompatibleandbytea(pg_catalog.anycompatible, bytea)
    RETURNS pg_catalog.int8 LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'anycompatibleAndByteaCImp';

CREATE OPERATOR mysql.& (
    FUNCTION = mysql.anycompatibleandbytea,
    LEFTARG = pg_catalog.anycompatible,
    RIGHTARG = bytea
);

CREATE OR REPLACE FUNCTION mysql.byteaandanycompatible(bytea, pg_catalog.anycompatible)
    RETURNS pg_catalog.int8 LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'byteaAndAnycompatibleCImp';

CREATE OPERATOR mysql.& (
    FUNCTION = mysql.byteaandanycompatible,
    LEFTARG = bytea,
    RIGHTARG = pg_catalog.anycompatible
);

CREATE OR REPLACE FUNCTION mysql.anycompatibleorbytea(pg_catalog.anycompatible, bytea)
    RETURNS pg_catalog.int8 LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'anycompatibleOrByteaCImp';

CREATE OPERATOR mysql.| (
    FUNCTION = mysql.anycompatibleorbytea,
    LEFTARG = pg_catalog.anycompatible,
    RIGHTARG = bytea
);

CREATE OR REPLACE FUNCTION mysql.byteaoranycompatible(bytea, pg_catalog.anycompatible)
    RETURNS pg_catalog.int8 LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'byteaOrAnycompatibleCImp';

CREATE OPERATOR mysql.| (
    FUNCTION = mysql.byteaoranycompatible,
    LEFTARG = bytea,
    RIGHTARG = pg_catalog.anycompatible
);

CREATE OR REPLACE FUNCTION mysql.int4leftmoveint2(pg_catalog.int4, pg_catalog.int2)
    RETURNS pg_catalog.int8 LANGUAGE plpgsql AS $$
BEGIN
        RETURN mysql.int4leftmoveint4($1, $2::pg_catalog.int4);
END
$$;

CREATE OR REPLACE FUNCTION mysql.int2leftmoveint2(pg_catalog.int2, pg_catalog.int2)
    RETURNS pg_catalog.int8 LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.int2leftmoveint4($1, $2::pg_catalog.int4);
END
$$;

CREATE OPERATOR mysql.<< (
    FUNCTION = mysql.int2leftmoveint2,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.int2
);

CREATE OR REPLACE FUNCTION mysql.int2leftmoveint4(pg_catalog.int2, pg_catalog.int4)
    RETURNS pg_catalog.int8 LANGUAGE plpgsql AS $$
DECLARE
ret pg_catalog.int8;
BEGIN
    IF $1 IS NOT NULL AND $2 IS NOT NULL THEN
        IF 0 <= $1 THEN
            IF 0 <= $2 THEN
                ret = $1;
                FOR i IN 1..$2 LOOP
                    ret = ret * 2;
                END LOOP;
                RETURN ret;
            ELSE
                RETURN 0;
            END IF;
        ELSE
            RAISE EXCEPTION 'bigint out of range';
            -- MySQL supports BIGINT UNSIGNED. The mimus bigint is signed.
            -- return 18446744073709551600 - ((0 - $1) << $2::pg_catalog.int4);
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END
$$;

CREATE OPERATOR mysql.<< (
    FUNCTION = mysql.int2leftmoveint4,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.int4
);

CREATE OR REPLACE FUNCTION mysql.int2leftmoveint8(pg_catalog.int2, pg_catalog.int8)
    RETURNS pg_catalog.int8 LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.int2leftmoveint4($1, $2::pg_catalog.int4);
END
$$;

CREATE OPERATOR mysql.<< (
    FUNCTION = mysql.int2leftmoveint8,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.int8
);

CREATE OPERATOR mysql.<< (
    FUNCTION = mysql.int4leftmoveint2,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.int2
);

CREATE OR REPLACE FUNCTION mysql.int4leftmoveint4(pg_catalog.int4, pg_catalog.int4)
    RETURNS pg_catalog.int8 LANGUAGE plpgsql AS $$
DECLARE
ret pg_catalog.int8;
BEGIN
    IF $1 IS NOT NULL AND $2 IS NOT NULL THEN
        IF 0 <= $1 THEN
            IF 0 <= $2 THEN
                ret = $1;
                FOR i IN 1..$2 LOOP
                    ret = ret * 2;
                END LOOP;
                RETURN ret;
            ELSE
                RETURN 0;
            END IF;
        ELSE
            RAISE EXCEPTION 'bigint out of range';
            -- MySQL supports BIGINT UNSIGNED. The mimus bigint is signed.
            -- return 18446744073709551600 - ((0 - $1) << $2::pg_catalog.int4);
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END
$$;

CREATE OPERATOR mysql.<< (
    FUNCTION = mysql.int4leftmoveint4,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.int4
);

CREATE OR REPLACE FUNCTION mysql.int4leftmoveint8(pg_catalog.int4, pg_catalog.int8)
    RETURNS pg_catalog.int8 LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.int4leftmoveint4($1, $2::pg_catalog.int4);
END
$$;

CREATE OPERATOR mysql.<< (
    FUNCTION = mysql.int4leftmoveint8,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.int8
);

CREATE OR REPLACE FUNCTION mysql.int8leftmoveint2(pg_catalog.int8, pg_catalog.int2)
    RETURNS pg_catalog.int8 LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.int8leftmoveint4($1, $2::pg_catalog.int4);
END
$$;

CREATE OPERATOR mysql.<< (
    FUNCTION = mysql.int8leftmoveint2,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int2
);

CREATE OR REPLACE FUNCTION mysql.int8leftmoveint4(pg_catalog.int8, pg_catalog.int4)
    RETURNS pg_catalog.int8 LANGUAGE plpgsql AS $$
DECLARE
ret pg_catalog.int8;
BEGIN
    IF $1 IS NOT NULL AND $2 IS NOT NULL THEN
        IF 0 <= $1 THEN
            IF 0 <= $2 THEN
                ret = $1;
                FOR i IN 1..$2 LOOP
                    ret = ret * 2;
                END LOOP;
                RETURN ret;
            ELSE
                RETURN 0;
            END IF;
        ELSE
            RAISE EXCEPTION 'bigint out of range';
            -- MySQL supports BIGINT UNSIGNED. The mimus bigint is signed.
            -- return 18446744073709551600 - ((0 - $1) << $2::pg_catalog.int4);
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END
$$;

CREATE OPERATOR mysql.<< (
    FUNCTION = mysql.int8leftmoveint4,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int4
);

CREATE OR REPLACE FUNCTION mysql.int8leftmoveint8(pg_catalog.int8, pg_catalog.int8)
    RETURNS pg_catalog.int8 LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.int8leftmoveint4($1, $2::pg_catalog.int4);
END
$$;

CREATE OPERATOR mysql.<< (
    FUNCTION = mysql.int8leftmoveint8,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int8
);

CREATE OR REPLACE FUNCTION mysql.int2rightmoveint2(pg_catalog.int2, pg_catalog.int2)
    RETURNS pg_catalog.int8 LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.int2rightmoveint4($1, $2::pg_catalog.int4);
END
$$;

CREATE OPERATOR mysql.>> (
    FUNCTION = mysql.int2rightmoveint2,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.int2
);

CREATE OR REPLACE FUNCTION mysql.int2rightmoveint4(pg_catalog.int2, pg_catalog.int4)
    RETURNS pg_catalog.int8 LANGUAGE plpgsql AS $$
DECLARE
ret pg_catalog.int8;
BEGIN
    IF $1 IS NOT NULL AND $2 IS NOT NULL THEN
        IF 0 <= $1 THEN
            IF 0 <= $2 THEN
                ret = $1;
                FOR i IN 1..$2 LOOP
                    ret = ret / 2;
                END LOOP;
                RETURN ret;
            ELSE
                RETURN 0;
            END IF;
        ELSE
            IF 0 <= $2 THEN
                RAISE EXCEPTION 'bigint out of range';
                -- MySQL supports BIGINT UNSIGNED. The mimus bigint is signed.
                -- return 18446744073709551600 - ((0 - $1) >> $2::pg_catalog.int4);
            ELSE
                RETURN 0;
            END IF;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END
$$;

CREATE OPERATOR mysql.>> (
    FUNCTION = mysql.int2rightmoveint4,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.int4
);

CREATE OR REPLACE FUNCTION mysql.int2rightmoveint8(pg_catalog.int2, pg_catalog.int8)
    RETURNS pg_catalog.int8 LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.int2rightmoveint4($1, $2::pg_catalog.int4);
END
$$;

CREATE OPERATOR mysql.>> (
    FUNCTION = mysql.int2rightmoveint8,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.int8
);

CREATE OR REPLACE FUNCTION mysql.int4rightmoveint2(pg_catalog.int4, pg_catalog.int2)
    RETURNS pg_catalog.int8 LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.int4rightmoveint4($1, $2::pg_catalog.int4);
END
$$;

CREATE OPERATOR mysql.>> (
    FUNCTION = mysql.int4rightmoveint2,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.int2
);

CREATE OR REPLACE FUNCTION mysql.int4rightmoveint4(pg_catalog.int4, pg_catalog.int4)
    RETURNS pg_catalog.int8 LANGUAGE plpgsql AS $$
DECLARE
ret pg_catalog.int8;
BEGIN
    IF $1 IS NOT NULL AND $2 IS NOT NULL THEN
        IF 0 <= $1 THEN
            IF 0 <= $2 THEN
                ret = $1;
                FOR i IN 1..$2 LOOP
                    ret = ret / 2;
                END LOOP;
                RETURN ret;
            ELSE
                RETURN 0;
            END IF;
        ELSE
            IF 0 <= $2 THEN
                RAISE EXCEPTION 'bigint out of range';
                -- MySQL supports BIGINT UNSIGNED. The mimus bigint is signed.
                -- return 18446744073709551600 - ((0 - $1) >> $2::pg_catalog.int4);
            ELSE
                RETURN 0;
            END IF;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END
$$;

CREATE OPERATOR mysql.>> (
    FUNCTION = mysql.int4rightmoveint4,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.int4
);

CREATE OR REPLACE FUNCTION mysql.int4rightmoveint8(pg_catalog.int4, pg_catalog.int8)
    RETURNS pg_catalog.int8 LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.int4rightmoveint4($1, $2::pg_catalog.int4);
END
$$;

CREATE OPERATOR mysql.>> (
    FUNCTION = mysql.int4rightmoveint8,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.int8
);

CREATE OR REPLACE FUNCTION mysql.int8rightmoveint2(pg_catalog.int8, pg_catalog.int2)
    RETURNS pg_catalog.int8 LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.int8rightmoveint4($1, $2::pg_catalog.int4);
END
$$;

CREATE OPERATOR mysql.>> (
    FUNCTION = mysql.int8rightmoveint2,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int2
);

CREATE OR REPLACE FUNCTION mysql.int8rightmoveint4(pg_catalog.int8, pg_catalog.int4)
    RETURNS pg_catalog.int8 LANGUAGE plpgsql AS $$
DECLARE
ret pg_catalog.int8;
BEGIN
    IF $1 IS NOT NULL AND $2 IS NOT NULL THEN
        IF 0 <= $1 THEN
            IF 0 <= $2 THEN
                ret = $1;
                FOR i IN 1..$2 LOOP
                    ret = ret / 2;
                END LOOP;
                RETURN ret;
            ELSE
                RETURN 0;
            END IF;
        ELSE
            IF 0 <= $2 THEN
                RAISE EXCEPTION 'bigint out of range';
                -- MySQL supports BIGINT UNSIGNED. The mimus bigint is signed.
                -- return 18446744073709551600 - ((0 - $1) >> $2::pg_catalog.int4);
            ELSE
                RETURN 0;
            END IF;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END
$$;

CREATE OPERATOR mysql.>> (
    FUNCTION = mysql.int8rightmoveint4,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int4
);

CREATE OR REPLACE FUNCTION mysql.int8rightmoveint8(pg_catalog.int8, pg_catalog.int8)
    RETURNS pg_catalog.int8 LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.int8rightmoveint4($1, $2::pg_catalog.int4);
END
$$;

CREATE OPERATOR mysql.>> (
    FUNCTION = mysql.int8rightmoveint8,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int8
);

CREATE OR REPLACE FUNCTION mysql.int2andint4(pg_catalog.int2, pg_catalog.int4)
    RETURNS pg_catalog.int4 LANGUAGE plpgsql AS $$
BEGIN
    RETURN $1::pg_catalog.int4 & $2;
END
$$;

CREATE OPERATOR mysql.& (
    FUNCTION = mysql.int2andint4,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.int4
);

CREATE OR REPLACE FUNCTION mysql.int2andint8(pg_catalog.int2, pg_catalog.int8)
    RETURNS pg_catalog.int8 LANGUAGE plpgsql AS $$
BEGIN
    RETURN $1::pg_catalog.int8 & $2;
END
$$;

CREATE OPERATOR mysql.& (
    FUNCTION = mysql.int2andint8,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.int8
);

CREATE OR REPLACE FUNCTION mysql.int4andint2(pg_catalog.int4, pg_catalog.int2)
    RETURNS pg_catalog.int4 LANGUAGE plpgsql AS $$
BEGIN
    RETURN $1 & $2::pg_catalog.int4;
END
$$;

CREATE OPERATOR mysql.& (
    FUNCTION = mysql.int4andint2,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.int2
);

CREATE OR REPLACE FUNCTION mysql.int4andint8(pg_catalog.int4, pg_catalog.int8)
    RETURNS pg_catalog.int8 LANGUAGE plpgsql AS $$
BEGIN
    RETURN $1::pg_catalog.int8 & $2;
END
$$;

CREATE OPERATOR mysql.& (
    FUNCTION = mysql.int4andint8,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.int8
);

CREATE OR REPLACE FUNCTION mysql.int8andint2(pg_catalog.int8, pg_catalog.int2)
    RETURNS pg_catalog.int8 LANGUAGE plpgsql AS $$
BEGIN
    RETURN $1 & $2::pg_catalog.int8;
END
$$;

CREATE OPERATOR mysql.& (
    FUNCTION = mysql.int8andint2,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int2
);

CREATE OR REPLACE FUNCTION mysql.int8andint4(pg_catalog.int8, pg_catalog.int4)
    RETURNS pg_catalog.int8 LANGUAGE plpgsql AS $$
BEGIN
    RETURN $1 & $2::pg_catalog.int8;
END
$$;

CREATE OPERATOR mysql.& (
    FUNCTION = mysql.int8andint4,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int4
);

CREATE OR REPLACE FUNCTION mysql.int2andnumeric(pg_catalog.int2, pg_catalog.numeric)
    RETURNS pg_catalog.int8 LANGUAGE plpgsql AS $$
BEGIN
    RETURN $1::pg_catalog.int8 & round($2)::pg_catalog.int8;
END
$$;

CREATE OPERATOR mysql.& (
    FUNCTION = mysql.int2andnumeric,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.numeric
);

CREATE OR REPLACE FUNCTION mysql.int4andnumeric(pg_catalog.int4, pg_catalog.numeric)
    RETURNS pg_catalog.int8 LANGUAGE plpgsql AS $$
BEGIN
    RETURN $1::pg_catalog.int8 & round($2)::pg_catalog.int8;
END
$$;

CREATE OPERATOR mysql.& (
    FUNCTION = mysql.int4andnumeric,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.numeric
);

CREATE OR REPLACE FUNCTION mysql.int8andnumeric(pg_catalog.int8, pg_catalog.numeric)
    RETURNS pg_catalog.int8 LANGUAGE plpgsql AS $$
BEGIN
    RETURN $1 & round($2)::pg_catalog.int8;
END
$$;

CREATE OPERATOR mysql.& (
    FUNCTION = mysql.int8andnumeric,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.numeric
);

CREATE OR REPLACE FUNCTION mysql.numericandint2(pg_catalog.numeric, pg_catalog.int2)
    RETURNS pg_catalog.int8 LANGUAGE plpgsql AS $$
BEGIN
        RETURN round($1)::pg_catalog.int8 & $2::pg_catalog.int8;
END
$$;

CREATE OPERATOR mysql.& (
    FUNCTION = mysql.numericandint2,
    LEFTARG = pg_catalog.numeric,
    RIGHTARG = pg_catalog.int2
);

CREATE OR REPLACE FUNCTION mysql.numericandint4(pg_catalog.numeric, pg_catalog.int4)
    RETURNS pg_catalog.int8 LANGUAGE plpgsql AS $$
BEGIN
    RETURN round($1)::pg_catalog.int8 & $2::pg_catalog.int8;
END
$$;

CREATE OPERATOR mysql.& (
    FUNCTION = mysql.numericandint4,
    LEFTARG = pg_catalog.numeric,
    RIGHTARG = pg_catalog.int4
);

CREATE OR REPLACE FUNCTION mysql.numericandint8(pg_catalog.numeric, pg_catalog.int8)
    RETURNS pg_catalog.int8 LANGUAGE plpgsql AS $$
BEGIN
    RETURN round($1)::pg_catalog.int8 & $2;
END
$$;

CREATE OPERATOR mysql.& (
    FUNCTION = mysql.numericandint8,
    LEFTARG = pg_catalog.numeric,
    RIGHTARG = pg_catalog.int8
);

CREATE OR REPLACE FUNCTION mysql.int2orint4(pg_catalog.int2, pg_catalog.int4)
    RETURNS pg_catalog.int4 LANGUAGE plpgsql AS $$
BEGIN
    RETURN $1::pg_catalog.int4 | $2;
END
$$;

CREATE OPERATOR mysql.| (
    FUNCTION = mysql.int2orint4,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.int4
);

CREATE OR REPLACE FUNCTION mysql.int2orint8(pg_catalog.int2, pg_catalog.int8)
    RETURNS pg_catalog.int8 LANGUAGE plpgsql AS $$
BEGIN
    RETURN $1::pg_catalog.int8 | $2;
END
$$;

CREATE OPERATOR mysql.| (
    FUNCTION = mysql.int2orint8,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.int8
);

CREATE OR REPLACE FUNCTION mysql.int4orint2(pg_catalog.int4, pg_catalog.int2)
    RETURNS pg_catalog.int4 LANGUAGE plpgsql AS $$
BEGIN
    RETURN $1 | $2::pg_catalog.int4;
END
$$;

CREATE OPERATOR mysql.| (
    FUNCTION = mysql.int4orint2,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.int2

);

CREATE OR REPLACE FUNCTION mysql.int4orint8(pg_catalog.int4, pg_catalog.int8)
    RETURNS pg_catalog.int8 LANGUAGE plpgsql AS $$
BEGIN
    RETURN $1::pg_catalog.int8 | $2;
END
$$;

CREATE OPERATOR mysql.| (
    FUNCTION = mysql.int4orint8,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.int8
);

CREATE OR REPLACE FUNCTION mysql.int8orint2(pg_catalog.int8, pg_catalog.int2)
    RETURNS pg_catalog.int8 LANGUAGE plpgsql AS $$
BEGIN
    RETURN $1 | $2::pg_catalog.int8;
END
$$;

CREATE OPERATOR mysql.| (
    FUNCTION = mysql.int8orint2,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int2
);

CREATE OR REPLACE FUNCTION mysql.int8orint4(pg_catalog.int8, pg_catalog.int4)
    RETURNS pg_catalog.int8 LANGUAGE plpgsql AS $$
BEGIN
    RETURN $1 | $2::pg_catalog.int8;
END
$$;

CREATE OPERATOR mysql.| (
    FUNCTION = mysql.int8orint4,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int4
);

CREATE OR REPLACE FUNCTION mysql.int2ornumeric(pg_catalog.int2, pg_catalog.numeric)
    RETURNS pg_catalog.int8 LANGUAGE plpgsql AS $$
BEGIN
    RETURN $1::pg_catalog.int8 | round($2)::pg_catalog.int8;
END
$$;

CREATE OPERATOR mysql.| (
    FUNCTION = mysql.int2ornumeric,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.numeric
);

CREATE OR REPLACE FUNCTION mysql.int4ornumeric(pg_catalog.int4, pg_catalog.numeric)
    RETURNS pg_catalog.int8 LANGUAGE plpgsql AS $$
BEGIN
    RETURN $1::pg_catalog.int8 | round($2)::pg_catalog.int8;
END
$$;

CREATE OPERATOR mysql.| (
    FUNCTION = mysql.int4ornumeric,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.numeric
);

CREATE OR REPLACE FUNCTION mysql.int8ornumeric(pg_catalog.int8, pg_catalog.numeric)
    RETURNS pg_catalog.int8 LANGUAGE plpgsql AS $$
BEGIN
    RETURN $1 | round($2)::pg_catalog.int8;
END
$$;

CREATE OPERATOR mysql.| (
    FUNCTION = mysql.int8ornumeric,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.numeric
);

CREATE OR REPLACE FUNCTION mysql.numericorint2(pg_catalog.numeric, pg_catalog.int2)
    RETURNS pg_catalog.int8 LANGUAGE plpgsql AS $$
BEGIN
    RETURN round($1)::pg_catalog.int8 | $2::pg_catalog.int8;
END
$$;

CREATE OPERATOR mysql.| (
    FUNCTION = mysql.numericorint2,
    LEFTARG = pg_catalog.numeric,
    RIGHTARG = pg_catalog.int2
);

CREATE OR REPLACE FUNCTION mysql.numericorint4(pg_catalog.numeric, pg_catalog.int4)
    RETURNS pg_catalog.int8 LANGUAGE plpgsql AS $$
BEGIN
    RETURN round($1)::pg_catalog.int8 | $2::pg_catalog.int8;
END
$$;

CREATE OPERATOR mysql.| (
    FUNCTION = mysql.numericorint4,
    LEFTARG = pg_catalog.numeric,
    RIGHTARG = pg_catalog.int4
);

CREATE OR REPLACE FUNCTION mysql.numericorint8(pg_catalog.numeric, pg_catalog.int8)
    RETURNS pg_catalog.int8 LANGUAGE plpgsql AS $$
BEGIN
    RETURN round($1)::pg_catalog.int8 | $2;
END
$$;

CREATE OPERATOR mysql.| (
    FUNCTION = mysql.numericorint8,
    LEFTARG = pg_catalog.numeric,
    RIGHTARG = pg_catalog.int8
);

CREATE OR REPLACE FUNCTION mysql.bigint_bitxor_bigint(pg_catalog.int8, pg_catalog.int8)
    RETURNS pg_catalog.int8 LANGUAGE plpgsql IMMUTABLE STRICT AS $$
BEGIN
    RETURN $1 # $2;
END;
$$;

CREATE OPERATOR mysql.^# (
    FUNCTION = mysql.bigint_bitxor_bigint,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int8
);

CREATE OR REPLACE FUNCTION mysql.bigint_xor_bigint(pg_catalog.int8, pg_catalog.int8)
    RETURNS pg_catalog.int2 LANGUAGE plpgsql IMMUTABLE STRICT AS $$
BEGIN
    IF ((($1 = 0) AND ($2 != 0)) OR (($1 != 0) AND ($2 = 0))) THEN
        RETURN 1;
    ELSE
        RETURN 0;
    END IF;
END;
$$;

CREATE OPERATOR mysql.^^ (
    FUNCTION = mysql.bigint_xor_bigint,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int8
);

CREATE OR REPLACE FUNCTION mysql.text_and_text(pg_catalog.text, pg_catalog.text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF (($1 IS NULL) AND ($2 IS NULL)) THEN
        RETURN NULL;
    ELSE
        RAISE EXCEPTION 'invalid parameters';
    END IF;
END;
$$;

CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.text_and_text,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.bigint_and_bigint(pg_catalog.int8, pg_catalog.int8)
    RETURNS pg_catalog.bool LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF (($1 = 0::pg_catalog.int8) OR ($2 = 0::pg_catalog.int8)) THEN
        RETURN FALSE;
    ELSIF (($1 IS NULL) OR ($2 IS NULL)) THEN
        RETURN NULL;
    ELSE
        RETURN TRUE;
    END IF;
END;
$$;

CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.bigint_and_bigint,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int8
);

CREATE OR REPLACE FUNCTION mysql.bigint_or_bigint(pg_catalog.int8, pg_catalog.int8)
    RETURNS pg_catalog.bool LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF ((($1 IS NOT NULL) AND ($1 != 0::pg_catalog.int8)) OR
        (($2 IS NOT NULL) AND ($2 != 0::pg_catalog.int8))) THEN
        RETURN TRUE;
    ELSIF (($1 IS NULL) OR ($2 IS NULL)) THEN
        RETURN NULL;
    ELSE
        RETURN FALSE;
    END IF;
END;
$$;

CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.bigint_or_bigint,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int8
);

CREATE OR REPLACE FUNCTION mysql.boolcondandbool(pg_catalog.bool, pg_catalog.bool) RETURNS pg_catalog.bool
    LANGUAGE C IMMUTABLE AS '$libdir/pg_mysql', 'boolCondAndboolCImp';
CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.boolcondandbool,
    LEFTARG = pg_catalog.bool,
    RIGHTARG = pg_catalog.bool
);

CREATE OR REPLACE FUNCTION mysql.int4_and_int4(pg_catalog.int4, pg_catalog.int4)
    RETURNS pg_catalog.bool LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF (($1 = 0::pg_catalog.int4) OR ($2 = 0::pg_catalog.int4)) THEN
        RETURN FALSE;
    ELSIF (($1 IS NULL) OR ($2 IS NULL)) THEN
        RETURN NULL;
    ELSE
        RETURN TRUE;
    END IF;
END;
$$;
CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.int4_and_int4,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.int4
);

CREATE OR REPLACE FUNCTION mysql.int2_and_int2(pg_catalog.int2, pg_catalog.int2)
    RETURNS pg_catalog.bool LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF (($1 = 0::pg_catalog.int2) OR ($2 = 0::pg_catalog.int2)) THEN
        RETURN FALSE;
    ELSIF (($1 IS NULL) OR ($2 IS NULL)) THEN
        RETURN NULL;
    ELSE
        RETURN TRUE;
    END IF;
END;
$$;
CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.int2_and_int2,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.int2
);

CREATE OR REPLACE FUNCTION mysql.int8_or_bool(pg_catalog.int8, pg_catalog.bool)
    RETURNS pg_catalog.bool LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF ((($1 IS NOT NULL) AND ($1 != 0)) OR
        (($2 IS NOT NULL) AND ($2 != FALSE))) THEN
        RETURN TRUE;
    ELSIF (($1 IS NULL) OR ($2 IS NULL)) THEN
        RETURN NULL;
    ELSE
        RETURN FALSE;
    END IF;
END;
$$;

CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.int8_or_bool,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.bool
);

CREATE OR REPLACE FUNCTION mysql.int8_or_int2(pg_catalog.int8, pg_catalog.int2)
    RETURNS pg_catalog.bool LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    RETURN bigint_or_bigint($1, $2::pg_catalog.int8);
END;
$$;

CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.int8_or_int2,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int2
);

CREATE OR REPLACE FUNCTION mysql.int8_or_int4(pg_catalog.int8, pg_catalog.int4)
    RETURNS pg_catalog.bool LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    RETURN bigint_or_bigint($1, $2::pg_catalog.int8);
END;
$$;

CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.int8_or_int4,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int4
);

CREATE OR REPLACE FUNCTION mysql.int2_or_bool(pg_catalog.int2, pg_catalog.bool)
    RETURNS pg_catalog.bool LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    RETURN mysql.int8_or_bool($1::pg_catalog.int8, $2);
END;
$$;

CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.int2_or_bool,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.bool
);

CREATE OR REPLACE FUNCTION mysql.int2_or_int2(pg_catalog.int2, pg_catalog.int2)
    RETURNS pg_catalog.bool LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    RETURN bigint_or_bigint($1::pg_catalog.int8, $2::pg_catalog.int8);
END;
$$;

CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.int2_or_int2,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.int2
);

CREATE OR REPLACE FUNCTION mysql.int2_or_int4(pg_catalog.int2, pg_catalog.int4)
    RETURNS pg_catalog.bool LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    RETURN bigint_or_bigint($1::pg_catalog.int8, $2::pg_catalog.int8);
END;
$$;

CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.int2_or_int4,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.int4
);

CREATE OR REPLACE FUNCTION mysql.int2_or_int8(pg_catalog.int2, pg_catalog.int8)
    RETURNS pg_catalog.bool LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    RETURN bigint_or_bigint($1::pg_catalog.int8, $2);
END;
$$;

CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.int2_or_int8,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.int8
);

CREATE OR REPLACE FUNCTION mysql.int4_or_bool(pg_catalog.int4, pg_catalog.bool)
    RETURNS pg_catalog.bool LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    RETURN mysql.int8_or_bool($1::pg_catalog.int8, $2);
END;
$$;

CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.int4_or_bool,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.bool
);

CREATE OR REPLACE FUNCTION mysql.int4_or_int2(pg_catalog.int4, pg_catalog.int2)
    RETURNS pg_catalog.bool LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    RETURN bigint_or_bigint($1::pg_catalog.int8, $2::pg_catalog.int8);
END;
$$;

CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.int4_or_int2,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.int2
);

CREATE OR REPLACE FUNCTION mysql.int4_or_int4(pg_catalog.int4, pg_catalog.int4)
    RETURNS pg_catalog.bool LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    RETURN bigint_or_bigint($1::pg_catalog.int8, $2::pg_catalog.int8);
END;
$$;

CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.int4_or_int4,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.int4
);

CREATE OR REPLACE FUNCTION mysql.int4_or_int8(pg_catalog.int4, pg_catalog.int8)
    RETURNS pg_catalog.bool LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    RETURN bigint_or_bigint($1::pg_catalog.int8, $2);
END;
$$;

CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.int4_or_int8,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.int8
);

CREATE OR REPLACE FUNCTION mysql.bool_or_int8(pg_catalog.bool, pg_catalog.int8)
    RETURNS pg_catalog.bool LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF ((($1 IS NOT NULL) AND ($1 != FALSE)) OR
        (($2 IS NOT NULL) AND ($2 != 0))) THEN
        RETURN TRUE;
    ELSIF (($1 IS NULL) OR ($2 IS NULL)) THEN
        RETURN NULL;
    ELSE
        RETURN FALSE;
    END IF;
END;
$$;

CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.bool_or_int8,
    LEFTARG = pg_catalog.bool,
    RIGHTARG = pg_catalog.int8
);

CREATE OR REPLACE FUNCTION mysql.bool_or_int2(pg_catalog.bool, pg_catalog.int2)
    RETURNS pg_catalog.bool LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    RETURN mysql.bool_or_int8($1, $2::pg_catalog.int8);
END;
$$;

CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.bool_or_int2,
    LEFTARG = pg_catalog.bool,
    RIGHTARG = pg_catalog.int2
);

CREATE OR REPLACE FUNCTION mysql.bool_or_int4(pg_catalog.bool, pg_catalog.int4)
    RETURNS pg_catalog.bool LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    RETURN mysql.bool_or_int8($1, $2::pg_catalog.int8);
END;
$$;

CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.bool_or_int4,
    LEFTARG = pg_catalog.bool,
    RIGHTARG = pg_catalog.int4
);

CREATE OR REPLACE FUNCTION mysql.int8_and_bool(pg_catalog.int8, pg_catalog.bool)
    RETURNS pg_catalog.bool LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF (($1 IS NOT NULL) AND ($2 IS NOT NULL)) THEN
        IF (($1 != 0) AND ($2 = TRUE)) THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END;
$$;

CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.int8_and_bool,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.bool
);

CREATE OR REPLACE FUNCTION mysql.int8_and_int2(pg_catalog.int8, pg_catalog.int2)
    RETURNS pg_catalog.bool LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    RETURN bigint_and_bigint($1, $2::pg_catalog.int8);
END;
$$;

CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.int8_and_int2,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int2
);

CREATE OR REPLACE FUNCTION mysql.int8_and_int4(pg_catalog.int8, pg_catalog.int4)
    RETURNS pg_catalog.bool LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    RETURN bigint_and_bigint($1, $2::pg_catalog.int8);
END;
$$;

CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.int8_and_int4,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int4
);

CREATE OR REPLACE FUNCTION mysql.int2_and_bool(pg_catalog.int2, pg_catalog.bool)
    RETURNS pg_catalog.bool LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    RETURN mysql.int8_and_bool($1::pg_catalog.int8, $2);
END;
$$;

CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.int2_and_bool,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.bool
);

CREATE OR REPLACE FUNCTION mysql.int2_and_int4(pg_catalog.int2, pg_catalog.int4)
    RETURNS pg_catalog.bool LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    RETURN bigint_and_bigint($1::pg_catalog.int8, $2::pg_catalog.int8);
END;
$$;

CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.int2_and_int4,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.int4
);

CREATE OR REPLACE FUNCTION mysql.int2_and_int8(pg_catalog.int2, pg_catalog.int8)
    RETURNS pg_catalog.bool LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    RETURN bigint_and_bigint($1::pg_catalog.int8, $2);
END;
$$;

CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.int2_and_int8,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.int8
);

CREATE OR REPLACE FUNCTION mysql.int4_and_bool(pg_catalog.int4, pg_catalog.bool)
    RETURNS pg_catalog.bool LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    RETURN mysql.int8_and_bool($1::pg_catalog.int8, $2);
END;
$$;

CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.int4_and_bool,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.bool
);

CREATE OR REPLACE FUNCTION mysql.int4_and_int2(pg_catalog.int4, pg_catalog.int2)
    RETURNS pg_catalog.bool LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    RETURN bigint_and_bigint($1::pg_catalog.int8, $2::pg_catalog.int8);
END;
$$;

CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.int4_and_int2,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.int2
);

CREATE OR REPLACE FUNCTION mysql.int4_and_int8(pg_catalog.int4, pg_catalog.int8)
    RETURNS pg_catalog.bool LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    RETURN bigint_and_bigint($1::pg_catalog.int8, $2);
END;
$$;

CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.int4_and_int8,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.int8
);

CREATE OR REPLACE FUNCTION mysql.bool_and_int8(pg_catalog.bool, pg_catalog.int8)
    RETURNS pg_catalog.bool LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF (($1 IS NOT NULL) AND ($2 IS NOT NULL)) THEN
        IF (($1 = TRUE) AND ($2 != 0)) THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    ELSE
        RETURN NULL;
    END IF;
END;
$$;

CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.bool_and_int8,
    LEFTARG = pg_catalog.bool,
    RIGHTARG = pg_catalog.int8
);

CREATE OR REPLACE FUNCTION mysql.bool_and_int2(pg_catalog.bool, pg_catalog.int2)
    RETURNS pg_catalog.bool LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    RETURN mysql.bool_and_int8($1, $2::pg_catalog.int8);
END;
$$;

CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.bool_and_int2,
    LEFTARG = pg_catalog.bool,
    RIGHTARG = pg_catalog.int2
);

CREATE OR REPLACE FUNCTION mysql.bool_and_int4(pg_catalog.bool, pg_catalog.int4)
    RETURNS pg_catalog.bool LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    RETURN mysql.bool_and_int8($1, $2::pg_catalog.int8);
END;
$$;

CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.bool_and_int4,
    LEFTARG = pg_catalog.bool,
    RIGHTARG = pg_catalog.int4
);

CREATE OR REPLACE FUNCTION mysql.bool_or_bool(pg_catalog.bool, pg_catalog.bool) RETURNS pg_catalog.bool
    LANGUAGE C IMMUTABLE AS '$libdir/pg_mysql', 'boolOrBool';
CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.bool_or_bool,
    LEFTARG = pg_catalog.bool,
    RIGHTARG = pg_catalog.bool
);

CREATE OR REPLACE FUNCTION mysql.anycompatiblenonarray_or_text(pg_catalog.anycompatiblenonarray, pg_catalog.text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF ($1 IS NULL) THEN
        IF ($2 IS NULL) THEN
            RETURN NULL;
        ELSE
            IF ($2::int8 != 0) THEN
                RETURN TRUE;
            ELSE
                RETURN NULL;
            END IF;
        END IF;
    ELSE
        IF ($2 IS NULL) THEN
            IF ($1::int8 != 0) THEN
                RETURN TRUE;
            ELSE
                RETURN NULL;
            END IF;
        ELSE
            RETURN ($1::int8 != 0) || ($2::int8 != 0);
        END IF;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.text_or_anycompatiblenonarray(pg_catalog.text, pg_catalog.anycompatiblenonarray)
    RETURNS pg_catalog.bool LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF ($1 IS NULL) THEN
        IF ($2 IS NULL) THEN
            RETURN NULL;
        ELSE
            IF ($2::int8 != 0) THEN
                RETURN TRUE;
            ELSE
                RETURN NULL;
            END IF;
        END IF;
    ELSE
        IF ($2 IS NULL) THEN
            IF ($1::int8 != 0) THEN
                RETURN TRUE;
            ELSE
                RETURN NULL;
            END IF;
        ELSE
            RETURN ($1::int8 != 0) || ($2::int8 != 0);
        END IF;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.text_or_text(pg_catalog.text, pg_catalog.text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF ($1 IS NULL) THEN
        IF ($2 IS NULL) THEN
            RETURN NULL;
        ELSE
            IF ($2::int8 != 0) THEN
                RETURN TRUE;
            ELSE
                RETURN NULL;
            END IF;
        END IF;
    ELSE
        IF ($2 IS NULL) THEN
            IF ($1::int8 != 0) THEN
                RETURN TRUE;
            ELSE
                RETURN NULL;
            END IF;
        ELSE
            RETURN ($1::int8 != 0) || ($2::int8 != 0);
        END IF;
    END IF;
END;
$$;
CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.text_or_text,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.text
);

CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.anycompatiblenonarray_or_text,
    LEFTARG = pg_catalog.anycompatiblenonarray,
    RIGHTARG = pg_catalog.text
);

CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.text_or_anycompatiblenonarray,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.anycompatiblenonarray
);

CREATE OR REPLACE FUNCTION mysql.int4andtext(pg_catalog.int4, text)
    RETURNS pg_catalog.int4 LANGUAGE plpgsql STRICT AS $$
BEGIN
    RETURN $1 & mysql.convert_text_to_digit_text_for_mysql($2)::integer;
END;
$$;

CREATE OPERATOR mysql.&(
    FUNCTION=mysql.int4andtext,
    LEFTARG=pg_catalog.int4,
    RIGHTARG=text
);

CREATE OR REPLACE FUNCTION mysql.text_or_anynoarray(pg_catalog.text, pg_catalog.anynonarray)
    RETURNS pg_catalog.bool LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF ($1 IS NOT NULL) THEN
        --return $1 operator(pg_catalog.||) $2;
        RETURN pg_catalog.concat($1, $2);
    ELSE
        IF $2::pg_catalog.int8 != 0 THEN
            RETURN TRUE;
        ELSE
            RETURN NULL;
        END IF;
        RETURN 0::pg_catalog.int8 OPERATOR(mysql.||) $2::pg_catalog.int8;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.anynonarray_or_text(pg_catalog.anynonarray, pg_catalog.text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF ($2 IS NOT NULL) THEN
        --return $1 operator(pg_catalog.||) $2;
        RETURN pg_catalog.concat($1, $2);
    ELSE
        IF $1::pg_catalog.int8 != 0 THEN
            RETURN TRUE;
        ELSE
            RETURN NULL;
        END IF;
    END IF;
END;
$$;
