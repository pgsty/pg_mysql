-- Inventory the dependent indexes (including expressions and predicates) and partition keys.
WITH owned AS (
    SELECT c.oid
    FROM pg_catalog.pg_collation c
    JOIN pg_catalog.pg_depend d ON d.classid='pg_collation'::regclass AND d.objid=c.oid
    JOIN pg_catalog.pg_extension e ON d.refclassid='pg_extension'::regclass AND d.refobjid=e.oid
    WHERE d.deptype='e' AND e.extname='pg_mysql' AND c.collname IN ('utf8mb4_bin','utf8mb4_general_ci')
), candidates AS (
    SELECT o.oid coll, i.indexrelid obj, 'index' kind
    FROM owned o JOIN pg_catalog.pg_index i ON o.oid=ANY(i.indcollation)
    UNION
    SELECT o.oid, p.partrelid, 'partition key'
    FROM owned o JOIN pg_catalog.pg_partitioned_table p ON o.oid=ANY(p.partcollation)
    UNION
    SELECT o.oid, d.objid, CASE WHEN i.indexrelid IS NULL THEN 'partition key' ELSE 'index' END
    FROM pg_catalog.pg_depend d
    LEFT JOIN pg_catalog.pg_attribute a ON d.refclassid='pg_class'::regclass AND
        (d.refobjid,d.refobjsubid)=(a.attrelid,a.attnum)
    JOIN owned o ON (d.refclassid='pg_collation'::regclass AND d.refobjid=o.oid) OR a.attcollation=o.oid
    LEFT JOIN pg_catalog.pg_index i ON i.indexrelid=d.objid
    LEFT JOIN pg_catalog.pg_partitioned_table p ON p.partrelid=d.objid
    WHERE d.classid='pg_class'::regclass AND (i.indexrelid IS NOT NULL OR p.partrelid IS NOT NULL)
)
SELECT coll::regcollation, obj::regclass, kind, c.collversion AS recorded,
       pg_catalog.pg_collation_actual_version(coll) AS actual
FROM candidates JOIN pg_catalog.pg_collation c ON c.oid=coll
ORDER BY 1,2,3;
