-- Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
\pset tuples_only on
CREATE EXTENSION vector;
CREATE TABLE v (id int, e vector(3));
INSERT INTO v SELECT i, ARRAY[random(), random(), random()]::vector FROM generate_series(1, 5000) i;
CREATE INDEX ON v USING hnsw (e vector_l2_ops);
SET enable_seqscan = OFF;
SELECT 'knn', count(*) FROM (SELECT id FROM v ORDER BY e <-> '[0.5,0.5,0.5]' LIMIT 5) s;
