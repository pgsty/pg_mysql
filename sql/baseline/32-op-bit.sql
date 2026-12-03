-- Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
-- Portions Copyright (c) 2019-2026, Halo Tech Co.,Ltd.

SET LOCAL search_path = mysql, pg_catalog, public;

create or replace function mysql.byteaCondAndBytea(bytea, bytea)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'byteaCondAndByteaCImp'
language c immutable;

create operator mysql.&& (
    function = mysql.byteaCondAndBytea,
    leftarg = bytea,
    rightarg = bytea
);

create or replace function mysql.byteaCondOrBytea(bytea, bytea)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'byteaCondOrByteaCImp'
language c immutable;

create operator mysql.|| (
    function = mysql.byteaCondOrBytea,
    leftarg = bytea,
    rightarg = bytea
);

create or replace function mysql.byteaAndBytea(bytea, bytea)
returns pg_catalog.int8
as '$libdir/pg_mysql', 'byteaAndByteaCImp'
language c immutable strict;

create operator mysql.& (
    function = mysql.byteaAndBytea,
    leftarg = bytea,
    rightarg = bytea
);

create or replace function mysql.byteaOrBytea(bytea, bytea)
returns pg_catalog.int8
as '$libdir/pg_mysql', 'byteaOrByteaCImp'
language c immutable strict;

create operator mysql.| (
    function = mysql.byteaOrBytea,
    leftarg = bytea,
    rightarg = bytea
);

create or replace function mysql.anycompatibleCondAndBytea(pg_catalog.anycompatible, bytea)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'anycompatibleCondAndByteaCImp'
language c immutable;

create operator mysql.&& (
    function = mysql.anycompatibleCondAndBytea,
    leftarg = pg_catalog.anycompatible,
    rightarg = bytea
);

create or replace function mysql.byteaCondAndAnycompatible(bytea, pg_catalog.anycompatible)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'byteaCondAndAnycompatibleCImp'
language c immutable;

create operator mysql.&& (
    function = mysql.byteaCondAndAnycompatible,
    leftarg = bytea,
    rightarg = pg_catalog.anycompatible
);

create or replace function mysql.anycompatibleCondOrBytea(pg_catalog.anycompatible, bytea)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'anycompatibleCondOrByteaCImp'
language c immutable;

create operator mysql.|| (
    function = mysql.anycompatibleCondOrBytea,
    leftarg = pg_catalog.anycompatible,
    rightarg = bytea
);

create or replace function mysql.byteaCondOrAnycompatible(bytea, pg_catalog.anycompatible)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'byteaCondOrAnycompatibleCImp'
language c immutable;

create operator mysql.|| (
    function = mysql.byteaCondOrAnycompatible,
    leftarg = bytea,
    rightarg = pg_catalog.anycompatible
);

create or replace function mysql.anycompatibleAndBytea(pg_catalog.anycompatible, bytea)
returns pg_catalog.int8
as '$libdir/pg_mysql', 'anycompatibleAndByteaCImp'
language c immutable strict;

create operator mysql.& (
    function = mysql.anycompatibleAndBytea,
    leftarg = pg_catalog.anycompatible,
    rightarg = bytea
);

create or replace function mysql.byteaAndAnycompatible(bytea, pg_catalog.anycompatible)
returns pg_catalog.int8
as '$libdir/pg_mysql', 'byteaAndAnycompatibleCImp'
language c immutable strict;

create operator mysql.& (
    function = mysql.byteaAndAnycompatible,
    leftarg = bytea,
    rightarg = pg_catalog.anycompatible
);

create or replace function mysql.anycompatibleOrBytea(pg_catalog.anycompatible, bytea)
returns pg_catalog.int8
as '$libdir/pg_mysql', 'anycompatibleOrByteaCImp'
language c immutable strict;

create operator mysql.| (
    function = mysql.anycompatibleOrBytea,
    leftarg = pg_catalog.anycompatible,
    rightarg = bytea
);

create or replace function mysql.byteaOrAnycompatible(bytea, pg_catalog.anycompatible)
returns pg_catalog.int8
as '$libdir/pg_mysql', 'byteaOrAnycompatibleCImp'
language c immutable strict;

create operator mysql.| (
    function = mysql.byteaOrAnycompatible,
    leftarg = bytea,
    rightarg = pg_catalog.anycompatible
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

CREATE OR REPLACE FUNCTION mysql.int2LeftmoveInt2(pg_catalog.int2, pg_catalog.int2)
returns pg_catalog.int8
AS
$$
BEGIN
    return mysql.int2LeftmoveInt4($1, $2::pg_catalog.int4);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.<< (
    FUNCTION = mysql.int2LeftmoveInt2,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.int2
);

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
            -- MySQL 支持 BIGINT UNSIGNED，mimus 的 bigint 是有符号类型
            -- return 18446744073709551600 - ((0 - $1) << $2::pg_catalog.int4);
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.<< (
    FUNCTION = mysql.int2LeftmoveInt4,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.int4
);

CREATE OR REPLACE FUNCTION mysql.int2LeftmoveInt8(pg_catalog.int2, pg_catalog.int8)
returns pg_catalog.int8
AS
$$
BEGIN
    return mysql.int2LeftmoveInt4($1, $2::pg_catalog.int4);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.<< (
    FUNCTION = mysql.int2LeftmoveInt8,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.int8
);

CREATE OPERATOR mysql.<< (
    FUNCTION = mysql.int4LeftmoveInt2,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.int2
);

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
            -- MySQL 支持 BIGINT UNSIGNED，mimus 的 bigint 是有符号类型
            -- return 18446744073709551600 - ((0 - $1) << $2::pg_catalog.int4);
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.<< (
    FUNCTION = mysql.int4LeftmoveInt4,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.int4
);

CREATE OR REPLACE FUNCTION mysql.int4LeftmoveInt8(pg_catalog.int4, pg_catalog.int8)
returns pg_catalog.int8
AS
$$
BEGIN
    return mysql.int4LeftmoveInt4($1, $2::pg_catalog.int4);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.<< (
    FUNCTION = mysql.int4LeftmoveInt8,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.int8
);

CREATE OR REPLACE FUNCTION mysql.int8LeftmoveInt2(pg_catalog.int8, pg_catalog.int2)
returns pg_catalog.int8
AS
$$
BEGIN
    return mysql.int8LeftmoveInt4($1, $2::pg_catalog.int4);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.<< (
    FUNCTION = mysql.int8LeftmoveInt2,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int2
);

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
            -- MySQL 支持 BIGINT UNSIGNED，mimus 的 bigint 是有符号类型
            -- return 18446744073709551600 - ((0 - $1) << $2::pg_catalog.int4);
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.<< (
    FUNCTION = mysql.int8LeftmoveInt4,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int4
);

CREATE OR REPLACE FUNCTION mysql.int8LeftmoveInt8(pg_catalog.int8, pg_catalog.int8)
returns pg_catalog.int8
AS
$$
BEGIN
    return mysql.int8LeftmoveInt4($1, $2::pg_catalog.int4);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.<< (
    FUNCTION = mysql.int8LeftmoveInt8,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int8
);

CREATE OR REPLACE FUNCTION mysql.int2RightmoveInt2(pg_catalog.int2, pg_catalog.int2)
returns pg_catalog.int8
AS
$$
BEGIN
    return mysql.int2RightmoveInt4($1, $2::pg_catalog.int4);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.>> (
    FUNCTION = mysql.int2RightmoveInt2,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.int2
);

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
                -- MySQL 支持 BIGINT UNSIGNED，mimus 的 bigint 是有符号类型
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

CREATE OPERATOR mysql.>> (
    FUNCTION = mysql.int2RightmoveInt4,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.int4
);

CREATE OR REPLACE FUNCTION mysql.int2RightmoveInt8(pg_catalog.int2, pg_catalog.int8)
returns pg_catalog.int8
AS
$$
BEGIN
    return mysql.int2RightmoveInt4($1, $2::pg_catalog.int4);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.>> (
    FUNCTION = mysql.int2RightmoveInt8,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.int8
);

CREATE OR REPLACE FUNCTION mysql.int4RightmoveInt2(pg_catalog.int4, pg_catalog.int2)
returns pg_catalog.int8
AS
$$
BEGIN
    return mysql.int4RightmoveInt4($1, $2::pg_catalog.int4);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.>> (
    FUNCTION = mysql.int4RightmoveInt2,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.int2
);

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
                -- MySQL 支持 BIGINT UNSIGNED，mimus 的 bigint 是有符号类型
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

CREATE OPERATOR mysql.>> (
    FUNCTION = mysql.int4RightmoveInt4,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.int4
);

CREATE OR REPLACE FUNCTION mysql.int4RightmoveInt8(pg_catalog.int4, pg_catalog.int8)
returns pg_catalog.int8
AS
$$
BEGIN
    return mysql.int4RightmoveInt4($1, $2::pg_catalog.int4);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.>> (
    FUNCTION = mysql.int4RightmoveInt8,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.int8
);

CREATE OR REPLACE FUNCTION mysql.int8RightmoveInt2(pg_catalog.int8, pg_catalog.int2)
returns pg_catalog.int8
AS
$$
BEGIN
    return mysql.int8RightmoveInt4($1, $2::pg_catalog.int4);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.>> (
    FUNCTION = mysql.int8RightmoveInt2,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int2
);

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
                -- MySQL 支持 BIGINT UNSIGNED，mimus 的 bigint 是有符号类型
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

CREATE OPERATOR mysql.>> (
    FUNCTION = mysql.int8RightmoveInt4,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int4
);

CREATE OR REPLACE FUNCTION mysql.int8RightmoveInt8(pg_catalog.int8, pg_catalog.int8)
returns pg_catalog.int8
AS
$$
BEGIN
    return mysql.int8RightmoveInt4($1, $2::pg_catalog.int4);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.>> (
    FUNCTION = mysql.int8RightmoveInt8,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int8
);

CREATE OR REPLACE FUNCTION mysql.int2AndInt4(pg_catalog.int2, pg_catalog.int4)
returns pg_catalog.int4
AS
$$
BEGIN
    return $1::pg_catalog.int4 & $2;
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.& (
    FUNCTION = mysql.int2AndInt4,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.int4
);

CREATE OR REPLACE FUNCTION mysql.int2AndInt8(pg_catalog.int2, pg_catalog.int8)
returns pg_catalog.int8
AS
$$
BEGIN
    return $1::pg_catalog.int8 & $2;
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.& (
    FUNCTION = mysql.int2AndInt8,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.int8
);

CREATE OR REPLACE FUNCTION mysql.int4AndInt2(pg_catalog.int4, pg_catalog.int2)
returns pg_catalog.int4
AS
$$
BEGIN
    return $1 & $2::pg_catalog.int4;
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.& (
    FUNCTION = mysql.int4AndInt2,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.int2
);

CREATE OR REPLACE FUNCTION mysql.int4AndInt8(pg_catalog.int4, pg_catalog.int8)
returns pg_catalog.int8
AS
$$
BEGIN
    return $1::pg_catalog.int8 & $2;
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.& (
    FUNCTION = mysql.int4AndInt8,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.int8
);

CREATE OR REPLACE FUNCTION mysql.int8AndInt2(pg_catalog.int8, pg_catalog.int2)
returns pg_catalog.int8
AS
$$
BEGIN
    return $1 & $2::pg_catalog.int8;
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.& (
    FUNCTION = mysql.int8AndInt2,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int2
);

CREATE OR REPLACE FUNCTION mysql.int8AndInt4(pg_catalog.int8, pg_catalog.int4)
returns pg_catalog.int8
AS
$$
BEGIN
    return $1 & $2::pg_catalog.int8;
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.& (
    FUNCTION = mysql.int8AndInt4,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int4
);

CREATE OR REPLACE FUNCTION mysql.int2AndNumeric(pg_catalog.int2, pg_catalog.numeric)
returns pg_catalog.int8
AS
$$
BEGIN
    return $1::pg_catalog.int8 & round($2)::pg_catalog.int8;
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.& (
    FUNCTION = mysql.int2AndNumeric,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.numeric
);

CREATE OR REPLACE FUNCTION mysql.int4AndNumeric(pg_catalog.int4, pg_catalog.numeric)
returns pg_catalog.int8
AS
$$
BEGIN
    return $1::pg_catalog.int8 & round($2)::pg_catalog.int8;
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.& (
    FUNCTION = mysql.int4AndNumeric,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.numeric
);

CREATE OR REPLACE FUNCTION mysql.int8AndNumeric(pg_catalog.int8, pg_catalog.numeric)
returns pg_catalog.int8
AS
$$
BEGIN
    return $1 & round($2)::pg_catalog.int8;
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.& (
    FUNCTION = mysql.int8AndNumeric,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.numeric
);

CREATE OR REPLACE FUNCTION mysql.numericAndInt2(pg_catalog.numeric, pg_catalog.int2)
returns pg_catalog.int8
AS
$$
BEGIN
        return round($1)::pg_catalog.int8 & $2::pg_catalog.int8;
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.& (
    FUNCTION = mysql.numericAndInt2,
    LEFTARG = pg_catalog.numeric,
    RIGHTARG = pg_catalog.int2
);

CREATE OR REPLACE FUNCTION mysql.numericAndInt4(pg_catalog.numeric, pg_catalog.int4)
returns pg_catalog.int8
AS
$$
BEGIN
    return round($1)::pg_catalog.int8 & $2::pg_catalog.int8;
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.& (
    FUNCTION = mysql.numericAndInt4,
    LEFTARG = pg_catalog.numeric,
    RIGHTARG = pg_catalog.int4
);

CREATE OR REPLACE FUNCTION mysql.numericAndInt8(pg_catalog.numeric, pg_catalog.int8)
returns pg_catalog.int8
AS
$$
BEGIN
    return round($1)::pg_catalog.int8 & $2;
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.& (
    FUNCTION = mysql.numericAndInt8,
    LEFTARG = pg_catalog.numeric,
    RIGHTARG = pg_catalog.int8
);

CREATE OR REPLACE FUNCTION mysql.int2OrInt4(pg_catalog.int2, pg_catalog.int4)
returns pg_catalog.int4
AS
$$
BEGIN
    return $1::pg_catalog.int4 | $2;
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.| (
    FUNCTION = mysql.int2OrInt4,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.int4
);

CREATE OR REPLACE FUNCTION mysql.int2OrInt8(pg_catalog.int2, pg_catalog.int8)
returns pg_catalog.int8
AS
$$
BEGIN
    return $1::pg_catalog.int8 | $2;
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.| (
    FUNCTION = mysql.int2OrInt8,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.int8
);

CREATE OR REPLACE FUNCTION mysql.int4OrInt2(pg_catalog.int4, pg_catalog.int2)
returns pg_catalog.int4
AS
$$
BEGIN
    return $1 | $2::pg_catalog.int4;
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.| (
    FUNCTION = mysql.int4OrInt2,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.int2

);

CREATE OR REPLACE FUNCTION mysql.int4OrInt8(pg_catalog.int4, pg_catalog.int8)
returns pg_catalog.int8
AS
$$
BEGIN
    return $1::pg_catalog.int8 | $2;
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.| (
    FUNCTION = mysql.int4OrInt8,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.int8
);

CREATE OR REPLACE FUNCTION mysql.int8OrInt2(pg_catalog.int8, pg_catalog.int2)
returns pg_catalog.int8
AS
$$
BEGIN
    return $1 | $2::pg_catalog.int8;
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.| (
    FUNCTION = mysql.int8OrInt2,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int2
);

CREATE OR REPLACE FUNCTION mysql.int8OrInt4(pg_catalog.int8, pg_catalog.int4)
returns pg_catalog.int8
AS
$$
BEGIN
    return $1 | $2::pg_catalog.int8;
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.| (
    FUNCTION = mysql.int8OrInt4,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int4
);

CREATE OR REPLACE FUNCTION mysql.int2OrNumeric(pg_catalog.int2, pg_catalog.numeric)
returns pg_catalog.int8
AS
$$
BEGIN
    return $1::pg_catalog.int8 | round($2)::pg_catalog.int8;
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.| (
    FUNCTION = mysql.int2OrNumeric,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.numeric
);

CREATE OR REPLACE FUNCTION mysql.int4OrNumeric(pg_catalog.int4, pg_catalog.numeric)
returns pg_catalog.int8
AS
$$
BEGIN
    return $1::pg_catalog.int8 | round($2)::pg_catalog.int8;
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.| (
    FUNCTION = mysql.int4OrNumeric,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.numeric
);

CREATE OR REPLACE FUNCTION mysql.int8OrNumeric(pg_catalog.int8, pg_catalog.numeric)
returns pg_catalog.int8
AS
$$
BEGIN
    return $1 | round($2)::pg_catalog.int8;
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.| (
    FUNCTION = mysql.int8OrNumeric,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.numeric
);

CREATE OR REPLACE FUNCTION mysql.numericOrInt2(pg_catalog.numeric, pg_catalog.int2)
returns pg_catalog.int8
AS
$$
BEGIN
    return round($1)::pg_catalog.int8 | $2::pg_catalog.int8;
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.| (
    FUNCTION = mysql.numericOrInt2,
    LEFTARG = pg_catalog.numeric,
    RIGHTARG = pg_catalog.int2
);

CREATE OR REPLACE FUNCTION mysql.numericOrInt4(pg_catalog.numeric, pg_catalog.int4)
returns pg_catalog.int8
AS
$$
BEGIN
    return round($1)::pg_catalog.int8 | $2::pg_catalog.int8;
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.| (
    FUNCTION = mysql.numericOrInt4,
    LEFTARG = pg_catalog.numeric,
    RIGHTARG = pg_catalog.int4
);

CREATE OR REPLACE FUNCTION mysql.numericOrInt8(pg_catalog.numeric, pg_catalog.int8)
returns pg_catalog.int8
AS
$$
BEGIN
    return round($1)::pg_catalog.int8 | $2;
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.| (
    FUNCTION = mysql.numericOrInt8,
    LEFTARG = pg_catalog.numeric,
    RIGHTARG = pg_catalog.int8
);

CREATE OR REPLACE FUNCTION mysql.bigint_bitxor_bigint(pg_catalog.int8, pg_catalog.int8)
returns pg_catalog.int8
AS
$$
BEGIN
    return $1 # $2;
END;
$$
immutable strict language 'plpgsql';

CREATE OPERATOR mysql.^# (
    FUNCTION = mysql.bigint_bitxor_bigint,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int8
);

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

CREATE OPERATOR mysql.^^ (
    FUNCTION = mysql.bigint_xor_bigint,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int8
);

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

CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.text_and_text,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.text
);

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

CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.bigint_and_bigint,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int8
);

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

CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.bigint_or_bigint,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int8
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

CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.int8_or_bool,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.bool
);

CREATE OR REPLACE FUNCTION mysql.int8_or_int2(pg_catalog.int8, pg_catalog.int2)
returns pg_catalog.bool
AS
$$
BEGIN
    return bigint_or_bigint($1, $2::pg_catalog.int8);
END;
$$
immutable language 'plpgsql';

CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.int8_or_int2,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int2
);

CREATE OR REPLACE FUNCTION mysql.int8_or_int4(pg_catalog.int8, pg_catalog.int4)
returns pg_catalog.bool
AS
$$
BEGIN
    return bigint_or_bigint($1, $2::pg_catalog.int8);
END;
$$
immutable language 'plpgsql';

CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.int8_or_int4,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int4
);

CREATE OR REPLACE FUNCTION mysql.int2_or_bool(pg_catalog.int2, pg_catalog.bool)
returns pg_catalog.bool
AS
$$
BEGIN
    return mysql.int8_or_bool($1::pg_catalog.int8, $2);
END;
$$
immutable language 'plpgsql';

CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.int2_or_bool,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.bool
);

CREATE OR REPLACE FUNCTION mysql.int2_or_int2(pg_catalog.int2, pg_catalog.int2)
returns pg_catalog.bool
AS
$$
BEGIN
    return bigint_or_bigint($1::pg_catalog.int8, $2::pg_catalog.int8);
END;
$$
immutable language 'plpgsql';

CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.int2_or_int2,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.int2
);

CREATE OR REPLACE FUNCTION mysql.int2_or_int4(pg_catalog.int2, pg_catalog.int4)
returns pg_catalog.bool
AS
$$
BEGIN
    return bigint_or_bigint($1::pg_catalog.int8, $2::pg_catalog.int8);
END;
$$
immutable language 'plpgsql';

CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.int2_or_int4,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.int4
);

CREATE OR REPLACE FUNCTION mysql.int2_or_int8(pg_catalog.int2, pg_catalog.int8)
returns pg_catalog.bool
AS
$$
BEGIN
    return bigint_or_bigint($1::pg_catalog.int8, $2);
END;
$$
immutable language 'plpgsql';

CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.int2_or_int8,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.int8
);

CREATE OR REPLACE FUNCTION mysql.int4_or_bool(pg_catalog.int4, pg_catalog.bool)
returns pg_catalog.bool
AS
$$
BEGIN
    return mysql.int8_or_bool($1::pg_catalog.int8, $2);
END;
$$
immutable language 'plpgsql';

CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.int4_or_bool,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.bool
);

CREATE OR REPLACE FUNCTION mysql.int4_or_int2(pg_catalog.int4, pg_catalog.int2)
returns pg_catalog.bool
AS
$$
BEGIN
    return bigint_or_bigint($1::pg_catalog.int8, $2::pg_catalog.int8);
END;
$$
immutable language 'plpgsql';

CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.int4_or_int2,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.int2
);

CREATE OR REPLACE FUNCTION mysql.int4_or_int4(pg_catalog.int4, pg_catalog.int4)
returns pg_catalog.bool
AS
$$
BEGIN
    return bigint_or_bigint($1::pg_catalog.int8, $2::pg_catalog.int8);
END;
$$
immutable language 'plpgsql';

CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.int4_or_int4,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.int4
);

CREATE OR REPLACE FUNCTION mysql.int4_or_int8(pg_catalog.int4, pg_catalog.int8)
returns pg_catalog.bool
AS
$$
BEGIN
    return bigint_or_bigint($1::pg_catalog.int8, $2);
END;
$$
immutable language 'plpgsql';

CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.int4_or_int8,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.int8
);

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

CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.bool_or_int8,
    LEFTARG = pg_catalog.bool,
    RIGHTARG = pg_catalog.int8
);

CREATE OR REPLACE FUNCTION mysql.bool_or_int2(pg_catalog.bool, pg_catalog.int2)
returns pg_catalog.bool
AS
$$
BEGIN
    return mysql.bool_or_int8($1, $2::pg_catalog.int8);
END;
$$
immutable language 'plpgsql';

CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.bool_or_int2,
    LEFTARG = pg_catalog.bool,
    RIGHTARG = pg_catalog.int2
);

CREATE OR REPLACE FUNCTION mysql.bool_or_int4(pg_catalog.bool, pg_catalog.int4)
returns pg_catalog.bool
AS
$$
BEGIN
    return mysql.bool_or_int8($1, $2::pg_catalog.int8);
END;
$$
immutable language 'plpgsql';

CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.bool_or_int4,
    LEFTARG = pg_catalog.bool,
    RIGHTARG = pg_catalog.int4
);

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

CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.int8_and_bool,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.bool
);

CREATE OR REPLACE FUNCTION mysql.int8_and_int2(pg_catalog.int8, pg_catalog.int2)
returns pg_catalog.bool
AS
$$
BEGIN
    return bigint_and_bigint($1, $2::pg_catalog.int8);
END;
$$
immutable language 'plpgsql';

CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.int8_and_int2,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int2
);

CREATE OR REPLACE FUNCTION mysql.int8_and_int4(pg_catalog.int8, pg_catalog.int4)
returns pg_catalog.bool
AS
$$
BEGIN
    return bigint_and_bigint($1, $2::pg_catalog.int8);
END;
$$
immutable language 'plpgsql';

CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.int8_and_int4,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.int4
);

CREATE OR REPLACE FUNCTION mysql.int2_and_bool(pg_catalog.int2, pg_catalog.bool)
returns pg_catalog.bool
AS
$$
BEGIN
    return mysql.int8_and_bool($1::pg_catalog.int8, $2);
END;
$$
immutable language 'plpgsql';

CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.int2_and_bool,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.bool
);

CREATE OR REPLACE FUNCTION mysql.int2_and_int4(pg_catalog.int2, pg_catalog.int4)
returns pg_catalog.bool
AS
$$
BEGIN
    return bigint_and_bigint($1::pg_catalog.int8, $2::pg_catalog.int8);
END;
$$
immutable language 'plpgsql';

CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.int2_and_int4,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.int4
);

CREATE OR REPLACE FUNCTION mysql.int2_and_int8(pg_catalog.int2, pg_catalog.int8)
returns pg_catalog.bool
AS
$$
BEGIN
    return bigint_and_bigint($1::pg_catalog.int8, $2);
END;
$$
immutable language 'plpgsql';

CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.int2_and_int8,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.int8
);

CREATE OR REPLACE FUNCTION mysql.int4_and_bool(pg_catalog.int4, pg_catalog.bool)
returns pg_catalog.bool
AS
$$
BEGIN
    return mysql.int8_and_bool($1::pg_catalog.int8, $2);
END;
$$
immutable language 'plpgsql';

CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.int4_and_bool,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.bool
);

CREATE OR REPLACE FUNCTION mysql.int4_and_int2(pg_catalog.int4, pg_catalog.int2)
returns pg_catalog.bool
AS
$$
BEGIN
    return bigint_and_bigint($1::pg_catalog.int8, $2::pg_catalog.int8);
END;
$$
immutable language 'plpgsql';

CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.int4_and_int2,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.int2
);

CREATE OR REPLACE FUNCTION mysql.int4_and_int8(pg_catalog.int4, pg_catalog.int8)
returns pg_catalog.bool
AS
$$
BEGIN
    return bigint_and_bigint($1::pg_catalog.int8, $2);
END;
$$
immutable language 'plpgsql';

CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.int4_and_int8,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.int8
);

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

CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.bool_and_int8,
    LEFTARG = pg_catalog.bool,
    RIGHTARG = pg_catalog.int8
);

CREATE OR REPLACE FUNCTION mysql.bool_and_int2(pg_catalog.bool, pg_catalog.int2)
returns pg_catalog.bool
AS
$$
BEGIN
    return mysql.bool_and_int8($1, $2::pg_catalog.int8);
END;
$$
immutable language 'plpgsql';

CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.bool_and_int2,
    LEFTARG = pg_catalog.bool,
    RIGHTARG = pg_catalog.int2
);

CREATE OR REPLACE FUNCTION mysql.bool_and_int4(pg_catalog.bool, pg_catalog.int4)
returns pg_catalog.bool
AS
$$
BEGIN
    return mysql.bool_and_int8($1, $2::pg_catalog.int8);
END;
$$
immutable language 'plpgsql';

CREATE OPERATOR mysql.&& (
    FUNCTION = mysql.bool_and_int4,
    LEFTARG = pg_catalog.bool,
    RIGHTARG = pg_catalog.int4
);

CREATE OR REPLACE FUNCTION mysql.bool_or_bool(pg_catalog.bool, pg_catalog.bool)
RETURNS pg_catalog.bool
AS '$libdir/pg_mysql', 'boolOrBool'
LANGUAGE C IMMUTABLE;
CREATE OPERATOR mysql.|| (
    FUNCTION = mysql.bool_or_bool,
    LEFTARG = pg_catalog.bool,
    RIGHTARG = pg_catalog.bool
);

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
RETURNS pg_catalog.int4
AS
$$
BEGIN
    return $1 & mysql.convert_text_to_digit_text_for_mysql($2)::integer;
END;
$$
STRICT
language plpgsql;

CREATE OPERATOR mysql.&(
    FUNCTION=mysql.int4andtext,
    LEFTARG=pg_catalog.int4,
    RIGHTARG=text
);

CREATE OR REPLACE FUNCTION mysql.text_or_anynoarray(pg_catalog.text, pg_catalog.anynonarray)
returns pg_catalog.bool
AS
$$
BEGIN
    if ($1 is not null) then
        --return $1 operator(pg_catalog.||) $2;
        return pg_catalog.concat($1, $2);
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

CREATE OR REPLACE FUNCTION mysql.anynonarray_or_text(pg_catalog.anynonarray, pg_catalog.text)
returns pg_catalog.bool
AS
$$
BEGIN
    if ($2 is not null) then
        --return $1 operator(pg_catalog.||) $2;
        return pg_catalog.concat($1, $2);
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
