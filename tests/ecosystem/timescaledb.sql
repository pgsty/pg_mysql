-- Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
\pset tuples_only on
CREATE EXTENSION timescaledb;
CREATE TABLE m (t timestamptz NOT NULL, dev int, val float8);
SELECT create_hypertable('m', by_range('t', interval '1 day'));
INSERT INTO m SELECT ts, n % 10, random() FROM generate_series('2026-01-01'::timestamptz, '2026-01-10', interval '1 minute') WITH ORDINALITY AS s(ts, n);
SELECT 'buckets', count(*) FROM (SELECT time_bucket('1 hour', t), avg(val) FROM m GROUP BY 1) s;
ALTER TABLE m SET (timescaledb.compress, timescaledb.compress_segmentby = 'dev');
SELECT 'compressed', count(*) FROM (SELECT compress_chunk(c) FROM show_chunks('m') c) s;
SELECT 'rows', count(*) FROM m;
