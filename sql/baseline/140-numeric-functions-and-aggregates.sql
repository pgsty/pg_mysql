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

CREATE OR REPLACE FUNCTION mysql.find_in_set(text, text)
RETURNS integer
AS
$$
DECLARE
    ret  integer;
BEGIN
    if $1 is not null and $2 is not null then
        ret = (select array_position(string_to_array($2, ','), $1));
        if ret is null then
            ret = 0;
        end if;
    else
        ret = null;
    end if;

    return ret;
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.find_in_set(bigint, text)
RETURNS integer
AS
$$
DECLARE
    ret  integer;
BEGIN
    if $1 is not null and $2 is not null then
        ret = (select array_position(string_to_array($2, ','), $1::text));
        if ret is null then
            ret = 0;
        end if;
    else
        ret = null;
    end if;

    return ret;
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.dummy_min_sfunc_for_bytea(bytea, bytea)
RETURNS bytea
LANGUAGE plpgsql
AS $$
BEGIN
    return $2;
END
$$;

CREATE OR REPLACE FUNCTION mysql.dummy_min_finalfunc_for_bytea(bytea)
RETURNS bytea
LANGUAGE plpgsql
AS $$
BEGIN
    RETURN $1;
END
$$;

CREATE AGGREGATE mysql.dummy_min_for_bytea(bytea) (
    SFUNC=mysql.dummy_min_sfunc_for_bytea,
    STYPE=bytea,
    FINALFUNC=mysql.dummy_min_finalfunc_for_bytea
);

CREATE OR REPLACE FUNCTION mysql.sum_text(numeric, text)
RETURNS numeric
AS
$$
DECLARE
    tmp numeric;
BEGIN
    tmp = mysql.convert_text_to_float8($2)::numeric;
    IF $1 IS NOT NULL THEN
        IF tmp IS NOT NULL THEN
            return ($1 + tmp);
        ELSE
            return $1;
        END IF;
    ELSE
        return tmp;
    END IF;
END
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.sum_text_final(numeric)
RETURNS numeric
AS
$$
BEGIN
    return $1;
END
$$
LANGUAGE plpgsql;

CREATE AGGREGATE mysql.sum(text) (
    SFUNC=mysql.sum_text,
    STYPE=numeric,
    FINALFUNC=mysql.sum_text_final
);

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

