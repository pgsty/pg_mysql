CREATE OR REPLACE FUNCTION mysql.is_and_eq(arg1 mysql.smallint, arg2 mysql.smallint)
returns pg_catalog.bool
AS
$$
BEGIN
    if arg1 is null then
        if arg2 is null then
            return true;
        else
            return false;
        end if;
    else
        if arg2 is null then
            return false;
        else
            if arg1 = arg2 then
                return true;
            else
                return false;
            end if;
        end if;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.is_and_eq(arg1 int, arg2 int)
returns pg_catalog.bool
AS
$$
BEGIN
    if arg1 is null then
        if arg2 is null then
            return true;
        else
            return false;
        end if;
    else
        if arg2 is null then
            return false;
        else
            if arg1 = arg2 then
                return true;
            else
                return false;
            end if;
        end if;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.is_and_eq(arg1 bigint, arg2 bigint)
returns pg_catalog.bool
AS
$$
BEGIN
    if arg1 is null then
        if arg2 is null then
            return true;
        else
            return false;
        end if;
    else
        if arg2 is null then
            return false;
        else
            if arg1 = arg2 then
                return true;
            else
                return false;
            end if;
        end if;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.is_and_eq(arg1 char, arg2 char)
returns pg_catalog.bool
AS
$$
BEGIN
    if arg1 is null then
        if arg2 is null then
            return true;
        else
            return false;
        end if;
    else
        if arg2 is null then
            return false;
        else
            if arg1 = arg2 then
                return true;
            else
                return false;
            end if;
        end if;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.is_and_eq(arg1 varchar, arg2 varchar)
returns pg_catalog.bool
AS
$$
BEGIN
    if arg1 is null then
        if arg2 is null then
            return true;
        else
            return false;
        end if;
    else
        if arg2 is null then
            return false;
        else
            if arg1 = arg2 then
                return true;
            else
                return false;
            end if;
        end if;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.is_and_eq(arg1 text, arg2 text)
returns pg_catalog.bool
AS
$$
BEGIN
    if arg1 is null then
        if arg2 is null then
            return true;
        else
            return false;
        end if;
    else
        if arg2 is null then
            return false;
        else
            if arg1 = arg2 then
                return true;
            else
                return false;
            end if;
        end if;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.is_and_eq(arg1 name, arg2 name)
returns pg_catalog.bool
AS
$$
BEGIN
    if arg1 is null then
        if arg2 is null then
            return true;
        else
            return false;
        end if;
    else
        if arg2 is null then
            return false;
        else
            if arg1 = arg2 then
                return true;
            else
                return false;
            end if;
        end if;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.is_and_eq(arg1 time, arg2 time)
returns pg_catalog.bool
AS
$$
BEGIN
    if arg1 is null then
        if arg2 is null then
            return true;
        else
            return false;
        end if;
    else
        if arg2 is null then
            return false;
        else
            if arg1 = arg2 then
                return true;
            else
                return false;
            end if;
        end if;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.is_and_eq(arg1 timestamp, arg2 timestamp)
returns pg_catalog.bool
AS
$$
BEGIN
    if arg1 is null then
        if arg2 is null then
            return true;
        else
            return false;
        end if;
    else
        if arg2 is null then
            return false;
        else
            if arg1 = arg2 then
                return true;
            else
                return false;
            end if;
        end if;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.is_and_eq(arg1 date, arg2 date)
returns pg_catalog.bool
AS
$$
BEGIN
    if arg1 is null then
        if arg2 is null then
            return true;
        else
            return false;
        end if;
    else
        if arg2 is null then
            return false;
        else
            if arg1 = arg2 then
                return true;
            else
                return false;
            end if;
        end if;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OPERATOR mysql.<=> (
    FUNCTION = mysql.is_and_eq,
    LEFTARG = mysql.smallint,
    RIGHTARG = mysql.smallint
);

CREATE OPERATOR mysql.<=> (
    FUNCTION = mysql.is_and_eq,
    LEFTARG = int,
    RIGHTARG = int
);

CREATE OPERATOR mysql.<=> (
    FUNCTION = mysql.is_and_eq,
    LEFTARG = bigint,
    RIGHTARG = bigint
);

CREATE OPERATOR mysql.<=> (
    FUNCTION = mysql.is_and_eq,
    LEFTARG = char,
    RIGHTARG = char
);

CREATE OPERATOR mysql.<=> (
    FUNCTION = mysql.is_and_eq,
    LEFTARG = varchar,
    RIGHTARG = varchar
);

CREATE OPERATOR mysql.<=> (
    FUNCTION = mysql.is_and_eq,
    LEFTARG = text,
    RIGHTARG = text
);

CREATE OPERATOR mysql.<=> (
    FUNCTION = mysql.is_and_eq,
    LEFTARG = name,
    RIGHTARG = name
);

CREATE OPERATOR mysql.<=> (
    FUNCTION = mysql.is_and_eq,
    LEFTARG = time,
    RIGHTARG = time
);

CREATE OPERATOR mysql.<=> (
    FUNCTION = mysql.is_and_eq,
    LEFTARG = timestamp,
    RIGHTARG = timestamp
);

CREATE OPERATOR mysql.<=> (
    FUNCTION = mysql.is_and_eq,
    LEFTARG = date,
    RIGHTARG = date
);

CREATE OR REPLACE FUNCTION mysql.bpcharlike(character, text)
returns pg_catalog.bool
AS '$libdir/pg_mysql', 'bpcharlike'
LANGUAGE C STRICT IMMUTABLE;
CREATE OPERATOR mysql.~~ (
    FUNCTION = mysql.bpcharlike,
    LEFTARG = character,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.bpcharnlike(character, text)
returns pg_catalog.bool
AS '$libdir/pg_mysql', 'bpcharnlike'
LANGUAGE C STRICT IMMUTABLE;
CREATE OPERATOR mysql.!~~ (
    FUNCTION = mysql.bpcharnlike,
    LEFTARG = character,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.int2EqBool(mysql.smallint, pg_catalog.bool)
RETURNS pg_catalog.bool
AS
$$
BEGIN
    if ($1 = 1) and ($2 = true) then
        return true;
    elsif ($1 = 0) and ($2 = false) then
        return true;
    else
        return false;
    end if;
END;
$$
LANGUAGE plpgsql STRICT;
CREATE OPERATOR mysql.= (
    FUNCTION = mysql.int2EqBool,
    LEFTARG = mysql.smallint,
    RIGHTARG = pg_catalog.bool
);

CREATE OR REPLACE FUNCTION mysql.boolEqInt2(pg_catalog.bool, mysql.smallint)
RETURNS pg_catalog.bool
AS
$$
BEGIN
    if ($1 = true) and ($2 = 1) then
        return true;
    elsif ($1 = false) and ($2 = 0) then
        return true;
    else
        return false;
    end if;
END;
$$
LANGUAGE plpgsql STRICT;
CREATE OPERATOR mysql.= (
    FUNCTION = mysql.boolEqInt2,
    LEFTARG = pg_catalog.bool,
    RIGHTARG = mysql.smallint
);

CREATE OR REPLACE FUNCTION mysql.int2NeBool(mysql.smallint, pg_catalog.bool)
RETURNS pg_catalog.bool
AS
$$
BEGIN
    if ($1 = 1) and ($2 = true) then
        return false;
    elsif ($1 = 0) and ($2 = false) then
        return false;
    else
        return true;
    end if;
END;
$$
LANGUAGE plpgsql STRICT;
CREATE OPERATOR mysql.<> (
    FUNCTION = mysql.int2NeBool,
    LEFTARG = mysql.smallint,
    RIGHTARG = pg_catalog.bool
);

CREATE OR REPLACE FUNCTION mysql.boolNeInt2(pg_catalog.bool, mysql.smallint)
RETURNS pg_catalog.bool
AS
$$
BEGIN
    if ($1 = true) and ($2 = 1) then
        return false;
    elsif ($1 = false) and ($2 = 0) then
        return false;
    else
        return true;
    end if;
END;
$$
LANGUAGE plpgsql STRICT;
CREATE OPERATOR mysql.<> (
    FUNCTION = mysql.boolNeInt2,
    LEFTARG = pg_catalog.bool,
    RIGHTARG = mysql.smallint
);

CREATE OR REPLACE FUNCTION mysql.int4EqBool(int, pg_catalog.bool)
RETURNS pg_catalog.bool
AS
$$
BEGIN
    if ($1 = 1) and ($2 = true) then
        return true;
    elsif ($1 = 0) and ($2 = false) then
        return true;
    else
        return false;
    end if;
END;
$$
LANGUAGE plpgsql STRICT;
CREATE OPERATOR mysql.= (
    FUNCTION = mysql.int4EqBool,
    LEFTARG = int,
    RIGHTARG = pg_catalog.bool
);

CREATE OR REPLACE FUNCTION mysql.boolEqInt4(pg_catalog.bool, int)
RETURNS pg_catalog.bool
AS
$$
BEGIN
    if ($1 = true) and ($2 = 1) then
        return true;
    elsif ($1 = false) and ($2 = 0) then
        return true;
    else
        return false;
    end if;
END;
$$
LANGUAGE plpgsql STRICT;
CREATE OPERATOR mysql.= (
    FUNCTION = mysql.boolEqInt4,
    LEFTARG = pg_catalog.bool,
    RIGHTARG = int
);

CREATE OR REPLACE FUNCTION mysql.int4NeBool(int, pg_catalog.bool)
RETURNS pg_catalog.bool
AS
$$
BEGIN
    if ($1 = 1) and ($2 = true) then
        return false;
    elsif ($1 = 0) and ($2 = false) then
        return false;
    else
        return true;
    end if;
END;
$$
LANGUAGE plpgsql STRICT;
CREATE OPERATOR mysql.<> (
    FUNCTION = mysql.int4NeBool,
    LEFTARG = int,
    RIGHTARG = pg_catalog.bool
);

CREATE OR REPLACE FUNCTION mysql.boolNeInt4(pg_catalog.bool, int)
RETURNS pg_catalog.bool
AS
$$
BEGIN
    if ($1 = true) and ($2 = 1) then
        return false;
    elsif ($1 = false) and ($2 = 0) then
        return false;
    else
        return true;
    end if;
END;
$$
LANGUAGE plpgsql STRICT;
CREATE OPERATOR mysql.<> (
    FUNCTION = mysql.boolNeInt4,
    LEFTARG = pg_catalog.bool,
    RIGHTARG = int
);

CREATE OR REPLACE FUNCTION mysql.int8EqBool(bigint, pg_catalog.bool)
RETURNS pg_catalog.bool
AS
$$
BEGIN
    if ($1 = 1) and ($2 = true) then
        return true;
    elsif ($1 = 0) and ($2 = false) then
        return true;
    else
        return false;
    end if;
END;
$$
LANGUAGE plpgsql STRICT;
CREATE OPERATOR mysql.= (
    FUNCTION = mysql.int8EqBool,
    LEFTARG = bigint,
    RIGHTARG = pg_catalog.bool
);

CREATE OR REPLACE FUNCTION mysql.boolEqInt8(pg_catalog.bool, bigint)
RETURNS pg_catalog.bool
AS
$$
BEGIN
    if ($1 = true) and ($2 = 1) then
        return true;
    elsif ($1 = false) and ($2 = 0) then
        return true;
    else
        return false;
    end if;
END;
$$
LANGUAGE plpgsql STRICT;
CREATE OPERATOR mysql.= (
    FUNCTION = mysql.boolEqInt8,
    LEFTARG = pg_catalog.bool,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.int8NeBool(bigint, pg_catalog.bool)
RETURNS pg_catalog.bool
AS
$$
BEGIN
    if ($1 = 1) and ($2 = true) then
        return false;
    elsif ($1 = 0) and ($2 = false) then
        return false;
    else
        return true;
    end if;
END;
$$
LANGUAGE plpgsql STRICT;
CREATE OPERATOR mysql.<> (
    FUNCTION = mysql.int8NeBool,
    LEFTARG = bigint,
    RIGHTARG = pg_catalog.bool
);

CREATE OR REPLACE FUNCTION mysql.boolNeInt8(pg_catalog.bool, bigint)
RETURNS pg_catalog.bool
AS
$$
BEGIN
    if ($1 = true) and ($2 = 1) then
        return false;
    elsif ($1 = false) and ($2 = 0) then
        return false;
    else
        return true;
    end if;
END;
$$
LANGUAGE plpgsql STRICT;
CREATE OPERATOR mysql.<> (
    FUNCTION = mysql.boolNeInt8,
    LEFTARG = pg_catalog.bool,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.convert_digit_text_to_text_for_mysql(text)
RETURNS text
AS '$libdir/pg_mysql', 'convert_digit_text_to_text_for_mysql'
LANGUAGE C STRICT IMMUTABLE;

CREATE OR REPLACE FUNCTION mysql.convert_text_to_digit_text_for_mysql(text)
RETURNS text
AS '$libdir/pg_mysql', 'convert_text_to_digit_text_for_mysql'
LANGUAGE C STRICT IMMUTABLE;

CREATE OR REPLACE FUNCTION mysql.smallintbgtext(mysql.smallint, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_digit_text_to_text_for_mysql($1::text);
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2);
        if tmp1 > tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.>(mysql.smallint, text);
CREATE OPERATOR mysql.> (
    FUNCTION = mysql.smallintbgtext,
    LEFTARG = mysql.smallint,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.integerbgtext(integer, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_digit_text_to_text_for_mysql($1::text);
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2);
        if tmp1 > tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.>(integer, text);
CREATE OPERATOR mysql.> (
    FUNCTION = mysql.integerbgtext,
    LEFTARG = integer,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.bigintbgtext(bigint, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_digit_text_to_text_for_mysql($1::text);
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2);
        if tmp1 > tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.>(bigint, text);
CREATE OPERATOR mysql.> (
    FUNCTION = mysql.bigintbgtext,
    LEFTARG = bigint,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.textbgsmallint(text, mysql.smallint)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1);
        tmp2 = mysql.convert_digit_text_to_text_for_mysql($2::text);
        if tmp1 > tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.>(text, mysql.smallint);
CREATE OPERATOR mysql.> (
    FUNCTION = mysql.textbgsmallint,
    LEFTARG = text,
    RIGHTARG = mysql.smallint
);

CREATE OR REPLACE FUNCTION mysql.textbginteger(text, integer)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1);
        tmp2 = mysql.convert_digit_text_to_text_for_mysql($2::text);
        if tmp1 > tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.>(text, integer);
CREATE OPERATOR mysql.> (
    FUNCTION = mysql.textbginteger,
    LEFTARG = text,
    RIGHTARG = integer
);

CREATE OR REPLACE FUNCTION mysql.textbgbigint(text, bigint)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1);
        tmp2 = mysql.convert_digit_text_to_text_for_mysql($2::text);
        if tmp1 > tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.>(text, bigint);
CREATE OPERATOR mysql.> (
    FUNCTION = mysql.textbgbigint,
    LEFTARG = text,
    RIGHTARG = bigint
);


CREATE OR REPLACE FUNCTION mysql.smallintbgeqtext(mysql.smallint, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_digit_text_to_text_for_mysql($1::text);
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2);
        if tmp1 >= tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.>=(mysql.smallint, text);
CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.smallintbgeqtext,
    LEFTARG = mysql.smallint,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.integerbgeqtext(integer, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_digit_text_to_text_for_mysql($1::text);
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2);
        if tmp1 >= tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.>=(integer, text);
CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.integerbgeqtext,
    LEFTARG = integer,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.bigintbgeqtext(bigint, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_digit_text_to_text_for_mysql($1::text);
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2);
        if tmp1 >= tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.>=(bigint, text);
CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.bigintbgeqtext,
    LEFTARG = bigint,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.textbgeqsmallint(text, mysql.smallint)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1);
        tmp2 = mysql.convert_digit_text_to_text_for_mysql($2::text);
        if tmp1 >= tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.>=(text, mysql.smallint);
CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.textbgeqsmallint,
    LEFTARG = text,
    RIGHTARG = mysql.smallint
);

CREATE OR REPLACE FUNCTION mysql.textbgeqinteger(text, integer)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1);
        tmp2 = mysql.convert_digit_text_to_text_for_mysql($2::text);
        if tmp1 >= tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.>=(text, integer);
CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.textbgeqinteger,
    LEFTARG = text,
    RIGHTARG = integer
);

CREATE OR REPLACE FUNCTION mysql.textbgeqbigint(text, bigint)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1);
        tmp2 = mysql.convert_digit_text_to_text_for_mysql($2::text);
        if tmp1 >= tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.>=(text, bigint);
CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.textbgeqbigint,
    LEFTARG = text,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.smallintletext(mysql.smallint, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_digit_text_to_text_for_mysql($1::text);
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2);
        if tmp1 < tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.<(mysql.smallint, text);
CREATE OPERATOR mysql.< (
    FUNCTION = mysql.smallintletext,
    LEFTARG = mysql.smallint,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.integerletext(integer, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_digit_text_to_text_for_mysql($1::text);
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2);
        if tmp1 < tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.<(integer, text);
CREATE OPERATOR mysql.< (
    FUNCTION = mysql.integerletext,
    LEFTARG = integer,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.bigintletext(bigint, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_digit_text_to_text_for_mysql($1::text);
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2);
        if tmp1 < tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.<(bigint, text);
CREATE OPERATOR mysql.< (
    FUNCTION = mysql.bigintletext,
    LEFTARG = bigint,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.textlesmallint(text, mysql.smallint)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1);
        tmp2 = mysql.convert_digit_text_to_text_for_mysql($2::text);
        if tmp1 < tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.<(text, mysql.smallint);
CREATE OPERATOR mysql.< (
    FUNCTION = mysql.textlesmallint,
    LEFTARG = text,
    RIGHTARG = mysql.smallint
);

CREATE OR REPLACE FUNCTION mysql.textleinteger(text, integer)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1);
        tmp2 = mysql.convert_digit_text_to_text_for_mysql($2::text);
        if tmp1 < tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.<(text, integer);
CREATE OPERATOR mysql.< (
    FUNCTION = mysql.textleinteger,
    LEFTARG = text,
    RIGHTARG = integer
);

CREATE OR REPLACE FUNCTION mysql.textlebigint(text, bigint)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1);
        tmp2 = mysql.convert_digit_text_to_text_for_mysql($2::text);
        if tmp1 < tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.<(text, bigint);
CREATE OPERATOR mysql.< (
    FUNCTION = mysql.textlebigint,
    LEFTARG = text,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.smallintleeqtext(mysql.smallint, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_digit_text_to_text_for_mysql($1::text);
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2);
        if tmp1 <= tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.<=(mysql.smallint, text);
CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.smallintleeqtext,
    LEFTARG = mysql.smallint,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.integerleeqtext(integer, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_digit_text_to_text_for_mysql($1::text);
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2);
        if tmp1 <= tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.<=(integer, text);
CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.integerleeqtext,
    LEFTARG = integer,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.bigintleeqtext(bigint, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_digit_text_to_text_for_mysql($1::text);
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2);
        if tmp1 <= tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.<=(bigint, text);
CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.bigintleeqtext,
    LEFTARG = bigint,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.textleeqsmallint(text, mysql.smallint)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1);
        tmp2 = mysql.convert_digit_text_to_text_for_mysql($2::text);
        if tmp1 <= tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.<=(text, mysql.smallint);
CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.textleeqsmallint,
    LEFTARG = text,
    RIGHTARG = mysql.smallint
);

CREATE OR REPLACE FUNCTION mysql.textleeqinteger(text, integer)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1);
        tmp2 = mysql.convert_digit_text_to_text_for_mysql($2::text);
        if tmp1 <= tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.<=(text, integer);
CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.textleeqinteger,
    LEFTARG = text,
    RIGHTARG = integer
);

CREATE OR REPLACE FUNCTION mysql.textleeqbigint(text, bigint)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1);
        tmp2 = mysql.convert_digit_text_to_text_for_mysql($2::text);
        if tmp1 <= tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.<=(text, bigint);
CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.textleeqbigint,
    LEFTARG = text,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.convert_digit_text_to_text_for_mysql(text)
RETURNS text
AS '$libdir/pg_mysql', 'convert_digit_text_to_text_for_mysql'
LANGUAGE C STRICT IMMUTABLE;

CREATE OR REPLACE FUNCTION mysql.convert_text_to_digit_text_for_mysql(text)
RETURNS text
AS '$libdir/pg_mysql', 'convert_text_to_digit_text_for_mysql'
LANGUAGE C STRICT IMMUTABLE;

CREATE OR REPLACE FUNCTION mysql.smallintbgtext(mysql.smallint, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_digit_text_to_text_for_mysql($1::text);
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2);
        if tmp1 > tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';

drop operator if exists mysql.>(mysql.smallint, text);
CREATE OPERATOR mysql.> (
    FUNCTION = mysql.smallintbgtext,
    LEFTARG = mysql.smallint,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.integerbgtext(integer, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_digit_text_to_text_for_mysql($1::text);
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2);
        if tmp1 > tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
drop operator if exists mysql.>(integer, text);
CREATE OPERATOR mysql.> (
    FUNCTION = mysql.integerbgtext,
    LEFTARG = integer,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.bigintbgtext(bigint, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_digit_text_to_text_for_mysql($1::text);
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2);
        if tmp1 > tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
drop operator if exists mysql.>(bigint, text);
CREATE OPERATOR mysql.> (
    FUNCTION = mysql.bigintbgtext,
    LEFTARG = bigint,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.textbgsmallint(text, mysql.smallint)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1);
        tmp2 = mysql.convert_digit_text_to_text_for_mysql($2::text);
        if tmp1 > tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
drop operator if exists mysql.>(text, mysql.smallint);
CREATE OPERATOR mysql.> (
    FUNCTION = mysql.textbgsmallint,
    LEFTARG = text,
    RIGHTARG = mysql.smallint
);

CREATE OR REPLACE FUNCTION mysql.textbginteger(text, integer)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1);
        tmp2 = mysql.convert_digit_text_to_text_for_mysql($2::text);
        if tmp1 > tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
drop operator if exists mysql.>(text, integer);
CREATE OPERATOR mysql.> (
    FUNCTION = mysql.textbginteger,
    LEFTARG = text,
    RIGHTARG = integer
);

CREATE OR REPLACE FUNCTION mysql.textbgbigint(text, bigint)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1);
        tmp2 = mysql.convert_digit_text_to_text_for_mysql($2::text);
        if tmp1 > tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
drop operator if exists mysql.>(text, bigint);
CREATE OPERATOR mysql.> (
    FUNCTION = mysql.textbgbigint,
    LEFTARG = text,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.smallintbgeqtext(mysql.smallint, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_digit_text_to_text_for_mysql($1::text);
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2);
        if tmp1 >= tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.>=(mysql.smallint, text);
CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.smallintbgeqtext,
    LEFTARG = mysql.smallint,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.integerbgeqtext(integer, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_digit_text_to_text_for_mysql($1::text);
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2);
        if tmp1 >= tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.>=(integer, text);
CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.integerbgeqtext,
    LEFTARG = integer,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.bigintbgeqtext(bigint, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_digit_text_to_text_for_mysql($1::text);
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2);
        if tmp1 >= tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.>=(bigint, text);
CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.bigintbgeqtext,
    LEFTARG = bigint,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.textbgeqsmallint(text, mysql.smallint)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1);
        tmp2 = mysql.convert_digit_text_to_text_for_mysql($2::text);
        if tmp1 >= tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.>=(text, mysql.smallint);
CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.textbgeqsmallint,
    LEFTARG = text,
    RIGHTARG = mysql.smallint
);

CREATE OR REPLACE FUNCTION mysql.textbgeqinteger(text, integer)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1);
        tmp2 = mysql.convert_digit_text_to_text_for_mysql($2::text);
        if tmp1 >= tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.>=(text, integer);
CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.textbgeqinteger,
    LEFTARG = text,
    RIGHTARG = integer
);

CREATE OR REPLACE FUNCTION mysql.textbgeqbigint(text, bigint)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1);
        tmp2 = mysql.convert_digit_text_to_text_for_mysql($2::text);
        if tmp1 >= tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.>=(text, bigint);
CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.textbgeqbigint,
    LEFTARG = text,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.smallintletext(mysql.smallint, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_digit_text_to_text_for_mysql($1::text);
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2);
        if tmp1 < tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.<(mysql.smallint, text);
CREATE OPERATOR mysql.< (
    FUNCTION = mysql.smallintletext,
    LEFTARG = mysql.smallint,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.integerletext(integer, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_digit_text_to_text_for_mysql($1::text);
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2);
        if tmp1 < tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.<(integer, text);
CREATE OPERATOR mysql.< (
    FUNCTION = mysql.integerletext,
    LEFTARG = integer,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.bigintletext(bigint, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_digit_text_to_text_for_mysql($1::text);
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2);
        if tmp1 < tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.<(bigint, text);
CREATE OPERATOR mysql.< (
    FUNCTION = mysql.bigintletext,
    LEFTARG = bigint,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.textlesmallint(text, mysql.smallint)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1);
        tmp2 = mysql.convert_digit_text_to_text_for_mysql($2::text);
        if tmp1 < tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.<(text, mysql.smallint);
CREATE OPERATOR mysql.< (
    FUNCTION = mysql.textlesmallint,
    LEFTARG = text,
    RIGHTARG = mysql.smallint
);

CREATE OR REPLACE FUNCTION mysql.textleinteger(text, integer)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1);
        tmp2 = mysql.convert_digit_text_to_text_for_mysql($2::text);
        if tmp1 < tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.<(text, integer);
CREATE OPERATOR mysql.< (
    FUNCTION = mysql.textleinteger,
    LEFTARG = text,
    RIGHTARG = integer
);

CREATE OR REPLACE FUNCTION mysql.textlebigint(text, bigint)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1);
        tmp2 = mysql.convert_digit_text_to_text_for_mysql($2::text);
        if tmp1 < tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.<(text, bigint);
CREATE OPERATOR mysql.< (
    FUNCTION = mysql.textlebigint,
    LEFTARG = text,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.smallintleeqtext(mysql.smallint, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_digit_text_to_text_for_mysql($1::text);
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2);
        if tmp1 <= tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.<=(mysql.smallint, text);
CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.smallintleeqtext,
    LEFTARG = mysql.smallint,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.integerleeqtext(integer, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_digit_text_to_text_for_mysql($1::text);
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2);
        if tmp1 <= tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.<=(integer, text);
CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.integerleeqtext,
    LEFTARG = integer,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.bigintleeqtext(bigint, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_digit_text_to_text_for_mysql($1::text);
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2);
        if tmp1 <= tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.<=(bigint, text);
CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.bigintleeqtext,
    LEFTARG = bigint,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.textleeqsmallint(text, mysql.smallint)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1);
        tmp2 = mysql.convert_digit_text_to_text_for_mysql($2::text);
        if tmp1 <= tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.<=(text, mysql.smallint);
CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.textleeqsmallint,
    LEFTARG = text,
    RIGHTARG = mysql.smallint
);

CREATE OR REPLACE FUNCTION mysql.textleeqinteger(text, integer)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1);
        tmp2 = mysql.convert_digit_text_to_text_for_mysql($2::text);
        if tmp1 <= tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.<=(text, integer);
CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.textleeqinteger,
    LEFTARG = text,
    RIGHTARG = integer
);

CREATE OR REPLACE FUNCTION mysql.textleeqbigint(text, bigint)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1);
        tmp2 = mysql.convert_digit_text_to_text_for_mysql($2::text);
        if tmp1 <= tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.<=(text, bigint);
CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.textleeqbigint,
    LEFTARG = text,
    RIGHTARG = bigint
);

CREATE OR REPLACE FUNCTION mysql.numericeqtext(numeric, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_digit_text_to_text_for_mysql($1::text);
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2);
        if tmp1 = tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
CREATE OPERATOR mysql.= (
    FUNCTION = mysql.numericeqtext,
    LEFTARG = numeric,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.timeeqtext(time, text)
returns pg_catalog.bool
AS
$$
BEGIN
    return $1 = str_to_date($2, '%H:%i:%s');
END
$$
language 'plpgsql';
CREATE OPERATOR mysql.= (
    FUNCTION = mysql.timeeqtext,
    LEFTARG = time,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.dateeqtext(date, text)
returns pg_catalog.bool
AS
$$
BEGIN
    return $1 = str_to_date($2, '%Y-%m-%d');
END
$$
language 'plpgsql';
CREATE OPERATOR mysql.= (
    FUNCTION = mysql.dateeqtext,
    LEFTARG = date,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.timestampeqtext(timestamp, text)
returns pg_catalog.bool
AS
$$
BEGIN
    return $1 = str_to_date($2, '%Y-%m-%d %H:%i:%s');
END
$$
language 'plpgsql';
CREATE OPERATOR mysql.= (
    FUNCTION = mysql.timestampeqtext,
    LEFTARG = timestamp,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.texteqtime(text, time)
returns pg_catalog.bool
AS
$$
BEGIN
    return str_to_date($1, '%H:%i:%s') = $2;
END
$$
language 'plpgsql';
CREATE OPERATOR mysql.= (
    FUNCTION = mysql.texteqtime,
    LEFTARG = text,
    RIGHTARG = time
);

CREATE OR REPLACE FUNCTION mysql.texteqdate(text, date)
returns pg_catalog.bool
AS
$$
BEGIN
    return (str_to_date($1, '%Y-%m-%d')) = $2;
END
$$
language 'plpgsql';
CREATE OPERATOR mysql.= (
    FUNCTION = mysql.texteqdate,
    LEFTARG = text,
    RIGHTARG = date
);

CREATE OR REPLACE FUNCTION mysql.texteqtimestamp(text, timestamp)
returns pg_catalog.bool
AS
$$
BEGIN
    return str_to_date($1, '%Y-%m-%d %H:%i:%s') = $2;
END
$$
language 'plpgsql';
CREATE OPERATOR mysql.= (
    FUNCTION = mysql.texteqtimestamp,
    LEFTARG = text,
    RIGHTARG = timestamp
);

CREATE OR REPLACE FUNCTION mysql.textne(text, text)
returns pg_catalog.bool
AS '$libdir/pg_mysql', 'textne_mys'
LANGUAGE C STRICT IMMUTABLE;

CREATE OR REPLACE FUNCTION mysql.numericnetext(numeric, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_digit_text_to_text_for_mysql($1::text);
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2);
        if tmp1 != tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
CREATE OPERATOR mysql.!= (
    FUNCTION = mysql.numericnetext,
    LEFTARG = numeric,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.timenetext(time, text)
returns pg_catalog.bool
AS
$$
BEGIN
    return $1 != str_to_date($2, '%H:%i:%s');
END
$$
language 'plpgsql';
CREATE OPERATOR mysql.!= (
    FUNCTION = mysql.timenetext,
    LEFTARG = time,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.datenetext(date, text)
returns pg_catalog.bool
AS
$$
BEGIN
    return $1 != str_to_date($2, '%Y-%m-%d');
END
$$
language 'plpgsql';
CREATE OPERATOR mysql.!= (
    FUNCTION = mysql.datenetext,
    LEFTARG = date,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.timestampnetext(timestamp, text)
returns pg_catalog.bool
AS
$$
BEGIN
    return $1 != str_to_date($2, '%Y-%m-%d %H:%i:%s');
END
$$
language 'plpgsql';
CREATE OPERATOR mysql.!= (
    FUNCTION = mysql.timestampnetext,
    LEFTARG = timestamp,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.textnenumeric(text, numeric)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1);
        tmp2 = mysql.convert_digit_text_to_text_for_mysql($2::text);
        if tmp1 != tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
CREATE OPERATOR mysql.!= (
    FUNCTION = mysql.textnenumeric,
    LEFTARG = text,
    RIGHTARG = numeric
);

CREATE OR REPLACE FUNCTION mysql.textlenumeric(text, numeric)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1);
        tmp2 = mysql.convert_digit_text_to_text_for_mysql($2::text);
        if tmp1 < tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.<(text, numeric);
CREATE OPERATOR mysql.< (
    FUNCTION = mysql.textlenumeric,
    LEFTARG = text,
    RIGHTARG = numeric
);

CREATE OR REPLACE FUNCTION mysql.textleeqnumeric(text, numeric)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1);
        tmp2 = mysql.convert_digit_text_to_text_for_mysql($2::text);
        if tmp1 <= tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.<=(text, numeric);
CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.textleeqnumeric,
    LEFTARG = text,
    RIGHTARG = numeric
);

CREATE OR REPLACE FUNCTION mysql.textbgnumeric(text, numeric)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1);
        tmp2 = mysql.convert_digit_text_to_text_for_mysql($2::text);
        if tmp1 > tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
drop operator if exists mysql.>(text, numeric);
CREATE OPERATOR mysql.> (
    FUNCTION = mysql.textbgnumeric,
    LEFTARG = text,
    RIGHTARG = numeric
);

CREATE OR REPLACE FUNCTION mysql.textbgeqnumeric(text, numeric)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1);
        tmp2 = mysql.convert_digit_text_to_text_for_mysql($2::text);
        if tmp1 >= tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.>=(text, numeric);
CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.textbgeqnumeric,
    LEFTARG = text,
    RIGHTARG = numeric
);

CREATE OR REPLACE FUNCTION mysql.numericletext(numeric, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_digit_text_to_text_for_mysql($1::text);
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2);
        if tmp1 < tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.<(numeric, text);
CREATE OPERATOR mysql.< (
    FUNCTION = mysql.numericletext,
    LEFTARG = numeric,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.numericleeqtext(numeric, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_digit_text_to_text_for_mysql($1::text);
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2);
        if tmp1 <= tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.<=(numeric, text);
CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.numericleeqtext,
    LEFTARG = numeric,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.numericbgtext(numeric, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_digit_text_to_text_for_mysql($1::text);
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2);
        if tmp1 > tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
drop operator if exists mysql.>(numeric, text);
CREATE OPERATOR mysql.> (
    FUNCTION = mysql.numericbgtext,
    LEFTARG = numeric,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.numericbgeqtext(numeric, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_digit_text_to_text_for_mysql($1::text);
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2);
        if tmp1 >= tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.>=(numeric, text);
CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.numericbgeqtext,
    LEFTARG = numeric,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.textnetime(text, time)
returns pg_catalog.bool
AS
$$
BEGIN
    return str_to_date($1, '%H:%i:%s') != $2;
END
$$
language 'plpgsql';
CREATE OPERATOR mysql.!= (
    FUNCTION = mysql.textnetime,
    LEFTARG = text,
    RIGHTARG = time
);

CREATE OR REPLACE FUNCTION mysql.textnedate(text, date)
returns pg_catalog.bool
AS
$$
BEGIN
    return str_to_date($1, '%Y-%m-%d') != $2;
END
$$
language 'plpgsql';
CREATE OPERATOR mysql.!= (
    FUNCTION = mysql.textnedate,
    LEFTARG = text,
    RIGHTARG = date
);

CREATE OR REPLACE FUNCTION mysql.textnetimestamp(text, timestamp)
returns pg_catalog.bool
AS
$$
BEGIN
    return str_to_date($1, '%Y-%m-%d %H:%i:%s') != $2;
END
$$
language 'plpgsql';
CREATE OPERATOR mysql.!= (
    FUNCTION = mysql.textnetimestamp,
    LEFTARG = text,
    RIGHTARG = timestamp
);

CREATE OR REPLACE FUNCTION mysql.char_eq_char_for_date_format(character, character)
returns pg_catalog.bool
AS '$libdir/pg_mysql', 'char_eq_char_for_date_format'
LANGUAGE C STRICT IMMUTABLE;
CREATE OPERATOR mysql.=# (
    FUNCTION = mysql.char_eq_char_for_date_format,
    LEFTARG = character,
    RIGHTARG = character
);

CREATE OR REPLACE FUNCTION mysql.text_pl_interval(text, pg_catalog.interval)
RETURNS timestamp without time zone
LANGUAGE plpgsql
AS $function$
begin
    return $1::timestamp(6) + $2;
end;
$function$;
DROP OPERATOR IF EXISTS mysql.+(text, pg_catalog.interval);
CREATE OPERATOR mysql.+(
    function = mysql.text_pl_interval,
    leftarg = text,
    rightarg = pg_catalog.interval
);

CREATE OR REPLACE FUNCTION mysql.interval_pl_text(pg_catalog.interval, text)
RETURNS timestamp without time zone
LANGUAGE plpgsql
AS $function$
begin
    return $1 + $2::timestamp(6);
end;
$function$;
DROP OPERATOR IF EXISTS mysql.+(pg_catalog.interval, pg_catalog.text);
CREATE OPERATOR mysql.+(
    function = mysql.interval_pl_text,
    leftarg = pg_catalog.interval,
    rightarg = text
);

CREATE OR REPLACE FUNCTION mysql.text_mi_interval(text, pg_catalog.interval)
RETURNS timestamp without time zone
LANGUAGE plpgsql
AS $function$
begin
    return $1::timestamp(6) - $2;
end;
$function$;
DROP OPERATOR IF EXISTS mysql.-(pg_catalog.text, pg_catalog.interval);
CREATE OPERATOR mysql.-(
    function = mysql.text_mi_interval,
    leftarg = text,
    rightarg = pg_catalog.interval
);

CREATE OR REPLACE FUNCTION mysql.texteqnumeric(text, numeric)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1);
        tmp2 = mysql.convert_digit_text_to_text_for_mysql($2::text);
        if tmp1 = tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.=(text, numeric);
CREATE OPERATOR mysql.= (
    FUNCTION = mysql.texteqnumeric,
    LEFTARG = text,
    RIGHTARG = numeric
);

CREATE OR REPLACE FUNCTION mysql.textlenumeric(text, numeric)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1);
        tmp2 = mysql.convert_digit_text_to_text_for_mysql($2::text);
        if tmp1 < tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.<(text, numeric);
CREATE OPERATOR mysql.< (
    FUNCTION = mysql.textlenumeric,
    LEFTARG = text,
    RIGHTARG = numeric
);

CREATE OR REPLACE FUNCTION mysql.textleeqnumeric(text, numeric)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1);
        tmp2 = mysql.convert_digit_text_to_text_for_mysql($2::text);
        if tmp1 <= tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.<=(text, numeric);
CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.textleeqnumeric,
    LEFTARG = text,
    RIGHTARG = numeric
);

CREATE OR REPLACE FUNCTION mysql.textbgnumeric(text, numeric)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1);
        tmp2 = mysql.convert_digit_text_to_text_for_mysql($2::text);
        if tmp1 > tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.>(text, numeric);
CREATE OPERATOR mysql.> (
    FUNCTION = mysql.textbgnumeric,
    LEFTARG = text,
    RIGHTARG = numeric
);

CREATE OR REPLACE FUNCTION mysql.textbgeqnumeric(text, numeric)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1);
        tmp2 = mysql.convert_digit_text_to_text_for_mysql($2::text);
        if tmp1 >= tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.>=(text, numeric);
CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.textbgeqnumeric,
    LEFTARG = text,
    RIGHTARG = numeric
);

CREATE OR REPLACE FUNCTION mysql.numericletext(numeric, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_digit_text_to_text_for_mysql($1::text);
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2);
        if tmp1 < tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.<(numeric, text);
CREATE OPERATOR mysql.< (
    FUNCTION = mysql.numericletext,
    LEFTARG = numeric,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.numericleeqtext(numeric, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_digit_text_to_text_for_mysql($1::text);
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2);
        if tmp1 <= tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.<=(numeric, text);
CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.numericleeqtext,
    LEFTARG = numeric,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.numericbgtext(numeric, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_digit_text_to_text_for_mysql($1::text);
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2);
        if tmp1 > tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.>(numeric, text);
CREATE OPERATOR mysql.> (
    FUNCTION = mysql.numericbgtext,
    LEFTARG = numeric,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.numericbgeqtext(numeric, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 text;
    tmp2 text;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_digit_text_to_text_for_mysql($1::text);
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2);
        if tmp1 >= tmp2 then
            return true;
        else
            return false;
        end if;
    else
        return null;
    end if;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.>=(numeric, text);
CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.numericbgeqtext,
    LEFTARG = numeric,
    RIGHTARG = text
);

-- 为了date_format自定义函数中，比较时一定会区分大小写
CREATE OR REPLACE FUNCTION mysql.char_eq_char_for_date_format(character, character)
returns pg_catalog.bool
AS '$libdir/pg_mysql', 'char_eq_char_for_date_format'
LANGUAGE C STRICT IMMUTABLE;
DROP OPERATOR IF EXISTS mysql.=#(character, character);
CREATE OPERATOR mysql.=# (
    FUNCTION = mysql.char_eq_char_for_date_format,
    LEFTARG = character,
    RIGHTARG = character
);

