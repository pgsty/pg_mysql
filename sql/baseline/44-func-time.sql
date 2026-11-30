-- Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
-- Portions Copyright (c) 2019-2026, Halo Tech Co.,Ltd.

SET LOCAL search_path = mysql, pg_catalog, public;

-- openHalo's analyzer resolved DATE(text) as a cast; stock PG18 has only
-- date(timestamp[tz]) functions, so provide the text variant explicitly.
CREATE OR REPLACE FUNCTION pg_catalog.date(text) RETURNS date
    LANGUAGE sql IMMUTABLE STRICT PARALLEL SAFE AS $$ SELECT $1::date $$;

CREATE OR REPLACE FUNCTION mysql.year(date)
RETURNS integer
AS
$$
    SELECT EXTRACT(YEAR FROM $1)::integer
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.timestampadd(text, integer, timestamp without time zone)
RETURNS timestamp without time zone
AS
$$
DECLARE
    result timestamp(6);
BEGIN
    if $1 = 'quarter' then
        --SELECT $3 + ($2 operator(pg_catalog.||) ' month')::pg_catalog.interval * 3 into result;
        SELECT $3 + pg_catalog.concat($2, ' month')::pg_catalog.interval * 3 into result;
    else
        --SELECT $3 + ($2 operator(pg_catalog.||) ' ' operator(pg_catalog.||) $1)::pg_catalog.interval into result;
        SELECT $3 + pg_catalog.concat($2, ' ', $1)::pg_catalog.interval into result;
    end if;

    return result;
END
$$
IMMUTABLE STRICT LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.timestampdiff(unit text, ts1 timestamp, ts2 timestamp)
RETURNS bigint
AS '$libdir/pg_mysql', 'timestampdiff'
LANGUAGE C
STRICT
IMMUTABLE
PARALLEL SAFE;

CREATE OR REPLACE FUNCTION mysql.date_format(timestamptz, text)
RETURNS text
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
    WHILE i <= len LOOP
        c := substring($2 FROM i FOR 1);
        IF c = '%' AND i != len THEN
            n := (substring($2 FROM (i + 1) FOR 1))::character;
            SELECT INTO res CASE
                WHEN n =# 'a' THEN pg_catalog.to_char($1, 'Dy')
                WHEN n =# 'b' THEN pg_catalog.to_char($1, 'Mon')
                WHEN n =# 'c' THEN pg_catalog.to_char($1, 'FMMM')
                WHEN n =# 'D' THEN pg_catalog.to_char($1, 'FMDDth')
                WHEN n =# 'd' THEN pg_catalog.to_char($1, 'DD')
                WHEN n =# 'e' THEN pg_catalog.to_char($1, 'FMDD')
                WHEN n =# 'f' THEN pg_catalog.to_char($1, 'US')
                WHEN n =# 'H' THEN pg_catalog.to_char($1, 'HH24')
                WHEN n =# 'h' THEN pg_catalog.to_char($1, 'HH12')
                WHEN n =# 'I' THEN pg_catalog.to_char($1, 'HH12')
                WHEN n =# 'i' THEN pg_catalog.to_char($1, 'MI')
                WHEN n =# 'j' THEN pg_catalog.to_char($1, 'DDD')
                WHEN n =# 'k' THEN pg_catalog.to_char($1, 'FMHH24')
                WHEN n =# 'l' THEN pg_catalog.to_char($1, 'FMHH12')
                WHEN n =# 'M' THEN pg_catalog.to_char($1, 'FMMonth')
                WHEN n =# 'm' THEN pg_catalog.to_char($1, 'MM')
                WHEN n =# 'p' THEN pg_catalog.to_char($1, 'AM')
                WHEN n =# 'r' THEN pg_catalog.to_char($1, 'HH12:MI:SS AM')
                WHEN n =# 'S' THEN pg_catalog.to_char($1, 'SS')
                WHEN n =# 's' THEN pg_catalog.to_char($1, 'SS')
                WHEN n =# 'T' THEN pg_catalog.to_char($1, 'HH24:MI:SS')
                WHEN n =# 'U' THEN pg_catalog.lpad(week($1::date, 0)::text, 2, '0')
                WHEN n =# 'u' THEN pg_catalog.lpad(week($1::date, 1)::text, 2, '0')
                WHEN n =# 'V' THEN pg_catalog.lpad(week($1::date, 2)::text, 2, '0')
                WHEN n =# 'v' THEN pg_catalog.lpad(week($1::date, 3)::text, 2, '0')
                WHEN n =# 'W' THEN pg_catalog.to_char($1, 'FMDay')
                WHEN n =# 'w' THEN EXTRACT(DOW FROM $1)::text
                WHEN n =# 'X' THEN pg_catalog.lpad(((_calc_week($1::date, _week_mode(2)))[2])::text, 4, '0')
                WHEN n =# 'x' THEN pg_catalog.lpad(((_calc_week($1::date, _week_mode(3)))[2])::text, 4, '0')
                WHEN n =# 'Y' THEN pg_catalog.to_char($1, 'YYYY')
                WHEN n =# 'y' THEN pg_catalog.to_char($1, 'YY')
                WHEN n =# '%' THEN pg_catalog.to_char($1, '%')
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
            --temp := temp operator(pg_catalog.||) c;
            temp := pg_catalog.concat(temp, c);
            i := i + 1;
        END IF;
    END LOOP;
    RETURN temp;
END
$$
IMMUTABLE STRICT LANGUAGE PLPGSQL;

-- STR_TO_DATE()
-- Note: Doesn't handle weeks of years yet and will return different results
-- to MySQL if you pass in an invalid timestamp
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

CREATE OR REPLACE FUNCTION mysql.now()
RETURNS timestamp
AS
$$
    SELECT pg_catalog.now()::timestamp(0)
$$
VOLATILE LANGUAGE SQL;

---------------------------------------------------------------------
-- 从语法文件中将timestamp转换为timestamp(0)
-- 这对函数参数和返回值没有影响，
-- 但是对declare有影响，所以decare中原来的timestamp后面要加上(6)，以保持在halo中的本意。
CREATE OR REPLACE FUNCTION mysql.now(in prec int)
RETURNS timestamp
AS
$$
DECLARE
    tmp timestamp(6);
    ret timestamp(6);
BEGIN
    tmp = (select pg_catalog.now());
    if prec = 0 then
        ret = tmp::timestamp(0);
    elsif prec = 1 then
        ret = tmp::timestamp(1);
    elsif prec = 2 then
        ret = tmp::timestamp(2);
    elsif prec = 3 then
        ret = tmp::timestamp(3);
    elsif prec = 4 then
        ret = tmp::timestamp(4);
    elsif prec = 5 then
        ret = tmp::timestamp(5);
    elsif prec = 6 then
        ret = tmp::timestamp(6);
    elsif prec < 0 then
        raise exception 'You have an error in your SQL syntax;';
    else
        raise exception 'Too-big precision % specified for ''now''. Maximum is 6.', prec;
    end if;

    return ret;
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.sysdate()
RETURNS timestamp
AS
$$
    SELECT pg_catalog.clock_timestamp()::timestamp(0)
$$
VOLATILE LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.sysdate(in prec int)
RETURNS timestamp
AS
$$
DECLARE
    tmp timestamp(6);
    ret timestamp(6);
BEGIN
    tmp = (select pg_catalog.clock_timestamp());
    if prec = 0 then
        ret = tmp::timestamp(0);
    elsif prec = 1 then
        ret = tmp::timestamp(1);
    elsif prec = 2 then
        ret = tmp::timestamp(2);
    elsif prec = 3 then
        ret = tmp::timestamp(3);
    elsif prec = 4 then
        ret = tmp::timestamp(4);
    elsif prec = 5 then
        ret = tmp::timestamp(5);
    elsif prec = 6 then
        ret = tmp::timestamp(6);
    elsif prec < 0 then
        raise exception 'You have an error in your SQL syntax;';
    else
        raise exception 'Too-big precision % specified for ''sysdate''. Maximum is 6.', prec;
    end if;

    return ret;
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.curdate()
RETURNS date
AS
$$
    SELECT CURRENT_DATE
$$
VOLATILE LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.curdate_add(integer)
RETURNS integer
AS
$$
DECLARE
    tmp text;
BEGIN
    tmp = (select current_date);
    tmp = pg_catalog.replace(tmp, '-', '');
    tmp = pg_catalog.replace(tmp, '-', '');
    return (tmp::integer + $1);
END
$$
language 'plpgsql';

-- 这里的操作符还可以是 / * 等等，操作数也可以是浮点数
-- 考虑到业务价值极小，暂时不实现
CREATE OR REPLACE FUNCTION mysql.curdate_sub(integer)
RETURNS integer
AS
$$
DECLARE
    tmp text;
BEGIN
    tmp = (select current_date);
    tmp = pg_catalog.replace(tmp, '-', '');
    tmp = pg_catalog.replace(tmp, '-', '');
    return (tmp::integer - $1);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.curtime()
RETURNS time
AS
$$
   SELECT CURRENT_TIME(0);
$$
VOLATILE LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql._date_padding(text)
RETURNS text
AS
$$
DECLARE
    ori_str text := $1;
    ori_len int := char_length($1);
    rt_str text;
BEGIN
    if ori_len = 3 then
        rt_str := concat('000', ori_str);
    elsif ori_len = 4 then
        rt_str := concat('00', ori_str);
    elsif ori_len = 5 then
        rt_str := concat('0', ori_str);
    elsif ori_len = 7 then
        if substring(ori_str, 1, 1) = '0' then
            rt_str := substring(ori_str, 2);
        else
            rt_str := ori_str;
        end if;
    elsif ori_len = 6 or ori_len = 8 then
        rt_str := ori_str;
    else
        rt_str := NULL;
    end if;

    return rt_str;
END
$$
VOLATILE STRICT
LANGUAGE 'plpgsql';

---- 存在时区问题：Mysql从'1970-01-01 00:00:00' UTC开始计算
---- Mysql还支持输入数字(YYMMDD, YYMMDDhhmmss, YYYYMMDD, or YYYYMMDDhhmmss类型)
-- CREATE OR REPLACE FUNCTION mysql.unix_timestamp(text)
-- RETURNS decimal
-- AS
-- $$
-- DECLARE
--     fin_str text;
--     rt decimal;
-- BEGIN
--     fin_str := mysql._convert_format_to_halo_for_string_datetime($1);
--     rt := extract(epoch from fin_str::timestamp(6))-28800;

--     RETURN rt;
-- END
-- $$
-- VOLATILE LANGUAGE 'plpgsql';
CREATE OR REPLACE FUNCTION mysql.unix_timestamp()
RETURNS bigint AS $$
    SELECT (EXTRACT(EPOCH FROM LOCALTIMESTAMP::timestamptz at time zone 'UTC'))::bigint
$$ VOLATILE LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.unix_timestamp(timestamp)
RETURNS decimal AS $$
  SELECT EXTRACT(EPOCH FROM $1)-28800
$$ VOLATILE LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.from_unixtime(float)
RETURNS timestamp AS $$
  SELECT pg_catalog.to_timestamp($1)::timestamp(6)
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.from_unixtime(float, text)
RETURNS text AS $$
  SELECT date_format(from_unixtime($1), $2)
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.makedate(integer, integer)
RETURNS date
AS
$$
    select
        CASE WHEN $2 > 0 THEN
            --(($1 operator(pg_catalog.||) '-01-01')::date + ($2 - 1) * '1 day'::pg_catalog.interval)::date
            (pg_catalog.concat($1, '-01-01')::date + ($2 - 1) * '1 day'::pg_catalog.interval)::date
        ELSE
            NULL
        END
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.convert_tz(timestamp, text, text)
RETURNS timestamp
AS
$$
    SELECT
        CASE WHEN POSITION(':' IN $3) = 0 THEN
            --($1 operator(pg_catalog.||) ' ' operator(pg_catalog.||) $2)::timestamp(6) with time zone AT TIME ZONE $3
            pg_catalog.concat($1, ' ', $2)::timestamp(6) with time zone AT TIME ZONE $3
        ELSE
            --($1 operator(pg_catalog.||) ' ' operator(pg_catalog.||) $2)::timestamp(6) with time zone AT TIME ZONE $3::pg_catalog.interval
            pg_catalog.concat($1, ' ', $2)::timestamp(6) with time zone AT TIME ZONE $3::pg_catalog.interval
        END
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.convert_tz(text, text, text)
RETURNS timestamp
AS
$$
BEGIN
    return mysql.convert_tz($1::timestamp, $2, $3);
EXCEPTION
    WHEN others THEN
        return null;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.adddate(timestamp, pg_catalog.interval)
RETURNS timestamp
AS
$$
    SELECT ($1 + $2)
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.adddate(timestamp, integer)
RETURNS timestamp
AS
$$
    SELECT $1 + ('1 day'::pg_catalog.interval * $2)
$$
IMMUTABLE STRICT LANGUAGE SQL;

-- adddate('2023-06-09'::date, interval 1 second)返回结果应为timestamp
CREATE OR REPLACE FUNCTION mysql.adddate(date, pg_catalog.interval)
RETURNS date
AS
$$
    SELECT ($1 + $2)
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.adddate(date, integer)
RETURNS date
AS
$$
    SELECT $1 + ('1 day'::pg_catalog.interval * $2)
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.adddate(text, pg_catalog.interval)
RETURNS timestamp
AS
$$
    SELECT $1::timestamp(6) + $2
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.adddate(text, integer)
RETURNS timestamp
AS
$$
    SELECT $1::timestamp(6) + ('1 day'::pg_catalog.interval * $2)
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.adddate(numeric, pg_catalog.interval)
RETURNS timestamp
AS
$$
    SELECT mysql._convert_format_to_halo_for_number_datetime($1::text)::timestamp(6) + $2
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.adddate(numeric, integer)
RETURNS timestamp
AS
$$
    SELECT mysql._convert_format_to_halo_for_number_datetime($1::text)::timestamp(6) + ('1 day'::pg_catalog.interval * $2)
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.date_add(timestamp, pg_catalog.interval)
RETURNS timestamp
AS
$$
    SELECT $1 + $2
$$
IMMUTABLE STRICT LANGUAGE SQL;

-- date_add('2023-06-09'::date, interval 1 second)返回结果应为timestamp
CREATE OR REPLACE FUNCTION mysql.date_add(date, pg_catalog.interval)
RETURNS date
AS
$$
    SELECT $1 + $2
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.date_add(text, pg_catalog.interval)
RETURNS timestamp
AS
$$
    select $1::timestamp(6) + $2
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.date_add(numeric, pg_catalog.interval)
RETURNS timestamp
AS
$$
    SELECT mysql._convert_format_to_halo_for_number_datetime($1::text)::timestamp(6) + $2
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.date_sub(timestamp, pg_catalog.interval)
RETURNS timestamp AS $$
  SELECT $1 - $2
$$ IMMUTABLE STRICT LANGUAGE SQL;

-- date_sub('2023-06-09'::date, interval 1 second)返回结果应为timestamp
CREATE OR REPLACE FUNCTION mysql.date_sub(date, pg_catalog.interval)
RETURNS date AS $$
  SELECT $1 - $2
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.date_sub(text, pg_catalog.interval)
RETURNS timestamp
AS $$
    SELECT $1::timestamp(6) - $2
$$ IMMUTABLE STRICT
LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.date_sub(numeric, pg_catalog.interval)
RETURNS timestamp AS $$
  SELECT mysql._convert_format_to_halo_for_number_datetime($1::text)::timestamp(6) - $2
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.subdate(timestamp, pg_catalog.interval)
RETURNS timestamp
AS
$$
    SELECT $1 - $2
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.subdate(date, pg_catalog.interval)
RETURNS timestamp
AS
$$
    SELECT $1 - $2
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.subdate(text, pg_catalog.interval)
RETURNS timestamp
AS
$$
    SELECT $1::timestamp(6) - $2
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.subdate(numeric, pg_catalog.interval)
RETURNS timestamp
AS
$$
    SELECT mysql._convert_format_to_halo_for_number_datetime($1::text)::timestamp(6) - $2
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.subdate(timestamp, integer)
RETURNS timestamp
AS
$$
    SELECT $1 - ('1 day'::pg_catalog.interval * $2)
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.subdate(date, integer)
RETURNS date
AS
$$
    SELECT $1 - ('1 day'::pg_catalog.interval * $2)
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.subdate(text, integer)
RETURNS timestamp
AS
$$
    SELECT $1::timestamp(6) - ('1 day'::pg_catalog.interval * $2)
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.subdate(numeric, integer)
RETURNS timestamp
AS
$$
    SELECT mysql._convert_format_to_halo_for_number_datetime($1::text)::timestamp(6) - ('1 day'::pg_catalog.interval * $2)
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.datediff(date, date)
RETURNS integer AS $$
    SELECT $1 - $2
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.datediff(timestamp, timestamp)
RETURNS integer AS $$
    SELECT pg_catalog.DATE($1) - pg_catalog.DATE($2)
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.datediff(text, text)
RETURNS integer AS $$
    SELECT $1::date - $2::date
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.datediff(numeric, numeric)
RETURNS integer AS $$
    SELECT mysql._convert_format_to_halo_for_number_datetime($1::text)::date - mysql._convert_format_to_halo_for_number_datetime($2::text)::date
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.convert_to_time_format(text)
RETURNS pg_catalog.interval
AS
$$
DECLARE
    tmp text;
    len int;
    colon_index int;
    pot_index int;
    c char;
    i int;
BEGIN
    tmp = $1;
    len = pg_catalog.length(tmp);
    colon_index = position(':' in tmp);
    pot_index = position('.' in tmp);

    if 0 < colon_index then
        return $1::pg_catalog.interval;
    else
        if pot_index = 0 then
            i = len;
        else
            i = pot_index - 1;
        end if;

        if 2 < i then
            c = pg_catalog.substring(tmp, (i - 1), 1);
            if c <= '5' then
                tmp = (select pg_catalog.overlay(tmp, ':', (i - 1), 0));
                i = i - 2;
            else
                return null;
            end if;
        elsif i = 2 then
            c = pg_catalog.substring(tmp, 1, 1);
            if c <= '5' then
                return $1::pg_catalog.interval;
            else
                return null;
            end if;
        else
            return $1::pg_catalog.interval;
        end if;

        if 2 < i then
            c = pg_catalog.substring(tmp, (i - 1), 1);
            if c <= '5' then
                tmp = (select pg_catalog.overlay(tmp, ':', (i - 1), 0));
                return tmp::pg_catalog.interval;
            else
                return null;
            end if;
        elsif 2 = i then
            c = pg_catalog.substring(tmp, 1, 1);
            if c <= '5' then
                --tmp = '00:' operator(pg_catalog.||) tmp;
                tmp = pg_catalog.concat('00:', tmp);
                return tmp::pg_catalog.interval;
            else
                return null;
            end if;
        else
            --tmp = '00:0' operator(pg_catalog.||) tmp;
            tmp = pg_catalog.concat('00:0', tmp);
            return tmp::pg_catalog.interval;
        end if;
    end if;
EXCEPTION
    WHEN others THEN
        return null;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.subtime(timestamp, text)
RETURNS timestamp
AS '$libdir/pg_mysql', 'mys_subtime_timestamp_text'
IMMUTABLE STRICT LANGUAGE C;

CREATE OR REPLACE FUNCTION mysql.subtime(time, text)
RETURNS time
AS
$$
    --SELECT $1 - mysql.convert_to_time_format($2)::pg_catalog.interval
    select mysql.subtime($1::text, $2)::time(6)
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.year(timestamp)
RETURNS integer
AS $$
    SELECT EXTRACT(YEAR FROM DATE($1))::integer
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.year(text)
RETURNS integer
AS $$
    SELECT EXTRACT(YEAR FROM $1::timestamp)::integer
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.year(numeric)
RETURNS integer
AS $$
    SELECT EXTRACT(YEAR FROM DATE(mysql._convert_format_to_halo_for_number_datetime($1::text)::timestamp))::integer
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.month(timestamp)
RETURNS integer AS $$
  SELECT EXTRACT(MONTH FROM DATE($1))::integer
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.month(text)
RETURNS integer
AS $$
    SELECT EXTRACT(MONTH FROM $1::timestamp)::integer
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.month(numeric)
RETURNS integer
AS $$
    SELECT EXTRACT(MONTH FROM DATE(mysql._convert_format_to_halo_for_number_datetime($1::text)::timestamp))::integer
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.monthname(timestamp)
RETURNS text AS $$
  SELECT pg_catalog.to_char($1, 'FMMonth')
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.monthname(text)
RETURNS text
AS $$
    SELECT pg_catalog.to_char($1::timestamp(6), 'FMMonth')
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.monthname(numeric)
RETURNS text
AS $$
    SELECT pg_catalog.to_char(mysql._convert_format_to_halo_for_number_datetime($1::text)::timestamp(6), 'FMMonth')
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.day(timestamp)
RETURNS integer AS $$
  SELECT EXTRACT(DAY FROM DATE($1))::integer
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.day(text)
RETURNS integer
AS $$
    SELECT EXTRACT(DAY FROM $1::timestamp)::integer
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.day(numeric)
RETURNS integer
AS $$
    SELECT EXTRACT(DAY FROM DATE(mysql._convert_format_to_halo_for_number_datetime($1::text)::timestamp))::integer
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.dayname(timestamp)
RETURNS text AS $$
  SELECT pg_catalog.to_char($1, 'FMDay')
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.dayname(text)
RETURNS text
AS $$
    SELECT pg_catalog.to_char($1::timestamp(6), 'FMDay')
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.dayname(numeric)
RETURNS text
AS $$
    SELECT pg_catalog.to_char(mysql._convert_format_to_halo_for_number_datetime($1::text)::timestamp(6), 'FMDay')
$$ IMMUTABLE STRICT LANGUAGE SQL;

---- DAYOFMONTH()
CREATE OR REPLACE FUNCTION mysql.dayofmonth(timestamp)
RETURNS integer AS $$
  SELECT EXTRACT(DAY FROM DATE($1))::integer
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.dayofmonth(text)
RETURNS integer AS $$
  SELECT EXTRACT(DAY FROM $1::timestamp)::integer
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.dayofmonth(numeric)
RETURNS integer AS $$
  SELECT EXTRACT(DAY FROM DATE(mysql._convert_format_to_halo_for_number_datetime($1::text)::timestamp))::integer
$$ IMMUTABLE STRICT LANGUAGE SQL;

---- DAYOFWEEK()
CREATE OR REPLACE FUNCTION mysql.dayofweek(timestamp)
RETURNS integer AS $$
  SELECT EXTRACT(DOW FROM DATE($1))::integer + 1
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.dayofweek(text)
RETURNS integer AS $$
  SELECT EXTRACT(DOW FROM $1::timestamp)::integer + 1
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.dayofweek(numeric)
RETURNS integer AS $$
  SELECT EXTRACT(DOW FROM DATE(mysql._convert_format_to_halo_for_number_datetime($1::text)::timestamp))::integer + 1
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.dayofyear(timestamp)
RETURNS integer AS $$
  SELECT EXTRACT(DOY FROM DATE($1))::integer
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.dayofyear(text)
RETURNS integer AS $$
  SELECT EXTRACT(DOY FROM $1::timestamp)::integer
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.dayofyear(numeric)
RETURNS integer AS $$
  SELECT EXTRACT(DOY FROM DATE(mysql._convert_format_to_halo_for_number_datetime($1::text)::timestamp))::integer
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.last_day(date)
RETURNS date
AS
$$
    SELECT CASE WHEN EXTRACT(MONTH FROM $1) = 12 THEN
                --(((extract(year from $1) + 1) operator(pg_catalog.||) '-01-01')::date - '1 day'::pg_catalog.interval)::date
                (pg_catalog.concat((extract(year from $1) + 1), '-01-01')::date - '1 day'::pg_catalog.interval)::date
           ELSE
                --((extract(year from $1) operator(pg_catalog.||) '-' operator(pg_catalog.||) (extract(month from $1) + 1) operator(pg_catalog.||) '-01')::date - '1 day'::pg_catalog.interval)::date
                (pg_catalog.concat(extract(year from $1), '-', (extract(month from $1) + 1), '-01')::date - '1 day'::pg_catalog.interval)::date
           END
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.last_day(timestamp)
RETURNS date
AS
$$
DECLARE
    dt date;
BEGIN
    dt = $1::date;
    return mysql.last_day(dt);
EXCEPTION
    WHEN others THEN
        return null;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.last_day(timestamptz)
RETURNS date
AS
$$
DECLARE
    dt date;
BEGIN
    dt = $1::date;
    return mysql.last_day(dt);
EXCEPTION
    WHEN others THEN
        return null;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.last_day(text)
RETURNS date
AS
$$
DECLARE
    dt date;
BEGIN
    dt = $1::date;
    return mysql.last_day(dt);
EXCEPTION
    WHEN others THEN
        return null;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql._week_mode(mode integer)
RETURNS integer AS $$
  DECLARE
    _WEEK_MONDAY_FIRST  CONSTANT integer := 1;
    _WEEK_FIRST_WEEKDAY CONSTANT integer := 4;
    week_format integer := mode & 7;
  BEGIN
    IF (week_format & _WEEK_MONDAY_FIRST) = 0 THEN
      week_format := week_format # _WEEK_FIRST_WEEKDAY;
    END IF;

    RETURN week_format;
  END;
$$ IMMUTABLE STRICT LANGUAGE PLPGSQL;

CREATE OR REPLACE FUNCTION mysql._calc_weekday(qdate date, sundayfirst pg_catalog.bool)
RETURNS integer AS $$
  BEGIN
    RETURN (EXTRACT(DOW FROM qdate)::integer + CASE WHEN sundayfirst THEN 0 ELSE 6 END) % 7;
  END;
$$ IMMUTABLE STRICT LANGUAGE PLPGSQL;

CREATE OR REPLACE FUNCTION mysql._calc_days_in_year(integer)
RETURNS integer AS $$
  BEGIN
    IF ($1 & 3) = 0 AND (($1 % 100) <> 0 OR ($1 % 400) = 0 AND $1 <> 0) THEN
      RETURN 366;
    ELSE
      RETURN 365;
    END IF;
  END;
$$ IMMUTABLE STRICT LANGUAGE PLPGSQL;

CREATE OR REPLACE FUNCTION mysql._calc_week(qdate date, behavior integer)
RETURNS integer[] AS $$
  DECLARE
    _WEEK_MONDAY_FIRST  CONSTANT integer := 1;
    _WEEK_YEAR          CONSTANT integer := 2;
    _WEEK_FIRST_WEEKDAY CONSTANT integer := 4;
    qyear         integer := EXTRACT(YEAR FROM qdate);
    qmonth        integer := EXTRACT(MONTH FROM qdate);
    qday          integer := EXTRACT(DAY FROM qdate);
    daynr         integer := EXTRACT(DOY FROM qdate);
    yday1         date    := pg_catalog.date_trunc('year', qdate);
    first_daynr   integer := 1;
    monday_first  pg_catalog.bool := (behavior & _WEEK_MONDAY_FIRST) <> 0;
    week_year     pg_catalog.bool := (behavior & _WEEK_YEAR) <> 0;
    first_weekday pg_catalog.bool := (behavior & _WEEK_FIRST_WEEKDAY) <> 0;
    weekday       integer := _calc_weekday(yday1, NOT monday_first);
    days          integer;
  BEGIN
    IF qmonth = 1 AND qday <= 7 - weekday THEN
      IF (NOT week_year) AND ((first_weekday AND weekday <> 0) OR (NOT first_weekday AND weekday >= 4)) THEN
        RETURN array[0, qyear];
      END IF;

      week_year := true;
      qyear := qyear - 1;
      days := _calc_days_in_year(qyear);
      first_daynr := first_daynr - days;
      weekday := (weekday + 53 * 7 - days) % 7;
    END IF;

    IF (first_weekday AND weekday <> 0) OR (NOT first_weekday AND weekday >= 4) THEN
      days := daynr - (first_daynr + (7 - weekday));
    ELSE
      days := daynr - (first_daynr - weekday);
    END IF;

    IF week_year AND days >= 52 * 7 THEN
      weekday := (weekday + _calc_days_in_year(qyear)) % 7;
      IF (NOT first_weekday AND weekday < 4) OR (first_weekday AND weekday = 0) THEN
	qyear := qyear + 1;
        RETURN array[1, qyear];
      END IF;
    END IF;

    RETURN array[days / 7 + 1, qyear];
  END;
$$ IMMUTABLE STRICT LANGUAGE PLPGSQL;

CREATE OR REPLACE FUNCTION mysql.week(timestamp, integer)
RETURNS integer AS $$
  SELECT (_calc_week(DATE($1), _week_mode($2)))[1];
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.week(timestamp)
RETURNS integer AS $$
  SELECT week($1, 0);
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.week(text, integer)
RETURNS integer AS $$
  SELECT (_calc_week($1::date, _week_mode($2)))[1];
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.week(text)
RETURNS integer AS $$
  SELECT mysql.week($1, 0);
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.week(numeric, integer)
RETURNS integer AS $$
  SELECT (_calc_week(DATE(mysql._convert_format_to_halo_for_number_datetime($1::text)::timestamp), _week_mode($2)))[1];
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.week(numeric)
RETURNS integer AS $$
  SELECT mysql.week($1, 0);
$$ IMMUTABLE STRICT LANGUAGE SQL;

---- WEEKOFYEAR()
CREATE OR REPLACE FUNCTION mysql.weekofyear(timestamp)
RETURNS integer AS $$
  SELECT week($1, 3);
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.weekofyear(text)
RETURNS integer AS $$
  SELECT week($1, 3);
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.weekofyear(numeric)
RETURNS integer AS $$
  SELECT week($1, 3);
$$ IMMUTABLE STRICT LANGUAGE SQL;

---- YEARWEEK()
CREATE OR REPLACE FUNCTION mysql.yearweek(qdate timestamp, mode integer)
RETURNS integer AS $$
  DECLARE
    _WEEK_YEAR CONSTANT integer := 2;
    a integer[] := _calc_week(DATE(qdate), _week_mode(mode | _WEEK_YEAR));
    week integer := a[1];
    _year integer := a[2];
  BEGIN
    RETURN week + _year * 100;
  END;
$$ IMMUTABLE STRICT LANGUAGE PLPGSQL;

CREATE OR REPLACE FUNCTION mysql.yearweek(timestamp)
RETURNS integer AS $$
  SELECT yearweek($1, 0);
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.yearweek(qdate text, mode integer)
RETURNS integer AS $$
  DECLARE
    _WEEK_YEAR CONSTANT integer := 2;
    a integer[] := _calc_week(qdate::date, _week_mode(mode | _WEEK_YEAR));
    week integer := a[1];
    year integer := a[2];
  BEGIN
    RETURN week + year * 100;
  END;
$$ IMMUTABLE STRICT LANGUAGE PLPGSQL;

CREATE OR REPLACE FUNCTION mysql.yearweek(text)
RETURNS integer AS $$
  SELECT yearweek($1, 0);
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.yearweek(qdate numeric, mode integer)
RETURNS integer AS $$
  DECLARE
    _WEEK_YEAR CONSTANT integer := 2;
    a integer[] := _calc_week(DATE(mysql._convert_format_to_halo_for_number_datetime(qdate::text)::timestamp), _week_mode(mode | _WEEK_YEAR));
    week integer := a[1];
    year integer := a[2];
  BEGIN
    RETURN week + year * 100;
  END;
$$ IMMUTABLE STRICT LANGUAGE PLPGSQL;

CREATE OR REPLACE FUNCTION mysql.yearweek(numeric)
RETURNS integer AS $$
  SELECT yearweek($1, 0);
$$ IMMUTABLE STRICT LANGUAGE SQL;

--
---- WEEKDAY()
CREATE OR REPLACE FUNCTION mysql.weekday(timestamp)
RETURNS integer AS $$
  SELECT CASE
    WHEN EXTRACT(DOW FROM $1)::integer = 0 THEN
      6
    ELSE
      EXTRACT(DOW FROM $1)::integer - 1
    END
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.weekday(text)
RETURNS integer AS $$
  SELECT CASE
    WHEN EXTRACT(DOW FROM $1::date)::integer = 0 THEN
      6
    ELSE
      EXTRACT(DOW FROM $1::date)::integer - 1
    END
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.weekday(numeric)
RETURNS integer AS $$
    SELECT CASE
    WHEN EXTRACT(DOW FROM DATE(mysql._convert_format_to_halo_for_number_datetime($1::text)::timestamp))::integer = 0 THEN
      6
    ELSE
      EXTRACT(DOW FROM DATE(mysql._convert_format_to_halo_for_number_datetime($1::text)::timestamp))::integer - 1
    END
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.hour(time)
RETURNS integer
AS
$$
    select (extract(hour from $1))::integer
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.hour(timestamp)
RETURNS integer
AS
$$
    select (extract(hour from $1))::integer
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.hour(text)
RETURNS integer
AS
$$
    select (extract(hour from $1::time))::integer
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.minute(time)
RETURNS integer
AS
$$
    select (extract(minute from $1))::integer
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.minute(timestamp)
RETURNS integer
AS
$$
    select (extract(minute from $1))::integer
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.minute(text)
RETURNS integer
AS
$$
    select (extract(minute from $1::time))::integer
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.second(time)
RETURNS integer
AS
$$
    select (extract(second from $1))::integer
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.second(timestamp)
RETURNS integer
AS
$$
    select (extract(second from $1))::integer
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.second(text)
RETURNS integer
AS
$$
    select (extract(second from $1::time))::integer
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.microsecond(time)
RETURNS integer
AS
$$
    select extract(microsecond from $1)::integer
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.microsecond(timestamp)
RETURNS integer
AS
$$
    select extract(microsecond from $1)::integer
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.microsecond(text)
RETURNS integer
AS
$$
    select extract(microsecond from $1::time(6))::integer;
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.quarter(date)
RETURNS integer
AS
$$
    select (extract(quarter from $1))::integer
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.quarter(timestamp)
RETURNS integer
AS
$$
    select (extract(quarter from $1))::integer
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.quarter(text)
RETURNS integer
AS
$$
    select (extract(quarter from $1::timestamp))::integer
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.time_to_sec(timestamp)
RETURNS bigint AS $$
  SELECT EXTRACT(epoch FROM pg_catalog.time($1))::bigint
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.time_to_sec(time)
RETURNS bigint AS $$
  SELECT EXTRACT(epoch FROM pg_catalog.time($1))::bigint
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.time_to_sec(text)
RETURNS bigint AS $$
  SELECT EXTRACT(epoch FROM pg_catalog.time($1))::bigint
$$ IMMUTABLE STRICT LANGUAGE SQL;

---- SEC_TO_TIME()
CREATE OR REPLACE FUNCTION mysql.sec_to_time(bigint)
RETURNS time AS $$
  SELECT $1 * '1 second'::pg_catalog.interval
$$ IMMUTABLE STRICT LANGUAGE SQL;

-- '0000-01-01'不在halo的date类型范围内
-- XXX: Haven't done integer variant
CREATE OR REPLACE FUNCTION mysql.to_days(date)
RETURNS integer
AS
$$
    SELECT ($1 - '2000-01-01'::date) + 730485
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.from_days(integer)
RETURNS date
AS
$$
    SELECT ('2000-01-01'::date + ($1 - 730485) * '1 day'::pg_catalog.interval)::date
$$
IMMUTABLE STRICT LANGUAGE SQL;

create or replace function mysql."extract"(text, timestamp)
returns numeric
language c
IMMUTABLE PARALLEL SAFE STRICT
AS '$libdir/pg_mysql', $function$mys_extract_timestamp$function$;

create or replace function mysql."extract"(text, time)
returns numeric
language c
IMMUTABLE PARALLEL SAFE STRICT
AS '$libdir/pg_mysql', $function$mys_extract_time$function$;

-- 处理字符串格式的datetime (字符串中为一连串数字，且不包含微妙)
CREATE OR REPLACE FUNCTION mysql._process_for_string_number_datetime(text)
returns text
as
$$
DECLARE
    ori_str text := $1;
    ori_len int := char_length($1);
    fin_str text;
begin
    if ori_len < 6 then
        fin_str = NULL;
    elsif ori_len = 8 or ori_len = 6 then
        fin_str := concat(ori_str, ' 000000');
    elsif ori_len >= 14 then
        fin_str := concat(substring(ori_str, 1, 8), ' ', substring(ori_str, 9, 6));
    elsif ori_len = 7 then
        fin_str := concat(substring(ori_str, 1, 6), ' 0', substring(ori_str, 7, 1), '0000');
    elsif ori_len = 9 then
        fin_str := concat(substring(ori_str, 1, 6), ' ', substring(ori_str, 7, 2), '0', substring(ori_str, 9, 1), '00');
    elsif ori_len = 10 then
        fin_str := concat(substring(ori_str, 1, 6), ' ', substring(ori_str, 7, 4), '00');
    elsif ori_len = 11 then
        fin_str := concat(substring(ori_str, 1, 6), ' ', substring(ori_str, 7, 4), '0', substring(ori_str, 11, 1));
    elsif ori_len = 12 or ori_len = 13 then
        fin_str := concat(substring(ori_str, 1, 6), ' ', substring(ori_str, 7, 6));
    end if;

    return fin_str;
end
$$
VOLATILE STRICT
LANGUAGE 'plpgsql';

-- 传入的参数应该是用引号引用的全数字格式的date或datetime('20221010134520.123456', ...)
CREATE OR REPLACE FUNCTION mysql._convert_format_to_halo_for_string_number_datetime(text)
RETURNS text
AS
$$
DECLARE
    ori_str text := $1;
    ori_len int;
    ori_len_before_point int;
    fin_str text;
    fin_len int;
    single_point_index int;
BEGIN
    ori_len := char_length(ori_str);
    single_point_index := position('.' in ori_str);

    if single_point_index = 0 then
        fin_str = mysql._process_for_string_number_datetime(ori_str);
    else
        -- TODO:
        -- '240111110101091.132'  ->  '2401-11-11 01:01:09.000000'
        -- '24011111010109.1.132' ->  '2401-11-11 01:01:09.100000'
        -- '24011111.010109.1132' ->  '2401-11-11 01:01:09.113200'
        ori_len_before_point := single_point_index - 1;
        fin_str := mysql._process_for_string_number_datetime(substring(ori_str, 1, ori_len_before_point));
        if fin_str is not NULL then
            if single_point_index != ori_len then
                -- '20221010134520.123456', '.'的后面还跟有微妙
                fin_str := concat(fin_str, substring(ori_str, single_point_index));
            end if;
        end if;
    end if;

    RETURN fin_str;
END
$$
VOLATILE LANGUAGE 'plpgsql';

-- 传入的参数应该是用引号引用的date或datetime格式('2022-10-10 13:45:20.123456', ...)
CREATE OR REPLACE FUNCTION mysql._convert_format_to_halo_for_string_string_datetime(text)
RETURNS text
AS
$$
DECLARE
    ori_str text := $1;
    ori_len int;
    fin_str text;
    single_point_index int;
BEGIN
    ori_len := char_length(ori_str);
    single_point_index := position('.' in ori_str);

    if single_point_index = ori_len then
        fin_str := substring(ori_str, 1, single_point_index - 1);
    else
        fin_str := ori_str;
    end if;

    RETURN fin_str;
END
$$
VOLATILE LANGUAGE 'plpgsql';

-- 传入的参数应该是引号引用的date或datetime格式，也有可能是引号引用的全数字('2022-10-10 13:45:20.123456', '20221010134520.123456', ...)
CREATE OR REPLACE FUNCTION mysql._convert_format_to_halo_for_string_datetime(text)
RETURNS text
AS
$$
DECLARE
    ori_str text := $1;
    ori_len int;
    fin_str text;
BEGIN
    ori_len := char_length(ori_str);

    if position('-' in ori_str) = 0 and position('/' in ori_str) = 0 and position(':' in ori_str) = 0 and position('..' in ori_str) = 0 then
        fin_str := mysql._convert_format_to_halo_for_string_number_datetime(ori_str);
    else
        fin_str := mysql._convert_format_to_halo_for_string_string_datetime(ori_str);
    end if;

    RETURN fin_str;
END
$$
VOLATILE STRICT
LANGUAGE 'plpgsql';

-- 处理输入为数字且不包含微妙的datetime (用户输入的数据未使用引号引用)
CREATE OR REPLACE FUNCTION mysql._process_for_number_datetime(text)
returns text
as
$$
DECLARE
    ori_str text := $1;
    ori_len int := char_length($1);
    fin_str text;
    tm_date text;
    tm_time text;
begin
    if ori_len <= 8 then
        -- 不存在time
        fin_str := mysql._date_padding(ori_str);
    else
        -- 存在time
        tm_date := mysql._date_padding(substring(ori_str, 1, ori_len - 6));
        if tm_date is not null then
            tm_time := substring(ori_str, ori_len - 6 + 1);
            fin_str := concat(tm_date, tm_time);
        else
            fin_str := NULL;
        end if;
    end if;

    return fin_str;
end
$$
VOLATILE STRICT
LANGUAGE 'plpgsql';

-- 传入的参数应该是全数字转换成的text('20221010134520.123456', ...)
CREATE OR REPLACE FUNCTION mysql._convert_format_to_halo_for_number_datetime(text)
RETURNS text
AS
$$
DECLARE
    ori_str text := $1;
    ori_len int;
    ori_len_before_point int;
    fin_str text;
    fin_len int;
    single_point_index int;
BEGIN
    ori_len := char_length(ori_str);
    single_point_index := position('.' in ori_str);

    if single_point_index = 0 then
        fin_str := mysql._process_for_number_datetime(ori_str);
    else
        ori_len_before_point := single_point_index - 1;
        fin_str := mysql._process_for_number_datetime(substring(ori_str, 1, ori_len_before_point));
        fin_len := char_length(fin_str);

        if fin_str is not null and (fin_len = 12 or fin_len = 14) then
            if single_point_index != ori_len then
                -- 补上微妙
                fin_str := concat(fin_str, substring(ori_str, single_point_index));
            end if;
        end if;
    end if;

    RETURN fin_str;
END
$$
VOLATILE STRICT
LANGUAGE 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.numeric_timestamp(numeric)
RETURNS timestamp
AS
$$
DECLARE
    ori_str text := $1::text;
    ori_len int;
    ori_len_before_point int;
    fin_str text;
    fin_len int;
    single_point_index int;
BEGIN
    ori_len := char_length(ori_str);
    single_point_index := position('.' in ori_str);

    if single_point_index = 0 then
        fin_str := mysql._process_for_number_datetime(ori_str);
    else
        ori_len_before_point := single_point_index - 1;
        fin_str := mysql._process_for_number_datetime(substring(ori_str, 1, ori_len_before_point));
        fin_len := char_length(fin_str);

        if fin_str is not null and (fin_len = 12 or fin_len = 14) then
            if single_point_index != ori_len then
                -- 补上微妙
                fin_str := concat(fin_str, substring(ori_str, single_point_index));
            end if;
        end if;
    end if;

    RETURN fin_str;
END
$$
VOLATILE STRICT
LANGUAGE 'plpgsql';

----CREATE OR REPLACE FUNCTION mysql.booleaneqbigint(pg_catalog.bool, bigint)
----RETURNS pg_catalog.bool
----AS
----$$
----BEGIN
----    if ($1 is null) or ($2 is null) then
----        return null;
----    end if;
----
----    if $1 then
----        if $2 = 1 then
----            return true;
----        else
----            return false;
----        end if;
----    else
----        if $2 = 0 then
----            return true;
----        else
----            return false;
----        end if;
----    end if;
----END
----$$
----language 'plpgsql';

-- TIME_FORMAT()
CREATE OR REPLACE FUNCTION mysql.time_format(time, text)
RETURNS text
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
    WHILE i <= len LOOP
        -- Look at current character
        c := substring($2 FROM i FOR 1);
        -- If it's a '%' and not the last character then process it as a placeholder
        IF c = '%' AND i != len THEN
            n := (substring($2 FROM (i + 1) FOR 1))::character;
            SELECT INTO res CASE
            WHEN n =# 'a' THEN '0'
            WHEN n =# 'b' THEN '0'
            WHEN n =# 'c' THEN '0'
            WHEN n =# 'D' THEN '0'
            WHEN n =# 'd' THEN '00'
            WHEN n =# 'e' THEN '0'
            WHEN n =# 'f' THEN pg_catalog.to_char($1, 'US')
            WHEN n =# 'H' THEN pg_catalog.to_char($1, 'HH24')
            WHEN n =# 'h' THEN pg_catalog.lpad((pg_catalog.to_char($1, 'HH12')::integer % 12)::text, 2, '0')
            WHEN n =# 'I' THEN pg_catalog.lpad((pg_catalog.to_char($1, 'HH12')::integer % 12)::text, 2, '0')
            WHEN n =# 'i' THEN pg_catalog.to_char($1, 'MI')
            WHEN n =# 'j' THEN '0'
            WHEN n =# 'k' THEN pg_catalog.to_char($1, 'FMHH24')
            WHEN n =# 'l' THEN (pg_catalog.to_char($1, 'FMHH12')::integer % 12)::text
            WHEN n =# 'M' THEN '0'
            WHEN n =# 'm' THEN '00'
            WHEN n =# 'p' THEN pg_catalog.to_char($1, 'AM')
            --WHEN n =# 'r' THEN pg_catalog.lpad((pg_catalog.to_char($1, 'HH12')::integer % 12)::text, 2, '0')
            --    operator(pg_catalog.||)
            --    pg_catalog.to_char($1, ':MI:SS ')
            --    operator(pg_catalog.||)
            --    CASE WHEN pg_catalog.to_char($1, 'FMHH24')::integer <= 11 THEN 'AM' ELSE 'PM' END
            WHEN n =# 'r' THEN pg_catalog.concat(
                pg_catalog.lpad((pg_catalog.to_char($1, 'HH12')::integer % 12)::text, 2, '0'),
                pg_catalog.to_char($1, ':MI:SS '),
                CASE WHEN pg_catalog.to_char($1, 'FMHH24')::integer <= 11 THEN 'AM' ELSE 'PM' END)
            WHEN n =# 'S' THEN pg_catalog.to_char($1, 'SS')
            WHEN n =# 's' THEN pg_catalog.to_char($1, 'SS')
            WHEN n =# 'T' THEN pg_catalog.to_char($1, 'HH24:MI:SS')
            WHEN n =# 'U' THEN '0'
            WHEN n =# 'u' THEN '0'
            WHEN n =# 'V' THEN '0'
            WHEN n =# 'v' THEN '0'
            WHEN n =# 'W' THEN '0'
            WHEN n =# 'w' THEN '0'
            WHEN n =# 'X' THEN '0'
            WHEN n =# 'x' THEN '0'
            WHEN n =# 'Y' THEN '0000'
            WHEN n =# 'y' THEN '00'
            WHEN n =# '%' THEN pg_catalog.to_char($1, '%')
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
            -- Otherwise just append the character to the string
            --temp = temp operator(pg_catalog.||) c;
            temp := pg_catalog.concat(temp, c);
            i := i + 1;
        END IF;
    END LOOP;
    RETURN temp;
END
$$
IMMUTABLE STRICT LANGUAGE PLPGSQL;
-- CREATE OR REPLACE FUNCTION mysql.time_format(timestamp, text)
-- RETURNS text AS $$
-- select mysql.time_format($1::time::pg_catalog.interval, $2)
-- $$ IMMUTABLE STRICT LANGUAGE SQL;
-- CREATE OR REPLACE FUNCTION mysql.time_format(text, text)
-- RETURNS text AS $$
-- select mysql.time_format($1::pg_catalog.interval, $2)
-- $$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.maketime(integer, integer, numeric)
RETURNS time
AS
$$
    --select ($1 operator(pg_catalog.||) ':' operator(pg_catalog.||) $2 operator(pg_catalog.||) ':' operator(pg_catalog.||) $3)::time(6)
    select pg_catalog.concat($1, ':', $2, ':', $3)::time(6)
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.datediff(numeric, text)
RETURNS integer AS $$
    SELECT mysql._convert_format_to_halo_for_number_datetime($1::text)::date - $2::date
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.datediff(text, numeric)
RETURNS integer AS $$
    SELECT $1::date - mysql._convert_format_to_halo_for_number_datetime($2::text)::date
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.quarter(numeric)
RETURNS integer
AS
$$
    select (extract(quarter from mysql._convert_format_to_halo_for_number_datetime($1::text)::date))::integer
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.timediff(text, text)
RETURNS text
LANGUAGE c
IMMUTABLE STRICT PARALLEL SAFE
AS '$libdir/pg_mysql', $function$mys_timediff_text$function$;

CREATE OR REPLACE FUNCTION mysql.timediff(time, time)
RETURNS text
AS $$
    SELECT mysql.timediff($1::text, $2::text)
$$ IMMUTABLE STRICT PARALLEL SAFE LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.timediff(timestamp, timestamp)
RETURNS text
AS '$libdir/pg_mysql', 'mys_timediff_timestamp'
IMMUTABLE STRICT PARALLEL SAFE LANGUAGE C;

-- '2023-06-13 12:43:56'不应该返回time
CREATE OR REPLACE FUNCTION mysql.addtime(timestamp, text)
RETURNS timestamp
AS '$libdir/pg_mysql', 'mys_addtime_timestamp_text'
IMMUTABLE STRICT LANGUAGE C;

CREATE OR REPLACE FUNCTION mysql.addtime(time, text)
RETURNS time
AS
$$
    SELECT mysql.addtime($1::text, $2)::time(6)
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.addtime(text, time)
RETURNS text
AS
$$
    select mysql.addtime($1, $2::text)
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.addtime(timestamp, time)
RETURNS timestamp
AS '$libdir/pg_mysql', 'mys_addtime_timestamp_time'
IMMUTABLE STRICT LANGUAGE C;

CREATE OR REPLACE FUNCTION mysql.addtime(time, time)
RETURNS time
AS
$$
    select mysql.addtime($1::text, $2::text)::time(6)
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.addtime(text, text)
RETURNS text
LANGUAGE c
IMMUTABLE STRICT
AS '$libdir/pg_mysql', $function$addtime$function$;

CREATE OR REPLACE FUNCTION mysql.subtime(text, time)
RETURNS text
AS
$$
    --SELECT $1 - mysql.convert_to_time_format($2)::pg_catalog.interval
    select mysql.subtime($1, $2::text)
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.subtime(timestamp, time)
RETURNS timestamp
AS '$libdir/pg_mysql', 'mys_subtime_timestamp_time'
IMMUTABLE STRICT LANGUAGE C;

CREATE OR REPLACE FUNCTION mysql.subtime(time, time)
RETURNS time
AS
$$
    --SELECT $1 - mysql.convert_to_time_format($2)::pg_catalog.interval
    select mysql.subtime($1::text, $2::text)::time(6)
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.subtime(text, text)
RETURNS text
LANGUAGE c
IMMUTABLE STRICT
AS '$libdir/pg_mysql', $function$subtime$function$;

CREATE OR REPLACE FUNCTION mysql.last_day(numeric)
RETURNS date
AS
$$
DECLARE
    dt date;
BEGIN
    dt = mysql._convert_format_to_halo_for_number_datetime($1::text)::date;
    return mysql.last_day(dt);
EXCEPTION
    WHEN others THEN
        return null;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.period_diff(integer, integer)
RETURNS integer
AS
$$
DECLARE
    arg1 text;
    arg2 text;
    baseyear integer;
    period1 text;
    period2 text;
    months1 integer;
    months2 integer;
BEGIN
    arg1 = $1::text;
    arg2 = $2::text;

    IF pg_catalog.length(arg1) < 4 THEN
        period1 := pg_catalog.lpad(arg1, 4, 0);
    ELSIF pg_catalog.length(arg1) = 5 THEN
        period1 := pg_catalog.lpad(arg1, 6, 0);
    ELSE
        period1 := arg1;
    END IF;

    IF pg_catalog.length(period1) = 4 THEN
        baseyear := SUBSTRING(period1 FROM 1 FOR 2);
        IF baseyear BETWEEN 70 AND 99 THEN
            baseyear := baseyear + 1900;
        ELSE
            baseyear := baseyear + 2000;
        END IF;
        months1 := baseyear * 12 + SUBSTRING(period1 FROM 3)::integer;
    ELSIF pg_catalog.length(period1) = 6 THEN
        months1 := SUBSTRING(period1 FROM 1 FOR 4)::integer * 12 + SUBSTRING(period1 FROM 5)::integer;
    ELSE
        RETURN NULL;
    END IF;

    IF pg_catalog.length(arg2) < 4 THEN
        period2 := pg_catalog.lpad(arg2, 4, 0);
    ELSIF pg_catalog.length(arg2) = 5 THEN
        period2 := pg_catalog.lpad(arg2, 6, 0);
    ELSE
        period2 := arg2;
    END IF;

    IF pg_catalog.length(period2) = 4 THEN
        baseyear := SUBSTRING(period2 FROM 1 FOR 2);
        IF baseyear BETWEEN 70 AND 99 THEN
            baseyear := baseyear + 1900;
        ELSE
            baseyear := baseyear + 2000;
        END IF;
        months2 := baseyear * 12 + SUBSTRING(period2 FROM 3)::integer;
    ELSIF pg_catalog.length(period2) = 6 THEN
        months2 := SUBSTRING(period2 FROM 1 FOR 4)::integer * 12 + SUBSTRING(period2 FROM 5)::integer;
    ELSE
        RETURN NULL;
    END IF;

    RETURN months1 - months2;
END
$$
IMMUTABLE STRICT LANGUAGE PLPGSQL;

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

CREATE OR REPLACE FUNCTION mysql.unix_timestamp(text)
RETURNS decimal
AS
$$
DECLARE
    fin_str text := $1;
    rt decimal;
BEGIN
    -- rt := extract(epoch from fin_str::timestamp(6))-28800;
    rt := extract(epoch from fin_str::timestamp(6)::timestamptz(6));

    RETURN rt;
END
$$
immutable LANGUAGE 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.unix_timestamp(numeric)
RETURNS decimal
AS
$$
DECLARE
    fin_str text;
    rt decimal;
BEGIN
    fin_str := mysql._convert_format_to_halo_for_number_datetime($1::text);
    -- rt := extract(epoch from fin_str::timestamp(6))-28800;
    rt := extract(epoch from fin_str::timestamp(6)::timestamptz(6));

    RETURN rt;
END
$$
immutable LANGUAGE 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.date(numeric)
RETURNS date
AS
$$
DECLARE
    fin_str text;
    rt date;
BEGIN
    fin_str := mysql._convert_format_to_halo_for_number_datetime($1::text);
    rt := (select fin_str::date);

    RETURN rt;
END
$$
immutable LANGUAGE 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.utc_date()
RETURNS date
AS
$$
    SELECT (CURRENT_TIMESTAMP::pg_catalog.timestamptz AT TIME ZONE 'UTC')::date
$$
STABLE LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.utc_time()
RETURNS time
AS
$$
    SELECT (CURRENT_TIMESTAMP::pg_catalog.timestamptz AT TIME ZONE 'UTC')::time(0)
$$
STABLE LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.utc_time(in prec int)
RETURNS time
AS
$$
DECLARE
    tmp time(6);
    ret time(6);
BEGIN
    tmp = (SELECT (CURRENT_TIMESTAMP(6)::pg_catalog.timestamptz AT TIME ZONE 'UTC')::time(6));
    if prec = 0 then
        ret = tmp::time(0);
    elsif prec = 1 then
        ret = tmp::time(1);
    elsif prec = 2 then
        ret = tmp::time(2);
    elsif prec = 3 then
        ret = tmp::time(3);
    elsif prec = 4 then
        ret = tmp::time(4);
    elsif prec = 5 then
        ret = tmp::time(5);
    elsif prec = 6 then
        ret = tmp::time(6);
    elsif prec < 0 then
        raise exception 'You have an error in your SQL syntax;';
    else
        raise exception 'Too-big precision % specified for ''utc_time''. Maximum is 6.', prec;
    end if;

    return ret;
END
$$
STABLE LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.utc_timestamp()
RETURNS timestamp
AS
$$
    SELECT (CURRENT_TIMESTAMP::pg_catalog.timestamptz AT TIME ZONE 'UTC')::timestamp(0)
$$
STABLE LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.utc_timestamp(in prec int)
RETURNS timestamp
AS
$$
DECLARE
    tmp timestamp(6);
    ret timestamp(6);
BEGIN
    tmp = (SELECT (CURRENT_TIMESTAMP(6)::pg_catalog.timestamptz AT TIME ZONE 'UTC')::timestamp(6));
    if prec = 0 then
        ret = tmp::timestamp(0);
    elsif prec = 1 then
        ret = tmp::timestamp(1);
    elsif prec = 2 then
        ret = tmp::timestamp(2);
    elsif prec = 3 then
        ret = tmp::timestamp(3);
    elsif prec = 4 then
        ret = tmp::timestamp(4);
    elsif prec = 5 then
        ret = tmp::timestamp(5);
    elsif prec = 6 then
        ret = tmp::timestamp(6);
    elsif prec < 0 then
        raise exception 'You have an error in your SQL syntax;';
    else
        raise exception 'Too-big precision % specified for ''utc_timestamp''. Maximum is 6.', prec;
    end if;

    return ret;
END
$$
STABLE LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.curtime(in prec int)
RETURNS time
AS
$$
DECLARE
    ret time(6);
BEGIN
    if prec = 0 then
        ret = (select current_time(0));
    elsif prec = 1 then
        ret = (select current_time(1));
    elsif prec = 2 then
        ret = (select current_time(2));
    elsif prec = 3 then
        ret = (select current_time(3));
    elsif prec = 4 then
        ret = (select current_time(4));
    elsif prec = 5 then
        ret = (select current_time(5));
    elsif prec = 6 then
        ret = (select current_time(6));
    elsif prec < 0 then
        raise exception 'You have an error in your SQL syntax;';
    else
        raise exception 'Too-big precision % specified for ''curtime''. Maximum is 6.', prec;
    end if;

    return ret;
END
$$
STABLE LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.to_days(pg_catalog.text)
RETURNS integer
LANGUAGE sql
IMMUTABLE STRICT
AS
$function$
    SELECT ($1::date - '2000-01-01'::date) + 730485
$function$;

CREATE OR REPLACE FUNCTION mysql.to_days(timestamp without time zone)
RETURNS integer
LANGUAGE sql
IMMUTABLE STRICT
AS
$function$
    SELECT ($1::date - '2000-01-01'::date) + 730485
$function$;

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
