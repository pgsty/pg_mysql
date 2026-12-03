-- MySQL transaction rules: autocommit = 0, implicit commits, multi-statement autocommit | Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
DROP TABLE IF EXISTS tx;
CREATE TABLE tx (id int PRIMARY KEY, note varchar(32));

-- autocommit = 0 starts a transaction lazily; ROLLBACK undoes it
SET autocommit = 0;
SELECT @@autocommit;
INSERT INTO tx VALUES (1, 'rolled back');
ROLLBACK;
SELECT 'after rollback', count(*) FROM tx;

-- COMMIT makes it permanent
INSERT INTO tx VALUES (1, 'committed');
COMMIT;
ROLLBACK;
SELECT 'after commit', count(*) FROM tx;

-- BEGIN implicitly commits the open transaction
INSERT INTO tx VALUES (2, 'implicit commit by BEGIN');
BEGIN;
ROLLBACK;
SELECT 'after begin+rollback', count(*) FROM tx;

-- DDL implicitly commits (before and after)
INSERT INTO tx VALUES (3, 'implicit commit by DDL');
CREATE TABLE tx_ddl (id int);
ROLLBACK;
SELECT 'after ddl+rollback', count(*) FROM tx;
SELECT 'ddl survived', count(*) FROM tx_ddl;
DROP TABLE tx_ddl;

-- SET autocommit = 1 commits
INSERT INTO tx VALUES (4, 'commit by set autocommit=1');
SET autocommit = 1;
ROLLBACK;
SELECT 'after set autocommit=1', count(*) FROM tx;

-- SET autocommit = FALSE / ON forms
SET SESSION autocommit = FALSE;
SELECT @@autocommit;
SET autocommit = ON;
SELECT @@autocommit;

-- autocommit = 1: each statement of a multi-statement query commits on its own
DELIMITER //
INSERT INTO tx VALUES (5, 'kept'); INSERT INTO tx VALUES (1, 'duplicate'); INSERT INTO tx VALUES (6, 'not run') //
DELIMITER ;
SELECT 'multi-statement', group_concat(id ORDER BY id) FROM tx;

-- statement-level rollback: the failing INSERT is undone, the transaction goes on,
-- and BEGIN commits it (MySQL keeps 7)
BEGIN;
INSERT INTO tx VALUES (7, 'in failed txn');
INSERT INTO tx VALUES (1, 'duplicate');
BEGIN;
INSERT INTO tx VALUES (8, 'new txn');
COMMIT;
SELECT 'after error+begin', group_concat(id ORDER BY id) FROM tx;

-- also for syntax errors and unknown tables
BEGIN;
INSERT INTO tx VALUES (9, 'before errors');
selec 1;
SELECT * FROM no_such_table;
INSERT INTO tx VALUES (10, 'after errors');
COMMIT;
SELECT 'after syntax error', group_concat(id ORDER BY id) FROM tx;

-- SET does not start a transaction under autocommit = 0
SET autocommit = 0;
SET @a = 1;
BEGIN;
COMMIT;
SET autocommit = 1;

-- COMMIT of a transaction PostgreSQL had to abort is an error, not an OK
SELECT set_config('mysql.statement_rollback', 'off', FALSE) AS statement_rollback;
BEGIN;
INSERT INTO tx VALUES (1, 'duplicate');
COMMIT;
SELECT set_config('mysql.statement_rollback', 'on', FALSE) AS statement_rollback;
DROP TABLE tx;
