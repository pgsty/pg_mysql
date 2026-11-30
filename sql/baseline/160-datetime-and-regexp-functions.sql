---------------------------------------------------------------------
-- 从语法文件中将timestamp转换为timestamp(0)
-- 这对函数参数和返回值没有影响，
-- 但是对declare有影响，所以decare中原来的timestamp后面要加上(6)，以保持在halo中的本意。
CREATE OR REPLACE FUNCTION mysql.now(in prec int)
RETURNS timestamp
AS
$$
DECLARE
    tmp timestamp(6);
    ret timestamp(6);
BEGIN
    tmp = (select pg_catalog.now());
    if prec = 0 then
        ret = tmp::timestamp(0);
    elsif prec = 1 then
        ret = tmp::timestamp(1);
    elsif prec = 2 then
        ret = tmp::timestamp(2);
    elsif prec = 3 then
        ret = tmp::timestamp(3);
    elsif prec = 4 then
        ret = tmp::timestamp(4);
    elsif prec = 5 then
        ret = tmp::timestamp(5);
    elsif prec = 6 then
        ret = tmp::timestamp(6);
    elsif prec < 0 then
        raise exception 'You have an error in your SQL syntax;';
    else
        raise exception 'Too-big precision % specified for ''now''. Maximum is 6.', prec;
    end if;

    return ret;
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.sysdate(in prec int)
RETURNS timestamp
AS
$$
DECLARE
    tmp timestamp(6);
    ret timestamp(6);
BEGIN
    tmp = (select pg_catalog.clock_timestamp());
    if prec = 0 then
        ret = tmp::timestamp(0);
    elsif prec = 1 then
        ret = tmp::timestamp(1);
    elsif prec = 2 then
        ret = tmp::timestamp(2);
    elsif prec = 3 then
        ret = tmp::timestamp(3);
    elsif prec = 4 then
        ret = tmp::timestamp(4);
    elsif prec = 5 then
        ret = tmp::timestamp(5);
    elsif prec = 6 then
        ret = tmp::timestamp(6);
    elsif prec < 0 then
        raise exception 'You have an error in your SQL syntax;';
    else
        raise exception 'Too-big precision % specified for ''sysdate''. Maximum is 6.', prec;
    end if;

    return ret;
END
$$
language 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.unix_timestamp(text)
RETURNS decimal
AS
$$
DECLARE
    fin_str text;
    rt decimal;
BEGIN
    fin_str := mysql._convert_date_format_to_halo($1::text);
    rt := extract(epoch from fin_str::timestamp(6))-28800;

    RETURN rt;
END
$$
VOLATILE LANGUAGE 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.from_unixtime(float)
RETURNS timestamp AS $$
  SELECT pg_catalog.to_timestamp($1)::timestamp(6)
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.date_add(text, pg_catalog.interval)
RETURNS timestamp
AS
$$
    select mysql._convert_date_format_to_halo($1)::timestamp(6) + $2
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.date_sub(text, pg_catalog.interval)
RETURNS timestamp AS $$
  SELECT mysql._convert_date_format_to_halo($1)::timestamp(6) - $2
$$ IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.adddate(text, pg_catalog.interval)
RETURNS timestamp
AS
$$
    SELECT mysql._convert_date_format_to_halo($1)::timestamp(6) + $2
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.subdate(text, pg_catalog.interval)
RETURNS timestamp
AS
$$
    SELECT mysql._convert_date_format_to_halo($1)::timestamp(6) - $2
$$
IMMUTABLE STRICT LANGUAGE SQL;

CREATE OR REPLACE FUNCTION mysql.uuid()
RETURNS text
AS
$$
BEGIN
    return uuid_generate_v4();
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE VIEW mysql.dual AS SELECT 'X'::varchar AS dummy;
REVOKE ALL ON mysql.dual FROM PUBLIC;
GRANT SELECT, REFERENCES ON mysql.dual TO PUBLIC;

CREATE OR REPLACE FUNCTION mysql.binary_regular_expr(bigint, text)
returns pg_catalog.bool
AS
$$
    select $1::text ~ $2;
$$
immutable strict language sql;
DROP OPERATOR IF EXISTS mysql.~(integer, text);
CREATE OPERATOR mysql.~ (
    FUNCTION = mysql.binary_regular_expr,
    LEFTARG = bigint,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.regular_expr(bigint, text)
returns pg_catalog.bool
AS
$$
    select $1::text ~* $2;
$$
immutable strict language sql;
DROP OPERATOR IF EXISTS mysql.~*(bigint, text);
CREATE OPERATOR mysql.~* (
    FUNCTION = mysql.regular_expr,
    LEFTARG = bigint,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.binary_regular_expr_not(bigint, text)
returns pg_catalog.bool
AS
$$
    select $1::text !~ $2;
$$
immutable strict language sql;
DROP OPERATOR IF EXISTS mysql.!~(bigint, text);
CREATE OPERATOR mysql.!~ (
    FUNCTION = mysql.binary_regular_expr_not,
    LEFTARG = bigint,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.regular_expr_not(bigint, text)
returns pg_catalog.bool
AS
$$
    select $1::text !~* $2;
$$
immutable strict language sql;
DROP OPERATOR IF EXISTS mysql.!~*(bigint, text);
CREATE OPERATOR mysql.!~* (
    FUNCTION = mysql.regular_expr_not,
    LEFTARG = bigint,
    RIGHTARG = text
);

create or replace function mysql."extract"(text, timestamp)
returns numeric
language c
IMMUTABLE PARALLEL SAFE STRICT
AS '$libdir/pg_mysql', $function$mys_extract_timestamp$function$;

create or replace function mysql."extract"(text, time)
returns numeric
language c
IMMUTABLE PARALLEL SAFE STRICT
AS '$libdir/pg_mysql', $function$mys_extract_time$function$;

-- 处理字符串格式的datetime (字符串中为一连串数字，且不包含微妙)
CREATE OR REPLACE FUNCTION mysql._process_for_string_number_datetime(text)
returns text
as
$$
DECLARE
    ori_str text := $1;
    ori_len int := char_length($1);
    fin_str text;
begin
    if ori_len < 6 then
        fin_str = NULL;
    elsif ori_len = 8 or ori_len = 6 then
        fin_str := concat(ori_str, ' 000000');
    elsif ori_len >= 14 then
        fin_str := concat(substring(ori_str, 1, 8), ' ', substring(ori_str, 9, 6));
    elsif ori_len = 7 then
        fin_str := concat(substring(ori_str, 1, 6), ' 0', substring(ori_str, 7, 1), '0000');
    elsif ori_len = 9 then
        fin_str := concat(substring(ori_str, 1, 6), ' ', substring(ori_str, 7, 2), '0', substring(ori_str, 9, 1), '00');
    elsif ori_len = 10 then
        fin_str := concat(substring(ori_str, 1, 6), ' ', substring(ori_str, 7, 4), '00');
    elsif ori_len = 11 then
        fin_str := concat(substring(ori_str, 1, 6), ' ', substring(ori_str, 7, 4), '0', substring(ori_str, 11, 1));
    elsif ori_len = 12 or ori_len = 13 then
        fin_str := concat(substring(ori_str, 1, 6), ' ', substring(ori_str, 7, 6));
    end if;

    return fin_str;
end
$$
VOLATILE STRICT
LANGUAGE 'plpgsql';

-- 传入的参数应该是用引号引用的全数字格式的date或datetime('20221010134520.123456', ...)
CREATE OR REPLACE FUNCTION mysql._convert_format_to_halo_for_string_number_datetime(text)
RETURNS text
AS
$$
DECLARE
    ori_str text := $1;
    ori_len int;
    ori_len_before_point int;
    fin_str text;
    fin_len int;
    single_point_index int;
BEGIN
    ori_len := char_length(ori_str);
    single_point_index := position('.' in ori_str);

    if single_point_index = 0 then
        fin_str = mysql._process_for_string_number_datetime(ori_str);
    else
        -- TODO:
        -- '240111110101091.132'  ->  '2401-11-11 01:01:09.000000'
        -- '24011111010109.1.132' ->  '2401-11-11 01:01:09.100000'
        -- '24011111.010109.1132' ->  '2401-11-11 01:01:09.113200'
        ori_len_before_point := single_point_index - 1;
        fin_str := mysql._process_for_string_number_datetime(substring(ori_str, 1, ori_len_before_point));
        if fin_str is not NULL then
            if single_point_index != ori_len then
                -- '20221010134520.123456', '.'的后面还跟有微妙
                fin_str := concat(fin_str, substring(ori_str, single_point_index));
            end if;
        end if;
    end if;

    RETURN fin_str;
END
$$
VOLATILE LANGUAGE 'plpgsql';

-- 传入的参数应该是用引号引用的date或datetime格式('2022-10-10 13:45:20.123456', ...)
CREATE OR REPLACE FUNCTION mysql._convert_format_to_halo_for_string_string_datetime(text)
RETURNS text
AS
$$
DECLARE
    ori_str text := $1;
    ori_len int;
    fin_str text;
    single_point_index int;
BEGIN
    ori_len := char_length(ori_str);
    single_point_index := position('.' in ori_str);

    if single_point_index = ori_len then
        fin_str := substring(ori_str, 1, single_point_index - 1);
    else
        fin_str := ori_str;
    end if;

    RETURN fin_str;
END
$$
VOLATILE LANGUAGE 'plpgsql';

-- 传入的参数应该是引号引用的date或datetime格式，也有可能是引号引用的全数字('2022-10-10 13:45:20.123456', '20221010134520.123456', ...)
CREATE OR REPLACE FUNCTION mysql._convert_format_to_halo_for_string_datetime(text)
RETURNS text
AS
$$
DECLARE
    ori_str text := $1;
    ori_len int;
    fin_str text;
BEGIN
    ori_len := char_length(ori_str);

    if position('-' in ori_str) = 0 and position('/' in ori_str) = 0 and position(':' in ori_str) = 0 and position('..' in ori_str) = 0 then
        fin_str := mysql._convert_format_to_halo_for_string_number_datetime(ori_str);
    else
        fin_str := mysql._convert_format_to_halo_for_string_string_datetime(ori_str);
    end if;

    RETURN fin_str;
END
$$
VOLATILE STRICT
LANGUAGE 'plpgsql';

CREATE OR REPLACE FUNCTION mysql._date_padding(text)
RETURNS text
AS
$$
DECLARE
    ori_str text := $1;
    ori_len int := char_length($1);
    rt_str text;
BEGIN
    if ori_len = 3 then
        rt_str := concat('000', ori_str);
    elsif ori_len = 4 then
        rt_str := concat('00', ori_str);
    elsif ori_len = 5 then
        rt_str := concat('0', ori_str);
    elsif ori_len = 7 then
        if substring(ori_str, 1, 1) = '0' then
            rt_str := substring(ori_str, 2);
        else
            rt_str := ori_str;
        end if;
    elsif ori_len = 6 or ori_len = 8 then
        rt_str := ori_str;
    else
        rt_str := NULL;
    end if;

    return rt_str;
END
$$
VOLATILE STRICT
LANGUAGE 'plpgsql';

-- 处理输入为数字且不包含微妙的datetime (用户输入的数据未使用引号引用)
CREATE OR REPLACE FUNCTION mysql._process_for_number_datetime(text)
returns text
as
$$
DECLARE
    ori_str text := $1;
    ori_len int := char_length($1);
    fin_str text;
    tm_date text;
    tm_time text;
begin
    if ori_len <= 8 then
        -- 不存在time
        fin_str := mysql._date_padding(ori_str);
    else
        -- 存在time
        tm_date := mysql._date_padding(substring(ori_str, 1, ori_len - 6));
        if tm_date is not null then
            tm_time := substring(ori_str, ori_len - 6 + 1);
            fin_str := concat(tm_date, tm_time);
        else
            fin_str := NULL;
        end if;
    end if;

    return fin_str;
end
$$
VOLATILE STRICT
LANGUAGE 'plpgsql';

-- 传入的参数应该是全数字转换成的text('20221010134520.123456', ...)
CREATE OR REPLACE FUNCTION mysql._convert_format_to_halo_for_number_datetime(text)
RETURNS text
AS
$$
DECLARE
    ori_str text := $1;
    ori_len int;
    ori_len_before_point int;
    fin_str text;
    fin_len int;
    single_point_index int;
BEGIN
    ori_len := char_length(ori_str);
    single_point_index := position('.' in ori_str);

    if single_point_index = 0 then
        fin_str := mysql._process_for_number_datetime(ori_str);
    else
        ori_len_before_point := single_point_index - 1;
        fin_str := mysql._process_for_number_datetime(substring(ori_str, 1, ori_len_before_point));
        fin_len := char_length(fin_str);

        if fin_str is not null and (fin_len = 12 or fin_len = 14) then
            if single_point_index != ori_len then
                -- 补上微妙
                fin_str := concat(fin_str, substring(ori_str, single_point_index));
            end if;
        end if;
    end if;

    RETURN fin_str;
END
$$
VOLATILE STRICT
LANGUAGE 'plpgsql';

CREATE OR REPLACE FUNCTION mysql.numeric_timestamp(numeric)
RETURNS timestamp
AS
$$
DECLARE
    ori_str text := $1::text;
    ori_len int;
    ori_len_before_point int;
    fin_str text;
    fin_len int;
    single_point_index int;
BEGIN
    ori_len := char_length(ori_str);
    single_point_index := position('.' in ori_str);

    if single_point_index = 0 then
        fin_str := mysql._process_for_number_datetime(ori_str);
    else
        ori_len_before_point := single_point_index - 1;
        fin_str := mysql._process_for_number_datetime(substring(ori_str, 1, ori_len_before_point));
        fin_len := char_length(fin_str);

        if fin_str is not null and (fin_len = 12 or fin_len = 14) then
            if single_point_index != ori_len then
                -- 补上微妙
                fin_str := concat(fin_str, substring(ori_str, single_point_index));
            end if;
        end if;
    end if;

    RETURN fin_str;
END
$$
VOLATILE STRICT
LANGUAGE 'plpgsql';

----CREATE OR REPLACE FUNCTION mysql.booleaneqbigint(pg_catalog.bool, bigint)
----RETURNS pg_catalog.bool
----AS
----$$
----BEGIN
----    if ($1 is null) or ($2 is null) then
----        return null;
----    end if;
----
----    if $1 then
----        if $2 = 1 then
----            return true;
----        else
----            return false;
----        end if;
----    else
----        if $2 = 0 then
----            return true;
----        else
----            return false;
----        end if;
----    end if;
----END
----$$
----language 'plpgsql';

