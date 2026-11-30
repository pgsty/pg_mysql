drop function if exists mysql.load_file(text) cascade;
create or replace function mysql.load_file(text)
returns text
AS
$$
BEGIN
    return pg_catalog.pg_read_file($1);
END;
$$
VOLATILE STRICT LANGUAGE plpgsql;
REVOKE ALL ON FUNCTION mysql.load_file(text) FROM PUBLIC;

DROP FUNCTION IF EXISTS period_diff(integer, integer) cascade;
DROP FUNCTION IF EXISTS mysql.period_diff(integer, integer) cascade;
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

DROP FUNCTION IF EXISTS period_add(integer, integer) cascade;
DROP FUNCTION IF EXISTS mysql.period_add(integer, integer) cascade;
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

DROP FUNCTION IF EXISTS mysql.unix_timestamp(text) cascade;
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

DROP FUNCTION IF EXISTS mysql.unix_timestamp(numeric);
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

DROP FUNCTION IF EXISTS mysql.date(numeric) cascade;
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

DROP FUNCTION IF EXISTS mysql.utc_date() cascade;
CREATE OR REPLACE FUNCTION mysql.utc_date()
RETURNS date
AS
$$
    SELECT (CURRENT_TIMESTAMP::pg_catalog.timestamptz AT TIME ZONE 'UTC')::date
$$
STABLE LANGUAGE SQL;

DROP FUNCTION IF EXISTS mysql.utc_time() cascade;
CREATE OR REPLACE FUNCTION mysql.utc_time()
RETURNS time
AS
$$
    SELECT (CURRENT_TIMESTAMP::pg_catalog.timestamptz AT TIME ZONE 'UTC')::time(0)
$$
STABLE LANGUAGE SQL;

DROP FUNCTION IF EXISTS mysql.utc_time(in prec int) cascade;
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

DROP FUNCTION IF EXISTS mysql.utc_timestamp() cascade;
CREATE OR REPLACE FUNCTION mysql.utc_timestamp()
RETURNS timestamp
AS
$$
    SELECT (CURRENT_TIMESTAMP::pg_catalog.timestamptz AT TIME ZONE 'UTC')::timestamp(0)
$$
STABLE LANGUAGE SQL;

DROP FUNCTION IF EXISTS mysql.utc_timestamp(in prec int) cascade;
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

DROP FUNCTION IF EXISTS mysql.curtime(in prec int) cascade;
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

