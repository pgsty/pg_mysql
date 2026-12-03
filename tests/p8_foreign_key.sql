-- FOREIGN KEY (issue #2): MySQL foreign keys are enforced and their actions | Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
-- run; FOREIGN_KEY_CHECKS=0 turns both off for the session, as in InnoDB.
DROP TABLE IF EXISTS fk_item, fk_order, fk_cust, fk_tree;
CREATE TABLE fk_cust (id int PRIMARY KEY, name varchar(20));
CREATE TABLE fk_order (id int PRIMARY KEY, cust int, KEY (cust),
  CONSTRAINT fk_order_cust FOREIGN KEY (cust) REFERENCES fk_cust (id)
  ON DELETE CASCADE ON UPDATE CASCADE);
CREATE TABLE fk_item (id int PRIMARY KEY, ord int, KEY (ord),
  FOREIGN KEY (ord) REFERENCES fk_order (id) ON DELETE SET NULL);
INSERT INTO fk_cust VALUES (1, 'a'), (2, 'b');
INSERT INTO fk_order VALUES (10, 1), (20, 2);
INSERT INTO fk_item VALUES (100, 10), (200, 20);

-- ON DELETE CASCADE, then SET NULL one level down; ON UPDATE CASCADE
DELETE FROM fk_cust WHERE id = 1;
SELECT * FROM fk_order ORDER BY id;
SELECT * FROM fk_item ORDER BY id;
UPDATE fk_cust SET id = 3 WHERE id = 2;
SELECT * FROM fk_order ORDER BY id;

-- FOREIGN_KEY_CHECKS=0: neither checks nor actions
SET foreign_key_checks = 0;
INSERT INTO fk_order VALUES (30, 99);
DELETE FROM fk_cust WHERE id = 3;
SELECT * FROM fk_order ORDER BY id;
SET foreign_key_checks = 1;
SELECT @@foreign_key_checks;

-- mysqldump loads self-referencing rows in key order under checks off
CREATE TABLE fk_tree (id int PRIMARY KEY, parent int, KEY (parent),
  FOREIGN KEY (parent) REFERENCES fk_tree (id));
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
INSERT INTO fk_tree VALUES (1, 2), (2, NULL);
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
SELECT @@foreign_key_checks;
SELECT * FROM fk_tree ORDER BY id;
DROP TABLE fk_item, fk_order, fk_cust, fk_tree;
