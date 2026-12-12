-- Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
-- Portions Copyright (c) 2019-2026, Halo Tech Co.,Ltd.

SET LOCAL search_path = mysql, pg_catalog, public;

-- The MySQL dialect accepts DATE(text). PostgreSQL has only
-- date(timestamp[tz]) functions, so provide the text variant explicitly.
CREATE OR REPLACE FUNCTION pg_catalog.date(text) RETURNS date
    LANGUAGE sql IMMUTABLE STRICT PARALLEL SAFE AS $$ SELECT $1::date $$;

CREATE OR REPLACE FUNCTION mysql.year(date) RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT EXTRACT(YEAR FROM $1)::integer
$$;

CREATE OR REPLACE FUNCTION mysql.timestampadd(text, integer, timestamp without time zone)
    RETURNS timestamp without time zone LANGUAGE plpgsql IMMUTABLE STRICT AS $$
DECLARE
    result timestamp(6);
BEGIN
    IF $1 = 'quarter' THEN
        --SELECT $3 + ($2 operator(pg_catalog.||) ' month')::pg_catalog.interval * 3 into result;
        SELECT $3 + pg_catalog.concat($2, ' month')::pg_catalog.interval * 3 INTO result;
    ELSE
        --SELECT $3 + ($2 operator(pg_catalog.||) ' ' operator(pg_catalog.||) $1)::pg_catalog.interval into result;
        SELECT $3 + pg_catalog.concat($2, ' ', $1)::pg_catalog.interval INTO result;
    END IF;

    RETURN result;
END
$$;

CREATE OR REPLACE FUNCTION mysql.timestampdiff(unit text, ts1 timestamp, ts2 timestamp) RETURNS bigint
    LANGUAGE C IMMUTABLE STRICT PARALLEL SAFE AS '$libdir/pg_mysql', 'timestampdiff';

CREATE OR REPLACE FUNCTION mysql.date_format(timestamptz, text)
    RETURNS text LANGUAGE plpgsql STABLE STRICT AS $$
DECLARE
    len int := pg_catalog.length($2);
    i int := 1;
    temp text := '';
    c text;
    n character;
    res text;
BEGIN
    WHILE i <= len LOOP
        c := SUBSTRING($2 FROM i FOR 1);
        IF c = '%' AND i != len THEN
            n := (SUBSTRING($2 FROM (i + 1) FOR 1))::character;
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

            IF res IS NOT NULL THEN
                --temp := temp operator(pg_catalog.||) res;
                temp := pg_catalog.concat(temp, res);
                i := i + 2;
            ELSE
                i := i + 1;
            END IF;
        ELSE
            --temp := temp operator(pg_catalog.||) c;
            temp := pg_catalog.concat(temp, c);
            i := i + 1;
        END IF;
    END LOOP;
    RETURN temp;
END
$$;

-- STR_TO_DATE()
-- Note: Doesn't handle weeks of years yet and will return different results
-- to MySQL if you pass in an invalid timestamp
CREATE OR REPLACE FUNCTION mysql.str_to_date(text, text)
    RETURNS timestamp without time zone LANGUAGE plpgsql IMMUTABLE STRICT AS $$
DECLARE
    len int := pg_catalog.length($2);
    i int := 1;
    temp text := '';
    c text;
    n character;
    res text;
BEGIN
    IF ((pg_catalog.length($1) < 8) || (pg_catalog.length($2) < 6)) THEN
        RETURN NULL;
    END IF;

    WHILE i <= len LOOP
        c := SUBSTRING($2 FROM i FOR 1);
        IF c = '%' AND i != len THEN
            n := (SUBSTRING($2 FROM (i + 1) FOR 1))::character;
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
            IF res IS NOT NULL THEN
                --temp := temp operator(pg_catalog.||) res;
                temp := pg_catalog.concat(temp, res);
                i := i + 2;
            ELSE
                i := i + 1;
            END IF;
        ELSE
            --temp = temp operator(pg_catalog.||) c;
            temp := pg_catalog.concat(temp, c);
            i := i + 1;
        END IF;
    END LOOP;

    RETURN pg_catalog.to_timestamp($1, temp)::timestamp without time zone;
END
$$;

-- MySQL truncates the statement clock to the requested precision; PG casts round it.
CREATE OR REPLACE FUNCTION mysql._statement_timestamp(pg_catalog.int4) RETURNS pg_catalog.timestamptz
    LANGUAGE C STABLE STRICT PARALLEL SAFE AS '$libdir/pg_mysql', 'mysStatementTimestamp';
CREATE OR REPLACE FUNCTION mysql.now() RETURNS timestamp LANGUAGE sql STABLE AS $$
    SELECT mysql._statement_timestamp(0)::timestamp(0)
$$;
CREATE OR REPLACE FUNCTION mysql.now(IN prec int) RETURNS timestamp LANGUAGE sql STABLE AS $$
    SELECT mysql._statement_timestamp($1)::timestamp(6)
$$;

CREATE OR REPLACE FUNCTION mysql.sysdate() RETURNS timestamp LANGUAGE sql VOLATILE AS $$
    SELECT pg_catalog.clock_timestamp()::timestamp(0)
$$;

CREATE OR REPLACE FUNCTION mysql.sysdate(IN prec int) RETURNS timestamp LANGUAGE plpgsql AS $$
DECLARE
    tmp timestamp(6);
    ret timestamp(6);
BEGIN
    tmp = (SELECT pg_catalog.clock_timestamp());
    IF prec = 0 THEN
        ret = tmp::timestamp(0);
    ELSIF prec = 1 THEN
        ret = tmp::timestamp(1);
    ELSIF prec = 2 THEN
        ret = tmp::timestamp(2);
    ELSIF prec = 3 THEN
        ret = tmp::timestamp(3);
    ELSIF prec = 4 THEN
        ret = tmp::timestamp(4);
    ELSIF prec = 5 THEN
        ret = tmp::timestamp(5);
    ELSIF prec = 6 THEN
        ret = tmp::timestamp(6);
    ELSIF prec < 0 THEN
        RAISE EXCEPTION 'You have an error in your SQL syntax;';
    ELSE
        RAISE EXCEPTION 'Too-big precision % specified for ''sysdate''. Maximum is 6.', prec;
    END IF;

    RETURN ret;
END
$$;

CREATE OR REPLACE FUNCTION mysql.curdate() RETURNS date LANGUAGE sql STABLE AS $$
    SELECT pg_catalog.statement_timestamp()::date
$$;

CREATE OR REPLACE FUNCTION mysql.curdate_add(integer) RETURNS integer LANGUAGE plpgsql AS $$
DECLARE
    tmp text;
BEGIN
    tmp = (SELECT pg_catalog.statement_timestamp()::date);
    tmp = pg_catalog.replace(tmp, '-', '');
    tmp = pg_catalog.replace(tmp, '-', '');
    RETURN (tmp::integer + $1);
END
$$;

-- Other operators such as / and * and floating-point operands are possible.
-- Only integer addition and subtraction are implemented here.
CREATE OR REPLACE FUNCTION mysql.curdate_sub(integer) RETURNS integer LANGUAGE plpgsql AS $$
DECLARE
    tmp text;
BEGIN
    tmp = (SELECT pg_catalog.statement_timestamp()::date);
    tmp = pg_catalog.replace(tmp, '-', '');
    tmp = pg_catalog.replace(tmp, '-', '');
    RETURN (tmp::integer - $1);
END
$$;

CREATE OR REPLACE FUNCTION mysql.curtime() RETURNS time LANGUAGE sql STABLE AS $$
   SELECT mysql._statement_timestamp(0)::time(0);
$$;

CREATE OR REPLACE FUNCTION mysql._date_padding(text)
    RETURNS text LANGUAGE plpgsql VOLATILE STRICT AS $$
DECLARE
    ori_str text := $1;
    ori_len int := char_length($1);
    rt_str text;
BEGIN
    IF ori_len = 3 THEN
        rt_str := concat('000', ori_str);
    ELSIF ori_len = 4 THEN
        rt_str := concat('00', ori_str);
    ELSIF ori_len = 5 THEN
        rt_str := concat('0', ori_str);
    ELSIF ori_len = 7 THEN
        IF SUBSTRING(ori_str, 1, 1) = '0' THEN
            rt_str := SUBSTRING(ori_str, 2);
        ELSE
            rt_str := ori_str;
        END IF;
    ELSIF ori_len = 6 OR ori_len = 8 THEN
        rt_str := ori_str;
    ELSE
        rt_str := NULL;
    END IF;

    RETURN rt_str;
END
$$;

-- MySQL measures Unix time from 1970-01-01 00:00:00 UTC and also accepts
-- numeric dates in YYMMDD, YYMMDDhhmmss, YYYYMMDD and YYYYMMDDhhmmss forms.
CREATE OR REPLACE FUNCTION mysql.unix_timestamp() RETURNS bigint LANGUAGE sql STABLE AS $$
    SELECT (pg_catalog.floor(EXTRACT(EPOCH FROM pg_catalog.statement_timestamp())))::bigint
$$;

CREATE OR REPLACE FUNCTION mysql.unix_timestamp(pg_catalog.timestamp)
    RETURNS numeric LANGUAGE sql STABLE STRICT
    RETURN EXTRACT(EPOCH FROM $1::pg_catalog.timestamptz);

CREATE FUNCTION mysql.unix_timestamp(pg_catalog.timestamptz)
    RETURNS numeric LANGUAGE sql STABLE STRICT
    RETURN EXTRACT(EPOCH FROM $1);

CREATE OR REPLACE FUNCTION mysql.from_unixtime(float)
    RETURNS timestamp LANGUAGE sql STABLE STRICT AS $$
  SELECT pg_catalog.to_timestamp($1)::timestamp(6)
$$;

CREATE OR REPLACE FUNCTION mysql.from_unixtime(float, text)
    RETURNS text LANGUAGE sql STABLE STRICT AS $$
  SELECT date_format(from_unixtime($1), $2)
$$;

CREATE OR REPLACE FUNCTION mysql.makedate(integer, integer)
    RETURNS date LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT
        CASE WHEN $2 > 0 THEN
            --(($1 operator(pg_catalog.||) '-01-01')::date + ($2 - 1) * '1 day'::pg_catalog.interval)::date
            (pg_catalog.concat($1, '-01-01')::date + ($2 - 1) * '1 day'::pg_catalog.interval)::date
        ELSE
            NULL
        END
$$;

CREATE OR REPLACE FUNCTION mysql.convert_tz(timestamp, text, text)
    RETURNS timestamp LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT
        CASE WHEN POSITION(':' IN $3) = 0 THEN
            --($1 operator(pg_catalog.||) ' ' operator(pg_catalog.||) $2)::timestamp(6) with time zone AT TIME ZONE $3
            pg_catalog.concat($1, ' ', $2)::timestamp(6) with time zone AT TIME ZONE $3
        ELSE
            --($1 operator(pg_catalog.||) ' ' operator(pg_catalog.||) $2)::timestamp(6) with time zone AT TIME ZONE $3::pg_catalog.interval
            pg_catalog.concat($1, ' ', $2)::timestamp(6) with time zone AT TIME ZONE $3::pg_catalog.interval
        END
$$;

CREATE OR REPLACE FUNCTION mysql.convert_tz(text, text, text)
    RETURNS timestamp LANGUAGE plpgsql AS $$
BEGIN
    RETURN mysql.convert_tz($1::timestamp, $2, $3);
EXCEPTION
    WHEN OTHERS THEN
        RETURN NULL;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.adddate(timestamp, pg_catalog.interval)
    RETURNS timestamp LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT ($1 + $2)
$$;

CREATE OR REPLACE FUNCTION mysql.adddate(timestamp, integer)
    RETURNS timestamp LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT $1 + ('1 day'::pg_catalog.interval * $2)
$$;

-- ADDDATE with a date and a sub-day interval returns a timestamp.
CREATE OR REPLACE FUNCTION mysql.adddate(date, pg_catalog.interval)
    RETURNS date LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT ($1 + $2)
$$;

CREATE OR REPLACE FUNCTION mysql.adddate(date, integer)
    RETURNS date LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT $1 + ('1 day'::pg_catalog.interval * $2)
$$;

CREATE OR REPLACE FUNCTION mysql.adddate(text, pg_catalog.interval)
    RETURNS timestamp LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT $1::timestamp(6) + $2
$$;

CREATE OR REPLACE FUNCTION mysql.adddate(text, integer)
    RETURNS timestamp LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT $1::timestamp(6) + ('1 day'::pg_catalog.interval * $2)
$$;

CREATE OR REPLACE FUNCTION mysql.adddate(numeric, pg_catalog.interval)
    RETURNS timestamp LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT mysql._normalize_numeric_datetime($1::text)::timestamp(6) + $2
$$;

CREATE OR REPLACE FUNCTION mysql.adddate(numeric, integer)
    RETURNS timestamp LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT mysql._normalize_numeric_datetime($1::text)::timestamp(6) + ('1 day'::pg_catalog.interval * $2)
$$;

CREATE OR REPLACE FUNCTION mysql.date_add(timestamp, pg_catalog.interval)
    RETURNS timestamp LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT $1 + $2
$$;

-- DATE_ADD with a date and a sub-day interval returns a timestamp.
CREATE OR REPLACE FUNCTION mysql.date_add(date, pg_catalog.interval)
    RETURNS date LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT $1 + $2
$$;

CREATE OR REPLACE FUNCTION mysql.date_add(text, pg_catalog.interval)
    RETURNS timestamp LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT $1::timestamp(6) + $2
$$;

CREATE OR REPLACE FUNCTION mysql.date_add(numeric, pg_catalog.interval)
    RETURNS timestamp LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT mysql._normalize_numeric_datetime($1::text)::timestamp(6) + $2
$$;

CREATE OR REPLACE FUNCTION mysql.date_sub(timestamp, pg_catalog.interval)
    RETURNS timestamp LANGUAGE sql IMMUTABLE STRICT AS $$
  SELECT $1 - $2
$$;

-- DATE_SUB with a date and a sub-day interval returns a timestamp.
CREATE OR REPLACE FUNCTION mysql.date_sub(date, pg_catalog.interval)
    RETURNS date LANGUAGE sql IMMUTABLE STRICT AS $$
  SELECT $1 - $2
$$;

CREATE OR REPLACE FUNCTION mysql.date_sub(text, pg_catalog.interval)
    RETURNS timestamp LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT $1::timestamp(6) - $2
$$;

CREATE OR REPLACE FUNCTION mysql.date_sub(numeric, pg_catalog.interval)
    RETURNS timestamp LANGUAGE sql IMMUTABLE STRICT AS $$
  SELECT mysql._normalize_numeric_datetime($1::text)::timestamp(6) - $2
$$;

CREATE OR REPLACE FUNCTION mysql.subdate(timestamp, pg_catalog.interval)
    RETURNS timestamp LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT $1 - $2
$$;

CREATE OR REPLACE FUNCTION mysql.subdate(date, pg_catalog.interval)
    RETURNS timestamp LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT $1 - $2
$$;

CREATE OR REPLACE FUNCTION mysql.subdate(text, pg_catalog.interval)
    RETURNS timestamp LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT $1::timestamp(6) - $2
$$;

CREATE OR REPLACE FUNCTION mysql.subdate(numeric, pg_catalog.interval)
    RETURNS timestamp LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT mysql._normalize_numeric_datetime($1::text)::timestamp(6) - $2
$$;

CREATE OR REPLACE FUNCTION mysql.subdate(timestamp, integer)
    RETURNS timestamp LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT $1 - ('1 day'::pg_catalog.interval * $2)
$$;

CREATE OR REPLACE FUNCTION mysql.subdate(date, integer)
    RETURNS date LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT $1 - ('1 day'::pg_catalog.interval * $2)
$$;

CREATE OR REPLACE FUNCTION mysql.subdate(text, integer)
    RETURNS timestamp LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT $1::timestamp(6) - ('1 day'::pg_catalog.interval * $2)
$$;

CREATE OR REPLACE FUNCTION mysql.subdate(numeric, integer)
    RETURNS timestamp LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT mysql._normalize_numeric_datetime($1::text)::timestamp(6) - ('1 day'::pg_catalog.interval * $2)
$$;

CREATE OR REPLACE FUNCTION mysql.datediff(date, date)
    RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT $1 - $2
$$;

CREATE OR REPLACE FUNCTION mysql.datediff(timestamp, timestamp)
    RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT pg_catalog.date($1) - pg_catalog.date($2)
$$;

CREATE OR REPLACE FUNCTION mysql.datediff(text, text)
    RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT $1::date - $2::date
$$;

CREATE OR REPLACE FUNCTION mysql.datediff(numeric, numeric)
    RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT mysql._normalize_numeric_datetime($1::text)::date - mysql._normalize_numeric_datetime($2::text)::date
$$;

CREATE OR REPLACE FUNCTION mysql.convert_to_time_format(text)
    RETURNS pg_catalog.interval LANGUAGE plpgsql AS $$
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
    colon_index = POSITION(':' IN tmp);
    pot_index = POSITION('.' IN tmp);

    IF 0 < colon_index THEN
        RETURN $1::pg_catalog.interval;
    ELSE
        IF pot_index = 0 THEN
            i = len;
        ELSE
            i = pot_index - 1;
        END IF;

        IF 2 < i THEN
            c = pg_catalog.substring(tmp, (i - 1), 1);
            IF c <= '5' THEN
                tmp = (SELECT pg_catalog.overlay(tmp, ':', (i - 1), 0));
                i = i - 2;
            ELSE
                RETURN NULL;
            END IF;
        ELSIF i = 2 THEN
            c = pg_catalog.substring(tmp, 1, 1);
            IF c <= '5' THEN
                RETURN $1::pg_catalog.interval;
            ELSE
                RETURN NULL;
            END IF;
        ELSE
            RETURN $1::pg_catalog.interval;
        END IF;

        IF 2 < i THEN
            c = pg_catalog.substring(tmp, (i - 1), 1);
            IF c <= '5' THEN
                tmp = (SELECT pg_catalog.overlay(tmp, ':', (i - 1), 0));
                RETURN tmp::pg_catalog.interval;
            ELSE
                RETURN NULL;
            END IF;
        ELSIF 2 = i THEN
            c = pg_catalog.substring(tmp, 1, 1);
            IF c <= '5' THEN
                --tmp = '00:' operator(pg_catalog.||) tmp;
                tmp = pg_catalog.concat('00:', tmp);
                RETURN tmp::pg_catalog.interval;
            ELSE
                RETURN NULL;
            END IF;
        ELSE
            --tmp = '00:0' operator(pg_catalog.||) tmp;
            tmp = pg_catalog.concat('00:0', tmp);
            RETURN tmp::pg_catalog.interval;
        END IF;
    END IF;
EXCEPTION
    WHEN OTHERS THEN
        RETURN NULL;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.subtime(timestamp, text) RETURNS timestamp
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'mys_subtime_timestamp_text';

CREATE OR REPLACE FUNCTION mysql.subtime(time, text)
    RETURNS time LANGUAGE sql IMMUTABLE STRICT AS $$
    --SELECT $1 - mysql.convert_to_time_format($2)::pg_catalog.interval
    SELECT mysql.subtime($1::text, $2)::time(6)
$$;

CREATE OR REPLACE FUNCTION mysql.year(timestamp) RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT EXTRACT(YEAR FROM date($1))::integer
$$;

CREATE OR REPLACE FUNCTION mysql.year(text) RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT EXTRACT(YEAR FROM $1::timestamp)::integer
$$;

CREATE OR REPLACE FUNCTION mysql.year(numeric) RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT EXTRACT(YEAR FROM date(mysql._normalize_numeric_datetime($1::text)::timestamp))::integer
$$;

CREATE OR REPLACE FUNCTION mysql.month(timestamp)
    RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
  SELECT EXTRACT(MONTH FROM date($1))::integer
$$;

CREATE OR REPLACE FUNCTION mysql.month(text) RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT EXTRACT(MONTH FROM $1::timestamp)::integer
$$;

CREATE OR REPLACE FUNCTION mysql.month(numeric) RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT EXTRACT(MONTH FROM date(mysql._normalize_numeric_datetime($1::text)::timestamp))::integer
$$;

CREATE OR REPLACE FUNCTION mysql.monthname(timestamp)
    RETURNS text LANGUAGE sql IMMUTABLE STRICT AS $$
  SELECT pg_catalog.to_char($1, 'FMMonth')
$$;

CREATE OR REPLACE FUNCTION mysql.monthname(text) RETURNS text LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT pg_catalog.to_char($1::timestamp(6), 'FMMonth')
$$;

CREATE OR REPLACE FUNCTION mysql.monthname(numeric) RETURNS text LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT pg_catalog.to_char(mysql._normalize_numeric_datetime($1::text)::timestamp(6), 'FMMonth')
$$;

CREATE OR REPLACE FUNCTION mysql.day(timestamp) RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
  SELECT EXTRACT(DAY FROM date($1))::integer
$$;

CREATE OR REPLACE FUNCTION mysql.day(text) RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT EXTRACT(DAY FROM $1::timestamp)::integer
$$;

CREATE OR REPLACE FUNCTION mysql.day(numeric) RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT EXTRACT(DAY FROM date(mysql._normalize_numeric_datetime($1::text)::timestamp))::integer
$$;

CREATE OR REPLACE FUNCTION mysql.dayname(timestamp) RETURNS text LANGUAGE sql IMMUTABLE STRICT AS $$
  SELECT pg_catalog.to_char($1, 'FMDay')
$$;

CREATE OR REPLACE FUNCTION mysql.dayname(text) RETURNS text LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT pg_catalog.to_char($1::timestamp(6), 'FMDay')
$$;

CREATE OR REPLACE FUNCTION mysql.dayname(numeric) RETURNS text LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT pg_catalog.to_char(mysql._normalize_numeric_datetime($1::text)::timestamp(6), 'FMDay')
$$;

---- DAYOFMONTH()
CREATE OR REPLACE FUNCTION mysql.dayofmonth(timestamp)
    RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
  SELECT EXTRACT(DAY FROM date($1))::integer
$$;

CREATE OR REPLACE FUNCTION mysql.dayofmonth(text)
    RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
  SELECT EXTRACT(DAY FROM $1::timestamp)::integer
$$;

CREATE OR REPLACE FUNCTION mysql.dayofmonth(numeric)
    RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
  SELECT EXTRACT(DAY FROM date(mysql._normalize_numeric_datetime($1::text)::timestamp))::integer
$$;

---- DAYOFWEEK()
CREATE OR REPLACE FUNCTION mysql.dayofweek(timestamp)
    RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
  SELECT EXTRACT(DOW FROM date($1))::integer + 1
$$;

CREATE OR REPLACE FUNCTION mysql.dayofweek(text) RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
  SELECT EXTRACT(DOW FROM $1::timestamp)::integer + 1
$$;

CREATE OR REPLACE FUNCTION mysql.dayofweek(numeric)
    RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
  SELECT EXTRACT(DOW FROM date(mysql._normalize_numeric_datetime($1::text)::timestamp))::integer + 1
$$;

CREATE OR REPLACE FUNCTION mysql.dayofyear(timestamp)
    RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
  SELECT EXTRACT(DOY FROM date($1))::integer
$$;

CREATE OR REPLACE FUNCTION mysql.dayofyear(text) RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
  SELECT EXTRACT(DOY FROM $1::timestamp)::integer
$$;

CREATE OR REPLACE FUNCTION mysql.dayofyear(numeric)
    RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
  SELECT EXTRACT(DOY FROM date(mysql._normalize_numeric_datetime($1::text)::timestamp))::integer
$$;

CREATE OR REPLACE FUNCTION mysql.last_day(date) RETURNS date LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT CASE WHEN EXTRACT(MONTH FROM $1) = 12 THEN
                --(((extract(year from $1) + 1) operator(pg_catalog.||) '-01-01')::date - '1 day'::pg_catalog.interval)::date
                (pg_catalog.concat((EXTRACT(YEAR FROM $1) + 1), '-01-01')::date - '1 day'::pg_catalog.interval)::date
           ELSE
                --((extract(year from $1) operator(pg_catalog.||) '-' operator(pg_catalog.||) (extract(month from $1) + 1) operator(pg_catalog.||) '-01')::date - '1 day'::pg_catalog.interval)::date
                (pg_catalog.concat(EXTRACT(YEAR FROM $1), '-', (EXTRACT(MONTH FROM $1) + 1), '-01')::date - '1 day'::pg_catalog.interval)::date
           END
$$;

CREATE OR REPLACE FUNCTION mysql.last_day(timestamp) RETURNS date LANGUAGE plpgsql AS $$
DECLARE
    dt date;
BEGIN
    dt = $1::date;
    RETURN mysql.last_day(dt);
EXCEPTION
    WHEN OTHERS THEN
        RETURN NULL;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.last_day(timestamptz) RETURNS date LANGUAGE plpgsql AS $$
DECLARE
    dt date;
BEGIN
    dt = $1::date;
    RETURN mysql.last_day(dt);
EXCEPTION
    WHEN OTHERS THEN
        RETURN NULL;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.last_day(text) RETURNS date LANGUAGE plpgsql AS $$
DECLARE
    dt date;
BEGIN
    dt = $1::date;
    RETURN mysql.last_day(dt);
EXCEPTION
    WHEN OTHERS THEN
        RETURN NULL;
END;
$$;

CREATE OR REPLACE FUNCTION mysql._week_mode(mode integer)
    RETURNS integer LANGUAGE plpgsql IMMUTABLE STRICT AS $$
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
$$;

CREATE OR REPLACE FUNCTION mysql._calc_weekday(qdate date, sundayfirst pg_catalog.bool)
    RETURNS integer LANGUAGE plpgsql IMMUTABLE STRICT AS $$
  BEGIN
    RETURN (EXTRACT(DOW FROM qdate)::integer + CASE WHEN sundayfirst THEN 0 ELSE 6 END) % 7;
  END;
$$;

CREATE OR REPLACE FUNCTION mysql._calc_days_in_year(integer)
    RETURNS integer LANGUAGE plpgsql IMMUTABLE STRICT AS $$
  BEGIN
    IF ($1 & 3) = 0 AND (($1 % 100) <> 0 OR ($1 % 400) = 0 AND $1 <> 0) THEN
      RETURN 366;
    ELSE
      RETURN 365;
    END IF;
  END;
$$;

CREATE OR REPLACE FUNCTION mysql._calc_week(qdate date, behavior integer)
    RETURNS integer[] LANGUAGE plpgsql IMMUTABLE STRICT AS $$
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
        RETURN ARRAY[0, qyear];
      END IF;

      week_year := TRUE;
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
        RETURN ARRAY[1, qyear];
      END IF;
    END IF;

    -- integer division: the mysql schema's / yields a decimal
    RETURN ARRAY[(days OPERATOR(pg_catalog./) 7) OPERATOR(pg_catalog.+) 1, qyear];
  END;
$$;

CREATE OR REPLACE FUNCTION mysql.week(timestamp, integer)
    RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
  SELECT (_calc_week(date($1), _week_mode($2)))[1];
$$;

CREATE OR REPLACE FUNCTION mysql.week(timestamp) RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
  SELECT week($1, 0);
$$;

CREATE OR REPLACE FUNCTION mysql.week(text, integer)
    RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
  SELECT (_calc_week($1::date, _week_mode($2)))[1];
$$;

CREATE OR REPLACE FUNCTION mysql.week(text) RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
  SELECT mysql.week($1, 0);
$$;

CREATE OR REPLACE FUNCTION mysql.week(numeric, integer)
    RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
  SELECT (_calc_week(date(mysql._normalize_numeric_datetime($1::text)::timestamp), _week_mode($2)))[1];
$$;

CREATE OR REPLACE FUNCTION mysql.week(numeric) RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
  SELECT mysql.week($1, 0);
$$;

---- WEEKOFYEAR()
CREATE OR REPLACE FUNCTION mysql.weekofyear(timestamp)
    RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
  SELECT week($1, 3);
$$;

CREATE OR REPLACE FUNCTION mysql.weekofyear(text)
    RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
  SELECT week($1, 3);
$$;

CREATE OR REPLACE FUNCTION mysql.weekofyear(numeric)
    RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
  SELECT week($1, 3);
$$;

---- YEARWEEK()
CREATE OR REPLACE FUNCTION mysql.yearweek(qdate timestamp, mode integer)
    RETURNS integer LANGUAGE plpgsql IMMUTABLE STRICT AS $$
  DECLARE
    _WEEK_YEAR CONSTANT integer := 2;
    a integer[] := _calc_week(date(qdate), _week_mode(mode | _WEEK_YEAR));
    week integer := a[1];
    _year integer := a[2];
  BEGIN
    RETURN week + _year * 100;
  END;
$$;

CREATE OR REPLACE FUNCTION mysql.yearweek(timestamp)
    RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
  SELECT yearweek($1, 0);
$$;

CREATE OR REPLACE FUNCTION mysql.yearweek(qdate text, mode integer)
    RETURNS integer LANGUAGE plpgsql IMMUTABLE STRICT AS $$
  DECLARE
    _WEEK_YEAR CONSTANT integer := 2;
    a integer[] := _calc_week(qdate::date, _week_mode(mode | _WEEK_YEAR));
    week integer := a[1];
    year integer := a[2];
  BEGIN
    RETURN week + year * 100;
  END;
$$;

CREATE OR REPLACE FUNCTION mysql.yearweek(text) RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
  SELECT yearweek($1, 0);
$$;

CREATE OR REPLACE FUNCTION mysql.yearweek(qdate numeric, mode integer)
    RETURNS integer LANGUAGE plpgsql IMMUTABLE STRICT AS $$
  DECLARE
    _WEEK_YEAR CONSTANT integer := 2;
    a integer[] := _calc_week(date(mysql._normalize_numeric_datetime(qdate::text)::timestamp), _week_mode(mode | _WEEK_YEAR));
    week integer := a[1];
    year integer := a[2];
  BEGIN
    RETURN week + year * 100;
  END;
$$;

CREATE OR REPLACE FUNCTION mysql.yearweek(numeric)
    RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
  SELECT yearweek($1, 0);
$$;

--
---- WEEKDAY()
CREATE OR REPLACE FUNCTION mysql.weekday(timestamp)
    RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
  SELECT CASE
    WHEN EXTRACT(DOW FROM $1)::integer = 0 THEN
      6
    ELSE
      EXTRACT(DOW FROM $1)::integer - 1
    END
$$;

CREATE OR REPLACE FUNCTION mysql.weekday(text) RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
  SELECT CASE
    WHEN EXTRACT(DOW FROM $1::date)::integer = 0 THEN
      6
    ELSE
      EXTRACT(DOW FROM $1::date)::integer - 1
    END
$$;

CREATE OR REPLACE FUNCTION mysql.weekday(numeric)
    RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT CASE
    WHEN EXTRACT(DOW FROM date(mysql._normalize_numeric_datetime($1::text)::timestamp))::integer = 0 THEN
      6
    ELSE
      EXTRACT(DOW FROM date(mysql._normalize_numeric_datetime($1::text)::timestamp))::integer - 1
    END
$$;

CREATE OR REPLACE FUNCTION mysql.hour(time) RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT (EXTRACT(HOUR FROM $1))::integer
$$;

CREATE OR REPLACE FUNCTION mysql.hour(timestamp) RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT (EXTRACT(HOUR FROM $1))::integer
$$;

CREATE OR REPLACE FUNCTION mysql.hour(text) RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT (EXTRACT(HOUR FROM $1::time))::integer
$$;

CREATE OR REPLACE FUNCTION mysql.minute(time) RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT (EXTRACT(MINUTE FROM $1))::integer
$$;

CREATE OR REPLACE FUNCTION mysql.minute(timestamp)
    RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT (EXTRACT(MINUTE FROM $1))::integer
$$;

CREATE OR REPLACE FUNCTION mysql.minute(text) RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT (EXTRACT(MINUTE FROM $1::time))::integer
$$;

CREATE OR REPLACE FUNCTION mysql.second(time) RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT (EXTRACT(SECOND FROM $1))::integer
$$;

CREATE OR REPLACE FUNCTION mysql.second(timestamp)
    RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT (EXTRACT(SECOND FROM $1))::integer
$$;

CREATE OR REPLACE FUNCTION mysql.second(text) RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT (EXTRACT(SECOND FROM $1::time))::integer
$$;

CREATE OR REPLACE FUNCTION mysql.microsecond(time)
    RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT pg_catalog.mod(EXTRACT(microsecond FROM $1)::integer, 1000000)
$$;

CREATE OR REPLACE FUNCTION mysql.microsecond(timestamp)
    RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT pg_catalog.mod(EXTRACT(microsecond FROM $1)::integer, 1000000)
$$;

CREATE OR REPLACE FUNCTION mysql.microsecond(text)
    RETURNS integer LANGUAGE C IMMUTABLE STRICT PARALLEL SAFE AS '$libdir/pg_mysql', 'mysMicrosecondText';

CREATE OR REPLACE FUNCTION mysql.quarter(date) RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT (EXTRACT(quarter FROM $1))::integer
$$;

CREATE OR REPLACE FUNCTION mysql.quarter(timestamp)
    RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT (EXTRACT(quarter FROM $1))::integer
$$;

CREATE OR REPLACE FUNCTION mysql.quarter(text) RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT (EXTRACT(quarter FROM $1::timestamp))::integer
$$;

CREATE OR REPLACE FUNCTION mysql.time_to_sec(timestamp)
    RETURNS bigint LANGUAGE sql IMMUTABLE STRICT AS $$
  SELECT EXTRACT(epoch FROM pg_catalog.time($1))::bigint
$$;

CREATE OR REPLACE FUNCTION mysql.time_to_sec(time)
    RETURNS bigint LANGUAGE sql IMMUTABLE STRICT AS $$
  SELECT EXTRACT(epoch FROM pg_catalog.time($1))::bigint
$$;

CREATE OR REPLACE FUNCTION mysql.time_to_sec(text)
    RETURNS bigint LANGUAGE sql IMMUTABLE STRICT AS $$
  SELECT EXTRACT(epoch FROM pg_catalog.time($1))::bigint
$$;

---- SEC_TO_TIME()
CREATE OR REPLACE FUNCTION mysql.sec_to_time(bigint)
    RETURNS time LANGUAGE sql IMMUTABLE STRICT AS $$
  SELECT $1 * '1 second'::pg_catalog.interval
$$;

-- The mimus date type rejects year 0000.
-- XXX: Haven't done integer variant
CREATE OR REPLACE FUNCTION mysql.to_days(date) RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT ($1 - '2000-01-01'::date) + 730485
$$;

CREATE OR REPLACE FUNCTION mysql.from_days(integer) RETURNS date LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT ('2000-01-01'::date + ($1 - 730485) * '1 day'::pg_catalog.interval)::date
$$;

CREATE OR REPLACE FUNCTION mysql."extract"(text, timestamp) RETURNS numeric
    LANGUAGE C IMMUTABLE STRICT PARALLEL SAFE AS '$libdir/pg_mysql', 'mys_extract_timestamp';

CREATE OR REPLACE FUNCTION mysql."extract"(text, time) RETURNS numeric
    LANGUAGE C IMMUTABLE STRICT PARALLEL SAFE AS '$libdir/pg_mysql', 'mys_extract_time';

-- Parse a quoted string of date and time digits without fractional seconds.
CREATE OR REPLACE FUNCTION mysql._process_for_string_number_datetime(text)
    RETURNS text LANGUAGE plpgsql VOLATILE STRICT AS $$
DECLARE
    ori_str text := $1;
    ori_len int := char_length($1);
    fin_str text;
BEGIN
    IF ori_len < 6 THEN
        fin_str = NULL;
    ELSIF ori_len = 8 OR ori_len = 6 THEN
        fin_str := concat(ori_str, ' 000000');
    ELSIF ori_len >= 14 THEN
        fin_str := concat(SUBSTRING(ori_str, 1, 8), ' ', SUBSTRING(ori_str, 9, 6));
    ELSIF ori_len = 7 THEN
        fin_str := concat(SUBSTRING(ori_str, 1, 6), ' 0', SUBSTRING(ori_str, 7, 1), '0000');
    ELSIF ori_len = 9 THEN
        fin_str := concat(SUBSTRING(ori_str, 1, 6), ' ', SUBSTRING(ori_str, 7, 2), '0', SUBSTRING(ori_str, 9, 1), '00');
    ELSIF ori_len = 10 THEN
        fin_str := concat(SUBSTRING(ori_str, 1, 6), ' ', SUBSTRING(ori_str, 7, 4), '00');
    ELSIF ori_len = 11 THEN
        fin_str := concat(SUBSTRING(ori_str, 1, 6), ' ', SUBSTRING(ori_str, 7, 4), '0', SUBSTRING(ori_str, 11, 1));
    ELSIF ori_len = 12 OR ori_len = 13 THEN
        fin_str := concat(SUBSTRING(ori_str, 1, 6), ' ', SUBSTRING(ori_str, 7, 6));
    END IF;

    RETURN fin_str;
END
$$;

-- Parse a quoted compact date or datetime such as '20221010134520.123456'.
CREATE OR REPLACE FUNCTION mysql._normalize_compact_datetime_text(text)
    RETURNS text LANGUAGE plpgsql VOLATILE AS $$
DECLARE
    ori_str text := $1;
    ori_len int;
    ori_len_before_point int;
    fin_str text;
    fin_len int;
    single_point_index int;
BEGIN
    ori_len := char_length(ori_str);
    single_point_index := POSITION('.' IN ori_str);

    IF single_point_index = 0 THEN
        fin_str = mysql._process_for_string_number_datetime(ori_str);
    ELSE
        -- TODO:
        -- '240111110101091.132'  ->  '2401-11-11 01:01:09.000000'
        -- '24011111010109.1.132' ->  '2401-11-11 01:01:09.100000'
        -- '24011111.010109.1132' ->  '2401-11-11 01:01:09.113200'
        ori_len_before_point := single_point_index - 1;
        fin_str := mysql._process_for_string_number_datetime(SUBSTRING(ori_str, 1, ori_len_before_point));
        IF fin_str IS NOT NULL THEN
            IF single_point_index != ori_len THEN
                -- Keep the fractional seconds after the decimal point.
                fin_str := concat(fin_str, SUBSTRING(ori_str, single_point_index));
            END IF;
        END IF;
    END IF;

    RETURN fin_str;
END
$$;

-- Parse a quoted date or datetime such as '2022-10-10 13:45:20.123456'.
CREATE OR REPLACE FUNCTION mysql._normalize_delimited_datetime_text(text)
    RETURNS text LANGUAGE plpgsql VOLATILE AS $$
DECLARE
    ori_str text := $1;
    ori_len int;
    fin_str text;
    single_point_index int;
BEGIN
    ori_len := char_length(ori_str);
    single_point_index := POSITION('.' IN ori_str);

    IF single_point_index = ori_len THEN
        fin_str := SUBSTRING(ori_str, 1, single_point_index - 1);
    ELSE
        fin_str := ori_str;
    END IF;

    RETURN fin_str;
END
$$;

-- Accept quoted dates and datetimes in either delimited or compact form.
CREATE OR REPLACE FUNCTION mysql._normalize_datetime_text(text)
    RETURNS text LANGUAGE plpgsql VOLATILE STRICT AS $$
DECLARE
    ori_str text := $1;
    ori_len int;
    fin_str text;
BEGIN
    ori_len := char_length(ori_str);

    IF POSITION('-' IN ori_str) = 0 AND POSITION('/' IN ori_str) = 0 AND POSITION(':' IN ori_str) = 0 AND POSITION('..' IN ori_str) = 0 THEN
        fin_str := mysql._normalize_compact_datetime_text(ori_str);
    ELSE
        fin_str := mysql._normalize_delimited_datetime_text(ori_str);
    END IF;

    RETURN fin_str;
END
$$;

-- Parse a numeric datetime literal without fractional seconds.
CREATE OR REPLACE FUNCTION mysql._process_for_number_datetime(text)
    RETURNS text LANGUAGE plpgsql VOLATILE STRICT AS $$
DECLARE
    ori_str text := $1;
    ori_len int := char_length($1);
    fin_str text;
    tm_date text;
    tm_time text;
BEGIN
    IF ori_len <= 8 THEN
        -- Date only.
        fin_str := mysql._date_padding(ori_str);
    ELSE
        -- The last six digits carry the time.
        tm_date := mysql._date_padding(SUBSTRING(ori_str, 1, ori_len - 6));
        IF tm_date IS NOT NULL THEN
            tm_time := SUBSTRING(ori_str, ori_len - 6 + 1);
            fin_str := concat(tm_date, tm_time);
        ELSE
            fin_str := NULL;
        END IF;
    END IF;

    RETURN fin_str;
END
$$;

-- The input is a numeric literal converted to text, such as '20221010134520.123456'.
CREATE OR REPLACE FUNCTION mysql._normalize_numeric_datetime(text)
    RETURNS text LANGUAGE plpgsql VOLATILE STRICT AS $$
DECLARE
    ori_str text := $1;
    ori_len int;
    ori_len_before_point int;
    fin_str text;
    fin_len int;
    single_point_index int;
BEGIN
    ori_len := char_length(ori_str);
    single_point_index := POSITION('.' IN ori_str);

    IF single_point_index = 0 THEN
        fin_str := mysql._process_for_number_datetime(ori_str);
    ELSE
        ori_len_before_point := single_point_index - 1;
        fin_str := mysql._process_for_number_datetime(SUBSTRING(ori_str, 1, ori_len_before_point));
        fin_len := char_length(fin_str);

        IF fin_str IS NOT NULL AND (fin_len = 12 OR fin_len = 14) THEN
            IF single_point_index != ori_len THEN
                -- Append the fractional seconds.
                fin_str := concat(fin_str, SUBSTRING(ori_str, single_point_index));
            END IF;
        END IF;
    END IF;

    RETURN fin_str;
END
$$;

CREATE OR REPLACE FUNCTION mysql.numeric_timestamp(numeric)
    RETURNS timestamp LANGUAGE plpgsql VOLATILE STRICT AS $$
DECLARE
    ori_str text := $1::text;
    ori_len int;
    ori_len_before_point int;
    fin_str text;
    fin_len int;
    single_point_index int;
BEGIN
    ori_len := char_length(ori_str);
    single_point_index := POSITION('.' IN ori_str);

    IF single_point_index = 0 THEN
        fin_str := mysql._process_for_number_datetime(ori_str);
    ELSE
        ori_len_before_point := single_point_index - 1;
        fin_str := mysql._process_for_number_datetime(SUBSTRING(ori_str, 1, ori_len_before_point));
        fin_len := char_length(fin_str);

        IF fin_str IS NOT NULL AND (fin_len = 12 OR fin_len = 14) THEN
            IF single_point_index != ori_len THEN
                -- Append the fractional seconds.
                fin_str := concat(fin_str, SUBSTRING(ori_str, single_point_index));
            END IF;
        END IF;
    END IF;

    RETURN fin_str;
END
$$;

-- CREATE OR REPLACE FUNCTION mysql.booleaneqbigint(pg_catalog.bool, bigint) RETURNS pg_catalog.bool
--     LANGUAGE plpgsql AS $$
-- BEGIN
--     IF ($1 IS NULL) OR ($2 IS NULL) THEN
--         RETURN NULL;
--     END IF;
--
--     IF $1 THEN
--         IF $2 = 1 THEN
--             RETURN TRUE;
--         ELSE
--             RETURN FALSE;
--         END IF;
--     ELSE
--         IF $2 = 0 THEN
--             RETURN TRUE;
--         ELSE
--             RETURN FALSE;
--         END IF;
--     END IF;
-- END
-- $$;

-- TIME_FORMAT()
CREATE OR REPLACE FUNCTION mysql.time_format(time, text)
    RETURNS text LANGUAGE plpgsql IMMUTABLE STRICT AS $$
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
        c := SUBSTRING($2 FROM i FOR 1);
        -- If it's a '%' and not the last character then process it as a placeholder
        IF c = '%' AND i != len THEN
            n := (SUBSTRING($2 FROM (i + 1) FOR 1))::character;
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
            IF res IS NOT NULL THEN
                --temp := temp operator(pg_catalog.||) res;
                temp := pg_catalog.concat(temp, res);
                i := i + 2;
            ELSE
                i := i + 1;
            END IF;
        ELSE
            -- Otherwise just append the character to the string
            --temp = temp operator(pg_catalog.||) c;
            temp := pg_catalog.concat(temp, c);
            i := i + 1;
        END IF;
    END LOOP;
    RETURN temp;
END
$$;
-- CREATE OR REPLACE FUNCTION mysql.time_format(timestamp, text) RETURNS text
--     LANGUAGE sql IMMUTABLE STRICT AS $$ SELECT mysql.time_format($1::time::pg_catalog.interval, $2) $$;
-- CREATE OR REPLACE FUNCTION mysql.time_format(text, text) RETURNS text
--     LANGUAGE sql IMMUTABLE STRICT AS $$ SELECT mysql.time_format($1::pg_catalog.interval, $2) $$;

CREATE OR REPLACE FUNCTION mysql.maketime(integer, integer, numeric)
    RETURNS time LANGUAGE sql IMMUTABLE STRICT AS $$
    --select ($1 operator(pg_catalog.||) ':' operator(pg_catalog.||) $2 operator(pg_catalog.||) ':' operator(pg_catalog.||) $3)::time(6)
    SELECT pg_catalog.concat($1, ':', $2, ':', $3)::time(6)
$$;

CREATE OR REPLACE FUNCTION mysql.datediff(numeric, text)
    RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT mysql._normalize_numeric_datetime($1::text)::date - $2::date
$$;

CREATE OR REPLACE FUNCTION mysql.datediff(text, numeric)
    RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT $1::date - mysql._normalize_numeric_datetime($2::text)::date
$$;

CREATE OR REPLACE FUNCTION mysql.quarter(numeric)
    RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT (EXTRACT(quarter FROM mysql._normalize_numeric_datetime($1::text)::date))::integer
$$;

CREATE OR REPLACE FUNCTION mysql.timediff(text, text) RETURNS text
    LANGUAGE C IMMUTABLE STRICT PARALLEL SAFE AS '$libdir/pg_mysql', 'mys_timediff_text';

CREATE OR REPLACE FUNCTION mysql.timediff(time, time)
    RETURNS text LANGUAGE sql IMMUTABLE STRICT PARALLEL SAFE AS $$
    SELECT mysql.timediff($1::text, $2::text)
$$;

CREATE OR REPLACE FUNCTION mysql.timediff(timestamp, timestamp) RETURNS text
    LANGUAGE C IMMUTABLE STRICT PARALLEL SAFE AS '$libdir/pg_mysql', 'mys_timediff_timestamp';

-- A full datetime such as '2023-06-13 12:43:56' should retain its date.
CREATE OR REPLACE FUNCTION mysql.addtime(timestamp, text) RETURNS timestamp
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'mys_addtime_timestamp_text';

CREATE OR REPLACE FUNCTION mysql.addtime(time, text)
    RETURNS time LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT mysql.addtime($1::text, $2)::time(6)
$$;

CREATE OR REPLACE FUNCTION mysql.addtime(text, time)
    RETURNS text LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT mysql.addtime($1, $2::text)
$$;

CREATE OR REPLACE FUNCTION mysql.addtime(timestamp, time) RETURNS timestamp
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'mys_addtime_timestamp_time';

CREATE OR REPLACE FUNCTION mysql.addtime(time, time)
    RETURNS time LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT mysql.addtime($1::text, $2::text)::time(6)
$$;

CREATE OR REPLACE FUNCTION mysql.addtime(text, text) RETURNS text
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'addtime';

CREATE OR REPLACE FUNCTION mysql.subtime(text, time)
    RETURNS text LANGUAGE sql IMMUTABLE STRICT AS $$
    --SELECT $1 - mysql.convert_to_time_format($2)::pg_catalog.interval
    SELECT mysql.subtime($1, $2::text)
$$;

CREATE OR REPLACE FUNCTION mysql.subtime(timestamp, time) RETURNS timestamp
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'mys_subtime_timestamp_time';

CREATE OR REPLACE FUNCTION mysql.subtime(time, time)
    RETURNS time LANGUAGE sql IMMUTABLE STRICT AS $$
    --SELECT $1 - mysql.convert_to_time_format($2)::pg_catalog.interval
    SELECT mysql.subtime($1::text, $2::text)::time(6)
$$;

CREATE OR REPLACE FUNCTION mysql.subtime(text, text) RETURNS text
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'subtime';

CREATE OR REPLACE FUNCTION mysql.last_day(numeric) RETURNS date LANGUAGE plpgsql AS $$
DECLARE
    dt date;
BEGIN
    dt = mysql._normalize_numeric_datetime($1::text)::date;
    RETURN mysql.last_day(dt);
EXCEPTION
    WHEN OTHERS THEN
        RETURN NULL;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.period_diff(integer, integer)
    RETURNS integer LANGUAGE plpgsql IMMUTABLE STRICT AS $$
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
$$;

CREATE OR REPLACE FUNCTION mysql.period_add(integer, integer)
    RETURNS text LANGUAGE plpgsql IMMUTABLE STRICT AS $$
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
        baseyear := SUBSTRING(period FROM 1 FOR 2);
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
    RETURN pg_catalog.concat(pg_catalog.lpad(EXTRACT(YEAR FROM base)::text, 4, '0'), pg_catalog.lpad(EXTRACT(MONTH FROM base)::text, 2, '0'));
END
$$;

-- PostgreSQL needs a separator in a packed YYYYMMDDhhmmss[.fraction].
CREATE OR REPLACE FUNCTION mysql.unix_timestamp(text)
    RETURNS numeric LANGUAGE sql STABLE STRICT
    RETURN mysql.unix_timestamp(pg_catalog.regexp_replace(
        $1, '^([0-9]{8})([0-9]{6}(?:[.][0-9]+)?)$', E'\\1 \\2')::pg_catalog.timestamp);

CREATE OR REPLACE FUNCTION mysql.unix_timestamp(numeric)
    RETURNS numeric LANGUAGE sql STABLE STRICT
    RETURN mysql.unix_timestamp(mysql._normalize_numeric_datetime($1::text));

CREATE OR REPLACE FUNCTION mysql.date(numeric) RETURNS date LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    fin_str text;
    rt date;
BEGIN
    fin_str := mysql._normalize_numeric_datetime($1::text);
    rt := (SELECT fin_str::date);

    RETURN rt;
END
$$;

CREATE OR REPLACE FUNCTION mysql.utc_date() RETURNS date LANGUAGE sql STABLE AS $$
    SELECT (pg_catalog.statement_timestamp() AT TIME ZONE 'UTC')::date
$$;

CREATE OR REPLACE FUNCTION mysql.utc_time() RETURNS time LANGUAGE sql STABLE AS $$
    SELECT (mysql._statement_timestamp(0) AT TIME ZONE 'UTC')::time(0)
$$;
CREATE OR REPLACE FUNCTION mysql.utc_time(IN prec int) RETURNS time LANGUAGE sql STABLE AS $$
    SELECT (mysql._statement_timestamp($1) AT TIME ZONE 'UTC')::time(6)
$$;
CREATE OR REPLACE FUNCTION mysql.utc_timestamp() RETURNS timestamp LANGUAGE sql STABLE AS $$
    SELECT (mysql._statement_timestamp(0) AT TIME ZONE 'UTC')::timestamp(0)
$$;
CREATE OR REPLACE FUNCTION mysql.utc_timestamp(IN prec int) RETURNS timestamp LANGUAGE sql STABLE AS $$
    SELECT (mysql._statement_timestamp($1) AT TIME ZONE 'UTC')::timestamp(6)
$$;
CREATE OR REPLACE FUNCTION mysql.curtime(IN prec int) RETURNS time LANGUAGE sql STABLE AS $$
    SELECT mysql._statement_timestamp($1)::time(6)
$$;

CREATE OR REPLACE FUNCTION mysql.to_days(pg_catalog.text)
    RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT ($1::date - '2000-01-01'::date) + 730485
$$;

CREATE OR REPLACE FUNCTION mysql.to_days(timestamp without time zone)
    RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT ($1::date - '2000-01-01'::date) + 730485
$$;

CREATE OR REPLACE FUNCTION mysql.addtime(timestamp, pg_catalog.float8)
    RETURNS pg_catalog.timestamp LANGUAGE plpgsql IMMUTABLE STRICT AS $$
BEGIN
    RETURN mysql.addtime($1, $2::text);
END
$$;

CREATE OR REPLACE FUNCTION mysql.addtime(time, pg_catalog.float8)
    RETURNS pg_catalog.time LANGUAGE plpgsql IMMUTABLE STRICT AS $$
BEGIN
    RETURN mysql.addtime($1, $2::text);
END
$$;

CREATE OR REPLACE FUNCTION mysql.addtime(pg_catalog.text, pg_catalog.float8)
    RETURNS pg_catalog.text LANGUAGE plpgsql IMMUTABLE STRICT AS $$
BEGIN
    RETURN mysql.addtime($1, $2::text);
END
$$;

CREATE OR REPLACE FUNCTION mysql.subtime(timestamp, pg_catalog.float8)
    RETURNS pg_catalog.timestamp LANGUAGE plpgsql IMMUTABLE STRICT AS $$
BEGIN
    RETURN mysql.subtime($1, $2::text);
END
$$;

CREATE OR REPLACE FUNCTION mysql.subtime(time, pg_catalog.float8)
    RETURNS pg_catalog.time LANGUAGE plpgsql IMMUTABLE STRICT AS $$
BEGIN
    RETURN mysql.subtime($1, $2::text);
END
$$;

CREATE OR REPLACE FUNCTION mysql.subtime(pg_catalog.text, pg_catalog.float8)
    RETURNS pg_catalog.text LANGUAGE plpgsql IMMUTABLE STRICT AS $$
BEGIN
    RETURN mysql.subtime($1, $2::text);
END
$$;

CREATE OR REPLACE FUNCTION mysql."extract"(text, text)
    RETURNS numeric LANGUAGE plpgsql IMMUTABLE STRICT AS $$
BEGIN
    RETURN mysql."extract"($1, $2::timestamp);
END
$$;

CREATE OR REPLACE FUNCTION mysql.timestampdiff(unit text, ts1 text, ts2 text)
    RETURNS bigint LANGUAGE plpgsql IMMUTABLE STRICT AS $$
BEGIN
    RETURN mysql.timestampdiff($1, $2::pg_catalog.timestamp, $3::pg_catalog.timestamp);
END
$$;

CREATE OR REPLACE FUNCTION mysql.timestamp(text, text)
    RETURNS timestamp without time zone LANGUAGE plpgsql IMMUTABLE STRICT AS $$
DECLARE
    ts pg_catalog.timestamp;
    tm pg_catalog.time;
BEGIN
    ts := $1::pg_catalog.timestamp;
    tm := $2::pg_catalog.time;
    RETURN ts + tm;
END
$$;

CREATE OR REPLACE FUNCTION mysql.datediff(timestamp without time zone, text)
    RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT $1::date - $2::date
$$;

CREATE OR REPLACE FUNCTION mysql.datediff(text, timestamp without time zone)
    RETURNS integer LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT $1::date - $2::date
$$;

CREATE OR REPLACE FUNCTION mysql.date_format(text, text)
    RETURNS text LANGUAGE sql STABLE STRICT AS $$
    SELECT mysql.date_format($1::timestamp without time zone, $2)
$$;

SET LOCAL search_path = pg_catalog;

-- Calendar operations consume a local wall clock. Keep the conversion local
-- to MySQL functions so other PostgreSQL calls retain their normal coercions.
CREATE FUNCTION mysql.day(pg_catalog.timestamptz) RETURNS pg_catalog.int4
    LANGUAGE sql STABLE STRICT RETURN mysql.day($1::pg_catalog.timestamp);
CREATE FUNCTION mysql.dayname(pg_catalog.timestamptz) RETURNS pg_catalog.text
    LANGUAGE sql STABLE STRICT RETURN mysql.dayname($1::pg_catalog.timestamp);
CREATE FUNCTION mysql.dayofmonth(pg_catalog.timestamptz) RETURNS pg_catalog.int4
    LANGUAGE sql STABLE STRICT RETURN mysql.dayofmonth($1::pg_catalog.timestamp);
CREATE FUNCTION mysql.dayofweek(pg_catalog.timestamptz) RETURNS pg_catalog.int4
    LANGUAGE sql STABLE STRICT RETURN mysql.dayofweek($1::pg_catalog.timestamp);
CREATE FUNCTION mysql.dayofyear(pg_catalog.timestamptz) RETURNS pg_catalog.int4
    LANGUAGE sql STABLE STRICT RETURN mysql.dayofyear($1::pg_catalog.timestamp);
CREATE FUNCTION mysql.hour(pg_catalog.timestamptz) RETURNS pg_catalog.int4
    LANGUAGE sql STABLE STRICT RETURN mysql.hour($1::pg_catalog.timestamp);
CREATE FUNCTION mysql.microsecond(pg_catalog.timestamptz) RETURNS pg_catalog.int4
    LANGUAGE sql STABLE STRICT RETURN mysql.microsecond($1::pg_catalog.timestamp);
CREATE FUNCTION mysql.minute(pg_catalog.timestamptz) RETURNS pg_catalog.int4
    LANGUAGE sql STABLE STRICT RETURN mysql.minute($1::pg_catalog.timestamp);
CREATE FUNCTION mysql.month(pg_catalog.timestamptz) RETURNS pg_catalog.int4
    LANGUAGE sql STABLE STRICT RETURN mysql.month($1::pg_catalog.timestamp);
CREATE FUNCTION mysql.monthname(pg_catalog.timestamptz) RETURNS pg_catalog.text
    LANGUAGE sql STABLE STRICT RETURN mysql.monthname($1::pg_catalog.timestamp);
CREATE FUNCTION mysql.quarter(pg_catalog.timestamptz) RETURNS pg_catalog.int4
    LANGUAGE sql STABLE STRICT RETURN mysql.quarter($1::pg_catalog.timestamp);
CREATE FUNCTION mysql.second(pg_catalog.timestamptz) RETURNS pg_catalog.int4
    LANGUAGE sql STABLE STRICT RETURN mysql.second($1::pg_catalog.timestamp);
CREATE FUNCTION mysql.time_to_sec(pg_catalog.timestamptz) RETURNS pg_catalog.int8
    LANGUAGE sql STABLE STRICT RETURN mysql.time_to_sec($1::pg_catalog.timestamp);
CREATE FUNCTION mysql.to_days(pg_catalog.timestamptz) RETURNS pg_catalog.int4
    LANGUAGE sql STABLE STRICT RETURN mysql.to_days($1::pg_catalog.timestamp);
CREATE FUNCTION mysql.week(pg_catalog.timestamptz) RETURNS pg_catalog.int4
    LANGUAGE sql STABLE STRICT RETURN mysql.week($1::pg_catalog.timestamp);
CREATE FUNCTION mysql.weekday(pg_catalog.timestamptz) RETURNS pg_catalog.int4
    LANGUAGE sql STABLE STRICT RETURN mysql.weekday($1::pg_catalog.timestamp);
CREATE FUNCTION mysql.weekofyear(pg_catalog.timestamptz) RETURNS pg_catalog.int4
    LANGUAGE sql STABLE STRICT RETURN mysql.weekofyear($1::pg_catalog.timestamp);
CREATE FUNCTION mysql.year(pg_catalog.timestamptz) RETURNS pg_catalog.int4
    LANGUAGE sql STABLE STRICT RETURN mysql.year($1::pg_catalog.timestamp);
CREATE FUNCTION mysql.yearweek(pg_catalog.timestamptz) RETURNS pg_catalog.int4
    LANGUAGE sql STABLE STRICT RETURN mysql.yearweek($1::pg_catalog.timestamp);
CREATE FUNCTION mysql.week(pg_catalog.timestamptz, pg_catalog.int4) RETURNS pg_catalog.int4
    LANGUAGE sql STABLE STRICT RETURN mysql.week($1::pg_catalog.timestamp, $2);
CREATE FUNCTION mysql.yearweek(pg_catalog.timestamptz, pg_catalog.int4) RETURNS pg_catalog.int4
    LANGUAGE sql STABLE STRICT RETURN mysql.yearweek($1::pg_catalog.timestamp, $2);
CREATE FUNCTION mysql.date_add(pg_catalog.timestamptz, pg_catalog.interval) RETURNS pg_catalog.timestamp
    LANGUAGE sql STABLE STRICT RETURN mysql.date_add($1::pg_catalog.timestamp, $2);
CREATE FUNCTION mysql.date_sub(pg_catalog.timestamptz, pg_catalog.interval) RETURNS pg_catalog.timestamp
    LANGUAGE sql STABLE STRICT RETURN mysql.date_sub($1::pg_catalog.timestamp, $2);
CREATE FUNCTION mysql.adddate(pg_catalog.timestamptz, pg_catalog.interval) RETURNS pg_catalog.timestamp
    LANGUAGE sql STABLE STRICT RETURN mysql.adddate($1::pg_catalog.timestamp, $2);
CREATE FUNCTION mysql.adddate(pg_catalog.timestamptz, pg_catalog.int4) RETURNS pg_catalog.timestamp
    LANGUAGE sql STABLE STRICT RETURN mysql.adddate($1::pg_catalog.timestamp, $2);
CREATE FUNCTION mysql.subdate(pg_catalog.timestamptz, pg_catalog.interval) RETURNS pg_catalog.timestamp
    LANGUAGE sql STABLE STRICT RETURN mysql.subdate($1::pg_catalog.timestamp, $2);
CREATE FUNCTION mysql.subdate(pg_catalog.timestamptz, pg_catalog.int4) RETURNS pg_catalog.timestamp
    LANGUAGE sql STABLE STRICT RETURN mysql.subdate($1::pg_catalog.timestamp, $2);
CREATE FUNCTION mysql.addtime(pg_catalog.timestamptz, pg_catalog.time) RETURNS pg_catalog.timestamp
    LANGUAGE sql STABLE STRICT RETURN mysql.addtime($1::pg_catalog.timestamp, $2);
CREATE FUNCTION mysql.addtime(pg_catalog.timestamptz, pg_catalog.text) RETURNS pg_catalog.timestamp
    LANGUAGE sql STABLE STRICT RETURN mysql.addtime($1::pg_catalog.timestamp, $2);
CREATE FUNCTION mysql.addtime(pg_catalog.timestamptz, pg_catalog.float8) RETURNS pg_catalog.timestamp
    LANGUAGE sql STABLE STRICT RETURN mysql.addtime($1::pg_catalog.timestamp, $2);
CREATE FUNCTION mysql.subtime(pg_catalog.timestamptz, pg_catalog.time) RETURNS pg_catalog.timestamp
    LANGUAGE sql STABLE STRICT RETURN mysql.subtime($1::pg_catalog.timestamp, $2);
CREATE FUNCTION mysql.subtime(pg_catalog.timestamptz, pg_catalog.text) RETURNS pg_catalog.timestamp
    LANGUAGE sql STABLE STRICT RETURN mysql.subtime($1::pg_catalog.timestamp, $2);
CREATE FUNCTION mysql.subtime(pg_catalog.timestamptz, pg_catalog.float8) RETURNS pg_catalog.timestamp
    LANGUAGE sql STABLE STRICT RETURN mysql.subtime($1::pg_catalog.timestamp, $2);
CREATE FUNCTION mysql.timestampadd(pg_catalog.text, pg_catalog.int4, pg_catalog.timestamptz) RETURNS pg_catalog.timestamp
    LANGUAGE sql STABLE STRICT RETURN mysql.timestampadd($1, $2, $3::pg_catalog.timestamp);
CREATE FUNCTION mysql.convert_tz(pg_catalog.timestamptz, pg_catalog.text, pg_catalog.text) RETURNS pg_catalog.timestamp
    LANGUAGE sql STABLE STRICT RETURN mysql.convert_tz($1::pg_catalog.timestamp, $2, $3);
CREATE FUNCTION mysql.datediff(pg_catalog.timestamptz, pg_catalog.timestamptz) RETURNS pg_catalog.int4
    LANGUAGE sql STABLE STRICT RETURN mysql.datediff($1::pg_catalog.timestamp, $2::pg_catalog.timestamp);
CREATE FUNCTION mysql.datediff(pg_catalog.timestamp, pg_catalog.timestamptz) RETURNS pg_catalog.int4
    LANGUAGE sql STABLE STRICT RETURN mysql.datediff($1, $2::pg_catalog.timestamp);
CREATE FUNCTION mysql.datediff(pg_catalog.timestamptz, pg_catalog.timestamp) RETURNS pg_catalog.int4
    LANGUAGE sql STABLE STRICT RETURN mysql.datediff($1::pg_catalog.timestamp, $2);
CREATE FUNCTION mysql.datediff(pg_catalog.timestamptz, pg_catalog.text) RETURNS pg_catalog.int4
    LANGUAGE sql STABLE STRICT RETURN mysql.datediff($1::pg_catalog.timestamp, $2);
CREATE FUNCTION mysql.datediff(pg_catalog.text, pg_catalog.timestamptz) RETURNS pg_catalog.int4
    LANGUAGE sql STABLE STRICT RETURN mysql.datediff($1, $2::pg_catalog.timestamp);
CREATE FUNCTION mysql.timediff(pg_catalog.timestamptz, pg_catalog.timestamptz) RETURNS pg_catalog.text
    LANGUAGE sql STABLE STRICT RETURN mysql.timediff($1::pg_catalog.timestamp, $2::pg_catalog.timestamp);
CREATE FUNCTION mysql.timediff(pg_catalog.timestamp, pg_catalog.timestamptz) RETURNS pg_catalog.text
    LANGUAGE sql STABLE STRICT RETURN mysql.timediff($1, $2::pg_catalog.timestamp);
CREATE FUNCTION mysql.timediff(pg_catalog.timestamptz, pg_catalog.timestamp) RETURNS pg_catalog.text
    LANGUAGE sql STABLE STRICT RETURN mysql.timediff($1::pg_catalog.timestamp, $2);
CREATE FUNCTION mysql.timediff(pg_catalog.timestamptz, pg_catalog.text) RETURNS pg_catalog.text
    LANGUAGE sql STABLE STRICT RETURN mysql.timediff($1::pg_catalog.timestamp, $2::pg_catalog.timestamp);
CREATE FUNCTION mysql.timediff(pg_catalog.text, pg_catalog.timestamptz) RETURNS pg_catalog.text
    LANGUAGE sql STABLE STRICT RETURN mysql.timediff($1::pg_catalog.timestamp, $2::pg_catalog.timestamp);
CREATE FUNCTION mysql.timestampdiff(pg_catalog.text, pg_catalog.timestamptz, pg_catalog.timestamptz) RETURNS pg_catalog.int8
    LANGUAGE sql STABLE STRICT RETURN mysql.timestampdiff($1, $2::pg_catalog.timestamp, $3::pg_catalog.timestamp);
CREATE FUNCTION mysql.timestampdiff(pg_catalog.text, pg_catalog.timestamp, pg_catalog.timestamptz) RETURNS pg_catalog.int8
    LANGUAGE sql STABLE STRICT RETURN mysql.timestampdiff($1, $2, $3::pg_catalog.timestamp);
CREATE FUNCTION mysql.timestampdiff(pg_catalog.text, pg_catalog.timestamptz, pg_catalog.timestamp) RETURNS pg_catalog.int8
    LANGUAGE sql STABLE STRICT RETURN mysql.timestampdiff($1, $2::pg_catalog.timestamp, $3);
CREATE FUNCTION mysql.timestampdiff(pg_catalog.text, pg_catalog.timestamptz, pg_catalog.text) RETURNS pg_catalog.int8
    LANGUAGE sql STABLE STRICT RETURN mysql.timestampdiff($1, $2::pg_catalog.timestamp, $3::pg_catalog.timestamp);
CREATE FUNCTION mysql.timestampdiff(pg_catalog.text, pg_catalog.text, pg_catalog.timestamptz) RETURNS pg_catalog.int8
    LANGUAGE sql STABLE STRICT RETURN mysql.timestampdiff($1, $2::pg_catalog.timestamp, $3::pg_catalog.timestamp);
