# Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
import os,pathlib,sys
src=pathlib.Path(os.environ['BINARY_FIX_READONLY_REPO']).resolve()/'contrib/aux_mysql'
lib=sys.argv[1]
# Supply the SQL dependencies of the upstream aux_mysql 1.9 reference module.
s='''DROP SCHEMA IF EXISTS mysql CASCADE;
DROP SCHEMA IF EXISTS review_fix_binary CASCADE;
CREATE SCHEMA mysql;
CREATE DOMAIN mysql.blob AS bytea;
CREATE DOMAIN mysql.binary AS bytea;
CREATE DOMAIN mysql.varbinary AS bytea;
SET search_path=mysql,pg_catalog;
CREATE FUNCTION mysql.str_to_double(text) RETURNS float8 LANGUAGE sql IMMUTABLE AS 'SELECT $1::float8';
CREATE FUNCTION mysql.mys_div_float8(float8, float8) RETURNS float8 LANGUAGE sql IMMUTABLE AS 'SELECT $1 / NULLIF($2,0)';
CREATE FUNCTION mysql.mys_mod_numeric(numeric, numeric) RETURNS numeric LANGUAGE sql IMMUTABLE AS 'SELECT mod($1,NULLIF($2,0))';
CREATE FUNCTION mysql.mys_div_numeric(numeric, numeric) RETURNS numeric LANGUAGE sql IMMUTABLE AS 'SELECT $1 / NULLIF($2,0)';
CREATE FUNCTION mysql.mys_div_int8(int8, int8) RETURNS numeric LANGUAGE sql IMMUTABLE AS 'SELECT $1::numeric / NULLIF($2,0)';
CREATE FUNCTION mysql.int_div(numeric, numeric) RETURNS int8 LANGUAGE sql IMMUTABLE AS 'SELECT trunc($1 / NULLIF($2,0))::int8';
BEGIN;
'''
for name in ['aux_mysql_binary.sql','aux_mysql_fix_binary.sql']:
    for line in (src/'sql'/name).read_text().splitlines():
        if not line.startswith('\\echo'):
            s+=line+'\n'
s+="""CREATE FUNCTION mysql.get_lock("any", "any") RETURNS int8 LANGUAGE C VOLATILE AS '$libdir/aux_mysql', 'mys_get_lock';
CREATE FUNCTION mysql.release_lock("any") RETURNS int8 LANGUAGE C VOLATILE AS '$libdir/aux_mysql', 'mys_release_lock';
CREATE FUNCTION mysql.is_free_lock("any") RETURNS int8 LANGUAGE C VOLATILE AS '$libdir/aux_mysql', 'mys_is_free_lock';
CREATE FUNCTION mysql.release_all_locks() RETURNS int8 LANGUAGE C VOLATILE AS '$libdir/aux_mysql', 'mys_release_all_locks';
"""
s+="""CREATE FUNCTION mysql.locate(text, text) RETURNS int4 LANGUAGE C IMMUTABLE STRICT AS '$libdir/aux_mysql', 'mys_string_locate';
CREATE FUNCTION mysql.locate(text, text, int4) RETURNS int4 LANGUAGE C IMMUTABLE AS '$libdir/aux_mysql', 'mys_string_locate';
CREATE FUNCTION mysql.instr(text, text) RETURNS int4 LANGUAGE C IMMUTABLE STRICT AS '$libdir/aux_mysql', 'mys_string_instr';
CREATE FUNCTION mysql.if(int4, text, text) RETURNS text LANGUAGE sql AS 'SELECT CASE WHEN $1<>0 THEN $2 ELSE $3 END';
CREATE FUNCTION mysql.ifnull(text, text) RETURNS text LANGUAGE sql AS 'SELECT COALESCE($1,$2)';
"""
s+="CREATE FUNCTION mysql.review_fix_value(text, bool DEFAULT FALSE) RETURNS text LANGUAGE C VOLATILE AS '$libdir/aux_mysql', 'review_fix_value';\nCOMMIT;\n"
s=s.replace('$libdir/aux_mysql',lib)
(pathlib.Path(os.environ['BINARY_FIX_BUILD_DIR'])/'setup.sql').write_text(s)
