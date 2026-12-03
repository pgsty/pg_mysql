-- Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
\pset tuples_only on
CREATE EXTENSION postgis;
CREATE TABLE g (id int, geom geometry(Point, 4326));
INSERT INTO g SELECT i, ST_SetSRID(ST_MakePoint(random() * 360 - 180, random() * 180 - 90), 4326) FROM generate_series(1, 5000) i;
CREATE INDEX ON g USING gist (geom);
ANALYZE g;
SET enable_seqscan = OFF;
SELECT 'dwithin', count(*) > 0 FROM g WHERE ST_DWithin(geom, ST_SetSRID(ST_MakePoint(0, 0), 4326), 30);
SELECT 'buffer', round(ST_Area(ST_Buffer(ST_MakePoint(0, 0), 1))::numeric, 2);
SELECT 'proj', ST_AsText(ST_SnapToGrid(ST_Transform(ST_SetSRID(ST_MakePoint(120, 30), 4326), 3857), 1));
