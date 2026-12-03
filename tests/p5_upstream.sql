-- Upstream behaviour (2c26131..90fc8d7) carried into pg_mysql. | Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
-- Expected output: expected/p5_upstream.out (tests/run.sh compares it). covers: SPEC-018/AC-4
DROP USER IF EXISTS u5;

-- 0d621b7 / cdbd589 / 1b250eb: CREATE USER ... IDENTIFIED BY, ALTER USER, DROP USER
CREATE USER u5 IDENTIFIED BY 'Pass.5a';
ALTER USER u5 PASSWORD 'Pass.5b';
DROP USER u5;

-- f3e3e15: ALTER SYSTEM answers with an OK packet
ALTER SYSTEM SET work_mem = '8MB';
ALTER SYSTEM RESET work_mem;

-- 264834a: SHOW ENGINE ... STATUS is rejected with a clear message
SHOW ENGINE innodb STATUS;

-- 3e43ac3: SHOW CHARACTER SET WHERE ...
SHOW CHARACTER SET WHERE charset = 'utf8mb4';

-- 45a0039: @@datadir comes from the server's data directory
SELECT @@datadir IS NOT NULL AND @@datadir <> '' AS has_datadir;

-- d86ca29: uuid() without uuid-ossp
SELECT length(uuid()) AS len, uuid() REGEXP '^[0-9a-f-]{36}$' AS fmt;

-- 6d871d5 (14.18): column collations
--   *_ci -> case-insensitive, other names -> case-sensitive,
--   no COLLATE -> case-insensitive unless the table's COLLATE= is not *_ci,
--   MODIFY without COLLATE -> case-insensitive, COLLATE on non-strings ignored
CREATE TABLE c1 (a varchar(10), b varchar(10) COLLATE utf8mb4_bin,
                 c text COLLATE utf8mb4_general_ci, d int COLLATE utf8mb4_bin);
INSERT INTO c1 VALUES ('abc', 'abc', 'abc', 1);
SELECT (SELECT count(*) FROM c1 WHERE a = 'ABC') AS a_ci,
       (SELECT count(*) FROM c1 WHERE b = 'ABC') AS b_bin,
       (SELECT count(*) FROM c1 WHERE c = 'ABC') AS c_ci;
CREATE TABLE c2 (a varchar(10), b char(5) COLLATE utf8mb4_unicode_ci)
  DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_bin;
INSERT INTO c2 VALUES ('abc', 'abc');
SELECT (SELECT count(*) FROM c2 WHERE a = 'ABC') AS a_tbl_bin,
       (SELECT count(*) FROM c2 WHERE b = 'ABC') AS b_ci;
ALTER TABLE c2 MODIFY a varchar(20);
ALTER TABLE c2 ADD COLUMN e varchar(5) COLLATE latin1_bin;
INSERT INTO c2 VALUES ('x', 'x', 'xyz');
SELECT (SELECT count(*) FROM c2 WHERE a = 'ABC') AS a_modified,
       (SELECT count(*) FROM c2 WHERE e = 'XYZ') AS e_bin;
-- f3518a1: Collation column / COLLATE in SHOW CREATE TABLE (portable MySQL names)
SHOW FULL COLUMNS FROM c1;
SHOW CREATE TABLE c2;
-- SHOW CREATE TABLE output replays
CREATE TABLE c3 (a varchar(5) COLLATE case_sensitive, b varchar(5) COLLATE case_insensitive);
INSERT INTO c3 VALUES ('abc', 'abc');
SELECT (SELECT count(*) FROM c3 WHERE a = 'ABC') AS a_cs, (SELECT count(*) FROM c3 WHERE b = 'ABC') AS b_ci;

-- aa679e6 / e4f58ea: type display (year, binary, varbinary, bit)
CREATE TABLE ty (y year, bi binary(4), vb varbinary(8), bt bit(3));
SHOW COLUMNS FROM ty;

-- 154ce7a: AUTO_INCREMENT
--   ALTER TABLE ... AUTO_INCREMENT on an empty table resets the counter
CREATE TABLE ai (id int AUTO_INCREMENT PRIMARY KEY, v int);
INSERT INTO ai(v) VALUES (1), (2), (3);
DELETE FROM ai;
ALTER TABLE ai AUTO_INCREMENT = 1;
INSERT INTO ai(v) VALUES (4);
ALTER TABLE ai AUTO_INCREMENT = 1;
INSERT INTO ai(v) VALUES (5);
SELECT id FROM ai ORDER BY id;
--   start values beyond int4
CREATE TABLE ai2 (id bigint AUTO_INCREMENT PRIMARY KEY, v int) AUTO_INCREMENT = 3000000000;
INSERT INTO ai2(v) VALUES (1);
ALTER TABLE ai2 AUTO_INCREMENT = 5000000000;
INSERT INTO ai2(v) VALUES (2);
SELECT id FROM ai2 ORDER BY id;
--   MODIFY / CHANGE keep, drop or add AUTO_INCREMENT
CREATE TABLE am (id int AUTO_INCREMENT PRIMARY KEY, v int);
INSERT INTO am(v) VALUES (1), (2);
ALTER TABLE am MODIFY id bigint AUTO_INCREMENT;
INSERT INTO am(v) VALUES (3);
ALTER TABLE am CHANGE id id2 bigint NOT NULL AUTO_INCREMENT;
INSERT INTO am(id2, v) VALUES (10, 4);
INSERT INTO am(v) VALUES (5);
SELECT id2, v FROM am ORDER BY id2;
ALTER TABLE am MODIFY id2 bigint NOT NULL;
INSERT INTO am(v) VALUES (6);
CREATE TABLE an (id int NOT NULL PRIMARY KEY, v int);
INSERT INTO an VALUES (5, 1), (7, 2);
ALTER TABLE an MODIFY id int NOT NULL AUTO_INCREMENT;
INSERT INTO an(v) VALUES (3);
SELECT id, v FROM an ORDER BY id;
--   mysql.setval() only moves the counter forward
SELECT mysql.setval('test.ai_id_seq', 100, TRUE) AS r1;
SELECT mysql.setval('test.ai_id_seq', 50, TRUE) AS r2;
INSERT INTO ai(v) VALUES (6);
SELECT max(id) FROM ai;

-- 154ce7a: the connection survives a syntax error
selec 1;
SELECT 'alive' AS conn;

-- ecd1942: with autocommit=0, COMMIT / ROLLBACK start a new transaction
CREATE TABLE tx (v int);
SET autocommit = 0;
INSERT INTO tx VALUES (1);
COMMIT;
INSERT INTO tx VALUES (2);
ROLLBACK;
INSERT INTO tx VALUES (3);
COMMIT;
SET autocommit = 1;
SELECT v FROM tx ORDER BY v;
