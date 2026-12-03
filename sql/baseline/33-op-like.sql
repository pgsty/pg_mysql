-- Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
-- Portions Copyright (c) 2019-2026, Halo Tech Co.,Ltd.

SET LOCAL search_path = mysql, pg_catalog, public;

CREATE OR REPLACE FUNCTION mysql.bpcharlike(character, text) RETURNS pg_catalog.bool
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'bpcharlike';
CREATE OPERATOR mysql.~~ (
    FUNCTION = mysql.bpcharlike,
    LEFTARG = character,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.bpcharnlike(character, text) RETURNS pg_catalog.bool
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'bpcharnlike';
CREATE OPERATOR mysql.!~~ (
    FUNCTION = mysql.bpcharnlike,
    LEFTARG = character,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.json_object_field(from_json json, field_name text)
    RETURNS json LANGUAGE sql IMMUTABLE STRICT PARALLEL SAFE AS $$
    SELECT pg_catalog.json_object_field($1, ltrim($2, '$.'));
$$;

CREATE OPERATOR mysql.-> (
    FUNCTION = mysql.json_object_field,
    LEFTARG = json,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.bytearegexpbytea(bytea, bytea) RETURNS pg_catalog.bool
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'byteaRegexpByteaCImp';

CREATE OPERATOR mysql.~* (
    FUNCTION = mysql.bytearegexpbytea,
    LEFTARG = bytea,
    RIGHTARG = bytea
);

CREATE OR REPLACE FUNCTION mysql.byteanregexpbytea(bytea, bytea) RETURNS pg_catalog.bool
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'byteaNregexpByteaCImp';

CREATE OPERATOR mysql.!~* (
    FUNCTION = mysql.byteanregexpbytea,
    LEFTARG = bytea,
    RIGHTARG = bytea
);

CREATE OR REPLACE FUNCTION mysql.bytearegexpbinbytea(bytea, bytea) RETURNS pg_catalog.bool
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'byteaRegexpbinByteaCImp';

CREATE OPERATOR mysql.~ (
    FUNCTION = mysql.bytearegexpbinbytea,
    LEFTARG = bytea,
    RIGHTARG = bytea
);

CREATE OR REPLACE FUNCTION mysql.byteanregexpbinbytea(bytea, bytea) RETURNS pg_catalog.bool
    LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'byteaNregexpbinByteaCImp';

CREATE OPERATOR mysql.!~ (
    FUNCTION = mysql.byteanregexpbinbytea,
    LEFTARG = bytea,
    RIGHTARG = bytea
);

CREATE OR REPLACE FUNCTION mysql.anycompatiblelikebytea(pg_catalog.anycompatible, bytea)
    RETURNS pg_catalog.bool LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'anycompatibleLikeByteaCImp';

CREATE OPERATOR mysql.~~ (
    FUNCTION = mysql.anycompatiblelikebytea,
    LEFTARG = pg_catalog.anycompatible,
    RIGHTARG = bytea
);

CREATE OR REPLACE FUNCTION mysql.bytealikeanycompatible(bytea, pg_catalog.anycompatible)
    RETURNS pg_catalog.bool LANGUAGE C IMMUTABLE STRICT AS '$libdir/pg_mysql', 'byteaLikeAnycompatibleCImp';

CREATE OPERATOR mysql.~~ (
    FUNCTION = mysql.bytealikeanycompatible,
    LEFTARG = bytea,
    RIGHTARG = pg_catalog.anycompatible
);

CREATE OR REPLACE FUNCTION mysql.anycompatiblenlikebytea(pg_catalog.anycompatible, bytea)
    RETURNS pg_catalog.bool LANGUAGE C IMMUTABLE STRICT
    AS '$libdir/pg_mysql', 'anycompatibleNlikeByteaCImp';

CREATE OPERATOR mysql.!~~ (
    FUNCTION = mysql.anycompatiblenlikebytea,
    LEFTARG = pg_catalog.anycompatible,
    RIGHTARG = bytea
);

CREATE OR REPLACE FUNCTION mysql.byteanlikeanycompatible(bytea, pg_catalog.anycompatible)
    RETURNS pg_catalog.bool LANGUAGE C IMMUTABLE STRICT
    AS '$libdir/pg_mysql', 'byteaNlikeAnycompatibleCImp';

CREATE OPERATOR mysql.!~~ (
    FUNCTION = mysql.byteanlikeanycompatible,
    LEFTARG = bytea,
    RIGHTARG = pg_catalog.anycompatible
);

CREATE OR REPLACE FUNCTION mysql.anycompatibleregexpbytea(pg_catalog.anycompatible, bytea)
    RETURNS pg_catalog.bool LANGUAGE C IMMUTABLE STRICT
    AS '$libdir/pg_mysql', 'anycompatibleRegexpByteaCImp';

CREATE OPERATOR mysql.~* (
    FUNCTION = mysql.anycompatibleregexpbytea,
    LEFTARG = pg_catalog.anycompatible,
    RIGHTARG = bytea
);

CREATE OR REPLACE FUNCTION mysql.bytearegexpanycompatible(bytea, pg_catalog.anycompatible)
    RETURNS pg_catalog.bool LANGUAGE C IMMUTABLE STRICT
    AS '$libdir/pg_mysql', 'byteaRegexpAnycompatibleCImp';

CREATE OPERATOR mysql.~* (
    FUNCTION = mysql.bytearegexpanycompatible,
    LEFTARG = bytea,
    RIGHTARG = pg_catalog.anycompatible
);

CREATE OR REPLACE FUNCTION mysql.anycompatiblenregexpbytea(pg_catalog.anycompatible, bytea)
    RETURNS pg_catalog.bool LANGUAGE C IMMUTABLE STRICT
    AS '$libdir/pg_mysql', 'anycompatibleNregexpByteaCImp';

CREATE OPERATOR mysql.!~* (
    FUNCTION = mysql.anycompatiblenregexpbytea,
    LEFTARG = pg_catalog.anycompatible,
    RIGHTARG = bytea
);

CREATE OR REPLACE FUNCTION mysql.byteanregexpanycompatible(bytea, pg_catalog.anycompatible)
    RETURNS pg_catalog.bool LANGUAGE C IMMUTABLE STRICT
    AS '$libdir/pg_mysql', 'byteaNregexpAnycompatibleCImp';

CREATE OPERATOR mysql.!~* (
    FUNCTION = mysql.byteanregexpanycompatible,
    LEFTARG = bytea,
    RIGHTARG = pg_catalog.anycompatible
);

CREATE OR REPLACE FUNCTION mysql.anycompatibleregexpbinbytea(pg_catalog.anycompatible, bytea)
    RETURNS pg_catalog.bool LANGUAGE C IMMUTABLE STRICT
    AS '$libdir/pg_mysql', 'anycompatibleRegexpbinByteaCImp';

CREATE OPERATOR mysql.~ (
    FUNCTION = mysql.anycompatibleregexpbinbytea,
    LEFTARG = pg_catalog.anycompatible,
    RIGHTARG = bytea
);

CREATE OR REPLACE FUNCTION mysql.bytearegexpbinanycompatible(bytea, pg_catalog.anycompatible)
    RETURNS pg_catalog.bool LANGUAGE C IMMUTABLE STRICT
    AS '$libdir/pg_mysql', 'byteaRegexpbinAnycompatibleCImp';

CREATE OPERATOR mysql.~ (
    FUNCTION = mysql.bytearegexpbinanycompatible,
    LEFTARG = bytea,
    RIGHTARG = pg_catalog.anycompatible
);

CREATE OR REPLACE FUNCTION mysql.anycompatiblenregexpbinbytea(pg_catalog.anycompatible, bytea)
    RETURNS pg_catalog.bool LANGUAGE C IMMUTABLE STRICT
    AS '$libdir/pg_mysql', 'anycompatibleNregexpbinByteaCImp';

CREATE OPERATOR mysql.!~ (
    FUNCTION = mysql.anycompatiblenregexpbinbytea,
    LEFTARG = pg_catalog.anycompatible,
    RIGHTARG = bytea
);

CREATE OR REPLACE FUNCTION mysql.byteanregexpbinanycompatible(bytea, pg_catalog.anycompatible)
    RETURNS pg_catalog.bool LANGUAGE C IMMUTABLE STRICT
    AS '$libdir/pg_mysql', 'byteaNregexpbinAnycompatibleCImp';

CREATE OPERATOR mysql.!~ (
    FUNCTION = mysql.byteanregexpbinanycompatible,
    LEFTARG = bytea,
    RIGHTARG = pg_catalog.anycompatible
);

CREATE OR REPLACE FUNCTION mysql.bigint_like_text(pg_catalog.int8, pg_catalog.text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
BEGIN
    RETURN $1::pg_catalog.text LIKE $2;
END
$$;

CREATE OPERATOR mysql.~~ (
    FUNCTION = mysql.bigint_like_text,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.text_like_bigint(pg_catalog.text, pg_catalog.int8)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
BEGIN
    RETURN $1 LIKE $2::pg_catalog.text;
END
$$;

CREATE OPERATOR mysql.~~ (
    FUNCTION = mysql.text_like_bigint,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.int8
);

CREATE OR REPLACE FUNCTION mysql.bigint_not_like_text(pg_catalog.int8, pg_catalog.text)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
BEGIN
    RETURN $1::pg_catalog.text NOT LIKE $2;
END
$$;

CREATE OPERATOR mysql.!~~ (
    FUNCTION = mysql.bigint_not_like_text,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.text_not_like_bigint(pg_catalog.text, pg_catalog.int8)
    RETURNS pg_catalog.bool LANGUAGE plpgsql AS $$
BEGIN
    RETURN $1 NOT LIKE $2::pg_catalog.text;
END
$$;

CREATE OPERATOR mysql.!~~ (
    FUNCTION = mysql.text_not_like_bigint,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.int8
);

CREATE OR REPLACE FUNCTION mysql.binary_regular_expr(bigint, text)
    RETURNS pg_catalog.bool LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT $1::text ~ $2;
$$;

CREATE OPERATOR mysql.~ (
    FUNCTION = mysql.binary_regular_expr,
    LEFTARG = bigint,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.regular_expr(bigint, text)
    RETURNS pg_catalog.bool LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT $1::text ~* $2;
$$;

CREATE OPERATOR mysql.~* (
    FUNCTION = mysql.regular_expr,
    LEFTARG = bigint,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.binary_regular_expr_not(bigint, text)
    RETURNS pg_catalog.bool LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT $1::text !~ $2;
$$;

CREATE OPERATOR mysql.!~ (
    FUNCTION = mysql.binary_regular_expr_not,
    LEFTARG = bigint,
    RIGHTARG = text
);

CREATE OR REPLACE FUNCTION mysql.regular_expr_not(bigint, text)
    RETURNS pg_catalog.bool LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT $1::text !~* $2;
$$;

CREATE OPERATOR mysql.!~* (
    FUNCTION = mysql.regular_expr_not,
    LEFTARG = bigint,
    RIGHTARG = text
);
