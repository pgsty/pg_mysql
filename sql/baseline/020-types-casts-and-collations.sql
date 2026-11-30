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


update pg_cast set castcontext = 'i' where castsource = 23 and casttarget = 16;
update pg_cast set castcontext = 'a' where castsource = 16 and casttarget = 23;

create or replace function mysql.cast_boolean_to_tinyint(pg_catalog.bool) 
returns int2
as 
$$
begin
    if $1 then
        return 1;
    else
        return 0;
    end if;
end;
$$ 
language 'plpgsql' strict; 
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'pg_catalog.bool'::regtype AND casttarget = 'int2'::regtype) THEN
        create cast (pg_catalog.bool as int2) with function mysql.cast_boolean_to_tinyint as assignment;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (pg_catalog.bool AS int2)';
    END IF;
END $cast$;

create or replace function mysql.cast_boolean_to_bigint(pg_catalog.bool) 
returns int8
as 
$$
begin
    if $1 then
        return 1;
    else
        return 0;
    end if;
end;
$$ 
language 'plpgsql' strict; 
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'pg_catalog.bool'::regtype AND casttarget = 'int8'::regtype) THEN
        create cast (pg_catalog.bool as int8) with function mysql.cast_boolean_to_bigint as assignment;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (pg_catalog.bool AS int8)';
    END IF;
END $cast$;

CREATE OR REPLACE FUNCTION mysql.cast_bittext_to_bytea(text)
RETURNS bytea
AS '$libdir/pg_mysql', 'cast_bittext_to_bytea'
LANGUAGE C STRICT IMMUTABLE;

CREATE OR REPLACE FUNCTION mysql.cast_bit_to_bytea(bit)
RETURNS bytea
as 
$$
BEGIN
    return mysql.cast_bittext_to_bytea($1::text);
END; 
$$ 
language 'plpgsql'; 
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'pg_catalog.bit'::regtype AND casttarget = 'pg_catalog.bytea'::regtype) THEN
        create cast (pg_catalog.bit as pg_catalog.bytea) with function mysql.cast_bit_to_bytea as ASSIGNMENT;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (pg_catalog.bit AS pg_catalog.bytea)';
    END IF;
END $cast$;

CREATE OR REPLACE FUNCTION mysql.interval(text, integer)
RETURNS pg_catalog.interval
LANGUAGE c
IMMUTABLE PARALLEL SAFE STRICT
AS '$libdir/pg_mysql', $function$text_interval$function$;
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'text'::regtype AND casttarget = 'pg_catalog.interval'::regtype) THEN
        CREATE CAST(text as pg_catalog.interval) with function mysql.interval(text, integer) as implicit;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (text AS pg_catalog.interval)';
    END IF;
END $cast$;

CREATE OR REPLACE FUNCTION mysql.bit_to_text(pg_catalog.bit)
RETURNS text
AS '$libdir/pg_mysql', 'mys_bit_to_text'
LANGUAGE C STRICT IMMUTABLE;
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'pg_catalog.bit'::regtype AND casttarget = 'text'::regtype) THEN
        create cast (pg_catalog.bit as text) with function mysql.bit_to_text as ASSIGNMENT;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (pg_catalog.bit AS text)';
    END IF;
END $cast$;

DROP CAST IF EXISTS(pg_catalog.bit as bytea);
DROP FUNCTION IF EXISTS mysql.cast_bittext_to_bytea(text);
DROP FUNCTION IF EXISTS mysql.cast_bit_to_bytea(bit);
CREATE OR REPLACE FUNCTION mysql.cast_bit_to_bytea(pg_catalog.bit)
RETURNS bytea
AS '$libdir/pg_mysql', 'cast_bittext_to_bytea'
LANGUAGE C STRICT IMMUTABLE;
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'pg_catalog.bit'::regtype AND casttarget = 'bytea'::regtype) THEN
        create cast (pg_catalog.bit as bytea) with function mysql.cast_bit_to_bytea as ASSIGNMENT;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (pg_catalog.bit AS bytea)';
    END IF;
END $cast$;

CREATE OR REPLACE FUNCTION mysql.convert_text_to_bigint_for_mysql(text)
RETURNS int8
AS '$libdir/pg_mysql', 'convert_text_to_bigint_for_mysql'
LANGUAGE C STRICT IMMUTABLE;

create or replace function mysql.cast_char_to_tinyint(char)
returns int2
as
$$
DECLARE
    tmp int2;
begin
    if $1 is not null then
        tmp = (mysql.convert_text_to_bigint_for_mysql($1::text));
        if (tmp is not null) then
            return tmp::int2;
        else
            raise exception 'Data truncated';
        end if;
    else
        return null;
    end if;
end;
$$
language 'plpgsql';
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'char'::regtype AND casttarget = 'int2'::regtype) THEN
        create cast (char as int2) with function mysql.cast_char_to_tinyint as ASSIGNMENT;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (char AS int2)';
    END IF;
END $cast$;

create or replace function mysql.cast_char_to_int(char)
returns int4
as
$$
DECLARE
    tmp int4;
begin
    if $1 is not null then
        tmp = (mysql.convert_text_to_bigint_for_mysql($1::text));
        if (tmp is not null) then
            return tmp::int4;
        else
            raise exception 'Data truncated';
        end if;
    else
        return null;
    end if;
end;
$$
language 'plpgsql';
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'char'::regtype AND casttarget = 'int4'::regtype) THEN
        create cast (char as int4) with function mysql.cast_char_to_int as ASSIGNMENT;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (char AS int4)';
    END IF;
END $cast$;

create or replace function mysql.cast_char_to_bigint(char)
returns int8
as
$$
DECLARE
    tmp int8;
begin
    if $1 is not null then
        tmp = (mysql.convert_text_to_bigint_for_mysql($1::text));
        if (tmp is not null) then
            return tmp;
        else
            raise exception 'Data truncated';
        end if;
    else
        return null;
    end if;
end;
$$
language 'plpgsql';
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'char'::regtype AND casttarget = 'int8'::regtype) THEN
        create cast (char as int8) with function mysql.cast_char_to_bigint as ASSIGNMENT;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (char AS int8)';
    END IF;
END $cast$;

create or replace function mysql.cast_varchar_to_tinyint(varchar)
returns int2
as
$$
DECLARE
    tmp int2;
begin
    if $1 is not null then
        tmp = (mysql.convert_text_to_bigint_for_mysql($1::text));
        if (tmp is not null) then
            return tmp::int2;
        else
            raise exception 'Data truncated';
        end if;
    else
        return null;
    end if;
end;
$$
language 'plpgsql';
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'varchar'::regtype AND casttarget = 'int2'::regtype) THEN
        create cast (varchar as int2) with function mysql.cast_varchar_to_tinyint as ASSIGNMENT;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (varchar AS int2)';
    END IF;
END $cast$;

create or replace function mysql.cast_varchar_to_int(varchar)
returns int4
as
$$
DECLARE
    tmp int4;
begin
    if $1 is not null then
        tmp = (mysql.convert_text_to_bigint_for_mysql($1::text));
        if (tmp is not null) then
            return tmp::int4;
        else
            raise exception 'Data truncated';
        end if;
    else
        return null;
    end if;
end;
$$
language 'plpgsql';
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'varchar'::regtype AND casttarget = 'int4'::regtype) THEN
        create cast (varchar as int4) with function mysql.cast_varchar_to_int as ASSIGNMENT;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (varchar AS int4)';
    END IF;
END $cast$;

create or replace function mysql.cast_varchar_to_bigint(varchar)
returns int8
as
$$
DECLARE
    tmp int8;
begin
    if $1 is not null then
        tmp = (mysql.convert_text_to_bigint_for_mysql($1::text));
        if (tmp is not null) then
            return tmp;
        else
            raise exception 'Data truncated';
        end if;
    else
        return null;
    end if;
end;
$$
language 'plpgsql';
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'varchar'::regtype AND casttarget = 'int8'::regtype) THEN
        create cast (varchar as int8) with function mysql.cast_varchar_to_bigint as ASSIGNMENT;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (varchar AS int8)';
    END IF;
END $cast$;

create or replace function mysql.cast_text_to_tinyint(text)
returns int2
as
$$
DECLARE
    tmp int2;
begin
    if $1 is not null then
        tmp = (mysql.convert_text_to_bigint_for_mysql($1));
        if (tmp is not null) then
            return tmp::int2;
        else
            raise exception 'Data truncated';
        end if;
    else
        return null;
    end if;
end;
$$
language 'plpgsql';
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'text'::regtype AND casttarget = 'int2'::regtype) THEN
        create cast (text as int2) with function mysql.cast_text_to_tinyint as ASSIGNMENT;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (text AS int2)';
    END IF;
END $cast$;

create or replace function mysql.cast_text_to_int(text)
returns int4
as
$$
DECLARE
    tmp int4;
begin
    if $1 is not null then
        tmp = (mysql.convert_text_to_bigint_for_mysql($1));
        if (tmp is not null) then
            return tmp::int4;
        else
            raise exception 'Data truncated';
        end if;
    else
        return null;
    end if;
end;
$$
language 'plpgsql';
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'text'::regtype AND casttarget = 'int4'::regtype) THEN
        create cast (text as int4) with function mysql.cast_text_to_int as ASSIGNMENT;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (text AS int4)';
    END IF;
END $cast$;

create or replace function mysql.cast_text_to_bigint(text)
returns int8
as
$$
DECLARE
    tmp int8;
begin
    if $1 is not null then
        tmp = (mysql.convert_text_to_bigint_for_mysql($1));
        if (tmp is not null) then
            return tmp;
        else
            raise exception 'Data truncated';
        end if;
    else
        return null;
    end if;
end;
$$
language 'plpgsql';
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'text'::regtype AND casttarget = 'int8'::regtype) THEN
        create cast (text as int8) with function mysql.cast_text_to_bigint as ASSIGNMENT;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (text AS int8)';
    END IF;
END $cast$;

CREATE OR REPLACE FUNCTION mysql.convert_varbit_to_smallint(pg_catalog.varbit)
RETURNS pg_catalog.int2
AS '$libdir/pg_mysql', 'convertVarbitToSmallint'
LANGUAGE C STRICT IMMUTABLE;

create or replace function mysql.cast_varbit_to_smallint(pg_catalog.varbit)
returns pg_catalog.int2
as
$$
declare
    tmp pg_catalog.int2;
begin
    tmp = mysql.convert_varbit_to_smallint($1);
    if tmp is not null then
        return tmp;
    else
        raise exception 'Out of range';
    end if;
end;
$$
language 'plpgsql' strict;
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'pg_catalog.varbit'::regtype AND casttarget = 'pg_catalog.int2'::regtype) THEN
        create cast (pg_catalog.varbit as pg_catalog.int2) with function mysql.cast_varbit_to_smallint as ASSIGNMENT;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (pg_catalog.varbit AS pg_catalog.int2)';
    END IF;
END $cast$;

CREATE OR REPLACE FUNCTION mysql.convert_varbit_to_int(pg_catalog.varbit)
RETURNS pg_catalog.int4
AS '$libdir/pg_mysql', 'convertVarbitToInt'
LANGUAGE C STRICT IMMUTABLE;

create or replace function mysql.cast_varbit_to_int(pg_catalog.varbit)
returns pg_catalog.int4
as
$$
declare
    tmp pg_catalog.int4;
begin
    tmp = mysql.convert_varbit_to_int($1);
    if tmp is not null then
        return tmp;
    else
        raise exception 'Out of range';
    end if;
end;
$$
language 'plpgsql' strict;
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'pg_catalog.varbit'::regtype AND casttarget = 'pg_catalog.int4'::regtype) THEN
        create cast (pg_catalog.varbit as pg_catalog.int4) with function mysql.cast_varbit_to_int as ASSIGNMENT;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (pg_catalog.varbit AS pg_catalog.int4)';
    END IF;
END $cast$;

CREATE OR REPLACE FUNCTION mysql.convert_varbit_to_bigint(pg_catalog.varbit)
RETURNS pg_catalog.int8
AS '$libdir/pg_mysql', 'convertVarbitToBigint'
LANGUAGE C STRICT IMMUTABLE;

create or replace function mysql.cast_varbit_to_bigint(pg_catalog.varbit)
returns pg_catalog.int8
as
$$
declare
    tmp pg_catalog.int8;
begin
    tmp = mysql.convert_varbit_to_bigint($1);
    if tmp is not null then
        return tmp;
    else
        raise exception 'Out of range';
    end if;
end;
$$
language 'plpgsql' strict;
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'pg_catalog.varbit'::regtype AND casttarget = 'pg_catalog.int8'::regtype) THEN
        create cast (pg_catalog.varbit as pg_catalog.int8) with function mysql.cast_varbit_to_bigint as ASSIGNMENT;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (pg_catalog.varbit AS pg_catalog.int8)';
    END IF;
END $cast$;

CREATE OR REPLACE FUNCTION mysql.convert_smallint_to_varbit(pg_catalog.int2)
RETURNS pg_catalog.varbit
AS '$libdir/pg_mysql', 'convertSmallintToVarbit'
LANGUAGE C STRICT IMMUTABLE;

create or replace function mysql.cast_smallint_to_varbit(pg_catalog.int2)
returns pg_catalog.varbit
as
$$
begin
    return mysql.convert_smallint_to_varbit($1);
end;
$$
language 'plpgsql' strict;
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'pg_catalog.int2'::regtype AND casttarget = 'pg_catalog.varbit'::regtype) THEN
        create cast (pg_catalog.int2 as pg_catalog.varbit) with function mysql.cast_smallint_to_varbit as assignment;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (pg_catalog.int2 AS pg_catalog.varbit)';
    END IF;
END $cast$;

CREATE OR REPLACE FUNCTION mysql.convert_int_to_varbit(pg_catalog.int4)
returns pg_catalog.varbit
AS '$libdir/pg_mysql', 'convertIntToVarbit'
LANGUAGE C STRICT IMMUTABLE;

create or replace function mysql.cast_int_to_varbit(pg_catalog.int4)
returns pg_catalog.varbit
as
$$
begin
    return mysql.convert_int_to_varbit($1);
end;
$$
language 'plpgsql' strict;
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'pg_catalog.int4'::regtype AND casttarget = 'pg_catalog.varbit'::regtype) THEN
        create cast (pg_catalog.int4 as pg_catalog.varbit) with function mysql.cast_int_to_varbit as assignment;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (pg_catalog.int4 AS pg_catalog.varbit)';
    END IF;
END $cast$;

CREATE OR REPLACE FUNCTION mysql.convert_bigint_to_varbit(pg_catalog.int8)
RETURNS pg_catalog.varbit
AS '$libdir/pg_mysql', 'convertBigintToVarbit'
LANGUAGE C STRICT IMMUTABLE;

create or replace function mysql.cast_bigint_to_varbit(pg_catalog.int8)
returns pg_catalog.varbit
as
$$
begin
    return mysql.convert_bigint_to_varbit($1);
end;
$$
language 'plpgsql' strict;
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'pg_catalog.int8'::regtype AND casttarget = 'pg_catalog.varbit'::regtype) THEN
        create cast (pg_catalog.int8 as pg_catalog.varbit) with function mysql.cast_bigint_to_varbit as assignment;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (pg_catalog.int8 AS pg_catalog.varbit)';
    END IF;
END $cast$;

create or replace function mysql.cast_bool_to_varbit(pg_catalog.bool)
returns pg_catalog.varbit
as
$$
begin
    if $1 then
        return b'1';
    else
        return b'0';
    end if;
end;
$$
language 'plpgsql' strict;
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'pg_catalog.bool'::regtype AND casttarget = 'pg_catalog.varbit'::regtype) THEN
        create cast (pg_catalog.bool as pg_catalog.varbit) with function mysql.cast_bool_to_varbit as assignment;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (pg_catalog.bool AS pg_catalog.varbit)';
    END IF;
END $cast$;

create or replace function mysql.bytea2int8(pg_catalog.bytea)
returns pg_catalog.int8
as '$libdir/pg_mysql', 'mys_bytea2int8'
LANGUAGE C STRICT IMMUTABLE;
-- PG18 has a built-in bytea -> int8 cast
-- create cast(pg_catalog.bytea as pg_catalog.int8) with function mysql.bytea2int8(pg_catalog.bytea) as assignment;

create or replace function mysql.bytea2int4(pg_catalog.bytea)
returns pg_catalog.int4
as '$libdir/pg_mysql', 'mys_bytea2int4'
LANGUAGE C STRICT IMMUTABLE;
-- PG18 has a built-in bytea -> int4 cast
-- create cast(pg_catalog.bytea as pg_catalog.int4) with function mysql.bytea2int4(pg_catalog.bytea) as assignment;

create or replace function mysql.bytea2int2(pg_catalog.bytea)
returns pg_catalog.int2
as '$libdir/pg_mysql', 'mys_bytea2int2'
LANGUAGE C STRICT IMMUTABLE;
-- PG18 has a built-in bytea -> int2 cast
-- create cast(pg_catalog.bytea as pg_catalog.int2) with function mysql.bytea2int2(pg_catalog.bytea) as assignment;

create or replace function mysql.bytea2numeric(pg_catalog.bytea)
returns pg_catalog.numeric
as '$libdir/pg_mysql', 'mys_bytea2numeric'
LANGUAGE C STRICT IMMUTABLE;
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'pg_catalog.bytea'::regtype AND casttarget = 'pg_catalog.numeric'::regtype) THEN
        create cast(pg_catalog.bytea as pg_catalog.numeric) with function mysql.bytea2numeric(pg_catalog.bytea) as assignment;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (pg_catalog.bytea AS pg_catalog.numeric)';
    END IF;
END $cast$;

create or replace function mysql.bytea2float8(pg_catalog.bytea)
returns pg_catalog.float8
as '$libdir/pg_mysql', 'mys_bytea2float8'
LANGUAGE C STRICT IMMUTABLE;
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'pg_catalog.bytea'::regtype AND casttarget = 'pg_catalog.float8'::regtype) THEN
        create cast(pg_catalog.bytea as pg_catalog.float8) with function mysql.bytea2float8(pg_catalog.bytea) as assignment;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (pg_catalog.bytea AS pg_catalog.float8)';
    END IF;
END $cast$;

create or replace function mysql.bytea2float4(pg_catalog.bytea)
returns pg_catalog.float4
as '$libdir/pg_mysql', 'mys_bytea2float4'
LANGUAGE C STRICT IMMUTABLE;
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'pg_catalog.bytea'::regtype AND casttarget = 'pg_catalog.float4'::regtype) THEN
        create cast(pg_catalog.bytea as pg_catalog.float4) with function mysql.bytea2float4(pg_catalog.bytea) as assignment;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (pg_catalog.bytea AS pg_catalog.float4)';
    END IF;
END $cast$;

create or replace function mysql.bytea2text(pg_catalog.bytea)
returns pg_catalog.text
as '$libdir/pg_mysql', 'mys_bytea2text'
LANGUAGE C STRICT IMMUTABLE;
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'pg_catalog.bytea'::regtype AND casttarget = 'pg_catalog.text'::regtype) THEN
        create cast(pg_catalog.bytea as pg_catalog.text) with function mysql.bytea2text(pg_catalog.bytea) as assignment;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (pg_catalog.bytea AS pg_catalog.text)';
    END IF;
END $cast$;

create or replace function mysql.bytea2varchar(pg_catalog.bytea)
returns pg_catalog.varchar
as '$libdir/pg_mysql', 'mys_bytea2varchar'
LANGUAGE C STRICT IMMUTABLE;
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'pg_catalog.bytea'::regtype AND casttarget = 'pg_catalog.varchar'::regtype) THEN
        create cast(pg_catalog.bytea as pg_catalog.varchar) with function mysql.bytea2varchar(pg_catalog.bytea) as assignment;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (pg_catalog.bytea AS pg_catalog.varchar)';
    END IF;
END $cast$;

create or replace function mysql.bytea2bpchar(pg_catalog.bytea)
returns pg_catalog.bpchar
as '$libdir/pg_mysql', 'mys_bytea2bpchar'
LANGUAGE C STRICT IMMUTABLE;
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'pg_catalog.bytea'::regtype AND casttarget = 'pg_catalog.bpchar'::regtype) THEN
        create cast(pg_catalog.bytea as pg_catalog.bpchar) with function mysql.bytea2bpchar(pg_catalog.bytea) as assignment;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (pg_catalog.bytea AS pg_catalog.bpchar)';
    END IF;
END $cast$;

create or replace function mysql.bytea2date(pg_catalog.bytea)
returns pg_catalog.date
as '$libdir/pg_mysql', 'mys_bytea2date'
LANGUAGE C STRICT IMMUTABLE;
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'pg_catalog.bytea'::regtype AND casttarget = 'pg_catalog.date'::regtype) THEN
        create cast(pg_catalog.bytea as pg_catalog.date) with function mysql.bytea2date(pg_catalog.bytea) as assignment;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (pg_catalog.bytea AS pg_catalog.date)';
    END IF;
END $cast$;

create or replace function mysql.bytea2time(pg_catalog.bytea)
returns pg_catalog.time
as '$libdir/pg_mysql', 'mys_bytea2time'
LANGUAGE C STRICT IMMUTABLE;
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'pg_catalog.bytea'::regtype AND casttarget = 'pg_catalog.time'::regtype) THEN
        create cast(pg_catalog.bytea as pg_catalog.time) with function mysql.bytea2time(pg_catalog.bytea) as assignment;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (pg_catalog.bytea AS pg_catalog.time)';
    END IF;
END $cast$;

create or replace function mysql.bytea2timetz(pg_catalog.bytea)
returns pg_catalog.timetz
as '$libdir/pg_mysql', 'mys_bytea2timetz'
LANGUAGE C STRICT IMMUTABLE;
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'pg_catalog.bytea'::regtype AND casttarget = 'pg_catalog.timetz'::regtype) THEN
        create cast(pg_catalog.bytea as pg_catalog.timetz) with function mysql.bytea2timetz(pg_catalog.bytea) as assignment;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (pg_catalog.bytea AS pg_catalog.timetz)';
    END IF;
END $cast$;

create or replace function mysql.bytea2timestamp(pg_catalog.bytea)
returns pg_catalog.timestamp
as '$libdir/pg_mysql', 'mys_bytea2timestamp'
LANGUAGE C STRICT IMMUTABLE;
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'pg_catalog.bytea'::regtype AND casttarget = 'pg_catalog.timestamp'::regtype) THEN
        create cast(pg_catalog.bytea as pg_catalog.timestamp) with function mysql.bytea2timestamp(pg_catalog.bytea) as assignment;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (pg_catalog.bytea AS pg_catalog.timestamp)';
    END IF;
END $cast$;

create or replace function mysql.bytea2timestamptz(pg_catalog.bytea)
returns pg_catalog.timestamptz
as '$libdir/pg_mysql', 'mys_bytea2timestamptz'
LANGUAGE C STRICT IMMUTABLE;
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'pg_catalog.bytea'::regtype AND casttarget = 'pg_catalog.timestamptz'::regtype) THEN
        create cast(pg_catalog.bytea as pg_catalog.timestamptz) with function mysql.bytea2timestamptz(pg_catalog.bytea) as assignment;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (pg_catalog.bytea AS pg_catalog.timestamptz)';
    END IF;
END $cast$;

create or replace function mysql.bytea2bool(pg_catalog.bytea)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'mys_bytea2bool'
LANGUAGE C STRICT IMMUTABLE;
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'pg_catalog.bytea'::regtype AND casttarget = 'pg_catalog.bool'::regtype) THEN
        create cast(pg_catalog.bytea as pg_catalog.bool) with function mysql.bytea2bool(pg_catalog.bytea) as assignment;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (pg_catalog.bytea AS pg_catalog.bool)';
    END IF;
END $cast$;

create or replace function mysql.bytea2bit(pg_catalog.bytea)
returns pg_catalog.bit
as '$libdir/pg_mysql', 'mys_bytea2bit'
LANGUAGE C STRICT IMMUTABLE;
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'pg_catalog.bytea'::regtype AND casttarget = 'pg_catalog.bit'::regtype) THEN
        create cast(pg_catalog.bytea as pg_catalog.bit) with function mysql.bytea2bit(pg_catalog.bytea) as assignment;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (pg_catalog.bytea AS pg_catalog.bit)';
    END IF;
END $cast$;

create or replace function mysql.bytea2varbit(pg_catalog.bytea)
returns pg_catalog.varbit
as '$libdir/pg_mysql', 'mys_bytea2varbit'
LANGUAGE C STRICT IMMUTABLE;
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'pg_catalog.bytea'::regtype AND casttarget = 'pg_catalog.varbit'::regtype) THEN
        create cast(pg_catalog.bytea as pg_catalog.varbit) with function mysql.bytea2varbit(pg_catalog.bytea) as assignment;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (pg_catalog.bytea AS pg_catalog.varbit)';
    END IF;
END $cast$;

create or replace function mysql.cast_smallint_to_boolean(int2)
returns pg_catalog.bool
as
$$
begin
    if $1 != 0 then
        return true;
    else
        return false;
    end if;
end;
$$
language 'plpgsql' strict;
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'int2'::regtype AND casttarget = 'pg_catalog.bool'::regtype) THEN
        create cast (int2 as pg_catalog.bool) with function mysql.cast_smallint_to_boolean as implicit;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (int2 AS pg_catalog.bool)';
    END IF;
END $cast$;

create or replace function mysql.cast_bigint_to_boolean(int8)
returns pg_catalog.bool
as
$$
begin
    if $1 != 0 then
        return true;
    else
        return false;
    end if;
end;
$$
language 'plpgsql' strict;
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'int8'::regtype AND casttarget = 'pg_catalog.bool'::regtype) THEN
        create cast (int8 as pg_catalog.bool) with function mysql.cast_bigint_to_boolean as implicit;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (int8 AS pg_catalog.bool)';
    END IF;
END $cast$;

create or replace function mysql.cast_bit_to_boolean(pg_catalog.bit)
returns pg_catalog.bool
as
$$
begin
    if pg_catalog.int8($1) != 0 then
        return true;
    else
        return false;
    end if;
end;
$$
language 'plpgsql' strict;
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'pg_catalog.bit'::regtype AND casttarget = 'pg_catalog.bool'::regtype) THEN
        create cast (pg_catalog.bit as pg_catalog.bool) with function mysql.cast_bit_to_boolean as implicit;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (pg_catalog.bit AS pg_catalog.bool)';
    END IF;
END $cast$;

create or replace function mysql.cast_varbit_to_boolean(pg_catalog.varbit)
returns pg_catalog.bool
as
$$
begin
    if pg_catalog.int8($1) != 0 then
        return true;
    else
        return false;
    end if;
end;
$$
language 'plpgsql' strict;
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'pg_catalog.varbit'::regtype AND casttarget = 'pg_catalog.bool'::regtype) THEN
        create cast (pg_catalog.varbit as pg_catalog.bool) with function mysql.cast_varbit_to_boolean as implicit;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (pg_catalog.varbit AS pg_catalog.bool)';
    END IF;
END $cast$;

DROP FUNCTION IF EXISTS mysql.convert_varbit_to_smallint(pg_catalog.varbit) cascade;
CREATE OR REPLACE FUNCTION mysql.convert_varbit_to_smallint(pg_catalog.varbit)
RETURNS pg_catalog.int2
AS '$libdir/pg_mysql', 'convertVarbitToSmallint'
LANGUAGE C STRICT IMMUTABLE;

drop function if exists mysql.cast_varbit_to_smallint(pg_catalog.varbit) cascade;
create or replace function mysql.cast_varbit_to_smallint(pg_catalog.varbit)
returns pg_catalog.int2
as
$$
declare
tmp pg_catalog.int2;
begin
    tmp = mysql.convert_varbit_to_smallint($1);
    if tmp is not null then
        return tmp;
    else
        raise exception 'Out of range';
    end if;
end;
$$
language 'plpgsql' strict;
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'pg_catalog.varbit'::regtype AND casttarget = 'pg_catalog.int2'::regtype) THEN
        create cast (pg_catalog.varbit as pg_catalog.int2) with function mysql.cast_varbit_to_smallint as ASSIGNMENT;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (pg_catalog.varbit AS pg_catalog.int2)';
    END IF;
END $cast$;

DROP FUNCTION IF EXISTS mysql.convert_varbit_to_int(pg_catalog.varbit) cascade;
CREATE OR REPLACE FUNCTION mysql.convert_varbit_to_int(pg_catalog.varbit)
RETURNS pg_catalog.int4
AS '$libdir/pg_mysql', 'convertVarbitToInt'
LANGUAGE C STRICT IMMUTABLE;

drop function if exists mysql.cast_varbit_to_int(pg_catalog.varbit) cascade;
create or replace function mysql.cast_varbit_to_int(pg_catalog.varbit)
returns pg_catalog.int4
as
$$
declare
tmp pg_catalog.int4;
begin
    tmp = mysql.convert_varbit_to_int($1);
    if tmp is not null then
        return tmp;
    else
        raise exception 'Out of range';
    end if;
end;
$$
language 'plpgsql' strict;
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'pg_catalog.varbit'::regtype AND casttarget = 'pg_catalog.int4'::regtype) THEN
        create cast (pg_catalog.varbit as pg_catalog.int4) with function mysql.cast_varbit_to_int as ASSIGNMENT;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (pg_catalog.varbit AS pg_catalog.int4)';
    END IF;
END $cast$;

DROP FUNCTION IF EXISTS mysql.convert_varbit_to_bigint(pg_catalog.varbit) cascade;
CREATE OR REPLACE FUNCTION mysql.convert_varbit_to_bigint(pg_catalog.varbit)
RETURNS pg_catalog.int8
AS '$libdir/pg_mysql', 'convertVarbitToBigint'
LANGUAGE C STRICT IMMUTABLE;

DROP function if exists mysql.cast_varbit_to_bigint(pg_catalog.varbit) cascade;
create or replace function mysql.cast_varbit_to_bigint(pg_catalog.varbit)
returns pg_catalog.int8
as
$$
declare
tmp pg_catalog.int8;
begin
    tmp = mysql.convert_varbit_to_bigint($1);
    if tmp is not null then
        return tmp;
    else
        raise exception 'Out of range';
    end if;
end;
$$
language 'plpgsql' strict;
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'pg_catalog.varbit'::regtype AND casttarget = 'pg_catalog.int8'::regtype) THEN
        create cast (pg_catalog.varbit as pg_catalog.int8) with function mysql.cast_varbit_to_bigint as ASSIGNMENT;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (pg_catalog.varbit AS pg_catalog.int8)';
    END IF;
END $cast$;

DROP FUNCTION IF EXISTS mysql.convert_smallint_to_varbit(pg_catalog.int2) cascade;
CREATE OR REPLACE FUNCTION mysql.convert_smallint_to_varbit(pg_catalog.int2)
RETURNS pg_catalog.varbit
AS '$libdir/pg_mysql', 'convertSmallintToVarbit'
LANGUAGE C STRICT IMMUTABLE;

drop function if exists mysql.cast_smallint_to_varbit(pg_catalog.int2) cascade;
create or replace function mysql.cast_smallint_to_varbit(pg_catalog.int2)
returns pg_catalog.varbit
as
$$
begin
    return mysql.convert_smallint_to_varbit($1);
end;
$$
language 'plpgsql' strict;
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'pg_catalog.int2'::regtype AND casttarget = 'pg_catalog.varbit'::regtype) THEN
        create cast (pg_catalog.int2 as pg_catalog.varbit) with function mysql.cast_smallint_to_varbit as assignment;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (pg_catalog.int2 AS pg_catalog.varbit)';
    END IF;
END $cast$;

DROP FUNCTION IF EXISTS mysql.convert_int_to_varbit(pg_catalog.int4) cascade;
CREATE OR REPLACE FUNCTION mysql.convert_int_to_varbit(pg_catalog.int4)
returns pg_catalog.varbit
AS '$libdir/pg_mysql', 'convertIntToVarbit'
LANGUAGE C STRICT IMMUTABLE;

drop function if exists mysql.cast_int_to_varbit(pg_catalog.int4) cascade;
create or replace function mysql.cast_int_to_varbit(pg_catalog.int4)
returns pg_catalog.varbit
as
$$
begin
    return mysql.convert_int_to_varbit($1);
end;
$$
language 'plpgsql' strict;
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'pg_catalog.int4'::regtype AND casttarget = 'pg_catalog.varbit'::regtype) THEN
        create cast (pg_catalog.int4 as pg_catalog.varbit) with function mysql.cast_int_to_varbit as assignment;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (pg_catalog.int4 AS pg_catalog.varbit)';
    END IF;
END $cast$;

DROP FUNCTION IF EXISTS mysql.convert_bigint_to_varbit(pg_catalog.int8) cascade;
CREATE OR REPLACE FUNCTION mysql.convert_bigint_to_varbit(pg_catalog.int8)
RETURNS pg_catalog.varbit
AS '$libdir/pg_mysql', 'convertBigintToVarbit'
LANGUAGE C STRICT IMMUTABLE;

drop function if exists mysql.cast_bigint_to_varbit(pg_catalog.int8) cascade;
create or replace function mysql.cast_bigint_to_varbit(pg_catalog.int8)
returns pg_catalog.varbit
as
$$
begin
    return mysql.convert_bigint_to_varbit($1);
end;
$$
language 'plpgsql' strict;
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'pg_catalog.int8'::regtype AND casttarget = 'pg_catalog.varbit'::regtype) THEN
        create cast (pg_catalog.int8 as pg_catalog.varbit) with function mysql.cast_bigint_to_varbit as assignment;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (pg_catalog.int8 AS pg_catalog.varbit)';
    END IF;
END $cast$;

drop function if exists mysql.cast_bool_to_varbit(pg_catalog.bool) cascade;
create or replace function mysql.cast_bool_to_varbit(pg_catalog.bool)
returns pg_catalog.varbit
as
$$
begin
    if $1 then
        return b'1';
    else
        return b'0';
    end if;
end;
$$
language 'plpgsql' strict;
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'pg_catalog.bool'::regtype AND casttarget = 'pg_catalog.varbit'::regtype) THEN
        create cast (pg_catalog.bool as pg_catalog.varbit) with function mysql.cast_bool_to_varbit as assignment;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (pg_catalog.bool AS pg_catalog.varbit)';
    END IF;
END $cast$;

drop function if exists mysql.cast_text_to_time(pg_catalog.text) cascade;
create or replace function mysql.cast_text_to_time(pg_catalog.text)
returns pg_catalog.time
as
$$
begin
    return pg_catalog.time_in($1::cstring, 0::Oid, -1);
end;
$$
language 'plpgsql' strict;
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'pg_catalog.text'::regtype AND casttarget = 'pg_catalog.time'::regtype) THEN
        create cast (pg_catalog.text as pg_catalog.time) with function mysql.cast_text_to_time as ASSIGNMENT;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (pg_catalog.text AS pg_catalog.time)';
    END IF;
END $cast$;

drop function if exists mysql.cast_text_to_date(pg_catalog.text) cascade;
create or replace function mysql.cast_text_to_date(pg_catalog.text)
returns pg_catalog.date
as
$$
begin
    return pg_catalog.date_in($1::cstring);
end;
$$
language 'plpgsql' strict;
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'pg_catalog.text'::regtype AND casttarget = 'pg_catalog.date'::regtype) THEN
        create cast (pg_catalog.text as pg_catalog.date) with function mysql.cast_text_to_date as ASSIGNMENT;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (pg_catalog.text AS pg_catalog.date)';
    END IF;
END $cast$;

drop function if exists mysql.cast_text_to_timestamp(pg_catalog.text) cascade;
create or replace function mysql.cast_text_to_timestamp(pg_catalog.text)
returns pg_catalog.timestamp
as
$$
begin
    return pg_catalog.timestamp_in($1::cstring, 0::Oid, -1);
end;
$$
language 'plpgsql' strict;
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'pg_catalog.text'::regtype AND casttarget = 'pg_catalog.timestamp'::regtype) THEN
        create cast (pg_catalog.text as pg_catalog.timestamp) with function mysql.cast_text_to_timestamp as ASSIGNMENT;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (pg_catalog.text AS pg_catalog.timestamp)';
    END IF;
END $cast$;

drop function if exists mysql.cast_text_to_timestamptz(pg_catalog.text) cascade;
create or replace function mysql.cast_text_to_timestamptz(pg_catalog.text)
returns pg_catalog.timestamptz
as
$$
begin
    return pg_catalog.timestamptz_in($1::cstring, 0::Oid, -1);
end;
$$
language 'plpgsql' strict;
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'pg_catalog.text'::regtype AND casttarget = 'pg_catalog.timestamptz'::regtype) THEN
        create cast (pg_catalog.text as pg_catalog.timestamptz) with function mysql.cast_text_to_timestamptz as ASSIGNMENT;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (pg_catalog.text AS pg_catalog.timestamptz)';
    END IF;
END $cast$;

CREATE OR REPLACE FUNCTION mysql.convert_text_to_float8(pg_catalog.text)
RETURNS pg_catalog.float8
AS '$libdir/pg_mysql', 'convertTextToDouble'
LANGUAGE C STRICT IMMUTABLE;
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'pg_catalog.text'::regtype AND casttarget = 'pg_catalog.float8'::regtype) THEN
        create cast (pg_catalog.text as pg_catalog.float8) with function mysql.convert_text_to_float8 as ASSIGNMENT;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (pg_catalog.text AS pg_catalog.float8)';
    END IF;
END $cast$;

CREATE OR REPLACE FUNCTION mysql.convert_varchar_to_float8(pg_catalog.varchar)
RETURNS pg_catalog.float8
AS
$$
BEGIN
    return mysql.convert_text_to_float8($1::text);
END;
$$
LANGUAGE plpgsql;
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'pg_catalog.varchar'::regtype AND casttarget = 'pg_catalog.float8'::regtype) THEN
        create cast (pg_catalog.varchar as pg_catalog.float8) with function mysql.convert_varchar_to_float8 as ASSIGNMENT;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (pg_catalog.varchar AS pg_catalog.float8)';
    END IF;
END $cast$;

CREATE OR REPLACE FUNCTION mysql.convert_char_to_float8(pg_catalog.char)
RETURNS pg_catalog.float8
AS
$$
BEGIN
    return mysql.convert_text_to_float8($1::text);
END;
$$
LANGUAGE plpgsql;
DO $cast$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_cast WHERE castsource = 'pg_catalog.char'::regtype AND casttarget = 'pg_catalog.float8'::regtype) THEN
        create cast (pg_catalog.char as pg_catalog.float8) with function mysql.convert_char_to_float8 as ASSIGNMENT;
    ELSE
        RAISE NOTICE 'pg_mysql: keeping the existing cast (pg_catalog.char AS pg_catalog.float8)';
    END IF;
END $cast$;


CREATE TYPE mysql.enum_proc AS ENUM('FUNCTION', 'PROCEDURE');
CREATE TYPE mysql.enum_security AS ENUM('INVOKER', 'DEFINER');


-- 如果OS上的icu是50.*版，则需要使用下面这个方式
-- 如果OS上的icu是60.*版及以上，则使用下面两个方式都可以
CREATE COLLATION mysql.case_insensitive (provider = icu, locale = '@colStrength=secondary', deterministic = false);
CREATE COLLATION mysql.ignore_accents (provider = icu, locale = 'und-u-ks-level1-kc-true', deterministic = false);






