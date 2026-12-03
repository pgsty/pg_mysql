-- Multi-table UPDATE (issue #1): the JOIN form must not crash the backend, | Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
-- and the comma form must match whole table names / aliases.
DROP TABLE IF EXISTS uj_t, uj_u, uj_o, uj_oi;
CREATE TABLE uj_t (id int PRIMARY KEY, v int, w int);
CREATE TABLE uj_u (id int PRIMARY KEY, v int);
INSERT INTO uj_t VALUES (1, 1, 0), (2, 2, 0), (3, 3, 0);
INSERT INTO uj_u VALUES (1, 10), (3, 30);

-- the reported crash: qualified SET target
UPDATE uj_t JOIN uj_u ON uj_t.id = uj_u.id SET uj_t.v = uj_u.v;
SELECT * FROM uj_t ORDER BY id;

-- aliases, INNER, several assignments, extra WHERE
UPDATE uj_t AS a INNER JOIN uj_u b ON a.id = b.id SET a.v = b.v + 1, a.w = 7 WHERE b.v > 10;
SELECT * FROM uj_t ORDER BY id;

-- an unqualified target column belongs to the left table
UPDATE uj_t JOIN uj_u ON uj_t.id = uj_u.id SET w = w + 1;
SELECT * FROM uj_t ORDER BY id;

-- comma form; aliases sharing a prefix ("o", "oi") used to be rejected
CREATE TABLE uj_o (id int PRIMARY KEY, total int);
CREATE TABLE uj_oi (id int PRIMARY KEY, amount int);
INSERT INTO uj_o VALUES (1, 0), (2, 0);
INSERT INTO uj_oi VALUES (1, 5), (2, 6);
UPDATE uj_o o, uj_oi oi SET o.total = oi.amount WHERE o.id = oi.id AND oi.amount > 5;
SELECT * FROM uj_o ORDER BY id;
UPDATE uj_o, uj_oi SET uj_o.total = uj_oi.amount + 100 WHERE uj_o.id = uj_oi.id;
SELECT * FROM uj_o ORDER BY id;
-- qualifiers compare case-insensitively (lower_case_table_names=1; MySQL
-- with lower_case_table_names=0 rejects A.w); IGNORE is accepted with JOIN
UPDATE uj_t AS a JOIN uj_u b ON a.id = b.id SET A.w = 9;
UPDATE IGNORE uj_t JOIN uj_u ON uj_t.id = uj_u.id SET uj_t.v = uj_t.v + 1;
SELECT * FROM uj_t ORDER BY id;
DROP TABLE uj_t, uj_u, uj_o, uj_oi;
