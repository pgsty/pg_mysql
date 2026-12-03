-- MySQL value semantics (P0-4) | Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.

-- "/" yields DECIMAL (scale + 4), DIV is integer division, x/0 and x%0 are NULL
SELECT 5/2 AS a, 7/7 AS b, 1/3 AS c, -7/2 AS d, 5.0/2 AS e, 2.5/0.5 AS f, 10/4.000 AS g;
SELECT 5 DIV 2 AS a, -7 DIV 2 AS b, 5.5 DIV 2 AS c, 7 DIV 0 AS d;
SELECT 1/0 AS a, 5 % 0 AS b, mod(5, 0) AS c, 5 % 3 AS d, 5.5 % 2 AS e, "5"/"2" AS f, 1.0/0 AS g;

-- case-insensitive comparison for string columns (default collation), _bin stays binary
DROP TABLE IF EXISTS ci;
CREATE TABLE ci (id int PRIMARY KEY, name varchar(20), code varchar(20) COLLATE utf8mb4_bin,
                 t text, UNIQUE KEY uk_name (name));
INSERT INTO ci VALUES (1, "Alice", "Bob", "Hello World");
SELECT count(*) AS eq FROM ci WHERE name = "alice";
SELECT count(*) AS lk FROM ci WHERE name LIKE "ALI%";
SELECT count(*) AS bin_eq FROM ci WHERE code = "bob";
SELECT count(*) AS re FROM ci WHERE name REGEXP "^al";
SELECT count(*) AS rl FROM ci WHERE t RLIKE "world$";
SELECT locate("WORLD", t) AS loc, instr(t, "world") AS ins, t LIKE "%WORLD" AS tl FROM ci;
INSERT INTO ci VALUES (2, "ALICE", "x", "y");
SELECT name, count(*) FROM ci GROUP BY name;
DROP TABLE ci;

-- ON UPDATE CURRENT_TIMESTAMP
DROP TABLE IF EXISTS ts;
CREATE TABLE ts (id int PRIMARY KEY, v int,
                 updated_at datetime(3) DEFAULT "2000-01-01 00:00:00" ON UPDATE CURRENT_TIMESTAMP(3));
INSERT INTO ts (id, v) VALUES (1, 1), (2, 2);
UPDATE ts SET v = 10 WHERE id = 1;
SELECT id, updated_at > "2020-01-01" AS auto_updated FROM ts ORDER BY id;
UPDATE ts SET v = 20, updated_at = "2001-01-01 00:00:00" WHERE id = 2;
SELECT id, updated_at FROM ts WHERE id = 2;
UPDATE ts SET v = v WHERE id = 2;
SELECT id, updated_at FROM ts WHERE id = 2;
ALTER TABLE ts MODIFY updated_at datetime(3) DEFAULT "2000-01-01 00:00:00";
UPDATE ts SET v = 30 WHERE id = 2;
SELECT id, updated_at FROM ts WHERE id = 2;
ALTER TABLE ts ADD COLUMN touched timestamp NULL ON UPDATE CURRENT_TIMESTAMP;
UPDATE ts SET v = 40 WHERE id = 2;
SELECT id, touched IS NOT NULL AS touched FROM ts WHERE id = 2;
DROP TABLE ts;

-- AUTO_INCREMENT continues after explicit values; ALTER TABLE ... AUTO_INCREMENT
DROP TABLE IF EXISTS ai;
CREATE TABLE ai (id bigint NOT NULL AUTO_INCREMENT PRIMARY KEY, v int);
INSERT INTO ai (v) VALUES (1);
INSERT INTO ai (id, v) VALUES (100, 2);
INSERT INTO ai (v) VALUES (3);
INSERT INTO ai (id, v) VALUES (50, 4);
INSERT INTO ai (v) VALUES (5);
ALTER TABLE ai AUTO_INCREMENT = 1000;
INSERT INTO ai (v) VALUES (6);
UPDATE ai SET id = 2000 WHERE v = 6;
INSERT INTO ai (v) VALUES (7);
SELECT id, v FROM ai ORDER BY id;
DROP TABLE ai;

-- strict mode (default) rejects bad values; non-strict converts them with warnings
DROP TABLE IF EXISTS ns;
CREATE TABLE ns (i int, t tinyint, u tinyint UNSIGNED, n decimal(5,2), f double, s varchar(5), c char(3));
INSERT INTO ns VALUES ("12abc", 300, -5, 12345.678, "1.5e2x", "toolongvalue", "abcdef");
SET sql_mode = "";
INSERT INTO ns VALUES ("12abc", 300, -5, 12345.678, "1.5e2x", "toolongvalue", "abcdef");
INSERT INTO ns (i, s) VALUES ("abc", "ok"), (" 7 ", "中文字符测试");
UPDATE ns SET t = 1000 WHERE i = 7;
SELECT * FROM ns ORDER BY i;
SET sql_mode = "STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO";
INSERT INTO ns (i) VALUES (1/0);
SET sql_mode = "STRICT_TRANS_TABLES";
INSERT INTO ns (i) VALUES (1/0);
SELECT count(*) AS null_rows FROM ns WHERE i IS NULL;
SET sql_mode = "ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION";
DROP TABLE ns;
