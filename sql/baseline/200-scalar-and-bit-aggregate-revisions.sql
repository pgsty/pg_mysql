DROP FUNCTION IF EXISTS mysql.strcmp(pg_catalog.text, pg_catalog.text) cascade;
CREATE OR REPLACE FUNCTION mysql.strcmp(pg_catalog.text, pg_catalog.text)
RETURNS pg_catalog.int4
AS
$$
BEGIN
    if $1 = $2 then
        return 0;
    elsif $1 < $2 then
        return -1;
    else
        return 1;
    end if;
END 
$$
strict language 'plpgsql';

DROP FUNCTION IF EXISTS mysql.insert(text, int, int, text) cascade;
CREATE OR REPLACE FUNCTION mysql.insert(text, int, int, text)
RETURNS text
AS
$$
DECLARE
ret text;
start_index int;
len int;
BEGIN
    start_index = $2;
    len = $3;

    if 0 < start_index then
        if start_index <= length($1) then
            if len < 0 then
                len = length($1) + 1 - start_index;
            end if;

            ret = (select pg_catalog.overlay($1, $4, start_index, len));
        else 
            ret = $1;
        end if;
    else
        ret = $1;
    end if;

    return ret;
END 
$$
strict language 'plpgsql';

DROP FUNCTION IF EXISTS mysql.log(pg_catalog.numeric) cascade;
CREATE OR REPLACE FUNCTION mysql.log(pg_catalog.numeric)
RETURNS pg_catalog.numeric
AS 
$$
BEGIN
    if 0 < $1 then
        return pg_catalog.log(2.718281828, $1);
    else
        return null;
    end if;
END
$$
STRICT LANGUAGE plpgsql;

DROP FUNCTION IF EXISTS mysql.log(pg_catalog.int8) cascade;
CREATE OR REPLACE FUNCTION mysql.log(pg_catalog.int8)
RETURNS pg_catalog.numeric
AS 
$$
BEGIN
    if 0 < $1 then
        return pg_catalog.log(2.718281828, $1);
    else
        return null;
    end if;
END
$$
STRICT LANGUAGE plpgsql;

DROP FUNCTION IF EXISTS mysql.log(pg_catalog.int4) cascade;
CREATE OR REPLACE FUNCTION mysql.log(pg_catalog.int4)
RETURNS pg_catalog.numeric
AS 
$$
BEGIN
    if 0 < $1 then
        return pg_catalog.log(2.718281828, $1);
    else
        return null;
    end if;
END
$$
STRICT LANGUAGE plpgsql;

DROP FUNCTION IF EXISTS mysql.log(pg_catalog.int2) cascade;
CREATE OR REPLACE FUNCTION mysql.log(pg_catalog.int2)
RETURNS pg_catalog.numeric
AS 
$$
BEGIN
    if 0 < $1 then
        return pg_catalog.log(2.718281828, $1);
    else
        return null;
    end if;
END
$$
STRICT LANGUAGE plpgsql;

DROP FUNCTION IF EXISTS mysql.sqrt(pg_catalog.numeric) cascade;
CREATE OR REPLACE FUNCTION mysql.sqrt(pg_catalog.numeric)
RETURNS pg_catalog.numeric
AS 
$$
BEGIN
    if 0 <= $1 then
        return pg_catalog.sqrt($1);
    else
        return null;
    end if;
END
$$
STRICT LANGUAGE plpgsql;

DROP FUNCTION IF EXISTS mysql.sqrt(pg_catalog.int8) cascade;
CREATE OR REPLACE FUNCTION mysql.sqrt(pg_catalog.int8)
RETURNS pg_catalog.numeric
AS 
$$
BEGIN
    if 0 <= $1 then
        return pg_catalog.sqrt($1);
    else
        return null;
    end if;
END
$$
STRICT LANGUAGE plpgsql;

DROP FUNCTION IF EXISTS mysql.sqrt(pg_catalog.int4) cascade;
CREATE OR REPLACE FUNCTION mysql.sqrt(pg_catalog.int4)
RETURNS pg_catalog.numeric
AS 
$$
BEGIN
    if 0 <= $1 then
        return pg_catalog.sqrt($1);
    else
        return null;
    end if;
END
$$
STRICT LANGUAGE plpgsql;

DROP FUNCTION IF EXISTS mysql.sqrt(pg_catalog.int2) cascade;
CREATE OR REPLACE FUNCTION mysql.sqrt(pg_catalog.int2)
RETURNS pg_catalog.numeric
AS 
$$
BEGIN
    if 0 <= $1 then
        return pg_catalog.sqrt($1);
    else
        return null;
    end if;
END
$$
STRICT LANGUAGE plpgsql;

DROP FUNCTION IF EXISTS mysql.conv(pg_catalog.int8, pg_catalog.int4, pg_catalog.int4) cascade;
CREATE OR REPLACE FUNCTION mysql.conv(pg_catalog.int8, pg_catalog.int4, pg_catalog.int4)
RETURNS pg_catalog.text
AS 
$$
BEGIN
    if $2 = 10 then
        if $3 = 2 then
            return mysql.convert_bigint_to_varbit($1)::pg_catalog.text;
        elsif $3 = 16 then
            return to_hex($1);
        elsif $3 = 10 then
            if 0 <= $1 then
                return $1;
            else 
                raise exception 'unsupport data scope';
            end if;
        else
            raise exception 'unsupport number system';
        end if;
    else
        raise exception 'unsupport number system';
        return null;
    end if;
END
$$
STRICT LANGUAGE plpgsql;

DROP FUNCTION IF EXISTS mysql.is_valid_binary(text) cascade;
CREATE OR REPLACE FUNCTION mysql.is_valid_binary(text)
RETURNS pg_catalog.bool
AS '$libdir/pg_mysql', 'isValidBinary'
LANGUAGE C STRICT IMMUTABLE;

DROP FUNCTION IF EXISTS mysql.convert_text_varbit_to_bigint(text) cascade;
CREATE OR REPLACE FUNCTION mysql.convert_text_varbit_to_bigint(text)
RETURNS pg_catalog.int8
AS '$libdir/pg_mysql', 'convertTextVarbitToBigint'
LANGUAGE C STRICT IMMUTABLE; 

DROP FUNCTION IF EXISTS mysql.is_valid_hex(text) cascade;
CREATE OR REPLACE FUNCTION mysql.is_valid_hex(text)
RETURNS pg_catalog.bool
AS '$libdir/pg_mysql', 'isValidHex'
LANGUAGE C STRICT IMMUTABLE;

DROP FUNCTION IF EXISTS mysql.is_numeric(pg_catalog.text) cascade;
CREATE OR REPLACE FUNCTION mysql.is_numeric(pg_catalog.text) 
RETURNS pg_catalog.bool 
AS 
$$ 
BEGIN 
    RETURN $1 ~ '^([+-]?[0-9]+[.]?[0-9]*|[.][0-9]+)$'; 
END 
$$ 
LANGUAGE plpgsql STRICT VOLATILE;

DROP FUNCTION IF EXISTS mysql.convert_text_to_int8(text) cascade;
CREATE OR REPLACE FUNCTION mysql.convert_text_to_int8(text)
RETURNS pg_catalog.int8
AS '$libdir/pg_mysql', 'convertTextToInt8'
LANGUAGE C STRICT IMMUTABLE;

DROP FUNCTION IF EXISTS mysql.convert_text_hex_to_text_varbit(text) cascade;
CREATE OR REPLACE FUNCTION mysql.convert_text_hex_to_text_varbit(text)
RETURNS pg_catalog.text
AS '$libdir/pg_mysql', 'convertTextHexToTextVarbit'
LANGUAGE C STRICT IMMUTABLE;

DROP FUNCTION IF EXISTS mysql.conv(pg_catalog.text, pg_catalog.int4, pg_catalog.int4) cascade;
CREATE OR REPLACE FUNCTION mysql.conv(pg_catalog.text, pg_catalog.int4, pg_catalog.int4)
RETURNS pg_catalog.text
AS 
$$
DECLARE
    isValidBin pg_catalog.bool;
    isValidHex pg_catalog.bool;
    tmp pg_catalog.int8;
BEGIN
    if $2 = 2 then
        isValidBin = mysql.is_valid_binary($1);
        if isValidBin = true then
            if $3 = 2 then
                return $1;
            elsif $3 = 10 then
                tmp = mysql.convert_text_varbit_to_bigint($1);
                if tmp is not null then
                    return tmp::pg_catalog.text;
                else 
                    raise exception 'unsupport data scope';
                end if;
            elsif $3 = 16 then
                return to_hex(mysql.convert_text_varbit_to_bigint($1))::pg_catalog.text;
            else
                raise exception 'unsupport number system';
            end if;
        else
            return '0';
        end if;
    elsif $2 = 10 then
        tmp = mysql.convert_text_to_int8($1);
        if $3 = 2 then
            return mysql.convert_bigint_to_varbit(tmp)::pg_catalog.text;
        elsif $3 = 16 then
            return to_hex(tmp);
        elsif $3 = 10 then
            if 0 <= tmp then
                return tmp;
            else
                raise exception 'unsupport data scope';
            end if;
        else
            raise exception 'unsupport number system';
        end if;
    elsif $2 = 16 then
        isValidHex = mysql.is_valid_hex($1);
        if isValidHex = true then
            if $3 = 2 then
                return mysql.convert_text_hex_to_text_varbit($1);
            elsif $3 = 10 then
                tmp = mysql.convert_text_varbit_to_bigint(mysql.convert_text_hex_to_text_varbit($1));
                if tmp is not null then
                    return tmp::pg_catalog.text;
                else
                    raise exception 'unsupport data scope';
                end if;
            elsif $3 = 16 then
                return $1;
            else
                raise exception 'unsupport number system';
            end if;
        else 
            return '0';
        end if;
    else
        raise exception 'unsupport number system';
    end if;
END
$$
STRICT LANGUAGE plpgsql;

DROP FUNCTION IF EXISTS mysql.bit_count(pg_catalog.text) cascade;
CREATE OR REPLACE FUNCTION mysql.bit_count(pg_catalog.text) 
RETURNS pg_catalog.int4
AS
$$
BEGIN
    -- for bit_count(NULL)
    return null;
END
$$
VOLATILE STRICT LANGUAGE 'plpgsql';

DROP FUNCTION IF EXISTS mysql.bit_count(pg_catalog.int8) cascade;
CREATE OR REPLACE FUNCTION mysql.bit_count(pg_catalog.int8) 
RETURNS pg_catalog.int4
AS
$$
DECLARE
num pg_catalog.int4;
BEGIN
    num = pg_catalog.bit_count($1::pg_catalog.bit(64));
    return num;
END
$$
VOLATILE STRICT LANGUAGE 'plpgsql';

DROP FUNCTION IF EXISTS mysql.bit_count(pg_catalog.bytea) cascade;
CREATE OR REPLACE FUNCTION mysql.bit_count(pg_catalog.bytea) 
RETURNS pg_catalog.int4
AS
$$
BEGIN
    return mysql.bit_count($1::pg_catalog.int8);
END
$$
VOLATILE STRICT LANGUAGE 'plpgsql';

DROP FUNCTION IF EXISTS mysql.bit_or_varbit(pg_catalog.int8, pg_catalog.varbit) cascade;
CREATE OR REPLACE FUNCTION mysql.bit_or_varbit(pg_catalog.int8, pg_catalog.varbit)
RETURNS pg_catalog.int8
AS 
$$
DECLARE
tmp pg_catalog.int8;
BEGIN
    if $1 is not null then
        tmp = $1 | ($2::pg_catalog.int8);
    else
        tmp = $2::pg_catalog.int8;
    end if;
    return tmp;
END
$$
LANGUAGE 'plpgsql';

DROP FUNCTION IF EXISTS mysql.bit_or_varbit_final(pg_catalog.int8) cascade;
CREATE OR REPLACE FUNCTION mysql.bit_or_varbit_final(pg_catalog.int8)
RETURNS pg_catalog.int8
AS 
$$
BEGIN
    return $1;
END
$$
LANGUAGE 'plpgsql';

DROP AGGREGATE IF EXISTS mysql.bit_or(pg_catalog.varbit) cascade;
CREATE AGGREGATE mysql.bit_or(pg_catalog.varbit) (
    SFUNC=mysql.bit_or_varbit,
    STYPE=pg_catalog.int8,
    FINALFUNC=mysql.bit_or_varbit_final
);

DROP FUNCTION IF EXISTS mysql.bit_and_varbit(pg_catalog.int8, pg_catalog.varbit) cascade;
CREATE OR REPLACE FUNCTION mysql.bit_and_varbit(pg_catalog.int8, pg_catalog.varbit)
RETURNS pg_catalog.int8
AS 
$$
DECLARE
tmp pg_catalog.int8;
BEGIN
    if $1 is not null then
        tmp = $1 & ($2::pg_catalog.int8);
    else
        tmp = $2::pg_catalog.int8;
    end if;
    return tmp;
END
$$
LANGUAGE 'plpgsql';

DROP FUNCTION IF EXISTS mysql.bit_and_varbit_final(pg_catalog.int8) cascade;
CREATE OR REPLACE FUNCTION mysql.bit_and_varbit_final(pg_catalog.int8)
RETURNS pg_catalog.int8
AS 
$$
BEGIN
    return $1;
END
$$
LANGUAGE 'plpgsql';

DROP AGGREGATE IF EXISTS mysql.bit_and(pg_catalog.varbit) cascade;
CREATE AGGREGATE mysql.bit_and(pg_catalog.varbit) (
    SFUNC=mysql.bit_and_varbit,
    STYPE=pg_catalog.int8,
    FINALFUNC=mysql.bit_and_varbit_final
);

DROP FUNCTION IF EXISTS mysql.bit_xor_varbit(pg_catalog.int8, pg_catalog.varbit) cascade;
CREATE OR REPLACE FUNCTION mysql.bit_xor_varbit(pg_catalog.int8, pg_catalog.varbit)
RETURNS pg_catalog.int8
AS 
$$
DECLARE
tmp pg_catalog.int8;
BEGIN
    if $1 is not null then
        tmp = $1 ^ ($2::pg_catalog.int8);
    else
        tmp = $2::pg_catalog.int8;
    end if;
    return tmp;
END
$$
LANGUAGE 'plpgsql';

DROP FUNCTION IF EXISTS mysql.bit_xor_varbit_final(pg_catalog.int8) cascade;
CREATE OR REPLACE FUNCTION mysql.bit_xor_varbit_final(pg_catalog.int8)
RETURNS pg_catalog.int8
AS 
$$
BEGIN
    return $1;
END
$$
LANGUAGE 'plpgsql';

DROP AGGREGATE IF EXISTS mysql.bit_xor(pg_catalog.varbit) cascade;
CREATE AGGREGATE mysql.bit_xor(pg_catalog.varbit) (
    SFUNC=mysql.bit_xor_varbit,
    STYPE=pg_catalog.int8,
    FINALFUNC=mysql.bit_xor_varbit_final
);

