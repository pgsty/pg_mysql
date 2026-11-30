DROP FUNCTION IF EXISTS mysql.last_insert_id() cascade;
CREATE OR REPLACE FUNCTION mysql.last_insert_id()
RETURNS pg_catalog.int8
AS '$libdir/pg_mysql', 'mysLastInsertId'
LANGUAGE C STRICT VOLATILE;

DROP FUNCTION IF EXISTS mysql.amend_def_val_for_internal(pg_catalog.text) cascade;
CREATE OR REPLACE FUNCTION mysql.amend_def_val_for_internal(pg_catalog.text)
RETURNS pg_catalog.text
AS
$$
DECLARE
    ret pg_catalog.text;
    tmp pg_catalog.int4;
BEGIN
    tmp := 0;
    tmp := position('nextval' in $1);
    if 1 = tmp then
        ret = $1;
    else
        tmp := 0;
        tmp := position('::' in $1);
        if 0 < tmp then
            ret = substring($1 from 2 for (tmp - 3));
            if lower(ret) = 'null' then
                ret = null;
            end if;
        else
            ret = $1;
        end if;
    end if;
    return ret;
END
$$
strict language 'plpgsql';

DROP FUNCTION IF EXISTS mysql.get_column_key(pg_catalog.text, pg_catalog.text, pg_catalog.text) cascade;
CREATE OR REPLACE FUNCTION mysql.get_column_key(pg_catalog.text, pg_catalog.text, pg_catalog.text)
RETURNS pg_catalog.text
AS
$$
declare
    ret pg_catalog.text;
    schemaName pg_catalog.varchar(128);
    tableName pg_catalog.varchar(128);
    columnName pg_catalog.varchar(128);
    indexs RECORD;
    columnIndexNum pg_catalog.int4;
BEGIN
    schemaName := $1;
    tableName := $2;
    columnName := $3;

    ret := '';

    FOR indexs IN
        select cl.relname, ind.indrelid, ind.indkey, ind.indnatts,
                ind.indnkeyatts, ind.indisunique, ind.indisprimary
            from pg_catalog.pg_class cl, pg_catalog.pg_index ind
            where (cl.oid = ind.indexrelid) and
                    (ind.indrelid = (select oid
                                        from pg_catalog.pg_class
                                        where (relname = tableName) and
                                                (relnamespace = (select oid
                                                                    from pg_catalog.pg_namespace
                                                                    where nspname = schemaName))))
    LOOP
        select count(*)
            from pg_catalog.pg_attribute
            where attrelid = indexs.indrelid
              and attnum = any(indexs.indkey)
              and attname = columnName
            into columnIndexNum;
        if (1 <= columnIndexNum) then
            if (indexs.indisprimary = 1) then
                ret := 'PRI';
                exit;
            else
                if (indexs.indisunique = 1) then
                    if (1 = array_length(string_to_array(indexs.indkey::text, ' '), 1)) then
                        ret := 'UNI';
                        exit;
                    else
                        ret := 'MUL';
                    end if;
                else
                    ret := 'MUL';
                end if;
            end if;
        end if;
    END LOOP;

    return ret;
END;
$$
STABLE STRICT LANGUAGE plpgsql;

DROP FUNCTION IF EXISTS mysql.get_column_extra(pg_catalog.text) cascade;
CREATE OR REPLACE FUNCTION mysql.get_column_extra(pg_catalog.text)
RETURNS pg_catalog.text
AS
$$
declare
    ret pg_catalog.text;
BEGIN
    ret := '';

    if (($1 is not null) and (0 < position('nextval(' in $1))) then
        ret := "auto_increment";
    end if;

    return ret;
END;
$$
IMMUTABLE LANGUAGE plpgsql;

DROP FUNCTION IF EXISTS mysql.get_proc_def(funcName text,
                                           proallargtypes oid[],
                                           proargmodes "char"[],
                                           proargnames text[],
                                           prosrc text) cascade;
CREATE OR REPLACE FUNCTION mysql.get_proc_def(funcName text,
                                              proallargtypes oid[],
                                              proargmodes "char"[],
                                              proargnames text[],
                                              prosrc text)
RETURNS text
AS
$$
DECLARE
    ret text;
    allArgNum int;
    argIndex int;
BEGIN
    ret := 'CREATE PROCEDURE';

    ret := ret || ' ';
    ret := ret || funcName;

    ret := ret || '(';
    if (proallargtypes is not null) then
        allArgNum := array_length(proallargtypes, 1);
        argIndex := 1;
        LOOP
            if (1 < argIndex) then
                ret := ret || ',';
            end if;

            if (proargmodes[argIndex] = 'i') then
                ret := ret || ' IN';
            else
                ret := ret || ' OUT';
            end if;

            ret := ret || ' ';
            ret := ret || coalesce(proargnames[argIndex], '');

            ret := ret || ' ';
            ret := ret || proallargtypes[argIndex]::regType::text;

            argIndex := argIndex + 1;
            EXIT WHEN argIndex > allArgNum;
        END LOOP;
    end if;
    ret := ret || E')\n';

    ret := ret || prosrc;

    RETURN ret;
END
$$
IMMUTABLE LANGUAGE PLPGSQL;

DROP FUNCTION IF EXISTS mysql.to_days(pg_catalog.text);
CREATE OR REPLACE FUNCTION mysql.to_days(pg_catalog.text)
RETURNS integer
LANGUAGE sql
IMMUTABLE STRICT
AS
$function$
    SELECT ($1::date - '2000-01-01'::date) + 730485
$function$;

DROP FUNCTION IF EXISTS mysql.to_days(timestamp without time zone);
CREATE OR REPLACE FUNCTION mysql.to_days(timestamp without time zone)
RETURNS integer
LANGUAGE sql
IMMUTABLE STRICT
AS
$function$
    SELECT ($1::date - '2000-01-01'::date) + 730485
$function$;

CREATE OR REPLACE FUNCTION mysql.uuid_short()
RETURNS pg_catalog.text
AS '$libdir/pg_mysql', 'uuidShort'
LANGUAGE C VOLATILE;

CREATE OR REPLACE FUNCTION mysql.isnull(pg_catalog.int2)
returns pg_catalog.bool
AS
$$
BEGIN
    if ($1 is null) then
        return true;
    else
        return false;
    end if;
END;
$$
immutable language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.isnull(pg_catalog.bool)
returns pg_catalog.bool
AS
$$
BEGIN
    if ($1 is null) then
        return true;
    else
        return false;
    end if;
END;
$$
immutable language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.ifnull(pg_catalog.varchar, pg_catalog.int8)
RETURNS pg_catalog.varchar
AS
$$
BEGIN
    if $1 is not null then
        return $1;
    else
        return $2::pg_catalog.varchar;
    end if;
END;
$$
immutable language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.ifnull(pg_catalog.int8, pg_catalog.varchar)
RETURNS pg_catalog.varchar
AS
$$
BEGIN
    if $1 is not null then
        return $1::pg_catalog.varchar;
    else
        return $2;
    end if;
END;
$$
immutable language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.ifnull(pg_catalog.text, pg_catalog.int8)
RETURNS pg_catalog.text
AS
$$
BEGIN
    if $1 is not null then
        return $1;
    else
        return $2::pg_catalog.text;
    end if;
END;
$$
immutable language 'plpgsql';

