-- Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
\pset tuples_only on
CREATE EXTENSION pg_cron;
SELECT 'scheduled', cron.schedule('nightly', '0 3 * * *', 'SELECT 1') > 0;
SELECT 'jobs', count(*) FROM cron.job;
