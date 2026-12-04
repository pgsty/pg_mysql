-- Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
-- Check the executable comment against the numeric version advertised to clients.
SET @xe_ver = CAST(SUBSTRING_INDEX(VERSION(), '.', 1) AS UNSIGNED) * 10000
            + CAST(SUBSTRING_INDEX(SUBSTRING_INDEX(VERSION(), '.', 2), '.', -1) AS UNSIGNED) * 100
            + CAST(SUBSTRING_INDEX(SUBSTRING_INDEX(VERSION(), '-', 1), '.', -1) AS UNSIGNED);
SELECT 1 /*! + 1 */ AS a, 1 /*!50000 + 1 */ AS b, 1 /*!50732 + 1 */ AS c,
       (1 /*!50733 + 1 */) = IF(@xe_ver >= 50733, 2, 1) AS d,
       (1 /*!80016 + 1 */) = IF(@xe_ver >= 80016, 2, 1) AS e, 1 /*!+1*/ AS f;
SELECT 2*/*c*/3 AS g, /*!40001 'a*/b' */ AS h, /*+ hint */ 5 AS j;

-- statements mysqldump wraps in executable comments
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
SELECT @@sql_mode AS dump_mode;
/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
DROP VIEW IF EXISTS xe_v;
DROP TABLE IF EXISTS xe_t;
CREATE TABLE xe_t (id int PRIMARY KEY, v decimal(8,2)) /*!40100 DEFAULT CHARSET=utf8mb4 */;
/*!40000 ALTER TABLE `xe_t` DISABLE KEYS */;
INSERT INTO xe_t VALUES (1, 1.5), (2, 2.5);
/*!40000 ALTER TABLE `xe_t` ENABLE KEYS */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`dbuser_mysql`@`%` SQL SECURITY DEFINER */
/*!50001 VIEW `xe_v` AS SELECT sum(`xe_t`.`v`) AS `total` FROM `xe_t` */;
SELECT * FROM xe_v;
DROP VIEW xe_v;
DROP TABLE xe_t;
