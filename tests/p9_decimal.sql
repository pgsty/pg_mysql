-- DECIMAL (issue #5): precision and scale reach SHOW COLUMNS and | Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
-- information_schema (and so SHOW CREATE TABLE and dumps); a bare DECIMAL
-- is DECIMAL(10,0) as in MySQL.
DROP TABLE IF EXISTS dec_t;
CREATE TABLE dec_t (a decimal(8,2), b decimal, c numeric(5), d dec(0), e decimal(65,30));
INSERT INTO dec_t VALUES (1.2345, 1.5, 12345.6, 7.7, 1.5);
SELECT * FROM dec_t;
SELECT column_name, column_type, numeric_precision, numeric_scale
  FROM information_schema.columns
 WHERE table_schema = database() AND table_name = 'dec_t' ORDER BY ordinal_position;
SELECT CAST(1.25 AS decimal(5,1)) AS c2, CAST(2.5 AS decimal(0)) AS c3;
DROP TABLE dec_t;
