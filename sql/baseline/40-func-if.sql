-- Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
-- Portions Copyright (c) 2019-2026, Halo Tech Co.,Ltd.

SET LOCAL search_path = mysql, pg_catalog, public;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.tinyint, value2 mysql.tinyint, value3 mysql.tinyint)
    RETURNS mysql.tinyint LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.tinyint, value2 mysql.smallint, value3 mysql.smallint)
    RETURNS mysql.smallint LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.tinyint, value2 mysql.mediumint, value3 mysql.mediumint)
    RETURNS mysql.mediumint LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.tinyint, value2 int, value3 int)
    RETURNS int LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.tinyint, value2 bigint, value3 bigint)
    RETURNS bigint LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.tinyint, value2 float4, value3 float4)
    RETURNS float4 LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.tinyint, value2 float8, value3 float8)
    RETURNS float8 LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.tinyint, value2 numeric, value3 numeric)
    RETURNS numeric LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.tinyint, value2 mysql.double, value3 mysql.double)
    RETURNS float8 LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.tinyint, value2 mysql.real, value3 mysql.real)
    RETURNS float8 LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.tinyint, value2 char, value3 char)
    RETURNS char LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.tinyint, value2 varchar, value3 varchar)
    RETURNS varchar LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.tinyint, value2 text, value3 text)
    RETURNS text LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.tinyint, value2 date, value3 date)
    RETURNS date LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.tinyint, value2 time, value3 time)
    RETURNS time LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.tinyint, value2 mysql.datetime, value3 mysql.datetime)
    RETURNS timestamp LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.tinyint, value2 timestamp, value3 timestamp)
    RETURNS timestamp LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.smallint, value2 mysql.tinyint, value3 mysql.tinyint)
    RETURNS mysql.tinyint LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.smallint, value2 mysql.smallint, value3 mysql.smallint)
    RETURNS mysql.smallint LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.smallint, value2 mysql.mediumint, value3 mysql.mediumint)
    RETURNS mysql.mediumint LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.smallint, value2 int, value3 int)
    RETURNS int LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.smallint, value2 bigint, value3 bigint)
    RETURNS bigint LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.smallint, value2 float4, value3 float4)
    RETURNS float4 LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.smallint, value2 float8, value3 float8)
    RETURNS float8 LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.smallint, value2 numeric, value3 numeric)
    RETURNS numeric LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.smallint, value2 mysql.double, value3 mysql.double)
    RETURNS float8 LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.smallint, value2 mysql.real, value3 mysql.real)
    RETURNS float8 LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.smallint, value2 char, value3 char)
    RETURNS char LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.smallint, value2 varchar, value3 varchar)
    RETURNS varchar LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.smallint, value2 text, value3 text)
    RETURNS text LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.smallint, value2 date, value3 date)
    RETURNS date LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.smallint, value2 time, value3 time)
    RETURNS time LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.smallint, value2 mysql.datetime, value3 mysql.datetime)
    RETURNS timestamp LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.smallint, value2 timestamp, value3 timestamp)
    RETURNS timestamp LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition int, value2 mysql.tinyint, value3 mysql.tinyint)
    RETURNS mysql.tinyint LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition int, value2 mysql.smallint, value3 mysql.smallint)
    RETURNS mysql.smallint LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition int, value2 mysql.mediumint, value3 mysql.mediumint)
    RETURNS mysql.mediumint LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition int, value2 int, value3 int)
    RETURNS int LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition int, value2 bigint, value3 bigint)
    RETURNS bigint LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition int, value2 float4, value3 float4)
    RETURNS float4 LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition int, value2 float8, value3 float8)
    RETURNS float8 LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition int, value2 numeric, value3 numeric)
    RETURNS numeric LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition int, value2 mysql.double, value3 mysql.double)
    RETURNS float8 LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition int, value2 mysql.real, value3 mysql.real)
    RETURNS float8 LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition int, value2 char, value3 char)
    RETURNS char LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition int, value2 varchar, value3 varchar)
    RETURNS varchar LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition int, value2 text, value3 text)
    RETURNS text LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition int, value2 date, value3 date)
    RETURNS date LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition int, value2 time, value3 time)
    RETURNS time LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition int, value2 mysql.datetime, value3 mysql.datetime)
    RETURNS timestamp LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition int, value2 timestamp, value3 timestamp)
    RETURNS timestamp LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition bigint, value2 mysql.tinyint, value3 mysql.tinyint)
    RETURNS mysql.tinyint LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition bigint, value2 mysql.smallint, value3 mysql.smallint)
    RETURNS mysql.smallint LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition bigint, value2 mysql.mediumint, value3 mysql.mediumint)
    RETURNS mysql.mediumint LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition bigint, value2 int, value3 int)
    RETURNS int LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition bigint, value2 bigint, value3 bigint)
    RETURNS bigint LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition bigint, value2 float4, value3 float4)
    RETURNS float4 LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition bigint, value2 float8, value3 float8)
    RETURNS float8 LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition bigint, value2 numeric, value3 numeric)
    RETURNS numeric LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition bigint, value2 mysql.double, value3 mysql.double)
    RETURNS float8 LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition bigint, value2 mysql.real, value3 mysql.real)
    RETURNS float8 LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition bigint, value2 char, value3 char)
    RETURNS char LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition bigint, value2 varchar, value3 varchar)
    RETURNS varchar LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition bigint, value2 text, value3 text)
    RETURNS text LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition bigint, value2 date, value3 date)
    RETURNS date LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition bigint, value2 time, value3 time)
    RETURNS time LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition bigint, value2 mysql.datetime, value3 mysql.datetime)
    RETURNS timestamp LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition bigint, value2 timestamp, value3 timestamp)
    RETURNS timestamp LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition pg_catalog.bool, value2 mysql.tinyint, value3 mysql.tinyint)
    RETURNS mysql.tinyint LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition pg_catalog.bool, value2 mysql.smallint, value3 mysql.smallint)
    RETURNS mysql.smallint LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition pg_catalog.bool, value2 mysql.mediumint, value3 mysql.mediumint)
    RETURNS mysql.mediumint LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition pg_catalog.bool, value2 int, value3 int)
    RETURNS int LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition pg_catalog.bool, value2 bigint, value3 bigint)
    RETURNS bigint LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition pg_catalog.bool, value2 float4, value3 float4)
    RETURNS float4 LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition pg_catalog.bool, value2 float8, value3 float8)
    RETURNS float8 LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition pg_catalog.bool, value2 numeric, value3 numeric)
    RETURNS numeric LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition pg_catalog.bool, value2 mysql.double, value3 mysql.double)
    RETURNS float8 LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition pg_catalog.bool, value2 mysql.real, value3 mysql.real)
    RETURNS float8 LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition pg_catalog.bool, value2 char, value3 char)
    RETURNS char LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition pg_catalog.bool, value2 varchar, value3 varchar)
    RETURNS varchar LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition pg_catalog.bool, value2 text, value3 text)
    RETURNS text LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition pg_catalog.bool, value2 date, value3 date)
    RETURNS date LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition pg_catalog.bool, value2 time, value3 time)
    RETURNS time LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition pg_catalog.bool, value2 mysql.datetime, value3 mysql.datetime)
    RETURNS timestamp LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition pg_catalog.bool, value2 timestamp, value3 timestamp)
    RETURNS timestamp LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition float, value2 mysql.tinyint, value3 mysql.tinyint)
    RETURNS mysql.tinyint LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition float, value2 mysql.smallint, value3 mysql.smallint)
    RETURNS mysql.smallint LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition float, value2 mysql.mediumint, value3 mysql.mediumint)
    RETURNS mysql.mediumint LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition float, value2 int, value3 int)
    RETURNS int LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition float, value2 bigint, value3 bigint)
    RETURNS bigint LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition float, value2 float4, value3 float4)
    RETURNS float4 LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition float, value2 float8, value3 float8)
    RETURNS float8 LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition float, value2 numeric, value3 numeric)
    RETURNS numeric LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition float, value2 mysql.double, value3 mysql.double)
    RETURNS float8 LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition float, value2 mysql.real, value3 mysql.real)
    RETURNS float8 LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition float, value2 char, value3 char)
    RETURNS char LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition float, value2 varchar, value3 varchar)
    RETURNS varchar LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition float, value2 text, value3 text)
    RETURNS text LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition float, value2 date, value3 date)
    RETURNS date LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition float, value2 time, value3 time)
    RETURNS time LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition float, value2 mysql.datetime, value3 mysql.datetime)
    RETURNS timestamp LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition float, value2 timestamp, value3 timestamp)
    RETURNS timestamp LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.double, value2 mysql.tinyint, value3 mysql.tinyint)
    RETURNS mysql.tinyint LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.double, value2 mysql.smallint, value3 mysql.smallint)
    RETURNS mysql.smallint LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.double, value2 mysql.mediumint, value3 mysql.mediumint)
    RETURNS mysql.mediumint LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.double, value2 int, value3 int)
    RETURNS int LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.double, value2 bigint, value3 bigint)
    RETURNS bigint LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.double, value2 float4, value3 float4)
    RETURNS float4 LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.double, value2 float8, value3 float8)
    RETURNS float8 LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.double, value2 numeric, value3 numeric)
    RETURNS numeric LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.double, value2 mysql.double, value3 mysql.double)
    RETURNS float8 LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.double, value2 mysql.real, value3 mysql.real)
    RETURNS float8 LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.double, value2 char, value3 char)
    RETURNS char LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.double, value2 varchar, value3 varchar)
    RETURNS varchar LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.double, value2 text, value3 text)
    RETURNS text LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.double, value2 date, value3 date)
    RETURNS date LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.double, value2 time, value3 time)
    RETURNS time LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.double, value2 mysql.datetime, value3 mysql.datetime)
    RETURNS timestamp LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition mysql.double, value2 timestamp, value3 timestamp)
    RETURNS timestamp LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition numeric, value2 mysql.tinyint, value3 mysql.tinyint)
    RETURNS mysql.tinyint LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition numeric, value2 mysql.smallint, value3 mysql.smallint)
    RETURNS mysql.smallint LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition numeric, value2 mysql.mediumint, value3 mysql.mediumint)
    RETURNS mysql.mediumint LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition numeric, value2 int, value3 int)
    RETURNS int LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition numeric, value2 bigint, value3 bigint)
    RETURNS bigint LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition numeric, value2 float4, value3 float4)
    RETURNS float4 LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition numeric, value2 float8, value3 float8)
    RETURNS float8 LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition numeric, value2 numeric, value3 numeric)
    RETURNS numeric LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition numeric, value2 mysql.double, value3 mysql.double)
    RETURNS float8 LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition numeric, value2 mysql.real, value3 mysql.real)
    RETURNS float8 LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition numeric, value2 char, value3 char)
    RETURNS char LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition numeric, value2 varchar, value3 varchar)
    RETURNS varchar LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition numeric, value2 text, value3 text)
    RETURNS text LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition numeric, value2 date, value3 date)
    RETURNS date LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition numeric, value2 time, value3 time)
    RETURNS time LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition numeric, value2 mysql.datetime, value3 mysql.datetime)
    RETURNS timestamp LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition numeric, value2 timestamp, value3 timestamp)
    RETURNS timestamp LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF condition != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition text, value2 mysql.tinyint, value3 mysql.tinyint)
    RETURNS mysql.tinyint LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_text_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition text, value2 mysql.smallint, value3 mysql.smallint)
    RETURNS mysql.smallint LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_text_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition text, value2 mysql.mediumint, value3 mysql.mediumint)
    RETURNS mysql.mediumint LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_text_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition text, value2 int, value3 int)
    RETURNS int LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_text_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition text, value2 bigint, value3 bigint)
    RETURNS bigint LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_text_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition text, value2 float4, value3 float4)
    RETURNS float4 LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_text_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition text, value2 float8, value3 float8)
    RETURNS float8 LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_text_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition text, value2 numeric, value3 numeric)
    RETURNS numeric LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_text_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition text, value2 mysql.double, value3 mysql.double)
    RETURNS float8 LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_text_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition text, value2 mysql.real, value3 mysql.real)
    RETURNS float8 LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_text_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition text, value2 char, value3 char)
    RETURNS char LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_text_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition text, value2 varchar, value3 varchar)
    RETURNS varchar LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_text_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition text, value2 text, value3 text)
    RETURNS text LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_text_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition text, value2 date, value3 date)
    RETURNS date LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_text_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition text, value2 time, value3 time)
    RETURNS time LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_text_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition text, value2 mysql.datetime, value3 mysql.datetime)
    RETURNS timestamp LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_text_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition text, value2 timestamp, value3 timestamp)
    RETURNS timestamp LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_text_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition time, value2 mysql.tinyint, value3 mysql.tinyint)
    RETURNS mysql.tinyint LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_time_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition time, value2 mysql.smallint, value3 mysql.smallint)
    RETURNS mysql.smallint LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_time_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition time, value2 mysql.mediumint, value3 mysql.mediumint)
    RETURNS mysql.mediumint LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_time_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition time, value2 int, value3 int)
    RETURNS int LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_time_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition time, value2 bigint, value3 bigint)
    RETURNS bigint LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_time_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition time, value2 float4, value3 float4)
    RETURNS float4 LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_time_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition time, value2 float8, value3 float8)
    RETURNS float8 LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_time_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition time, value2 numeric, value3 numeric)
    RETURNS numeric LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_time_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition time, value2 mysql.double, value3 mysql.double)
    RETURNS float8 LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_time_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition time, value2 mysql.real, value3 mysql.real)
    RETURNS float8 LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_time_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition time, value2 char, value3 char)
    RETURNS char LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_time_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition time, value2 varchar, value3 varchar)
    RETURNS varchar LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_time_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition time, value2 text, value3 text)
    RETURNS text LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_time_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition time, value2 date, value3 date)
    RETURNS date LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_time_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition time, value2 time, value3 time)
    RETURNS time LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_time_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition time, value2 mysql.datetime, value3 mysql.datetime)
    RETURNS timestamp LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_time_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition time, value2 timestamp, value3 timestamp)
    RETURNS timestamp LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_time_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition date, value2 mysql.tinyint, value3 mysql.tinyint)
    RETURNS mysql.tinyint LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_date_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition date, value2 mysql.smallint, value3 mysql.smallint)
    RETURNS mysql.smallint LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_date_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition date, value2 mysql.mediumint, value3 mysql.mediumint)
    RETURNS mysql.mediumint LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_date_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition date, value2 int, value3 int)
    RETURNS int LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_date_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition date, value2 bigint, value3 bigint)
    RETURNS bigint LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_date_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition date, value2 float4, value3 float4)
    RETURNS float4 LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_date_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition date, value2 float8, value3 float8)
    RETURNS float8 LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_date_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition date, value2 numeric, value3 numeric)
    RETURNS numeric LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_date_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition date, value2 mysql.double, value3 mysql.double)
    RETURNS float8 LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_date_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition date, value2 mysql.real, value3 mysql.real)
    RETURNS float8 LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_date_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition date, value2 char, value3 char)
    RETURNS char LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_date_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition date, value2 varchar, value3 varchar)
    RETURNS varchar LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_date_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition date, value2 text, value3 text)
    RETURNS text LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_date_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition date, value2 date, value3 date)
    RETURNS date LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_date_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition date, value2 time, value3 time)
    RETURNS time LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_date_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition date, value2 mysql.datetime, value3 mysql.datetime)
    RETURNS timestamp LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_date_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition date, value2 timestamp, value3 timestamp)
    RETURNS timestamp LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_date_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition timestamp, value2 mysql.tinyint, value3 mysql.tinyint)
    RETURNS mysql.tinyint LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_timestamp_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition timestamp, value2 mysql.smallint, value3 mysql.smallint)
    RETURNS mysql.smallint LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_timestamp_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition timestamp, value2 mysql.mediumint, value3 mysql.mediumint)
    RETURNS mysql.mediumint LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_timestamp_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition timestamp, value2 int, value3 int)
    RETURNS int LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_timestamp_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition timestamp, value2 bigint, value3 bigint)
    RETURNS bigint LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_timestamp_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition timestamp, value2 float4, value3 float4)
    RETURNS float4 LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_timestamp_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition timestamp, value2 float8, value3 float8)
    RETURNS float8 LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_timestamp_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition timestamp, value2 numeric, value3 numeric)
    RETURNS numeric LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_timestamp_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition timestamp, value2 mysql.double, value3 mysql.double)
    RETURNS float8 LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_timestamp_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition timestamp, value2 mysql.real, value3 mysql.real)
    RETURNS float8 LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_timestamp_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition timestamp, value2 char, value3 char)
    RETURNS char LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_timestamp_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition timestamp, value2 varchar, value3 varchar)
    RETURNS varchar LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_timestamp_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition timestamp, value2 text, value3 text)
    RETURNS text LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_timestamp_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition timestamp, value2 date, value3 date)
    RETURNS date LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_timestamp_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition timestamp, value2 time, value3 time)
    RETURNS time LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_timestamp_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition timestamp, value2 mysql.datetime, value3 mysql.datetime)
    RETURNS timestamp LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_timestamp_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.if(condition timestamp, value2 timestamp, value3 timestamp)
    RETURNS timestamp LANGUAGE plpgsql IMMUTABLE AS $$
DECLARE
    tmp float8;
BEGIN
    tmp = mysql.convert_timestamp_to_float8($1);
    IF tmp != 0 THEN
        RETURN value2;
    ELSE
        RETURN value3;
    END IF;
END;
$$;
