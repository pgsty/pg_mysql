-- Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.

SET LOCAL search_path = pg_catalog, mysql, public;

-- Reconcile extension-owned table/view ACLs without touching non-extension user tables
DO $$
DECLARE
    rec record;
BEGIN
    FOR rec IN
        SELECT n.nspname, c.relname
        FROM pg_catalog.pg_depend d
        JOIN pg_catalog.pg_extension e
          ON e.oid = d.refobjid AND e.extname = 'pg_mysql'
        JOIN pg_catalog.pg_class c
          ON c.oid = d.objid AND d.classid = 'pg_catalog.pg_class'::pg_catalog.regclass
        JOIN pg_catalog.pg_namespace n
          ON n.oid = c.relnamespace
        WHERE d.deptype = 'e'
          AND c.relkind IN ('r', 'v', 'm', 'f', 'p')
          AND n.nspname IN ('mysql', 'mys_informa_schema', 'mys_sys', 'performance_schema')
    LOOP
        EXECUTE pg_catalog.format('REVOKE ALL ON TABLE %I.%I FROM PUBLIC', rec.nspname, rec.relname);
        IF rec.nspname = 'mysql' AND rec.relname = 'dual' THEN
            EXECUTE 'GRANT SELECT, REFERENCES ON TABLE mysql.dual TO PUBLIC';
        ELSE
            EXECUTE pg_catalog.format('GRANT SELECT ON TABLE %I.%I TO PUBLIC', rec.nspname, rec.relname);
        END IF;
    END LOOP;
END;
$$;
