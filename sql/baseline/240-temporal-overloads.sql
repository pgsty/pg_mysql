CREATE OR REPLACE FUNCTION mysql.timestampadd(text, integer, timestamp without time zone)
RETURNS timestamp without time zone
AS
$$
    --SELECT $3 + ($2 operator(pg_catalog.||) ' ' operator(pg_catalog.||) $1)::pg_catalog.interval
    SELECT $3 + pg_catalog.concat($2, ' ', $1)::pg_catalog.interval
$$
IMMUTABLE STRICT LANGUAGE SQL;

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

CREATE OR REPLACE FUNCTION mysql.time_format(pg_catalog.interval, text)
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
            WHEN n =# 'd' THEN '0'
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
            WHEN n =# 'm' THEN '0'
            WHEN n =# 'p' THEN pg_catalog.to_char($1, 'AM')
            --WHEN n =# 'r' THEN pg_catalog.lpad((pg_catalog.to_char($1, 'HH12')::integer % 12)::text, 2, '0')
            --    operator(pg_catalog.||)
            --    pg_catalog.to_char($1, ':MI:SS ')
            --    operator(pg_catalog.||)
            --    CASE WHEN pg_catalog.to_char($1, 'FMHH24')::integer <= 11 THEN 'AM' ELSE 'PM' END
            WHEN n =# 'r' THEN pg_catalog.concat(
                pg_catalog.lpad((pg_catalog.to_char($1, 'HH12')::integer % 12)::text, 2, '0'),
                pg_catalog.to_char($1, ':MI:SS '),
                (CASE WHEN pg_catalog.to_char($1, 'FMHH24')::integer <= 11 THEN 'AM' ELSE 'PM' END))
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
            WHEN n =# 'Y' THEN '0'
            WHEN n =# 'y' THEN '0'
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

CREATE OR REPLACE FUNCTION mysql.maketime(integer, integer, integer)
RETURNS pg_catalog.interval
AS
$$
    --select ($1 operator(pg_catalog.||) ':' operator(pg_catalog.||) $2 operator(pg_catalog.||) ':' operator(pg_catalog.||) $3)::pg_catalog.interval
    select pg_catalog.concat($1, ':', $2, ':', $3)::pg_catalog.interval
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.convert_tz(timestamp, text, text)
RETURNS timestamp
AS
$$
    SELECT
        CASE WHEN POSITION(':' IN $3) = 0 THEN
            --($1 operator(pg_catalog.||) ' ' operator(pg_catalog.||) $2)::timestamp with time zone AT TIME ZONE $3
            pg_catalog.concat($1, ' ', $2)::timestamp with time zone AT TIME ZONE $3
        ELSE
            --($1 operator(pg_catalog.||) ' ' operator(pg_catalog.||) $2)::timestamp with time zone AT TIME ZONE $3::pg_catalog.interval
            pg_catalog.concat($1, ' ', $2)::timestamp with time zone AT TIME ZONE $3::pg_catalog.interval
        END
$$
IMMUTABLE STRICT LANGUAGE SQL;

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
        --base := (baseyear operator(pg_catalog.||) '-' operator(pg_catalog.||) SUBSTRING(period FROM 3) operator(pg_catalog.||) '-01')::date;
        base := pg_catalog.concat(baseyear, '-', SUBSTRING(period FROM 3), '-01')::date;
    ELSIF pg_catalog.length(period) = 6 THEN
    --base := (SUBSTRING(period FROM 1 FOR 4) operator(pg_catalog.||) '-' operator(pg_catalog.||) SUBSTRING(period FROM 5) operator(pg_catalog.||) '-01')::date;
    base := pg_catalog.concat(SUBSTRING(period FROM 1 FOR 4), '-', SUBSTRING(period FROM 5), '-01')::date;
    ELSE
        RETURN NULL;
    END IF;

    base := base + ('1 month'::pg_catalog.interval * $2);
    RETURN pg_catalog.lpad(extract(year from base)::text, 4, '0') operator(pg_catalog.||) pg_catalog.lpad(extract(month from base)::text, 2, '0');
END
$$
IMMUTABLE STRICT LANGUAGE PLPGSQL;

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

drop function if exists mysql.maketime(integer, integer, integer);
CREATE OR REPLACE FUNCTION mysql.maketime(integer, integer, numeric)
RETURNS time
AS
$$
    --select ($1 operator(pg_catalog.||) ':' operator(pg_catalog.||) $2 operator(pg_catalog.||) ':' operator(pg_catalog.||) $3)::time(6)
    select pg_catalog.concat($1, ':', $2, ':', $3)::time(6)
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

