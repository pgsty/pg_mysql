-- Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
\pset tuples_only on
CREATE EXTENSION citus;
SELECT citus_set_coordinator_host('localhost', current_setting('port')::int);
SELECT citus_set_node_property('localhost', current_setting('port')::int, 'shouldhaveshards', TRUE);
CREATE TABLE d (id bigint PRIMARY KEY, v text);
SELECT create_distributed_table('d', 'id');
INSERT INTO d SELECT i, md5(i::text) FROM generate_series(1, 10000) i;
SELECT 'distributed', count(*) FROM d;
CREATE EXTENSION citus_columnar;
CREATE TABLE c (id int, v text) USING columnar;
INSERT INTO c SELECT i, md5(i::text) FROM generate_series(1, 10000) i;
SELECT 'columnar', count(*), max(id) FROM c;
