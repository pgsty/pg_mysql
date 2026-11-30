create or replace function mysql.byteaCondAndBytea(bytea, bytea)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'byteaCondAndByteaCImp'
language c immutable;
drop operator if exists mysql.&&(bytea, bytea);
create operator mysql.&& (
    function = mysql.byteaCondAndBytea,
    leftarg = bytea,
    rightarg = bytea
);

create or replace function mysql.byteaCondOrBytea(bytea, bytea)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'byteaCondOrByteaCImp'
language c immutable;
drop operator if exists mysql.||(bytea, bytea);
create operator mysql.|| (
    function = mysql.byteaCondOrBytea,
    leftarg = bytea,
    rightarg = bytea
);

create or replace function mysql.byteaGtBytea(bytea, bytea)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'byteaGtByteaCImp'
language c immutable strict;
drop operator if exists mysql.>(bytea, bytea);
create operator mysql.> (
    function = mysql.byteaGtBytea,
    leftarg = bytea,
    rightarg = bytea
);

create or replace function mysql.byteaGeBytea(bytea, bytea)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'byteaGeByteaCImp'
language c immutable strict;
drop operator if exists mysql.>=(bytea, bytea);
create operator mysql.>= (
    function = mysql.byteaGeBytea,
    leftarg = bytea,
    rightarg = bytea
);

create or replace function mysql.byteaLtBytea(bytea, bytea)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'byteaLtByteaCImp'
language c immutable strict;
drop operator if exists mysql.<(bytea, bytea);
create operator mysql.< (
    function = mysql.byteaLtBytea,
    leftarg = bytea,
    rightarg = bytea
);

create or replace function mysql.byteaLeBytea(bytea, bytea)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'byteaLeByteaCImp'
language c immutable strict;
drop operator if exists mysql.<=(bytea, bytea);
create operator mysql.<= (
    function = mysql.byteaLeBytea,
    leftarg = bytea,
    rightarg = bytea
);

create or replace function mysql.byteaRegexpBytea(bytea, bytea)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'byteaRegexpByteaCImp'
language c immutable strict;
drop operator if exists mysql.~*(bytea, bytea);
create operator mysql.~* (
    function = mysql.byteaRegexpBytea,
    leftarg = bytea,
    rightarg = bytea
);

create or replace function mysql.byteaNregexpBytea(bytea, bytea)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'byteaNregexpByteaCImp'
language c immutable strict;
drop operator if exists mysql.!~*(bytea, bytea);
create operator mysql.!~* (
    function = mysql.byteaNregexpBytea,
    leftarg = bytea,
    rightarg = bytea
);

create or replace function mysql.byteaRegexpbinBytea(bytea, bytea)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'byteaRegexpbinByteaCImp'
language c immutable strict;
drop operator if exists mysql.~(bytea, bytea);
create operator mysql.~ (
    function = mysql.byteaRegexpbinBytea,
    leftarg = bytea,
    rightarg = bytea
);

create or replace function mysql.byteaNregexpbinBytea(bytea, bytea)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'byteaNregexpbinByteaCImp'
language c immutable strict;
drop operator if exists mysql.!~(bytea, bytea);
create operator mysql.!~ (
    function = mysql.byteaNregexpbinBytea,
    leftarg = bytea,
    rightarg = bytea
);

create or replace function mysql.byteaPlBytea(bytea, bytea)
returns numeric
as '$libdir/pg_mysql', 'byteaPlByteaCImp'
language c immutable strict;
DROP OPERATOR IF EXISTS mysql.+(bytea, bytea);
create operator mysql.+ (
    function = mysql.byteaPlBytea,
    leftarg = bytea,
    rightarg = bytea
);

create or replace function mysql.byteaMiBytea(bytea, bytea)
returns numeric
as '$libdir/pg_mysql', 'byteaMiByteaCImp'
language c immutable strict;
drop operator if exists mysql.-(bytea, bytea);
create operator mysql.- (
    function = mysql.byteaMiBytea,
    leftarg = bytea,
    rightarg = bytea
);

create or replace function mysql.byteaMulBytea(bytea, bytea)
returns numeric
as '$libdir/pg_mysql', 'byteaMulByteaCImp'
language c immutable strict;
drop operator if exists mysql.*(bytea, bytea);
create operator mysql.* (
    function = mysql.byteaMulBytea,
    leftarg = bytea,
    rightarg = bytea
);

create or replace function mysql.byteaDivBytea(bytea, bytea)
returns numeric
as '$libdir/pg_mysql', 'byteaDivByteaCImp'
language c immutable strict;
drop operator if exists mysql./(bytea, bytea);
create operator mysql./ (
    function = mysql.byteaDivBytea,
    leftarg = bytea,
    rightarg = bytea
);

create or replace function mysql.byteaModBytea(bytea, bytea)
returns numeric
as '$libdir/pg_mysql', 'byteaModByteaCImp'
language c immutable strict;
drop operator if exists mysql.%(bytea, bytea);
create operator mysql.% (
    function = mysql.byteaModBytea,
    leftarg = bytea,
    rightarg = bytea
);

create or replace function mysql.byteaAndBytea(bytea, bytea)
returns pg_catalog.int8
as '$libdir/pg_mysql', 'byteaAndByteaCImp'
language c immutable strict;
drop operator if exists mysql.&(bytea, bytea);
create operator mysql.& (
    function = mysql.byteaAndBytea,
    leftarg = bytea,
    rightarg = bytea
);

create or replace function mysql.byteaOrBytea(bytea, bytea)
returns pg_catalog.int8
as '$libdir/pg_mysql', 'byteaOrByteaCImp'
language c immutable strict;
drop operator if exists mysql.|(bytea, bytea);
create operator mysql.| (
    function = mysql.byteaOrBytea,
    leftarg = bytea,
    rightarg = bytea
);

create or replace function mysql.anycompatibleEqBytea(pg_catalog.anycompatible, bytea)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'anycompatibleEqByteaCImp'
language c immutable strict;
drop operator if exists mysql.=(pg_catalog.anycompatible, bytea);
create operator mysql.= (
    function = mysql.anycompatibleEqBytea,
    leftarg = pg_catalog.anycompatible,
    rightarg = bytea
);

create or replace function mysql.byteaEqAnycompatible(bytea, pg_catalog.anycompatible)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'byteaEqAnycompatibleCImp'
language c immutable strict;
drop operator if exists mysql.=(bytea, pg_catalog.anycompatible);
create operator mysql.= (
    function = mysql.byteaEqAnycompatible,
    leftarg = bytea,
    rightarg = pg_catalog.anycompatible
);

create or replace function mysql.anycompatibleNeBytea(pg_catalog.anycompatible, bytea)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'anycompatibleNeByteaCImp'
language c immutable strict;
drop operator if exists mysql.!=(pg_catalog.anycompatible, bytea);
create operator mysql.!= (
    function = mysql.anycompatibleNeBytea,
    leftarg = pg_catalog.anycompatible,
    rightarg = bytea
);
drop operator if exists mysql.<>(pg_catalog.anycompatible, bytea);
create operator mysql.<> (
    function = mysql.anycompatibleNeBytea,
    leftarg = pg_catalog.anycompatible,
    rightarg = bytea
);

create or replace function mysql.byteaNeAnycompatible(bytea, pg_catalog.anycompatible)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'byteaNeAnycompatibleCImp'
language c immutable strict;
drop operator if exists mysql.!=(bytea, pg_catalog.anycompatible);
create operator mysql.!= (
    function = mysql.byteaNeAnycompatible,
    leftarg = bytea,
    rightarg = pg_catalog.anycompatible
);
drop operator if exists mysql.<>(bytea, pg_catalog.anycompatible);
create operator mysql.<> (
    function = mysql.byteaNeAnycompatible,
    leftarg = bytea,
    rightarg = pg_catalog.anycompatible
);

create or replace function mysql.anycompatibleGtBytea(pg_catalog.anycompatible, bytea)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'anycompatibleGtByteaCImp'
language c immutable strict;
drop operator if exists mysql.>(pg_catalog.anycompatible, bytea);
create operator mysql.> (
    function = mysql.anycompatibleGtBytea,
    leftarg = pg_catalog.anycompatible,
    rightarg = bytea
);

create or replace function mysql.byteaGtAnycompatible(bytea, pg_catalog.anycompatible)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'byteaGtAnycompatibleCImp'
language c immutable strict;
drop operator if exists mysql.>(bytea, pg_catalog.anycompatible);
create operator mysql.> (
    function = mysql.byteaGtAnycompatible,
    leftarg = bytea,
    rightarg = pg_catalog.anycompatible
);

create or replace function mysql.anycompatibleGeBytea(pg_catalog.anycompatible, bytea)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'anycompatibleGeByteaCImp'
language c immutable strict;
drop operator if exists mysql.>=(pg_catalog.anycompatible, bytea);
create operator mysql.>= (
    function = mysql.anycompatibleGeBytea,
    leftarg = pg_catalog.anycompatible,
    rightarg = bytea
);

create or replace function mysql.byteaGeAnycompatible(bytea, pg_catalog.anycompatible)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'byteaGeAnycompatibleCImp'
language c immutable strict;
drop operator if exists mysql.>=(bytea, pg_catalog.anycompatible);
create operator mysql.>= (
    function = mysql.byteaGeAnycompatible,
    leftarg = bytea,
    rightarg = pg_catalog.anycompatible
);

create or replace function mysql.anycompatibleLtBytea(pg_catalog.anycompatible, bytea)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'anycompatibleLtByteaCImp'
language c immutable strict;
drop operator if exists mysql.<(pg_catalog.anycompatible, bytea);
create operator mysql.< (
    function = mysql.anycompatibleLtBytea,
    leftarg = pg_catalog.anycompatible,
    rightarg = bytea
);

create or replace function mysql.byteaLtAnycompatible(bytea, pg_catalog.anycompatible)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'byteaLtAnycompatibleCImp'
language c immutable strict;
drop operator if exists mysql.<(bytea, pg_catalog.anycompatible);
create operator mysql.< (
    function = mysql.byteaLtAnycompatible,
    leftarg = bytea,
    rightarg = pg_catalog.anycompatible
);

create or replace function mysql.anycompatibleLeBytea(pg_catalog.anycompatible, bytea)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'anycompatibleLeByteaCImp'
language c immutable strict;
drop operator if exists mysql.<=(pg_catalog.anycompatible, bytea);
create operator mysql.<= (
    function = mysql.anycompatibleLeBytea,
    leftarg = pg_catalog.anycompatible,
    rightarg = bytea
);

create or replace function mysql.byteaLeAnycompatible(bytea, pg_catalog.anycompatible)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'byteaLeAnycompatibleCImp'
language c immutable strict;
drop operator if exists mysql.<=(bytea, pg_catalog.anycompatible);
create operator mysql.<= (
    function = mysql.byteaLeAnycompatible,
    leftarg = bytea,
    rightarg = pg_catalog.anycompatible
);

create or replace function mysql.anycompatibleCondAndBytea(pg_catalog.anycompatible, bytea)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'anycompatibleCondAndByteaCImp'
language c immutable;
drop operator if exists mysql.&&(pg_catalog.anycompatible, bytea);
create operator mysql.&& (
    function = mysql.anycompatibleCondAndBytea,
    leftarg = pg_catalog.anycompatible,
    rightarg = bytea
);

create or replace function mysql.byteaCondAndAnycompatible(bytea, pg_catalog.anycompatible)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'byteaCondAndAnycompatibleCImp'
language c immutable;
drop operator if exists mysql.&&(bytea, pg_catalog.anycompatible);
create operator mysql.&& (
    function = mysql.byteaCondAndAnycompatible,
    leftarg = bytea,
    rightarg = pg_catalog.anycompatible
);

create or replace function mysql.anycompatibleCondOrBytea(pg_catalog.anycompatible, bytea)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'anycompatibleCondOrByteaCImp'
language c immutable;
drop operator if exists mysql.||(pg_catalog.anycompatible, bytea);
create operator mysql.|| (
    function = mysql.anycompatibleCondOrBytea,
    leftarg = pg_catalog.anycompatible,
    rightarg = bytea
);

create or replace function mysql.byteaCondOrAnycompatible(bytea, pg_catalog.anycompatible)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'byteaCondOrAnycompatibleCImp'
language c immutable;
drop operator if exists mysql.||(bytea, pg_catalog.anycompatible);
create operator mysql.|| (
    function = mysql.byteaCondOrAnycompatible,
    leftarg = bytea,
    rightarg = pg_catalog.anycompatible
);

create or replace function mysql.anycompatibleLikeBytea(pg_catalog.anycompatible, bytea)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'anycompatibleLikeByteaCImp'
language c immutable strict;
drop operator if exists mysql.~~(pg_catalog.anycompatible, bytea);
create operator mysql.~~ (
    function = mysql.anycompatibleLikeBytea,
    leftarg = pg_catalog.anycompatible,
    rightarg = bytea
);

create or replace function mysql.byteaLikeAnycompatible(bytea, pg_catalog.anycompatible)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'byteaLikeAnycompatibleCImp'
language c immutable strict;
drop operator if exists mysql.~~(bytea, pg_catalog.anycompatible);
create operator mysql.~~ (
    function = mysql.byteaLikeAnycompatible,
    leftarg = bytea,
    rightarg = pg_catalog.anycompatible
);

create or replace function mysql.anycompatibleNlikeBytea(pg_catalog.anycompatible, bytea)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'anycompatibleNlikeByteaCImp'
language c immutable strict;
drop operator if exists mysql.!~~(pg_catalog.anycompatible, bytea);
create operator mysql.!~~ (
    function = mysql.anycompatibleNlikeBytea,
    leftarg = pg_catalog.anycompatible,
    rightarg = bytea
);

create or replace function mysql.byteaNlikeAnycompatible(bytea, pg_catalog.anycompatible)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'byteaNlikeAnycompatibleCImp'
language c immutable strict;
drop operator if exists mysql.!~~(bytea, pg_catalog.anycompatible);
create operator mysql.!~~ (
    function = mysql.byteaNlikeAnycompatible,
    leftarg = bytea,
    rightarg = pg_catalog.anycompatible
);

create or replace function mysql.anycompatibleRegexpBytea(pg_catalog.anycompatible, bytea)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'anycompatibleRegexpByteaCImp'
language c immutable strict;
drop operator if exists mysql.~*(pg_catalog.anycompatible, bytea);
create operator mysql.~* (
    function = mysql.anycompatibleRegexpBytea,
    leftarg = pg_catalog.anycompatible,
    rightarg = bytea
);

create or replace function mysql.byteaRegexpAnycompatible(bytea, pg_catalog.anycompatible)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'byteaRegexpAnycompatibleCImp'
language c immutable strict;
drop operator if exists mysql.~*(bytea, pg_catalog.anycompatible);
create operator mysql.~* (
    function = mysql.byteaRegexpAnycompatible,
    leftarg = bytea,
    rightarg = pg_catalog.anycompatible
);

create or replace function mysql.anycompatibleNregexpBytea(pg_catalog.anycompatible, bytea)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'anycompatibleNregexpByteaCImp'
language c immutable strict;
drop operator if exists mysql.!~*(pg_catalog.anycompatible, bytea);
create operator mysql.!~* (
    function = mysql.anycompatibleNregexpBytea,
    leftarg = pg_catalog.anycompatible,
    rightarg = bytea
);

create or replace function mysql.byteaNregexpAnycompatible(bytea, pg_catalog.anycompatible)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'byteaNregexpAnycompatibleCImp'
language c immutable strict;
drop operator if exists mysql.!~*(bytea, pg_catalog.anycompatible);
create operator mysql.!~* (
    function = mysql.byteaNregexpAnycompatible,
    leftarg = bytea,
    rightarg = pg_catalog.anycompatible
);

create or replace function mysql.anycompatibleRegexpbinBytea(pg_catalog.anycompatible, bytea)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'anycompatibleRegexpbinByteaCImp'
language c immutable strict;
drop operator if exists mysql.~(pg_catalog.anycompatible, bytea);
create operator mysql.~ (
    function = mysql.anycompatibleRegexpbinBytea,
    leftarg = pg_catalog.anycompatible,
    rightarg = bytea
);

create or replace function mysql.byteaRegexpbinAnycompatible(bytea, pg_catalog.anycompatible)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'byteaRegexpbinAnycompatibleCImp'
language c immutable strict;
drop operator if exists mysql.~(bytea, pg_catalog.anycompatible);
create operator mysql.~ (
    function = mysql.byteaRegexpbinAnycompatible,
    leftarg = bytea,
    rightarg = pg_catalog.anycompatible
);

create or replace function mysql.anycompatibleNregexpbinBytea(pg_catalog.anycompatible, bytea)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'anycompatibleNregexpbinByteaCImp'
language c immutable strict;
drop operator if exists mysql.!~(pg_catalog.anycompatible, bytea);
create operator mysql.!~ (
    function = mysql.anycompatibleNregexpbinBytea,
    leftarg = pg_catalog.anycompatible,
    rightarg = bytea
);

create or replace function mysql.byteaNregexpbinAnycompatible(bytea, pg_catalog.anycompatible)
returns pg_catalog.bool
as '$libdir/pg_mysql', 'byteaNregexpbinAnycompatibleCImp'
language c immutable strict;
drop operator if exists mysql.!~(bytea, pg_catalog.anycompatible);
create operator mysql.!~ (
    function = mysql.byteaNregexpbinAnycompatible,
    leftarg = bytea,
    rightarg = pg_catalog.anycompatible
);

create or replace function mysql.anycompatiblePlBytea(pg_catalog.anycompatible, bytea)
returns numeric
as '$libdir/pg_mysql', 'anycompatiblePlByteaCImp'
language c immutable strict;
drop operator if exists mysql.+(pg_catalog.anycompatible, bytea);
create operator mysql.+ (
    function = mysql.anycompatiblePlBytea,
    leftarg = pg_catalog.anycompatible,
    rightarg = bytea
);

create or replace function mysql.byteaPlAnycompatible(bytea, pg_catalog.anycompatible)
returns numeric
as '$libdir/pg_mysql', 'byteaPlAnycompatibleCImp'
language c immutable strict;
drop operator if exists mysql.+(bytea, pg_catalog.anycompatible);
create operator mysql.+ (
    function = mysql.byteaPlAnycompatible,
    leftarg = bytea,
    rightarg = pg_catalog.anycompatible
);

create or replace function mysql.anycompatibleMiBytea(pg_catalog.anycompatible, bytea)
returns numeric
as '$libdir/pg_mysql', 'anycompatibleMiByteaCImp'
language c immutable strict;
drop operator if exists mysql.-(pg_catalog.anycompatible, bytea);
create operator mysql.- (
    function = mysql.anycompatibleMiBytea,
    leftarg = pg_catalog.anycompatible,
    rightarg = bytea
);

create or replace function mysql.byteaMiAnycompatible(bytea, pg_catalog.anycompatible)
returns numeric
as '$libdir/pg_mysql', 'byteaMiAnycompatibleCImp'
language c immutable strict;
drop operator if exists mysql.-(bytea, pg_catalog.anycompatible);
create operator mysql.- (
    function = mysql.byteaMiAnycompatible,
    leftarg = bytea,
    rightarg = pg_catalog.anycompatible
);

create or replace function mysql.anycompatibleMulBytea(pg_catalog.anycompatible, bytea)
returns numeric
as '$libdir/pg_mysql', 'anycompatibleMulByteaCImp'
language c immutable strict;
drop operator if exists mysql.*(pg_catalog.anycompatible, bytea);
create operator mysql.* (
    function = mysql.anycompatibleMulBytea,
    leftarg = pg_catalog.anycompatible,
    rightarg = bytea
);

create or replace function mysql.byteaMulAnycompatible(bytea, pg_catalog.anycompatible)
returns numeric
as '$libdir/pg_mysql', 'byteaMulAnycompatibleCImp'
language c immutable strict;
drop operator if exists mysql.*(bytea, pg_catalog.anycompatible);
create operator mysql.* (
    function = mysql.byteaMulAnycompatible,
    leftarg = bytea,
    rightarg = pg_catalog.anycompatible
);

create or replace function mysql.anycompatibleDivBytea(pg_catalog.anycompatible, bytea)
returns numeric
as '$libdir/pg_mysql', 'anycompatibleDivByteaCImp'
language c immutable strict;
drop operator if exists mysql./(pg_catalog.anycompatible, bytea);
create operator mysql./ (
    function = mysql.anycompatibleDivBytea,
    leftarg = pg_catalog.anycompatible,
    rightarg = bytea
);

create or replace function mysql.byteaDivAnycompatible(bytea, pg_catalog.anycompatible)
returns numeric
as '$libdir/pg_mysql', 'byteaDivAnycompatibleCImp'
language c immutable strict;
drop operator if exists mysql./(bytea, pg_catalog.anycompatible);
create operator mysql./ (
    function = mysql.byteaDivAnycompatible,
    leftarg = bytea,
    rightarg = pg_catalog.anycompatible
);

create or replace function mysql.anycompatibleModBytea(pg_catalog.anycompatible, bytea)
returns numeric
as '$libdir/pg_mysql', 'anycompatibleModByteaCImp'
language c immutable strict;
drop operator if exists mysql.%(pg_catalog.anycompatible, bytea);
create operator mysql.% (
    function = mysql.anycompatibleModBytea,
    leftarg = pg_catalog.anycompatible,
    rightarg = bytea
);

create or replace function mysql.byteaModAnycompatible(bytea, pg_catalog.anycompatible)
returns numeric
as '$libdir/pg_mysql', 'byteaModAnycompatibleCImp'
language c immutable strict;
drop operator if exists mysql.%(bytea, pg_catalog.anycompatible);
create operator mysql.% (
    function = mysql.byteaModAnycompatible,
    leftarg = bytea,
    rightarg = pg_catalog.anycompatible
);

create or replace function mysql.anycompatibleAndBytea(pg_catalog.anycompatible, bytea)
returns pg_catalog.int8
as '$libdir/pg_mysql', 'anycompatibleAndByteaCImp'
language c immutable strict;
drop operator if exists mysql.&(pg_catalog.anycompatible, bytea);
create operator mysql.& (
    function = mysql.anycompatibleAndBytea,
    leftarg = pg_catalog.anycompatible,
    rightarg = bytea
);

create or replace function mysql.byteaAndAnycompatible(bytea, pg_catalog.anycompatible)
returns pg_catalog.int8
as '$libdir/pg_mysql', 'byteaAndAnycompatibleCImp'
language c immutable strict;
drop operator if exists mysql.&(bytea, pg_catalog.anycompatible);
create operator mysql.& (
    function = mysql.byteaAndAnycompatible,
    leftarg = bytea,
    rightarg = pg_catalog.anycompatible
);

create or replace function mysql.anycompatibleOrBytea(pg_catalog.anycompatible, bytea)
returns pg_catalog.int8
as '$libdir/pg_mysql', 'anycompatibleOrByteaCImp'
language c immutable strict;
drop operator if exists mysql.|(pg_catalog.anycompatible, bytea);
create operator mysql.| (
    function = mysql.anycompatibleOrBytea,
    leftarg = pg_catalog.anycompatible,
    rightarg = bytea
);

create or replace function mysql.byteaOrAnycompatible(bytea, pg_catalog.anycompatible)
returns pg_catalog.int8
as '$libdir/pg_mysql', 'byteaOrAnycompatibleCImp'
language c immutable strict;
drop operator if exists mysql.|(bytea, pg_catalog.anycompatible);
create operator mysql.| (
    function = mysql.byteaOrAnycompatible,
    leftarg = bytea,
    rightarg = pg_catalog.anycompatible
);

