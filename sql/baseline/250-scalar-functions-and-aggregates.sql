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

CREATE OR REPLACE FUNCTION mysql.period_add(integer, integer)
RETURNS text
AS
$$
DECLARE
    arg1 text;
    period text;
    base date;
    baseyear integer;
BEGIN
    arg1 = $1::text;

    IF pg_catalog.length(arg1) < 4 THEN
        period := pg_catalog.lpad(arg1, 4, 0);
    ELSIF pg_catalog.length(arg1) = 5 THEN
        period := pg_catalog.lpad(arg1, 6, 0);
    ELSE
        period := arg1;
    END IF;

    IF pg_catalog.length(period) = 4 THEN
        baseyear := substring(period FROM 1 FOR 2);
        IF baseyear BETWEEN 70 AND 99 THEN
            baseyear := baseyear + 1900;
        ELSE
            baseyear := baseyear + 2000;
        END IF;
        --base := (baseyear operator(pg_catalog.||) '-' operator(pg_catalog.||) SUBSTRING(period FROM 3) operator(pg_catalog.||) '-01')::date;
        base := pg_catalog.concat(baseyear, '-', SUBSTRING(period FROM 3), '-01')::date;
    ELSIF pg_catalog.length(period) = 6 THEN
        --base := (SUBSTRING(period FROM 1 FOR 4) operator(pg_catalog.||) '-' operator(pg_catalog.||) SUBSTRING(period FROM 5) operator(pg_catalog.||) '-01')::date;
        base := pg_catalog.concat(SUBSTRING(period FROM 1 FOR 4), '-', SUBSTRING(period FROM 5), '-01')::date;
    ELSE
        RETURN NULL;
    END IF;

    base := base + ('1 month'::pg_catalog.interval * $2);
    --RETURN pg_catalog.lpad(extract(year from base)::text, 4, '0') operator(pg_catalog.||) pg_catalog.lpad(extract(month from base)::text, 2, '0');
    RETURN pg_catalog.concat(pg_catalog.lpad(extract(year from base)::text, 4, '0'), pg_catalog.lpad(extract(month from base)::text, 2, '0'));
END
$$
IMMUTABLE STRICT LANGUAGE PLPGSQL;

DROP FUNCTION IF EXISTS mysql.get_column_extra(pg_catalog.text) cascade;
CREATE OR REPLACE FUNCTION mysql.get_column_extra(pg_catalog.text)
RETURNS pg_catalog.text
AS
$$
declare
    ret pg_catalog.text;
BEGIN
    ret := '';

    if (($1 is not null) and (0 < position('nextval(' in $1))) then
        ret := "auto_increment";
    end if;

    return ret;
END;
$$
IMMUTABLE LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.amend_def_val_for_internal(pg_catalog.text)
RETURNS pg_catalog.text
AS
$$
DECLARE
    ret pg_catalog.text;
    tmp pg_catalog.int4;
BEGIN
    tmp := 0;
    tmp := position('nextval' in $1);
    if 1 = tmp then
        ret = $1;
    else
        tmp := 0;
        tmp := position('::' in $1);
        if 0 < tmp then
            ret = substring($1 from 1 for (tmp - 1));
            if lower(ret) = 'null' then
                ret = null;
            end if;
        else
            ret = $1;
        end if;
    end if;
    return ret;
END
$$
strict language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.array_to_string_for_mysql(anyarray, text)
RETURNS text
AS
$$
DECLARE
    ret text;
    x text;
    sep_count int;
    null_count int;
    array_index int;
BEGIN
    ret = '';
    sep_count = 0;
    null_count = 0;
    array_index = 0;

    if $1 is not null then
        foreach x in array $1
        loop
            if x is NULL then
                null_count = null_count + 1;
            elsif length(x) = 0 then
                if 0 < sep_count then
                    --ret = ret || $2;
                    ret := pg_catalog.concat(ret, $2);
                end if;
                sep_count = sep_count + 1;

                --ret = ret || '';
                ret := pg_catalog.concat(ret, '');
            else
                if 0 < sep_count then
                    --ret = ret || $2;
                    ret := pg_catalog.concat(ret, $2);
                end if;
                sep_count = sep_count + 1;

                --ret = ret || x;
                ret := pg_catalog.concat(ret, x);
            end if;

            array_index = array_index + 1;
        end loop;

        if array_index <= null_count then
            ret = NULL;
        end if;
    else
        ret = NULL;
    end if;

    return ret;
end
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.elt(VARIADIC pg_catalog.any)
RETURNS pg_catalog.text
AS '$libdir/pg_mysql', 'elt'
IMMUTABLE LANGUAGE C;

CREATE OR REPLACE FUNCTION mysql.space(pg_catalog.int4)
RETURNS text
LANGUAGE sql
IMMUTABLE STRICT PARALLEL SAFE
AS
$$
    SELECT CASE
        WHEN $1 <= 0 THEN ''::pg_catalog.text
        WHEN $1 > 67108864 THEN NULL::pg_catalog.text
        ELSE pg_catalog.repeat(' ', $1)
    END
$$;

CREATE OR REPLACE FUNCTION mysql.log2(double precision)
RETURNS pg_catalog.numeric
AS
$$
BEGIN
    if ($1 != 0) then
        return pg_catalog.log(2, $1::pg_catalog.numeric);
    else
        return null;
    end if;
END
$$
IMMUTABLE STRICT LANGUAGE 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.log2(pg_catalog.numeric)
RETURNS pg_catalog.numeric
AS
$$
BEGIN
    if ($1 != 0) then
        return pg_catalog.log(2, $1);
    else
        return null;
    end if;
END
$$
IMMUTABLE STRICT LANGUAGE 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.addtime(timestamp, pg_catalog.float8)
RETURNS pg_catalog.timestamp
AS
$$
BEGIN
    return mysql.addtime($1, $2::text);
END
$$
IMMUTABLE STRICT LANGUAGE 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.addtime(time, pg_catalog.float8)
RETURNS pg_catalog.time
AS
$$
BEGIN
    return mysql.addtime($1, $2::text);
END
$$
IMMUTABLE STRICT LANGUAGE 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.addtime(pg_catalog.text, pg_catalog.float8)
RETURNS pg_catalog.text
AS
$$
BEGIN
    return mysql.addtime($1, $2::text);
END
$$
IMMUTABLE STRICT LANGUAGE 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.subtime(timestamp, pg_catalog.float8)
RETURNS pg_catalog.timestamp
AS
$$
BEGIN
    return mysql.subtime($1, $2::text);
END
$$
IMMUTABLE STRICT LANGUAGE 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.subtime(time, pg_catalog.float8)
RETURNS pg_catalog.time
AS
$$
BEGIN
    return mysql.subtime($1, $2::text);
END
$$
IMMUTABLE STRICT LANGUAGE 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.subtime(pg_catalog.text, pg_catalog.float8)
RETURNS pg_catalog.text
AS
$$
BEGIN
    return mysql.subtime($1, $2::text);
END
$$
IMMUTABLE STRICT LANGUAGE 'plpgsql';

create or replace function mysql."extract"(text, text)
returns numeric
AS
$$
BEGIN
    return mysql."extract"($1, $2::timestamp);
END
$$
IMMUTABLE STRICT LANGUAGE 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.timestampdiff(unit text, ts1 text, ts2 text)
RETURNS bigint
AS
$$
BEGIN
    return mysql.timestampdiff($1, $2::pg_catalog.timestamp, $3::pg_catalog.timestamp);
END
$$
IMMUTABLE STRICT LANGUAGE 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.str_to_date(text, text)
RETURNS timestamp without time zone
AS
$$
DECLARE
    len int := pg_catalog.length($2);
    i int := 1;
    temp text := '';
    c text;
    n character;
    res text;
BEGIN
    if ((pg_catalog.length($1) < 8) || (pg_catalog.length($2) < 6)) then
        return null;
    end if;

    WHILE i <= len LOOP
        c := substring($2 FROM i FOR 1);
        IF c = '%' AND i != len THEN
            n := (substring($2 FROM (i + 1) FOR 1))::character;
            SELECT INTO res CASE
            WHEN n =# 'a' THEN 'Dy'
            WHEN n =# 'b' THEN 'Mon'
            WHEN n =# 'c' THEN 'FMMM'
            WHEN n =# 'D' THEN 'FMDDth'
            WHEN n =# 'd' THEN 'DD'
            WHEN n =# 'e' THEN 'FMDD'
            WHEN n =# 'f' THEN 'US'
            WHEN n =# 'H' THEN 'HH24'
            WHEN n =# 'h' THEN 'HH12'
            WHEN n =# 'I' THEN 'HH12'
            WHEN n =# 'i' THEN 'MI'
            WHEN n =# 'j' THEN 'DDD'
            WHEN n =# 'k' THEN 'FMHH24'
            WHEN n =# 'l' THEN 'FMHH12'
            WHEN n =# 'M' THEN 'FMMonth'
            WHEN n =# 'm' THEN 'MM'
            WHEN n =# 'p' THEN 'AM'
            WHEN n =# 'r' THEN 'HH12:MI:SS AM'
            WHEN n =# 'S' THEN 'SS'
            WHEN n =# 's' THEN 'SS'
            WHEN n =# 'T' THEN 'HH24:MI:SS'
            WHEN n =# 'U' THEN '?'
            WHEN n =# 'u' THEN '?'
            WHEN n =# 'V' THEN '?'
            WHEN n =# 'v' THEN '?'
            WHEN n =# 'W' THEN 'FMDay'
            WHEN n =# 'w' THEN '?'
            WHEN n =# 'X' THEN '?'
            WHEN n =# 'x' THEN '?'
            WHEN n =# 'Y' THEN 'YYYY'
            WHEN n =# 'y' THEN 'YY'
            WHEN n =# '%' THEN '%'
            ELSE NULL
            END;
            if res is not null then
                --temp := temp operator(pg_catalog.||) res;
                temp := pg_catalog.concat(temp, res);
                i := i + 2;
            else
                i := i + 1;
            end if;
        ELSE
            --temp = temp operator(pg_catalog.||) c;
            temp := pg_catalog.concat(temp, c);
            i := i + 1;
        END IF;
    END LOOP;

    RETURN pg_catalog.to_timestamp($1, temp)::timestamp without time zone;
END
$$
IMMUTABLE STRICT LANGUAGE PLPGSQL;

CREATE OR REPLACE FUNCTION mysql.timestamp(text, text)
RETURNS timestamp without time zone
AS
$$
DECLARE
    ts pg_catalog.timestamp;
    tm pg_catalog.time;
BEGIN
    ts := $1::pg_catalog.timestamp;
    tm := $2::pg_catalog.time;
    return ts + tm;
END
$$
IMMUTABLE STRICT LANGUAGE PLPGSQL;

CREATE OR REPLACE FUNCTION mysql.bin(pg_catalog.int8)
RETURNS pg_catalog.text
AS
$$
BEGIN
    return mysql.cast_bigint_to_varbit($1)::text;
END
$$
IMMUTABLE STRICT LANGUAGE PLPGSQL;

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

CREATE OR REPLACE FUNCTION mysql.datediff(timestamp without time zone, text)
 RETURNS integer
 LANGUAGE sql
 IMMUTABLE STRICT
AS $function$
    SELECT $1::date - $2::date
$function$;

CREATE OR REPLACE FUNCTION mysql.datediff(text, timestamp without time zone)
 RETURNS integer
 LANGUAGE sql
 IMMUTABLE STRICT
AS $function$
    SELECT $1::date - $2::date
$function$;

CREATE OR REPLACE FUNCTION mysql.DATE_FORMAT(text, text)
 RETURNS text
 LANGUAGE sql
 IMMUTABLE STRICT
AS $function$
    SELECT mysql.DATE_FORMAT($1::timestamp without time zone, $2)
$function$;

CREATE OR REPLACE FUNCTION mysql.text_avg_accum(internal, pg_catalog.text)
RETURNS internal
AS '$libdir/pg_mysql', 'textAvgAccum'
LANGUAGE C;

create or replace aggregate mysql.avg(pg_catalog.text) (
    SFUNC=mysql.text_avg_accum,
    STYPE=pg_catalog.internal,
    FINALFUNC=pg_catalog.numeric_avg
);

create or replace function mysql.format(pg_catalog.numeric, pg_catalog.int8)
RETURNS pg_catalog.text
AS
$$
DECLARE
    ret pg_catalog.text;
BEGIN
    ret := '';

    ret := (pg_catalog.round($1, $2::pg_catalog.int4))::pg_catalog.text;

    return ret;
END;
$$
IMMUTABLE STRICT LANGUAGE 'plpgsql';

create or replace function mysql.export_set(pg_catalog.int8, pg_catalog.text, pg_catalog.text, pg_catalog.text, pg_catalog.int8)
RETURNS pg_catalog.text
AS
$$
DECLARE
    ret pg_catalog.text;
    binStr pg_catalog.text;
    binStrLen pg_catalog.int4;
    tmp pg_catalog.text;
BEGIN
    ret := '';

    binStr := mysql.cast_bigint_to_varbit($1)::pg_catalog.text;
    binStr := pg_catalog.lpad(binStr, $5::pg_catalog.int4, '0');
    binStr := pg_catalog.reverse(binStr);
    binStrLen := pg_catalog.length(binStr);
    for ind in 1..binStrLen loop
        if (1 < ind) then
            ret := ret operator(pg_catalog.||) $4;
        end if;

        tmp := pg_catalog.substring(binStr, ind, 1);
        if (tmp = '1') then
            ret := ret operator(pg_catalog.||) $2;
        else
            ret := ret operator(pg_catalog.||) $3;
        end if;
    end loop;

    return ret;
END;
$$
IMMUTABLE STRICT LANGUAGE 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.make_set(pg_catalog.int8, VARIADIC pg_catalog.text[])
RETURNS pg_catalog.text
AS
$$
DECLARE
    ret pg_catalog.text;
    binStr pg_catalog.text;
    binStrLen pg_catalog.int4;
    setItemCount pg_catalog.int4;
    retItemCount pg_catalog.int4;
    tmp pg_catalog.text;
BEGIN
    ret := '';

    binStr := mysql.cast_bigint_to_varbit($1)::pg_catalog.text;
    binStr := pg_catalog.reverse(binStr);
    binStrLen := pg_catalog.length(binStr);
    setItemCount := array_length($2, 1);
    if (binStrLen < setItemCount) then
        retItemCount := binStrLen;
    else
        retItemCount := setItemCount;
    end if;
    for i in 1..retItemCount loop
        tmp := pg_catalog.substring(binStr, i, 1);
        if ((tmp = '1') and ($2[i] is not null)) then
            if (1 < i) then
                ret := ret operator(pg_catalog.||) ',';
            end if;
            ret := ret operator(pg_catalog.||) $2[i];
        end if;
    end loop;

    return ret;
END;
$$
IMMUTABLE STRICT LANGUAGE 'plpgsql';






