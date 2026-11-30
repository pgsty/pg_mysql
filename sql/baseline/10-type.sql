-- Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
-- Portions Copyright (c) 2019-2026, Halo Tech Co.,Ltd.

SET LOCAL search_path = mysql, pg_catalog, public;

create domain mysql.tinyint as pg_catalog.int2 check((-128 <= value) and (VALUE <= 127));
create domain mysql."tinyint signed" as pg_catalog.int2 check((-128 <= value) and (VALUE <= 127));
create domain mysql."tinyint unsigned" as pg_catalog.int2 check((0 <= value) and (VALUE <= 255));
create domain mysql.tinyint1 as pg_catalog.int2 check((-128 <= value) and (VALUE <= 127));
create domain mysql."tinyint1 signed" as pg_catalog.int2 check((-128 <= value) and (VALUE <= 127));
create domain mysql."tinyint1 unsigned" as pg_catalog.int2 check((0 <= value) and (VALUE <= 255));
create domain mysql.smallint as pg_catalog.int2;
create domain mysql."smallint signed" as pg_catalog.int2;
create domain mysql."smallint unsigned" as pg_catalog.int4 check((0 <= value) and (VALUE <= 65535));
create domain mysql.mediumint as pg_catalog.int4 check((-8388608 <= value) and (VALUE <= 8388607));
create domain mysql."mediumint signed" as pg_catalog.int4 check((-8388608 <= value) and (VALUE <= 8388607));
create domain mysql."mediumint unsigned" as pg_catalog.int4 check((0 <= VALUE) and (VALUE <= 16777215));

--create domain mysql.int as pg_catalog.int4;
create domain mysql."int signed" as pg_catalog.int4;
create domain mysql."int unsigned" as pg_catalog.int8 check((0 <= VALUE) and (VALUE <= 4294967295));

--create domain mysql.bigint as pg_catalog.int8;
create domain mysql."bigint signed" as pg_catalog.int8;
create domain mysql."bigint unsigned" as pg_catalog.int8 check(0 <= VALUE);

-- create domain mysql.char as pg_catalog.bpchar;
-- create domain mysql.varchar as pg_catalog.varchar;
create domain mysql.real as pg_catalog.float8;
create domain mysql.double as pg_catalog.float8;
create domain mysql.datetime as pg_catalog.timestamp;

--create domain mysql.tinytext as pg_catalog.text;
--create domain mysql.text as pg_catalog.text;
--create domain mysql."text byte" as pg_catalog.bytea;
--create domain mysql.mediumtext as pg_catalog.text;
--create domain mysql.longtext as pg_catalog.text;
create domain mysql.binary as pg_catalog.bytea;
create domain mysql.varbinary as pg_catalog.bytea;

--create domain mysql.bit as pg_catalog.bytea;
--create domain mysql.tinyblob as pg_catalog.bytea;
create domain mysql.blob as pg_catalog.bytea;

--create domain mysql.mediumblob as pg_catalog.bytea;
--create domain mysql.longblob as pg_catalog.bytea;
create domain mysql.year_ as pg_catalog.int4 check((1901 <= VALUE) and (VALUE <= 2155));

-- 如果OS上的icu是50.*版，则需要使用下面这个方式
-- 如果OS上的icu是60.*版及以上，则使用下面两个方式都可以
CREATE COLLATION mysql.case_insensitive (provider = icu, locale = '@colStrength=secondary', deterministic = false);
CREATE COLLATION mysql.ignore_accents (provider = icu, locale = 'und-u-ks-level1-kc-true', deterministic = false);

-- ---------------------------------------------------------------------------
-- Collations.  mys_rewrite.c maps COLLATE *_ci to mysql.case_insensitive
-- (ICU, nondeterministic) and other collations (utf8mb4_bin, ...) to
-- mysql.case_sensitive: code point order, like *_bin.  String columns
-- without COLLATE get mysql.default_collation (case_insensitive), or
-- case_sensitive when the table's COLLATE= is not a _ci collation.
-- ---------------------------------------------------------------------------
CREATE COLLATION mysql.case_sensitive FROM "C";
