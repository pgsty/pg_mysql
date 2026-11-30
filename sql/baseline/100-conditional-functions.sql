CREATE OR REPLACE FUNCTION mysql.isnull(mysql.smallint)
RETURNS int
AS
$$
DECLARE
    ret int;
BEGIN
    --if coalesce(val, -702584691) = -702584691 then
    if $1 is null then
        ret = 1;
    else
        ret = 0;
    end if;

    return ret;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.isnull(val int)
RETURNS int
AS
$$
DECLARE
    ret int;
BEGIN
    --if coalesce(val, -702584691) = -702584691 then
    if $1 is null then
        ret = 1;
    else
        ret = 0;
    end if;

    return ret;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.isnull(bigint)
RETURNS int
AS
$$
DECLARE
    ret int;
BEGIN
    --if coalesce(val, -702584691) = -702584691 then
    if $1 is null then
        ret = 1;
    else
        ret = 0;
    end if;

    return ret;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.isnull(mysql.real)
RETURNS int
AS
$$
DECLARE
    ret int;
BEGIN
    --if coalesce(val, -702584691) = -702584691 then
    if $1 is null then
        ret = 1;
    else
        ret = 0;
    end if;

    return ret;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.isnull(val numeric)
RETURNS int
AS
$$
DECLARE
    ret int;
BEGIN
    --if coalesce(val, -702584691) = -702584691 then
    if $1 is null then
        ret = 1;
    else
        ret = 0;
    end if;

    return ret;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.isnull(val char)
RETURNS int
AS
$$
DECLARE
    ret int;
BEGIN
    --if coalesce(val, '-702584691') = '-702584691' then
    if $1 is null then
        ret = 1;
    else
        ret = 0;
    end if;

    return ret;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.isnull(val varchar)
RETURNS int
AS
$$
DECLARE
    ret int;
BEGIN
    --if coalesce(val, '-702584691') = '-702584691' then
    if $1 is null then
        ret = 1;
    else
        ret = 0;
    end if;

    return ret;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.isnull(val text)
RETURNS int
AS
$$
DECLARE
    ret int;
BEGIN
    --if coalesce(val, '-702584691') = '-702584691' then
    if $1 is null then
        ret = 1;
    else
        ret = 0;
    end if;

    return ret;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.isnull(val date)
RETURNS int
AS
$$
DECLARE
    ret int;
BEGIN
    ---if coalesce(val, '1000-02-01') = '1000-02-01' then
    if $1 is null then
        ret = 1;
    else
        ret = 0;
    end if;

    return ret;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.isnull(val time)
RETURNS int
AS
$$
DECLARE
    ret int;
BEGIN
    --if coalesce(val, '00:00:00') = '00:00:00' then
    if $1 is null then
        ret = 1;
    else
        ret = 0;
    end if;

    return ret;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.isnull(val timestamp)
RETURNS int
AS
$$
DECLARE
    ret int;
BEGIN
    --if coalesce(val, '1000-02-01 00:00:01') = '1000-02-01 00:00:01' then
    if $1 is null then
        ret = 1;
    else
        ret = 0;
    end if;

    return ret;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.tinyint, value2 mysql.tinyint, value3 mysql.tinyint)
RETURNS mysql.tinyint
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.tinyint, value2 mysql.smallint, value3 mysql.smallint)
RETURNS mysql.smallint
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.tinyint, value2 mysql.mediumint, value3 mysql.mediumint)
RETURNS mysql.mediumint
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.tinyint, value2 int, value3 int)
RETURNS int
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.tinyint, value2 bigint, value3 bigint)
RETURNS bigint
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.tinyint, value2 float4, value3 float4)
RETURNS float4
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.tinyint, value2 float8, value3 float8)
RETURNS float8
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.tinyint, value2 numeric, value3 numeric)
RETURNS numeric
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.tinyint, value2 mysql.double, value3 mysql.double)
RETURNS float8
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.tinyint, value2 mysql.real, value3 mysql.real)
RETURNS float8
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.tinyint, value2 char, value3 char)
RETURNS char
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.tinyint, value2 varchar, value3 varchar)
RETURNS varchar
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.tinyint, value2 text, value3 text)
RETURNS text
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.tinyint, value2 date, value3 date)
RETURNS date
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.tinyint, value2 time, value3 time)
RETURNS time
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.tinyint, value2 mysql.datetime, value3 mysql.datetime)
RETURNS timestamp
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.tinyint, value2 timestamp, value3 timestamp)
RETURNS timestamp
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.smallint, value2 mysql.tinyint, value3 mysql.tinyint)
RETURNS mysql.tinyint
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.smallint, value2 mysql.smallint, value3 mysql.smallint)
RETURNS mysql.smallint
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.smallint, value2 mysql.mediumint, value3 mysql.mediumint)
RETURNS mysql.mediumint
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.smallint, value2 int, value3 int)
RETURNS int
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.smallint, value2 bigint, value3 bigint)
RETURNS bigint
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.smallint, value2 float4, value3 float4)
RETURNS float4
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.smallint, value2 float8, value3 float8)
RETURNS float8
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.smallint, value2 numeric, value3 numeric)
RETURNS numeric
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.smallint, value2 mysql.double, value3 mysql.double)
RETURNS float8
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.smallint, value2 mysql.real, value3 mysql.real)
RETURNS float8
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.smallint, value2 char, value3 char)
RETURNS char
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.smallint, value2 varchar, value3 varchar)
RETURNS varchar
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.smallint, value2 text, value3 text)
RETURNS text
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.smallint, value2 date, value3 date)
RETURNS date
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.smallint, value2 time, value3 time)
RETURNS time
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.smallint, value2 mysql.datetime, value3 mysql.datetime)
RETURNS timestamp
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.smallint, value2 timestamp, value3 timestamp)
RETURNS timestamp
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition int, value2 mysql.tinyint, value3 mysql.tinyint)
RETURNS mysql.tinyint
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition int, value2 mysql.smallint, value3 mysql.smallint)
RETURNS mysql.smallint
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition int, value2 mysql.mediumint, value3 mysql.mediumint)
RETURNS mysql.mediumint
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition int, value2 int, value3 int)
RETURNS int
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition int, value2 bigint, value3 bigint)
RETURNS bigint
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition int, value2 float4, value3 float4)
RETURNS float4
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition int, value2 float8, value3 float8)
RETURNS float8
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition int, value2 numeric, value3 numeric)
RETURNS numeric
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition int, value2 mysql.double, value3 mysql.double)
RETURNS float8
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition int, value2 mysql.real, value3 mysql.real)
RETURNS float8
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition int, value2 char, value3 char)
RETURNS char
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition int, value2 varchar, value3 varchar)
RETURNS varchar
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition int, value2 text, value3 text)
RETURNS text
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition int, value2 date, value3 date)
RETURNS date
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition int, value2 time, value3 time)
RETURNS time
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition int, value2 mysql.datetime, value3 mysql.datetime)
RETURNS timestamp
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition int, value2 timestamp, value3 timestamp)
RETURNS timestamp
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition bigint, value2 mysql.tinyint, value3 mysql.tinyint)
RETURNS mysql.tinyint
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition bigint, value2 mysql.smallint, value3 mysql.smallint)
RETURNS mysql.smallint
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition bigint, value2 mysql.mediumint, value3 mysql.mediumint)
RETURNS mysql.mediumint
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition bigint, value2 int, value3 int)
RETURNS int
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition bigint, value2 bigint, value3 bigint)
RETURNS bigint
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition bigint, value2 float4, value3 float4)
RETURNS float4
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition bigint, value2 float8, value3 float8)
RETURNS float8
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition bigint, value2 numeric, value3 numeric)
RETURNS numeric
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition bigint, value2 mysql.double, value3 mysql.double)
RETURNS float8
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition bigint, value2 mysql.real, value3 mysql.real)
RETURNS float8
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition bigint, value2 char, value3 char)
RETURNS char
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition bigint, value2 varchar, value3 varchar)
RETURNS varchar
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition bigint, value2 text, value3 text)
RETURNS text
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition bigint, value2 date, value3 date)
RETURNS date
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition bigint, value2 time, value3 time)
RETURNS time
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition bigint, value2 mysql.datetime, value3 mysql.datetime)
RETURNS timestamp
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition bigint, value2 timestamp, value3 timestamp)
RETURNS timestamp
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition pg_catalog.bool, value2 mysql.tinyint, value3 mysql.tinyint)
RETURNS mysql.tinyint
AS
$$
BEGIN
    if condition then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition pg_catalog.bool, value2 mysql.smallint, value3 mysql.smallint)
RETURNS mysql.smallint
AS
$$
BEGIN
    if condition then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition pg_catalog.bool, value2 mysql.mediumint, value3 mysql.mediumint)
RETURNS mysql.mediumint
AS
$$
BEGIN
    if condition then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition pg_catalog.bool, value2 int, value3 int)
RETURNS int
AS
$$
BEGIN
    if condition then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition pg_catalog.bool, value2 bigint, value3 bigint)
RETURNS bigint
AS
$$
BEGIN
    if condition then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition pg_catalog.bool, value2 float4, value3 float4)
RETURNS float4
AS
$$
BEGIN
    if condition then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition pg_catalog.bool, value2 float8, value3 float8)
RETURNS float8
AS
$$
BEGIN
    if condition then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition pg_catalog.bool, value2 numeric, value3 numeric)
RETURNS numeric
AS
$$
BEGIN
    if condition then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition pg_catalog.bool, value2 mysql.double, value3 mysql.double)
RETURNS float8
AS
$$
BEGIN
    if condition then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition pg_catalog.bool, value2 mysql.real, value3 mysql.real)
RETURNS float8
AS
$$
BEGIN
    if condition then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition pg_catalog.bool, value2 char, value3 char)
RETURNS char
AS
$$
BEGIN
    if condition then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition pg_catalog.bool, value2 varchar, value3 varchar)
RETURNS varchar
AS
$$
BEGIN
    if condition then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition pg_catalog.bool, value2 text, value3 text)
RETURNS text
AS
$$
BEGIN
    if condition then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition pg_catalog.bool, value2 date, value3 date)
RETURNS date
AS
$$
BEGIN
    if condition then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition pg_catalog.bool, value2 time, value3 time)
RETURNS time
AS
$$
BEGIN
    if condition then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition pg_catalog.bool, value2 mysql.datetime, value3 mysql.datetime)
RETURNS timestamp
AS
$$
BEGIN
    if condition then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition pg_catalog.bool, value2 timestamp, value3 timestamp)
RETURNS timestamp
AS
$$
BEGIN
    if condition then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition float, value2 mysql.tinyint, value3 mysql.tinyint)
RETURNS mysql.tinyint
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition float, value2 mysql.smallint, value3 mysql.smallint)
RETURNS mysql.smallint
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition float, value2 mysql.mediumint, value3 mysql.mediumint)
RETURNS mysql.mediumint
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition float, value2 int, value3 int)
RETURNS int
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition float, value2 bigint, value3 bigint)
RETURNS bigint
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition float, value2 float4, value3 float4)
RETURNS float4
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition float, value2 float8, value3 float8)
RETURNS float8
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition float, value2 numeric, value3 numeric)
RETURNS numeric
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition float, value2 mysql.double, value3 mysql.double)
RETURNS float8
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition float, value2 mysql.real, value3 mysql.real)
RETURNS float8
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition float, value2 char, value3 char)
RETURNS char
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition float, value2 varchar, value3 varchar)
RETURNS varchar
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition float, value2 text, value3 text)
RETURNS text
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition float, value2 date, value3 date)
RETURNS date
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition float, value2 time, value3 time)
RETURNS time
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition float, value2 mysql.datetime, value3 mysql.datetime)
RETURNS timestamp
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition float, value2 timestamp, value3 timestamp)
RETURNS timestamp
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.double, value2 mysql.tinyint, value3 mysql.tinyint)
RETURNS mysql.tinyint
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.double, value2 mysql.smallint, value3 mysql.smallint)
RETURNS mysql.smallint
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.double, value2 mysql.mediumint, value3 mysql.mediumint)
RETURNS mysql.mediumint
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.double, value2 int, value3 int)
RETURNS int
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.double, value2 bigint, value3 bigint)
RETURNS bigint
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.double, value2 float4, value3 float4)
RETURNS float4
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.double, value2 float8, value3 float8)
RETURNS float8
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.double, value2 numeric, value3 numeric)
RETURNS numeric
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.double, value2 mysql.double, value3 mysql.double)
RETURNS float8
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.double, value2 mysql.real, value3 mysql.real)
RETURNS float8
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.double, value2 char, value3 char)
RETURNS char
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.double, value2 varchar, value3 varchar)
RETURNS varchar
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.double, value2 text, value3 text)
RETURNS text
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.double, value2 date, value3 date)
RETURNS date
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.double, value2 time, value3 time)
RETURNS time
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.double, value2 mysql.datetime, value3 mysql.datetime)
RETURNS timestamp
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.double, value2 timestamp, value3 timestamp)
RETURNS timestamp
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition numeric, value2 mysql.tinyint, value3 mysql.tinyint)
RETURNS mysql.tinyint
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition numeric, value2 mysql.smallint, value3 mysql.smallint)
RETURNS mysql.smallint
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition numeric, value2 mysql.mediumint, value3 mysql.mediumint)
RETURNS mysql.mediumint
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition numeric, value2 int, value3 int)
RETURNS int
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition numeric, value2 bigint, value3 bigint)
RETURNS bigint
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition numeric, value2 float4, value3 float4)
RETURNS float4
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition numeric, value2 float8, value3 float8)
RETURNS float8
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition numeric, value2 numeric, value3 numeric)
RETURNS numeric
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition numeric, value2 mysql.double, value3 mysql.double)
RETURNS float8
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition numeric, value2 mysql.real, value3 mysql.real)
RETURNS float8
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition numeric, value2 char, value3 char)
RETURNS char
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition numeric, value2 varchar, value3 varchar)
RETURNS varchar
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition numeric, value2 text, value3 text)
RETURNS text
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition numeric, value2 date, value3 date)
RETURNS date
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition numeric, value2 time, value3 time)
RETURNS time
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition numeric, value2 mysql.datetime, value3 mysql.datetime)
RETURNS timestamp
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition numeric, value2 timestamp, value3 timestamp)
RETURNS timestamp
AS
$$
BEGIN
    if condition != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition text, value2 mysql.tinyint, value3 mysql.tinyint)
RETURNS mysql.tinyint
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_text_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition text, value2 mysql.smallint, value3 mysql.smallint)
RETURNS mysql.smallint
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_text_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition text, value2 mysql.mediumint, value3 mysql.mediumint)
RETURNS mysql.mediumint
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_text_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition text, value2 int, value3 int)
RETURNS int
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_text_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition text, value2 bigint, value3 bigint)
RETURNS bigint
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_text_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition text, value2 float4, value3 float4)
RETURNS float4
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_text_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition text, value2 float8, value3 float8)
RETURNS float8
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_text_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition text, value2 numeric, value3 numeric)
RETURNS numeric
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_text_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition text, value2 mysql.double, value3 mysql.double)
RETURNS float8
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_text_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition text, value2 mysql.real, value3 mysql.real)
RETURNS float8
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_text_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition text, value2 char, value3 char)
RETURNS char
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_text_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition text, value2 varchar, value3 varchar)
RETURNS varchar
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_text_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition text, value2 text, value3 text)
RETURNS text
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_text_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition text, value2 date, value3 date)
RETURNS date
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_text_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition text, value2 time, value3 time)
RETURNS time
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_text_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition text, value2 mysql.datetime, value3 mysql.datetime)
RETURNS timestamp
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_text_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition text, value2 timestamp, value3 timestamp)
RETURNS timestamp
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_text_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition time, value2 mysql.tinyint, value3 mysql.tinyint)
RETURNS mysql.tinyint
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_time_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition time, value2 mysql.smallint, value3 mysql.smallint)
RETURNS mysql.smallint
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_time_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition time, value2 mysql.mediumint, value3 mysql.mediumint)
RETURNS mysql.mediumint
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_time_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition time, value2 int, value3 int)
RETURNS int
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_time_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition time, value2 bigint, value3 bigint)
RETURNS bigint
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_time_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition time, value2 float4, value3 float4)
RETURNS float4
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_time_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition time, value2 float8, value3 float8)
RETURNS float8
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_time_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition time, value2 numeric, value3 numeric)
RETURNS numeric
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_time_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition time, value2 mysql.double, value3 mysql.double)
RETURNS float8
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_time_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition time, value2 mysql.real, value3 mysql.real)
RETURNS float8
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_time_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition time, value2 char, value3 char)
RETURNS char
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_time_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition time, value2 varchar, value3 varchar)
RETURNS varchar
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_time_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition time, value2 text, value3 text)
RETURNS text
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_time_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition time, value2 date, value3 date)
RETURNS date
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_time_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition time, value2 time, value3 time)
RETURNS time
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_time_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition time, value2 mysql.datetime, value3 mysql.datetime)
RETURNS timestamp
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_time_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition time, value2 timestamp, value3 timestamp)
RETURNS timestamp
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_time_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition date, value2 mysql.tinyint, value3 mysql.tinyint)
RETURNS mysql.tinyint
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_date_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition date, value2 mysql.smallint, value3 mysql.smallint)
RETURNS mysql.smallint
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_date_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition date, value2 mysql.mediumint, value3 mysql.mediumint)
RETURNS mysql.mediumint
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_date_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition date, value2 int, value3 int)
RETURNS int
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_date_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition date, value2 bigint, value3 bigint)
RETURNS bigint
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_date_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition date, value2 float4, value3 float4)
RETURNS float4
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_date_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition date, value2 float8, value3 float8)
RETURNS float8
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_date_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition date, value2 numeric, value3 numeric)
RETURNS numeric
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_date_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition date, value2 mysql.double, value3 mysql.double)
RETURNS float8
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_date_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition date, value2 mysql.real, value3 mysql.real)
RETURNS float8
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_date_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition date, value2 char, value3 char)
RETURNS char
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_date_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition date, value2 varchar, value3 varchar)
RETURNS varchar
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_date_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition date, value2 text, value3 text)
RETURNS text
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_date_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition date, value2 date, value3 date)
RETURNS date
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_date_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition date, value2 time, value3 time)
RETURNS time
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_date_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition date, value2 mysql.datetime, value3 mysql.datetime)
RETURNS timestamp
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_date_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition date, value2 timestamp, value3 timestamp)
RETURNS timestamp
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_date_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition timestamp, value2 mysql.tinyint, value3 mysql.tinyint)
RETURNS mysql.tinyint
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_timestamp_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition timestamp, value2 mysql.smallint, value3 mysql.smallint)
RETURNS mysql.smallint
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_timestamp_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition timestamp, value2 mysql.mediumint, value3 mysql.mediumint)
RETURNS mysql.mediumint
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_timestamp_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition timestamp, value2 int, value3 int)
RETURNS int
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_timestamp_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition timestamp, value2 bigint, value3 bigint)
RETURNS bigint
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_timestamp_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition timestamp, value2 float4, value3 float4)
RETURNS float4
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_timestamp_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition timestamp, value2 float8, value3 float8)
RETURNS float8
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_timestamp_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition timestamp, value2 numeric, value3 numeric)
RETURNS numeric
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_timestamp_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition timestamp, value2 mysql.double, value3 mysql.double)
RETURNS float8
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_timestamp_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition timestamp, value2 mysql.real, value3 mysql.real)
RETURNS float8
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_timestamp_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition timestamp, value2 char, value3 char)
RETURNS char
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_timestamp_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition timestamp, value2 varchar, value3 varchar)
RETURNS varchar
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_timestamp_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition timestamp, value2 text, value3 text)
RETURNS text
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_timestamp_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition timestamp, value2 date, value3 date)
RETURNS date
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_timestamp_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition timestamp, value2 time, value3 time)
RETURNS time
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_timestamp_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition timestamp, value2 mysql.datetime, value3 mysql.datetime)
RETURNS timestamp
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_timestamp_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.if(condition timestamp, value2 timestamp, value3 timestamp)
RETURNS timestamp
AS
$$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_timestamp_to_float8($1);
    if tmp != 0 then
        return value2;
    else
        return value3;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE or replace FUNCTION mysql.ifnull(mysql.tinyint, mysql.tinyint)
RETURNS mysql.tinyint
AS
$$
BEGIN
    if $1 is not null then
        return $1;
    else
        return $2;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE or replace FUNCTION mysql.ifnull(mysql.smallint, mysql.smallint)
RETURNS mysql.smallint
AS
$$
BEGIN
    if $1 is not null then
        return $1;
    else
        return $2;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE or replace FUNCTION mysql.ifnull(int, int)
RETURNS int
AS
$$
BEGIN
    if $1 is not null then
        return $1;
    else
        return $2;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE or replace FUNCTION mysql.ifnull(bigint, bigint)
RETURNS bigint
AS
$$
BEGIN
    if $1 is not null then
        return $1;
    else
        return $2;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE or replace FUNCTION mysql.ifnull(pg_catalog.bool, pg_catalog.bool)
RETURNS pg_catalog.bool
AS
$$
BEGIN
    if $1 is not null then
        return $1;
    else
        return $2;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE or replace FUNCTION mysql.ifnull(text, text)
RETURNS text
AS
$$
BEGIN
    if $1 is not null then
        return $1;
    else
        return $2;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE or replace FUNCTION mysql.ifnull(varchar, varchar)
RETURNS varchar
AS
$$
BEGIN
    if $1 is not null then
        return $1;
    else
        return $2;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE or replace FUNCTION mysql.ifnull(char, char)
RETURNS char
AS
$$
BEGIN
    if $1 is not null then
        return $1;
    else
        return $2;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE or replace FUNCTION mysql.ifnull(float, float)
RETURNS float
AS
$$
BEGIN
    if $1 is not null then
        return $1;
    else
        return $2;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE or replace FUNCTION mysql.ifnull(mysql.double, mysql.double)
RETURNS mysql.double
AS
$$
BEGIN
    if $1 is not null then
        return $1;
    else
        return $2;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE or replace FUNCTION mysql.ifnull(numeric, numeric)
RETURNS numeric
AS
$$
BEGIN
    if $1 is not null then
        return $1;
    else
        return $2;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE or replace FUNCTION mysql.ifnull(time, time)
RETURNS time
AS
$$
BEGIN
    if $1 is not null then
        return $1;
    else
        return $2;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE or replace FUNCTION mysql.ifnull(date, date)
RETURNS date
AS
$$
BEGIN
    if $1 is not null then
        return $1;
    else
        return $2;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE or replace FUNCTION mysql.ifnull(timestamp, timestamp)
RETURNS timestamp
AS
$$
BEGIN
    if $1 is not null then
        return $1;
    else
        return $2;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE or replace FUNCTION mysql.ifnull(p1 pg_catalog.bool, p2 text)
RETURNS text IMMUTABLE AS $$
SELECT coalesce(p1::text, p2);
$$ LANGUAGE sql;

CREATE or replace FUNCTION mysql.ifnull(p1 mysql.smallint, p2 text)
RETURNS text IMMUTABLE AS $$
SELECT coalesce(p1::text, p2);
$$ LANGUAGE sql;

CREATE or replace FUNCTION mysql.ifnull(p1 int, p2 text)
RETURNS text IMMUTABLE AS $$
SELECT coalesce(p1::text, p2);
$$ LANGUAGE sql;

CREATE or replace FUNCTION mysql.ifnull(p1 bigint, p2 text)
RETURNS text IMMUTABLE AS $$
SELECT coalesce(p1::text, p2);
$$ LANGUAGE sql;

CREATE or replace FUNCTION mysql.ifnull(p1 numeric, p2 text)
RETURNS text IMMUTABLE AS $$
SELECT coalesce(p1::text, p2);
$$ LANGUAGE sql;

CREATE or replace FUNCTION mysql.ifnull(p1 date, p2 text)
RETURNS timestamp IMMUTABLE AS $$
SELECT coalesce(p1::text, p2);
$$ LANGUAGE sql;

CREATE or replace FUNCTION mysql.ifnull(p1 time, p2 text)
RETURNS timestamp IMMUTABLE AS $$
SELECT coalesce(p1::text, p2);
$$ LANGUAGE sql;

CREATE or replace FUNCTION mysql.ifnull(p1 timestamp, p2 text)
RETURNS timestamp IMMUTABLE AS $$
SELECT coalesce(p1::text, p2);
$$ LANGUAGE sql;

CREATE or replace FUNCTION mysql.ifnull(p1 timestamptz, p2 text)
RETURNS timestamptz IMMUTABLE AS $$
SELECT coalesce(p1::text, p2);
$$ LANGUAGE sql;

