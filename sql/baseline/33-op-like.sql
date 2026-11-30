-- Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
-- Portions Copyright (c) 2019-2026, Halo Tech Co.,Ltd.

SET LOCAL search_path = mysql, pg_catalog, public;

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

CREATE OR REPLACE FUNCTION mysql.json_object_field(from_json json, field_name text)
RETURNS json
LANGUAGE sql
IMMUTABLE PARALLEL SAFE STRICT
AS $function$
    select pg_catalog.json_object_field($1, ltrim($2, '$.'));
$function$;

CREATE OPERATOR mysql.-> (
    FUNCTION = mysql.json_object_field,
    LEFTARG = json,
    RIGHTARG = text
);

create or replace function mysql.byteaRegexpBytea(bytea, bytea)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'byteaRegexpByteaCImp'
language c immutable strict;

create operator mysql.~* (
    function = mysql.byteaRegexpBytea,
    leftarg = bytea,
    rightarg = bytea
);

create or replace function mysql.byteaNregexpBytea(bytea, bytea)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'byteaNregexpByteaCImp'
language c immutable strict;

create operator mysql.!~* (
    function = mysql.byteaNregexpBytea,
    leftarg = bytea,
    rightarg = bytea
);

create or replace function mysql.byteaRegexpbinBytea(bytea, bytea)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'byteaRegexpbinByteaCImp'
language c immutable strict;

create operator mysql.~ (
    function = mysql.byteaRegexpbinBytea,
    leftarg = bytea,
    rightarg = bytea
);

create or replace function mysql.byteaNregexpbinBytea(bytea, bytea)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'byteaNregexpbinByteaCImp'
language c immutable strict;

create operator mysql.!~ (
    function = mysql.byteaNregexpbinBytea,
    leftarg = bytea,
    rightarg = bytea
);

create or replace function mysql.anycompatibleLikeBytea(pg_catalog.anycompatible, bytea)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'anycompatibleLikeByteaCImp'
language c immutable strict;

create operator mysql.~~ (
    function = mysql.anycompatibleLikeBytea,
    leftarg = pg_catalog.anycompatible,
    rightarg = bytea
);

create or replace function mysql.byteaLikeAnycompatible(bytea, pg_catalog.anycompatible)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'byteaLikeAnycompatibleCImp'
language c immutable strict;

create operator mysql.~~ (
    function = mysql.byteaLikeAnycompatible,
    leftarg = bytea,
    rightarg = pg_catalog.anycompatible
);

create or replace function mysql.anycompatibleNlikeBytea(pg_catalog.anycompatible, bytea)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'anycompatibleNlikeByteaCImp'
language c immutable strict;

create operator mysql.!~~ (
    function = mysql.anycompatibleNlikeBytea,
    leftarg = pg_catalog.anycompatible,
    rightarg = bytea
);

create or replace function mysql.byteaNlikeAnycompatible(bytea, pg_catalog.anycompatible)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'byteaNlikeAnycompatibleCImp'
language c immutable strict;

create operator mysql.!~~ (
    function = mysql.byteaNlikeAnycompatible,
    leftarg = bytea,
    rightarg = pg_catalog.anycompatible
);

create or replace function mysql.anycompatibleRegexpBytea(pg_catalog.anycompatible, bytea)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'anycompatibleRegexpByteaCImp'
language c immutable strict;

create operator mysql.~* (
    function = mysql.anycompatibleRegexpBytea,
    leftarg = pg_catalog.anycompatible,
    rightarg = bytea
);

create or replace function mysql.byteaRegexpAnycompatible(bytea, pg_catalog.anycompatible)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'byteaRegexpAnycompatibleCImp'
language c immutable strict;

create operator mysql.~* (
    function = mysql.byteaRegexpAnycompatible,
    leftarg = bytea,
    rightarg = pg_catalog.anycompatible
);

create or replace function mysql.anycompatibleNregexpBytea(pg_catalog.anycompatible, bytea)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'anycompatibleNregexpByteaCImp'
language c immutable strict;

create operator mysql.!~* (
    function = mysql.anycompatibleNregexpBytea,
    leftarg = pg_catalog.anycompatible,
    rightarg = bytea
);

create or replace function mysql.byteaNregexpAnycompatible(bytea, pg_catalog.anycompatible)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'byteaNregexpAnycompatibleCImp'
language c immutable strict;

create operator mysql.!~* (
    function = mysql.byteaNregexpAnycompatible,
    leftarg = bytea,
    rightarg = pg_catalog.anycompatible
);

create or replace function mysql.anycompatibleRegexpbinBytea(pg_catalog.anycompatible, bytea)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'anycompatibleRegexpbinByteaCImp'
language c immutable strict;

create operator mysql.~ (
    function = mysql.anycompatibleRegexpbinBytea,
    leftarg = pg_catalog.anycompatible,
    rightarg = bytea
);

create or replace function mysql.byteaRegexpbinAnycompatible(bytea, pg_catalog.anycompatible)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'byteaRegexpbinAnycompatibleCImp'
language c immutable strict;

create operator mysql.~ (
    function = mysql.byteaRegexpbinAnycompatible,
    leftarg = bytea,
    rightarg = pg_catalog.anycompatible
);

create or replace function mysql.anycompatibleNregexpbinBytea(pg_catalog.anycompatible, bytea)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'anycompatibleNregexpbinByteaCImp'
language c immutable strict;

create operator mysql.!~ (
    function = mysql.anycompatibleNregexpbinBytea,
    leftarg = pg_catalog.anycompatible,
    rightarg = bytea
);

create or replace function mysql.byteaNregexpbinAnycompatible(bytea, pg_catalog.anycompatible)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'byteaNregexpbinAnycompatibleCImp'
language c immutable strict;

create operator mysql.!~ (
    function = mysql.byteaNregexpbinAnycompatible,
    leftarg = bytea,
    rightarg = pg_catalog.anycompatible
);

CREATE OR REPLACE FUNCTION mysql.bigint_like_text(pg_catalog.int8, pg_catalog.text)
returns pg_catalog.bool
AS
$$
BEGIN
    return $1::pg_catalog.text like $2;
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.~~ (
    FUNCTION = mysql.bigint_like_text,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.text_like_bigint(pg_catalog.text, pg_catalog.int8)
returns pg_catalog.bool
AS
$$
BEGIN
    return $1 like $2::pg_catalog.text;
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.~~ (
    FUNCTION = mysql.text_like_bigint,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.int8
);

CREATE OR REPLACE FUNCTION mysql.bigint_not_like_text(pg_catalog.int8, pg_catalog.text)
returns pg_catalog.bool
AS
$$
BEGIN
    return $1::pg_catalog.text not like $2;
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.!~~ (
    FUNCTION = mysql.bigint_not_like_text,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.text_not_like_bigint(pg_catalog.text, pg_catalog.int8)
returns pg_catalog.bool
AS
$$
BEGIN
    return $1 not like $2::pg_catalog.text;
END
$$
language 'plpgsql';

CREATE OPERATOR mysql.!~~ (
    FUNCTION = mysql.text_not_like_bigint,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.int8
);

CREATE OR REPLACE FUNCTION mysql.binary_regular_expr(bigint, text)
returns pg_catalog.bool
AS
$$
    select $1::text ~ $2;
$$
immutable strict language sql;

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

CREATE OPERATOR mysql.!~* (
    FUNCTION = mysql.regular_expr_not,
    LEFTARG = bigint,
    RIGHTARG = text
);
