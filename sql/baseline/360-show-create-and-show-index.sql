DROP FUNCTION IF EXISTS mysql.show_create_table(pg_catalog.text, pg_catalog.text) cascade;
CREATE OR REPLACE FUNCTION mysql.show_create_table(pg_catalog.text, pg_catalog.text)
RETURNS pg_catalog.text
LANGUAGE plpgsql STABLE
AS $function$
DECLARE
    schema_name text := coalesce($1, mysql.database());
    rel record;
    ddl text;
BEGIN
    IF $2 IS NULL THEN
        RAISE EXCEPTION 'invalid table name';
    END IF;
    CASE pg_catalog.lower(schema_name)
        WHEN 'information_schema' THEN schema_name := 'mys_informa_schema';
        WHEN 'sys' THEN schema_name := 'mys_sys';
        ELSE NULL;
    END CASE;

    SELECT c.oid, c.relnamespace, n.nspname, c.relkind, c.relpersistence, a.amname
      INTO rel
      FROM pg_catalog.pg_class c
      JOIN pg_catalog.pg_namespace n ON n.oid = c.relnamespace
      LEFT JOIN pg_catalog.pg_am a ON a.oid = c.relam
     WHERE c.relname = $2
       AND (n.nspname = schema_name OR
            ($1 IS NULL AND n.oid = pg_catalog.pg_my_temp_schema()
                        AND pg_catalog.pg_table_is_visible(c.oid)))
     ORDER BY (n.oid = pg_catalog.pg_my_temp_schema()) DESC
     LIMIT 1;
    IF NOT FOUND THEN
        IF schema_name IS NULL THEN
            RAISE EXCEPTION USING ERRCODE = 'M1046', MESSAGE = 'No database selected';
        END IF;
        RAISE EXCEPTION 'Table ''%.%'' doesn''t exist', schema_name, $2;
    END IF;
    IF rel.relkind = 'v' THEN
        RETURN mysql.show_create_view_impl(rel.nspname, $2);
    END IF;

    ddl := mysql.show_create_table_impl(rel.relnamespace, rel.oid, rel.nspname, $2);
    IF rel.relpersistence = 't' THEN
        ddl := pg_catalog.regexp_replace(ddl, '^CREATE TABLE ', 'CREATE TEMPORARY TABLE ');
    END IF;
    CASE rel.amname
        WHEN 'tde_heap' THEN RETURN pg_catalog.concat(ddl, ' ENCRYPTION=''Y''');
        WHEN 'heap'     THEN RETURN pg_catalog.concat(ddl, ' ENCRYPTION=''N''');
        ELSE RETURN ddl;
    END CASE;
END;
$function$;

DROP FUNCTION IF EXISTS mysql.show_create_view(pg_catalog.text, pg_catalog.text) cascade;
CREATE OR REPLACE FUNCTION mysql.show_create_view(pg_catalog.text, pg_catalog.text)
RETURNS pg_catalog.text
AS
$$
declare
    schName pg_catalog.text;
    tabName pg_catalog.text;
    schOid pg_catalog.Oid;
    isTableOrView pg_catalog.int4;
    records RECORD;
BEGIN
    if ($1 is not null) then
        schName := $1;
    else
        schName := mysql.database();
        if (schName is null) then
            raise exception using errcode = 'M1046', message = 'No database selected';
        end if;
    end if;
    if (pg_catalog.lower(schName) = 'information_schema') then
        schName := 'mys_informa_schema';
    elsif (pg_catalog.lower(schName) = 'sys') then
        schName := 'mys_sys';
    end if;
    if ($2 is not null) then
        tabName := $2;
    else
        raise EXCEPTION 'invalid table name';
    end if;

    schOid := 0;
    isTableOrView := 0;

    FOR records IN
        select oid from pg_namespace where nspname = schName
    LOOP
        schOid := records.oid;
    END LOOP;
    if (schOid = 0) then
        raise EXCEPTION 'Table ''%.%'' doesn''t exist', schName, tabName;
    end if;

    FOR records IN
        select viewname from pg_catalog.pg_views where (schemaname = schName) and (viewname = tabName)
    LOOP
        isTableOrView := 2;
    END LOOP;

    if (isTableOrView = 0) then
        FOR records IN
            select oid from pg_class where (relname = tabName) and (relnamespace = schOid)
        LOOP
            isTableOrView := 1;
        END LOOP;
    end if;

    if (isTableOrView = 1) then
        raise EXCEPTION '''%.%'' is not VIEW', schName, tabName;
    elsif (isTableOrView = 2) then
        return mysql.show_create_view_impl(schName, tabName);
    else
        raise EXCEPTION 'Table ''%.%'' doesn''t exist', schName, tabName;
    end if;
END;
$$
STABLE LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.show_table_indexs(pg_catalog.text, pg_catalog.text)
RETURNS setof RECORD
AS
$$
DECLARE
    schName pg_catalog.text;
    tabName pg_catalog.text;
    schOid pg_catalog.Oid;
    tabOid pg_catalog.Oid;
    keys pg_catalog.int4[];
    element pg_catalog.int4;
    records RECORD;
    subRecords RECORD;
BEGIN
    if ($1 is not null) then
        schName := $1;
    else
        schName := mysql.database();
        if (schName is null) then
            raise exception using errcode = 'M1046', message = 'No database selected';
        end if;
    end if;
    if (pg_catalog.lower(schName) = 'information_schema') then
        schName := 'mys_informa_schema';
    elsif (pg_catalog.lower(schName) = 'sys') then
        schName := 'mys_sys';
    end if;
    if ($2 is not null) then
        tabName := $2;
    else
        raise EXCEPTION 'invalid table name';
    end if;

    schOid := 0;
    tabOid := 0;

    FOR records IN
        select oid from pg_namespace where nspname = schName
    LOOP
        schOid := records.oid;
    END LOOP;
    if (schOid = 0) then
        raise EXCEPTION 'Table ''%.%'' doesn''t exist', schName, tabName;
    end if;

    FOR records IN
        select oid from pg_class where (16384 <= oid) and (relname = tabName) and (relnamespace = schOid)
    LOOP
        tabOid := records.oid;
    END LOOP;
    if (tabOid = 0) then
        raise EXCEPTION 'Table ''%.%'' doesn''t exist', schName, tabName;
    end if;

    FOR records IN
        select ind.indexrelid, ind.indkey, ind.indisunique FROM pg_catalog.pg_index ind WHERE ind.indrelid = tabOid
    LOOP
            FOR subRecords IN
                select
                    (select cl.relname from pg_class cl where (cl.oid = tabOid))::varchar(256) as table_name,
                    (case when records.indisunique = 1 then 0 else 1 end)::int as Non_unique,
                    mysql.index_key_name(records.indexrelid)::varchar(256) as key_name,
                    k.seq::int as Seq_in_index,
                    att.attname::varchar(256) as Column_name,
                    'A'::varchar(256) as Collation,
                    0::int as Cardinality,
                    k.sub_part::int as Sub_part,
                    NULL::varchar(256) as Packed,
                    (case when att.attnotnull then '' else 'YES' end)::varchar(8) as _null,
                    pg_catalog.upper((select case when am.amname='mysql_prefix' then 'btree' else am.amname end from pg_am am where am.oid = (select cl.relam from pg_class cl where cl.oid = records.indexrelid)))::varchar(256) as Index_type,
                    ''::varchar(512) as _comment,
                    ''::varchar(512) as Index_comment
                from mysql.index_key_parts(records.indexrelid) k
                    join pg_catalog.pg_attribute att on att.attrelid = tabOid and att.attname = k.column_name
                order by k.seq
            LOOP
                return next subRecords;
            END LOOP;
    END LOOP;

    --XFOR records IN
    --X    select con.conrelid, con.conname, con.conkey FROM pg_catalog.pg_constraint con WHERE con.conrelid = tabOid and con.contype = 'f'
    --XLOOP
    --X    FOREACH element IN ARRAY records.conkey LOOP
    --X        FOR subRecords IN
    --X            select
    --X                (select cl.relname from pg_class cl where (cl.oid = records.conrelid))::varchar(256) as table_name,
    --X                1::int as Non_unique,
    --X                records.conname::varchar(256) as key_name,
    --X                1::int as Seq_in_index,
    --X                (select att.attname from pg_attribute att where (att.attnum = records.conkey[1]) and (att.attrelid = tabOid))::varchar(256) as Column_name,
    --X                'A'::varchar(256) as Collation,
    --X                0::int as Cardinality,
    --X                NULL::int as Sub_part,
    --X                NULL::varchar(256) as Packed,
    --X                ''::varchar(8) as _null,
    --X                'BTREE'::varchar(256) as Index_type,
    --X                ''::varchar(512) as _comment,
    --X                ''::varchar(512) as Index_comment
    --X            from pg_catalog.pg_attribute att
    --X            where att.attrelid = tabOid and att.attnum = element
    --X        LOOP
    --X            return next subRecords;
    --X        END LOOP;
    --X    END LOOP;
    --XEND LOOP;

    return;
END;
$$
STABLE LANGUAGE plpgsql;

DROP FUNCTION IF EXISTS mysql.show_create_table_impl(pg_catalog.Oid, pg_catalog.Oid,
                                                        pg_catalog.text, pg_catalog.text) cascade;
CREATE OR REPLACE FUNCTION mysql.show_create_table_impl(pg_catalog.Oid, pg_catalog.Oid,
                                                        pg_catalog.text, pg_catalog.text)
RETURNS pg_catalog.text
AS
$$
DECLARE
    ret pg_catalog.text;
    schOid pg_catalog.Oid;
    tabOid pg_catalog.Oid;
    schName pg_catalog.text;
    tabName pg_catalog.text;
    columnIndex pg_catalog.int4;
    autoInc pg_catalog.int8;
    tmp pg_catalog.int4;
    tableComment pg_catalog.text;
    columnNames pg_catalog.text;
    columnNums pg_catalog.text;
    records RECORD;
BEGIN
    schOid := $1;
    tabOid := $2;
    schName := $3;
    tabName := $4;
    columnIndex := 0;

    ret := pg_catalog.concat('CREATE TABLE `', replace(tabName, '`', '``'), '` (');

    FOR records IN
        select att.attidentity as identity, mysql.column_extra(att.attrelid, att.attnum) COLLATE pg_catalog."C" as extra, att.attname as column_name,
                mysql.column_default(att.attrelid, att.attnum) as column_default,
                mysql.column_generation(att.attrelid, att.attnum) as generation,
                (case when att.attnotnull then 'NO' else 'YES' end) as is_nullable,
                (select
                    case
                        when ty.typname='tinyint' then 'tinyint'
                        when ty.typname='tinyint signed' then 'tinyint signed'
                        when ty.typname='tinyint unsigned' then 'tinyint unsigned'
                        when ty.typname='smallint' then 'smallint'
                        when ty.typname='smallint signed' then 'smallint signed'
                        when ty.typname='smallint unsigned' then 'smallint unsigned'
                        when ty.typname='mediumint' then 'mediumint'
                        when ty.typname='mediumint signed' then 'mediumint signed'
                        when ty.typname='mediumint unsigned' then 'mediumint unsigned'
                        when ty.typname='int4' then 'int(11)'
                        when ty.typname='int signed' then 'int signed'
                        when ty.typname='int unsigned' then 'int unsigned'
                        when ty.typname='int8' then 'bigint'
                        when ty.typname='bigint signed' then 'bigint signed'
                        when ty.typname='bigint unsigned' then 'bigint unsigned'
                        when ty.typname='varchar' then pg_catalog.concat('varchar', pg_catalog.replace(format_type(att.atttypid, att.atttypmod), 'character varying', ''))
                        when ty.typname='bpchar' then pg_catalog.concat('char', pg_catalog.replace(format_type(att.atttypid, att.atttypmod), 'character', ''))
                        when ty.typname='text' then 'text'
                        when ty.typname='date' then 'date'
                        when ty.typname='time' then 'time'
                        when ty.typname='datetime' then 'datetime(6)'
                        when ty.typname='timestamp' then (pg_catalog.concat('timestamp(', att.atttypmod, ')'))
                        when ty.typname='bit' then (pg_catalog.concat('bit(', att.atttypmod, ')'))
                        when ty.typname='varbit' and att.atttypmod != -1 then (pg_catalog.concat('bit(', att.atttypmod, ')'))
                        when ty.typname='varbit' and att.atttypmod = -1 then 'bit(1)'
                        when ty.typname='binary_n' then pg_catalog.concat('binary(', att.atttypmod, ')')
            when ty.typname='binary' then 'binary'
                        when ty.typname='varbinary_n' then pg_catalog.concat('varbinary(', att.atttypmod, ')')
            when ty.typname='varbinary' then 'varbinary'
                        when ty.typname='tinyblob' then 'tinyblob'
                        when ty.typname='blob' then 'blob'
                        when ty.typname='mediumblob' then 'mediumblob'
                        when ty.typname='longblob' then 'longblob'
                        when ty.typname='float8' then 'double'
            when mysql.left(ty.typname, 5)='float' then 'float'
                        when ty.typname='double' then 'double'
                        when ty.typname='decimal' then 'decimal'
                        when ty.oid='pg_catalog.numeric'::pg_catalog.regtype then mysql.decimal_column_type(att.atttypmod)
                        when ty.typname='real' then 'double'
                        when ty.typname='year_' then 'year'
                        else ty.typname
                    end
                    from pg_catalog.pg_type ty
                    where coalesce(mysql.column_domain(att.attrelid, att.attnum), att.atttypid) = ty.oid)::varchar(64) as column_type,
                col_description(att.attrelid, att.attnum) as column_comment,
                att.attnum::int4 as attnum,
                (select coll.collname from pg_collation coll where coll.oid = att.attcollation)::varchar(128) as column_collation
            from pg_catalog.pg_attribute att
            WHERE att.attrelid = tabOid and 0 < att.attnum and att.attisdropped = false
    LOOP
        if (0 < records.attnum) then
            if (0 < columnIndex) then
                ret := pg_catalog.concat(ret, E',\n  ');
            else
                ret := pg_catalog.concat(ret, E'\n  ');
            end if;

            ret := pg_catalog.concat(ret, '`');
            ret := pg_catalog.concat(ret, replace(records.column_name, '`', '``'));
            ret := pg_catalog.concat(ret, '`');
            ret := pg_catalog.concat(ret, ' ', records.column_type);
            if (records.generation is not null) then
                ret := pg_catalog.concat(ret, ' GENERATED ALWAYS AS (', records.generation, ') ',
                    pg_catalog.split_part(records.extra, ' ', 1));
            end if;
            if (records.is_nullable = 'NO') then
                ret := pg_catalog.concat(ret, ' NOT NULL');
            end if;
            if (records.identity != '') then
                ret := pg_catalog.concat(ret, ' AUTO_INCREMENT');
                BEGIN
                    if (pg_catalog.pg_get_serial_sequence(format('%I.%I', schName, tabName), records.column_name) is not null) then
                        execute format('select last_value + case when is_called then 1 else 0 end from %s',
                            pg_catalog.pg_get_serial_sequence(format('%I.%I', schName, tabName), records.column_name)) into autoInc;
                    end if;
                EXCEPTION WHEN insufficient_privilege THEN
                    autoInc := NULL;
                END;
            elsif (records.column_default is not null) then
                if (0 < position('nextval(' in records.column_default)) then
                    ret := pg_catalog.concat(ret, ' AUTO_INCREMENT');
                    execute format('select max(%I) from %I.%I', records.column_name, schName, tabName)
                    into autoInc;
                else
                    tmp := position('::character varying' in records.column_default);
                    if (0 < tmp) then
                        ret := pg_catalog.concat(ret, ' DEFAULT ', substring(records.column_default from 1 for (tmp - 1)));
                    else
                        ret := pg_catalog.concat(ret, ' DEFAULT ', records.column_default);
                    end if;
                end if;
            else
                if (records.is_nullable != 'NO' and records.generation is null) then
                    ret := pg_catalog.concat(ret, ' DEFAULT NULL');
                end if;
            end if;

            if (position('on update' in records.extra) > 0) then
                ret := pg_catalog.concat(ret, ' ', substring(records.extra from position('on update' in records.extra)));
            end if;
            if (records.column_collation is not null) then
                ret := pg_catalog.concat(ret, ' COLLATE ', records.column_collation);
            end if;

            if (records.column_comment is not null) then
                ret := pg_catalog.concat(ret, ' COMMENT ''', replace(records.column_comment, '''', ''''''), '''');
            end if;

            columnIndex := columnIndex + 1;
        end if;
    END LOOP;

    FOR records IN
        --select cl.relname, ind.indrelid, ind.indkey, ind.indnatts, ind.indnkeyatts, ind.indisunique, ind.indisprimary
        --    from pg_class cl,
        --        (select * from pg_index where indrelid = tabOid) ind
        --    where cl.oid = ind.indexrelid
        select ind.indexrelid, ind.indrelid, ind.indkey, ind.indnatts, ind.indnkeyatts, ind.indisunique, ind.indisprimary, mysql.index_key_name(ind.indexrelid) as indname
            from pg_index ind where ind.indrelid = tabOid
        --select ind.indrelid, ind.indkey, ind.indnatts, ind.indnkeyatts, ind.indisunique, ind.indisprimary, cl.relname
        --    from pg_index ind join pg_class cl on ind.indrelid = cl.oid
        --    where ind.indrelid = tabOid and cl.oid = tabOid
    LOOP
        select pg_catalog.string_agg(pg_catalog.concat('`', replace(k.column_name, '`', '``'), '`',
                case when k.sub_part is not null then pg_catalog.concat('(', k.sub_part, ')') end), ',' order by k.seq)
            from mysql.index_key_parts(records.indexrelid) k into columnNames;
        continue when columnNames is null;
        ret := pg_catalog.concat(ret, E',\n  ');
        --execute format('select GROUP_CONCAT(attname separator \'`,`\')
        --                    from pg_attribute
        --                    where attrelid = %s and attnum in (%s)',
        --               records.indrelid, columnNums)
        if (records.indisprimary = 1) then
            ret := pg_catalog.concat(ret, 'PRIMARY KEY (', columnNames, ')');
        elsif (records.indisunique = 1) then
            ret := pg_catalog.concat(ret, 'UNIQUE KEY `', replace(records.indname, '`', '``'), '` (', columnNames, ')');
        else
            ret := pg_catalog.concat(ret, 'KEY `', replace(records.indname, '`', '``'), '` (', columnNames, ')');
        end if;
    END LOOP;

    FOR records IN
        select
            cons.conname,
            --(select group_concat(att.attname separator ',') from pg_attribute att where (0 < array_position(cons.conkey, att.attnum)) and (att.attrelid = tabOId)) as column_name,
            (select pg_catalog.string_agg(replace(att.attname, '`', '``'), '`,`' order by k.ord) from pg_catalog.unnest(cons.conkey) with ordinality k(num,ord) join pg_catalog.pg_attribute att on att.attnum=k.num and att.attrelid=tabOId) as column_name,
            (select pg_catalog.concat(replace(n.nspname, '`', '``'), '`.`', replace(cl.relname, '`', '``')) from pg_catalog.pg_class cl join pg_catalog.pg_namespace n on n.oid=cl.relnamespace where cl.oid=cons.confrelid) as ref_table_name,
            --(select group_concat(att.attname separator ',') from pg_attribute att where (0 < array_position(cons.confkey, att.attnum)) and (att.attrelid = cons.confrelid)) as ref_column_name,
            (select pg_catalog.string_agg(replace(att.attname, '`', '``'), '`,`' order by k.ord) from pg_catalog.unnest(cons.confkey) with ordinality k(num,ord) join pg_catalog.pg_attribute att on att.attnum=k.num and att.attrelid=cons.confrelid) as ref_column_name,
            cons.confdeltype,
            cons.confupdtype
        from pg_constraint cons
        where (cons.contype = 'f') and (cons.conrelid = tabOid)
    LOOP
        ret := pg_catalog.concat(ret, E',\n  ');
        ret := pg_catalog.concat(ret, 'CONSTRAINT `');
        ret := pg_catalog.concat(ret, replace(records.conname, '`', '``'));
        ret := pg_catalog.concat(ret, '` FOREIGN KEY (`');
        ret := pg_catalog.concat(ret, records.column_name);
        ret := pg_catalog.concat(ret, '`) REFERENCES `');
        ret := pg_catalog.concat(ret, records.ref_table_name);
        ret := pg_catalog.concat(ret, '` (`');
        ret := pg_catalog.concat(ret, records.ref_column_name);
        ret := pg_catalog.concat(ret, '`) ON DELETE ');
        if (records.confdeltype = 'a') then
            ret := pg_catalog.concat(ret, 'RESTRICT ');
        elsif (records.confdeltype = 'c') then
            ret := pg_catalog.concat(ret, 'CASCADE ');
        elsif (records.confdeltype = 'd') then
            ret := pg_catalog.concat(ret, 'SET DEFAULT ');
        elsif (records.confdeltype = 'n') then
            ret := pg_catalog.concat(ret, 'SET NULL ');
        else
            ret := pg_catalog.concat(ret, 'RESTRICT ');
        end if;
        ret := pg_catalog.concat(ret, ' ON UPDATE ');
        if (records.confupdtype = 'a') then
            ret := pg_catalog.concat(ret, 'RESTRICT ');
        elsif (records.confupdtype = 'c') then
            ret := pg_catalog.concat(ret, 'CASCADE ');
        elsif (records.confupdtype = 'd') then
            ret := pg_catalog.concat(ret, 'SET DEFAULT ');
        elsif (records.confupdtype = 'n') then
            ret := pg_catalog.concat(ret, 'SET NULL ');
        else
            ret := pg_catalog.concat(ret, 'RESTRICT ');
        end if;
    END LOOP;

    FOR records IN SELECT d AS definition FROM mysql.pending_fk_definitions(tabOid) d LOOP
        ret := pg_catalog.concat(ret, E',\n  ', records.definition);
    END LOOP;

    FOR records IN
        select cons.conname, (select pg_get_constraintdef(cons.oid)) as consrc
        from pg_constraint cons
        where (cons.contype = 'c') and (cons.conrelid = tabOid) and cons.conname not like 'pg_mysql_domain_%'
    LOOP
        ret := pg_catalog.concat(ret, E',\n  ');
        ret := pg_catalog.concat(ret, 'CONSTRAINT ');
        ret := pg_catalog.concat(ret, replace(records.conname, '`', '``'));
        ret := pg_catalog.concat(ret, ' ');
        ret := pg_catalog.concat(ret, records.consrc);
    END LOOP;

    if (0 < autoInc) then
        -- identity metadata already supplies the next value
        ret := pg_catalog.concat(ret, E'\n) ENGINE=InnoDB AUTO_INCREMENT=', autoInc::text, ' DEFAULT CHARSET=utf8mb4');
    else
        ret := pg_catalog.concat(ret, E'\n) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4');
    end if;

    ret := pg_catalog.concat(ret, ' COLLATE=', coalesce((select case label when 'case_insensitive' then 'utf8mb4_general_ci' when 'case_sensitive' then 'utf8mb4_bin' else label end from pg_catalog.pg_seclabel
        where classoid = 'pg_class'::regclass and objoid = tabOid and objsubid = 0 and provider = 'pg_mysql'), 'utf8mb4_general_ci'));
    select coalesce(ds.description, '')
      into tableComment
      from pg_catalog.pg_description ds
     where ds.objoid = tabOid
       and ds.classoid = 'pg_catalog.pg_class'::pg_catalog.regclass
       and ds.objsubid = 0;
    tableComment := coalesce(tableComment, '');
    if (tableComment != '') then
        ret := pg_catalog.concat(ret, ' COMMENT ''', replace(tableComment, '''', ''''''), '''');
    end if;

    return ret;
END;
$$
STABLE LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION mysql.show_table_indexs_for_8(pg_catalog.text, pg_catalog.text)
RETURNS setof RECORD
AS
$$
DECLARE
    schName pg_catalog.text;
    tabName pg_catalog.text;
    schOid pg_catalog.Oid;
    tabOid pg_catalog.Oid;
    keys pg_catalog.int4[];
    element pg_catalog.int4;
    records RECORD;
    subRecords RECORD;
BEGIN
    if ($1 is not null) then
        schName := $1;
    else
        schName := mysql.database();
        if (schName is null) then
            raise exception using errcode = 'M1046', message = 'No database selected';
        end if;
    end if;
    if (pg_catalog.lower(schName) = 'information_schema') then
        schName := 'mys_informa_schema';
    elsif (pg_catalog.lower(schName) = 'sys') then
        schName := 'mys_sys';
    end if;
    if ($2 is not null) then
        tabName := $2;
    else
        raise EXCEPTION 'invalid table name';
    end if;

    schOid := 0;
    tabOid := 0;

    FOR records IN
        select oid from pg_namespace where nspname = schName
    LOOP
        schOid := records.oid;
    END LOOP;
    if (schOid = 0) then
        raise EXCEPTION 'Table ''%.%'' doesn''t exist', schName, tabName;
    end if;

    FOR records IN
        select oid from pg_class where (16384 <= oid) and (relname = tabName) and (relnamespace = schOid)
    LOOP
        tabOid := records.oid;
    END LOOP;
    if (tabOid = 0) then
        raise EXCEPTION 'Table ''%.%'' doesn''t exist', schName, tabName;
    end if;

    FOR records IN
        select ind.indexrelid, ind.indkey, ind.indisunique FROM pg_catalog.pg_index ind WHERE ind.indrelid = tabOid
    LOOP
            FOR subRecords IN
                select
                    (select cl.relname from pg_class cl where (cl.oid = tabOid))::varchar(256) as table_name,
                    (case when records.indisunique = 1 then 0 else 1 end)::int as Non_unique,
                    mysql.index_key_name(records.indexrelid)::varchar(256) as key_name,
                    k.seq::int as Seq_in_index,
                    att.attname::varchar(256) as Column_name,
                    'A'::varchar(256) as Collation,
                    0::int as Cardinality,
                    k.sub_part::int as Sub_part,
                    NULL::varchar(256) as Packed,
                    (case when att.attnotnull then '' else 'YES' end)::varchar(8) as _null,
                    pg_catalog.upper((select case when am.amname='mysql_prefix' then 'btree' else am.amname end from pg_am am where am.oid = (select cl.relam from pg_class cl where cl.oid = records.indexrelid)))::varchar(256) as Index_type,
                    ''::varchar(512) as _comment,
                    ''::varchar(512) as Index_comment,
                    'YES'::varchar(64) as Visible,
                    NULL::varchar(512) as Expression
                from mysql.index_key_parts(records.indexrelid) k
                    join pg_catalog.pg_attribute att on att.attrelid = tabOid and att.attname = k.column_name
                order by k.seq
            LOOP
                return next subRecords;
            END LOOP;
    END LOOP;

    --XFOR records IN
    --X    select con.conrelid, con.conname, con.conkey FROM pg_catalog.pg_constraint con WHERE con.conrelid = tabOid and con.contype = 'f'
    --XLOOP
    --X    FOREACH element IN ARRAY records.conkey LOOP
    --X        FOR subRecords IN
    --X            select
    --X                (select cl.relname from pg_class cl where (cl.oid = records.conrelid))::varchar(256) as table_name,
    --X                1::int as Non_unique,
    --X                records.conname::varchar(256) as key_name,
    --X                1::int as Seq_in_index,
    --X                (select att.attname from pg_attribute att where (att.attnum = records.conkey[1]) and (att.attrelid = tabOid))::varchar(256) as Column_name,
    --X                'A'::varchar(256) as Collation,
    --X                0::int as Cardinality,
    --X                NULL::int as Sub_part,
    --X                NULL::varchar(256) as Packed,
    --X                ''::varchar(8) as _null,
    --X                'BTREE'::varchar(256) as Index_type,
    --X                ''::varchar(512) as _comment,
    --X                ''::varchar(512) as Index_comment
    --X            from pg_catalog.pg_attribute att
    --X            where att.attrelid = tabOid and att.attnum = element
    --X        LOOP
    --X            return next subRecords;
    --X        END LOOP;
    --X    END LOOP;
    --XEND LOOP;

    return;
END;
$$
STABLE LANGUAGE plpgsql;

