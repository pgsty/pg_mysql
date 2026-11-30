-- Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
-- Portions Copyright (c) 2019-2026, Halo Tech Co.,Ltd.

SET LOCAL search_path = mysql, pg_catalog, public;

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

-- operators for text and smallint
CREATE OR REPLACE FUNCTION mysql.smallintbgtext(mysql.smallint, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 mysql.smallint;
    tmp2 mysql.smallint;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = $1;
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::mysql.smallint;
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

-- operators for text and integer
CREATE OR REPLACE FUNCTION mysql.integerbgtext(integer, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 integer;
    tmp2 integer;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = $1;
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::integer;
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

-- operators for text and bigint
CREATE OR REPLACE FUNCTION mysql.bigintbgtext(bigint, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 bigint;
    tmp2 bigint;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = $1;
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::bigint;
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

CREATE OR REPLACE FUNCTION mysql.textbgsmallint(text, mysql.smallint)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 mysql.smallint;
    tmp2 mysql.smallint;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::mysql.smallint;
        tmp2 = $2;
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

CREATE OR REPLACE FUNCTION mysql.textbginteger(text, integer)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 integer;
    tmp2 integer;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::integer;
        tmp2 = $2;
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

CREATE OR REPLACE FUNCTION mysql.textbgbigint(text, bigint)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 bigint;
    tmp2 bigint;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::bigint;
        tmp2 = $2;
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

CREATE OR REPLACE FUNCTION mysql.smallintbgeqtext(mysql.smallint, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 mysql.smallint;
    tmp2 mysql.smallint;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = $1;
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::mysql.smallint;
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

CREATE OR REPLACE FUNCTION mysql.integerbgeqtext(integer, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 integer;
    tmp2 integer;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = $1;
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::integer;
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

CREATE OR REPLACE FUNCTION mysql.bigintbgeqtext(bigint, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 bigint;
    tmp2 bigint;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = $1;
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::bigint;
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

CREATE OR REPLACE FUNCTION mysql.textbgeqsmallint(text, mysql.smallint)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 mysql.smallint;
    tmp2 mysql.smallint;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::mysql.smallint;
        tmp2 = $2;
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

CREATE OR REPLACE FUNCTION mysql.textbgeqinteger(text, integer)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 integer;
    tmp2 integer;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::integer;
        tmp2 = $2;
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

CREATE OR REPLACE FUNCTION mysql.textbgeqbigint(text, bigint)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 bigint;
    tmp2 bigint;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::bigint;
        tmp2 = $2;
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

CREATE OR REPLACE FUNCTION mysql.smallintletext(mysql.smallint, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 mysql.smallint;
    tmp2 mysql.smallint;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = $1;
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::mysql.smallint;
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

CREATE OR REPLACE FUNCTION mysql.integerletext(integer, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 integer;
    tmp2 integer;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = $1;
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::integer;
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

CREATE OR REPLACE FUNCTION mysql.bigintletext(bigint, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 bigint;
    tmp2 bigint;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = $1;
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::bigint;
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

CREATE OR REPLACE FUNCTION mysql.textlesmallint(text, mysql.smallint)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 mysql.smallint;
    tmp2 mysql.smallint;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::mysql.smallint;
        tmp2 = $2;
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

CREATE OR REPLACE FUNCTION mysql.textleinteger(text, integer)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 integer;
    tmp2 integer;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::integer;
        tmp2 = $2;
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

CREATE OR REPLACE FUNCTION mysql.textlebigint(text, bigint)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 bigint;
    tmp2 bigint;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::bigint;
        tmp2 = $2;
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

CREATE OR REPLACE FUNCTION mysql.smallintleeqtext(mysql.smallint, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 mysql.smallint;
    tmp2 mysql.smallint;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = $1;
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::mysql.smallint;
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

CREATE OR REPLACE FUNCTION mysql.integerleeqtext(integer, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 integer;
    tmp2 integer;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = $1;
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::integer;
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

CREATE OR REPLACE FUNCTION mysql.bigintleeqtext(bigint, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 bigint;
    tmp2 bigint;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = $1;
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::bigint;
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

CREATE OR REPLACE FUNCTION mysql.textleeqsmallint(text, mysql.smallint)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 mysql.smallint;
    tmp2 mysql.smallint;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::mysql.smallint;
        tmp2 = $2;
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

CREATE OR REPLACE FUNCTION mysql.textleeqinteger(text, integer)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 integer;
    tmp2 integer;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::integer;
        tmp2 = $2;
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

CREATE OR REPLACE FUNCTION mysql.textleeqbigint(text, bigint)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 bigint;
    tmp2 bigint;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::bigint;
        tmp2 = $2;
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

CREATE OR REPLACE FUNCTION mysql.dateeqtext(date, text)
returns pg_catalog.bool
AS
$$
BEGIN
    return $1 = str_to_date($2, '%Y-%m-%d');
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.timestampeqtext(timestamp, text)
returns pg_catalog.bool
AS
$$
BEGIN
    return $1 = str_to_date($2, '%Y-%m-%d %H:%i:%s');
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.texteqtime(text, time)
returns pg_catalog.bool
AS
$$
BEGIN
    return str_to_date($1, '%H:%i:%s') = $2;
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.texteqdate(text, date)
returns pg_catalog.bool
AS
$$
BEGIN
    return (str_to_date($1, '%Y-%m-%d')) = $2;
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.texteqtimestamp(text, timestamp)
returns pg_catalog.bool
AS
$$
BEGIN
    return str_to_date($1, '%Y-%m-%d %H:%i:%s') = $2;
END
$$
language 'plpgsql';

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

CREATE OR REPLACE FUNCTION mysql.datenetext(date, text)
returns pg_catalog.bool
AS
$$
BEGIN
    return $1 != str_to_date($2, '%Y-%m-%d');
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.timestampnetext(timestamp, text)
returns pg_catalog.bool
AS
$$
BEGIN
    return $1 != str_to_date($2, '%Y-%m-%d %H:%i:%s');
END
$$
language 'plpgsql';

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
    tmp1 numeric;
    tmp2 numeric;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::numeric;
        tmp2 = $2;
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

CREATE OR REPLACE FUNCTION mysql.textleeqnumeric(text, numeric)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 numeric;
    tmp2 numeric;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::numeric;
        tmp2 = $2;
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

CREATE OR REPLACE FUNCTION mysql.textbgnumeric(text, numeric)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 numeric;
    tmp2 numeric;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::numeric;
        tmp2 = $2;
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

CREATE OR REPLACE FUNCTION mysql.textbgeqnumeric(text, numeric)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 numeric;
    tmp2 numeric;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::numeric;
        tmp2 = $2;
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

CREATE OR REPLACE FUNCTION mysql.numericletext(numeric, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 numeric;
    tmp2 numeric;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = $1;
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::numeric;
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

CREATE OR REPLACE FUNCTION mysql.numericleeqtext(numeric, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 numeric;
    tmp2 numeric;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = $1;
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::numeric;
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

CREATE OR REPLACE FUNCTION mysql.numericbgtext(numeric, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 numeric;
    tmp2 numeric;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = $1;
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::numeric;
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

CREATE OR REPLACE FUNCTION mysql.numericbgeqtext(numeric, text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 numeric;
    tmp2 numeric;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = $1;
        tmp2 = mysql.convert_text_to_digit_text_for_mysql($2)::numeric;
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

CREATE OR REPLACE FUNCTION mysql.textnetime(text, time)
returns pg_catalog.bool
AS
$$
BEGIN
    return str_to_date($1, '%H:%i:%s') != $2;
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.textnedate(text, date)
returns pg_catalog.bool
AS
$$
BEGIN
    return str_to_date($1, '%Y-%m-%d') != $2;
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.textnetimestamp(text, timestamp)
returns pg_catalog.bool
AS
$$
BEGIN
    return str_to_date($1, '%Y-%m-%d %H:%i:%s') != $2;
END
$$
language 'plpgsql';

-- 为了date_format自定义函数中，比较时一定会区分大小写
CREATE OR REPLACE FUNCTION mysql.char_eq_char_for_date_format(character, character)
returns pg_catalog.bool
AS '$libdir/pg_mysql', 'char_eq_char_for_date_format'
LANGUAGE C STRICT IMMUTABLE;

-- operators for text and numeric
CREATE OR REPLACE FUNCTION mysql.texteqnumeric(text, numeric)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 numeric;
    tmp2 numeric;
BEGIN
    if $1 is not null and $2 is not null then
        tmp1 = mysql.convert_text_to_digit_text_for_mysql($1)::numeric;
        tmp2 = $2;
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

CREATE OPERATOR mysql.=# (
    FUNCTION = mysql.char_eq_char_for_date_format,
    LEFTARG = character,
    RIGHTARG = character
);

CREATE OPERATOR mysql.= (
    FUNCTION = mysql.texteqnumeric,
    LEFTARG = text,
    RIGHTARG = numeric
);

CREATE OPERATOR mysql.< (
    FUNCTION = mysql.textlenumeric,
    LEFTARG = text,
    RIGHTARG = numeric
);

CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.textleeqnumeric,
    LEFTARG = text,
    RIGHTARG = numeric
);

CREATE OPERATOR mysql.> (
    FUNCTION = mysql.textbgnumeric,
    LEFTARG = text,
    RIGHTARG = numeric
);

CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.textbgeqnumeric,
    LEFTARG = text,
    RIGHTARG = numeric
);

CREATE OPERATOR mysql.< (
    FUNCTION = mysql.numericletext,
    LEFTARG = numeric,
    RIGHTARG = text
);

CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.numericleeqtext,
    LEFTARG = numeric,
    RIGHTARG = text
);

CREATE OPERATOR mysql.> (
    FUNCTION = mysql.numericbgtext,
    LEFTARG = numeric,
    RIGHTARG = text
);

CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.numericbgeqtext,
    LEFTARG = numeric,
    RIGHTARG = text
);

CREATE OPERATOR mysql.> (
    FUNCTION = mysql.smallintbgtext,
    LEFTARG = mysql.smallint,
    RIGHTARG = text
);

CREATE OPERATOR mysql.> (
    FUNCTION = mysql.textbgsmallint,
    LEFTARG = text,
    RIGHTARG = mysql.smallint
);

CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.smallintbgeqtext,
    LEFTARG = mysql.smallint,
    RIGHTARG = text
);

CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.textbgeqsmallint,
    LEFTARG = text,
    RIGHTARG = mysql.smallint
);

CREATE OPERATOR mysql.< (
    FUNCTION = mysql.smallintletext,
    LEFTARG = mysql.smallint,
    RIGHTARG = text
);

CREATE OPERATOR mysql.< (
    FUNCTION = mysql.textlesmallint,
    LEFTARG = text,
    RIGHTARG = mysql.smallint
);

CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.smallintleeqtext,
    LEFTARG = mysql.smallint,
    RIGHTARG = text
);

CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.textleeqsmallint,
    LEFTARG = text,
    RIGHTARG = mysql.smallint
);

CREATE OPERATOR mysql.> (
    FUNCTION = mysql.integerbgtext,
    LEFTARG = integer,
    RIGHTARG = text
);

CREATE OPERATOR mysql.> (
    FUNCTION = mysql.textbginteger,
    LEFTARG = text,
    RIGHTARG = integer
);

CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.integerbgeqtext,
    LEFTARG = integer,
    RIGHTARG = text
);

CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.textbgeqinteger,
    LEFTARG = text,
    RIGHTARG = integer
);

CREATE OPERATOR mysql.< (
    FUNCTION = mysql.integerletext,
    LEFTARG = integer,
    RIGHTARG = text
);

CREATE OPERATOR mysql.< (
    FUNCTION = mysql.textleinteger,
    LEFTARG = text,
    RIGHTARG = integer
);

CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.integerleeqtext,
    LEFTARG = integer,
    RIGHTARG = text
);

CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.textleeqinteger,
    LEFTARG = text,
    RIGHTARG = integer
);

CREATE OPERATOR mysql.> (
    FUNCTION = mysql.bigintbgtext,
    LEFTARG = bigint,
    RIGHTARG = text
);

CREATE OPERATOR mysql.> (
    FUNCTION = mysql.textbgbigint,
    LEFTARG = text,
    RIGHTARG = bigint
);

CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.bigintbgeqtext,
    LEFTARG = bigint,
    RIGHTARG = text
);

CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.textbgeqbigint,
    LEFTARG = text,
    RIGHTARG = bigint
);

CREATE OPERATOR mysql.< (
    FUNCTION = mysql.bigintletext,
    LEFTARG = bigint,
    RIGHTARG = text
);

CREATE OPERATOR mysql.< (
    FUNCTION = mysql.textlebigint,
    LEFTARG = text,
    RIGHTARG = bigint
);

CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.bigintleeqtext,
    LEFTARG = bigint,
    RIGHTARG = text
);

CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.textleeqbigint,
    LEFTARG = text,
    RIGHTARG = bigint
);

create or replace function mysql.byteaGtBytea(bytea, bytea)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'byteaGtByteaCImp'
language c immutable strict;

create operator mysql.> (
    function = mysql.byteaGtBytea,
    leftarg = bytea,
    rightarg = bytea
);

create or replace function mysql.byteaGeBytea(bytea, bytea)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'byteaGeByteaCImp'
language c immutable strict;

create operator mysql.>= (
    function = mysql.byteaGeBytea,
    leftarg = bytea,
    rightarg = bytea
);

create or replace function mysql.byteaLtBytea(bytea, bytea)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'byteaLtByteaCImp'
language c immutable strict;

create operator mysql.< (
    function = mysql.byteaLtBytea,
    leftarg = bytea,
    rightarg = bytea
);

create or replace function mysql.byteaLeBytea(bytea, bytea)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'byteaLeByteaCImp'
language c immutable strict;

create operator mysql.<= (
    function = mysql.byteaLeBytea,
    leftarg = bytea,
    rightarg = bytea
);

create or replace function mysql.anycompatibleEqBytea(pg_catalog.anycompatible, bytea)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'anycompatibleEqByteaCImp'
language c immutable strict;

create operator mysql.= (
    function = mysql.anycompatibleEqBytea,
    leftarg = pg_catalog.anycompatible,
    rightarg = bytea
);

create or replace function mysql.byteaEqAnycompatible(bytea, pg_catalog.anycompatible)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'byteaEqAnycompatibleCImp'
language c immutable strict;

create operator mysql.= (
    function = mysql.byteaEqAnycompatible,
    leftarg = bytea,
    rightarg = pg_catalog.anycompatible
);

create or replace function mysql.anycompatibleNeBytea(pg_catalog.anycompatible, bytea)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'anycompatibleNeByteaCImp'
language c immutable strict;

create operator mysql.<> (
    function = mysql.anycompatibleNeBytea,
    leftarg = pg_catalog.anycompatible,
    rightarg = bytea
);

create or replace function mysql.byteaNeAnycompatible(bytea, pg_catalog.anycompatible)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'byteaNeAnycompatibleCImp'
language c immutable strict;

create operator mysql.<> (
    function = mysql.byteaNeAnycompatible,
    leftarg = bytea,
    rightarg = pg_catalog.anycompatible
);

create or replace function mysql.anycompatibleGtBytea(pg_catalog.anycompatible, bytea)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'anycompatibleGtByteaCImp'
language c immutable strict;

create operator mysql.> (
    function = mysql.anycompatibleGtBytea,
    leftarg = pg_catalog.anycompatible,
    rightarg = bytea
);

create or replace function mysql.byteaGtAnycompatible(bytea, pg_catalog.anycompatible)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'byteaGtAnycompatibleCImp'
language c immutable strict;

create operator mysql.> (
    function = mysql.byteaGtAnycompatible,
    leftarg = bytea,
    rightarg = pg_catalog.anycompatible
);

create or replace function mysql.anycompatibleGeBytea(pg_catalog.anycompatible, bytea)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'anycompatibleGeByteaCImp'
language c immutable strict;

create operator mysql.>= (
    function = mysql.anycompatibleGeBytea,
    leftarg = pg_catalog.anycompatible,
    rightarg = bytea
);

create or replace function mysql.byteaGeAnycompatible(bytea, pg_catalog.anycompatible)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'byteaGeAnycompatibleCImp'
language c immutable strict;

create operator mysql.>= (
    function = mysql.byteaGeAnycompatible,
    leftarg = bytea,
    rightarg = pg_catalog.anycompatible
);

create or replace function mysql.anycompatibleLtBytea(pg_catalog.anycompatible, bytea)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'anycompatibleLtByteaCImp'
language c immutable strict;

create operator mysql.< (
    function = mysql.anycompatibleLtBytea,
    leftarg = pg_catalog.anycompatible,
    rightarg = bytea
);

create or replace function mysql.byteaLtAnycompatible(bytea, pg_catalog.anycompatible)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'byteaLtAnycompatibleCImp'
language c immutable strict;

create operator mysql.< (
    function = mysql.byteaLtAnycompatible,
    leftarg = bytea,
    rightarg = pg_catalog.anycompatible
);

create or replace function mysql.anycompatibleLeBytea(pg_catalog.anycompatible, bytea)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'anycompatibleLeByteaCImp'
language c immutable strict;

create operator mysql.<= (
    function = mysql.anycompatibleLeBytea,
    leftarg = pg_catalog.anycompatible,
    rightarg = bytea
);

create or replace function mysql.byteaLeAnycompatible(bytea, pg_catalog.anycompatible)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'byteaLeAnycompatibleCImp'
language c immutable strict;

create operator mysql.<= (
    function = mysql.byteaLeAnycompatible,
    leftarg = bytea,
    rightarg = pg_catalog.anycompatible
);

CREATE OR REPLACE FUNCTION mysql.bit_eq_boolean(pg_catalog.bit, pg_catalog.bool)
returns pg_catalog.bool
AS
$$
BEGIN
    if $2 = true THEN
        if pg_catalog.int8($1) = 1 then
            return true;
        else
            return false;
        end if;
    else
        if pg_catalog.int8($1) = 0 then
            return true;
        else
            return false;
        end if;
    end if;
END;
$$
LANGUAGE plpgsql;
CREATE OPERATOR mysql.= (
    FUNCTION = mysql.bit_eq_boolean,
    LEFTARG = pg_catalog.bit,
    RIGHTARG = pg_catalog.bool
);

CREATE OR REPLACE FUNCTION mysql.boolean_eq_bit(pg_catalog.bool, pg_catalog.bit)
returns pg_catalog.bool
AS
$$
BEGIN
    if $1 = true THEN
        if pg_catalog.int8($2) = 1 then
            return true;
        else
            return false;
        end if;
    else
        if pg_catalog.int8($2) = 0 then
            return true;
        else
            return false;
        end if;
    end if;
END;
$$
LANGUAGE plpgsql;
CREATE OPERATOR mysql.= (
    FUNCTION = mysql.boolean_eq_bit,
    LEFTARG = pg_catalog.bool,
    RIGHTARG = pg_catalog.bit
);

CREATE OR REPLACE FUNCTION mysql.varbit_eq_boolean(pg_catalog.varbit, pg_catalog.bool)
returns pg_catalog.bool
AS
$$
BEGIN
    if $2 = true THEN
        if pg_catalog.int8($1) = 1 then
            return true;
        else
            return false;
        end if;
    else
        if pg_catalog.int8($1) = 0 then
            return true;
        else
            return false;
        end if;
    end if;
END;
$$
LANGUAGE plpgsql;
CREATE OPERATOR mysql.= (
    FUNCTION = mysql.varbit_eq_boolean,
    LEFTARG = pg_catalog.varbit,
    RIGHTARG = pg_catalog.bool
);

CREATE OR REPLACE FUNCTION mysql.boolean_eq_varbit(pg_catalog.bool, pg_catalog.varbit)
returns pg_catalog.bool
AS
$$
BEGIN
    if $1 = true THEN
        if pg_catalog.int8($2) = 1 then
            return true;
        else
            return false;
        end if;
    else
        if pg_catalog.int8($2) = 0 then
            return true;
        else
            return false;
        end if;
    end if;
END;
$$
LANGUAGE plpgsql;
CREATE OPERATOR mysql.= (
    FUNCTION = mysql.boolean_eq_varbit,
    LEFTARG = pg_catalog.bool,
    RIGHTARG = pg_catalog.varbit
);

CREATE OR REPLACE FUNCTION mysql.int2EqBool(pg_catalog.int2, pg_catalog.bool)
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

CREATE OR REPLACE FUNCTION mysql.boolEqInt2(pg_catalog.bool, pg_catalog.int2)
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

CREATE OR REPLACE FUNCTION mysql.int2NeBool(pg_catalog.int2, pg_catalog.bool)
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

CREATE OR REPLACE FUNCTION mysql.boolNeInt2(pg_catalog.bool, pg_catalog.int2)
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

CREATE OR REPLACE FUNCTION mysql.varbit_eq_int4(pg_catalog.varbit, pg_catalog.int4)
returns pg_catalog.bool
AS
$$
BEGIN
    if pg_catalog.int8($1) = $2::pg_catalog.int8 then
        return true;
    else
        return false;
    end if;
END;
$$
LANGUAGE plpgsql;
CREATE OPERATOR mysql.= (
    FUNCTION = mysql.varbit_eq_int4,
    LEFTARG = pg_catalog.varbit,
    RIGHTARG = pg_catalog.int4
);

CREATE OR REPLACE FUNCTION mysql.int4_eq_varbit(pg_catalog.int4, pg_catalog.varbit)
returns pg_catalog.bool
AS
$$
BEGIN
    if $1::pg_catalog.int8 = pg_catalog.int8($2) THEN
        return true;
    else
        return false;
    end if;
END;
$$
LANGUAGE plpgsql;
CREATE OPERATOR mysql.= (
    FUNCTION = mysql.int4_eq_varbit,
    LEFTARG = pg_catalog.int4,
    RIGHTARG = pg_catalog.varbit
);

CREATE OR REPLACE FUNCTION mysql.varbit_eq_int2(pg_catalog.varbit, pg_catalog.int2)
returns pg_catalog.bool
AS
$$
BEGIN
    if pg_catalog.int8($1) = $2::pg_catalog.int8 then
        return true;
    else
        return false;
    end if;
END;
$$
LANGUAGE plpgsql;
CREATE OPERATOR mysql.= (
    FUNCTION = mysql.varbit_eq_int2,
    LEFTARG = pg_catalog.varbit,
    RIGHTARG = pg_catalog.int2
);

CREATE OR REPLACE FUNCTION mysql.int2_eq_varbit(pg_catalog.int2, pg_catalog.varbit)
returns pg_catalog.bool
AS
$$
BEGIN
    if $1::pg_catalog.int8 = pg_catalog.int8($2) THEN
        return true;
    else
        return false;
    end if;
END;
$$
LANGUAGE plpgsql;
CREATE OPERATOR mysql.= (
    FUNCTION = mysql.int2_eq_varbit,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.varbit
);

CREATE OR REPLACE FUNCTION mysql.varbit_eq_int8(pg_catalog.varbit, pg_catalog.int8)
returns pg_catalog.bool
AS
$$
BEGIN
    if pg_catalog.int8($1) = $2 then
        return true;
    else
        return false;
    end if;
END;
$$
LANGUAGE plpgsql;
CREATE OPERATOR mysql.= (
    FUNCTION = mysql.varbit_eq_int8,
    LEFTARG = pg_catalog.varbit,
    RIGHTARG = pg_catalog.int8
);

CREATE OR REPLACE FUNCTION mysql.int8_eq_varbit(pg_catalog.int8, pg_catalog.varbit)
returns pg_catalog.bool
AS
$$
BEGIN
    if $1 = pg_catalog.int8($2) THEN
        return true;
    else
        return false;
    end if;
END;
$$
LANGUAGE plpgsql;
CREATE OPERATOR mysql.= (
    FUNCTION = mysql.int8_eq_varbit,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.varbit
);

CREATE OPERATOR mysql.= (
    FUNCTION = mysql.int2EqBool,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.bool
);

CREATE OPERATOR mysql.= (
    FUNCTION = mysql.boolEqInt2,
    LEFTARG = pg_catalog.bool,
    RIGHTARG = pg_catalog.int2
);

CREATE OPERATOR mysql.<> (
    FUNCTION = mysql.int2NeBool,
    LEFTARG = pg_catalog.int2,
    RIGHTARG = pg_catalog.bool
);

CREATE OPERATOR mysql.<> (
    FUNCTION = mysql.boolNeInt2,
    LEFTARG = pg_catalog.bool,
    RIGHTARG = pg_catalog.int2
);

CREATE OR REPLACE FUNCTION mysql.timestamp_gt_text(pg_catalog.timestamp, pg_catalog.text)
RETURNS pg_catalog.bool
AS '$libdir/pg_mysql', 'mys_timestampGtText'
LANGUAGE C
STRICT
IMMUTABLE;

CREATE OR REPLACE FUNCTION mysql.timestamptz_gt_text(pg_catalog.timestamptz, pg_catalog.text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 pg_catalog.text;
    tmp2 pg_catalog.timestamptz;
BEGIN
    tmp2 := $2::pg_catalog.timestamptz;
    return ($1 > tmp2);

    EXCEPTION
        WHEN others THEN
            tmp1 := $1::pg_catalog.text;
            return (tmp1 > $2);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.> (
    FUNCTION = mysql.timestamptz_gt_text,
    LEFTARG = pg_catalog.timestamptz,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.timestamp_ge_text(pg_catalog.timestamp, pg_catalog.text)
RETURNS pg_catalog.bool
AS '$libdir/pg_mysql', 'mys_timestampGeText'
LANGUAGE C
STRICT
IMMUTABLE;

CREATE OR REPLACE FUNCTION mysql.timestamp_lt_text(pg_catalog.timestamp, pg_catalog.text)
RETURNS pg_catalog.bool
AS '$libdir/pg_mysql', 'mys_timestampLtText'
LANGUAGE C
STRICT
IMMUTABLE;

CREATE OR REPLACE FUNCTION mysql.timestamp_le_text(pg_catalog.timestamp, pg_catalog.text)
RETURNS pg_catalog.bool
AS '$libdir/pg_mysql', 'mys_timestampLeText'
LANGUAGE C
STRICT
IMMUTABLE;

CREATE OR REPLACE FUNCTION mysql.timestamp_eq_text(pg_catalog.timestamp, pg_catalog.text)
returns pg_catalog.bool
AS '$libdir/pg_mysql', 'mys_timestampEqText'
LANGUAGE C
STRICT
IMMUTABLE;

CREATE OR REPLACE FUNCTION mysql.timestamp_ne_text(pg_catalog.timestamp, pg_catalog.text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 pg_catalog.text;
    tmp2 pg_catalog.timestamp;
BEGIN
    tmp2 := $2::pg_catalog.timestamp;
    return ($1 != tmp2);

    EXCEPTION
        WHEN others THEN
            tmp1 := $1::pg_catalog.text;
            return (tmp1 != $2);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.!= (
    FUNCTION = mysql.timestamp_ne_text,
    LEFTARG = pg_catalog.timestamp,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.timestamptz_ge_text(pg_catalog.timestamptz, pg_catalog.text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 pg_catalog.text;
    tmp2 pg_catalog.timestamptz;
BEGIN
    tmp2 := $2::pg_catalog.timestamptz;
    return ($1 >= tmp2);

    EXCEPTION
        WHEN others THEN
            tmp1 := $1::pg_catalog.text;
            return (tmp1 >= $2);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.timestamptz_ge_text,
    LEFTARG = pg_catalog.timestamptz,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.timestamptz_lt_text(pg_catalog.timestamptz, pg_catalog.text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 pg_catalog.text;
    tmp2 pg_catalog.timestamptz;
BEGIN
    tmp2 := $2::pg_catalog.timestamptz;
    return ($1 < tmp2);

    EXCEPTION
        WHEN others THEN
            tmp1 := $1::pg_catalog.text;
            return (tmp1 < $2);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.< (
    FUNCTION = mysql.timestamptz_lt_text,
    LEFTARG = pg_catalog.timestamptz,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.timestamptz_le_text(pg_catalog.timestamptz, pg_catalog.text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 pg_catalog.text;
    tmp2 pg_catalog.timestamptz;
BEGIN
    tmp2 := $2::pg_catalog.timestamptz;
    return ($1 <= tmp2);

    EXCEPTION
        WHEN others THEN
            tmp1 := $1::pg_catalog.text;
            return (tmp1 <= $2);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.timestamptz_le_text,
    LEFTARG = pg_catalog.timestamptz,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.timestamptz_eq_text(pg_catalog.timestamptz, pg_catalog.text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 pg_catalog.text;
    tmp2 pg_catalog.timestamptz;
BEGIN
    tmp2 := $2::pg_catalog.timestamptz;
    return ($1 = tmp2);

    EXCEPTION
        WHEN others THEN
            tmp1 := $1::pg_catalog.text;
            return (tmp1 = $2);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.= (
    FUNCTION = mysql.timestamptz_eq_text,
    LEFTARG = pg_catalog.timestamptz,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.timestamptz_ne_text(pg_catalog.timestamptz, pg_catalog.text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 pg_catalog.text;
    tmp2 pg_catalog.timestamptz;
BEGIN
    tmp2 := $2::pg_catalog.timestamptz;
    return ($1 != tmp2);

    EXCEPTION
        WHEN others THEN
            tmp1 := $1::pg_catalog.text;
            return (tmp1 != $2);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.!= (
    FUNCTION = mysql.timestamptz_ne_text,
    LEFTARG = pg_catalog.timestamptz,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.time_gt_text(pg_catalog.time, pg_catalog.text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 pg_catalog.text;
    tmp2 pg_catalog.time;
BEGIN
    tmp2 := $2::pg_catalog.time;
    return ($1 > tmp2);

    EXCEPTION
        WHEN others THEN
            tmp1 := $1::pg_catalog.text;
            return (tmp1 > $2);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.> (
    FUNCTION = mysql.time_gt_text,
    LEFTARG = pg_catalog.time,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.time_ge_text(pg_catalog.time, pg_catalog.text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 pg_catalog.text;
    tmp2 pg_catalog.time;
BEGIN
    tmp2 := $2::pg_catalog.time;
    return ($1 >= tmp2);

    EXCEPTION
        WHEN others THEN
            tmp1 := $1::pg_catalog.text;
            return (tmp1 >= $2);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.time_ge_text,
    LEFTARG = pg_catalog.time,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.time_lt_text(pg_catalog.time, pg_catalog.text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 pg_catalog.text;
    tmp2 pg_catalog.time;
BEGIN
    tmp2 := $2::pg_catalog.time;
    return ($1 < tmp2);

    EXCEPTION
        WHEN others THEN
            tmp1 := $1::pg_catalog.text;
            return (tmp1 < $2);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.< (
    FUNCTION = mysql.time_lt_text,
    LEFTARG = pg_catalog.time,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.time_le_text(pg_catalog.time, pg_catalog.text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 pg_catalog.text;
    tmp2 pg_catalog.time;
BEGIN
    tmp2 := $2::pg_catalog.time;
    return ($1 <= tmp2);

    EXCEPTION
        WHEN others THEN
            tmp1 := $1::pg_catalog.text;
            return (tmp1 <= $2);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.time_le_text,
    LEFTARG = pg_catalog.time,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.time_eq_text(pg_catalog.time, pg_catalog.text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 pg_catalog.text;
    tmp2 pg_catalog.time;
BEGIN
    tmp2 := $2::pg_catalog.time;
    return ($1 = tmp2);

    EXCEPTION
        WHEN others THEN
            tmp1 := $1::pg_catalog.text;
            return (tmp1 = $2);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.= (
    FUNCTION = mysql.time_eq_text,
    LEFTARG = pg_catalog.time,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.time_ne_text(pg_catalog.time, pg_catalog.text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 pg_catalog.text;
    tmp2 pg_catalog.time;
BEGIN
    tmp2 := $2::pg_catalog.time;
    return ($1 != tmp2);

    EXCEPTION
        WHEN others THEN
            tmp1 := $1::pg_catalog.text;
            return (tmp1 != $2);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.!= (
    FUNCTION = mysql.time_ne_text,
    LEFTARG = pg_catalog.time,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.date_gt_text(pg_catalog.date, pg_catalog.text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 pg_catalog.text;
    tmp2 pg_catalog.date;
BEGIN
    tmp2 := $2::pg_catalog.date;
    return ($1 > tmp2);

    EXCEPTION
        WHEN others THEN
            tmp1 := $1::pg_catalog.text;
            return (tmp1 > $2);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.> (
    FUNCTION = mysql.date_gt_text,
    LEFTARG = pg_catalog.date,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.date_ge_text(pg_catalog.date, pg_catalog.text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 pg_catalog.text;
    tmp2 pg_catalog.date;
BEGIN
    tmp2 := $2::pg_catalog.date;
    return ($1 >= tmp2);

    EXCEPTION
        WHEN others THEN
            tmp1 := $1::pg_catalog.text;
            return (tmp1 >= $2);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.date_ge_text,
    LEFTARG = pg_catalog.date,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.date_lt_text(pg_catalog.date, pg_catalog.text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 pg_catalog.text;
    tmp2 pg_catalog.date;
BEGIN
    tmp2 := $2::pg_catalog.date;
    return ($1 < tmp2);

    EXCEPTION
        WHEN others THEN
            tmp1 := $1::pg_catalog.text;
            return (tmp1 < $2);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.< (
    FUNCTION = mysql.date_lt_text,
    LEFTARG = pg_catalog.date,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.date_le_text(pg_catalog.date, pg_catalog.text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 pg_catalog.text;
    tmp2 pg_catalog.date;
BEGIN
    tmp2 := $2::pg_catalog.date;
    return ($1 <= tmp2);

    EXCEPTION
        WHEN others THEN
            tmp1 := $1::pg_catalog.text;
            return (tmp1 <= $2);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.date_le_text,
    LEFTARG = pg_catalog.date,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.date_eq_text(pg_catalog.date, pg_catalog.text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 pg_catalog.text;
    tmp2 pg_catalog.date;
BEGIN
    tmp2 := $2::pg_catalog.date;
    return ($1 = tmp2);

    EXCEPTION
        WHEN others THEN
            tmp1 := $1::pg_catalog.text;
            return (tmp1 = $2);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.= (
    FUNCTION = mysql.date_eq_text,
    LEFTARG = pg_catalog.date,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.date_ne_text(pg_catalog.date, pg_catalog.text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 pg_catalog.text;
    tmp2 pg_catalog.date;
BEGIN
    tmp2 := $2::pg_catalog.date;
    return ($1 != tmp2);

    EXCEPTION
        WHEN others THEN
            tmp1 := $1::pg_catalog.text;
            return (tmp1 != $2);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.!= (
    FUNCTION = mysql.date_ne_text,
    LEFTARG = pg_catalog.date,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.text_gt_timestamp(pg_catalog.text, pg_catalog.timestamp)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 pg_catalog.timestamp;
    tmp2 pg_catalog.text;
BEGIN
    tmp1 := $1::pg_catalog.timestamp;
    return (tmp1 > $2);

    EXCEPTION
        WHEN others THEN
            tmp2 := $2::pg_catalog.text;
            return ($1 > tmp2);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.> (
    FUNCTION = mysql.text_gt_timestamp,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.timestamp
);

CREATE OR REPLACE FUNCTION mysql.text_ge_timestamp(pg_catalog.text, pg_catalog.timestamp)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 pg_catalog.timestamp;
    tmp2 pg_catalog.text;
BEGIN
    tmp1 := $1::pg_catalog.timestamp;
    return (tmp1 >= $2);

    EXCEPTION
        WHEN others THEN
            tmp2 := $2::pg_catalog.text;
            return ($1 >= tmp2);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.text_ge_timestamp,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.timestamp
);

CREATE OR REPLACE FUNCTION mysql.text_lt_timestamp(pg_catalog.text, pg_catalog.timestamp)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 pg_catalog.timestamp;
    tmp2 pg_catalog.text;
BEGIN
    tmp1 := $1::pg_catalog.timestamp;
    return (tmp1 < $2);

    EXCEPTION
        WHEN others THEN
            tmp2 := $2::pg_catalog.text;
            return ($1 < tmp2);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.< (
    FUNCTION = mysql.text_lt_timestamp,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.timestamp
);

CREATE OR REPLACE FUNCTION mysql.text_le_timestamp(pg_catalog.text, pg_catalog.timestamp)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 pg_catalog.timestamp;
    tmp2 pg_catalog.text;
BEGIN
    tmp1 := $1::pg_catalog.timestamp;
    return (tmp1 <= $2);

    EXCEPTION
        WHEN others THEN
            tmp2 := $2::pg_catalog.text;
            return ($1 <= tmp2);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.text_le_timestamp,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.timestamp
);

CREATE OR REPLACE FUNCTION mysql.text_eq_timestamp(pg_catalog.text, pg_catalog.timestamp)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 pg_catalog.timestamp;
    tmp2 pg_catalog.text;
BEGIN
    tmp1 := $1::pg_catalog.timestamp;
    return (tmp1 = $2);

    EXCEPTION
        WHEN others THEN
            tmp2 := $2::pg_catalog.text;
            return ($1 = tmp2);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.= (
    FUNCTION = mysql.text_eq_timestamp,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.timestamp
);

CREATE OR REPLACE FUNCTION mysql.text_ne_timestamp(pg_catalog.text, pg_catalog.timestamp)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 pg_catalog.timestamp;
    tmp2 pg_catalog.text;
BEGIN
    tmp1 := $1::pg_catalog.timestamp;
    return (tmp1 != $2);

    EXCEPTION
        WHEN others THEN
            tmp2 := $2::pg_catalog.text;
            return ($1 != tmp2);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.!= (
    FUNCTION = mysql.text_ne_timestamp,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.timestamp
);

CREATE OR REPLACE FUNCTION mysql.text_gt_timestamptz(pg_catalog.text, pg_catalog.timestamptz)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 pg_catalog.timestamptz;
    tmp2 pg_catalog.text;
BEGIN
    tmp1 := $1::pg_catalog.timestamptz;
    return (tmp1 > $2);

    EXCEPTION
        WHEN others THEN
            tmp2 := $2::pg_catalog.text;
            return ($1 > tmp2);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.> (
    FUNCTION = mysql.text_gt_timestamptz,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.timestamptz
);

CREATE OR REPLACE FUNCTION mysql.text_ge_timestamptz(pg_catalog.text, pg_catalog.timestamptz)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 pg_catalog.timestamptz;
    tmp2 pg_catalog.text;
BEGIN
    tmp1 := $1::pg_catalog.timestamptz;
    return (tmp1 >= $2);

    EXCEPTION
        WHEN others THEN
            tmp2 := $2::pg_catalog.text;
            return ($1 >= tmp2);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.text_ge_timestamptz,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.timestamptz
);

CREATE OR REPLACE FUNCTION mysql.text_lt_timestamptz(pg_catalog.text, pg_catalog.timestamptz)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 pg_catalog.timestamptz;
    tmp2 pg_catalog.text;
BEGIN
    tmp1 := $1::pg_catalog.timestamptz;
    return (tmp1 < $2);

    EXCEPTION
        WHEN others THEN
            tmp2 := $2::pg_catalog.text;
            return ($1 < tmp2);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.< (
    FUNCTION = mysql.text_lt_timestamptz,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.timestamptz
);

CREATE OR REPLACE FUNCTION mysql.text_le_timestamptz(pg_catalog.text, pg_catalog.timestamptz)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 pg_catalog.timestamptz;
    tmp2 pg_catalog.text;
BEGIN
    tmp1 := $1::pg_catalog.timestamptz;
    return (tmp1 <= $2);

    EXCEPTION
        WHEN others THEN
            tmp2 := $2::pg_catalog.text;
            return ($1 <= tmp2);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.text_le_timestamptz,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.timestamptz
);

CREATE OR REPLACE FUNCTION mysql.text_eq_timestamptz(pg_catalog.text, pg_catalog.timestamptz)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 pg_catalog.timestamptz;
    tmp2 pg_catalog.text;
BEGIN
    tmp1 := $1::pg_catalog.timestamptz;
    return (tmp1 = $2);

    EXCEPTION
        WHEN others THEN
            tmp2 := $2::pg_catalog.text;
            return ($1 = tmp2);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.= (
    FUNCTION = mysql.text_eq_timestamptz,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.timestamptz
);

CREATE OR REPLACE FUNCTION mysql.text_ne_timestamptz(pg_catalog.text, pg_catalog.timestamptz)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 pg_catalog.timestamptz;
    tmp2 pg_catalog.text;
BEGIN
    tmp1 := $1::pg_catalog.timestamptz;
    return (tmp1 != $2);

    EXCEPTION
        WHEN others THEN
            tmp2 := $2::pg_catalog.text;
            return ($1 != tmp2);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.!= (
    FUNCTION = mysql.text_ne_timestamptz,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.timestamptz
);

CREATE OR REPLACE FUNCTION mysql.text_gt_time(pg_catalog.text, pg_catalog.time)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 pg_catalog.time;
    tmp2 pg_catalog.text;
BEGIN
    tmp1 := $1::pg_catalog.time;
    return (tmp1 > $2);

    EXCEPTION
        WHEN others THEN
            tmp2 := $2::pg_catalog.text;
            return ($1 > tmp2);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.> (
    FUNCTION = mysql.text_gt_time,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.time
);

CREATE OR REPLACE FUNCTION mysql.text_ge_time(pg_catalog.text, pg_catalog.time)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 pg_catalog.time;
    tmp2 pg_catalog.text;
BEGIN
    tmp1 := $1::pg_catalog.time;
    return (tmp1 >= $2);

    EXCEPTION
        WHEN others THEN
            tmp2 := $2::pg_catalog.text;
            return ($1 >= tmp2);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.text_ge_time,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.time
);

CREATE OR REPLACE FUNCTION mysql.text_lt_time(pg_catalog.text, pg_catalog.time)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 pg_catalog.time;
    tmp2 pg_catalog.text;
BEGIN
    tmp1 := $1::pg_catalog.time;
    return (tmp1 < $2);

    EXCEPTION
        WHEN others THEN
            tmp2 := $2::pg_catalog.text;
            return ($1 < tmp2);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.< (
    FUNCTION = mysql.text_lt_time,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.time
);

CREATE OR REPLACE FUNCTION mysql.text_le_time(pg_catalog.text, pg_catalog.time)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 pg_catalog.time;
    tmp2 pg_catalog.text;
BEGIN
    tmp1 := $1::pg_catalog.time;
    return (tmp1 <= $2);

    EXCEPTION
        WHEN others THEN
            tmp2 := $2::pg_catalog.text;
            return ($1 <= tmp2);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.text_le_time,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.time
);

CREATE OR REPLACE FUNCTION mysql.text_eq_time(pg_catalog.text, pg_catalog.time)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 pg_catalog.time;
    tmp2 pg_catalog.text;
BEGIN
    tmp1 := $1::pg_catalog.time;
    return (tmp1 = $2);

    EXCEPTION
        WHEN others THEN
            tmp2 := $2::pg_catalog.text;
            return ($1 = tmp2);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.= (
    FUNCTION = mysql.text_eq_time,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.time
);

CREATE OR REPLACE FUNCTION mysql.text_ne_time(pg_catalog.text, pg_catalog.time)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 pg_catalog.time;
    tmp2 pg_catalog.text;
BEGIN
    tmp1 := $1::pg_catalog.time;
    return (tmp1 != $2);

    EXCEPTION
        WHEN others THEN
            tmp2 := $2::pg_catalog.text;
            return ($1 != tmp2);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.!= (
    FUNCTION = mysql.text_ne_time,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.time
);

CREATE OR REPLACE FUNCTION mysql.text_gt_date(pg_catalog.text, pg_catalog.date)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 pg_catalog.date;
    tmp2 pg_catalog.text;
BEGIN
    tmp1 := $1::pg_catalog.date;
    return (tmp1 > $2);

    EXCEPTION
        WHEN others THEN
            tmp2 := $2::pg_catalog.text;
            return ($1 > tmp2);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.> (
    FUNCTION = mysql.text_gt_date,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.date
);

CREATE OR REPLACE FUNCTION mysql.text_ge_date(pg_catalog.text, pg_catalog.date)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 pg_catalog.date;
    tmp2 pg_catalog.text;
BEGIN
    tmp1 := $1::pg_catalog.date;
    return (tmp1 >= $2);

    EXCEPTION
        WHEN others THEN
            tmp2 := $2::pg_catalog.text;
            return ($1 >= tmp2);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.text_ge_date,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.date
);

CREATE OR REPLACE FUNCTION mysql.text_lt_date(pg_catalog.text, pg_catalog.date)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 pg_catalog.date;
    tmp2 pg_catalog.text;
BEGIN
    tmp1 := $1::pg_catalog.date;
    return (tmp1 < $2);

    EXCEPTION
        WHEN others THEN
            tmp2 := $2::pg_catalog.text;
            return ($1 < tmp2);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.< (
    FUNCTION = mysql.text_lt_date,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.date
);

CREATE OR REPLACE FUNCTION mysql.text_le_date(pg_catalog.text, pg_catalog.date)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 pg_catalog.date;
    tmp2 pg_catalog.text;
BEGIN
    tmp1 := $1::pg_catalog.date;
    return (tmp1 <= $2);

    EXCEPTION
        WHEN others THEN
            tmp2 := $2::pg_catalog.text;
            return ($1 <= tmp2);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.text_le_date,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.date
);

CREATE OR REPLACE FUNCTION mysql.text_eq_date(pg_catalog.text, pg_catalog.date)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 pg_catalog.date;
    tmp2 pg_catalog.text;
BEGIN
    tmp1 := $1::pg_catalog.date;
    return (tmp1 = $2);

    EXCEPTION
        WHEN others THEN
            tmp2 := $2::pg_catalog.text;
            return ($1 = tmp2);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.= (
    FUNCTION = mysql.text_eq_date,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.date
);

CREATE OR REPLACE FUNCTION mysql.text_ne_date(pg_catalog.text, pg_catalog.date)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 pg_catalog.date;
    tmp2 pg_catalog.text;
BEGIN
    tmp1 := $1::pg_catalog.date;
    return (tmp1 != $2);

    EXCEPTION
        WHEN others THEN
            tmp2 := $2::pg_catalog.text;
            return ($1 != tmp2);
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.!= (
    FUNCTION = mysql.text_ne_date,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.date
);

CREATE OPERATOR mysql.> (
    FUNCTION = mysql.timestamp_gt_text,
    LEFTARG = pg_catalog.timestamp,
    RIGHTARG = pg_catalog.text
);

CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.timestamp_ge_text,
    LEFTARG = pg_catalog.timestamp,
    RIGHTARG = pg_catalog.text
);

CREATE OPERATOR mysql.< (
    FUNCTION = mysql.timestamp_lt_text,
    LEFTARG = pg_catalog.timestamp,
    RIGHTARG = pg_catalog.text
);

CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.timestamp_le_text,
    LEFTARG = pg_catalog.timestamp,
    RIGHTARG = pg_catalog.text
);

CREATE OPERATOR mysql.= (
    FUNCTION = mysql.timestamp_eq_text,
    LEFTARG = pg_catalog.timestamp,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.convert_time_to_float8(time)
RETURNS float8
AS '$libdir/pg_mysql', 'convertTimeToDouble'
LANGUAGE C STRICT IMMUTABLE;

CREATE OR REPLACE FUNCTION mysql.convert_date_to_float8(date)
RETURNS float8
AS '$libdir/pg_mysql', 'convertDateToDouble'
LANGUAGE C STRICT IMMUTABLE;

CREATE OR REPLACE FUNCTION mysql.convert_timestamp_to_float8(timestamp)
RETURNS float8
AS '$libdir/pg_mysql', 'convertTimestampToDouble'
LANGUAGE C STRICT IMMUTABLE;
