-- Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
-- Portions Copyright (c) 2019-2026, Halo Tech Co.,Ltd.
-- Final 1.9 release corrections, shared by fresh installs and upgrades.
SET LOCAL search_path = pg_catalog, mysql, public;

-- Keep the generic array identity: a bool[] overload alone makes integer[]
-- resolution ambiguous against the existing polymorphic function.
CREATE OR REPLACE FUNCTION mysql.array_to_string_for_mysql(anyarray,text) RETURNS text
    AS '$libdir/pg_mysql','mys_group_concat_binary' LANGUAGE C STABLE STRICT PARALLEL RESTRICTED;

-- FIND_IN_SET uses the caller's collation, but unlike ordinary equality it
-- must not pad comma-separated items with spaces. Check both directions,
-- including the bigint overload (e.g. FIND_IN_SET(1, '1 ')).
CREATE OR REPLACE FUNCTION mysql.find_in_set(text,text) RETURNS integer
LANGUAGE sql IMMUTABLE STRICT PARALLEL SAFE AS $$
    SELECT coalesce(min(pos), 0)::integer
    FROM pg_catalog.unnest(pg_catalog.string_to_array($2, ',')) WITH ORDINALITY AS items(item,pos)
    WHERE item = $1
      AND pg_catalog.octet_length(item) - pg_catalog.octet_length(pg_catalog.rtrim(item, ' '))
        = pg_catalog.octet_length($1) - pg_catalog.octet_length(pg_catalog.rtrim($1, ' '))
$$;
CREATE OR REPLACE FUNCTION mysql.find_in_set(bigint,text) RETURNS integer
LANGUAGE sql IMMUTABLE STRICT PARALLEL SAFE AS $$
    SELECT mysql.find_in_set($1::text, $2)
$$;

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

