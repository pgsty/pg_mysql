DROP OPERATOR IF EXISTS mysql.= (pg_catalog.varbit, pg_catalog.int4) cascade;
DROP FUNCTION IF EXISTS mysql.varbit_eq_int4(pg_catalog.varbit, pg_catalog.int4) cascade;
CREATE OR REPLACE FUNCTION mysql.varbit_eq_int4(pg_catalog.varbit, pg_catalog.int4)
returns pg_catalog.bool
AS
$$
BEGIN
    if pg_catalog.int8($1) = $2::pg_catalog.int8 then
        return true;
    else
        return false;
    end if;
END;
$$
LANGUAGE plpgsql;
CREATE OPERATOR mysql.= (
    FUNCTION = mysql.varbit_eq_int4,
    LEFTARG = pg_catalog.varbit,
    RIGHTARG = pg_catalog.int4
);

DROP OPERATOR IF EXISTS mysql.= (pg_catalog.int4, pg_catalog.varbit);
DROP FUNCTION IF EXISTS mysql.int4_eq_varbit(pg_catalog.int4, pg_catalog.varbit) cascade;
CREATE OR REPLACE FUNCTION mysql.int4_eq_varbit(pg_catalog.int4, pg_catalog.varbit)
returns pg_catalog.bool
AS
$$
BEGIN
    if $1::pg_catalog.int8 = pg_catalog.int8($2) THEN
        return true;
    else
        return false;
    end if;
END;
$$
LANGUAGE plpgsql;
CREATE OPERATOR mysql.= (
    FUNCTION = mysql.int4_eq_varbit,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.varbit
);

DROP OPERATOR IF EXISTS mysql.= (pg_catalog.varbit, pg_catalog.int2);
DROP FUNCTION IF EXISTS mysql.varbit_eq_int2(pg_catalog.varbit, pg_catalog.int2) cascade;
CREATE OR REPLACE FUNCTION mysql.varbit_eq_int2(pg_catalog.varbit, pg_catalog.int2)
returns pg_catalog.bool
AS
$$
BEGIN
    if pg_catalog.int8($1) = $2::pg_catalog.int8 then
        return true;
    else
        return false;
    end if;
END;
$$
LANGUAGE plpgsql;
CREATE OPERATOR mysql.= (
    FUNCTION = mysql.varbit_eq_int2,
    LEFTARG = pg_catalog.varbit,
    RIGHTARG = pg_catalog.int2
);

DROP OPERATOR IF EXISTS mysql.= (pg_catalog.int2, pg_catalog.varbit);
DROP FUNCTION IF EXISTS mysql.int2_eq_varbit(pg_catalog.int2, pg_catalog.varbit) cascade;
CREATE OR REPLACE FUNCTION mysql.int2_eq_varbit(pg_catalog.int2, pg_catalog.varbit)
returns pg_catalog.bool
AS
$$
BEGIN
    if $1::pg_catalog.int8 = pg_catalog.int8($2) THEN
        return true;
    else
        return false;
    end if;
END;
$$
LANGUAGE plpgsql;
CREATE OPERATOR mysql.= (
    FUNCTION = mysql.int2_eq_varbit,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.varbit
);

DROP OPERATOR IF EXISTS mysql.= (pg_catalog.varbit, pg_catalog.int8);
DROP FUNCTION IF EXISTS mysql.varbit_eq_int8(pg_catalog.varbit, pg_catalog.int8) cascade;
CREATE OR REPLACE FUNCTION mysql.varbit_eq_int8(pg_catalog.varbit, pg_catalog.int8)
returns pg_catalog.bool
AS
$$
BEGIN
    if pg_catalog.int8($1) = $2 then
        return true;
    else
        return false;
    end if;
END;
$$
LANGUAGE plpgsql;
CREATE OPERATOR mysql.= (
    FUNCTION = mysql.varbit_eq_int8,
    LEFTARG = pg_catalog.varbit,
    RIGHTARG = pg_catalog.int8
);

DROP OPERATOR IF EXISTS mysql.= (pg_catalog.int8, pg_catalog.varbit);
DROP FUNCTION IF EXISTS mysql.int8_eq_varbit(pg_catalog.int8, pg_catalog.varbit) cascade;
CREATE OR REPLACE FUNCTION mysql.int8_eq_varbit(pg_catalog.int8, pg_catalog.varbit)
returns pg_catalog.bool
AS
$$
BEGIN
    if $1 = pg_catalog.int8($2) THEN
        return true;
    else
        return false;
    end if;
END;
$$
LANGUAGE plpgsql;
CREATE OPERATOR mysql.= (
    FUNCTION = mysql.int8_eq_varbit,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.varbit
);

DROP FUNCTION IF EXISTS mysql.int2LeftmoveInt2(pg_catalog.int2, pg_catalog.int2) cascade;
CREATE OR REPLACE FUNCTION mysql.int2LeftmoveInt2(pg_catalog.int2, pg_catalog.int2)
returns pg_catalog.int8
AS
$$
BEGIN
    return mysql.int2LeftmoveInt4($1, $2::pg_catalog.int4);
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.<<(pg_catalog.int2, pg_catalog.int2) cascade;
CREATE OPERATOR mysql.<< (
    FUNCTION = mysql.int2LeftmoveInt2,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.int2
);

DROP FUNCTION IF EXISTS mysql.int2LeftmoveInt4(pg_catalog.int2, pg_catalog.int4) cascade;
CREATE OR REPLACE FUNCTION mysql.int2LeftmoveInt4(pg_catalog.int2, pg_catalog.int4)
returns pg_catalog.int8
AS
$$
DECLARE
ret pg_catalog.int8;
BEGIN
    if $1 is not null and $2 is not null then
        if 0 <= $1 then
            if 0 <= $2 then
                ret = $1;
                for i in 1..$2 loop
                    ret = ret * 2;
                end loop;
                return ret;
            else
                return 0;
            end if;
        else
            raise EXCEPTION 'bigint out of range';
            -- MySQL有 unsigned bigit，Halo没有
            -- return 18446744073709551600 - ((0 - $1) << $2::pg_catalog.int4);
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.<<(pg_catalog.int2, pg_catalog.int4) cascade;
CREATE OPERATOR mysql.<< (
    FUNCTION = mysql.int2LeftmoveInt4,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.int4
);

DROP FUNCTION IF EXISTS mysql.int2LeftmoveInt8(pg_catalog.int2, pg_catalog.int8) cascade;
CREATE OR REPLACE FUNCTION mysql.int2LeftmoveInt8(pg_catalog.int2, pg_catalog.int8)
returns pg_catalog.int8
AS
$$
BEGIN
    return mysql.int2LeftmoveInt4($1, $2::pg_catalog.int4);
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.<<(pg_catalog.int2, pg_catalog.int8) cascade;
CREATE OPERATOR mysql.<< (
    FUNCTION = mysql.int2LeftmoveInt8,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.int8
);

CREATE OR REPLACE FUNCTION mysql.int4LeftmoveInt2(pg_catalog.int4, pg_catalog.int2)
returns pg_catalog.int8
AS
$$
BEGIN
        return mysql.int4LeftmoveInt4($1, $2::pg_catalog.int4);
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.<<(pg_catalog.int4, pg_catalog.int2);
CREATE OPERATOR mysql.<< (
    FUNCTION = mysql.int4LeftmoveInt2,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.int2
);

DROP FUNCTION IF EXISTS mysql.int4LeftmoveInt4(pg_catalog.int4, pg_catalog.int4) cascade;
CREATE OR REPLACE FUNCTION mysql.int4LeftmoveInt4(pg_catalog.int4, pg_catalog.int4)
returns pg_catalog.int8
AS
$$
DECLARE
ret pg_catalog.int8;
BEGIN
    if $1 is not null and $2 is not null then
        if 0 <= $1 then
            if 0 <= $2 then
                ret = $1;
                for i in 1..$2 loop
                    ret = ret * 2;
                end loop;
                return ret;
            else
                return 0;
            end if;
        else
            raise EXCEPTION 'bigint out of range';
            -- MySQL有 unsigned bigit，Halo没有
            -- return 18446744073709551600 - ((0 - $1) << $2::pg_catalog.int4);
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.<<(pg_catalog.int, pg_catalog.int4) cascade;
CREATE OPERATOR mysql.<< (
    FUNCTION = mysql.int4LeftmoveInt4,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.int4
);

DROP FUNCTION IF EXISTS mysql.int4LeftmoveInt8(pg_catalog.int4, pg_catalog.int8) cascade;
CREATE OR REPLACE FUNCTION mysql.int4LeftmoveInt8(pg_catalog.int4, pg_catalog.int8)
returns pg_catalog.int8
AS
$$
BEGIN
    return mysql.int4LeftmoveInt4($1, $2::pg_catalog.int4);
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.<<(pg_catalog.int4, pg_catalog.int8) cascade;
CREATE OPERATOR mysql.<< (
    FUNCTION = mysql.int4LeftmoveInt8,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.int8
);

DROP FUNCTION IF EXISTS mysql.int8LeftmoveInt2(pg_catalog.int8, pg_catalog.int2) cascade;
CREATE OR REPLACE FUNCTION mysql.int8LeftmoveInt2(pg_catalog.int8, pg_catalog.int2)
returns pg_catalog.int8
AS
$$
BEGIN
    return mysql.int8LeftmoveInt4($1, $2::pg_catalog.int4);
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.<<(pg_catalog.int8, pg_catalog.int2) cascade;
CREATE OPERATOR mysql.<< (
    FUNCTION = mysql.int8LeftmoveInt2,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int2
);

DROP FUNCTION IF EXISTS mysql.int8LeftmoveInt4(pg_catalog.int8, pg_catalog.int4) cascade;
CREATE OR REPLACE FUNCTION mysql.int8LeftmoveInt4(pg_catalog.int8, pg_catalog.int4)
returns pg_catalog.int8
AS
$$
DECLARE
ret pg_catalog.int8;
BEGIN
    if $1 is not null and $2 is not null then
        if 0 <= $1 then
            if 0 <= $2 then
                ret = $1;
                for i in 1..$2 loop
                    ret = ret * 2;
                end loop;
                return ret;
            else
                return 0;
            end if;
        else
            raise EXCEPTION 'bigint out of range';
            -- MySQL有 unsigned bigit，Halo没有
            -- return 18446744073709551600 - ((0 - $1) << $2::pg_catalog.int4);
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.<<(pg_catalog.int8, pg_catalog.int4) cascade;
CREATE OPERATOR mysql.<< (
    FUNCTION = mysql.int8LeftmoveInt4,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int4
);

DROP FUNCTION IF EXISTS mysql.int8LeftmoveInt8(pg_catalog.int8, pg_catalog.int8) cascade;
CREATE OR REPLACE FUNCTION mysql.int8LeftmoveInt8(pg_catalog.int8, pg_catalog.int8)
returns pg_catalog.int8
AS
$$
BEGIN
    return mysql.int8LeftmoveInt4($1, $2::pg_catalog.int4);
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.<<(pg_catalog.int8, pg_catalog.int8) cascade;
CREATE OPERATOR mysql.<< (
    FUNCTION = mysql.int8LeftmoveInt8,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int8
);

DROP FUNCTION IF EXISTS mysql.int2RightmoveInt2(pg_catalog.int2, pg_catalog.int2) cascade;
CREATE OR REPLACE FUNCTION mysql.int2RightmoveInt2(pg_catalog.int2, pg_catalog.int2)
returns pg_catalog.int8
AS
$$
BEGIN
    return mysql.int2RightmoveInt4($1, $2::pg_catalog.int4);
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.>>(pg_catalog.int2, pg_catalog.int2) cascade;
CREATE OPERATOR mysql.>> (
    FUNCTION = mysql.int2RightmoveInt2,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.int2
);

DROP FUNCTION IF EXISTS mysql.int2RightmoveInt4(pg_catalog.int2, pg_catalog.int4) cascade;
CREATE OR REPLACE FUNCTION mysql.int2RightmoveInt4(pg_catalog.int2, pg_catalog.int4)
returns pg_catalog.int8
AS
$$
DECLARE
ret pg_catalog.int8;
BEGIN
    if $1 is not null and $2 is not null then
        if 0 <= $1 then
            if 0 <= $2 then
                ret = $1;
                for i in 1..$2 loop
                    ret = ret / 2;
                end loop;
                return ret;
            else
                return 0;
            end if;
        else
            if 0 <= $2 then
                raise EXCEPTION 'bigint out of range';
                -- MySQL有 unsigned bigit，Halo没有
                -- return 18446744073709551600 - ((0 - $1) >> $2::pg_catalog.int4);
            else
                return 0;
            end if;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.>>(pg_catalog.int2, pg_catalog.int4) cascade;
CREATE OPERATOR mysql.>> (
    FUNCTION = mysql.int2RightmoveInt4,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.int4
);

DROP FUNCTION IF EXISTS mysql.int2RightmoveInt8(pg_catalog.int2, pg_catalog.int8) cascade;
CREATE OR REPLACE FUNCTION mysql.int2RightmoveInt8(pg_catalog.int2, pg_catalog.int8)
returns pg_catalog.int8
AS
$$
BEGIN
    return mysql.int2RightmoveInt4($1, $2::pg_catalog.int4);
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.>>(pg_catalog.int2, pg_catalog.int8) cascade;
CREATE OPERATOR mysql.>> (
    FUNCTION = mysql.int2RightmoveInt8,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.int8
);

DROP FUNCTION IF EXISTS mysql.int4RightmoveInt2(pg_catalog.int4, pg_catalog.int2) cascade;
CREATE OR REPLACE FUNCTION mysql.int4RightmoveInt2(pg_catalog.int4, pg_catalog.int2)
returns pg_catalog.int8
AS
$$
BEGIN
    return mysql.int4RightmoveInt4($1, $2::pg_catalog.int4);
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.>>(pg_catalog.int4, pg_catalog.int2) cascade;
CREATE OPERATOR mysql.>> (
    FUNCTION = mysql.int4RightmoveInt2,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.int2
);

DROP FUNCTION IF EXISTS mysql.int4RightmoveInt4(pg_catalog.int4, pg_catalog.int4) cascade;
CREATE OR REPLACE FUNCTION mysql.int4RightmoveInt4(pg_catalog.int4, pg_catalog.int4)
returns pg_catalog.int8
AS
$$
DECLARE
ret pg_catalog.int8;
BEGIN
    if $1 is not null and $2 is not null then
        if 0 <= $1 then
            if 0 <= $2 then
                ret = $1;
                for i in 1..$2 loop
                    ret = ret / 2;
                end loop;
                return ret;
            else
                return 0;
            end if;
        else
            if 0 <= $2 then
                raise EXCEPTION 'bigint out of range';
                -- MySQL有 unsigned bigit，Halo没有
                -- return 18446744073709551600 - ((0 - $1) >> $2::pg_catalog.int4);
            else
                return 0;
            end if;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.>>(pg_catalog.int, pg_catalog.int4) cascade;
CREATE OPERATOR mysql.>> (
    FUNCTION = mysql.int4RightmoveInt4,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.int4
);

DROP FUNCTION IF EXISTS mysql.int4RightmoveInt8(pg_catalog.int4, pg_catalog.int8) cascade;
CREATE OR REPLACE FUNCTION mysql.int4RightmoveInt8(pg_catalog.int4, pg_catalog.int8)
returns pg_catalog.int8
AS
$$
BEGIN
    return mysql.int4RightmoveInt4($1, $2::pg_catalog.int4);
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.>>(pg_catalog.int4, pg_catalog.int8) cascade;
CREATE OPERATOR mysql.>> (
    FUNCTION = mysql.int4RightmoveInt8,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.int8
);

DROP FUNCTION IF EXISTS mysql.int8RightmoveInt2(pg_catalog.int8, pg_catalog.int2) cascade;
CREATE OR REPLACE FUNCTION mysql.int8RightmoveInt2(pg_catalog.int8, pg_catalog.int2)
returns pg_catalog.int8
AS
$$
BEGIN
    return mysql.int8RightmoveInt4($1, $2::pg_catalog.int4);
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.>>(pg_catalog.int8, pg_catalog.int2) cascade;
CREATE OPERATOR mysql.>> (
    FUNCTION = mysql.int8RightmoveInt2,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int2
);

DROP FUNCTION IF EXISTS mysql.int8RightmoveInt4(pg_catalog.int8, pg_catalog.int4) cascade;
CREATE OR REPLACE FUNCTION mysql.int8RightmoveInt4(pg_catalog.int8, pg_catalog.int4)
returns pg_catalog.int8
AS
$$
DECLARE
ret pg_catalog.int8;
BEGIN
    if $1 is not null and $2 is not null then
        if 0 <= $1 then
            if 0 <= $2 then
                ret = $1;
                for i in 1..$2 loop
                    ret = ret / 2;
                end loop;
                return ret;
            else
                return 0;
            end if;
        else
            if 0 <= $2 then
                raise EXCEPTION 'bigint out of range';
                -- MySQL有 unsigned bigit，Halo没有
                -- return 18446744073709551600 - ((0 - $1) >> $2::pg_catalog.int4);
            else
                return 0;
            end if;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.>>(pg_catalog.int8, pg_catalog.int4) cascade;
CREATE OPERATOR mysql.>> (
    FUNCTION = mysql.int8RightmoveInt4,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int4
);

DROP FUNCTION IF EXISTS mysql.int8RightmoveInt8(pg_catalog.int8, pg_catalog.int8) cascade;
CREATE OR REPLACE FUNCTION mysql.int8RightmoveInt8(pg_catalog.int8, pg_catalog.int8)
returns pg_catalog.int8
AS
$$
BEGIN
    return mysql.int8RightmoveInt4($1, $2::pg_catalog.int4);
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.>>(pg_catalog.int8, pg_catalog.int8) cascade;
CREATE OPERATOR mysql.>> (
    FUNCTION = mysql.int8RightmoveInt8,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int8
);

DROP FUNCTION IF EXISTS mysql.int2AndInt4(pg_catalog.int2, pg_catalog.int4) cascade;
CREATE OR REPLACE FUNCTION mysql.int2AndInt4(pg_catalog.int2, pg_catalog.int4)
returns pg_catalog.int4
AS
$$
BEGIN
    return $1::pg_catalog.int4 & $2;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.&(pg_catalog.int2, pg_catalog.int4) cascade;
CREATE OPERATOR mysql.& (
    FUNCTION = mysql.int2AndInt4,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.int4
);

DROP FUNCTION IF EXISTS mysql.int2AndInt8(pg_catalog.int2, pg_catalog.int8) cascade;
CREATE OR REPLACE FUNCTION mysql.int2AndInt8(pg_catalog.int2, pg_catalog.int8)
returns pg_catalog.int8
AS
$$
BEGIN
    return $1::pg_catalog.int8 & $2;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.&(pg_catalog.int2, pg_catalog.int8) cascade;
CREATE OPERATOR mysql.& (
    FUNCTION = mysql.int2AndInt8,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.int8
);

DROP FUNCTION IF EXISTS mysql.int4AndInt2(pg_catalog.int4, pg_catalog.int2) cascade;
CREATE OR REPLACE FUNCTION mysql.int4AndInt2(pg_catalog.int4, pg_catalog.int2)
returns pg_catalog.int4
AS
$$
BEGIN
    return $1 & $2::pg_catalog.int4;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.&(pg_catalog.int4, pg_catalog.int2) cascade;
CREATE OPERATOR mysql.& (
    FUNCTION = mysql.int4AndInt2,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.int2
);

DROP FUNCTION IF EXISTS mysql.int4AndInt8(pg_catalog.int4, pg_catalog.int8) cascade;
CREATE OR REPLACE FUNCTION mysql.int4AndInt8(pg_catalog.int4, pg_catalog.int8)
returns pg_catalog.int8
AS
$$
BEGIN
    return $1::pg_catalog.int8 & $2;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.&(pg_catalog.int4, pg_catalog.int8) cascade;
CREATE OPERATOR mysql.& (
    FUNCTION = mysql.int4AndInt8,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.int8
);

DROP FUNCTION IF EXISTS mysql.int8AndInt2(pg_catalog.int8, pg_catalog.int2) CASCADE;
CREATE OR REPLACE FUNCTION mysql.int8AndInt2(pg_catalog.int8, pg_catalog.int2)
returns pg_catalog.int8
AS
$$
BEGIN
    return $1 & $2::pg_catalog.int8;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.&(pg_catalog.int8, pg_catalog.int2) cascade;
CREATE OPERATOR mysql.& (
    FUNCTION = mysql.int8AndInt2,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int2
);

DROP FUNCTION IF EXISTS mysql.int8AndInt4(pg_catalog.int8, pg_catalog.int4) cascade;
CREATE OR REPLACE FUNCTION mysql.int8AndInt4(pg_catalog.int8, pg_catalog.int4)
returns pg_catalog.int8
AS
$$
BEGIN
    return $1 & $2::pg_catalog.int8;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.&(pg_catalog.int8, pg_catalog.int4) cascade;
CREATE OPERATOR mysql.& (
    FUNCTION = mysql.int8AndInt4,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int4
);

DROP FUNCTION IF EXISTS mysql.int2AndNumeric(pg_catalog.int2, pg_catalog.numeric) cascade;
CREATE OR REPLACE FUNCTION mysql.int2AndNumeric(pg_catalog.int2, pg_catalog.numeric)
returns pg_catalog.int8
AS
$$
BEGIN
    return $1::pg_catalog.int8 & round($2)::pg_catalog.int8;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.&(pg_catalog.int2, pg_catalog.numeric) cascade;
CREATE OPERATOR mysql.& (
    FUNCTION = mysql.int2AndNumeric,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.numeric
);

DROP FUNCTION IF EXISTS mysql.int4AndNumeric(pg_catalog.int4, pg_catalog.numeric) cascade;
CREATE OR REPLACE FUNCTION mysql.int4AndNumeric(pg_catalog.int4, pg_catalog.numeric)
returns pg_catalog.int8
AS
$$
BEGIN
    return $1::pg_catalog.int8 & round($2)::pg_catalog.int8;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.&(pg_catalog.int4, pg_catalog.numeric) cascade;
CREATE OPERATOR mysql.& (
    FUNCTION = mysql.int4AndNumeric,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.numeric
);

DROP FUNCTION IF EXISTS mysql.int8AndNumeric(pg_catalog.int8, pg_catalog.numeric) cascade;
CREATE OR REPLACE FUNCTION mysql.int8AndNumeric(pg_catalog.int8, pg_catalog.numeric)
returns pg_catalog.int8
AS
$$
BEGIN
    return $1 & round($2)::pg_catalog.int8;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.&(pg_catalog.int8, pg_catalog.numeric) cascade;
CREATE OPERATOR mysql.& (
    FUNCTION = mysql.int8AndNumeric,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.numeric
);

DROP FUNCTION IF EXISTS mysql.numericAndInt2(pg_catalog.numeric, pg_catalog.int2) cascade;
CREATE OR REPLACE FUNCTION mysql.numericAndInt2(pg_catalog.numeric, pg_catalog.int2)
returns pg_catalog.int8
AS
$$
BEGIN
        return round($1)::pg_catalog.int8 & $2::pg_catalog.int8;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.&(pg_catalog.numeric, pg_catalog.int2) cascade;
CREATE OPERATOR mysql.& (
    FUNCTION = mysql.numericAndInt2,
    LEFTARG = pg_catalog.numeric,
    RIGHTARG = pg_catalog.int2
);

DROP FUNCTION IF EXISTS mysql.numericAndInt4(pg_catalog.numeric, pg_catalog.int4) cascade;
CREATE OR REPLACE FUNCTION mysql.numericAndInt4(pg_catalog.numeric, pg_catalog.int4)
returns pg_catalog.int8
AS
$$
BEGIN
    return round($1)::pg_catalog.int8 & $2::pg_catalog.int8;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.&(pg_catalog.numeric, pg_catalog.int4) cascade;
CREATE OPERATOR mysql.& (
    FUNCTION = mysql.numericAndInt4,
    LEFTARG = pg_catalog.numeric,
    RIGHTARG = pg_catalog.int4
);

DROP FUNCTION IF EXISTS mysql.numericAndInt8(pg_catalog.numeric, pg_catalog.int8) cascade;
CREATE OR REPLACE FUNCTION mysql.numericAndInt8(pg_catalog.numeric, pg_catalog.int8)
returns pg_catalog.int8
AS
$$
BEGIN
    return round($1)::pg_catalog.int8 & $2;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.&(pg_catalog.numeric, pg_catalog.int8) cascade;
CREATE OPERATOR mysql.& (
    FUNCTION = mysql.numericAndInt8,
    LEFTARG = pg_catalog.numeric,
    RIGHTARG = pg_catalog.int8
);

DROP FUNCTION IF EXISTS mysql.int2OrInt4(pg_catalog.int2, pg_catalog.int4) cascade;
CREATE OR REPLACE FUNCTION mysql.int2OrInt4(pg_catalog.int2, pg_catalog.int4)
returns pg_catalog.int4
AS
$$
BEGIN
    return $1::pg_catalog.int4 | $2;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.|(pg_catalog.int2, pg_catalog.int4) cascade;
CREATE OPERATOR mysql.| (
    FUNCTION = mysql.int2OrInt4,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.int4
);

DROP FUNCTION IF EXISTS mysql.int2OrInt8(pg_catalog.int2, pg_catalog.int8) cascade;
CREATE OR REPLACE FUNCTION mysql.int2OrInt8(pg_catalog.int2, pg_catalog.int8)
returns pg_catalog.int8
AS
$$
BEGIN
    return $1::pg_catalog.int8 | $2;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.|(pg_catalog.int2, pg_catalog.int8) cascade;
CREATE OPERATOR mysql.| (
    FUNCTION = mysql.int2OrInt8,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.int8
);

DROP FUNCTION IF EXISTS mysql.int4OrInt2(pg_catalog.int4, pg_catalog.int2) cascade;
CREATE OR REPLACE FUNCTION mysql.int4OrInt2(pg_catalog.int4, pg_catalog.int2)
returns pg_catalog.int4
AS
$$
BEGIN
    return $1 | $2::pg_catalog.int4;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.|(pg_catalog.int4, pg_catalog.int2) cascade;
CREATE OPERATOR mysql.| (
    FUNCTION = mysql.int4OrInt2,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.int2

);

DROP FUNCTION IF EXISTS mysql.int4OrInt8(pg_catalog.int4, pg_catalog.int8) cascade;
CREATE OR REPLACE FUNCTION mysql.int4OrInt8(pg_catalog.int4, pg_catalog.int8)
returns pg_catalog.int8
AS
$$
BEGIN
    return $1::pg_catalog.int8 | $2;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.|(pg_catalog.int4, pg_catalog.int8) cascade;
CREATE OPERATOR mysql.| (
    FUNCTION = mysql.int4OrInt8,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.int8
);

DROP FUNCTION IF EXISTS mysql.int8OrInt2(pg_catalog.int8, pg_catalog.int2) cascade;
CREATE OR REPLACE FUNCTION mysql.int8OrInt2(pg_catalog.int8, pg_catalog.int2)
returns pg_catalog.int8
AS
$$
BEGIN
    return $1 | $2::pg_catalog.int8;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.|(pg_catalog.int8, pg_catalog.int2) cascade;
CREATE OPERATOR mysql.| (
    FUNCTION = mysql.int8OrInt2,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int2
);

DROP FUNCTION IF EXISTS mysql.int8OrInt4(pg_catalog.int8, pg_catalog.int4) cascade;
CREATE OR REPLACE FUNCTION mysql.int8OrInt4(pg_catalog.int8, pg_catalog.int4)
returns pg_catalog.int8
AS
$$
BEGIN
    return $1 | $2::pg_catalog.int8;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.|(pg_catalog.int8, pg_catalog.int4) cascade;
CREATE OPERATOR mysql.| (
    FUNCTION = mysql.int8OrInt4,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int4
);

DROP FUNCTION IF EXISTS mysql.int2OrNumeric(pg_catalog.int2, pg_catalog.numeric) cascade;
CREATE OR REPLACE FUNCTION mysql.int2OrNumeric(pg_catalog.int2, pg_catalog.numeric)
returns pg_catalog.int8
AS
$$
BEGIN
    return $1::pg_catalog.int8 | round($2)::pg_catalog.int8;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.|(pg_catalog.int2, pg_catalog.numeric) cascade;
CREATE OPERATOR mysql.| (
    FUNCTION = mysql.int2OrNumeric,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.numeric
);

DROP FUNCTION IF EXISTS mysql.int4OrNumeric(pg_catalog.int4, pg_catalog.numeric) cascade;
CREATE OR REPLACE FUNCTION mysql.int4OrNumeric(pg_catalog.int4, pg_catalog.numeric)
returns pg_catalog.int8
AS
$$
BEGIN
    return $1::pg_catalog.int8 | round($2)::pg_catalog.int8;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.|(pg_catalog.int4, pg_catalog.numeric) cascade;
CREATE OPERATOR mysql.| (
    FUNCTION = mysql.int4OrNumeric,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.numeric
);

DROP FUNCTION IF EXISTS mysql.int8OrNumeric(pg_catalog.int8, pg_catalog.numeric) cascade;
CREATE OR REPLACE FUNCTION mysql.int8OrNumeric(pg_catalog.int8, pg_catalog.numeric)
returns pg_catalog.int8
AS
$$
BEGIN
    return $1 | round($2)::pg_catalog.int8;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.|(pg_catalog.int8, pg_catalog.numeric) cascade;
CREATE OPERATOR mysql.| (
    FUNCTION = mysql.int8OrNumeric,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.numeric
);

DROP FUNCTION IF EXISTS mysql.numericOrInt2(pg_catalog.numeric, pg_catalog.int2) cascade;
CREATE OR REPLACE FUNCTION mysql.numericOrInt2(pg_catalog.numeric, pg_catalog.int2)
returns pg_catalog.int8
AS
$$
BEGIN
    return round($1)::pg_catalog.int8 | $2::pg_catalog.int8;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.|(pg_catalog.numeric, pg_catalog.int2) cascade;
CREATE OPERATOR mysql.| (
    FUNCTION = mysql.numericOrInt2,
    LEFTARG = pg_catalog.numeric,
    RIGHTARG = pg_catalog.int2
);

DROP FUNCTION IF EXISTS mysql.numericOrInt4(pg_catalog.numeric, pg_catalog.int4) cascade;
CREATE OR REPLACE FUNCTION mysql.numericOrInt4(pg_catalog.numeric, pg_catalog.int4)
returns pg_catalog.int8
AS
$$
BEGIN
    return round($1)::pg_catalog.int8 | $2::pg_catalog.int8;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.|(pg_catalog.numeric, pg_catalog.int4) cascade;
CREATE OPERATOR mysql.| (
    FUNCTION = mysql.numericOrInt4,
    LEFTARG = pg_catalog.numeric,
    RIGHTARG = pg_catalog.int4
);

DROP FUNCTION IF EXISTS mysql.numericOrInt8(pg_catalog.numeric, pg_catalog.int8) cascade;
CREATE OR REPLACE FUNCTION mysql.numericOrInt8(pg_catalog.numeric, pg_catalog.int8)
returns pg_catalog.int8
AS
$$
BEGIN
    return round($1)::pg_catalog.int8 | $2;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.|(pg_catalog.numeric, pg_catalog.int8) cascade;
CREATE OPERATOR mysql.| (
    FUNCTION = mysql.numericOrInt8,
    LEFTARG = pg_catalog.numeric,
    RIGHTARG = pg_catalog.int8
);

DROP OPERATOR IF EXISTS mysql.=(mysql.smallint, pg_catalog.bool) cascade;
DROP FUNCTION IF EXISTS mysql.int2EqBool(mysql.smallint, pg_catalog.bool) cascade;
CREATE OR REPLACE FUNCTION mysql.int2EqBool(pg_catalog.int2, pg_catalog.bool)
RETURNS pg_catalog.bool
AS
$$
BEGIN
    if ($1 = 1) and ($2 = true) then
        return true;
    elsif ($1 = 0) and ($2 = false) then
        return true;
    else
        return false;
    end if;
END;
$$
LANGUAGE plpgsql STRICT;
DROP OPERATOR IF EXISTS mysql.=(pg_catalog.int2, pg_catalog.bool) cascade;
CREATE OPERATOR mysql.= (
    FUNCTION = mysql.int2EqBool,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.bool
);

DROP OPERATOR IF EXISTS mysql.=(pg_catalog.bool, mysql.smallint);
DROP FUNCTION IF EXISTS mysql.boolEqInt2(pg_catalog.bool, mysql.smallint);
CREATE OR REPLACE FUNCTION mysql.boolEqInt2(pg_catalog.bool, pg_catalog.int2)
RETURNS pg_catalog.bool
AS
$$
BEGIN
    if ($1 = true) and ($2 = 1) then
        return true;
    elsif ($1 = false) and ($2 = 0) then
        return true;
    else
        return false;
    end if;
END;
$$
LANGUAGE plpgsql STRICT;
DROP OPERATOR IF EXISTS mysql.=(pg_catalog.bool, pg_catalog.int2);
CREATE OPERATOR mysql.= (
    FUNCTION = mysql.boolEqInt2,
    LEFTARG = pg_catalog.bool,
    RIGHTARG = pg_catalog.int2
);

DROP OPERATOR IF EXISTS mysql.<>(mysql.smallint, pg_catalog.bool);
DROP FUNCTION IF EXISTS mysql.int2NeBool(mysql.smallint, pg_catalog.bool);
CREATE OR REPLACE FUNCTION mysql.int2NeBool(pg_catalog.int2, pg_catalog.bool)
RETURNS pg_catalog.bool
AS
$$
BEGIN
    if ($1 = 1) and ($2 = true) then
        return false;
    elsif ($1 = 0) and ($2 = false) then
        return false;
    else
        return true;
    end if;
END;
$$
LANGUAGE plpgsql STRICT;
DROP OPERATOR IF EXISTS mysql.<> (pg_catalog.int2, pg_catalog.bool);
CREATE OPERATOR mysql.<> (
    FUNCTION = mysql.int2NeBool,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.bool
);

DROP OPERATOR IF EXISTS mysql.<>(pg_catalog.bool, mysql.smallint);
DROP FUNCTION IF EXISTS mysql.boolNeInt2(pg_catalog.bool, mysql.smallint);
CREATE OR REPLACE FUNCTION mysql.boolNeInt2(pg_catalog.bool, pg_catalog.int2)
RETURNS pg_catalog.bool
AS
$$
BEGIN
    if ($1 = true) and ($2 = 1) then
        return false;
    elsif ($1 = false) and ($2 = 0) then
        return false;
    else
        return true;
    end if;
END;
$$
LANGUAGE plpgsql STRICT;
DROP OPERATOR IF EXISTS mysql.<> (pg_catalog.bool, pg_catalog.int2);
CREATE OPERATOR mysql.<> (
    FUNCTION = mysql.boolNeInt2,
    LEFTARG = pg_catalog.bool,
    RIGHTARG = pg_catalog.int2
);

DROP FUNCTION IF EXISTS mysql.bigint_bitxor_bigint(pg_catalog.int8, pg_catalog.int8) cascade;
CREATE OR REPLACE FUNCTION mysql.bigint_bitxor_bigint(pg_catalog.int8, pg_catalog.int8)
returns pg_catalog.int8
AS
$$
BEGIN
    return $1 # $2;
END;
$$
immutable strict language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.^#(pg_catalog.int8, pg_catalog.int8);
CREATE OPERATOR mysql.^# (
    FUNCTION = mysql.bigint_bitxor_bigint,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int8
);

DROP FUNCTION IF EXISTS mysql.bigint_xor_bigint(pg_catalog.int8, pg_catalog.int8) cascade;
CREATE OR REPLACE FUNCTION mysql.bigint_xor_bigint(pg_catalog.int8, pg_catalog.int8)
returns pg_catalog.int2
AS
$$
BEGIN
    if ((($1 = 0) and ($2 != 0)) or (($1 != 0) and ($2 = 0))) then
        return 1;
    else
        return 0;
    end if;
END;
$$
immutable strict language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.^^(pg_catalog.int8, pg_catalog.int8);
CREATE OPERATOR mysql.^^ (
    FUNCTION = mysql.bigint_xor_bigint,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int8
);

DROP FUNCTION IF EXISTS mysql.text_and_text(pg_catalog.text, pg_catalog.text) cascade;
CREATE OR REPLACE FUNCTION mysql.text_and_text(pg_catalog.text, pg_catalog.text)
returns pg_catalog.bool
AS
$$
BEGIN
    if (($1 is null) and ($2 is null)) then
        return null;
    else
        raise EXCEPTION 'invalid parameters';
    end if;
END;
$$
immutable language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.&&(pg_catalog.text, pg_catalog.text);
CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.text_and_text,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.text
);

DROP FUNCTION IF EXISTS mysql.bigint_and_bigint(pg_catalog.int8, pg_catalog.int8) cascade;
CREATE OR REPLACE FUNCTION mysql.bigint_and_bigint(pg_catalog.int8, pg_catalog.int8)
returns pg_catalog.bool
AS
$$
BEGIN
    if (($1 = 0::pg_catalog.int8) or ($2 = 0::pg_catalog.int8)) then
        return false;
    elsif (($1 is null) or ($2 is null)) then
        return null;
    else
        return true;
    end if;
END;
$$
immutable language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.&&(pg_catalog.int8, pg_catalog.int8);
CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.bigint_and_bigint,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int8
);

DROP FUNCTION IF EXISTS mysql.text_or_anynoarray(pg_catalog.text, pg_catalog.anynonarray) cascade;
CREATE OR REPLACE FUNCTION mysql.text_or_anynoarray(pg_catalog.text, pg_catalog.anynonarray)
returns pg_catalog.bool
AS
$$
BEGIN
    if ($1 is not null) then
        return $1 operator(pg_catalog.||) $2;
    else
        if $2::pg_catalog.int8 != 0 then
            return true;
        else
            return null;
        end if;
        return 0::pg_catalog.int8 operator(mysql.||) $2::pg_catalog.int8;
    end if;
END;
$$
immutable language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.||(pg_catalog.text, pg_catalog.anynonarray);
CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.text_or_anynoarray,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.anynonarray
);

DROP FUNCTION IF EXISTS mysql.anynonarray_or_text(pg_catalog.anynonarray, pg_catalog.text) cascade;
CREATE OR REPLACE FUNCTION mysql.anynonarray_or_text(pg_catalog.anynonarray, pg_catalog.text)
returns pg_catalog.bool
AS
$$
BEGIN
    if ($2 is not null) then
        return $1 operator(pg_catalog.||) $2;
    else
        if $1::pg_catalog.int8 != 0 then
            return true;
        else
            return null;
        end if;
    end if;
END;
$$
immutable language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.||(pg_catalog.anynonarray, pg_catalog.text);
CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.anynonarray_or_text,
    LEFTARG = pg_catalog.anynonarray,
    RIGHTARG = pg_catalog.text
);

DROP FUNCTION IF EXISTS mysql.bigint_or_bigint(pg_catalog.int8, pg_catalog.int8) cascade;
CREATE OR REPLACE FUNCTION mysql.bigint_or_bigint(pg_catalog.int8, pg_catalog.int8)
returns pg_catalog.bool
AS
$$
BEGIN
    if ((($1 is not null) and ($1 != 0::pg_catalog.int8)) or
        (($2 is not null) and ($2 != 0::pg_catalog.int8))) then
        return true;
    elsif (($1 is null) or ($2 is null)) then
        return null;
    else
        return false;
    end if;
END;
$$
immutable language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.||(pg_catalog.int8, pg_catalog.int8);
CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.bigint_or_bigint,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int8
);

DROP FUNCTION IF EXISTS mysql._add_bool(pg_catalog.bool) cascade;
CREATE OR REPLACE FUNCTION mysql._add_bool(pg_catalog.bool)
returns pg_catalog.int2
AS
$$
BEGIN
    return $1::pg_catalog.int2;
END;
$$
immutable strict language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.+(none, pg_catalog.bool);
CREATE OPERATOR mysql.+ (
    FUNCTION = mysql._add_bool,
    RIGHTARG = pg_catalog.bool
);

DROP FUNCTION IF EXISTS mysql._add_null(pg_catalog.text) cascade;
CREATE OR REPLACE FUNCTION mysql._add_null(pg_catalog.text)
returns pg_catalog.int2
AS
$$
BEGIN
    raise EXCEPTION 'invalid parameters';
END;
$$
immutable strict language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.+(none, pg_catalog.text);
CREATE OPERATOR mysql.+ (
    FUNCTION = mysql._add_null,
    RIGHTARG = pg_catalog.text
);

DROP FUNCTION IF EXISTS mysql._sub_bool(pg_catalog.bool) cascade;
CREATE OR REPLACE FUNCTION mysql._sub_bool(pg_catalog.bool)
returns pg_catalog.int2
AS
$$
BEGIN
    return 0 - $1::pg_catalog.int2;
END;
$$
immutable strict language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.-(none, pg_catalog.bool);
CREATE OPERATOR mysql.- (
    FUNCTION = mysql._sub_bool,
    RIGHTARG = pg_catalog.bool
);

DROP FUNCTION IF EXISTS mysql._sub_null(pg_catalog.text) cascade;
CREATE OR REPLACE FUNCTION mysql._sub_null(pg_catalog.text)
returns pg_catalog.int2
AS
$$
BEGIN
    raise EXCEPTION 'invalid parameters';
END;
$$
immutable strict language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.-(none, pg_catalog.text);
CREATE OPERATOR mysql.- (
    FUNCTION = mysql._sub_null,
    RIGHTARG = pg_catalog.text
);

create or replace function mysql.boolCondAndbool(pg_catalog.bool, pg_catalog.bool)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'boolCondAndboolCImp'
language c immutable;
create operator mysql.&& (
    function = mysql.boolCondAndbool,
    leftarg = pg_catalog.bool,
    rightarg = pg_catalog.bool
);

CREATE OR REPLACE FUNCTION mysql.int4_and_int4(pg_catalog.int4, pg_catalog.int4)
returns pg_catalog.bool
AS
$$
BEGIN
    if (($1 = 0::pg_catalog.int4) or ($2 = 0::pg_catalog.int4)) then
        return false;
    elsif (($1 is null) or ($2 is null)) then
        return null;
    else
        return true;
    end if;
END;
$$
immutable language 'plpgsql';
CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.int4_and_int4,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.int4
);

CREATE OR REPLACE FUNCTION mysql.int2_and_int2(pg_catalog.int2, pg_catalog.int2)
returns pg_catalog.bool
AS
$$
BEGIN
    if (($1 = 0::pg_catalog.int2) or ($2 = 0::pg_catalog.int2)) then
        return false;
    elsif (($1 is null) or ($2 is null)) then
        return null;
    else
        return true;
    end if;
END;
$$
immutable language 'plpgsql';
CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.int2_and_int2,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.int2
);

CREATE OR REPLACE FUNCTION mysql.bool_or_bool(pg_catalog.bool, pg_catalog.bool)
returns pg_catalog.bool
AS
$$
BEGIN
    if (($1 is not null) and ($2 is not null)) then
        if (($1 != 0::pg_catalog.int2) or ($2 != 0::pg_catalog.int2)) then
            return true;
        else
            return false;
        end if;
    elsif (($1 is not null) and ($2 is null)) then
        if ($1 != 0::pg_catalog.int2) then
            return true;
        else
            return false;
        end if;
    elsif (($1 is null) and ($2 is not null)) then
        if ($2 != 0::pg_catalog.int2) then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END;
$$
immutable language 'plpgsql';
CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.bool_or_bool,
    LEFTARG = pg_catalog.bool,
    RIGHTARG = pg_catalog.bool
);

DROP FUNCTION IF EXISTS mysql.int8_or_bool(pg_catalog.int8, pg_catalog.bool) cascade;
CREATE OR REPLACE FUNCTION mysql.int8_or_bool(pg_catalog.int8, pg_catalog.bool)
returns pg_catalog.bool
AS
$$
BEGIN
    if ((($1 is not null) and ($1 != 0)) or
        (($2 is not null) and ($2 != false))) then
        return true;
    elsif (($1 is null) or ($2 is null)) then
        return null;
    else
        return false;
    end if;
END;
$$
immutable language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.||(pg_catalog.int8, pg_catalog.bool);
CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.int8_or_bool,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.bool
);

DROP FUNCTION IF EXISTS mysql.int8_or_int2(pg_catalog.int8, pg_catalog.int2) cascade;
CREATE OR REPLACE FUNCTION mysql.int8_or_int2(pg_catalog.int8, pg_catalog.int2)
returns pg_catalog.bool
AS
$$
BEGIN
    return bigint_or_bigint($1, $2::pg_catalog.int8);
END;
$$
immutable language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.||(pg_catalog.int8, pg_catalog.int2);
CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.int8_or_int2,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int2
);

DROP FUNCTION IF EXISTS mysql.int8_or_int4(pg_catalog.int8, pg_catalog.int4) cascade;
CREATE OR REPLACE FUNCTION mysql.int8_or_int4(pg_catalog.int8, pg_catalog.int4)
returns pg_catalog.bool
AS
$$
BEGIN
    return bigint_or_bigint($1, $2::pg_catalog.int8);
END;
$$
immutable language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.||(pg_catalog.int8, pg_catalog.int4);
CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.int8_or_int4,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int4
);

DROP FUNCTION IF EXISTS mysql.int2_or_bool(pg_catalog.int2, pg_catalog.bool) cascade;
CREATE OR REPLACE FUNCTION mysql.int2_or_bool(pg_catalog.int2, pg_catalog.bool)
returns pg_catalog.bool
AS
$$
BEGIN
    return mysql.int8_or_bool($1::pg_catalog.int8, $2);
END;
$$
immutable language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.||(pg_catalog.int2, pg_catalog.bool);
CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.int2_or_bool,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.bool
);

DROP FUNCTION IF EXISTS mysql.int2_or_int2(pg_catalog.int2, pg_catalog.int2) cascade;
CREATE OR REPLACE FUNCTION mysql.int2_or_int2(pg_catalog.int2, pg_catalog.int2)
returns pg_catalog.bool
AS
$$
BEGIN
    return bigint_or_bigint($1::pg_catalog.int8, $2::pg_catalog.int8);
END;
$$
immutable language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.||(pg_catalog.int2, pg_catalog.int2);
CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.int2_or_int2,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.int2
);

DROP FUNCTION IF EXISTS mysql.int2_or_int4(pg_catalog.int2, pg_catalog.int4) cascade;
CREATE OR REPLACE FUNCTION mysql.int2_or_int4(pg_catalog.int2, pg_catalog.int4)
returns pg_catalog.bool
AS
$$
BEGIN
    return bigint_or_bigint($1::pg_catalog.int8, $2::pg_catalog.int8);
END;
$$
immutable language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.||(pg_catalog.int2, pg_catalog.int4);
CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.int2_or_int4,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.int4
);

DROP FUNCTION IF EXISTS mysql.int2_or_int8(pg_catalog.int2, pg_catalog.int8) cascade;
CREATE OR REPLACE FUNCTION mysql.int2_or_int8(pg_catalog.int2, pg_catalog.int8)
returns pg_catalog.bool
AS
$$
BEGIN
    return bigint_or_bigint($1::pg_catalog.int8, $2);
END;
$$
immutable language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.||(pg_catalog.int2, pg_catalog.int8);
CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.int2_or_int8,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.int8
);

DROP FUNCTION IF EXISTS mysql.int4_or_bool(pg_catalog.int4, pg_catalog.bool) cascade;
CREATE OR REPLACE FUNCTION mysql.int4_or_bool(pg_catalog.int4, pg_catalog.bool)
returns pg_catalog.bool
AS
$$
BEGIN
    return mysql.int8_or_bool($1::pg_catalog.int8, $2);
END;
$$
immutable language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.||(pg_catalog.int4, pg_catalog.bool);
CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.int4_or_bool,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.bool
);

DROP FUNCTION IF EXISTS mysql.int4_or_int2(pg_catalog.int4, pg_catalog.int2) cascade;
CREATE OR REPLACE FUNCTION mysql.int4_or_int2(pg_catalog.int4, pg_catalog.int2)
returns pg_catalog.bool
AS
$$
BEGIN
    return bigint_or_bigint($1::pg_catalog.int8, $2::pg_catalog.int8);
END;
$$
immutable language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.||(pg_catalog.int4, pg_catalog.int2);
CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.int4_or_int2,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.int2
);

DROP FUNCTION IF EXISTS mysql.int4_or_int4(pg_catalog.int4, pg_catalog.int4) cascade;
CREATE OR REPLACE FUNCTION mysql.int4_or_int4(pg_catalog.int4, pg_catalog.int4)
returns pg_catalog.bool
AS
$$
BEGIN
    return bigint_or_bigint($1::pg_catalog.int8, $2::pg_catalog.int8);
END;
$$
immutable language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.||(pg_catalog.int4, pg_catalog.int4);
CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.int4_or_int4,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.int4
);

DROP FUNCTION IF EXISTS mysql.int4_or_int8(pg_catalog.int4, pg_catalog.int8) cascade;
CREATE OR REPLACE FUNCTION mysql.int4_or_int8(pg_catalog.int4, pg_catalog.int8)
returns pg_catalog.bool
AS
$$
BEGIN
    return bigint_or_bigint($1::pg_catalog.int8, $2);
END;
$$
immutable language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.||(pg_catalog.int4, pg_catalog.int8);
CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.int4_or_int8,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.int8
);

DROP FUNCTION IF EXISTS mysql.bool_or_int8(pg_catalog.bool, pg_catalog.int8) cascade;
CREATE OR REPLACE FUNCTION mysql.bool_or_int8(pg_catalog.bool, pg_catalog.int8)
returns pg_catalog.bool
AS
$$
BEGIN
    if ((($1 is not null) and ($1 != false)) or
        (($2 is not null) and ($2 != 0))) then
        return true;
    elsif (($1 is null) or ($2 is null)) then
        return null;
    else
        return false;
    end if;
END;
$$
immutable language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.||(pg_catalog.bool, pg_catalog.int8);
CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.bool_or_int8,
    LEFTARG = pg_catalog.bool,
    RIGHTARG = pg_catalog.int8
);

DROP FUNCTION IF EXISTS mysql.bool_or_int2(pg_catalog.bool, pg_catalog.int2) cascade;
CREATE OR REPLACE FUNCTION mysql.bool_or_int2(pg_catalog.bool, pg_catalog.int2)
returns pg_catalog.bool
AS
$$
BEGIN
    return mysql.bool_or_int8($1, $2::pg_catalog.int8);
END;
$$
immutable language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.||(pg_catalog.bool, pg_catalog.int2);
CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.bool_or_int2,
    LEFTARG = pg_catalog.bool,
    RIGHTARG = pg_catalog.int2
);

DROP FUNCTION IF EXISTS mysql.bool_or_int4(pg_catalog.bool, pg_catalog.int4) cascade;
CREATE OR REPLACE FUNCTION mysql.bool_or_int4(pg_catalog.bool, pg_catalog.int4)
returns pg_catalog.bool
AS
$$
BEGIN
    return mysql.bool_or_int8($1, $2::pg_catalog.int8);
END;
$$
immutable language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.||(pg_catalog.bool, pg_catalog.int4);
CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.bool_or_int4,
    LEFTARG = pg_catalog.bool,
    RIGHTARG = pg_catalog.int4
);

DROP FUNCTION IF EXISTS mysql.int8_and_bool(pg_catalog.int8, pg_catalog.bool) cascade;
CREATE OR REPLACE FUNCTION mysql.int8_and_bool(pg_catalog.int8, pg_catalog.bool)
returns pg_catalog.bool
AS
$$
BEGIN
    if (($1 is not null) and ($2 is not null)) then
        if (($1 != 0) and ($2 = true)) then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END;
$$
immutable language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.&&(pg_catalog.int8, pg_catalog.bool);
CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.int8_and_bool,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.bool
);

DROP FUNCTION IF EXISTS mysql.int8_and_int2(pg_catalog.int8, pg_catalog.int2) cascade;
CREATE OR REPLACE FUNCTION mysql.int8_and_int2(pg_catalog.int8, pg_catalog.int2)
returns pg_catalog.bool
AS
$$
BEGIN
    return bigint_and_bigint($1, $2::pg_catalog.int8);
END;
$$
immutable language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.&&(pg_catalog.int8, pg_catalog.int2);
CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.int8_and_int2,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int2
);

DROP FUNCTION IF EXISTS mysql.int8_and_int4(pg_catalog.int8, pg_catalog.int4) cascade;
CREATE OR REPLACE FUNCTION mysql.int8_and_int4(pg_catalog.int8, pg_catalog.int4)
returns pg_catalog.bool
AS
$$
BEGIN
    return bigint_and_bigint($1, $2::pg_catalog.int8);
END;
$$
immutable language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.&&(pg_catalog.int8, pg_catalog.int4);
CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.int8_and_int4,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int4
);

DROP FUNCTION IF EXISTS mysql.int2_and_bool(pg_catalog.int2, pg_catalog.bool) cascade;
CREATE OR REPLACE FUNCTION mysql.int2_and_bool(pg_catalog.int2, pg_catalog.bool)
returns pg_catalog.bool
AS
$$
BEGIN
    return mysql.int8_and_bool($1::pg_catalog.int8, $2);
END;
$$
immutable language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.&&(pg_catalog.int2, pg_catalog.bool);
CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.int2_and_bool,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.bool
);

DROP FUNCTION IF EXISTS mysql.int2_and_int4(pg_catalog.int2, pg_catalog.int4) cascade;
CREATE OR REPLACE FUNCTION mysql.int2_and_int4(pg_catalog.int2, pg_catalog.int4)
returns pg_catalog.bool
AS
$$
BEGIN
    return bigint_and_bigint($1::pg_catalog.int8, $2::pg_catalog.int8);
END;
$$
immutable language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.&&(pg_catalog.int2, pg_catalog.int4);
CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.int2_and_int4,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.int4
);

DROP FUNCTION IF EXISTS mysql.int2_and_int8(pg_catalog.int2, pg_catalog.int8) cascade;
CREATE OR REPLACE FUNCTION mysql.int2_and_int8(pg_catalog.int2, pg_catalog.int8)
returns pg_catalog.bool
AS
$$
BEGIN
    return bigint_and_bigint($1::pg_catalog.int8, $2);
END;
$$
immutable language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.&&(pg_catalog.int2, pg_catalog.int8);
CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.int2_and_int8,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.int8
);

DROP FUNCTION IF EXISTS mysql.int4_and_bool(pg_catalog.int4, pg_catalog.bool) cascade;
CREATE OR REPLACE FUNCTION mysql.int4_and_bool(pg_catalog.int4, pg_catalog.bool)
returns pg_catalog.bool
AS
$$
BEGIN
    return mysql.int8_and_bool($1::pg_catalog.int8, $2);
END;
$$
immutable language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.&&(pg_catalog.int4, pg_catalog.bool);
CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.int4_and_bool,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.bool
);

DROP FUNCTION IF EXISTS mysql.int4_and_int2(pg_catalog.int4, pg_catalog.int2) cascade;
CREATE OR REPLACE FUNCTION mysql.int4_and_int2(pg_catalog.int4, pg_catalog.int2)
returns pg_catalog.bool
AS
$$
BEGIN
    return bigint_and_bigint($1::pg_catalog.int8, $2::pg_catalog.int8);
END;
$$
immutable language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.&&(pg_catalog.int4, pg_catalog.int2);
CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.int4_and_int2,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.int2
);

DROP FUNCTION IF EXISTS mysql.int4_and_int8(pg_catalog.int4, pg_catalog.int8) cascade;
CREATE OR REPLACE FUNCTION mysql.int4_and_int8(pg_catalog.int4, pg_catalog.int8)
returns pg_catalog.bool
AS
$$
BEGIN
    return bigint_and_bigint($1::pg_catalog.int8, $2);
END;
$$
immutable language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.&&(pg_catalog.int4, pg_catalog.int8);
CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.int4_and_int8,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.int8
);

DROP FUNCTION IF EXISTS mysql.bool_and_int8(pg_catalog.bool, pg_catalog.int8) cascade;
CREATE OR REPLACE FUNCTION mysql.bool_and_int8(pg_catalog.bool, pg_catalog.int8)
returns pg_catalog.bool
AS
$$
BEGIN
    if (($1 is not null) and ($2 is not null)) then
        if (($1 = true) and ($2 != 0)) then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END;
$$
immutable language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.&&(pg_catalog.bool, pg_catalog.int8);
CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.bool_and_int8,
    LEFTARG = pg_catalog.bool,
    RIGHTARG = pg_catalog.int8
);

DROP FUNCTION IF EXISTS mysql.bool_and_int2(pg_catalog.bool, pg_catalog.int2) cascade;
CREATE OR REPLACE FUNCTION mysql.bool_and_int2(pg_catalog.bool, pg_catalog.int2)
returns pg_catalog.bool
AS
$$
BEGIN
    return mysql.bool_and_int8($1, $2::pg_catalog.int8);
END;
$$
immutable language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.&&(pg_catalog.bool, pg_catalog.int2);
CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.bool_and_int2,
    LEFTARG = pg_catalog.bool,
    RIGHTARG = pg_catalog.int2
);

DROP FUNCTION IF EXISTS mysql.bool_and_int4(pg_catalog.bool, pg_catalog.int4) cascade;
CREATE OR REPLACE FUNCTION mysql.bool_and_int4(pg_catalog.bool, pg_catalog.int4)
returns pg_catalog.bool
AS
$$
BEGIN
    return mysql.bool_and_int8($1, $2::pg_catalog.int8);
END;
$$
immutable language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.&&(pg_catalog.bool, pg_catalog.int4);
CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.bool_and_int4,
    LEFTARG = pg_catalog.bool,
    RIGHTARG = pg_catalog.int4
);

DROP FUNCTION IF EXISTS mysql.bool_or_bool(pg_catalog.bool, pg_catalog.bool) cascade;
CREATE OR REPLACE FUNCTION mysql.bool_or_bool(pg_catalog.bool, pg_catalog.bool)
RETURNS pg_catalog.bool
AS '$libdir/pg_mysql', 'boolOrBool'
LANGUAGE C IMMUTABLE;
CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.bool_or_bool,
    LEFTARG = pg_catalog.bool,
    RIGHTARG = pg_catalog.bool
);

DROP OPERATOR IF EXISTS mysql.||(pg_catalog.text, pg_catalog.text);
DROP FUNCTION IF EXISTS mysql.text_or_text(pg_catalog.text, pg_catalog.text);
CREATE OR REPLACE FUNCTION mysql.text_or_text(pg_catalog.text, pg_catalog.text)
returns pg_catalog.bool
AS
$$
BEGIN
    if ($1 is null) then
        if ($2 is null) then
            return null;
        else
            if ($2::int8 != 0) then
                return true;
            else
                return null;
            end if;
        end if;
    else
        if ($2 is null) then
            if ($1::int8 != 0) then
                return true;
            else
                return null;
            end if;
        else
            return ($1::int8 != 0) || ($2::int8 != 0);
        end if;
    end if;
END;
$$
immutable language 'plpgsql';
CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.text_or_text,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.text
);

DROP OPERATOR IF EXISTS mysql.||(pg_catalog.anynonarray, pg_catalog.text);
DROP FUNCTION IF EXISTS mysql.anynonarray_or_text(pg_catalog.anynonarray, pg_catalog.text);
CREATE OR REPLACE FUNCTION mysql.anycompatiblenonarray_or_text(pg_catalog.anycompatiblenonarray, pg_catalog.text)
returns pg_catalog.bool
AS
$$
BEGIN
    if ($1 is null) then
        if ($2 is null) then
            return null;
        else
            if ($2::int8 != 0) then
                return true;
            else
                return null;
            end if;
        end if;
    else
        if ($2 is null) then
            if ($1::int8 != 0) then
                return true;
            else
                return null;
            end if;
        else
            return ($1::int8 != 0) || ($2::int8 != 0);
        end if;
    end if;
END;
$$
immutable language 'plpgsql';
CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.anycompatiblenonarray_or_text,
    LEFTARG = pg_catalog.anycompatiblenonarray,
    RIGHTARG = pg_catalog.text
);

DROP OPERATOR IF EXISTS mysql.||(pg_catalog.text, pg_catalog.anynonarray);
DROP FUNCTION IF EXISTS mysql.text_or_anynoarray(pg_catalog.text, pg_catalog.anynonarray);
CREATE OR REPLACE FUNCTION mysql.text_or_anycompatiblenonarray(pg_catalog.text, pg_catalog.anycompatiblenonarray)
returns pg_catalog.bool
AS
$$
BEGIN
    if ($1 is null) then
        if ($2 is null) then
            return null;
        else
            if ($2::int8 != 0) then
                return true;
            else
                return null;
            end if;
        end if;
    else
        if ($2 is null) then
            if ($1::int8 != 0) then
                return true;
            else
                return null;
            end if;
        else
            return ($1::int8 != 0) || ($2::int8 != 0);
        end if;
    end if;
END;
$$
immutable language 'plpgsql';
CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.text_or_anycompatiblenonarray,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.anycompatiblenonarray
);

DROP OPERATOR IF EXISTS mysql.||(pg_catalog.text, pg_catalog.text);
DROP FUNCTION IF EXISTS mysql.text_or_text(pg_catalog.text, pg_catalog.text);
CREATE OR REPLACE FUNCTION mysql.text_or_text(pg_catalog.text, pg_catalog.text)
returns pg_catalog.bool
AS
$$
BEGIN
    if ($1 is null) then
        if ($2 is null) then
            return null;
        else
            if ($2::int8 != 0) then
                return true;
            else
                return null;
            end if;
        end if;
    else
        if ($2 is null) then
            if ($1::int8 != 0) then
                return true;
            else
                return null;
            end if;
        else
            return ($1::int8 != 0) || ($2::int8 != 0);
        end if;
    end if;
END;
$$
immutable language 'plpgsql';
CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.text_or_text,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.text
);

DROP OPERATOR IF EXISTS mysql.||(pg_catalog.anynonarray, pg_catalog.text);
DROP OPERATOR IF EXISTS mysql.||(pg_catalog.anycompatiblenonarray, pg_catalog.text);
DROP FUNCTION IF EXISTS mysql.anynonarray_or_text(pg_catalog.anynonarray, pg_catalog.text);
CREATE OR REPLACE FUNCTION mysql.anycompatiblenonarray_or_text(pg_catalog.anycompatiblenonarray, pg_catalog.text)
returns pg_catalog.bool
AS
$$
BEGIN
    if ($1 is null) then
        if ($2 is null) then
            return null;
        else
            if ($2::int8 != 0) then
                return true;
            else
                return null;
            end if;
        end if;
    else
        if ($2 is null) then
            if ($1::int8 != 0) then
                return true;
            else
                return null;
            end if;
        else
            return ($1::int8 != 0) || ($2::int8 != 0);
        end if;
    end if;
END;
$$
immutable language 'plpgsql';
CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.anycompatiblenonarray_or_text,
    LEFTARG = pg_catalog.anycompatiblenonarray,
    RIGHTARG = pg_catalog.text
);

DROP OPERATOR IF EXISTS mysql.||(pg_catalog.text, pg_catalog.anynonarray);
DROP OPERATOR IF EXISTS mysql.||(pg_catalog.text, pg_catalog.anycompatiblenonarray);
DROP FUNCTION IF EXISTS mysql.text_or_anynoarray(pg_catalog.text, pg_catalog.anynonarray);
CREATE OR REPLACE FUNCTION mysql.text_or_anycompatiblenonarray(pg_catalog.text, pg_catalog.anycompatiblenonarray)
returns pg_catalog.bool
AS
$$
BEGIN
    if ($1 is null) then
        if ($2 is null) then
            return null;
        else
            if ($2::int8 != 0) then
                return true;
            else
                return null;
            end if;
        end if;
    else
        if ($2 is null) then
            if ($1::int8 != 0) then
                return true;
            else
                return null;
            end if;
        else
            return ($1::int8 != 0) || ($2::int8 != 0);
        end if;
    end if;
END;
$$
immutable language 'plpgsql';
CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.text_or_anycompatiblenonarray,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.anycompatiblenonarray
);

