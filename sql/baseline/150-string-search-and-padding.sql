CREATE OR REPLACE FUNCTION mysql.texteq(text, text)
returns pg_catalog.bool
AS '$libdir/pg_mysql', 'texteq_mys'
LANGUAGE C STRICT IMMUTABLE;

CREATE OR REPLACE FUNCTION mysql.text_instr(text, text)
RETURNS integer
AS '$libdir/pg_mysql', 'text_instr'
LANGUAGE C
STRICT
IMMUTABLE
PARALLEL SAFE;

CREATE OR REPLACE FUNCTION mysql.instr(text, text)
RETURNS integer
AS
$$
BEGIN
    return mysql.text_instr($1, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.instr(text, numeric)
RETURNS integer
AS
$$
BEGIN
    return mysql.text_instr($1, $2::text);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.instr(numeric, text)
RETURNS integer
AS
$$
BEGIN
    return mysql.text_instr($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.instr(numeric, numeric)
RETURNS integer
AS
$$
BEGIN
    return mysql.text_instr($1::text, $2::text);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.instr(time, text)
RETURNS integer
AS
$$
BEGIN
    return mysql.text_instr($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.instr(time, numeric)
RETURNS integer
AS
$$
BEGIN
    return mysql.text_instr($1::text, $2::text);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.instr(timestamp, text)
RETURNS integer
AS
$$
BEGIN
    return mysql.text_instr($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.instr(timestamp, numeric)
RETURNS integer
AS
$$
BEGIN
    return mysql.text_instr($1::text, $2::text);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.instr(timestamptz, text)
RETURNS integer
AS
$$
BEGIN
    return mysql.text_instr($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.instr(timestamptz, numeric)
RETURNS integer
AS
$$
BEGIN
    return mysql.text_instr($1::text, $2::text);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.check_set(text, text)
returns pg_catalog.bool
AS '$libdir/pg_mysql', 'check_set'
LANGUAGE C
STRICT
IMMUTABLE
PARALLEL SAFE;

CREATE OR REPLACE FUNCTION mysql.mid(text, int)
RETURNS text
AS
$$
BEGIN
    return mysql.substring($1, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.mid(mysql.smallint, int)
RETURNS text
AS
$$
BEGIN
    return mysql.mid($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.mid(int, int)
RETURNS text
AS
$$
BEGIN
    return mysql.mid($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.mid(bigint, int)
RETURNS text
AS
$$
BEGIN
    return mysql.mid($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.mid(date, int)
RETURNS text
AS
$$
BEGIN
    return mysql.mid($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.mid(time, int)
RETURNS text
AS
$$
BEGIN
    return mysql.mid($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.mid(timestamp, int)
RETURNS text
AS
$$
BEGIN
    return mysql.mid($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.mid(timestamptz, int)
RETURNS text
AS
$$
BEGIN
    return mysql.mid($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.mid(mysql.smallint, int, int)
RETURNS text
AS
$$
BEGIN
    return mysql.mid($1::text, $2, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.mid(int, int, int)
RETURNS text
AS
$$
BEGIN
    return mysql.mid($1::text, $2, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.mid(bigint, int, int)
RETURNS text
AS
$$
BEGIN
    return mysql.mid($1::text, $2, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.mid(date, int, int)
RETURNS text
AS
$$
BEGIN
    return mysql.mid($1::text, $2, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.mid(time, int, int)
RETURNS text
AS
$$
BEGIN
    return mysql.mid($1::text, $2, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.mid(timestamp, int, int)
RETURNS text
AS
$$
BEGIN
    return mysql.mid($1::text, $2, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.mid(timestamptz, int, int)
RETURNS text
AS
$$
BEGIN
    return mysql.mid($1::text, $2, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.substr(text, int)
RETURNS text
AS
$$
BEGIN
    return mysql.substring($1, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.substr(mysql.smallint, int)
RETURNS text
AS
$$
BEGIN
    return mysql.substr($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.substr(int, int)
RETURNS text
AS
$$
BEGIN
    return mysql.substr($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.substr(bigint, int)
RETURNS text
AS
$$
BEGIN
    return mysql.substr($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.substr(date, int)
RETURNS text
AS
$$
BEGIN
    return mysql.substr($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.substr(time, int)
RETURNS text
AS
$$
BEGIN
    return mysql.substr($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.substr(timestamp, int)
RETURNS text
AS
$$
BEGIN
    return mysql.substr($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.substr(timestamptz, int)
RETURNS text
AS
$$
BEGIN
    return mysql.substr($1::text, $2);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.substr(text, int, int)
RETURNS text
AS
$$
BEGIN
    return mysql.substring($1, $2, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.substr(mysql.smallint, int, int)
RETURNS text
AS
$$
BEGIN
    return mysql.substr($1::text, $2, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.substr(int, int, int)
RETURNS text
AS
$$
BEGIN
    return mysql.substr($1::text, $2, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.substr(bigint, int, int)
RETURNS text
AS
$$
BEGIN
    return mysql.substr($1::text, $2, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.substr(date, int, int)
RETURNS text
AS
$$
BEGIN
    return mysql.substr($1::text, $2, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.substr(time, int, int)
RETURNS text
AS
$$
BEGIN
    return mysql.substr($1::text, $2, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.substr(timestamp, int, int)
RETURNS text
AS
$$
BEGIN
    return mysql.substr($1::text, $2, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.substr(timestamptz, int, int)
RETURNS text
AS
$$
BEGIN
    return mysql.substr($1::text, $2, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.lpad(text, int, text)
RETURNS text
AS
$$
BEGIN
    if ($1 is null) or ($2 is null) or ($3 is null) then
        return null;
    end if;

    if $2 = 0 then
        return '';
    elsif $2 < 0 then
        return null;
    end if;

    if pg_catalog.length($3) = 0 then
        if pg_catalog.length($1) < $2 then
            return null;
        end if;
    end if;

    return pg_catalog.lpad($1, $2, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.lpad(bigint, int, text)
RETURNS text
AS
$$
BEGIN
    if ($1 is null) or ($2 is null) or ($3 is null) then
        return null;
    end if;

    if $2 = 0 then
        return '';
    elsif $2 < 0 then
        return null;
    end if;

    if pg_catalog.length($3) = 0 then
        if pg_catalog.length($1::text) < $2 then
            return null;
        end if;
    end if;

    return pg_catalog.lpad($1::text, $2, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.rpad(text, int, text)
RETURNS text
AS
$$
BEGIN
    if ($1 is null) or ($2 is null) or ($3 is null) then
        return null;
    end if;

    if $2 = 0 then
        return '';
    elsif $2 < 0 then
        return null;
    end if;

    if pg_catalog.length($3) = 0 then
        if pg_catalog.length($1) < $2 then
            return null;
        end if;
    end if;

    return pg_catalog.rpad($1, $2, $3);
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.rpad(bigint, int, text)
RETURNS text
AS
$$
BEGIN
    if ($1 is null) or ($2 is null) or ($3 is null) then
        return null;
    end if;

    if $2 = 0 then
        return '';
    elsif $2 < 0 then
        return null;
    end if;

    if pg_catalog.length($3) = 0 then
        if pg_catalog.length($1::text) < $2 then
            return null;
        end if;
    end if;

    return pg_catalog.rpad($1::text, $2, $3);
END
$$
language 'plpgsql';

