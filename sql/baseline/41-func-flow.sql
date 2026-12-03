-- Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
-- Portions Copyright (c) 2019-2026, Halo Tech Co.,Ltd.

SET LOCAL search_path = mysql, pg_catalog, public;

CREATE OR REPLACE FUNCTION mysql.isnull(mysql.smallint) RETURNS int LANGUAGE plpgsql AS $$
DECLARE
    ret int;
BEGIN
    --if coalesce(val, -702584691) = -702584691 then
    IF $1 IS NULL THEN
        ret = 1;
    ELSE
        ret = 0;
    END IF;

    RETURN ret;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.isnull(val int) RETURNS int LANGUAGE plpgsql AS $$
DECLARE
    ret int;
BEGIN
    --if coalesce(val, -702584691) = -702584691 then
    IF $1 IS NULL THEN
        ret = 1;
    ELSE
        ret = 0;
    END IF;

    RETURN ret;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.isnull(bigint) RETURNS int LANGUAGE plpgsql AS $$
DECLARE
    ret int;
BEGIN
    --if coalesce(val, -702584691) = -702584691 then
    IF $1 IS NULL THEN
        ret = 1;
    ELSE
        ret = 0;
    END IF;

    RETURN ret;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.isnull(mysql.real) RETURNS int LANGUAGE plpgsql AS $$
DECLARE
    ret int;
BEGIN
    --if coalesce(val, -702584691) = -702584691 then
    IF $1 IS NULL THEN
        ret = 1;
    ELSE
        ret = 0;
    END IF;

    RETURN ret;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.isnull(val numeric) RETURNS int LANGUAGE plpgsql AS $$
DECLARE
    ret int;
BEGIN
    --if coalesce(val, -702584691) = -702584691 then
    IF $1 IS NULL THEN
        ret = 1;
    ELSE
        ret = 0;
    END IF;

    RETURN ret;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.isnull(val char) RETURNS int LANGUAGE plpgsql AS $$
DECLARE
    ret int;
BEGIN
    --if coalesce(val, '-702584691') = '-702584691' then
    IF $1 IS NULL THEN
        ret = 1;
    ELSE
        ret = 0;
    END IF;

    RETURN ret;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.isnull(val varchar) RETURNS int LANGUAGE plpgsql AS $$
DECLARE
    ret int;
BEGIN
    --if coalesce(val, '-702584691') = '-702584691' then
    IF $1 IS NULL THEN
        ret = 1;
    ELSE
        ret = 0;
    END IF;

    RETURN ret;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.isnull(val text) RETURNS int LANGUAGE plpgsql AS $$
DECLARE
    ret int;
BEGIN
    --if coalesce(val, '-702584691') = '-702584691' then
    IF $1 IS NULL THEN
        ret = 1;
    ELSE
        ret = 0;
    END IF;

    RETURN ret;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.isnull(val date) RETURNS int LANGUAGE plpgsql AS $$
DECLARE
    ret int;
BEGIN
    ---if coalesce(val, '1000-02-01') = '1000-02-01' then
    IF $1 IS NULL THEN
        ret = 1;
    ELSE
        ret = 0;
    END IF;

    RETURN ret;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.isnull(val time) RETURNS int LANGUAGE plpgsql AS $$
DECLARE
    ret int;
BEGIN
    --if coalesce(val, '00:00:00') = '00:00:00' then
    IF $1 IS NULL THEN
        ret = 1;
    ELSE
        ret = 0;
    END IF;

    RETURN ret;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.isnull(val timestamp) RETURNS int LANGUAGE plpgsql AS $$
DECLARE
    ret int;
BEGIN
    --if coalesce(val, '1000-02-01 00:00:01') = '1000-02-01 00:00:01' then
    IF $1 IS NULL THEN
        ret = 1;
    ELSE
        ret = 0;
    END IF;

    RETURN ret;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.ifnull(mysql.tinyint, mysql.tinyint)
    RETURNS mysql.tinyint LANGUAGE plpgsql AS $$
BEGIN
    IF $1 IS NOT NULL THEN
        RETURN $1;
    ELSE
        RETURN $2;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.ifnull(mysql.smallint, mysql.smallint)
    RETURNS mysql.smallint LANGUAGE plpgsql AS $$
BEGIN
    IF $1 IS NOT NULL THEN
        RETURN $1;
    ELSE
        RETURN $2;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.ifnull(int, int) RETURNS int LANGUAGE plpgsql AS $$
BEGIN
    IF $1 IS NOT NULL THEN
        RETURN $1;
    ELSE
        RETURN $2;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.ifnull(bigint, bigint) RETURNS bigint LANGUAGE plpgsql AS $$
BEGIN
    IF $1 IS NOT NULL THEN
        RETURN $1;
    ELSE
        RETURN $2;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.ifnull(pg_catalog.bool, pg_catalog.bool)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
BEGIN
    IF $1 IS NOT NULL THEN
        RETURN $1;
    ELSE
        RETURN $2;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.ifnull(text, text) RETURNS text LANGUAGE plpgsql AS $$
BEGIN
    IF $1 IS NOT NULL THEN
        RETURN $1;
    ELSE
        RETURN $2;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.ifnull(varchar, varchar) RETURNS varchar LANGUAGE plpgsql AS $$
BEGIN
    IF $1 IS NOT NULL THEN
        RETURN $1;
    ELSE
        RETURN $2;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.ifnull(char, char) RETURNS char LANGUAGE plpgsql AS $$
BEGIN
    IF $1 IS NOT NULL THEN
        RETURN $1;
    ELSE
        RETURN $2;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.ifnull(float, float) RETURNS float LANGUAGE plpgsql AS $$
BEGIN
    IF $1 IS NOT NULL THEN
        RETURN $1;
    ELSE
        RETURN $2;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.ifnull(mysql.double, mysql.double)
    RETURNS mysql.double LANGUAGE plpgsql AS $$
BEGIN
    IF $1 IS NOT NULL THEN
        RETURN $1;
    ELSE
        RETURN $2;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.ifnull(numeric, numeric) RETURNS numeric LANGUAGE plpgsql AS $$
BEGIN
    IF $1 IS NOT NULL THEN
        RETURN $1;
    ELSE
        RETURN $2;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.ifnull(time, time) RETURNS time LANGUAGE plpgsql AS $$
BEGIN
    IF $1 IS NOT NULL THEN
        RETURN $1;
    ELSE
        RETURN $2;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.ifnull(date, date) RETURNS date LANGUAGE plpgsql AS $$
BEGIN
    IF $1 IS NOT NULL THEN
        RETURN $1;
    ELSE
        RETURN $2;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.ifnull(timestamp, timestamp)
    RETURNS timestamp LANGUAGE plpgsql AS $$
BEGIN
    IF $1 IS NOT NULL THEN
        RETURN $1;
    ELSE
        RETURN $2;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.ifnull(p1 pg_catalog.bool, p2 text)
    RETURNS text LANGUAGE sql IMMUTABLE AS $$
SELECT COALESCE(p1::text, p2);
$$;

CREATE OR REPLACE FUNCTION mysql.ifnull(p1 mysql.smallint, p2 text)
    RETURNS text LANGUAGE sql IMMUTABLE AS $$
SELECT COALESCE(p1::text, p2);
$$;

CREATE OR REPLACE FUNCTION mysql.ifnull(p1 int, p2 text) RETURNS text LANGUAGE sql IMMUTABLE AS $$
SELECT COALESCE(p1::text, p2);
$$;

CREATE OR REPLACE FUNCTION mysql.ifnull(p1 bigint, p2 text)
    RETURNS text LANGUAGE sql IMMUTABLE AS $$
SELECT COALESCE(p1::text, p2);
$$;

CREATE OR REPLACE FUNCTION mysql.ifnull(p1 numeric, p2 text)
    RETURNS text LANGUAGE sql IMMUTABLE AS $$
SELECT COALESCE(p1::text, p2);
$$;

CREATE OR REPLACE FUNCTION mysql.ifnull(p1 date, p2 text)
    RETURNS timestamp LANGUAGE sql IMMUTABLE AS $$
SELECT COALESCE(p1::text, p2);
$$;

CREATE OR REPLACE FUNCTION mysql.ifnull(p1 time, p2 text)
    RETURNS timestamp LANGUAGE sql IMMUTABLE AS $$
SELECT COALESCE(p1::text, p2);
$$;

CREATE OR REPLACE FUNCTION mysql.ifnull(p1 timestamp, p2 text)
    RETURNS timestamp LANGUAGE sql IMMUTABLE AS $$
SELECT COALESCE(p1::text, p2);
$$;

CREATE OR REPLACE FUNCTION mysql.ifnull(p1 timestamptz, p2 text)
    RETURNS timestamptz LANGUAGE sql IMMUTABLE AS $$
SELECT COALESCE(p1::text, p2);
$$;

CREATE OR REPLACE FUNCTION mysql.isnull(val json) RETURNS integer LANGUAGE plpgsql AS $$
    DECLARE
    ret int;
BEGIN
    IF COALESCE(val::text) = val::text THEN
        ret := 0;
    ELSE
        ret := 1;
    END IF;

    RETURN ret;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.isnull(pg_catalog.int2)
    RETURNS pg_catalog.bool LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF ($1 IS NULL) THEN
        RETURN TRUE;
    ELSE
        RETURN FALSE;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.isnull(pg_catalog.bool)
    RETURNS pg_catalog.bool LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF ($1 IS NULL) THEN
        RETURN TRUE;
    ELSE
        RETURN FALSE;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.ifnull(pg_catalog.varchar, pg_catalog.int8)
    RETURNS pg_catalog.varchar LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF $1 IS NOT NULL THEN
        RETURN $1;
    ELSE
        RETURN $2::pg_catalog.varchar;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.ifnull(pg_catalog.int8, pg_catalog.varchar)
    RETURNS pg_catalog.varchar LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF $1 IS NOT NULL THEN
        RETURN $1::pg_catalog.varchar;
    ELSE
        RETURN $2;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION mysql.ifnull(pg_catalog.text, pg_catalog.int8)
    RETURNS pg_catalog.text LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
    IF $1 IS NOT NULL THEN
        RETURN $1;
    ELSE
        RETURN $2::pg_catalog.text;
    END IF;
END;
$$;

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
        EXECUTE format($f$CREATE FUNCTION mysql.ifnull(%s, %s) RETURNS varchar LANGUAGE sql STABLE PARALLEL RESTRICTED
            AS 'SELECT COALESCE(mysql.concat_one($1)::varchar, mysql.concat_one($2)::varchar)'$f$,pair[1],pair[2]);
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
            EXECUTE format($f$CREATE FUNCTION mysql.if(%s, %s, %s) RETURNS varchar LANGUAGE sql STABLE PARALLEL RESTRICTED
                AS 'SELECT CASE WHEN mysql.binary_truth($1) THEN mysql.concat_one($2)::varchar ELSE mysql.concat_one($3)::varchar END'$f$,
                t,pair[1],pair[2]);
        END LOOP;
        EXECUTE format($f$CREATE FUNCTION mysql.if(%s, bool, bool) RETURNS bool LANGUAGE sql STABLE PARALLEL RESTRICTED
            AS 'SELECT CASE WHEN mysql.binary_truth($1) THEN $2 ELSE $3 END'$f$,t);
    END LOOP;
END $conditional_strings$;
