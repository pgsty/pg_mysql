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
DROP OPERATOR IF EXISTS mysql.>=(numeric, text);
CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.numericbgeqtext,
    LEFTARG = numeric,
    RIGHTARG = text
);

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
DROP OPERATOR IF EXISTS mysql.>(mysql.smallint, text);
CREATE OPERATOR mysql.> (
    FUNCTION = mysql.smallintbgtext,
    LEFTARG = mysql.smallint,
    RIGHTARG = text
);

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
DROP OPERATOR IF EXISTS mysql.>(text, mysql.smallint);
CREATE OPERATOR mysql.> (
    FUNCTION = mysql.textbgsmallint,
    LEFTARG = text,
    RIGHTARG = mysql.smallint
);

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
DROP OPERATOR IF EXISTS mysql.>=(mysql.smallint, text);
CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.smallintbgeqtext,
    LEFTARG = mysql.smallint,
    RIGHTARG = text
);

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
DROP OPERATOR IF EXISTS mysql.>=(text, mysql.smallint);
CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.textbgeqsmallint,
    LEFTARG = text,
    RIGHTARG = mysql.smallint
);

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
DROP OPERATOR IF EXISTS mysql.<(mysql.smallint, text);
CREATE OPERATOR mysql.< (
    FUNCTION = mysql.smallintletext,
    LEFTARG = mysql.smallint,
    RIGHTARG = text
);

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
DROP OPERATOR IF EXISTS mysql.<(text, mysql.smallint);
CREATE OPERATOR mysql.< (
    FUNCTION = mysql.textlesmallint,
    LEFTARG = text,
    RIGHTARG = mysql.smallint
);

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
DROP OPERATOR IF EXISTS mysql.<=(mysql.smallint, text);
CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.smallintleeqtext,
    LEFTARG = mysql.smallint,
    RIGHTARG = text
);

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
DROP OPERATOR IF EXISTS mysql.<=(text, mysql.smallint);
CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.textleeqsmallint,
    LEFTARG = text,
    RIGHTARG = mysql.smallint
);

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
DROP OPERATOR IF EXISTS mysql.>(integer, text);
CREATE OPERATOR mysql.> (
    FUNCTION = mysql.integerbgtext,
    LEFTARG = integer,
    RIGHTARG = text
);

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
DROP OPERATOR IF EXISTS mysql.>(text, integer);
CREATE OPERATOR mysql.> (
    FUNCTION = mysql.textbginteger,
    LEFTARG = text,
    RIGHTARG = integer
);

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
DROP OPERATOR IF EXISTS mysql.>=(integer, text);
CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.integerbgeqtext,
    LEFTARG = integer,
    RIGHTARG = text
);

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
DROP OPERATOR IF EXISTS mysql.>=(text, integer);
CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.textbgeqinteger,
    LEFTARG = text,
    RIGHTARG = integer
);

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
DROP OPERATOR IF EXISTS mysql.<(integer, text);
CREATE OPERATOR mysql.< (
    FUNCTION = mysql.integerletext,
    LEFTARG = integer,
    RIGHTARG = text
);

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
DROP OPERATOR IF EXISTS mysql.<(text, integer);
CREATE OPERATOR mysql.< (
    FUNCTION = mysql.textleinteger,
    LEFTARG = text,
    RIGHTARG = integer
);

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
DROP OPERATOR IF EXISTS mysql.<=(integer, text);
CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.integerleeqtext,
    LEFTARG = integer,
    RIGHTARG = text
);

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
DROP OPERATOR IF EXISTS mysql.<=(text, integer);
CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.textleeqinteger,
    LEFTARG = text,
    RIGHTARG = integer
);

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
DROP OPERATOR IF EXISTS mysql.>(bigint, text);
CREATE OPERATOR mysql.> (
    FUNCTION = mysql.bigintbgtext,
    LEFTARG = bigint,
    RIGHTARG = text
);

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
DROP OPERATOR IF EXISTS mysql.>(text, bigint);
CREATE OPERATOR mysql.> (
    FUNCTION = mysql.textbgbigint,
    LEFTARG = text,
    RIGHTARG = bigint
);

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
DROP OPERATOR IF EXISTS mysql.>=(bigint, text);
CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.bigintbgeqtext,
    LEFTARG = bigint,
    RIGHTARG = text
);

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
DROP OPERATOR IF EXISTS mysql.>=(text, bigint);
CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.textbgeqbigint,
    LEFTARG = text,
    RIGHTARG = bigint
);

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
DROP OPERATOR IF EXISTS mysql.<(bigint, text);
CREATE OPERATOR mysql.< (
    FUNCTION = mysql.bigintletext,
    LEFTARG = bigint,
    RIGHTARG = text
);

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
DROP OPERATOR IF EXISTS mysql.<(text, bigint);
CREATE OPERATOR mysql.< (
    FUNCTION = mysql.textlebigint,
    LEFTARG = text,
    RIGHTARG = bigint
);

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
DROP OPERATOR IF EXISTS mysql.<=(bigint, text);
CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.bigintleeqtext,
    LEFTARG = bigint,
    RIGHTARG = text
);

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
DROP OPERATOR IF EXISTS mysql.<=(text, bigint);
CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.textleeqbigint,
    LEFTARG = text,
    RIGHTARG = bigint
);

