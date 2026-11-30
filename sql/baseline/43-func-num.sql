-- Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
-- Portions Copyright (c) 2019-2026, Halo Tech Co.,Ltd.

SET LOCAL search_path = mysql, pg_catalog, public;

CREATE OR REPLACE FUNCTION mysql.round(integer)
RETURNS integer
AS
$$
BEGIN
    if $1 is not null then
        return $1;
    else
        return null;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.round(integer, integer)
RETURNS integer
AS
$$
BEGIN
    if $1 is not null then
        return $1;
    else
        return null;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.round(numeric)
RETURNS integer
AS
$$
BEGIN
    if $1 is not null then
        return $1::integer;
    else
        return null;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.round(numeric, integer)
RETURNS numeric
AS
$$
BEGIN
    if ($1 is not null) and ($2 is not null) then
        return pg_catalog.round($1, $2);
    else
        return null;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.round(text)
RETURNS numeric
AS
$$
BEGIN
    if $1 is not null then
        return pg_catalog.round(mysql.convert_text_to_digit_text_for_mysql($1)::numeric);
    else
        return null;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.round(text, integer)
RETURNS numeric
AS
$$
BEGIN
    if ($1 is not null) and ($2 is not null) then

        if 0 < $2 then
            return pg_catalog.round(mysql.convert_text_to_digit_text_for_mysql($1)::numeric, $2);
        elsif $2 = 0 then
            return pg_catalog.round(mysql.convert_text_to_digit_text_for_mysql($1)::numeric);
        else
            return 0;
        end if;
    else
        return null;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.ceil_for_mysql(text)
RETURNS bigint
AS '$libdir/pg_mysql', 'ceil_for_mysql'
LANGUAGE C STRICT IMMUTABLE;

CREATE OR REPLACE FUNCTION mysql.floor_for_mysql(text)
RETURNS bigint
AS '$libdir/pg_mysql', 'floor_for_mysql'
LANGUAGE C STRICT IMMUTABLE;

CREATE OR REPLACE FUNCTION mysql.ceil(text)
RETURNS bigint
AS
$$
BEGIN
    if ($1 is not null) then
        raise notice 'mysql.ceil(text) [%]', $1;
        return mysql.ceil_for_mysql($1);
    else
        return null;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.ceiling(text)
RETURNS bigint
AS
$$
BEGIN
    if ($1 is not null) then
        raise notice 'mysql.ceiling(text) [%]', $1;
        return mysql.ceil_for_mysql($1);
    else
        return null;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.floor(text)
RETURNS bigint
AS
$$
BEGIN
    if ($1 is not null) then
        return mysql.floor_for_mysql($1);
    else
        return null;
    end if;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.mod(mysql.smallint, mysql.smallint)
RETURNS mysql.smallint
AS
$$
BEGIN
    if ($1 is not null) and ($2 is not null) then
        if $2 != 0 then
            return pg_catalog.mod($1, $2);
        else
            return null;
        end if;
    else
        return null;
    end if;
END;
$$
LANGUAGE plpgsql IMMUTABLE STRICT;

CREATE OR REPLACE FUNCTION mysql.mod(integer, integer)
RETURNS integer
AS
$$
BEGIN
    if ($1 is not null) and ($2 is not null) then
        if $2 != 0 then
            return pg_catalog.mod($1, $2);
        else
            return null;
        end if;
    else
        return null;
    end if;
END;
$$
LANGUAGE plpgsql IMMUTABLE STRICT;

CREATE OR REPLACE FUNCTION mysql.mod(bigint, bigint)
RETURNS bigint
AS
$$
BEGIN
    if ($1 is not null) and ($2 is not null) then
        if $2 != 0 then
            return pg_catalog.mod($1, $2);
        else
            return null;
        end if;
    else
        return null;
    end if;
END;
$$
LANGUAGE plpgsql IMMUTABLE STRICT;

CREATE OR REPLACE FUNCTION mysql.mod(text, mysql.smallint)
RETURNS numeric
AS
$$
DECLARE
    tmp1 numeric;
BEGIN
    if ($1 is not null) and ($2 is not null) then
        if $2 != 0 then
            tmp1 = mysql.convert_text_to_float8($1);
            return pg_catalog.mod(tmp1, $2::numeric);
        else
            return null;
        end if;
    else
        return null;
    end if;
END;
$$
LANGUAGE plpgsql IMMUTABLE STRICT;

CREATE OR REPLACE FUNCTION mysql.mod(text, int)
RETURNS numeric
AS
$$
DECLARE
    tmp1 numeric;
BEGIN
    if ($1 is not null) and ($2 is not null) then
        if $2 != 0 then
            tmp1 = mysql.convert_text_to_float8($1);
            return pg_catalog.mod(tmp1, $2::numeric);
        else
            return null;
        end if;
    else
        return null;
    end if;
END;
$$
LANGUAGE PLPGSQL IMMUTABLE STRICT;

CREATE OR REPLACE FUNCTION mysql.mod(text, bigint)
RETURNS numeric
AS
$$
DECLARE
    tmp1 numeric;
BEGIN
    if ($1 is not null) and ($2 is not null) then
        if $2 != 0 then
            tmp1 = mysql.convert_text_to_float8($1);
            return pg_catalog.mod(tmp1, $2::numeric);
        else
            return null;
        end if;
    else
        return null;
    end if;
END;
$$
LANGUAGE plpgsql IMMUTABLE STRICT;

CREATE OR REPLACE FUNCTION mysql.mod(mysql.smallint, text)
RETURNS numeric
AS
$$
DECLARE
    tmp2 numeric;
BEGIN
    if ($1 is not null) and ($2 is not null) then
        tmp2 = mysql.convert_text_to_float8($2);
        if tmp2 != 0 then
            return pg_catalog.mod($1::numeric, tmp2);
        else
            return null;
        end if;
    else
        return null;
    end if;
END;
$$
LANGUAGE plpgsql IMMUTABLE STRICT;

CREATE OR REPLACE FUNCTION mysql.mod(int, text)
RETURNS numeric
AS
$$
DECLARE
    tmp2 numeric;
BEGIN
    if ($1 is not null) and ($2 is not null) then
        tmp2 = mysql.convert_text_to_float8($2);
        if tmp2 != 0 then
            return pg_catalog.mod($1::numeric, tmp2);
        else
            return null;
        end if;
    else
        return null;
    end if;
END;
$$
LANGUAGE plpgsql IMMUTABLE STRICT;

CREATE OR REPLACE FUNCTION mysql.mod(bigint, text)
RETURNS numeric
AS
$$
DECLARE
    tmp2 numeric;
BEGIN
    if ($1 is not null) and ($2 is not null) then
        tmp2 = mysql.convert_text_to_float8($2);
        if tmp2 != 0 then
            return pg_catalog.mod($1::numeric, tmp2);
        else
            return null;
        end if;
    else
        return null;
    end if;
END;
$$
LANGUAGE plpgsql IMMUTABLE STRICT;

CREATE OR REPLACE FUNCTION mysql.mod(text, numeric)
RETURNS numeric
AS
$$
DECLARE
    tmp1 numeric;
BEGIN
    if ($1 is not null) and ($2 is not null) then
        if $2 != 0 then
            tmp1 = mysql.convert_text_to_float8($1);
            return pg_catalog.mod(tmp1, $2);
        else
            return null;
        end if;
    else
        return null;
    end if;
END;
$$
LANGUAGE plpgsql IMMUTABLE STRICT;

CREATE OR REPLACE FUNCTION mysql.mod(numeric, text)
RETURNS numeric
AS
$$
DECLARE
    tmp2 numeric;
BEGIN
    if ($1 is not null) and ($2 is not null) then
        tmp2 = mysql.convert_text_to_float8($2);
        if tmp2 != 0 then
            return pg_catalog.mod($1, tmp2);
        else
            return null;
        end if;
    else
        return null;
    end if;
END;
$$
LANGUAGE plpgsql IMMUTABLE STRICT;

CREATE OR REPLACE FUNCTION mysql.mod(text, text)
RETURNS numeric
AS
$$
DECLARE
    tmp1 numeric;
    tmp2 numeric;
BEGIN
    if ($1 is not null) and ($2 is not null) then
        tmp1 = mysql.convert_text_to_float8($1);
        tmp2 = mysql.convert_text_to_float8($2);
        if tmp2 != 0 then
            return pg_catalog.mod(tmp1, tmp2);
        else
            return null;
        end if;
    else
        return null;
    end if;
END;
$$
LANGUAGE plpgsql IMMUTABLE STRICT;

CREATE OR REPLACE FUNCTION mysql.rand()
RETURNS numeric
AS
$$
BEGIN
    return pg_catalog.random();
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.rand(integer)
RETURNS numeric
AS
$$
BEGIN
    return pg_catalog.random();
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.rand(bigint)
RETURNS numeric
AS
$$
BEGIN
    return pg_catalog.random();
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.truncate(numeric, integer)
RETURNS numeric
AS
$$
BEGIN
    return pg_catalog.trunc($1, $2);
END
$$
IMMUTABLE STRICT language 'plpgsql';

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

CREATE OR REPLACE FUNCTION mysql.is_valid_binary(text)
RETURNS pg_catalog.bool
AS '$libdir/pg_mysql', 'isValidBinary'
LANGUAGE C STRICT IMMUTABLE;

CREATE OR REPLACE FUNCTION mysql.convert_text_varbit_to_bigint(text)
RETURNS pg_catalog.int8
AS '$libdir/pg_mysql', 'convertTextVarbitToBigint'
LANGUAGE C STRICT IMMUTABLE;

CREATE OR REPLACE FUNCTION mysql.is_valid_hex(text)
RETURNS pg_catalog.bool
AS '$libdir/pg_mysql', 'isValidHex'
LANGUAGE C STRICT IMMUTABLE;

CREATE OR REPLACE FUNCTION mysql.is_numeric(pg_catalog.text) 
RETURNS pg_catalog.bool 
AS 
$$ 
BEGIN 
    RETURN $1 ~ '^([+-]?[0-9]+[.]?[0-9]*|[.][0-9]+)$'; 
END 
$$ 
LANGUAGE plpgsql STRICT VOLATILE;

CREATE OR REPLACE FUNCTION mysql.convert_text_to_int8(text)
RETURNS pg_catalog.int8
AS '$libdir/pg_mysql', 'convertTextToInt8'
LANGUAGE C STRICT IMMUTABLE;

CREATE OR REPLACE FUNCTION mysql.convert_text_hex_to_text_varbit(text)
RETURNS pg_catalog.text
AS '$libdir/pg_mysql', 'convertTextHexToTextVarbit'
LANGUAGE C STRICT IMMUTABLE;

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

CREATE OR REPLACE FUNCTION mysql.bit_count(pg_catalog.bytea) 
RETURNS pg_catalog.int4
AS
$$
BEGIN
    return mysql.bit_count($1::pg_catalog.int8);
END
$$
VOLATILE STRICT LANGUAGE 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.log2(double precision)
RETURNS pg_catalog.numeric
AS
$$
BEGIN
    if ($1 != 0) then
        return pg_catalog.log(2, $1::pg_catalog.numeric);
    else
        return null;
    end if;
END
$$
IMMUTABLE STRICT LANGUAGE 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.log2(pg_catalog.numeric)
RETURNS pg_catalog.numeric
AS
$$
BEGIN
    if ($1 != 0) then
        return pg_catalog.log(2, $1);
    else
        return null;
    end if;
END
$$
IMMUTABLE STRICT LANGUAGE 'plpgsql';
