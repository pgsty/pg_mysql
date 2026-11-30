CREATE OR REPLACE FUNCTION mysql.timestamp_gt_text(pg_catalog.timestamp, pg_catalog.text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 pg_catalog.text;
    tmp2 pg_catalog.timestamp;
BEGIN
    tmp2 := $2::pg_catalog.timestamp;
    return ($1 > tmp2);

    EXCEPTION
        WHEN others THEN
            tmp1 := $1::pg_catalog.text;
            return (tmp1 > $2);
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.>(pg_catalog.timestamp, pg_catalog.text);
CREATE OPERATOR mysql.> (
    FUNCTION = mysql.timestamp_gt_text,
    LEFTARG = pg_catalog.timestamp,
    RIGHTARG = pg_catalog.text
);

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
DROP OPERATOR IF EXISTS mysql.>(pg_catalog.timestamptz, pg_catalog.text);
CREATE OPERATOR mysql.> (
    FUNCTION = mysql.timestamptz_gt_text,
    LEFTARG = pg_catalog.timestamptz,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.timestamp_ge_text(pg_catalog.timestamp, pg_catalog.text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 pg_catalog.text;
    tmp2 pg_catalog.timestamp;
BEGIN
    tmp2 := $2::pg_catalog.timestamp;
    return ($1 >= tmp2);

    EXCEPTION
        WHEN others THEN
            tmp1 := $1::pg_catalog.text;
            return (tmp1 >= $2);
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.>=(pg_catalog.timestamp, pg_catalog.text);
CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.timestamp_ge_text,
    LEFTARG = pg_catalog.timestamp,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.timestamp_lt_text(pg_catalog.timestamp, pg_catalog.text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 pg_catalog.text;
    tmp2 pg_catalog.timestamp;
BEGIN
    tmp2 := $2::pg_catalog.timestamp;
    return ($1 < tmp2);

    EXCEPTION
        WHEN others THEN
            tmp1 := $1::pg_catalog.text;
            return (tmp1 < $2);
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.<(pg_catalog.timestamp, pg_catalog.text);
CREATE OPERATOR mysql.< (
    FUNCTION = mysql.timestamp_lt_text,
    LEFTARG = pg_catalog.timestamp,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.timestamp_le_text(pg_catalog.timestamp, pg_catalog.text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 pg_catalog.text;
    tmp2 pg_catalog.timestamp;
BEGIN
    tmp2 := $2::pg_catalog.timestamp;
    return ($1 <= tmp2);

    EXCEPTION
        WHEN others THEN
            tmp1 := $1::pg_catalog.text;
            return (tmp1 <= $2);
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.<=(pg_catalog.timestamp, pg_catalog.text);
CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.timestamp_le_text,
    LEFTARG = pg_catalog.timestamp,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.timestamp_eq_text(pg_catalog.timestamp, pg_catalog.text)
returns pg_catalog.bool
AS
$$
DECLARE
    tmp1 pg_catalog.text;
    tmp2 pg_catalog.timestamp;
BEGIN
    tmp2 := $2::pg_catalog.timestamp;
    return ($1 = tmp2);

    EXCEPTION
        WHEN others THEN
            tmp1 := $1::pg_catalog.text;
            return (tmp1 = $2);
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.=(pg_catalog.timestamp, pg_catalog.text);
CREATE OPERATOR mysql.= (
    FUNCTION = mysql.timestamp_eq_text,
    LEFTARG = pg_catalog.timestamp,
    RIGHTARG = pg_catalog.text
);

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
DROP OPERATOR IF EXISTS mysql.!=(pg_catalog.timestamp, pg_catalog.text);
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
DROP OPERATOR IF EXISTS mysql.>=(pg_catalog.timestamptz, pg_catalog.text);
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
DROP OPERATOR IF EXISTS mysql.<(pg_catalog.timestamptz, pg_catalog.text);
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
DROP OPERATOR IF EXISTS mysql.<=(pg_catalog.timestamptz, pg_catalog.text);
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
DROP OPERATOR IF EXISTS mysql.=(pg_catalog.timestamptz, pg_catalog.text);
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
DROP OPERATOR IF EXISTS mysql.!=(pg_catalog.timestamptz, pg_catalog.text);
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
DROP OPERATOR IF EXISTS mysql.>(pg_catalog.time, pg_catalog.text);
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
DROP OPERATOR IF EXISTS mysql.>=(pg_catalog.time, pg_catalog.text);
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
DROP OPERATOR IF EXISTS mysql.<(pg_catalog.time, pg_catalog.text);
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
DROP OPERATOR IF EXISTS mysql.<=(pg_catalog.time, pg_catalog.text);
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
DROP OPERATOR IF EXISTS mysql.=(pg_catalog.time, pg_catalog.text);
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
DROP OPERATOR IF EXISTS mysql.!=(pg_catalog.time, pg_catalog.text);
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
DROP OPERATOR IF EXISTS mysql.>(pg_catalog.date, pg_catalog.text);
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
DROP OPERATOR IF EXISTS mysql.>=(pg_catalog.date, pg_catalog.text);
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
DROP OPERATOR IF EXISTS mysql.<(pg_catalog.date, pg_catalog.text);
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
DROP OPERATOR IF EXISTS mysql.<=(pg_catalog.date, pg_catalog.text);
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
DROP OPERATOR IF EXISTS mysql.=(pg_catalog.date, pg_catalog.text);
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
DROP OPERATOR IF EXISTS mysql.!=(pg_catalog.date, pg_catalog.text);
CREATE OPERATOR mysql.!= (
    FUNCTION = mysql.date_ne_text,
    LEFTARG = pg_catalog.date,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.part_list_columns(VARIADIC pg_catalog.any)
RETURNS pg_catalog.text
AS '$libdir/pg_mysql', 'partListColumns'
IMMUTABLE LANGUAGE C;

CREATE OR REPLACE FUNCTION mysql.year(date)
RETURNS integer
AS
$$
    SELECT EXTRACT(YEAR FROM $1)::integer
$$
IMMUTABLE STRICT LANGUAGE SQL;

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
DROP OPERATOR IF EXISTS mysql.>(pg_catalog.text, pg_catalog.timestamp);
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
DROP OPERATOR IF EXISTS mysql.>=(pg_catalog.text, pg_catalog.timestamp);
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
DROP OPERATOR IF EXISTS mysql.<(pg_catalog.text, pg_catalog.timestamp);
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
DROP OPERATOR IF EXISTS mysql.<=(pg_catalog.text, pg_catalog.timestamp);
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
DROP OPERATOR IF EXISTS mysql.=(pg_catalog.text, pg_catalog.timestamp);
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
DROP OPERATOR IF EXISTS mysql.!=(pg_catalog.text, pg_catalog.timestamp);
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
DROP OPERATOR IF EXISTS mysql.>(pg_catalog.text, pg_catalog.timestamptz);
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
DROP OPERATOR IF EXISTS mysql.>=(pg_catalog.text, pg_catalog.timestamptz);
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
DROP OPERATOR IF EXISTS mysql.<(pg_catalog.text, pg_catalog.timestamptz);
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
DROP OPERATOR IF EXISTS mysql.<=(pg_catalog.text, pg_catalog.timestamptz);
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
DROP OPERATOR IF EXISTS mysql.=(pg_catalog.text, pg_catalog.timestamptz);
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
DROP OPERATOR IF EXISTS mysql.!=(pg_catalog.text, pg_catalog.timestamptz);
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
DROP OPERATOR IF EXISTS mysql.>(pg_catalog.text, pg_catalog.time);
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
DROP OPERATOR IF EXISTS mysql.>=(pg_catalog.text, pg_catalog.time);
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
DROP OPERATOR IF EXISTS mysql.<(pg_catalog.text, pg_catalog.time);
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
DROP OPERATOR IF EXISTS mysql.<=(pg_catalog.text, pg_catalog.time);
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
DROP OPERATOR IF EXISTS mysql.=(pg_catalog.text, pg_catalog.time);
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
DROP OPERATOR IF EXISTS mysql.!=(pg_catalog.text, pg_catalog.time);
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
DROP OPERATOR IF EXISTS mysql.>(pg_catalog.text, pg_catalog.date);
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
DROP OPERATOR IF EXISTS mysql.>=(pg_catalog.text, pg_catalog.date);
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
DROP OPERATOR IF EXISTS mysql.<(pg_catalog.text, pg_catalog.date);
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
DROP OPERATOR IF EXISTS mysql.<=(pg_catalog.text, pg_catalog.date);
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
DROP OPERATOR IF EXISTS mysql.=(pg_catalog.text, pg_catalog.date);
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
DROP OPERATOR IF EXISTS mysql.!=(pg_catalog.text, pg_catalog.date);
CREATE OPERATOR mysql.!= (
    FUNCTION = mysql.text_ne_date,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.date
);

CREATE OR REPLACE FUNCTION mysql.int4andtext(pg_catalog.int4, text)
RETURNS pg_catalog.int4
AS
$$
BEGIN
    return $1 & mysql.convert_text_to_digit_text_for_mysql($2)::integer;
END;
$$
STRICT
language plpgsql;
DROP OPERATOR IF EXISTS mysql.&(pg_catalog.int4, text);
CREATE OPERATOR mysql.&(
    FUNCTION=mysql.int4andtext,
    LEFTARG=pg_catalog.int4,
    RIGHTARG=text
);

CREATE OR REPLACE FUNCTION mysql.timestamp_gt_text(pg_catalog.timestamp, pg_catalog.text)
RETURNS pg_catalog.bool
AS '$libdir/pg_mysql', 'mys_timestampGtText'
LANGUAGE C
STRICT
IMMUTABLE;
DROP OPERATOR IF EXISTS mysql.>(pg_catalog.timestamp, pg_catalog.text);
CREATE OPERATOR mysql.> (
    FUNCTION = mysql.timestamp_gt_text,
    LEFTARG = pg_catalog.timestamp,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.timestamp_ge_text(pg_catalog.timestamp, pg_catalog.text)
RETURNS pg_catalog.bool
AS '$libdir/pg_mysql', 'mys_timestampGeText'
LANGUAGE C
STRICT
IMMUTABLE;
DROP OPERATOR IF EXISTS mysql.>=(pg_catalog.timestamp, pg_catalog.text);
CREATE OPERATOR mysql.>= (
    FUNCTION = mysql.timestamp_ge_text,
    LEFTARG = pg_catalog.timestamp,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.timestamp_lt_text(pg_catalog.timestamp, pg_catalog.text)
RETURNS pg_catalog.bool
AS '$libdir/pg_mysql', 'mys_timestampLtText'
LANGUAGE C
STRICT
IMMUTABLE;
DROP OPERATOR IF EXISTS mysql.<(pg_catalog.timestamp, pg_catalog.text);
CREATE OPERATOR mysql.< (
    FUNCTION = mysql.timestamp_lt_text,
    LEFTARG = pg_catalog.timestamp,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.timestamp_le_text(pg_catalog.timestamp, pg_catalog.text)
RETURNS pg_catalog.bool
AS '$libdir/pg_mysql', 'mys_timestampLeText'
LANGUAGE C
STRICT
IMMUTABLE;
DROP OPERATOR IF EXISTS mysql.<=(pg_catalog.timestamp, pg_catalog.text);
CREATE OPERATOR mysql.<= (
    FUNCTION = mysql.timestamp_le_text,
    LEFTARG = pg_catalog.timestamp,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.timestamp_eq_text(pg_catalog.timestamp, pg_catalog.text)
returns pg_catalog.bool
AS '$libdir/pg_mysql', 'mys_timestampEqText'
LANGUAGE C
STRICT
IMMUTABLE;
DROP OPERATOR IF EXISTS mysql.=(pg_catalog.timestamp, pg_catalog.text);
CREATE OPERATOR mysql.= (
    FUNCTION = mysql.timestamp_eq_text,
    LEFTARG = pg_catalog.timestamp,
    RIGHTARG = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.text_pl_interval(text, pg_catalog.interval)
RETURNS timestamp without time zone
AS '$libdir/pg_mysql', 'mys_textPlInterval'
LANGUAGE C
STRICT
IMMUTABLE;
DROP OPERATOR IF EXISTS mysql.+(pg_catalog.text, pg_catalog.interval);
CREATE OPERATOR mysql.+(
    function = mysql.text_pl_interval,
    leftarg = pg_catalog.text,
    rightarg = pg_catalog.interval
);

CREATE OR REPLACE FUNCTION mysql.interval_pl_text(pg_catalog.interval, text)
RETURNS timestamp without time zone
AS '$libdir/pg_mysql', 'mys_intervalPlText'
LANGUAGE C
STRICT
IMMUTABLE;
DROP OPERATOR IF EXISTS mysql.+(pg_catalog.interval, pg_catalog.text);
CREATE OPERATOR mysql.+(
    function = mysql.interval_pl_text,
    leftarg = pg_catalog.interval,
    rightarg = pg_catalog.text
);

CREATE OR REPLACE FUNCTION mysql.text_mi_interval(text, pg_catalog.interval)
RETURNS timestamp without time zone
AS '$libdir/pg_mysql', 'mys_textMiInterval'
LANGUAGE C
STRICT
IMMUTABLE;
DROP OPERATOR IF EXISTS mysql.-(pg_catalog.text, pg_catalog.interval);
CREATE OPERATOR mysql.-(
    function = mysql.text_mi_interval,
    leftarg = text,
    rightarg = pg_catalog.interval
);

DROP OPERATOR IF EXISTS mysql.~~(pg_catalog.int8, pg_catalog.text);
DROP FUNCTION IF EXISTS mysql.bigint_like_text(pg_catalog.int8, pg_catalog.text);
CREATE OR REPLACE FUNCTION mysql.bigint_like_text(pg_catalog.int8, pg_catalog.text)
returns pg_catalog.bool
AS
$$
BEGIN
    return $1::pg_catalog.text like $2;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.~~(pg_catalog.int8, pg_catalog.text);
CREATE OPERATOR mysql.~~ (
    FUNCTION = mysql.bigint_like_text,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.text
);

DROP OPERATOR IF EXISTS mysql.~~(pg_catalog.text, pg_catalog.int8);
DROP FUNCTION IF EXISTS mysql.text_like_bigint(pg_catalog.text, pg_catalog.int8);
CREATE OR REPLACE FUNCTION mysql.text_like_bigint(pg_catalog.text, pg_catalog.int8)
returns pg_catalog.bool
AS
$$
BEGIN
    return $1 like $2::pg_catalog.text;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.~~(pg_catalog.text, pg_catalog.int8);
CREATE OPERATOR mysql.~~ (
    FUNCTION = mysql.text_like_bigint,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.int8
);

DROP OPERATOR IF EXISTS mysql.!~~(pg_catalog.int8, pg_catalog.text);
DROP FUNCTION IF EXISTS mysql.bigint_not_like_text(pg_catalog.int8, pg_catalog.text);
CREATE OR REPLACE FUNCTION mysql.bigint_not_like_text(pg_catalog.int8, pg_catalog.text)
returns pg_catalog.bool
AS
$$
BEGIN
    return $1::pg_catalog.text not like $2;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.!~~(pg_catalog.int8, pg_catalog.text);
CREATE OPERATOR mysql.!~~ (
    FUNCTION = mysql.bigint_not_like_text,
    LEFTARG = pg_catalog.int8,
    RIGHTARG = pg_catalog.text
);

DROP OPERATOR IF EXISTS mysql.!~~(pg_catalog.text, pg_catalog.int8);
DROP FUNCTION IF EXISTS mysql.text_not_like_bigint(pg_catalog.text, pg_catalog.int8);
CREATE OR REPLACE FUNCTION mysql.text_not_like_bigint(pg_catalog.text, pg_catalog.int8)
returns pg_catalog.bool
AS
$$
BEGIN
    return $1 not like $2::pg_catalog.text;
END
$$
language 'plpgsql';
DROP OPERATOR IF EXISTS mysql.!~~(pg_catalog.text, pg_catalog.int8);
CREATE OPERATOR mysql.!~~ (
    FUNCTION = mysql.text_not_like_bigint,
    LEFTARG = pg_catalog.text,
    RIGHTARG = pg_catalog.int8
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

