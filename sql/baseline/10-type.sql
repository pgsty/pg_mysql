-- Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
-- Portions Copyright (c) 2019-2026, Halo Tech Co.,Ltd.

SET LOCAL search_path = mysql, pg_catalog, public;

CREATE DOMAIN mysql.tinyint AS pg_catalog.int2 CHECK ((-128 <= VALUE) AND (VALUE <= 127));
CREATE DOMAIN mysql."tinyint signed" AS pg_catalog.int2 CHECK ((-128 <= VALUE) AND (VALUE <= 127));
CREATE DOMAIN mysql."tinyint unsigned" AS pg_catalog.int2 CHECK ((0 <= VALUE) AND (VALUE <= 255));
CREATE DOMAIN mysql.tinyint1 AS pg_catalog.int2 CHECK ((-128 <= VALUE) AND (VALUE <= 127));
CREATE DOMAIN mysql."tinyint1 signed" AS pg_catalog.int2 CHECK ((-128 <= VALUE) AND (VALUE <= 127));
CREATE DOMAIN mysql."tinyint1 unsigned" AS pg_catalog.int2 CHECK ((0 <= VALUE) AND (VALUE <= 255));
CREATE DOMAIN mysql.smallint AS pg_catalog.int2;
CREATE DOMAIN mysql."smallint signed" AS pg_catalog.int2;
CREATE DOMAIN mysql."smallint unsigned" AS pg_catalog.int4 CHECK ((0 <= VALUE) AND (VALUE <= 65535));
CREATE DOMAIN mysql.mediumint AS pg_catalog.int4 CHECK ((-8388608 <= VALUE) AND (VALUE <= 8388607));
CREATE DOMAIN mysql."mediumint signed" AS pg_catalog.int4 CHECK ((-8388608 <= VALUE) AND (VALUE <= 8388607));
CREATE DOMAIN mysql."mediumint unsigned" AS pg_catalog.int4 CHECK ((0 <= VALUE) AND (VALUE <= 16777215));

-- CREATE DOMAIN mysql.int AS pg_catalog.int4;
CREATE DOMAIN mysql."int signed" AS pg_catalog.int4;
CREATE DOMAIN mysql."int unsigned" AS pg_catalog.int8 CHECK ((0 <= VALUE) AND (VALUE <= 4294967295));

-- CREATE DOMAIN mysql.bigint AS pg_catalog.int8;
CREATE DOMAIN mysql."bigint signed" AS pg_catalog.int8;
CREATE DOMAIN mysql."bigint unsigned" AS pg_catalog.int8 CHECK (0 <= VALUE);

-- CREATE DOMAIN mysql.char AS pg_catalog.bpchar;
-- CREATE DOMAIN mysql.varchar AS pg_catalog.varchar;
CREATE DOMAIN mysql.real AS pg_catalog.float8;
CREATE DOMAIN mysql.double AS pg_catalog.float8;
CREATE DOMAIN mysql.datetime AS pg_catalog.timestamp;

-- CREATE DOMAIN mysql.tinytext AS pg_catalog.text;
-- CREATE DOMAIN mysql.text AS pg_catalog.text;
-- CREATE DOMAIN mysql."text byte" AS pg_catalog.bytea;
-- CREATE DOMAIN mysql.mediumtext AS pg_catalog.text;
-- CREATE DOMAIN mysql.longtext AS pg_catalog.text;
CREATE DOMAIN mysql.binary AS pg_catalog.bytea;
CREATE DOMAIN mysql.varbinary AS pg_catalog.bytea;

-- CREATE DOMAIN mysql.bit AS pg_catalog.bytea;
-- CREATE DOMAIN mysql.tinyblob AS pg_catalog.bytea;
CREATE DOMAIN mysql.blob AS pg_catalog.bytea;

-- CREATE DOMAIN mysql.mediumblob AS pg_catalog.bytea;
-- CREATE DOMAIN mysql.longblob AS pg_catalog.bytea;
CREATE DOMAIN mysql.year_ AS pg_catalog.int4 CHECK ((1901 <= VALUE) AND (VALUE <= 2155));

-- ICU 50.x uses the legacy locale syntax in case_insensitive.
-- ICU 60 and later also accept the language tag used by ignore_accents.
CREATE COLLATION mysql.case_insensitive (PROVIDER = icu, LOCALE = '@colStrength=secondary', DETERMINISTIC = FALSE);
CREATE COLLATION mysql.ignore_accents (PROVIDER = icu, LOCALE = 'und-u-ks-level1-kc-true', DETERMINISTIC = FALSE);

-- ---------------------------------------------------------------------------
-- Collations.  mys_rewrite.c maps COLLATE *_ci to mysql.case_insensitive
-- (ICU, nondeterministic) and other collations (utf8mb4_bin, ...) to
-- mysql.case_sensitive: code point order, like *_bin.  String columns
-- without COLLATE get mysql.default_collation (case_insensitive), or
-- case_sensitive when the table's COLLATE= is not a _ci collation.
-- ---------------------------------------------------------------------------
CREATE COLLATION mysql.case_sensitive FROM "C";
