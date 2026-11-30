-- issue10
CREATE OR REPLACE FUNCTION mysql.getenv(text)
RETURNS pg_catalog.text
AS '$libdir/pg_mysql', 'getENV'
LANGUAGE C;

DELETE FROM mys_informa_schema.base_variables WHERE variable_name = 'datadir';
DELETE FROM mys_informa_schema.base_variables WHERE variable_name = 'character_sets_dir';
INSERT INTO mys_informa_schema.base_variables VALUES ('datadir', mysql.getenv('PGDATA'), mysql.getenv('PGDATA'), 0, true, false, null, null, null);
INSERT INTO mys_informa_schema.base_variables VALUES ('character_sets_dir', mysql.getenv('PGDATA'), mysql.getenv('PGDATA'), 0, true, false, null, null, null);





CREATE OR REPLACE FUNCTION mysql.uuid()
RETURNS text
AS
$$
BEGIN
    return gen_random_uuid();
END;
$$
LANGUAGE plpgsql;


create or replace function mysql.setval(regclass, bigint, boolean)
returns pg_catalog.int8
as '$libdir/pg_mysql', 'mysSetval3Oid'
language C
STRICT;


