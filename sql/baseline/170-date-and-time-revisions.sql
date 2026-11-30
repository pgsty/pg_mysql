-- 修改旧版本已有的函数 -------------------------------
drop function if exists mysql._convert_date_format_to_halo(text);
drop function if exists mysql.unix_timestamp(bigint);
drop function if exists mysql.unix_timestamp(integer);
drop function if exists mysql.unix_timestamp(date);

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
VOLATILE LANGUAGE 'plpgsql';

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
VOLATILE LANGUAGE 'plpgsql';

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
VOLATILE LANGUAGE 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.utc_date()
RETURNS date
AS
$$
    SELECT (CURRENT_TIMESTAMP::pg_catalog.timestamptz AT TIME ZONE 'UTC')::date
$$
VOLATILE LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.utc_time()
RETURNS time
AS
$$
    SELECT (CURRENT_TIMESTAMP::pg_catalog.timestamptz AT TIME ZONE 'UTC')::time(0)
$$
VOLATILE LANGUAGE SQL;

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
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.utc_timestamp()
RETURNS timestamp
AS
$$
    SELECT (CURRENT_TIMESTAMP::pg_catalog.timestamptz AT TIME ZONE 'UTC')::timestamp(0)
$$
VOLATILE LANGUAGE SQL;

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
language 'plpgsql';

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
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.timestampadd(text, integer, timestamp without time zone)
RETURNS timestamp without time zone
AS
$$
DECLARE
    result timestamp(6);
BEGIN
    if $1 = 'quarter' then
        SELECT $3 + ($2 operator(pg_catalog.||) ' month')::pg_catalog.interval * 3 into result;
    else
        SELECT $3 + ($2 operator(pg_catalog.||) ' ' operator(pg_catalog.||) $1)::pg_catalog.interval into result;
    end if;

    return result;
END
$$
IMMUTABLE STRICT
LANGUAGE plpgsql;

-- TIME_FORMAT()
drop function if exists mysql.time_format(pg_catalog.interval, text);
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
            WHEN n =# 'r' THEN pg_catalog.lpad((pg_catalog.to_char($1, 'HH12')::integer % 12)::text, 2, '0')
                operator(pg_catalog.||)
                pg_catalog.to_char($1, ':MI:SS ')
                operator(pg_catalog.||)
                CASE WHEN pg_catalog.to_char($1, 'FMHH24')::integer <= 11 THEN 'AM' ELSE 'PM' END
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
                temp := temp operator(pg_catalog.||) res;
                i := i + 2;
            else
                i := i + 1;
            end if;
        ELSE
            -- Otherwise just append the character to the string
            temp = temp operator(pg_catalog.||) c;
            i := i + 1;
        END IF;
    END LOOP;
    RETURN temp;
END
$$
IMMUTABLE STRICT LANGUAGE PLPGSQL;

drop function if exists mysql.time_format(timestamp, text);
-- CREATE OR REPLACE FUNCTION mysql.time_format(timestamp, text)
-- RETURNS text AS $$
-- select mysql.time_format($1::time::pg_catalog.interval, $2)
-- $$ IMMUTABLE STRICT LANGUAGE SQL;

drop function if exists mysql.time_format(text, text);
-- CREATE OR REPLACE FUNCTION mysql.time_format(text, text)
-- RETURNS text AS $$
-- select mysql.time_format($1::pg_catalog.interval, $2)
-- $$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.makedate(integer, integer)
RETURNS date
AS
$$
    select
        CASE WHEN $2 > 0 THEN
            (($1 operator(pg_catalog.||) '-01-01')::date + ($2 - 1) * '1 day'::pg_catalog.interval)::date
        ELSE
            NULL
        END
$$
IMMUTABLE STRICT LANGUAGE SQL;

drop function if exists mysql.maketime(integer, integer, integer);
CREATE OR REPLACE FUNCTION mysql.maketime(integer, integer, numeric)
RETURNS time
AS
$$
    select ($1 operator(pg_catalog.||) ':' operator(pg_catalog.||) $2 operator(pg_catalog.||) ':' operator(pg_catalog.||) $3)::time(6)
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.convert_tz(timestamp, text, text)
RETURNS timestamp
AS
$$
    SELECT
        CASE WHEN POSITION(':' IN $3) = 0 THEN
            ($1 operator(pg_catalog.||) ' ' operator(pg_catalog.||) $2)::timestamp(6) with time zone AT TIME ZONE $3
        ELSE
            ($1 operator(pg_catalog.||) ' ' operator(pg_catalog.||) $2)::timestamp(6) with time zone AT TIME ZONE $3::pg_catalog.interval
        END
$$
IMMUTABLE STRICT LANGUAGE SQL;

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

CREATE OR REPLACE FUNCTION mysql.datediff(text, text)
RETURNS integer AS $$
    SELECT $1::date - $2::date
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.datediff(numeric, numeric)
RETURNS integer AS $$
    SELECT mysql._convert_format_to_halo_for_number_datetime($1::text)::date - mysql._convert_format_to_halo_for_number_datetime($2::text)::date
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.datediff(numeric, text)
RETURNS integer AS $$
    SELECT mysql._convert_format_to_halo_for_number_datetime($1::text)::date - $2::date
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.datediff(text, numeric)
RETURNS integer AS $$
    SELECT $1::date - mysql._convert_format_to_halo_for_number_datetime($2::text)::date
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

CREATE OR REPLACE FUNCTION mysql.quarter(text)
RETURNS integer
AS
$$
    select (extract(quarter from $1::timestamp))::integer
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.quarter(numeric)
RETURNS integer
AS
$$
    select (extract(quarter from mysql._convert_format_to_halo_for_number_datetime($1::text)::date))::integer
$$
IMMUTABLE STRICT LANGUAGE SQL;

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

CREATE OR REPLACE FUNCTION mysql.dayofmonth(text)
RETURNS integer AS $$
  SELECT EXTRACT(DAY FROM $1::timestamp)::integer
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.dayofmonth(numeric)
RETURNS integer AS $$
  SELECT EXTRACT(DAY FROM DATE(mysql._convert_format_to_halo_for_number_datetime($1::text)::timestamp))::integer
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.dayofweek(text)
RETURNS integer AS $$
  SELECT EXTRACT(DOW FROM $1::timestamp)::integer + 1
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.dayofweek(numeric)
RETURNS integer AS $$
  SELECT EXTRACT(DOW FROM DATE(mysql._convert_format_to_halo_for_number_datetime($1::text)::timestamp))::integer + 1
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.dayofyear(text)
RETURNS integer AS $$
  SELECT EXTRACT(DOY FROM $1::timestamp)::integer
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.dayofyear(numeric)
RETURNS integer AS $$
  SELECT EXTRACT(DOY FROM DATE(mysql._convert_format_to_halo_for_number_datetime($1::text)::timestamp))::integer
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.week(text, integer)
RETURNS integer AS $$
  SELECT (_calc_week($1::date, _week_mode($2)))[1];
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.week(numeric, integer)
RETURNS integer AS $$
  SELECT (_calc_week(DATE(mysql._convert_format_to_halo_for_number_datetime($1::text)::timestamp), _week_mode($2)))[1];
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

drop function if exists mysql.timediff(timestamp, timestamp);
drop function if exists mysql.timediff(time, time);
drop function if exists mysql.timediff(text, text);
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

drop function if exists mysql.addtime(timestamp, pg_catalog.interval);
CREATE OR REPLACE FUNCTION mysql.addtime(timestamp, text)
RETURNS timestamp
AS '$libdir/pg_mysql', 'mys_addtime_timestamp_text'
IMMUTABLE STRICT LANGUAGE C;

drop function if exists mysql.addtime(time, pg_catalog.interval);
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

-- '2023-06-13 12:43:56'不应该返回time
-- 修改原函数的返回类型，需要先删除原函数，重新创建
drop function if exists mysql.addtime(text, pg_catalog.interval);
CREATE OR REPLACE FUNCTION mysql.addtime(text, text)
RETURNS text
LANGUAGE c
IMMUTABLE STRICT
AS '$libdir/pg_mysql', $function$addtime$function$;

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
                tmp = '00:' operator(pg_catalog.||) tmp;
                return tmp::pg_catalog.interval;
            else
                return null;
            end if;
        else
            tmp = '00:0' operator(pg_catalog.||) tmp;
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

-- 修改函数返回类型，需要先删除原函数
drop function if exists mysql.subtime(text, text);
CREATE OR REPLACE FUNCTION mysql.subtime(text, text)
RETURNS text
LANGUAGE c
IMMUTABLE STRICT
AS '$libdir/pg_mysql', $function$subtime$function$;

CREATE OR REPLACE FUNCTION mysql.last_day(date)
RETURNS date
AS
$$
    SELECT CASE WHEN EXTRACT(MONTH FROM $1) = 12 THEN
                (((extract(year from $1) + 1) operator(pg_catalog.||) '-01-01')::date - '1 day'::pg_catalog.interval)::date
           ELSE
                ((extract(year from $1) operator(pg_catalog.||) '-' operator(pg_catalog.||) (extract(month from $1) + 1) operator(pg_catalog.||) '-01')::date - '1 day'::pg_catalog.interval)::date
           END
$$
IMMUTABLE STRICT LANGUAGE SQL;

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

CREATE OR REPLACE FUNCTION mysql.sec_to_time(bigint)
RETURNS time AS $$
  SELECT $1 * '1 second'::pg_catalog.interval
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION period_add(integer, integer)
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
        base := (baseyear operator(pg_catalog.||) '-' operator(pg_catalog.||) SUBSTRING(period FROM 3) operator(pg_catalog.||) '-01')::date;
    ELSIF pg_catalog.length(period) = 6 THEN
    base := (SUBSTRING(period FROM 1 FOR 4) operator(pg_catalog.||) '-' operator(pg_catalog.||) SUBSTRING(period FROM 5) operator(pg_catalog.||) '-01')::date;
    ELSE
        RETURN NULL;
    END IF;

    base := base + ('1 month'::pg_catalog.interval * $2);
    RETURN pg_catalog.lpad(extract(year from base)::text, 4, '0') operator(pg_catalog.||) pg_catalog.lpad(extract(month from base)::text, 2, '0');
END
$$
IMMUTABLE STRICT LANGUAGE PLPGSQL;

CREATE OR REPLACE FUNCTION mysql.from_days(integer)
RETURNS date
AS
$$
    SELECT ('2000-01-01'::date + ($1 - 730485) * '1 day'::pg_catalog.interval)::date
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

