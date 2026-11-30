-- Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
-- Portions Copyright (c) 2019-2026, Halo Tech Co.,Ltd.

SET LOCAL search_path = mysql, pg_catalog, public;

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

CREATE OR REPLACE FUNCTION mysql.isnull(val json)
RETURNS integer
LANGUAGE plpgsql
AS $function$
    DECLARE
    ret int;
BEGIN
    if coalesce(val::text) = val::text then
        ret := 0;
    else
        ret := 1;
    end if;

    return ret;
END;
$function$;

CREATE OR REPLACE FUNCTION mysql.isnull(pg_catalog.int2)
returns pg_catalog.bool
AS
$$
BEGIN
    if ($1 is null) then
        return true;
    else
        return false;
    end if;
END;
$$
immutable language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.isnull(pg_catalog.bool)
returns pg_catalog.bool
AS
$$
BEGIN
    if ($1 is null) then
        return true;
    else
        return false;
    end if;
END;
$$
immutable language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.ifnull(pg_catalog.varchar, pg_catalog.int8)
RETURNS pg_catalog.varchar
AS
$$
BEGIN
    if $1 is not null then
        return $1;
    else
        return $2::pg_catalog.varchar;
    end if;
END;
$$
immutable language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.ifnull(pg_catalog.int8, pg_catalog.varchar)
RETURNS pg_catalog.varchar
AS
$$
BEGIN
    if $1 is not null then
        return $1::pg_catalog.varchar;
    else
        return $2;
    end if;
END;
$$
immutable language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.ifnull(pg_catalog.text, pg_catalog.int8)
RETURNS pg_catalog.text
AS
$$
BEGIN
    if $1 is not null then
        return $1;
    else
        return $2::pg_catalog.text;
    end if;
END;
$$
immutable language 'plpgsql';

SET LOCAL search_path = pg_catalog, mysql, public;

-- Preserve CHAR's logical value before combining it with VARCHAR. TEXT
-- pairs also give unknown string literals an unambiguous preferred type;
-- adding only CHAR/VARCHAR pairs breaks IFNULL(varchar_column, '').
-- Generate the same condition types as existing IF, including bool.
DO $conditional_strings$
DECLARE t text; pair text[];
BEGIN
    FOREACH pair SLICE 1 IN ARRAY ARRAY[['bpchar','varchar'],['varchar','bpchar'],
        ['bpchar','text'],['text','bpchar'],['varchar','text'],['text','varchar']]
    LOOP
        EXECUTE format($f$CREATE FUNCTION mysql.ifnull(%s,%s) RETURNS varchar
            LANGUAGE sql STABLE PARALLEL RESTRICTED AS 'SELECT coalesce(mysql.concat_one($1)::varchar, mysql.concat_one($2)::varchar)'$f$,pair[1],pair[2]);
    END LOOP;
    FOR t IN SELECT DISTINCT pg_catalog.format_type(p.proargtypes[0], NULL)
        FROM pg_catalog.pg_proc p
        WHERE p.pronamespace = 'mysql'::regnamespace AND p.proname = 'if'
          AND p.pronargs = 3 AND p.proargtypes[1] = 'bpchar'::regtype
          AND p.proargtypes[2] = 'bpchar'::regtype
    LOOP
        FOREACH pair SLICE 1 IN ARRAY ARRAY[['bpchar','varchar'],['varchar','bpchar'],
            ['bpchar','text'],['text','bpchar'],['varchar','text'],['text','varchar']]
        LOOP
            EXECUTE format($f$CREATE FUNCTION mysql.if(%s,%s,%s) RETURNS varchar
                LANGUAGE sql STABLE PARALLEL RESTRICTED AS 'SELECT CASE WHEN mysql.binary_truth($1) THEN mysql.concat_one($2)::varchar ELSE mysql.concat_one($3)::varchar END'$f$,
                t,pair[1],pair[2]);
        END LOOP;
        EXECUTE format($f$CREATE FUNCTION mysql.if(%s,bool,bool) RETURNS bool
            LANGUAGE sql STABLE PARALLEL RESTRICTED AS 'SELECT CASE WHEN mysql.binary_truth($1) THEN $2 ELSE $3 END'$f$,t);
    END LOOP;
END $conditional_strings$;
