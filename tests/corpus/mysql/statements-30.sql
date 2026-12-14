-- MySQL regression corpus shard.
-- Statements extracted from the MySQL 9.7.4.1
-- mysql-test suite by tools/extract_mysql_test.py.
-- GPL; see the mysql-server source distribution
-- for the license text.
-- Every statement here agrees with the MySQL
-- 9.7.4.1 oracle verdict (both accept with
-- round-trip, or both reject). Known gaps live in
-- full_harvest.sql and tools/mysql_known_gaps.txt.
--#
-- source: suite/gis/t/cast_as_geometry.test:308
SELECT ST_SRID(CAST(ST_GEOMFROMTEXT('POINT(1 1)', 0) AS POINT));
--#
-- source: suite/gis/t/cast_as_geometry.test:312
SELECT ST_SRID(CAST(ST_GEOMFROMTEXT('POINT(45 90)', 4326) AS POINT));
--#
-- source: suite/gis/t/cast_as_geometry.test:324
DO CAST(0xE6100000010100000070890000008066400000000000000000 AS POINT);
--#
-- source: suite/gis/t/cast_as_geometry.test:329
DO CAST(0xE6100000010100000070890000008066C00000000000000000 AS POINT);
--#
-- source: suite/gis/t/cast_as_geometry.test:341
DO CAST(0xE610000001010000000000000000000000E112010000805640 AS POINT);
--#
-- source: suite/gis/t/cast_as_geometry.test:346
DO CAST(0xE610000001010000000000000000000000E1120100008056C0 AS POINT);
--#
-- source: suite/gis/t/cast_as_geometry.test:355
EXPLAIN SELECT CAST(ST_GEOMFROMTEXT('POINT(1 1)') AS POINT);
--#
-- source: suite/gis/t/cast_as_geometry.test:359
EXPLAIN SELECT CAST(ST_GEOMFROMTEXT('LINESTRING(1 1, 2 2)') AS LINESTRING);
--#
-- source: suite/gis/t/cast_as_geometry.test:363
EXPLAIN SELECT CAST(ST_GEOMFROMTEXT('POLYGON((1 1, 4 1, 4 4, 1 4, 1 1))') AS POLYGON);
--#
-- source: suite/gis/t/cast_as_geometry.test:367
EXPLAIN SELECT CAST(ST_GEOMFROMTEXT('MULTIPOINT((1 1), (2 2))') AS MULTIPOINT);
--#
-- source: suite/gis/t/cast_as_geometry.test:371
EXPLAIN SELECT CAST(ST_GEOMFROMTEXT('MULTILINESTRING((1 1, 2 2), (3 3, 4 4))') AS MULTILINESTRING);
--#
-- source: suite/gis/t/cast_as_geometry.test:375
EXPLAIN SELECT CAST(ST_GEOMFROMTEXT('MULTIPOLYGON(((1 1, 4 1, 4 4, 1 4, 1 1)), ((2 2, 2 3, 3 3, 3 2, 2 2)))') AS MULTIPOLYGON);
--#
-- source: suite/gis/t/cast_as_geometry.test:379
EXPLAIN SELECT CAST(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(1 1), LINESTRING(2 2, 3 3))') AS GEOMETRYCOLLECTION);
--#
-- source: suite/gis/t/cast_as_geometry.test:388
WITH g(g1) AS (
    SELECT CAST(ST_GEOMFROMTEXT('POINT(1 1)') AS POINT)
    UNION
    SELECT CAST(ST_GEOMFROMTEXT('POINT(1 1)') AS POINT))
SELECT ST_ASTEXT(g1) FROM g;
--#
-- source: suite/gis/t/cast_as_geometry.test:396
WITH g(g1) AS (
    SELECT CAST(ST_GEOMFROMTEXT('LINESTRING(1 1, 2 2)') AS LINESTRING)
    UNION
    SELECT CAST(ST_GEOMFROMTEXT('LINESTRING(1 1, 2 2)') AS LINESTRING))
SELECT ST_ASTEXT(g1) FROM g;
--#
-- source: suite/gis/t/cast_as_geometry.test:404
WITH g(g1) AS (
    SELECT CAST(ST_GEOMFROMTEXT('POLYGON((1 1, 4 1, 4 4, 1 4, 1 1))') AS POLYGON)
    UNION
    SELECT CAST(ST_GEOMFROMTEXT('POLYGON((1 1, 4 1, 4 4, 1 4, 1 1))') AS POLYGON))
SELECT ST_ASTEXT(g1) FROM g;
--#
-- source: suite/gis/t/cast_as_geometry.test:412
WITH g(g1) AS (
    SELECT CAST(ST_GEOMFROMTEXT('MULTIPOINT((1 1), (2 2))') AS MULTIPOINT)
    UNION
    SELECT CAST(ST_GEOMFROMTEXT('MULTIPOINT((1 1), (2 2))') AS MULTIPOINT))
SELECT ST_ASTEXT(g1) FROM g;
--#
-- source: suite/gis/t/cast_as_geometry.test:420
WITH g(g1) AS (
    SELECT CAST(ST_GEOMFROMTEXT('MULTILINESTRING((1 1, 2 2), (3 3, 4 4))') AS MULTILINESTRING) UNION SELECT CAST(ST_GEOMFROMTEXT('MULTILINESTRING((1 1, 2 2), (3 3, 4 4))') AS MULTILINESTRING)
    UNION
    SELECT CAST(ST_GEOMFROMTEXT('MULTILINESTRING((1 1, 2 2), (3 3, 4 4))') AS MULTILINESTRING) UNION SELECT CAST(ST_GEOMFROMTEXT('MULTILINESTRING((1 1, 2 2), (3 3, 4 4))') AS MULTILINESTRING))
SELECT ST_ASTEXT(g1) FROM g;
--#
-- source: suite/gis/t/cast_as_geometry.test:428
WITH g(g1) AS (
    SELECT CAST(ST_GEOMFROMTEXT('MULTIPOLYGON(((1 1, 4 1, 4 4, 1 4, 1 1)), ((2 2, 2 3, 3 3, 3 2, 2 2)))') AS MULTIPOLYGON) UNION SELECT CAST(ST_GEOMFROMTEXT('MULTIPOLYGON(((1 1, 4 1, 4 4, 1 4, 1 1)), ((2 2, 2 3, 3 3, 3 2, 2 2)))') AS MULTIPOLYGON)
    UNION
    SELECT CAST(ST_GEOMFROMTEXT('MULTIPOLYGON(((1 1, 4 1, 4 4, 1 4, 1 1)), ((2 2, 2 3, 3 3, 3 2, 2 2)))') AS MULTIPOLYGON) UNION SELECT CAST(ST_GEOMFROMTEXT('MULTIPOLYGON(((1 1, 4 1, 4 4, 1 4, 1 1)), ((2 2, 2 3, 3 3, 3 2, 2 2)))') AS MULTIPOLYGON))
SELECT ST_ASTEXT(g1) FROM g;
--#
-- source: suite/gis/t/cast_as_geometry.test:436
WITH g(g1) AS (
    SELECT CAST(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(1 1), LINESTRING(2 2, 3 3))') AS GEOMETRYCOLLECTION) UNION SELECT CAST(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(1 1), LINESTRING(2 2, 3 3))') AS GEOMETRYCOLLECTION)
    UNION
    SELECT CAST(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(1 1), LINESTRING(2 2, 3 3))') AS GEOMETRYCOLLECTION) UNION SELECT CAST(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(1 1), LINESTRING(2 2, 3 3))') AS GEOMETRYCOLLECTION))
SELECT ST_ASTEXT(g1) FROM g;
--#
-- source: suite/gis/t/cast_as_geometrycollection.test:21
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('POINT(1 1)') AS GEOMETRYCOLLECTION));
--#
-- source: suite/gis/t/cast_as_geometrycollection.test:39
SELECT ST_EQUALS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(1 1))'), CAST(ST_GEOMFROMTEXT('POINT(1 1)') AS GEOMETRYCOLLECTION));
--#
-- source: suite/gis/t/cast_as_geometrycollection.test:50
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('LINESTRING(1 1, 2 2)') AS GEOMETRYCOLLECTION));
--#
-- source: suite/gis/t/cast_as_geometrycollection.test:52
SELECT ST_EQUALS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(1 1, 2 2))'), CAST(ST_GEOMFROMTEXT('LINESTRING(1 1, 2 2)') AS GEOMETRYCOLLECTION));
--#
-- source: suite/gis/t/cast_as_geometrycollection.test:63
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('POLYGON((1 1, 4 1, 4 4, 1 4, 1 1), (2 2, 3 2, 3 3, 2 3, 2 2))') AS GEOMETRYCOLLECTION));
--#
-- source: suite/gis/t/cast_as_geometrycollection.test:65
SELECT ST_EQUALS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((1 1, 4 1, 4 4, 1 4, 1 1), (2 2, 3 2, 3 3, 2 3, 2 2)))'), CAST(ST_GEOMFROMTEXT('POLYGON((1 1, 4 1, 4 4, 1 4, 1 1), (2 2, 3 2, 3 3, 2 3, 2 2))') AS GEOMETRYCOLLECTION));
--#
-- source: suite/gis/t/cast_as_geometrycollection.test:76
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('MULTIPOINT((1 1), (2 2))') AS GEOMETRYCOLLECTION));
--#
-- source: suite/gis/t/cast_as_geometrycollection.test:78
SELECT ST_EQUALS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(1 1), POINT(2 2))'), CAST(ST_GEOMFROMTEXT('MULTIPOINT((1 1), (2 2))') AS GEOMETRYCOLLECTION));
--#
-- source: suite/gis/t/cast_as_geometrycollection.test:89
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('MULTILINESTRING((1 1, 2 2), (3 3, 4 4))') AS GEOMETRYCOLLECTION));
--#
-- source: suite/gis/t/cast_as_geometrycollection.test:91
SELECT ST_EQUALS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(1 1, 2 2), LINESTRING(3 3, 4 4))'), CAST(ST_GEOMFROMTEXT('MULTILINESTRING((1 1, 2 2), (3 3, 4 4))') AS GEOMETRYCOLLECTION));
--#
-- source: suite/gis/t/cast_as_geometrycollection.test:102
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('MULTIPOLYGON(((1 1, 4 1, 4 4, 1 4, 1 1)), ((5 5, 6 5, 6 6, 5 6, 5 5)))') AS GEOMETRYCOLLECTION));
--#
-- source: suite/gis/t/cast_as_geometrycollection.test:104
SELECT ST_EQUALS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((1 1, 4 1, 4 4, 1 4, 1 1)), POLYGON((5 5, 6 5, 6 6, 5 6, 5 5)))'), CAST(ST_GEOMFROMTEXT('MULTIPOLYGON(((1 1, 4 1, 4 4, 1 4, 1 1)), ((5 5, 6 5, 6 6, 5 6, 5 5)))') AS GEOMETRYCOLLECTION));
--#
-- source: suite/gis/t/cast_as_geometrycollection.test:115
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(1 1), LINESTRING(2 2, 3 3))') AS GEOMETRYCOLLECTION));
--#
-- source: suite/gis/t/cast_as_geometrycollection.test:117
SELECT ST_EQUALS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(1 1), LINESTRING(2 2, 3 3))'), CAST(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(1 1), LINESTRING(2 2, 3 3))') AS GEOMETRYCOLLECTION));
--#
-- source: suite/gis/t/cast_as_geometrycollection.test:127
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('LINESTRING(2 2, 3 3)') AS GEOMETRYCOLLECTION));
--#
-- source: suite/gis/t/cast_as_geometrycollection.test:128
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('POLYGON((4 4, 5 4, 5 5, 4 5, 4 4))') AS GEOMETRYCOLLECTION));
--#
-- source: suite/gis/t/cast_as_geometrycollection.test:129
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('MULTIPOINT((6 6), (7 7))') AS GEOMETRYCOLLECTION));
--#
-- source: suite/gis/t/cast_as_geometrycollection.test:130
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('MULTILINESTRING((8 8, 9 9), (10 10, 11 11))') AS GEOMETRYCOLLECTION));
--#
-- source: suite/gis/t/cast_as_geometrycollection.test:131
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('MULTIPOLYGON(((12 12, 13 12, 13 13, 12 13, 12 12)), ((14 14, 15 14, 15 15, 14 15, 14 14)))') AS GEOMETRYCOLLECTION));
--#
-- source: suite/gis/t/cast_as_geometrycollection.test:132
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(16 16), LINESTRING(17 17, 18 18))') AS GEOMETRYCOLLECTION));
--#
-- source: suite/gis/t/cast_as_geometrycollection.test:140
SET @point = ST_GEOMFROMTEXT('POINT(1 1)');
--#
-- source: suite/gis/t/cast_as_geometrycollection.test:141
SET @linestring = ST_GEOMFROMTEXT('LINESTRING(2 2, 3 3)');
--#
-- source: suite/gis/t/cast_as_geometrycollection.test:142
SET @polygon = ST_GEOMFROMTEXT('POLYGON((4 4, 5 4, 5 5, 4 5, 4 4))');
--#
-- source: suite/gis/t/cast_as_geometrycollection.test:143
SET @multipoint = ST_GEOMFROMTEXT('MULTIPOINT((6 6), (7 7))');
--#
-- source: suite/gis/t/cast_as_geometrycollection.test:144
SET @multilinestring = ST_GEOMFROMTEXT('MULTILINESTRING((8 8, 9 9), (10 10, 11 11))');
--#
-- source: suite/gis/t/cast_as_geometrycollection.test:145
SET @multipolygon = ST_GEOMFROMTEXT('MULTIPOLYGON(((12 12, 13 12, 13 13, 12 13, 12 12)), ((14 14, 15 14, 15 15, 14 15, 14 14)))');
--#
-- source: suite/gis/t/cast_as_geometrycollection.test:146
SET @geomcollection = ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(16 16), LINESTRING(17 17, 18 18))');
--#
-- source: suite/gis/t/cast_as_geometrycollection.test:150
SELECT ST_ASTEXT(CAST(@point AS GEOMETRYCOLLECTION));
--#
-- source: suite/gis/t/cast_as_geometrycollection.test:151
SELECT ST_ASTEXT(CAST(@linestring AS GEOMETRYCOLLECTION));
--#
-- source: suite/gis/t/cast_as_geometrycollection.test:152
SELECT ST_ASTEXT(CAST(@polygon AS GEOMETRYCOLLECTION));
--#
-- source: suite/gis/t/cast_as_geometrycollection.test:153
SELECT ST_ASTEXT(CAST(@multipoint AS GEOMETRYCOLLECTION));
--#
-- source: suite/gis/t/cast_as_geometrycollection.test:154
SELECT ST_ASTEXT(CAST(@multilinestring AS GEOMETRYCOLLECTION));
--#
-- source: suite/gis/t/cast_as_geometrycollection.test:155
SELECT ST_ASTEXT(CAST(@multipolygon AS GEOMETRYCOLLECTION));
--#
-- source: suite/gis/t/cast_as_geometrycollection.test:156
SELECT ST_ASTEXT(CAST(@geomcollection AS GEOMETRYCOLLECTION));
--#
-- source: suite/gis/t/cast_as_geometrycollection.test:164
CREATE TABLE gis_geometrycollection_castable (fid INTEGER NOT NULL PRIMARY KEY, g GEOMETRY);
--#
-- source: suite/gis/t/cast_as_geometrycollection.test:165
INSERT INTO gis_geometrycollection_castable VALUES
(101, ST_GEOMFROMTEXT('POINT(1 1)')),
(102, ST_GEOMFROMTEXT('LINESTRING(2 2, 3 3)')),
(103, ST_GEOMFROMTEXT('POLYGON((4 4, 5 4, 5 5, 4 5, 4 4))')),
(104, ST_GEOMFROMTEXT('MULTIPOINT((6 6), (7 7))')),
(105, ST_GEOMFROMTEXT('MULTILINESTRING((8 8, 9 9), (10 10, 11 11))')),
(106, ST_GEOMFROMTEXT('MULTIPOLYGON(((12 12, 13 12, 13 13, 12 13, 12 12)), ((14 14, 15 14, 15 15, 14 15, 14 14)))')),
(107, ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(16 16), LINESTRING(17 17, 18 18))'));
--#
-- source: suite/gis/t/cast_as_geometrycollection.test:176
SELECT ST_ASTEXT(CAST(g AS GEOMETRYCOLLECTION)) FROM gis_geometrycollection_castable;
--#
-- source: suite/gis/t/cast_as_geometrycollection.test:180
DROP TABLE gis_geometrycollection_castable;
--#
-- source: suite/gis/t/cast_as_linestring.test:20
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('LINESTRING(1 1, 2 2)') AS LINESTRING));
--#
-- source: suite/gis/t/cast_as_linestring.test:22
SELECT ST_EQUALS(ST_GEOMFROMTEXT('LINESTRING(1 1, 2 2)'), CAST(ST_GEOMFROMTEXT('LINESTRING(1 1, 2 2)') AS LINESTRING));
--#
-- source: suite/gis/t/cast_as_linestring.test:34
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('POLYGON((1 1, 2 2, 3 3, 1 1))') AS LINESTRING));
--#
-- source: suite/gis/t/cast_as_linestring.test:36
SELECT ST_EQUALS(ST_GEOMFROMTEXT('LINESTRING(1 1, 2 2, 3 3, 1 1)'), CAST(ST_GEOMFROMTEXT('POLYGON((1 1, 2 2, 3 3, 1 1))') AS LINESTRING));
--#
-- source: suite/gis/t/cast_as_linestring.test:42
DO ST_ASTEXT(CAST(ST_GEOMFROMTEXT('POLYGON((1 1, 2 2, 3 3, 1 1), (4 4, 5 5, 6 6, 4 4))') AS LINESTRING));
--#
-- source: suite/gis/t/cast_as_linestring.test:53
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('MULTIPOINT((1 1), (2 2))') AS LINESTRING));
--#
-- source: suite/gis/t/cast_as_linestring.test:55
SELECT ST_EQUALS(ST_GEOMFROMTEXT('LINESTRING(1 1, 2 2)'), CAST(ST_GEOMFROMTEXT('MULTIPOINT((1 1), (2 2))') AS LINESTRING));
--#
-- source: suite/gis/t/cast_as_linestring.test:61
DO ST_ASTEXT(CAST(ST_GEOMFROMTEXT('MULTIPOINT((1 1))') AS LINESTRING));
--#
-- source: suite/gis/t/cast_as_linestring.test:72
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('MULTILINESTRING((1 1, 2 2))') AS LINESTRING));
--#
-- source: suite/gis/t/cast_as_linestring.test:74
SELECT ST_EQUALS(ST_GEOMFROMTEXT('LINESTRING(1 1, 2 2)'), CAST(ST_GEOMFROMTEXT('MULTILINESTRING((1 1, 2 2))') AS LINESTRING));
--#
-- source: suite/gis/t/cast_as_linestring.test:80
DO ST_ASTEXT(CAST(ST_GEOMFROMTEXT('MULTILINESTRING((1 1, 2 2), (3 3, 4 4))') AS LINESTRING));
--#
-- source: suite/gis/t/cast_as_linestring.test:91
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(1 1, 2 2))') AS LINESTRING));
--#
-- source: suite/gis/t/cast_as_linestring.test:93
SELECT ST_EQUALS(ST_GEOMFROMTEXT('LINESTRING(1 1, 2 2)'), CAST(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(1 1, 2 2))') AS LINESTRING));
--#
-- source: suite/gis/t/cast_as_linestring.test:99
DO ST_ASTEXT(CAST(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()') AS LINESTRING));
--#
-- source: suite/gis/t/cast_as_linestring.test:105
DO ST_ASTEXT(CAST(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(1 1, 2 2), LINESTRING(3 3, 4 4))') AS LINESTRING));
--#
-- source: suite/gis/t/cast_as_linestring.test:111
DO ST_ASTEXT(CAST(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(1 1, 2 2), GEOMETRYCOLLECTION())') AS LINESTRING));
--#
-- source: suite/gis/t/cast_as_linestring.test:123
DO ST_ASTEXT(CAST(ST_GEOMFROMTEXT('POINT(1 1)') AS LINESTRING));
--#
-- source: suite/gis/t/cast_as_linestring.test:129
DO ST_ASTEXT(CAST(ST_GEOMFROMTEXT('MULTIPOLYGON(((1 1, 2 2, 3 3, 1 1)))') AS LINESTRING));
--#
-- source: suite/gis/t/cast_as_linestring.test:139
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('POLYGON((3 3, 4 3, 4 4, 3 4, 3 3))') AS LINESTRING));
--#
-- source: suite/gis/t/cast_as_linestring.test:140
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('MULTIPOINT((5 5), (6 6))') AS LINESTRING));
--#
-- source: suite/gis/t/cast_as_linestring.test:141
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('MULTILINESTRING((7 7, 8 8))') AS LINESTRING));
--#
-- source: suite/gis/t/cast_as_linestring.test:142
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(9 9, 10 10))') AS LINESTRING));
--#
-- source: suite/gis/t/cast_as_linestring.test:150
SET @linestring = ST_GEOMFROMTEXT('LINESTRING(1 1, 2 2)');
--#
-- source: suite/gis/t/cast_as_linestring.test:151
SET @polygon = ST_GEOMFROMTEXT('POLYGON((3 3, 4 3, 4 4, 3 4, 3 3))');
--#
-- source: suite/gis/t/cast_as_linestring.test:152
SET @multipoint = ST_GEOMFROMTEXT('MULTIPOINT((5 5), (6 6))');
--#
-- source: suite/gis/t/cast_as_linestring.test:153
SET @multilinestring = ST_GEOMFROMTEXT('MULTILINESTRING((7 7, 8 8))');
--#
-- source: suite/gis/t/cast_as_linestring.test:154
SET @geomcollection = ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(9 9, 10 10))');
--#
-- source: suite/gis/t/cast_as_linestring.test:158
SELECT ST_ASTEXT(CAST(@linestring AS LINESTRING));
--#
-- source: suite/gis/t/cast_as_linestring.test:159
SELECT ST_ASTEXT(CAST(@multipoint AS LINESTRING));
--#
-- source: suite/gis/t/cast_as_linestring.test:160
SELECT ST_ASTEXT(CAST(@multilinestring AS LINESTRING));
--#
-- source: suite/gis/t/cast_as_linestring.test:161
SELECT ST_ASTEXT(CAST(@geomcollection AS LINESTRING));
--#
-- source: suite/gis/t/cast_as_linestring.test:169
CREATE TABLE gis_linestring_castable (fid INTEGER NOT NULL PRIMARY KEY, g GEOMETRY);
--#
-- source: suite/gis/t/cast_as_linestring.test:170
INSERT INTO gis_linestring_castable VALUES
(101, ST_GEOMFROMTEXT('LINESTRING(1 1, 2 2)')),
(102, ST_GEOMFROMTEXT('POLYGON((3 3, 4 3, 4 4, 3 4, 3 3))')),
(103, ST_GEOMFROMTEXT('MULTIPOINT((5 5), (6 6))')),
(104, ST_GEOMFROMTEXT('MULTILINESTRING((7 7, 8 8))')),
(105, ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(9 9, 10 10))'));
--#
-- source: suite/gis/t/cast_as_linestring.test:179
SELECT ST_ASTEXT(CAST(g AS LINESTRING)) FROM gis_linestring_castable;
--#
-- source: suite/gis/t/cast_as_linestring.test:183
DROP TABLE gis_linestring_castable;
--#
-- source: suite/gis/t/cast_as_multilinestring.test:20
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('LINESTRING(1 1, 2 2)') AS MULTILINESTRING));
--#
-- source: suite/gis/t/cast_as_multilinestring.test:22
SELECT ST_EQUALS(ST_GEOMFROMTEXT('MULTILINESTRING((1 1, 2 2))'), CAST(ST_GEOMFROMTEXT('LINESTRING(1 1, 2 2)') AS MULTILINESTRING));
--#
-- source: suite/gis/t/cast_as_multilinestring.test:33
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('POLYGON((1 1, 4 1, 4 4, 1 4, 1 1), (2 2, 2 3, 3 3, 3 2, 2 2))') AS MULTILINESTRING));
--#
-- source: suite/gis/t/cast_as_multilinestring.test:46
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('MULTILINESTRING((1 1, 2 2), (3 3, 4 4))') AS MULTILINESTRING));
--#
-- source: suite/gis/t/cast_as_multilinestring.test:48
SELECT ST_EQUALS(ST_GEOMFROMTEXT('MULTILINESTRING((1 1, 2 2), (3 3, 4 4))'), CAST(ST_GEOMFROMTEXT('MULTILINESTRING((1 1, 2 2), (3 3, 4 4))') AS MULTILINESTRING));
--#
-- source: suite/gis/t/cast_as_multilinestring.test:60
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('MULTIPOLYGON(((1 1, 2 1, 2 2, 1 2, 1 1)), ((3 3, 4 3, 4 4, 3 4, 3 3)))') AS MULTILINESTRING));
--#
-- source: suite/gis/t/cast_as_multilinestring.test:62
SELECT ST_EQUALS(ST_GEOMFROMTEXT('MULTILINESTRING((1 1, 2 1, 2 2, 1 2, 1 1), (3 3, 4 3, 4 4, 3 4, 3 3))'), CAST(ST_GEOMFROMTEXT('MULTIPOLYGON(((1 1, 2 1, 2 2, 1 2, 1 1)), ((3 3, 4 3, 4 4, 3 4, 3 3)))') AS MULTILINESTRING));
--#
-- source: suite/gis/t/cast_as_multilinestring.test:68
DO ST_ASTEXT(CAST(ST_GEOMFROMTEXT('MULTIPOLYGON(((1 1, 4 1, 4 4, 1 4, 1 1), (2 2, 2 3, 3 3, 3 2, 2 2)), ((1 1, 2 1, 2 2, 1 2, 1 1)))') AS MULTILINESTRING));
--#
-- source: suite/gis/t/cast_as_multilinestring.test:80
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(1 1, 2 2), LINESTRING(3 3, 4 4))') AS MULTILINESTRING));
--#
-- source: suite/gis/t/cast_as_multilinestring.test:82
SELECT ST_EQUALS(ST_GEOMFROMTEXT('MULTILINESTRING((1 1, 2 2), (3 3, 4 4))'), CAST(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(1 1, 2 2), LINESTRING(3 3, 4 4))') AS MULTILINESTRING));
--#
-- source: suite/gis/t/cast_as_multilinestring.test:88
DO ST_ASTEXT(CAST(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()') AS MULTILINESTRING));
--#
-- source: suite/gis/t/cast_as_multilinestring.test:94
DO ST_ASTEXT(CAST(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(1 1, 2 2), LINESTRING(3 3, 4 4), GEOMETRYCOLLECTION())') AS MULTILINESTRING));
--#
-- source: suite/gis/t/cast_as_multilinestring.test:106
DO ST_ASTEXT(CAST(ST_GEOMFROMTEXT('POINT(1 1)') AS MULTILINESTRING));
--#
-- source: suite/gis/t/cast_as_multilinestring.test:112
DO ST_ASTEXT(CAST(ST_GEOMFROMTEXT('MULTIPOINT((1 1), (2 2))') AS MULTILINESTRING));
--#
-- source: suite/gis/t/cast_as_multilinestring.test:122
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('POLYGON((3 3, 4 3, 4 4, 3 4, 3 3))') AS MULTILINESTRING));
--#
-- source: suite/gis/t/cast_as_multilinestring.test:123
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('MULTILINESTRING((5 5, 6 6), (7 7, 8 8))') AS MULTILINESTRING));
--#
-- source: suite/gis/t/cast_as_multilinestring.test:124
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('MULTIPOLYGON(((9 9, 10 9, 10 10, 9 10, 9 9)), ((11 11, 12 11, 12 12, 12 12, 11 11)))') AS MULTILINESTRING));
--#
-- source: suite/gis/t/cast_as_multilinestring.test:125
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(13 13, 14 14), LINESTRING(15 15, 16 16))') AS MULTILINESTRING));
--#
-- source: suite/gis/t/cast_as_multilinestring.test:135
SET @multilinestring = ST_GEOMFROMTEXT('MULTILINESTRING((5 5, 6 6), (7 7, 8 8))');
--#
-- source: suite/gis/t/cast_as_multilinestring.test:136
SET @multipolygon = ST_GEOMFROMTEXT('MULTIPOLYGON(((9 9, 10 9, 10 10, 9 10, 9 9)), ((11 11, 12 11, 12 12, 12 12, 11 11)))');
--#
-- source: suite/gis/t/cast_as_multilinestring.test:137
SET @geomcollection = ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(13 13, 14 14), LINESTRING(15 15, 16 16))');
--#
-- source: suite/gis/t/cast_as_multilinestring.test:141
SELECT ST_ASTEXT(CAST(@linestring AS MULTILINESTRING));
--#
-- source: suite/gis/t/cast_as_multilinestring.test:142
SELECT ST_ASTEXT(CAST(@polygon AS MULTILINESTRING));
--#
-- source: suite/gis/t/cast_as_multilinestring.test:143
SELECT ST_ASTEXT(CAST(@multilinestring AS MULTILINESTRING));
--#
-- source: suite/gis/t/cast_as_multilinestring.test:144
SELECT ST_ASTEXT(CAST(@multipolygon AS MULTILINESTRING));
--#
-- source: suite/gis/t/cast_as_multilinestring.test:145
SELECT ST_ASTEXT(CAST(@geomcollection AS MULTILINESTRING));
--#
-- source: suite/gis/t/cast_as_multilinestring.test:153
CREATE TABLE gis_multilinestring_castable (fid INTEGER NOT NULL PRIMARY KEY, g GEOMETRY);
--#
-- source: suite/gis/t/cast_as_multilinestring.test:154
INSERT INTO gis_multilinestring_castable VALUES
(101, ST_GEOMFROMTEXT('LINESTRING(1 1, 2 2)')),
(102, ST_GEOMFROMTEXT('POLYGON((3 3, 4 3, 4 4, 3 4, 3 3))')),
(103, ST_GEOMFROMTEXT('MULTILINESTRING((5 5, 6 6), (7 7, 8 8))')),
(104, ST_GEOMFROMTEXT('MULTIPOLYGON(((9 9, 10 9, 10 10, 9 10, 9 9)), ((11 11, 12 11, 12 12, 12 12, 11 11)))')),
(105, ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(13 13, 14 14), LINESTRING(15 15, 16 16))'));
--#
-- source: suite/gis/t/cast_as_multilinestring.test:163
SELECT ST_ASTEXT(CAST(g AS MULTILINESTRING)) FROM gis_multilinestring_castable;
--#
-- source: suite/gis/t/cast_as_multilinestring.test:167
DROP TABLE gis_multilinestring_castable;
--#
-- source: suite/gis/t/cast_as_multipoint.test:20
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('POINT(1 1)') AS MULTIPOINT));
--#
-- source: suite/gis/t/cast_as_multipoint.test:22
SELECT ST_EQUALS(ST_GEOMFROMTEXT('MULTIPOINT((1 1))'), CAST(ST_GEOMFROMTEXT('POINT(1 1)') AS MULTIPOINT));
--#
-- source: suite/gis/t/cast_as_multipoint.test:33
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('LINESTRING(1 1, 2 2)') AS MULTIPOINT));
--#
-- source: suite/gis/t/cast_as_multipoint.test:35
SELECT ST_EQUALS(ST_GEOMFROMTEXT('MULTIPOINT((1 1), (2 2))'), CAST(ST_GEOMFROMTEXT('LINESTRING(1 1, 2 2)') AS MULTIPOINT));
--#
-- source: suite/gis/t/cast_as_multipoint.test:46
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('MULTIPOINT((1 1), (2 2))') AS MULTIPOINT));
--#
-- source: suite/gis/t/cast_as_multipoint.test:48
SELECT ST_EQUALS(ST_GEOMFROMTEXT('MULTIPOINT((1 1), (2 2))'), CAST(ST_GEOMFROMTEXT('MULTIPOINT((1 1), (2 2))') AS MULTIPOINT));
--#
-- source: suite/gis/t/cast_as_multipoint.test:59
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(1 1), POINT(2 2))') AS MULTIPOINT));
--#
-- source: suite/gis/t/cast_as_multipoint.test:61
SELECT ST_EQUALS(ST_GEOMFROMTEXT('MULTIPOINT((1 1), (2 2))'), CAST(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(1 1), POINT(2 2))') AS MULTIPOINT));
--#
-- source: suite/gis/t/cast_as_multipoint.test:67
DO ST_ASTEXT(CAST(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()') AS MULTIPOINT));
--#
-- source: suite/gis/t/cast_as_multipoint.test:73
DO ST_ASTEXT(CAST(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(1 1), POINT(2 2), GEOMETRYCOLLECTION())') AS MULTIPOINT));
--#
-- source: suite/gis/t/cast_as_multipoint.test:85
DO ST_ASTEXT(CAST(ST_GEOMFROMTEXT('POLYGON((1 1, 4 1, 4 4, 1 4, 1 1), (2 2, 2 3, 3 3, 3 2, 2 2))') AS MULTIPOINT));
--#
-- source: suite/gis/t/cast_as_multipoint.test:91
DO ST_ASTEXT(CAST(ST_GEOMFROMTEXT('MULTILINESTRING((1 1, 2 2), (3 3, 4 4))') AS MULTIPOINT));
--#
-- source: suite/gis/t/cast_as_multipoint.test:97
DO ST_ASTEXT(CAST(ST_GEOMFROMTEXT('MULTIPOLYGON(((1 1, 4 1, 4 4, 1 4, 1 1)), ((5 5, 5 6, 6 6, 6 5, 5 5)))') AS MULTIPOINT));
--#
-- source: suite/gis/t/cast_as_multipoint.test:107
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('LINESTRING(2 2, 3 3)') AS MULTIPOINT));
--#
-- source: suite/gis/t/cast_as_multipoint.test:108
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('MULTIPOINT((4 4), (5 5))') AS MULTIPOINT));
--#
-- source: suite/gis/t/cast_as_multipoint.test:109
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(6 6), POINT(7 7))') AS MULTIPOINT));
--#
-- source: suite/gis/t/cast_as_multipoint.test:119
SET @multipoint = ST_GEOMFROMTEXT('MULTIPOINT((4 4), (5 5))');
--#
-- source: suite/gis/t/cast_as_multipoint.test:120
SET @geomcollection = ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(6 6), POINT(7 7))');
--#
-- source: suite/gis/t/cast_as_multipoint.test:124
SELECT ST_ASTEXT(CAST(@point AS MULTIPOINT));
--#
-- source: suite/gis/t/cast_as_multipoint.test:125
SELECT ST_ASTEXT(CAST(@linestring AS MULTIPOINT));
--#
-- source: suite/gis/t/cast_as_multipoint.test:126
SELECT ST_ASTEXT(CAST(@multipoint AS MULTIPOINT));
--#
-- source: suite/gis/t/cast_as_multipoint.test:127
SELECT ST_ASTEXT(CAST(@geomcollection AS MULTIPOINT));
--#
-- source: suite/gis/t/cast_as_multipoint.test:135
CREATE TABLE gis_multipoint_castable (fid INTEGER NOT NULL PRIMARY KEY, g GEOMETRY);
--#
-- source: suite/gis/t/cast_as_multipoint.test:136
INSERT INTO gis_multipoint_castable VALUES
(101, ST_GEOMFROMTEXT('POINT(1 1)')),
(102, ST_GEOMFROMTEXT('LINESTRING(2 2, 3 3)')),
(103, ST_GEOMFROMTEXT('MULTIPOINT((4 4), (5 5))')),
(104, ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(6 6), POINT(7 7))'));
--#
-- source: suite/gis/t/cast_as_multipoint.test:144
SELECT ST_ASTEXT(CAST(g AS MULTIPOINT)) FROM gis_multipoint_castable;
--#
-- source: suite/gis/t/cast_as_multipoint.test:148
DROP TABLE gis_multipoint_castable;
--#
-- source: suite/gis/t/cast_as_multipolygon.test:20
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('POLYGON((1 1, 4 1, 4 4, 1 4, 1 1), (2 2, 2 3, 3 3, 3 2, 2 2))') AS MULTIPOLYGON));
--#
-- source: suite/gis/t/cast_as_multipolygon.test:22
SELECT ST_EQUALS(ST_GEOMFROMTEXT('MULTIPOLYGON(((1 1, 4 1, 4 4, 1 4, 1 1), (2 2, 2 3, 3 3, 3 2, 2 2)))'), CAST(ST_GEOMFROMTEXT('POLYGON((1 1, 4 1, 4 4, 1 4, 1 1), (2 2, 2 3, 3 3, 3 2, 2 2))') AS MULTIPOLYGON));
--#
-- source: suite/gis/t/cast_as_multipolygon.test:33
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('MULTILINESTRING((1 1, 4 1, 4 4, 1 4, 1 1), (5 5, 6 5, 6 6, 5 6, 5 5))') AS MULTIPOLYGON));
--#
-- source: suite/gis/t/cast_as_multipolygon.test:35
SELECT ST_EQUALS(ST_GEOMFROMTEXT('MULTIPOLYGON(((1 1, 4 1, 4 4, 1 4, 1 1)), ((5 5, 6 5, 6 6, 5 6, 5 5)))'), CAST(ST_GEOMFROMTEXT('MULTILINESTRING((1 1, 4 1, 4 4, 1 4, 1 1), (5 5, 6 5, 6 6, 5 6, 5 5))') AS MULTIPOLYGON));
--#
-- source: suite/gis/t/cast_as_multipolygon.test:41
DO ST_ASTEXT(CAST(ST_GEOMFROMTEXT('MULTILINESTRING((1 1, 4 1, 4 4, 1 4, 1 1), (5 5, 5 6, 6 6, 6 5))') AS MULTIPOLYGON));
--#
-- source: suite/gis/t/cast_as_multipolygon.test:43
DO ST_ASTEXT(CAST(ST_GEOMFROMTEXT('MULTILINESTRING((1 1, 4 4, 1 1), (5 5, 5 6, 6 6, 6 5, 5 5))') AS MULTIPOLYGON));
--#
-- source: suite/gis/t/cast_as_multipolygon.test:49
DO ST_ASTEXT(CAST(ST_GEOMFROMTEXT('MULTILINESTRING((1 1, 4 1, 4 4, 1 4, 1 1), (5 5, 5 6, 6 6, 6 5, 5 5))') AS MULTIPOLYGON));
--#
-- source: suite/gis/t/cast_as_multipolygon.test:60
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('MULTIPOLYGON(((1 1, 4 1, 4 4, 1 4, 1 1)), ((5 5, 5 6, 6 6, 6 5, 5 5)))') AS MULTIPOLYGON));
--#
-- source: suite/gis/t/cast_as_multipolygon.test:62
SELECT ST_EQUALS(ST_GEOMFROMTEXT('MULTIPOLYGON(((1 1, 4 1, 4 4, 1 4, 1 1)), ((5 5, 5 6, 6 6, 6 5, 5 5)))'), CAST(ST_GEOMFROMTEXT('MULTIPOLYGON(((1 1, 4 1, 4 4, 1 4, 1 1)), ((5 5, 5 6, 6 6, 6 5, 5 5)))') AS MULTIPOLYGON));
--#
-- source: suite/gis/t/cast_as_multipolygon.test:73
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((1 1, 4 1, 4 4, 1 4, 1 1)), POLYGON((5 5, 6 5, 6 6, 5 6, 5 5)))') AS MULTIPOLYGON));
--#
-- source: suite/gis/t/cast_as_multipolygon.test:75
SELECT ST_EQUALS(ST_GEOMFROMTEXT('MULTIPOLYGON(((1 1, 4 1, 4 4, 1 4, 1 1)), ((5 5, 6 5, 6 6, 5 6, 5 5)))'), CAST(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((1 1, 4 1, 4 4, 1 4, 1 1)), POLYGON((5 5, 6 5, 6 6, 5 6, 5 5)))') AS MULTIPOLYGON));
--#
-- source: suite/gis/t/cast_as_multipolygon.test:81
DO ST_ASTEXT(CAST(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()') AS MULTIPOLYGON));
--#
-- source: suite/gis/t/cast_as_multipolygon.test:87
DO ST_ASTEXT(CAST(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((1 1, 4 1, 4 4, 1 4, 1 1)), POLYGON((5 5, 6 5, 6 6, 5 6, 5 5)), GEOMETRYCOLLECTION())') AS MULTIPOLYGON));
--#
-- source: suite/gis/t/cast_as_multipolygon.test:99
DO ST_ASTEXT(CAST(ST_GEOMFROMTEXT('POINT(1 1)') AS MULTIPOLYGON));
--#
-- source: suite/gis/t/cast_as_multipolygon.test:105
DO ST_ASTEXT(CAST(ST_GEOMFROMTEXT('LINESTRING(1 1, 2 2)') AS MULTIPOLYGON));
--#
-- source: suite/gis/t/cast_as_multipolygon.test:111
DO ST_ASTEXT(CAST(ST_GEOMFROMTEXT('MULTIPOINT((1 1), (2 2))') AS MULTIPOLYGON));
--#
-- source: suite/gis/t/cast_as_multipolygon.test:120
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('POLYGON((3 3, 4 3, 4 4, 3 4, 3 3))') AS MULTIPOLYGON));
--#
-- source: suite/gis/t/cast_as_multipolygon.test:121
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('MULTILINESTRING((5 5, 6 5, 6 6, 5 6, 5 5), (7 7, 8 7, 8 8, 7 8, 7 7))') AS MULTIPOLYGON));
--#
-- source: suite/gis/t/cast_as_multipolygon.test:122
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('MULTIPOLYGON(((9 9, 10 9, 10 10, 9 10, 9 9)), ((11 11, 12 11, 12 12, 12 12, 11 11)))') AS MULTIPOLYGON));
--#
-- source: suite/gis/t/cast_as_multipolygon.test:123
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((13 13, 14 13, 14 14, 13 14, 13 13)), POLYGON((15 15, 16 15, 16 16, 15 16, 15 15)))') AS MULTIPOLYGON));
--#
-- source: suite/gis/t/cast_as_multipolygon.test:132
SET @multilinestring = ST_GEOMFROMTEXT('MULTILINESTRING((5 5, 6 5, 6 6, 5 6, 5 5), (7 7, 8 7, 8 8, 7 8, 7 7))');
--#
-- source: suite/gis/t/cast_as_multipolygon.test:134
SET @geomcollection = ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((13 13, 14 13, 14 14, 13 14, 13 13)), POLYGON((15 15, 16 15, 16 16, 15 16, 15 15)))');
--#
-- source: suite/gis/t/cast_as_multipolygon.test:138
SELECT ST_ASTEXT(CAST(@polygon AS MULTIPOLYGON));
--#
-- source: suite/gis/t/cast_as_multipolygon.test:139
SELECT ST_ASTEXT(CAST(@multilinestring AS MULTIPOLYGON));
--#
-- source: suite/gis/t/cast_as_multipolygon.test:140
SELECT ST_ASTEXT(CAST(@multipolygon AS MULTIPOLYGON));
--#
-- source: suite/gis/t/cast_as_multipolygon.test:141
SELECT ST_ASTEXT(CAST(@geomcollection AS MULTIPOLYGON));
--#
-- source: suite/gis/t/cast_as_multipolygon.test:149
CREATE TABLE gis_multipolygon_castable (fid INTEGER NOT NULL PRIMARY KEY, g GEOMETRY);
--#
-- source: suite/gis/t/cast_as_multipolygon.test:150
INSERT INTO gis_multipolygon_castable VALUES
(101, ST_GEOMFROMTEXT('POLYGON((3 3, 4 3, 4 4, 3 4, 3 3))')),
(102, ST_GEOMFROMTEXT('MULTILINESTRING((5 5, 6 5, 6 6, 5 6, 5 5), (7 7, 8 7, 8 8, 7 8, 7 7))')),
(103, ST_GEOMFROMTEXT('MULTIPOLYGON(((9 9, 10 9, 10 10, 9 10, 9 9)), ((11 11, 12 11, 12 12, 12 12, 11 11)))')),
(104, ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((13 13, 14 13, 14 14, 13 14, 13 13)), POLYGON((15 15, 16 15, 16 16, 15 16, 15 15)))'));
--#
-- source: suite/gis/t/cast_as_multipolygon.test:158
SELECT ST_ASTEXT(CAST(g AS MULTIPOLYGON)) FROM gis_multipolygon_castable;
--#
-- source: suite/gis/t/cast_as_multipolygon.test:162
DROP TABLE gis_multipolygon_castable;
--#
-- source: suite/gis/t/cast_as_point.test:20
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('POINT(1 1)') AS POINT));
--#
-- source: suite/gis/t/cast_as_point.test:22
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POINT(1 1)'), CAST(ST_GEOMFROMTEXT('POINT(1 1)') AS POINT));
--#
-- source: suite/gis/t/cast_as_point.test:33
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('MULTIPOINT((1 1))') AS POINT));
--#
-- source: suite/gis/t/cast_as_point.test:35
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POINT(1 1)'), CAST(ST_GEOMFROMTEXT('MULTIPOINT((1 1))') AS POINT));
--#
-- source: suite/gis/t/cast_as_point.test:41
DO ST_ASTEXT(CAST(ST_GEOMFROMTEXT('MULTIPOINT((1 1), (2 2))') AS POINT));
--#
-- source: suite/gis/t/cast_as_point.test:51
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(1 1))') AS POINT));
--#
-- source: suite/gis/t/cast_as_point.test:53
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POINT(1 1)'), CAST(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(1 1))') AS POINT));
--#
-- source: suite/gis/t/cast_as_point.test:59
DO ST_ASTEXT(CAST(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()') AS POINT));
--#
-- source: suite/gis/t/cast_as_point.test:65
DO ST_ASTEXT(CAST(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(1 1), POINT(2 2))') AS POINT));
--#
-- source: suite/gis/t/cast_as_point.test:71
DO ST_ASTEXT(CAST(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(1 1), GEOMETRYCOLLECTION())') AS POINT));
--#
-- source: suite/gis/t/cast_as_point.test:83
DO ST_ASTEXT(CAST(ST_GEOMFROMTEXT('LINESTRING(1 1, 2 2)') AS POINT));
--#
-- source: suite/gis/t/cast_as_point.test:89
DO ST_ASTEXT(CAST(ST_GEOMFROMTEXT('POLYGON((1 1, 2 2, 3 3, 1 1))') AS POINT));
--#
-- source: suite/gis/t/cast_as_point.test:95
DO ST_ASTEXT(CAST(ST_GEOMFROMTEXT('MULTILINESTRING((1 1, 2 2), (1 1, 2 2))') AS POINT));
--#
-- source: suite/gis/t/cast_as_point.test:101
DO ST_ASTEXT(CAST(ST_GEOMFROMTEXT('MULTIPOLYGON(((1 1, 2 2, 3 3, 1 1)), ((1 1, 2 2, 3 3, 1 1)))') AS POINT));
--#
-- source: suite/gis/t/cast_as_point.test:111
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('MULTIPOINT((2 2))') AS POINT));
--#
-- source: suite/gis/t/cast_as_point.test:112
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(3 3))') AS POINT));
--#
-- source: suite/gis/t/cast_as_point.test:121
SET @multipoint = ST_GEOMFROMTEXT('MULTIPOINT((2 2))');
--#
-- source: suite/gis/t/cast_as_point.test:122
SET @geomcollection = ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(3 3))');
--#
-- source: suite/gis/t/cast_as_point.test:136
CREATE TABLE gis_point_castable (fid INTEGER NOT NULL PRIMARY KEY, g GEOMETRY);
--#
-- source: suite/gis/t/cast_as_point.test:137
INSERT INTO gis_point_castable values
(101, ST_GEOMFROMTEXT('POINT(1 1)')),
(102, ST_GEOMFROMTEXT('MULTIPOINT((2 2))')),
(103, ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(3 3))'));
--#
-- source: suite/gis/t/cast_as_point.test:144
SELECT ST_ASTEXT(CAST(g AS POINT)) FROM gis_point_castable;
--#
-- source: suite/gis/t/cast_as_point.test:148
DROP TABLE gis_point_castable;
--#
-- source: suite/gis/t/cast_as_polygon.test:20
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('LINESTRING(1 1, 4 1, 4 4, 1 4, 1 1)') AS POLYGON));
--#
-- source: suite/gis/t/cast_as_polygon.test:28
DO ST_ASTEXT(CAST(ST_GEOMFROMTEXT('LINESTRING(1 1, 4 1, 4 4, 1 4)') AS POLYGON));
--#
-- source: suite/gis/t/cast_as_polygon.test:30
DO ST_ASTEXT(CAST(ST_GEOMFROMTEXT('LINESTRING(1 1, 4 4, 1 1)') AS POLYGON));
--#
-- source: suite/gis/t/cast_as_polygon.test:36
DO ST_ASTEXT(CAST(ST_GEOMFROMTEXT('LINESTRING(1 1, 1 4, 4 4, 4 1, 1 1)') AS POLYGON));
--#
-- source: suite/gis/t/cast_as_polygon.test:47
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('POLYGON((1 1, 4 1, 4 4, 1 4, 1 1), (2 2, 2 3, 3 3, 3 2, 2 2))') AS POLYGON));
--#
-- source: suite/gis/t/cast_as_polygon.test:49
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POLYGON((1 1, 4 1, 4 4, 1 4, 1 1), (2 2, 2 3, 3 3, 3 2, 2 2))'), CAST(ST_GEOMFROMTEXT('POLYGON((1 1, 4 1, 4 4, 1 4, 1 1), (2 2, 2 3, 3 3, 3 2, 2 2))') AS POLYGON));
--#
-- source: suite/gis/t/cast_as_polygon.test:54
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('POLYGON((1 1, 1 4, 4 4, 4 1, 1 1), (2 2, 3 2, 3 3, 2 3, 2 2))') AS POLYGON));
--#
-- source: suite/gis/t/cast_as_polygon.test:56
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POLYGON((1 1, 4 1, 4 4, 1 4, 1 1), (2 2, 2 3, 3 3, 3 2, 2 2))'), CAST(ST_GEOMFROMTEXT('POLYGON((1 1, 1 4, 4 4, 4 1, 1 1), (2 2, 3 2, 3 3, 2 3, 2 2))') AS POLYGON));
--#
-- source: suite/gis/t/cast_as_polygon.test:68
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('MULTILINESTRING((1 1, 4 1, 4 4, 1 4, 1 1), (5 5, 5 6, 6 6, 6 5, 5 5))') AS POLYGON));
--#
-- source: suite/gis/t/cast_as_polygon.test:70
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POLYGON((1 1, 4 1, 4 4, 1 4, 1 1), (5 5, 5 6, 6 6, 6 5, 5 5))'), CAST(ST_GEOMFROMTEXT('MULTILINESTRING((1 1, 4 1, 4 4, 1 4, 1 1), (5 5, 5 6, 6 6, 6 5, 5 5))') AS POLYGON));
--#
-- source: suite/gis/t/cast_as_polygon.test:76
DO ST_ASTEXT(CAST(ST_GEOMFROMTEXT('MULTILINESTRING((1 1, 4 1, 4 4, 1 4, 1 1), (5 5, 5 6, 6 6, 6 5))') AS POLYGON));
--#
-- source: suite/gis/t/cast_as_polygon.test:78
DO ST_ASTEXT(CAST(ST_GEOMFROMTEXT('MULTILINESTRING((1 1, 4 4, 1 1), (5 5, 5 6, 6 6, 6 5, 5 5))') AS POLYGON));
--#
-- source: suite/gis/t/cast_as_polygon.test:84
DO ST_ASTEXT(CAST(ST_GEOMFROMTEXT('MULTILINESTRING((1 1, 4 1, 4 4, 1 4, 1 1), (5 5, 6 5, 6 6, 5 6, 5 5))') AS POLYGON));
--#
-- source: suite/gis/t/cast_as_polygon.test:95
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('MULTIPOLYGON(((1 1, 4 1, 4 4, 1 4, 1 1)))') AS POLYGON));
--#
-- source: suite/gis/t/cast_as_polygon.test:103
DO ST_ASTEXT(CAST(ST_GEOMFROMTEXT('MULTIPOLYGON(((1 1, 4 1, 4 4, 1 4, 1 1)), ((5 5, 5 6, 6 6, 6 5, 5 5)))') AS POLYGON));
--#
-- source: suite/gis/t/cast_as_polygon.test:114
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((1 1, 4 1, 4 4, 1 4, 1 1)))') AS POLYGON));
--#
-- source: suite/gis/t/cast_as_polygon.test:116
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POLYGON((1 1, 4 1, 4 4, 1 4, 1 1))'), CAST(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((1 1, 4 1, 4 4, 1 4, 1 1)))') AS POLYGON));
--#
-- source: suite/gis/t/cast_as_polygon.test:122
DO ST_ASTEXT(CAST(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()') AS POLYGON));
--#
-- source: suite/gis/t/cast_as_polygon.test:128
DO ST_ASTEXT(CAST(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((1 1, 4 1, 4 4, 1 4, 1 1)), POLYGON((5 5, 5 6, 6 6, 6 5, 5 5)))') AS POLYGON));
--#
-- source: suite/gis/t/cast_as_polygon.test:134
DO ST_ASTEXT(CAST(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((1 1, 4 1, 4 4, 1 4, 1 1)), GEOMETRYCOLLECTION())') AS POLYGON));
--#
-- source: suite/gis/t/cast_as_polygon.test:146
DO ST_ASTEXT(CAST(ST_GEOMFROMTEXT('POINT(1 1)') AS POLYGON));
--#
-- source: suite/gis/t/cast_as_polygon.test:152
DO ST_ASTEXT(CAST(ST_GEOMFROMTEXT('MULTIPOINT((1 1), (2 2))') AS POLYGON));
--#
-- source: suite/gis/t/cast_as_polygon.test:161
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('LINESTRING(1 1, 2 1, 2 2, 1 2, 1 1)') AS POLYGON));
--#
-- source: suite/gis/t/cast_as_polygon.test:162
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('POLYGON((3 3, 4 3, 4 4, 3 4, 3 3), (5 5, 5 6, 6 6, 6 5, 5 5))') AS POLYGON));
--#
-- source: suite/gis/t/cast_as_polygon.test:163
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('MULTILINESTRING((7 7, 8 7, 8 8, 7 8, 7 7), (9 9, 9 10, 10 10, 10 9, 9 9))') AS POLYGON));
--#
-- source: suite/gis/t/cast_as_polygon.test:164
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('MULTIPOLYGON(((11 11, 12 11, 12 12, 11 12, 11 11)))') AS POLYGON));
--#
-- source: suite/gis/t/cast_as_polygon.test:165
SELECT ST_ASTEXT(CAST(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((13 13, 14 13, 14 14, 13 14, 13 13)))') AS POLYGON));
--#
-- source: suite/gis/t/cast_as_polygon.test:173
SET @linestring = ST_GEOMFROMTEXT('LINESTRING(1 1, 2 1, 2 2, 1 2, 1 1)');
--#
-- source: suite/gis/t/cast_as_polygon.test:174
SET @polygon = ST_GEOMFROMTEXT('POLYGON((3 3, 4 3, 4 4, 3 4, 3 3), (5 5, 5 6, 6 6, 6 5, 5 5))');
--#
-- source: suite/gis/t/cast_as_polygon.test:175
SET @multilinestring = ST_GEOMFROMTEXT('MULTILINESTRING((7 7, 8 7, 8 8, 7 8, 7 7), (9 9, 9 10, 10 10, 10 9, 9 9))');
--#
-- source: suite/gis/t/cast_as_polygon.test:176
SET @multipolygon = ST_GEOMFROMTEXT('MULTIPOLYGON(((11 11, 12 11, 12 12, 11 12, 11 11)))');
--#
-- source: suite/gis/t/cast_as_polygon.test:177
SET @geomcollection = ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((13 13, 14 13, 14 14, 13 14, 13 13)))');
--#
-- source: suite/gis/t/cast_as_polygon.test:181
SELECT ST_ASTEXT(CAST(@linestring AS POLYGON));
--#
-- source: suite/gis/t/cast_as_polygon.test:182
SELECT ST_ASTEXT(CAST(@polygon AS POLYGON));
--#
-- source: suite/gis/t/cast_as_polygon.test:183
SELECT ST_ASTEXT(CAST(@multilinestring AS POLYGON));
--#
-- source: suite/gis/t/cast_as_polygon.test:184
SELECT ST_ASTEXT(CAST(@multipolygon AS POLYGON));
--#
-- source: suite/gis/t/cast_as_polygon.test:185
SELECT ST_ASTEXT(CAST(@geomcollection AS POLYGON));
--#
-- source: suite/gis/t/cast_as_polygon.test:193
CREATE TABLE gis_polygon_castable (fid INTEGER NOT NULL PRIMARY KEY, g GEOMETRY);
--#
-- source: suite/gis/t/cast_as_polygon.test:194
INSERT INTO gis_polygon_castable VALUES
(101, ST_GEOMFROMTEXT('LINESTRING(1 1, 2 1, 2 2, 1 2, 1 1)')),
(102, ST_GEOMFROMTEXT('POLYGON((3 3, 4 3, 4 4, 3 4, 3 3), (5 5, 5 6, 6 6, 6 5, 5 5))')),
(103, ST_GEOMFROMTEXT('MULTILINESTRING((7 7, 8 7, 8 8, 7 8, 7 7), (9 9, 9 10, 10 10, 10 9, 9 9))')),
(104, ST_GEOMFROMTEXT('MULTIPOLYGON(((11 11, 12 11, 12 12, 11 12, 11 11)))')),
(105, ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((13 13, 14 13, 14 14, 13 14, 13 13)))'));
--#
-- source: suite/gis/t/cast_as_polygon.test:203
SELECT ST_ASTEXT(CAST(g AS POLYGON)) FROM gis_polygon_castable;
--#
-- source: suite/gis/t/cast_as_polygon.test:207
DROP TABLE gis_polygon_castable;
--#
-- source: suite/gis/t/ddl.test:5
CREATE TABLE t1 (no_srid POINT DEFAULT NULL,
                 srid_0 POINT SRID 0 DEFAULT NULL,
                 srid_4326 POINT SRID 4326 DEFAULT NULL);
--#
-- source: suite/gis/t/ddl.test:10
SELECT * FROM INFORMATION_SCHEMA.ST_GEOMETRY_COLUMNS;
--#
-- source: suite/gis/t/ddl.test:13
INSERT INTO t1 (no_srid, srid_0, srid_4326)
  VALUES (ST_GeomFromText('POINT(0 0)', 0),
          ST_GeomFromText('POINT(0 0)', 0),
          ST_GeomFromText('POINT(0 0)', 4326));
--#
-- source: suite/gis/t/ddl.test:18
INSERT INTO t1 (no_srid, srid_0, srid_4326)
  VALUES (ST_GeomFromText('POINT(1 1)', 4326),
          ST_GeomFromText('POINT(1 1)', 0),
          ST_GeomFromText('POINT(1 1)', 4326));
--#
-- source: suite/gis/t/ddl.test:25
INSERT INTO t1 (srid_0) VALUES (ST_GeomFromText('POINT(1 1)', 4326));
--#
-- source: suite/gis/t/ddl.test:28
INSERT INTO t1 (srid_4326) VALUES (ST_GeomFromText('POINT(1 1)', 0));
--#
-- source: suite/gis/t/ddl.test:31
INSERT INTO t1 (srid_4326) VALUES (POINT(0, 0));
--#
-- source: suite/gis/t/ddl.test:36
ALTER TABLE t1 CHANGE COLUMN no_srid no_srid POINT SRID 0 DEFAULT NULL;
--#
-- source: suite/gis/t/ddl.test:39
ALTER TABLE t1 CHANGE COLUMN srid_0 srid_0 POINT SRID 4326 DEFAULT NULL;
--#
-- source: suite/gis/t/ddl.test:42
ALTER TABLE t1 CHANGE COLUMN srid_4326 srid_4326 POINT SRID 0 DEFAULT NULL;
--#
-- source: suite/gis/t/ddl.test:45
ALTER TABLE t1 CHANGE COLUMN srid_0 no_srid_2 POINT DEFAULT NULL;
--#
-- source: suite/gis/t/ddl.test:52
ALTER TABLE t1 CHANGE COLUMN srid_4326 srid_1 POINT SRID 1 DEFAULT NULL;
--#
-- source: suite/gis/t/ddl.test:58
CREATE TABLE t1 (col1 POINT SRID 1);
--#
-- source: suite/gis/t/ddl.test:62
CREATE TABLE t1 (col1 POINT);
--#
-- source: suite/gis/t/ddl.test:63
INSERT INTO t1 VALUES (ST_GeomFromText('POINT(1 1)', 4326)),
                      (ST_GeomFromText('POINT(2 2)', 0)),
                      (ST_GeomFromText('POINT(3 3)', 4326)),
                      (ST_GeomFromText('POINT(4 4)', 0)),
                      (ST_GeomFromText('POINT(5 5)', 4326)),
                      (ST_GeomFromText('POINT(6 6)', 0));
--#
-- source: suite/gis/t/ddl.test:71
ALTER TABLE t1 CHANGE COLUMN col1 col1 POINT SRID 4326;
--#
-- source: suite/gis/t/ddl.test:73
DELETE FROM t1 WHERE ST_SRID(col1) = 0;
--#
-- source: suite/gis/t/ddl.test:79
CREATE TABLE t1 (col1 POINT SRID 4326,
                 col2 POINT AS (ST_SRID(col1, 0)) SRID 0);
--#
-- source: suite/gis/t/ddl.test:83
INSERT INTO t1 (col1) VALUES (ST_GeomFromText('POINT(1 1)', 4326));
--#
-- source: suite/gis/t/ddl.test:88
CREATE TABLE t1 (col1 POINT SRID 4326,
                 col2 POINT AS (ST_SRID(col1, 0)) SRID 2000);
--#
-- source: suite/gis/t/ddl.test:96
CREATE TABLE t1 (col1 POINT SRID 0) ENGINE = MyISAM;
--#
-- source: suite/gis/t/ddl.test:97
CREATE TABLE t2 (col1 POINT SRID 2000) ENGINE = MyISAM;
--#
-- source: suite/gis/t/ddl.test:100
CREATE TABLE t3 (col1 POINT SRID 4326) ENGINE = MyISAM;
--#
-- source: suite/gis/t/ddl.test:117
CREATE TABLE t1 (col1 POINT NOT NULL, SPATIAL INDEX (col1));
--#
-- source: suite/gis/t/ddl.test:118
INSERT INTO t1 VALUES (POINT(0, 0)), (POINT(0.5, 0.5)), (POINT(1, 1));
--#
-- source: suite/gis/t/ddl.test:125
EXPLAIN SELECT ST_AsText(col1) FROM t1
WHERE MBRContains(col1, ST_GeomFromText("POLYGON((0 0, 0 0.5, 0.5 0.5, 0.5 0, 0 0))"));
--#
-- source: suite/gis/t/ddl.test:146
CREATE TABLE t1 (
  g1 geometry NOT NULL,
  g3 geometry SRID 2000 NOT NULL,
  g4 geometry SRID 4326 NOT NULL
);
--#
-- source: suite/gis/t/ddl.test:152
INSERT INTO t1 VALUES (ST_GeomFromText('POINT(0 0)'),
  ST_GeomFromText('POINT(0 0)', 2000), ST_GeomFromText('POINT(0 0)', 4326));
--#
-- source: suite/gis/t/ddl.test:155
ALTER TABLE t1 add spatial index idx1(g4);
--#
-- source: suite/gis/t/ddl.test:156
ALTER TABLE t1 add spatial index idx3(g3);
--#
-- source: suite/gis/t/ddl.test:160
CREATE TABLE t1 (col1 POINT SRID 4294967296);
--#
-- source: suite/gis/t/ddl.test:166
CREATE TABLE t1 (col_no_srid POINT NOT NULL,
                 col_srid_0 POINT SRID 0 NOT NULL,
                 col_srid_4326 POINT SRID 4326 NOT NULL);
--#
-- source: suite/gis/t/ddl.test:170
INSERT INTO t1 VALUES (
  ST_GeomFromText("POINT(0 0)", 0),
  ST_GeomFromText("POINT(0 0)", 0),
  ST_GeomFromText("POINT(0 0)", 4326));
--#
-- source: suite/gis/t/ddl.test:175
INSERT INTO t1 VALUES (
  ST_GeomFromText("POINT(1 1)", 4326),
  ST_GeomFromText("POINT(1 1)", 0),
  ST_GeomFromText("POINT(1 1)", 4326));
--#
-- source: suite/gis/t/ddl.test:181
ALTER TABLE t1 ADD SPATIAL INDEX idx1 (col_no_srid);
--#
-- source: suite/gis/t/ddl.test:182
ALTER TABLE t1 ADD SPATIAL INDEX idx2 (col_srid_0);
--#
-- source: suite/gis/t/ddl.test:183
ALTER TABLE t1 ADD SPATIAL INDEX idx3 (col_srid_4326);
--#
-- source: suite/gis/t/ddl.test:186
ALTER TABLE t1 DROP INDEX idx3;
--#
-- source: suite/gis/t/ddl.test:187
ALTER TABLE t1 DROP INDEX idx1;
--#
-- source: suite/gis/t/ddl.test:189
CREATE SPATIAL INDEX idx1 ON t1 (col_srid_4326);
--#
-- source: suite/gis/t/ddl.test:190
CREATE SPATIAL INDEX idx2 ON t1 (col_no_srid);
--#
-- source: suite/gis/t/ddl.test:191
CREATE SPATIAL INDEX idx3 ON t1 (col_srid_0);
--#
-- source: suite/gis/t/ddl.test:194
DROP INDEX idx2 ON t1;
--#
-- source: suite/gis/t/ddl.test:195
DROP INDEX idx3 ON t1;
--#
-- source: suite/gis/t/ddl.test:199
CREATE TABLE t1 (col_no_srid POINT NOT NULL,
                 col_srid_0 POINT SRID 0 NOT NULL,
                 col_srid_4326 POINT SRID 4326 NOT NULL,
                 SPATIAL INDEX idx1 (col_no_srid),
                 SPATIAL INDEX idx2 (col_srid_0),
                 SPATIAL INDEX idx3 (col_srid_4326));
--#
-- source: suite/gis/t/ddl.test:226
CREATE TABLE t1 (col1 POINT NOT NULL SRID 4326,
                 SPATIAL INDEX idx1 (col1));
--#
-- source: suite/gis/t/ddl.test:230
ALTER TABLE t1 CHANGE COLUMN col1 col1 POINT NOT NULL SRID 0;
--#
-- source: suite/gis/t/ddl.test:232
ALTER TABLE t1 CHANGE COLUMN col1 col1 POINT NOT NULL;
--#
-- source: suite/gis/t/ddl.test:235
ALTER TABLE t1 CHANGE COLUMN col1 col1 POINT NOT NULL SRID 0, ALGORITHM=INPLACE;
--#
-- source: suite/gis/t/ddl.test:237
ALTER TABLE t1 CHANGE COLUMN col1 col1 POINT NOT NULL, ALGORITHM=INPLACE;
--#
-- source: suite/gis/t/ddl.test:240
ALTER TABLE t1 CHANGE COLUMN col1 col1 POINT NOT NULL SRID 0, ALGORITHM=COPY;
--#
-- source: suite/gis/t/ddl.test:242
ALTER TABLE t1 CHANGE COLUMN col1 col1 POINT NOT NULL, ALGORITHM=COPY;
--#
-- source: suite/gis/t/ddl.test:245
ALTER TABLE t1 CHANGE COLUMN col1 col1 POINT NOT NULL SRID 0, ALGORITHM=DEFAULT;
--#
-- source: suite/gis/t/ddl.test:247
ALTER TABLE t1 CHANGE COLUMN col1 col1 POINT NOT NULL, ALGORITHM=DEFAULT;
--#
-- source: suite/gis/t/ddl.test:250
ALTER TABLE t1 CHANGE COLUMN col1 col2 POINT NOT NULL SRID 0;
--#
-- source: suite/gis/t/ddl.test:252
ALTER TABLE t1 CHANGE COLUMN col1 col2 POINT NOT NULL;
--#
-- source: suite/gis/t/ddl.test:259
CREATE TABLE t1 (
  col_no_srid POINT NOT NULL,
  col_srid_0 POINT NOT NULL SRID 0,
  col_srid_4326 POINT NOT NULL SRID 4326);
--#
-- source: suite/gis/t/ddl.test:264
INSERT INTO t1 (col_no_srid, col_srid_0, col_srid_4326) VALUES (
  ST_GeomFromText('POINT(0 0)'),
  ST_GeomFromText('POINT(0 0)', 0),
  ST_GeomFromText('POINT(0 0)', 4326));
--#
-- source: suite/gis/t/ddl.test:269
INSERT INTO t1 (col_no_srid, col_srid_0, col_srid_4326) VALUES (
  ST_GeomFromText('POINT(0 0)', 4326),
  ST_GeomFromText('POINT(0 0)', 0),
  ST_GeomFromText('POINT(0 0)', 4326));
--#
-- source: suite/gis/t/ddl.test:277
ALTER TABLE t1 CHANGE COLUMN col_srid_4326 col_srid_2000 POINT NOT NULL SRID 2000;
--#
-- source: suite/gis/t/ddl.test:283
INSERT INTO t1 (col_no_srid, col_srid_0, col_srid_2000) VALUES (
  ST_GeomFromText('POINT(0 0)'),
  ST_GeomFromText('POINT(0 0)', 0),
  ST_GeomFromText('POINT(0 0)', 2000));
--#
-- source: suite/gis/t/ddl.test:288
INSERT INTO t1 (col_no_srid, col_srid_0, col_srid_2000) VALUES (
  ST_GeomFromText('POINT(0 0)', 4326),
  ST_GeomFromText('POINT(0 0)', 0),
  ST_GeomFromText('POINT(0 0)', 2000));
--#
-- source: suite/gis/t/ddl.test:294
CREATE SPATIAL INDEX idx_2000 ON t1 (col_srid_2000);
--#
-- source: suite/gis/t/ddl.test:306
SELECT
  ST_AsText(col_no_srid),
  ST_AsText(col_srid_0),
  ST_AsText(col_srid_2000),
  ST_AsText(col_srid_4326_generated),
  ST_SRID(col_no_srid),
  ST_SRID(col_srid_0),
  ST_SRID(col_srid_2000),
  ST_SRID(col_srid_4326_generated)
FROM t1;
--#
-- source: suite/gis/t/ddl.test:319
CREATE INDEX idx_4326_generated ON t1 (col_srid_4326_generated);
--#
-- source: suite/gis/t/ddl.test:321
INSERT INTO t1 (col_no_srid, col_srid_0, col_srid_2000) VALUES (
  ST_GeomFromText('POINT(1 1)', 4326),
  ST_GeomFromText('POINT(1 1)', 0),
  ST_GeomFromText('POINT(1 1)', 2000));
--#
-- source: suite/gis/t/ddl.test:328
ALTER TABLE t1 CHANGE COLUMN col_srid_2000 col_srid_2000 POINT NOT NULL SRID 4326;
--#
-- source: suite/gis/t/ddl.test:331
DROP INDEX idx_2000 ON t1;
--#
-- source: suite/gis/t/ddl.test:345
INSERT INTO t1 (col_no_srid, col_srid_0, col_srid_2000) VALUES (
  ST_GeomFromText('POINT(1 1)'),
  ST_GeomFromText('POINT(1 1)', 0),
  ST_GeomFromText('POINT(1 1)', 2000));
--#
-- source: suite/gis/t/ddl.test:350
INSERT INTO t1 (col_no_srid, col_srid_0, col_srid_2000) VALUES (
  ST_GeomFromText('POINT(1 1)'),
  ST_GeomFromText('POINT(1 1)', 0),
  ST_GeomFromText('POINT(1 1)', 4326));
--#
-- source: suite/gis/t/ddl.test:355
ALTER TABLE t1 CHANGE COLUMN col_srid_2000 col_srid_2000 POINT NOT NULL;
--#
-- source: suite/gis/t/ddl.test:375
CREATE SPATIAL INDEX idx_0 ON t1 (col_srid_0);
--#
-- source: suite/gis/t/ddl.test:380
ALTER TABLE t1 DROP COLUMN col_srid_4326_generated;
--#
-- source: suite/gis/t/ddl.test:406
CREATE TABLE t1 (
    g1 POINT NOT NULL
  , g2 POINT NOT NULL
  , g3 POINT NOT NULL SRID 0
  , SPATIAL INDEX idx1 (g1)
  , SPATIAL INDEX idx2 (g2)
  , SPATIAL INDEX idx3 (g3));
--#
-- source: suite/gis/t/ddl.test:419
CREATE SPATIAL INDEX idx1 ON t1 (g1);
--#
-- source: suite/gis/t/ddl.test:420
CREATE SPATIAL INDEX idx2 ON t1 (g2);
--#
-- source: suite/gis/t/ddl.test:421
CREATE SPATIAL INDEX idx3 ON t1 (g3);
--#
-- source: suite/gis/t/ddl.test:428
ALTER TABLE t1 ADD SPATIAL INDEX idx1 (g1);
--#
-- source: suite/gis/t/ddl.test:429
ALTER TABLE t1 ADD SPATIAL INDEX idx2 (g2);
--#
-- source: suite/gis/t/ddl.test:430
ALTER TABLE t1 ADD SPATIAL INDEX idx3 (g3);
--#
-- source: suite/gis/t/ddl.test:440
CREATE TABLE t1 (col1 POINT SRID 4326, col2 POINT SRID 1000000000);
--#
-- source: suite/gis/t/ddl.test:443
SELECT COUNT(*) AS should_be_zero FROM performance_schema.metadata_locks
WHERE OBJECT_TYPE = 'SRID';
--#
-- source: suite/gis/t/ddl.test:448
CREATE TABLE t1 (col1 POINT SRID 4326) ENGINE = "foo";
--#
-- source: suite/gis/t/ddl.test:457
ALTER TABLE t1 ADD COLUMN col2 POINT SRID 1000000000;
--#
-- source: suite/gis/t/geohash_functions.test:17
SELECT ST_LONGFROMGEOHASH("0");
--#
-- source: suite/gis/t/geohash_functions.test:19
SELECT ST_LONGFROMGEOHASH("z");
--#
-- source: suite/gis/t/geohash_functions.test:21
SELECT ST_LONGFROMGEOHASH("0z");
--#
-- source: suite/gis/t/geohash_functions.test:23
SELECT ST_LONGFROMGEOHASH("upbp");
--#
-- source: suite/gis/t/geohash_functions.test:25
SELECT ST_LONGFROMGEOHASH("h000");
--#
-- source: suite/gis/t/geohash_functions.test:27
SELECT ST_LONGFROMGEOHASH("s000");
--#
-- source: suite/gis/t/geohash_functions.test:29
SELECT ST_LONGFROMGEOHASH("0123456789");
--#
-- source: suite/gis/t/geohash_functions.test:31
SELECT ST_LONGFROMGEOHASH("9876543210");
--#
-- source: suite/gis/t/geohash_functions.test:33
SELECT ST_LONGFROMGEOHASH("bcdefghjkmnpqrstuvwxyz");
--#
-- source: suite/gis/t/geohash_functions.test:35
SELECT ST_LONGFROMGEOHASH("zyxwvutsrqpnmkjhgfedcb");
--#
-- source: suite/gis/t/geohash_functions.test:37
SELECT ST_LONGFROMGEOHASH("zzzzzzzzzzzzzzzzzzzz");
--#
-- source: suite/gis/t/geohash_functions.test:39
SELECT ST_LONGFROMGEOHASH("pbpbpbpbpbpbpbpbpbpb");
--#
-- source: suite/gis/t/geohash_functions.test:41
SELECT ST_LONGFROMGEOHASH("bpbpbpbpbpbpbpbpbpbp");
--#
-- source: suite/gis/t/geohash_functions.test:43
SELECT ST_LONGFROMGEOHASH("00000000000000000000");
--#
-- source: suite/gis/t/geohash_functions.test:45
SELECT ST_LONGFROMGEOHASH("rzzzzzzzzzzzzzzzzzzz");
--#
-- source: suite/gis/t/geohash_functions.test:47
SELECT ST_LONGFROMGEOHASH("2pbpbpbpbpbpbpbpbpbp");
--#
-- source: suite/gis/t/geohash_functions.test:49
SELECT ST_LONGFROMGEOHASH("7zzzzzzzzzzzzzzzzzzz");
--#
-- source: suite/gis/t/geohash_functions.test:51
SELECT ST_LONGFROMGEOHASH("gzzzzzzzzzzzzzzzzzzz");
--#
-- source: suite/gis/t/geohash_functions.test:53
SELECT ST_LONGFROMGEOHASH("5bpbpbpbpbpbpbpbpbpb");
--#
-- source: suite/gis/t/geohash_functions.test:55
SELECT ST_LONGFROMGEOHASH("0000000000zzzzzzzzzz");
--#
-- source: suite/gis/t/geohash_functions.test:57
SELECT ST_LONGFROMGEOHASH("zzzzzzzzzz0000000000");
--#
-- source: suite/gis/t/geohash_functions.test:59
SELECT ST_LONGFROMGEOHASH("s000000001z7wsg7zzm6");
--#
-- source: suite/gis/t/geohash_functions.test:61
SELECT ST_LONGFROMGEOHASH("kpbpbpbpbnpkqe5kpbtm");
--#
-- source: suite/gis/t/geohash_functions.test:63
SELECT ST_LONGFROMGEOHASH("ebpbpbpbpcbe9kuebp6d");
--#
-- source: suite/gis/t/geohash_functions.test:65
SELECT ST_LONGFROMGEOHASH("7zzzzzzzzy0s37hs00dt");
--#
-- source: suite/gis/t/geohash_functions.test:67
SELECT ST_LONGFROMGEOHASH("tzzzzzzzzzzzzzzzzzzz");
--#
-- source: suite/gis/t/geohash_functions.test:69
SELECT ST_LONGFROMGEOHASH("jzzzzzzzzzzzzzzzzzzz");
--#
-- source: suite/gis/t/geohash_functions.test:71
SELECT ST_LONGFROMGEOHASH("9zzzzzzzzzzzzzzzzzzz");
--#
-- source: suite/gis/t/geohash_functions.test:73
SELECT ST_LONGFROMGEOHASH("1zzzzzzzzzzzzzzzzzzz");
--#
-- source: suite/gis/t/geohash_functions.test:75
SELECT ST_LONGFROMGEOHASH("ypzpgxczbzurypzpgxcz");
--#
-- source: suite/gis/t/geohash_functions.test:77
SELECT ST_LONGFROMGEOHASH("czbzurypzpgxczbzuryp");
--#
-- source: suite/gis/t/geohash_functions.test:79
SELECT ST_LONGFROMGEOHASH("0z0z0z0z0z0z0z0z0z0z0z0z0z0z0z0z");
--#
-- source: suite/gis/t/geohash_functions.test:81
SELECT ST_LONGFROMGEOHASH("0123456789bcdefghjkmnpqrstuvwxyz");
--#
-- source: suite/gis/t/geohash_functions.test:83
SELECT ST_LONGFROMGEOHASH("0123456789BCDEFGHJKMNPQRSTUVWXYZ");
--#
-- source: suite/gis/t/geohash_functions.test:85
SELECT ST_LONGFROMGEOHASH("zyxwvutsrqpnmkjhgfedcb9876543210");
--#
-- source: suite/gis/t/geohash_functions.test:87
SELECT ST_LONGFROMGEOHASH("ZYXWVUTSRQPNMKJHGFEDCB9876543210");
--#
-- source: suite/gis/t/geohash_functions.test:89
SELECT ST_LONGFROMGEOHASH("1e1");
--#
-- source: suite/gis/t/geohash_functions.test:91
SELECT ST_LONGFROMGEOHASH("100");
--#
-- source: suite/gis/t/geohash_functions.test:93
SELECT ST_LONGFROMGEOHASH(CAST(100 AS CHAR));
--#
-- source: suite/gis/t/geohash_functions.test:95
SELECT ST_LONGFROMGEOHASH("10111000110001111001");
--#
-- source: suite/gis/t/geohash_functions.test:97
SELECT ST_LONGFROMGEOHASH("11111111111111111111");
--#
-- source: suite/gis/t/geohash_functions.test:99
SELECT ST_LONGFROMGEOHASH("99999999999999999999");
--#
-- source: suite/gis/t/geohash_functions.test:101
SELECT ST_LONGFROMGEOHASH(NULL);
--#
-- source: suite/gis/t/geohash_functions.test:103
SELECT ST_LONGFROMGEOHASH(null);
--#
-- source: suite/gis/t/geohash_functions.test:108
SELECT ST_LONGFROMGEOHASH("0123a45");
--#
-- source: suite/gis/t/geohash_functions.test:111
SELECT ST_LONGFROMGEOHASH("xyzi");
--#
-- source: suite/gis/t/geohash_functions.test:114
SELECT ST_LONGFROMGEOHASH("zyxLwv");
--#
-- source: suite/gis/t/geohash_functions.test:117
SELECT ST_LONGFROMGEOHASH("bcdjo");
--#
-- source: suite/gis/t/geohash_functions.test:120
SELECT ST_LONGFROMGEOHASH("zyx**wv");
--#
-- source: suite/gis/t/geohash_functions.test:123
SELECT ST_LONGFROMGEOHASH("1 2 3 4");
--#
-- source: suite/gis/t/geohash_functions.test:126
SELECT ST_LONGFROMGEOHASH("1''2345");
--#
-- source: suite/gis/t/geohash_functions.test:129
SELECT ST_LONGFROMGEOHASH("12.345");
--#
-- source: suite/gis/t/geohash_functions.test:132
SELECT ST_LONGFROMGEOHASH("   ");
--#
-- source: suite/gis/t/geohash_functions.test:135
SELECT ST_LONGFROMGEOHASH("NULL");
--#
-- source: suite/gis/t/geohash_functions.test:141
SELECT ST_LONGFROMGEOHASH("-100");
--#
-- source: suite/gis/t/geohash_functions.test:144
SELECT ST_LONGFROMGEOHASH("");
--#
-- source: suite/gis/t/geohash_functions.test:147
SELECT ST_LONGFROMGEOHASH(9876543210);
--#
-- source: suite/gis/t/geohash_functions.test:150
SELECT ST_LONGFROMGEOHASH(0123456789);
--#
-- source: suite/gis/t/geohash_functions.test:153
SELECT ST_LONGFROMGEOHASH(1e1);
--#
-- source: suite/gis/t/geohash_functions.test:156
SELECT ST_LONGFROMGEOHASH(CAST("012" AS BINARY));
--#
-- source: suite/gis/t/geohash_functions.test:159
SELECT ST_LONGFROMGEOHASH();
--#
-- source: suite/gis/t/geohash_functions.test:162
SELECT ST_LONGFROMGEOHASH("123","456");
--#
-- source: suite/gis/t/geohash_functions.test:165
SELECT ST_LONGFROMGEOHASH("123",);
--#
-- source: suite/gis/t/geohash_functions.test:168
SELECT ST_LONGFROMGEOHASH(,"456");
--#
-- source: suite/gis/t/geohash_functions.test:171
SELECT ST_LONGFROMGEOHASH(,);
--#
-- source: suite/gis/t/geohash_functions.test:174
SELECT ST_LONGFROMGEOHASH("0123456"789);
--#
-- source: suite/gis/t/geohash_functions.test:177
SELECT ST_LONGFROMGEOHASH(abcdef);
--#
-- source: suite/gis/t/geohash_functions.test:181
SELECT ST_LONGFROMGEOHASH("0123456789bcdefghjkmnpqrstuvwxyz0123456789bcdefghjkm"
                          "npqrstuvwxyz0123456789bcdefghjkmnpqrstuvwxyz01234567"
                          "89bcdefghjkmnpqrstuvwxyz");
--#
-- source: suite/gis/t/geohash_functions.test:185
SELECT ST_LONGFROMGEOHASH("0123456789BCDEFGHJKMNPQRSTUVWXYZ0123456789BCDEFGHJKM"
                          "NPQRSTUVWXYZ0123456789BCDEFGHJKMNPQRSTUVWXYZ01234567"
                          "89BCDEFGHJKMNPQRSTUVWXYZ");
--#
-- source: suite/gis/t/geohash_functions.test:189
SELECT ST_LONGFROMGEOHASH("zyxwvutsrqpnmkjhgfedcb9876543210zyxwvutsrqpnmkjhgfed"
                          "cb9876543210zyxwvutsrqpnmkjhgfedcb9876543210zyxwvuts"
                          "rqpnmkjhgfedcb9876543210");
--#
-- source: suite/gis/t/geohash_functions.test:193
SELECT ST_LONGFROMGEOHASH("ZYXWVUTSRQPNMKJHGFEDCB9876543210ZYXWVUTSRQPNMKJHGFED"
                          "CB9876543210ZYXWVUTSRQPNMKJHGFEDCB9876543210ZYXWVUTS"
                          "RQPNMKJHGFEDCB9876543210");
--#
-- source: suite/gis/t/geohash_functions.test:198
CREATE TABLE geohashes  (gid INT NOT NULL PRIMARY KEY, hash_value VARCHAR(255));
--#
-- source: suite/gis/t/geohash_functions.test:199
INSERT INTO geohashes VALUES
  (1, "000000000000000000000"),
  (2, "zzzzzzzzzzzzzzzzzzzzz"),
  (3, NULL),
  (4, "s00t"),
  (5, "7zzzm"),
  (6, "s00d"),
  (7, "0"),
  (8, "z"),
  (9, "3ejh6z75ddt2d839zh2u"),
  (10, "twtsuqg3q7vh3nrbt0nn"),
  (11, "yw8s10dxddhe4s06nsph"),
  (12, "h4g4h9yrjtgzvewxm0ru"),
  (13, "9kqbredcnhq1b44ue48s"),
  (14, "1pckwjkqw3km0v6ye5d2"),
  (15, "wm313fnr92ggsysm64e6"),
  (16, "vqghx20fx6d8r5vfkbgf"),
  (17, "wvetm3u23kr9r6663k31"),
  (18, "e5t2p7sk291vpyb08pwu");
--#
-- source: suite/gis/t/geohash_functions.test:220
SELECT ST_LONGFROMGEOHASH(hash_value) FROM geohashes;
--#
-- source: suite/gis/t/geohash_functions.test:228
SELECT ST_LATFROMGEOHASH("0");
--#
-- source: suite/gis/t/geohash_functions.test:230
SELECT ST_LATFROMGEOHASH("z");
--#
-- source: suite/gis/t/geohash_functions.test:232
SELECT ST_LATFROMGEOHASH("0z");
--#
-- source: suite/gis/t/geohash_functions.test:234
SELECT ST_LATFROMGEOHASH("xbpb");
--#
-- source: suite/gis/t/geohash_functions.test:236
SELECT ST_LATFROMGEOHASH("8000");
--#
-- source: suite/gis/t/geohash_functions.test:238
SELECT ST_LATFROMGEOHASH("s000");
--#
-- source: suite/gis/t/geohash_functions.test:240
SELECT ST_LATFROMGEOHASH("0123456789");
--#
-- source: suite/gis/t/geohash_functions.test:242
SELECT ST_LATFROMGEOHASH("9876543210");
--#
-- source: suite/gis/t/geohash_functions.test:244
SELECT ST_LATFROMGEOHASH("bcdefghjkmnpqrstuvwxyz");
--#
-- source: suite/gis/t/geohash_functions.test:246
SELECT ST_LATFROMGEOHASH("zyxwvutsrqpnmkjhgfedcb");
--#
-- source: suite/gis/t/geohash_functions.test:248
SELECT ST_LATFROMGEOHASH("zzzzzzzzzzzzzzzzzzzz");
--#
-- source: suite/gis/t/geohash_functions.test:250
SELECT ST_LATFROMGEOHASH("bpbpbpbpbpbpbpbpbpbp");
--#
-- source: suite/gis/t/geohash_functions.test:252
SELECT ST_LATFROMGEOHASH("pbpbpbpbpbpbpbpbpbpb");
--#
-- source: suite/gis/t/geohash_functions.test:254
SELECT ST_LATFROMGEOHASH("00000000000000000000");
--#
-- source: suite/gis/t/geohash_functions.test:256
SELECT ST_LATFROMGEOHASH("gzzzzzzzzzzzzzzzzzzz");
--#
-- source: suite/gis/t/geohash_functions.test:258
SELECT ST_LATFROMGEOHASH("5bpbpbpbpbpbpbpbpbpb");
--#
-- source: suite/gis/t/geohash_functions.test:260
SELECT ST_LATFROMGEOHASH("7zzzzzzzzzzzzzzzzzzz");
--#
-- source: suite/gis/t/geohash_functions.test:262
SELECT ST_LATFROMGEOHASH("rzzzzzzzzzzzzzzzzzzz");
--#
-- source: suite/gis/t/geohash_functions.test:264
SELECT ST_LATFROMGEOHASH("2pbpbpbpbpbpbpbpbpbp");
--#
-- source: suite/gis/t/geohash_functions.test:266
SELECT ST_LATFROMGEOHASH("0000000000zzzzzzzzzz");
--#
-- source: suite/gis/t/geohash_functions.test:268
SELECT ST_LATFROMGEOHASH("zzzzzzzzzz0000000000");
--#
-- source: suite/gis/t/geohash_functions.test:270
SELECT ST_LATFROMGEOHASH("s000000001z7wsg7zzm6");
--#
-- source: suite/gis/t/geohash_functions.test:272
SELECT ST_LATFROMGEOHASH("ebpbpbpbpcbe9kuebp6d");
--#
-- source: suite/gis/t/geohash_functions.test:274
SELECT ST_LATFROMGEOHASH("kpbpbpbpbnpkqe5kpbtm");
--#
-- source: suite/gis/t/geohash_functions.test:276
SELECT ST_LATFROMGEOHASH("7zzzzzzzzy0s37hs00dt");
--#
-- source: suite/gis/t/geohash_functions.test:278
SELECT ST_LATFROMGEOHASH("tzzzzzzzzzzzzzzzzzzz");
--#
-- source: suite/gis/t/geohash_functions.test:280
SELECT ST_LATFROMGEOHASH("9zzzzzzzzzzzzzzzzzzz");
--#
-- source: suite/gis/t/geohash_functions.test:282
SELECT ST_LATFROMGEOHASH("jzzzzzzzzzzzzzzzzzzz");
--#
-- source: suite/gis/t/geohash_functions.test:284
SELECT ST_LATFROMGEOHASH("1zzzzzzzzzzzzzzzzzzz");
--#
-- source: suite/gis/t/geohash_functions.test:286
SELECT ST_LATFROMGEOHASH("zbzurypzpgxczbzurypz");
--#
-- source: suite/gis/t/geohash_functions.test:288
SELECT ST_LATFROMGEOHASH("5zpgxczbzurypzpgxczb");
--#
-- source: suite/gis/t/geohash_functions.test:290
SELECT ST_LATFROMGEOHASH("0z0z0z0z0z0z0z0z0z0z0z0z0z0z0z0z");
--#
-- source: suite/gis/t/geohash_functions.test:292
SELECT ST_LATFROMGEOHASH("0123456789bcdefghjkmnpqrstuvwxyz");
--#
-- source: suite/gis/t/geohash_functions.test:294
SELECT ST_LATFROMGEOHASH("0123456789BCDEFGHJKMNPQRSTUVWXYZ");
--#
-- source: suite/gis/t/geohash_functions.test:296
SELECT ST_LATFROMGEOHASH("zyxwvutsrqpnmkjhgfedcb9876543210");
--#
-- source: suite/gis/t/geohash_functions.test:298
SELECT ST_LATFROMGEOHASH("ZYXWVUTSRQPNMKJHGFEDCB9876543210");
--#
-- source: suite/gis/t/geohash_functions.test:300
SELECT ST_LATFROMGEOHASH("1e1");
--#
-- source: suite/gis/t/geohash_functions.test:302
SELECT ST_LATFROMGEOHASH("100");
--#
-- source: suite/gis/t/geohash_functions.test:304
SELECT ST_LATFROMGEOHASH(CAST(100 AS CHAR));
--#
-- source: suite/gis/t/geohash_functions.test:306
SELECT ST_LATFROMGEOHASH("10111000110001111001");
--#
-- source: suite/gis/t/geohash_functions.test:308
SELECT ST_LATFROMGEOHASH("11111111111111111111");
--#
-- source: suite/gis/t/geohash_functions.test:310
SELECT ST_LATFROMGEOHASH("99999999999999999999");
--#
-- source: suite/gis/t/geohash_functions.test:312
SELECT ST_LATFROMGEOHASH(NULL);
--#
-- source: suite/gis/t/geohash_functions.test:314
SELECT ST_LATFROMGEOHASH(null);
--#
-- source: suite/gis/t/geohash_functions.test:319
SELECT ST_LATFROMGEOHASH("0123a45");
--#
-- source: suite/gis/t/geohash_functions.test:322
SELECT ST_LATFROMGEOHASH("xyzi");
--#
-- source: suite/gis/t/geohash_functions.test:325
SELECT ST_LATFROMGEOHASH("zyxLwv");
--#
-- source: suite/gis/t/geohash_functions.test:328
SELECT ST_LATFROMGEOHASH("bcdjo");
--#
-- source: suite/gis/t/geohash_functions.test:331
SELECT ST_LATFROMGEOHASH("zyx**wv");
--#
-- source: suite/gis/t/geohash_functions.test:334
SELECT ST_LATFROMGEOHASH("1 2 3 4");
--#
-- source: suite/gis/t/geohash_functions.test:337
SELECT ST_LATFROMGEOHASH("1''2345");
--#
-- source: suite/gis/t/geohash_functions.test:340
SELECT ST_LATFROMGEOHASH("12.345");
--#
-- source: suite/gis/t/geohash_functions.test:343
SELECT ST_LATFROMGEOHASH("   ");
--#
-- source: suite/gis/t/geohash_functions.test:346
SELECT ST_LATFROMGEOHASH("NULL");
--#
-- source: suite/gis/t/geohash_functions.test:352
SELECT ST_LATFROMGEOHASH("-100");
--#
-- source: suite/gis/t/geohash_functions.test:355
SELECT ST_LATFROMGEOHASH("");
--#
-- source: suite/gis/t/geohash_functions.test:358
SELECT ST_LATFROMGEOHASH(9876543210);
--#
-- source: suite/gis/t/geohash_functions.test:361
SELECT ST_LATFROMGEOHASH(0123456789);
--#
-- source: suite/gis/t/geohash_functions.test:364
SELECT ST_LATFROMGEOHASH(1e1);
--#
-- source: suite/gis/t/geohash_functions.test:367
SELECT ST_LATFROMGEOHASH(CAST("012" AS BINARY));
--#
-- source: suite/gis/t/geohash_functions.test:370
SELECT ST_LATFROMGEOHASH();
--#
-- source: suite/gis/t/geohash_functions.test:373
SELECT ST_LATFROMGEOHASH("123","456");
--#
-- source: suite/gis/t/geohash_functions.test:376
SELECT ST_LATFROMGEOHASH("123",);
--#
-- source: suite/gis/t/geohash_functions.test:379
SELECT ST_LATFROMGEOHASH(,"456");
--#
-- source: suite/gis/t/geohash_functions.test:382
SELECT ST_LATFROMGEOHASH(,);
--#
-- source: suite/gis/t/geohash_functions.test:385
SELECT ST_LATFROMGEOHASH("0123456"789);
--#
-- source: suite/gis/t/geohash_functions.test:388
SELECT ST_LATFROMGEOHASH(abcdef);
--#
-- source: suite/gis/t/geohash_functions.test:392
SELECT ST_LATFROMGEOHASH("0123456789bcdefghjkmnpqrstuvwxyz0123456789bcdefghjkmn"
                         "pqrstuvwxyz0123456789bcdefghjkmnpqrstuvwxyz0123456789"
                         "bcdefghjkmnpqrstuvwxyz");
--#
-- source: suite/gis/t/geohash_functions.test:396
SELECT ST_LATFROMGEOHASH("0123456789BCDEFGHJKMNPQRSTUVWXYZ0123456789BCDEFGHJKMN"
                         "PQRSTUVWXYZ0123456789BCDEFGHJKMNPQRSTUVWXYZ0123456789"
                         "BCDEFGHJKMNPQRSTUVWXYZ");
--#
-- source: suite/gis/t/geohash_functions.test:400
SELECT ST_LATFROMGEOHASH("zyxwvutsrqpnmkjhgfedcb9876543210zyxwvutsrqpnmkjhgfedc"
                         "b9876543210zyxwvutsrqpnmkjhgfedcb9876543210zyxwvutsrq"
                         "pnmkjhgfedcb9876543210");
--#
-- source: suite/gis/t/geohash_functions.test:404
SELECT ST_LATFROMGEOHASH("ZYXWVUTSRQPNMKJHGFEDCB9876543210ZYXWVUTSRQPNMKJHGFEDC"
                         "B9876543210ZYXWVUTSRQPNMKJHGFEDCB9876543210ZYXWVUTSRQ"
                         "PNMKJHGFEDCB9876543210");
--#
-- source: suite/gis/t/geohash_functions.test:409
SELECT ST_LATFROMGEOHASH(hash_value) FROM geohashes;
--#
-- source: suite/gis/t/geohash_functions.test:417
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("0", 0));
--#
-- source: suite/gis/t/geohash_functions.test:419
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("z", 0));
--#
-- source: suite/gis/t/geohash_functions.test:421
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("0z", 0));
--#
-- source: suite/gis/t/geohash_functions.test:423
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("xbpb", 0));
--#
-- source: suite/gis/t/geohash_functions.test:425
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("8000", 0));
--#
-- source: suite/gis/t/geohash_functions.test:427
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("s000", 0));
--#
-- source: suite/gis/t/geohash_functions.test:429
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("0123456789", 0));
--#
-- source: suite/gis/t/geohash_functions.test:431
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("9876543210", 0));
--#
-- source: suite/gis/t/geohash_functions.test:433
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("bcdefghjkmnpqrstuvwxyz", 0));
--#
-- source: suite/gis/t/geohash_functions.test:435
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("zyxwvutsrqpnmkjhgfedcb", 0));
--#
-- source: suite/gis/t/geohash_functions.test:437
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("zzzzzzzzzzzzzzzzzzzz", 0));
--#
-- source: suite/gis/t/geohash_functions.test:439
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("bpbpbpbpbpbpbpbpbpbp", 0));
--#
-- source: suite/gis/t/geohash_functions.test:441
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("pbpbpbpbpbpbpbpbpbpb", 0));
--#
-- source: suite/gis/t/geohash_functions.test:443
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("00000000000000000000", 0));
--#
-- source: suite/gis/t/geohash_functions.test:445
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("gzzzzzzzzzzzzzzzzzzz", 0));
--#
-- source: suite/gis/t/geohash_functions.test:447
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("5bpbpbpbpbpbpbpbpbpb", 0));
--#
-- source: suite/gis/t/geohash_functions.test:449
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("7zzzzzzzzzzzzzzzzzzz", 0));
--#
-- source: suite/gis/t/geohash_functions.test:451
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("rzzzzzzzzzzzzzzzzzzz", 0));
--#
-- source: suite/gis/t/geohash_functions.test:453
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("2pbpbpbpbpbpbpbpbpbp", 0));
--#
-- source: suite/gis/t/geohash_functions.test:455
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("0000000000zzzzzzzzzz", 0));
--#
-- source: suite/gis/t/geohash_functions.test:457
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("zzzzzzzzzz0000000000", 0));
--#
-- source: suite/gis/t/geohash_functions.test:459
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("s000000001z7wsg7zzm6", 0));
--#
-- source: suite/gis/t/geohash_functions.test:461
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("ebpbpbpbpcbe9kuebp6d", 0));
--#
-- source: suite/gis/t/geohash_functions.test:463
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("kpbpbpbpbnpkqe5kpbtm", 0));
--#
-- source: suite/gis/t/geohash_functions.test:465
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("7zzzzzzzzy0s37hs00dt", 0));
--#
-- source: suite/gis/t/geohash_functions.test:467
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("tzzzzzzzzzzzzzzzzzzz", 0));
--#
-- source: suite/gis/t/geohash_functions.test:469
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("9zzzzzzzzzzzzzzzzzzz", 0));
--#
-- source: suite/gis/t/geohash_functions.test:471
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("jzzzzzzzzzzzzzzzzzzz", 0));
--#
-- source: suite/gis/t/geohash_functions.test:473
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("1zzzzzzzzzzzzzzzzzzz", 0));
--#
-- source: suite/gis/t/geohash_functions.test:475
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("zbzurypzpgxczbzurypz", 0));
--#
-- source: suite/gis/t/geohash_functions.test:477
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("5zpgxczbzurypzpgxczb", 0));
--#
-- source: suite/gis/t/geohash_functions.test:479
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("0z0z0z0z0z0z0z0z0z0z0z0z0z0z0z0z", 0));
--#
-- source: suite/gis/t/geohash_functions.test:481
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("0123456789bcdefghjkmnpqrstuvwxyz", 0));
--#
-- source: suite/gis/t/geohash_functions.test:483
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("0123456789BCDEFGHJKMNPQRSTUVWXYZ", 0));
--#
-- source: suite/gis/t/geohash_functions.test:485
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("zyxwvutsrqpnmkjhgfedcb9876543210", 0));
--#
-- source: suite/gis/t/geohash_functions.test:487
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("ZYXWVUTSRQPNMKJHGFEDCB9876543210", 0));
--#
-- source: suite/gis/t/geohash_functions.test:489
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("1e1", " "));
--#
-- source: suite/gis/t/geohash_functions.test:491
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("100", "    0"));
--#
-- source: suite/gis/t/geohash_functions.test:493
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH(CAST(100 AS CHAR), 0));
--#
-- source: suite/gis/t/geohash_functions.test:495
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("10111000110001111001", "0"));
--#
-- source: suite/gis/t/geohash_functions.test:497
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("11111111111111111111", 0));
--#
-- source: suite/gis/t/geohash_functions.test:499
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("99999999999999999999", 0));
--#
-- source: suite/gis/t/geohash_functions.test:501
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("00000000000000000000", " ***** "));
--#
-- source: suite/gis/t/geohash_functions.test:503
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("00000000000000000000", " 0 "));
--#
-- source: suite/gis/t/geohash_functions.test:505
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("zzzzzzzzzzzzzzzzzzzz", (CAST(0 AS CHAR))));
--#
-- source: suite/gis/t/geohash_functions.test:507
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH(NULL, 0));
--#
-- source: suite/gis/t/geohash_functions.test:509
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH(null, 0));
--#
-- source: suite/gis/t/geohash_functions.test:511
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("tzzzzzzzzzzzzzzzzzzz", NULL));
--#
-- source: suite/gis/t/geohash_functions.test:513
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("9zzzzzzzzzzzzzzzzzzz", null));
--#
-- source: suite/gis/t/geohash_functions.test:518
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("0123a45", 0));
--#
-- source: suite/gis/t/geohash_functions.test:521
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("xyzi", 0));
--#
-- source: suite/gis/t/geohash_functions.test:524
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("zyxLwv", 0));
--#
-- source: suite/gis/t/geohash_functions.test:527
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("bcdjo", 0));
--#
-- source: suite/gis/t/geohash_functions.test:530
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("zyx**wv", 0));
--#
-- source: suite/gis/t/geohash_functions.test:533
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("1 2 3 4", 0));
--#
-- source: suite/gis/t/geohash_functions.test:536
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("1''2345", 0));
--#
-- source: suite/gis/t/geohash_functions.test:539
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("12.345", 0));
--#
-- source: suite/gis/t/geohash_functions.test:542
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("   ", 0));
--#
-- source: suite/gis/t/geohash_functions.test:545
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("NULL", 0));
--#
-- source: suite/gis/t/geohash_functions.test:551
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("-100", 0));
--#
-- source: suite/gis/t/geohash_functions.test:554
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("", 2000));
--#
-- source: suite/gis/t/geohash_functions.test:557
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH(9876543210, 0));
--#
-- source: suite/gis/t/geohash_functions.test:560
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH(0123456789, 0));
--#
-- source: suite/gis/t/geohash_functions.test:563
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH(1e1, 0));
--#
-- source: suite/gis/t/geohash_functions.test:566
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH(CAST("012" AS BINARY), 0));
--#
-- source: suite/gis/t/geohash_functions.test:569
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("zzzzzzzzzzzzzzzzzzzz", (CAST(0 AS BINARY))));
--#
-- source: suite/gis/t/geohash_functions.test:572
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("zzzzzzzzzzzzzzzzzzzz", 4294967296));
--#
-- source: suite/gis/t/geohash_functions.test:575
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("bpbpbpbpbpbpbpbpbpbp", 10000000000));
--#
-- source: suite/gis/t/geohash_functions.test:578
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("pbpbpbpbpbpbpbpbpbpb", 4294967295000));
--#
-- source: suite/gis/t/geohash_functions.test:581
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("gzzzzzzzzzzzzzzzzzzz", -1));
--#
-- source: suite/gis/t/geohash_functions.test:584
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("5bpbpbpbpbpbpbpbpbpb", -1024));
--#
-- source: suite/gis/t/geohash_functions.test:587
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("7zzzzzzzzzzzzzzzzzzz", -04294967295));
--#
-- source: suite/gis/t/geohash_functions.test:590
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("00000000000000000000", "4294967296"));
--#
-- source: suite/gis/t/geohash_functions.test:593
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("00000000000000000000", "10000000000"));
--#
-- source: suite/gis/t/geohash_functions.test:596
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("00000000000000000000", "-1"));
--#
-- source: suite/gis/t/geohash_functions.test:599
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("00000000000000000000", "-1024"));
--#
-- source: suite/gis/t/geohash_functions.test:602
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("123",));
--#
-- source: suite/gis/t/geohash_functions.test:605
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH(,"456"));
--#
-- source: suite/gis/t/geohash_functions.test:608
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH(,));
--#
-- source: suite/gis/t/geohash_functions.test:611
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("0123456"789));
--#
-- source: suite/gis/t/geohash_functions.test:614
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("7zzzzzzzzzzzzzzzzzzz", ****));
--#
-- source: suite/gis/t/geohash_functions.test:617
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("zzzzzzzzzzzzzzzzzzzz"));
--#
-- source: suite/gis/t/geohash_functions.test:620
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH());
--#
-- source: suite/gis/t/geohash_functions.test:623
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH(abcdef));
--#
-- source: suite/gis/t/geohash_functions.test:626
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH((1, 1), 1));
--#
-- source: suite/gis/t/geohash_functions.test:630
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("0123456789bcdefghjkmnpqrstuvwxyz0123456789bc"
                                     "defghjkmnpqrstuvwxyz0123456789bcdefghjkmnpqr"
                                     "stuvwxyz0123456789bcdefghjkmnpqrstuvwxyz", 0));
--#
-- source: suite/gis/t/geohash_functions.test:634
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("0123456789BCDEFGHJKMNPQRSTUVWXYZ0123456789BC"
                                     "DEFGHJKMNPQRSTUVWXYZ0123456789BCDEFGHJKMNPQR"
                                     "STUVWXYZ0123456789BCDEFGHJKMNPQRSTUVWXYZ", 0));
--#
-- source: suite/gis/t/geohash_functions.test:638
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("zyxwvutsrqpnmkjhgfedcb9876543210zyxwvutsrqpn"
                                     "mkjhgfedcb9876543210zyxwvutsrqpnmkjhgfedcb98"
                                     "76543210zyxwvutsrqpnmkjhgfedcb9876543210", 0));
--#
-- source: suite/gis/t/geohash_functions.test:642
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("ZYXWVUTSRQPNMKJHGFEDCB9876543210ZYXWVUTSRQPN"
                                     "MKJHGFEDCB9876543210ZYXWVUTSRQPNMKJHGFEDCB98"
                                     "76543210ZYXWVUTSRQPNMKJHGFEDCB9876543210", 0));
--#
-- source: suite/gis/t/geohash_functions.test:646
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("0123456789bcdefghjkmnpqrstuvwxyz0123456789bc"
                                     "defghjkmnpqrstuvwxyz0123456789bcdefghjkmnpqr"
                                     "stuvwxyz0123456789bcdefghjkmnpqrstuvwxyz0123"
                                     "456789bcdefghjkmnpqrstuvwxyz0123456789bcdefg"
                                     "hjkmnpqrstuvwxyz0123456789bcdefghjkmnpqrstuv"
                                     "wxyz01234567890123456789bcdefghjkmnpqrstuvwx"
                                     "yz0123456789bcdefghjkmnpqrstuvwxyz0123456789"
                                     "bcdefghjkmnpqrstuvwxyz0123456789bcdefghjkmnp"
                                     "qrstuvwxyz0123456789bcdefghjkmnpqrstuvwxyz01"
                                     "23456789bcdefghjkmnpqrstuvwxyz0123456789bcde"
                                     "fghjkmnpqrstuvwxyz", 4326));
--#
-- source: suite/gis/t/geohash_functions.test:659
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH(hash_value,0)) FROM geohashes;
--#
-- source: suite/gis/t/geohash_functions.test:662
CREATE TABLE t1 AS SELECT ST_POINTFROMGEOHASH("0123", 4326);
--#
-- source: suite/gis/t/geohash_functions.test:663
EXPLAIN t1;
--#
-- source: suite/gis/t/geohash_functions.test:672
SELECT ST_GEOHASH(0,0,1);
--#
-- source: suite/gis/t/geohash_functions.test:674
SELECT ST_GEOHASH(180,0,20);
--#
-- source: suite/gis/t/geohash_functions.test:676
SELECT ST_GEOHASH(-180,0,20);
--#
-- source: suite/gis/t/geohash_functions.test:678
SELECT ST_GEOHASH(0,90,20);
--#
-- source: suite/gis/t/geohash_functions.test:680
SELECT ST_GEOHASH(0,-90,20);
--#
-- source: suite/gis/t/geohash_functions.test:682
SELECT ST_GEOHASH(180,90,20);
--#
-- source: suite/gis/t/geohash_functions.test:684
SELECT ST_GEOHASH(180,-90,20);
--#
-- source: suite/gis/t/geohash_functions.test:686
SELECT ST_GEOHASH(-180,90,20);
--#
-- source: suite/gis/t/geohash_functions.test:688
SELECT ST_GEOHASH(-180,-90,20);
--#
-- source: suite/gis/t/geohash_functions.test:690
SELECT ST_GEOHASH(100,45,5);
--#
-- source: suite/gis/t/geohash_functions.test:692
SELECT ST_GEOHASH(100,-45,10);
--#
-- source: suite/gis/t/geohash_functions.test:694
SELECT ST_GEOHASH(-100,45,+50);
--#
-- source: suite/gis/t/geohash_functions.test:696
SELECT ST_GEOHASH(0.0001,0.0001,10);
--#
-- source: suite/gis/t/geohash_functions.test:698
SELECT ST_GEOHASH(0.0001,-0.0001,30);
--#
-- source: suite/gis/t/geohash_functions.test:700
SELECT ST_GEOHASH(-0.0001,0.0001,90);
--#
-- source: suite/gis/t/geohash_functions.test:702
SELECT ST_GEOHASH(-0.0001,-0.0001,100);
--#
-- source: suite/gis/t/geohash_functions.test:704
SELECT ST_GEOHASH("",90,10);
--#
-- source: suite/gis/t/geohash_functions.test:706
SELECT ST_GEOHASH(0,"90",10);
--#
-- source: suite/gis/t/geohash_functions.test:708
SELECT ST_GEOHASH("0","0",10);
--#
-- source: suite/gis/t/geohash_functions.test:710
SELECT ST_GEOHASH(180,90,"20");
--#
-- source: suite/gis/t/geohash_functions.test:712
SELECT ST_GEOHASH("180","90","20");
--#
-- source: suite/gis/t/geohash_functions.test:714
SELECT ST_GEOHASH("***",90,"20");
--#
-- source: suite/gis/t/geohash_functions.test:716
SELECT ST_GEOHASH(180,"***",20);
--#
-- source: suite/gis/t/geohash_functions.test:718
SELECT ST_GEOHASH("abcd",90,20);
--#
-- source: suite/gis/t/geohash_functions.test:720
SELECT ST_GEOHASH(180,"abcd",25-5);
--#
-- source: suite/gis/t/geohash_functions.test:722
SELECT ST_GEOHASH(NULL,90,10);
--#
-- source: suite/gis/t/geohash_functions.test:724
SELECT ST_GEOHASH(180,NULL,10);
--#
-- source: suite/gis/t/geohash_functions.test:726
SELECT ST_GEOHASH(180,90,NULL);
--#
-- source: suite/gis/t/geohash_functions.test:728
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('POINT(0 0)'),10);
--#
-- source: suite/gis/t/geohash_functions.test:730
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('POINT(180 0)'),20);
--#
-- source: suite/gis/t/geohash_functions.test:732
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('POINT(-180 0)'),25);
--#
-- source: suite/gis/t/geohash_functions.test:734
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('POINT(0 90)'),30);
--#
-- source: suite/gis/t/geohash_functions.test:736
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('POINT(0 -90)'),35);
--#
-- source: suite/gis/t/geohash_functions.test:738
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('POINT(180 90)'),40);
--#
-- source: suite/gis/t/geohash_functions.test:740
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('POINT(180 -90)'),45);
--#
-- source: suite/gis/t/geohash_functions.test:742
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('POINT(-180 90)'),50);
--#
-- source: suite/gis/t/geohash_functions.test:744
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('POINT(-180 -90)'),55);
--#
-- source: suite/gis/t/geohash_functions.test:746
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('POINT(100 45)'),60);
--#
-- source: suite/gis/t/geohash_functions.test:748
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('POINT(100 -45)'),65);
--#
-- source: suite/gis/t/geohash_functions.test:750
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('POINT(-100 45)'),70);
--#
-- source: suite/gis/t/geohash_functions.test:752
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('POINT(-100 -45)'),75);
--#
-- source: suite/gis/t/geohash_functions.test:754
SELECT ST_GEOHASH(ST_GEOMFROMWKB(ST_ASWKB(ST_GEOMFROMTEXT('POINT(0.0001 0.0001)'))),80);
--#
-- source: suite/gis/t/geohash_functions.test:756
SELECT ST_GEOHASH(ST_GEOMFROMWKB(ST_ASWKB(ST_GEOMFROMTEXT('POINT(0.0001 -0.0001)'))),85);
--#
-- source: suite/gis/t/geohash_functions.test:758
SELECT ST_GEOHASH(ST_GEOMFROMWKB(ST_ASWKB(ST_GEOMFROMTEXT('POINT(-0.0001 0.0001)'))),90);
--#
-- source: suite/gis/t/geohash_functions.test:760
SELECT ST_GEOHASH(ST_GEOMFROMWKB(ST_ASWKB(ST_GEOMFROMTEXT('POINT(-0.0001 -0.0001)'))),100);
--#
-- source: suite/gis/t/geohash_functions.test:762
SELECT ST_GEOHASH(ST_GEOMFROMWKB(0x010100000000000000008066400000000000805640),20);
--#
-- source: suite/gis/t/geohash_functions.test:764
SELECT ST_GEOHASH(ST_GEOMFROMWKB(0x010100000000000000008066C00000000000805640),20);
--#
-- source: suite/gis/t/geohash_functions.test:766
SELECT ST_GEOHASH(ST_GEOMFROMWKB(0x00000000014066800000000000C056800000000000),20);
--#
-- source: suite/gis/t/geohash_functions.test:768
SELECT ST_GEOHASH(ST_GEOMFROMWKB(0x0000000001C066800000000000C056800000000000),20);
--#
-- source: suite/gis/t/geohash_functions.test:770
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('POINT(0 0)'),"1");
--#
-- source: suite/gis/t/geohash_functions.test:772
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('POINT(0 0)')," 10 ");
--#
-- source: suite/gis/t/geohash_functions.test:774
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('POINT(0 0)'),"+100");
--#
-- source: suite/gis/t/geohash_functions.test:776
SELECT ST_GEOHASH(NULL,100);
--#
-- source: suite/gis/t/geohash_functions.test:778
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('POINT(-0.0001 -0.0001)'),NULL);
--#
-- source: suite/gis/t/geohash_functions.test:780
SELECT ST_GEOHASH(ST_DIFFERENCE(ST_GEOMFROMTEXT('POINT(180 90)'),ST_GEOMFROMTEXT('POINT(0 0)')),20);
--#
-- source: suite/gis/t/geohash_functions.test:782
SELECT ST_GEOHASH(ST_DIFFERENCE(ST_GEOMFROMTEXT('POINT(-180 90)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,100 100)')),20);
--#
-- source: suite/gis/t/geohash_functions.test:784
SELECT ST_GEOHASH(ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(180 -90)'),ST_GEOMFROMTEXT('POINT(180 -90)')),20);
--#
-- source: suite/gis/t/geohash_functions.test:786
SELECT ST_GEOHASH(ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(-180 -90)'),ST_GEOMFROMTEXT('POINT(-180 -90)')),20);
--#
-- source: suite/gis/t/geohash_functions.test:791
SELECT ST_GEOHASH(181,0,10);
--#
-- source: suite/gis/t/geohash_functions.test:794
SELECT ST_GEOHASH(1000,90,10);
--#
-- source: suite/gis/t/geohash_functions.test:797
SELECT ST_GEOHASH(180.0000000000001,-90,10);
--#
-- source: suite/gis/t/geohash_functions.test:800
SELECT ST_GEOHASH(-181,0,10);
--#
-- source: suite/gis/t/geohash_functions.test:803
SELECT ST_GEOHASH(-1000,90,10);
--#
-- source: suite/gis/t/geohash_functions.test:806
SELECT ST_GEOHASH(-180.0000000000001,-90,10);
--#
-- source: suite/gis/t/geohash_functions.test:809
SELECT ST_GEOHASH(0,91,10);
--#
-- source: suite/gis/t/geohash_functions.test:812
SELECT ST_GEOHASH(180,500,10);
--#
-- source: suite/gis/t/geohash_functions.test:815
SELECT ST_GEOHASH(-180,90.0000000000001,10);
--#
-- source: suite/gis/t/geohash_functions.test:818
SELECT ST_GEOHASH(0,-91,10);
--#
-- source: suite/gis/t/geohash_functions.test:821
SELECT ST_GEOHASH(180,-500,10);
--#
-- source: suite/gis/t/geohash_functions.test:824
SELECT ST_GEOHASH(-180,-90.0000000000001,10);
--#
-- source: suite/gis/t/geohash_functions.test:827
SELECT ST_GEOHASH(180,90,0);
--#
-- source: suite/gis/t/geohash_functions.test:830
SELECT ST_GEOHASH(-180,90,-1);
--#
-- source: suite/gis/t/geohash_functions.test:833
SELECT ST_GEOHASH(180,-90,-100);
--#
-- source: suite/gis/t/geohash_functions.test:836
SELECT ST_GEOHASH(-180,-90,101);
--#
-- source: suite/gis/t/geohash_functions.test:839
SELECT ST_GEOHASH(0,90,1000);
--#
-- source: suite/gis/t/geohash_functions.test:842
SELECT ST_GEOHASH("181",90,20);
--#
-- source: suite/gis/t/geohash_functions.test:845
SELECT ST_GEOHASH("-181",90,20);
--#
-- source: suite/gis/t/geohash_functions.test:848
SELECT ST_GEOHASH(180,"91",20);
--#
-- source: suite/gis/t/geohash_functions.test:851
SELECT ST_GEOHASH(180,"-91",20);
--#
-- source: suite/gis/t/geohash_functions.test:854
SELECT ST_GEOHASH(180,90,"0");
--#
-- source: suite/gis/t/geohash_functions.test:857
SELECT ST_GEOHASH(180,90,"-1");
--#
-- source: suite/gis/t/geohash_functions.test:860
SELECT ST_GEOHASH(180,90,"-100");
--#
-- source: suite/gis/t/geohash_functions.test:863
SELECT ST_GEOHASH(180,90,"101");
--#
-- source: suite/gis/t/geohash_functions.test:866
SELECT ST_GEOHASH(180,90,"1000");
--#
-- source: suite/gis/t/geohash_functions.test:869
SELECT ST_GEOHASH(180,90,"");
--#
-- source: suite/gis/t/geohash_functions.test:872
SELECT ST_GEOHASH(180,90,"****");
--#
-- source: suite/gis/t/geohash_functions.test:875
SELECT ST_GEOHASH();
--#
-- source: suite/gis/t/geohash_functions.test:878
SELECT ST_GEOHASH(1);
--#
-- source: suite/gis/t/geohash_functions.test:881
SELECT ST_GEOHASH(1,2);
--#
-- source: suite/gis/t/geohash_functions.test:884
SELECT ST_GEOHASH(-100,-45,100.1);
--#
-- source: suite/gis/t/geohash_functions.test:887
SELECT ST_GEOHASH(, ,);
--#
-- source: suite/gis/t/geohash_functions.test:890
SELECT ST_GEOHASH(1,2,);
--#
-- source: suite/gis/t/geohash_functions.test:893
SELECT ST_GEOHASH(*,0,10);
--#
-- source: suite/gis/t/geohash_functions.test:896
SELECT ST_GEOHASH(0,*,10);
--#
-- source: suite/gis/t/geohash_functions.test:899
SELECT ST_GEOHASH(0,0,*);
--#
-- source: suite/gis/t/geohash_functions.test:902
SELECT ST_GEOHASH(a,90,10);
--#
-- source: suite/gis/t/geohash_functions.test:905
SELECT ST_GEOHASH(180,p,10);
--#
-- source: suite/gis/t/geohash_functions.test:908
SELECT ST_GEOHASH(180,90,z);
--#
-- source: suite/gis/t/geohash_functions.test:911
SELECT ST_GEOHASH((CAST(180 AS DATE)),90,10);
--#
-- source: suite/gis/t/geohash_functions.test:914
SELECT ST_GEOHASH(180,(CAST(90 AS DATE)),10);
--#
-- source: suite/gis/t/geohash_functions.test:917
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('POINT(181 0)'),10);
--#
-- source: suite/gis/t/geohash_functions.test:920
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('POINT(1000 90)'),10);
--#
-- source: suite/gis/t/geohash_functions.test:923
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('POINT(180.0000000000001 -90)'),10);
--#
-- source: suite/gis/t/geohash_functions.test:926
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('POINT(-181 0)'),10);
--#
-- source: suite/gis/t/geohash_functions.test:929
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('POINT(-1000 90)'),10);
--#
-- source: suite/gis/t/geohash_functions.test:932
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('POINT(-180.0000000000001 -90)'),10);
--#
-- source: suite/gis/t/geohash_functions.test:935
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('POINT(0 91)'),10);
--#
-- source: suite/gis/t/geohash_functions.test:938
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('POINT(180 500)'),10);
--#
-- source: suite/gis/t/geohash_functions.test:941
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('POINT(-180 90.0000000000001)'),10);
--#
-- source: suite/gis/t/geohash_functions.test:944
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('POINT(0 -91)'),10);
--#
-- source: suite/gis/t/geohash_functions.test:947
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('POINT(180 -500)'),10);
--#
-- source: suite/gis/t/geohash_functions.test:950
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('POINT(-180 -90.0000000000001)'),10);
--#
-- source: suite/gis/t/geohash_functions.test:953
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('POINT(180 90)'),0);
--#
-- source: suite/gis/t/geohash_functions.test:956
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('POINT(180 -90)'),-1);
--#
-- source: suite/gis/t/geohash_functions.test:959
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('POINT(-180 90)'),-100);
--#
-- source: suite/gis/t/geohash_functions.test:962
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('POINT(-180 -90)'),101);
--#
-- source: suite/gis/t/geohash_functions.test:965
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('POINT(0 0)'),10000);
--#
-- source: suite/gis/t/geohash_functions.test:968
SELECT ST_GEOHASH(ST_GEOMFROMWKB(ST_ASWKB(ST_GEOMFROMTEXT('POINT(180 90)'))),"0");
--#
-- source: suite/gis/t/geohash_functions.test:971
SELECT ST_GEOHASH(ST_GEOMFROMWKB(ST_ASWKB(ST_GEOMFROMTEXT('POINT(180 -90)'))),"-1");
--#
-- source: suite/gis/t/geohash_functions.test:974
SELECT ST_GEOHASH(ST_GEOMFROMWKB(ST_ASWKB(ST_GEOMFROMTEXT('POINT(-180 90)'))),"-100");
--#
-- source: suite/gis/t/geohash_functions.test:977
SELECT ST_GEOHASH(ST_GEOMFROMWKB(ST_ASWKB(ST_GEOMFROMTEXT('POINT(-180 -90)'))),"101");
--#
-- source: suite/gis/t/geohash_functions.test:980
SELECT ST_GEOHASH(ST_GEOMFROMWKB(ST_ASWKB(ST_GEOMFROMTEXT('POINT(0 0)'))),"10000");
--#
-- source: suite/gis/t/geohash_functions.test:983
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('POINT(0 0)')," ");
--#
-- source: suite/gis/t/geohash_functions.test:986
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('POINT(0 0)'),"***");
--#
-- source: suite/gis/t/geohash_functions.test:989
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/geohash_functions.test:992
SELECT ST_GEOHASH(ST_GEOMFROMTEXT(),20);
--#
-- source: suite/gis/t/geohash_functions.test:995
SELECT ST_GEOHASH((ST_GEOMFROMTEXT('POINT(0 0)'),);
--#
-- source: suite/gis/t/geohash_functions.test:998
SELECT ST_GEOHASH(,10);
--#
-- source: suite/gis/t/geohash_functions.test:1001
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('POINT(0 0)'),a);
--#
-- source: suite/gis/t/geohash_functions.test:1004
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'),10);
--#
-- source: suite/gis/t/geohash_functions.test:1007
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'),10);
--#
-- source: suite/gis/t/geohash_functions.test:1010
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('MULTIPOINT(0 0,10 10)'),10);
--#
-- source: suite/gis/t/geohash_functions.test:1013
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 10),(20 20,30 30))'),10);
--#
-- source: suite/gis/t/geohash_functions.test:1016
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)))'),10);
--#
-- source: suite/gis/t/geohash_functions.test:1019
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))'),10);
--#
-- source: suite/gis/t/geohash_functions.test:1022
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('POINT(180 90)'),20.0001);
--#
-- source: suite/gis/t/geohash_functions.test:1025
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('POINT(180 90)'),(CAST(10 AS DATE)));
--#
-- source: suite/gis/t/geohash_functions.test:1028
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('POINT(180 90)'),(CAST(10 AS BINARY)));
--#
-- source: suite/gis/t/geohash_functions.test:1031
SELECT ST_GEOHASH((CAST(10 AS BINARY)),20,1);
--#
-- source: suite/gis/t/geohash_functions.test:1034
SELECT ST_GEOHASH(10,(CAST(20 AS BINARY)),1);
--#
-- source: suite/gis/t/geohash_functions.test:1037
SELECT ST_GEOHASH((CAST(10 AS BINARY)),(CAST(20 AS BINARY)),1);
--#
-- source: suite/gis/t/geohash_functions.test:1040
SELECT ST_GEOHASH(ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(180 90)'),ST_GEOMFROMTEXT('POINT(1 1)')),20);
--#
-- source: suite/gis/t/geohash_functions.test:1043
SELECT ST_GEOHASH(ST_UNION(ST_GEOMFROMTEXT('POINT(180 90)'),ST_GEOMFROMTEXT('POINT(-180 -90)')),20);
--#
-- source: suite/gis/t/geohash_functions.test:1046
SELECT ST_GEOHASH(ST_DIFFERENCE(ST_GEOMFROMTEXT('POINT(180 90)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,180 90)')),20);
--#
-- source: suite/gis/t/geohash_functions.test:1049
SELECT ST_GEOHASH(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('POINT(180 90)'),ST_GEOMFROMTEXT('POINT(0 0)')),20);
--#
-- source: suite/gis/t/geohash_functions.test:1052
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('POINT()'),20);
--#
-- source: suite/gis/t/geohash_functions.test:1055
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('POINT(1)'),20);
--#
-- source: suite/gis/t/geohash_functions.test:1058
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('POINT(1 a)'),20);
--#
-- source: suite/gis/t/geohash_functions.test:1061
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('POINT(180,90)'),20);
--#
-- source: suite/gis/t/geohash_functions.test:1070
SELECT ST_LONGFROMGEOHASH(ST_GEOHASH(180,90,20));
--#
-- source: suite/gis/t/geohash_functions.test:1072
SELECT ST_LONGFROMGEOHASH(ST_GEOHASH(180,-90,20));
--#
-- source: suite/gis/t/geohash_functions.test:1074
SELECT ST_LONGFROMGEOHASH(ST_GEOHASH(-180,90,20));
--#
-- source: suite/gis/t/geohash_functions.test:1076
SELECT ST_LONGFROMGEOHASH(ST_GEOHASH(-180,-90,20));
--#
-- source: suite/gis/t/geohash_functions.test:1078
SELECT ST_LONGFROMGEOHASH(ST_GEOHASH(180,0,20));
--#
-- source: suite/gis/t/geohash_functions.test:1080
SELECT ST_LONGFROMGEOHASH(ST_GEOHASH(-180,0,20));
--#
-- source: suite/gis/t/geohash_functions.test:1082
SELECT ST_LONGFROMGEOHASH(ST_GEOHASH(-0,0,20));
--#
-- source: suite/gis/t/geohash_functions.test:1084
SELECT ST_LONGFROMGEOHASH(ST_GEOHASH(0.10,90,20));
--#
-- source: suite/gis/t/geohash_functions.test:1086
SELECT ST_LONGFROMGEOHASH(ST_GEOHASH(100,45,20));
--#
-- source: suite/gis/t/geohash_functions.test:1088
SELECT ST_LONGFROMGEOHASH(ST_GEOHASH(179.999999,90,20));
--#
-- source: suite/gis/t/geohash_functions.test:1090
SELECT ST_LONGFROMGEOHASH(ST_GEOHASH(-179.999999,0,20));
--#
-- source: suite/gis/t/geohash_functions.test:1092
SELECT ST_LONGFROMGEOHASH(ST_GEOHASH(18*10,900/10,20));
--#
-- source: suite/gis/t/geohash_functions.test:1094
SELECT ST_LONGFROMGEOHASH(ST_GEOHASH(ST_GEOMFROMTEXT('POINT(100 10)'),10));
--#
-- source: suite/gis/t/geohash_functions.test:1096
SELECT ST_LONGFROMGEOHASH(ST_GEOHASH(ST_GEOMFROMTEXT('POINT(10 10)'),10));
--#
-- source: suite/gis/t/geohash_functions.test:1098
SELECT ST_LONGFROMGEOHASH(ST_GEOHASH(ST_GEOMFROMTEXT('POINT(-10 10)'),10));
--#
-- source: suite/gis/t/geohash_functions.test:1100
SELECT ST_LONGFROMGEOHASH(ST_GEOHASH(ST_GEOMFROMTEXT('POINT(1.000 10)'),10));
--#
-- source: suite/gis/t/geohash_functions.test:1102
SELECT ST_LONGFROMGEOHASH(ST_GEOHASH(ST_GEOMFROMTEXT('POINT(-1.000 10)'),10));
--#
-- source: suite/gis/t/geohash_functions.test:1104
SELECT ST_LONGFROMGEOHASH(ST_GEOHASH(ST_GEOMFROMTEXT('POINT(1.00101 90)'),20));
--#
-- source: suite/gis/t/geohash_functions.test:1106
SELECT ST_LONGFROMGEOHASH(ST_GEOHASH(ST_GEOMFROMTEXT('POINT(-1.00101 90)'),20));
--#
-- source: suite/gis/t/geohash_functions.test:1108
SELECT ST_LONGFROMGEOHASH(ST_GEOHASH(ST_GEOMFROMTEXT('POINT(20 20)'),10));
--#
-- source: suite/gis/t/geohash_functions.test:1113
SELECT ST_LATFROMGEOHASH(ST_GEOHASH(180,90,20));
--#
-- source: suite/gis/t/geohash_functions.test:1115
SELECT ST_LATFROMGEOHASH(ST_GEOHASH(180,-90,20));
--#
-- source: suite/gis/t/geohash_functions.test:1117
SELECT ST_LATFROMGEOHASH(ST_GEOHASH(-180,90,20));
--#
-- source: suite/gis/t/geohash_functions.test:1119
SELECT ST_LATFROMGEOHASH(ST_GEOHASH(-180,-90,20));
--#
-- source: suite/gis/t/geohash_functions.test:1121
SELECT ST_LATFROMGEOHASH(ST_GEOHASH(0,90,20));
--#
-- source: suite/gis/t/geohash_functions.test:1123
SELECT ST_LATFROMGEOHASH(ST_GEOHASH(0,-90,20));
--#
-- source: suite/gis/t/geohash_functions.test:1125
SELECT ST_LATFROMGEOHASH(ST_GEOHASH(0,-0,20));
--#
-- source: suite/gis/t/geohash_functions.test:1127
SELECT ST_LATFROMGEOHASH(ST_GEOHASH(180,0.101,20));
--#
-- source: suite/gis/t/geohash_functions.test:1129
SELECT ST_LATFROMGEOHASH(ST_GEOHASH(100,45,20));
--#
-- source: suite/gis/t/geohash_functions.test:1131
SELECT ST_LATFROMGEOHASH(ST_GEOHASH(180,89.99999990,20));
--#
-- source: suite/gis/t/geohash_functions.test:1133
SELECT ST_LATFROMGEOHASH(ST_GEOHASH(0,89.999999,20));
--#
-- source: suite/gis/t/geohash_functions.test:1135
SELECT ST_LATFROMGEOHASH(ST_GEOHASH(18*10,900/10,20));
--#
-- source: suite/gis/t/geohash_functions.test:1137
SELECT ST_LATFROMGEOHASH(ST_GEOHASH(ST_GEOMFROMTEXT('POINT(10 50)'),10));
--#
-- source: suite/gis/t/geohash_functions.test:1139
SELECT ST_LATFROMGEOHASH(ST_GEOHASH(ST_GEOMFROMTEXT('POINT(10 10)'),10));
--#
-- source: suite/gis/t/geohash_functions.test:1141
SELECT ST_LATFROMGEOHASH(ST_GEOHASH(ST_GEOMFROMTEXT('POINT(10 -10)'),10));
--#
-- source: suite/gis/t/geohash_functions.test:1143
SELECT ST_LATFROMGEOHASH(ST_GEOHASH(ST_GEOMFROMTEXT('POINT(10 1.000)'),10));
--#
-- source: suite/gis/t/geohash_functions.test:1145
SELECT ST_LATFROMGEOHASH(ST_GEOHASH(ST_GEOMFROMTEXT('POINT(10 -1.0000)'),10));
--#
-- source: suite/gis/t/geohash_functions.test:1147
SELECT ST_LATFROMGEOHASH(ST_GEOHASH(ST_GEOMFROMTEXT('POINT(180 1.00101)'),20));
--#
-- source: suite/gis/t/geohash_functions.test:1149
SELECT ST_LATFROMGEOHASH(ST_GEOHASH(ST_GEOMFROMTEXT('POINT(-100 -1.00101)'),20));
--#
-- source: suite/gis/t/geohash_functions.test:1151
SELECT ST_LATFROMGEOHASH(ST_GEOHASH(ST_GEOMFROMTEXT('POINT(20 -20)'),10));
--#
-- source: suite/gis/t/geohash_functions.test:1156
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH(ST_GEOHASH(180,90,20),0));
--#
-- source: suite/gis/t/geohash_functions.test:1158
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH(ST_GEOHASH(180,-90,20),0));
--#
-- source: suite/gis/t/geohash_functions.test:1160
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH(ST_GEOHASH(-180,90,20),0));
--#
-- source: suite/gis/t/geohash_functions.test:1162
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH(ST_GEOHASH(-180,-90,20),0));
--#
-- source: suite/gis/t/geohash_functions.test:1164
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH(ST_GEOHASH(180,0,20),0));
--#
-- source: suite/gis/t/geohash_functions.test:1166
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH(ST_GEOHASH(-180,0,20),0));
--#
-- source: suite/gis/t/geohash_functions.test:1168
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH(ST_GEOHASH(0,90,20),0));
--#
-- source: suite/gis/t/geohash_functions.test:1170
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH(ST_GEOHASH(0,-90,20),0));
--#
-- source: suite/gis/t/geohash_functions.test:1172
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH(ST_GEOHASH(0,0,20),0));
--#
-- source: suite/gis/t/geohash_functions.test:1174
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH(ST_GEOHASH(-0,0,20),0));
--#
-- source: suite/gis/t/geohash_functions.test:1176
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH(ST_GEOHASH(0,-0,20),0));
--#
-- source: suite/gis/t/geohash_functions.test:1178
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH(ST_GEOHASH(0.10,90,20),0));
--#
-- source: suite/gis/t/geohash_functions.test:1180
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH(ST_GEOHASH(100,45,20),0));
--#
-- source: suite/gis/t/geohash_functions.test:1182
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH(ST_GEOHASH(179.999999,90,20),0));
--#
-- source: suite/gis/t/geohash_functions.test:1184
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH(ST_GEOHASH(-179.999999,0,20),0));
--#
-- source: suite/gis/t/geohash_functions.test:1186
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH(ST_GEOHASH(180,89.999999,20),0));
--#
-- source: suite/gis/t/geohash_functions.test:1188
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH(ST_GEOHASH(0,-89.999999,20),0));
--#
-- source: suite/gis/t/geohash_functions.test:1190
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH(ST_GEOHASH(18*10,900/10,20),0));
--#
-- source: suite/gis/t/geohash_functions.test:1192
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH(ST_GEOHASH(ST_GEOMFROMTEXT('POINT(100 50)'),10),0));
--#
-- source: suite/gis/t/geohash_functions.test:1194
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH(ST_GEOHASH(ST_GEOMFROMTEXT('POINT(10 10)'),10),0));
--#
-- source: suite/gis/t/geohash_functions.test:1196
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH(ST_GEOHASH(ST_GEOMFROMTEXT('POINT(-10 10)'),10),0));
--#
-- source: suite/gis/t/geohash_functions.test:1198
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH(ST_GEOHASH(ST_GEOMFROMTEXT('POINT(1.000 1.00010)'),10),0));
--#
-- source: suite/gis/t/geohash_functions.test:1200
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH(ST_GEOHASH(ST_GEOMFROMTEXT('POINT(-1.000 -1.1010)'),10),0));
--#
-- source: suite/gis/t/geohash_functions.test:1202
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH(ST_GEOHASH(ST_GEOMFROMTEXT('POINT(1.00101 1.000)'),10),0));
--#
-- source: suite/gis/t/geohash_functions.test:1204
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH(ST_GEOHASH(ST_GEOMFROMTEXT('POINT(-1.00101 -1.0000)'),20),0));
--#
-- source: suite/gis/t/geohash_functions.test:1206
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH(ST_GEOHASH(ST_GEOMFROMTEXT('POINT(20 20)'),10),0));
--#
-- source: suite/gis/t/geohash_functions.test:1211
SELECT ST_GEOHASH(ST_POINTFROMGEOHASH("upbp",0),4);
--#
-- source: suite/gis/t/geohash_functions.test:1213
SELECT ST_GEOHASH(ST_POINTFROMGEOHASH("h000",0),8);
--#
-- source: suite/gis/t/geohash_functions.test:1215
SELECT ST_GEOHASH(ST_POINTFROMGEOHASH("s000",0),10);
--#
-- source: suite/gis/t/geohash_functions.test:1217
SELECT ST_GEOHASH(ST_POINTFROMGEOHASH("zzzzm",0),10);
--#
-- source: suite/gis/t/geohash_functions.test:1219
SELECT ST_GEOHASH(ST_POINTFROMGEOHASH("pbpbt",0),10);
--#
-- source: suite/gis/t/geohash_functions.test:1221
SELECT ST_GEOHASH(ST_POINTFROMGEOHASH("bpbp6",0),10);
--#
-- source: suite/gis/t/geohash_functions.test:1223
SELECT ST_GEOHASH(ST_POINTFROMGEOHASH("0000d",0),10);
--#
-- source: suite/gis/t/geohash_functions.test:1225
SELECT ST_GEOHASH(ST_POINTFROMGEOHASH("xbpbpbpbp",0),9);
--#
-- source: suite/gis/t/geohash_functions.test:1227
SELECT ST_GEOHASH(ST_POINTFROMGEOHASH("800000000",0),12);
--#
-- source: suite/gis/t/geohash_functions.test:1229
SELECT ST_GEOHASH(ST_POINTFROMGEOHASH("zzzzzzzzzzzzzzzzzzzz",0),20);
--#
-- source: suite/gis/t/geohash_functions.test:1231
SELECT ST_GEOHASH(ST_POINTFROMGEOHASH("00000000000000000000",0),20);
--#
-- source: suite/gis/t/geohash_functions.test:1233
SELECT ST_GEOHASH(ST_POINTFROMGEOHASH("pbpbpbpbpbpbpbpbpbpb",0),20);
--#
-- source: suite/gis/t/geohash_functions.test:1235
SELECT ST_GEOHASH(ST_POINTFROMGEOHASH("bpbpbpbpbpbpbpbpbpbp",0),20);
--#
-- source: suite/gis/t/geohash_functions.test:1237
SELECT ST_GEOHASH(ST_LONGFROMGEOHASH("zzzzzzzzzzzzzzzzzzzz"),ST_LATFROMGEOHASH("zzzzzzzzzzzzzzzzzzzz"),20);
--#
-- source: suite/gis/t/geohash_functions.test:1239
SELECT ST_GEOHASH(ST_LONGFROMGEOHASH("00000000000000000000"),ST_LATFROMGEOHASH("00000000000000000000"),20);
--#
-- source: suite/gis/t/geohash_functions.test:1241
SELECT ST_GEOHASH(ST_LONGFROMGEOHASH("zzzzzzzzzzzzzzzzzzzz"),ST_LATFROMGEOHASH("00000000000000000000"),20);
--#
-- source: suite/gis/t/geohash_functions.test:1243
SELECT ST_GEOHASH(ST_LONGFROMGEOHASH("00000000000000000000"),ST_LATFROMGEOHASH("zzzzzzzzzzzzzzzzzzzz"),20);
--#
-- source: suite/gis/t/geohash_functions.test:1245
SELECT ST_GEOHASH(ST_LONGFROMGEOHASH("pbpbpbpbpbpbpbpbpbpb"),ST_LATFROMGEOHASH("zzzzzzzzzzzzzzzzzzzz"),20);
--#
-- source: suite/gis/t/geohash_functions.test:1247
SELECT ST_GEOHASH(ST_LONGFROMGEOHASH("zzzzzzzzzzzzzzzzzzzz"),ST_LATFROMGEOHASH("pbpbpbpbpbpbpbpbpbpb"),20);
--#
-- source: suite/gis/t/geohash_functions.test:1249
SELECT ST_GEOHASH(ST_LONGFROMGEOHASH("zzzzzzzzzzzzzzzzzzzz"),ST_LATFROMGEOHASH("bpbpbpbpbpbpbpbpbpbp"),20);
--#
-- source: suite/gis/t/geohash_functions.test:1251
SELECT ST_GEOHASH(ST_LONGFROMGEOHASH("bpbpbpbpbpbpbpbpbpbp"),ST_LATFROMGEOHASH("zzzzzzzzzzzzzzzzzzzz"),20);
--#
-- source: suite/gis/t/geohash_functions.test:1253
SELECT ST_GEOHASH(ST_LONGFROMGEOHASH("bpbpbpbpbpbpbpbpbpbp"),ST_LATFROMGEOHASH("pbpbpbpbpbpbpbpbpbpb"),20);
--#
-- source: suite/gis/t/geohash_functions.test:1258
SELECT
  ST_LONGFROMGEOHASH(
    CAST("0123456789bcdefghjkmnpqrstuvwxyz0123456789BCDEFGHJKMNPQRSTUVWXYZ"
         AS CHAR CHARACTER SET utf8mb3) COLLATE utf8mb3_persian_ci);
--#
-- source: suite/gis/t/geohash_functions.test:1263
SELECT
  ST_LONGFROMGEOHASH(
    CAST("0123456789bcdefghjkmnpqrstuvwxyz0123456789BCDEFGHJKMNPQRSTUVWXYZ"
         AS CHAR CHARACTER SET utf8mb3) COLLATE utf8mb3_czech_ci);
--#
-- source: suite/gis/t/geohash_functions.test:1268
SELECT
  ST_LONGFROMGEOHASH(
    CAST("0123456789bcdefghjkmnpqrstuvwxyz0123456789BCDEFGHJKMNPQRSTUVWXYZ"
         AS CHAR CHARACTER SET utf8mb3) COLLATE utf8mb3_unicode_ci);
--#
-- source: suite/gis/t/geohash_functions.test:1273
SELECT
  ST_LONGFROMGEOHASH(
    CAST("0123456789bcdefghjkmnpqrstuvwxyz0123456789BCDEFGHJKMNPQRSTUVWXYZ"
         AS CHAR CHARACTER SET utf8mb3) COLLATE utf8mb3_hungarian_ci);
--#
-- source: suite/gis/t/geohash_functions.test:1278
SELECT
  ST_LONGFROMGEOHASH(
    CAST("0123456789bcdefghjkmnpqrstuvwxyz0123456789BCDEFGHJKMNPQRSTUVWXYZ"
         AS CHAR CHARACTER SET gb18030) COLLATE gb18030_unicode_520_ci);
--#
-- source: suite/gis/t/geohash_functions.test:1283
SELECT
  ST_LATFROMGEOHASH(
    CAST("0123456789bcdefghjkmnpqrstuvwxyz0123456789BCDEFGHJKMNPQRSTUVWXYZ"
         AS CHAR CHARACTER SET utf8mb3) COLLATE utf8mb3_persian_ci);
--#
-- source: suite/gis/t/geohash_functions.test:1288
SELECT
  ST_LATFROMGEOHASH(
    CAST("0123456789bcdefghjkmnpqrstuvwxyz0123456789BCDEFGHJKMNPQRSTUVWXYZ"
         AS CHAR CHARACTER SET utf8mb3) COLLATE utf8mb3_czech_ci);
--#
-- source: suite/gis/t/geohash_functions.test:1293
SELECT
  ST_LATFROMGEOHASH(
    CAST("0123456789bcdefghjkmnpqrstuvwxyz0123456789BCDEFGHJKMNPQRSTUVWXYZ"
         AS CHAR CHARACTER SET utf8mb3) COLLATE utf8mb3_unicode_ci);
--#
-- source: suite/gis/t/geohash_functions.test:1298
SELECT
  ST_LATFROMGEOHASH(
    CAST("0123456789bcdefghjkmnpqrstuvwxyz0123456789BCDEFGHJKMNPQRSTUVWXYZ"
         AS CHAR CHARACTER SET utf8mb3) COLLATE utf8mb3_hungarian_ci);
--#
-- source: suite/gis/t/geohash_functions.test:1303
SELECT
  ST_LATFROMGEOHASH(
    CAST("0123456789bcdefghjkmnpqrstuvwxyz0123456789BCDEFGHJKMNPQRSTUVWXYZ"
         AS CHAR CHARACTER SET gb18030) COLLATE gb18030_unicode_520_ci);
--#
-- source: suite/gis/t/geohash_functions.test:1308
SELECT
  ST_ASTEXT(
    ST_POINTFROMGEOHASH(
      CAST("0123456789bcdefghjkmnpqrstuvwxyz0123456789BCDEFGHJKMNPQRSTUVWXYZ"
           AS CHAR CHARACTER SET utf8mb3) COLLATE utf8mb3_persian_ci,
      4326
    )
  );
--#
-- source: suite/gis/t/geohash_functions.test:1317
SELECT
  ST_ASTEXT(
    ST_POINTFROMGEOHASH(
      CAST("0123456789bcdefghjkmnpqrstuvwxyz0123456789BCDEFGHJKMNPQRSTUVWXYZ"
           AS CHAR CHARACTER SET utf8mb3) COLLATE utf8mb3_czech_ci,
      4326
    )
  );
--#
-- source: suite/gis/t/geohash_functions.test:1326
SELECT
  ST_ASTEXT(
    ST_POINTFROMGEOHASH(
      CAST("0123456789bcdefghjkmnpqrstuvwxyz0123456789BCDEFGHJKMNPQRSTUVWXYZ"
           AS CHAR CHARACTER SET utf8mb3) COLLATE utf8mb3_unicode_ci,
      4326
    )
  );
--#
-- source: suite/gis/t/geohash_functions.test:1335
SELECT
  ST_ASTEXT(
    ST_POINTFROMGEOHASH(
      CAST("0123456789bcdefghjkmnpqrstuvwxyz0123456789BCDEFGHJKMNPQRSTUVWXYZ"
           AS CHAR CHARACTER SET utf8mb3) COLLATE utf8mb3_hungarian_ci,
      4326
    )
  );
--#
-- source: suite/gis/t/geohash_functions.test:1344
SELECT
  ST_ASTEXT(
    ST_POINTFROMGEOHASH(
      CAST("0123456789bcdefghjkmnpqrstuvwxyz0123456789BCDEFGHJKMNPQRSTUVWXYZ"
           AS CHAR CHARACTER SET gb18030) COLLATE gb18030_unicode_520_ci,
      4326
    )
  );
--#
-- source: suite/gis/t/geohash_functions.test:1358
CREATE TABLE t1 (val DOUBLE);
--#
-- source: suite/gis/t/geohash_functions.test:1359
INSERT INTO t1 (val) VALUES (12.2);
--#
-- source: suite/gis/t/geohash_functions.test:1364
SET @geohash = "01bbgcee";
--#
-- source: suite/gis/t/geohash_functions.test:1365
PREPARE stmt FROM "SELECT ST_LONGFROMGEOHASH(?)";
--#
-- source: suite/gis/t/geohash_functions.test:1366
EXECUTE stmt USING @geohash;
--#
-- source: suite/gis/t/geohash_functions.test:1368
SELECT ST_LONGFROMGEOHASH(@geohash);
--#
-- source: suite/gis/t/geohash_functions.test:1371
PREPARE stmt FROM "SELECT ST_LATFROMGEOHASH(?)";
--#
-- source: suite/gis/t/geohash_functions.test:1374
SELECT ST_LATFROMGEOHASH(@geohash);
--#
-- source: suite/gis/t/geohash_functions.test:1377
PREPARE stmt FROM "SELECT ST_ASTEXT(ST_POINTFROMGEOHASH(?, 0))";
--#
-- source: suite/gis/t/geohash_functions.test:1380
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH(@geohash, 0));
--#
-- source: suite/gis/t/geohash_functions.test:1382
SET @srid = 4326;
--#
-- source: suite/gis/t/geohash_functions.test:1383
PREPARE stmt FROM "SELECT ST_ASTEXT(ST_POINTFROMGEOHASH(\"00\", ?))";
--#
-- source: suite/gis/t/geohash_functions.test:1384
EXECUTE stmt USING @srid;
--#
-- source: suite/gis/t/geohash_functions.test:1386
SELECT ST_ASTEXT(ST_POINTFROMGEOHASH("00", @srid));
--#
-- source: suite/gis/t/geohash_functions.test:1388
SET @maxlen = 3;
--#
-- source: suite/gis/t/geohash_functions.test:1389
PREPARE stmt FROM "SELECT ST_GeoHash(POINT(10, 10), ?)";
--#
-- source: suite/gis/t/geohash_functions.test:1390
EXECUTE stmt USING @maxlen;
--#
-- source: suite/gis/t/geohash_functions.test:1392
SELECT ST_GeoHash(POINT(10, 10), @maxlen);
--#
-- source: suite/gis/t/geohash_functions.test:1395
SET @point = POINT(10, 10);
--#
-- source: suite/gis/t/geohash_functions.test:1396
PREPARE stmt FROM "SELECT ST_GeoHash(?, 10)";
--#
-- source: suite/gis/t/geohash_functions.test:1397
EXECUTE stmt USING @point;
--#
-- source: suite/gis/t/geohash_functions.test:1399
SELECT ST_GeoHash(@point, 10);
--#
-- source: suite/gis/t/geohash_functions.test:1402
SET @long = 22.0311;
--#
-- source: suite/gis/t/geohash_functions.test:1403
PREPARE stmt FROM "SELECT ST_GeoHash(?, 10, 10)";
--#
-- source: suite/gis/t/geohash_functions.test:1404
EXECUTE stmt USING @long;
--#
-- source: suite/gis/t/geohash_functions.test:1409
SET @lat = -54.123;
--#
-- source: suite/gis/t/geohash_functions.test:1410
PREPARE stmt FROM "SELECT ST_GeoHash(10, ?, 10)";
--#
-- source: suite/gis/t/geohash_functions.test:1411
EXECUTE stmt USING @lat;
--#
-- source: suite/gis/t/geohash_functions.test:1413
SELECT ST_GeoHash(10, @lat, 10);
--#
-- source: suite/gis/t/geohash_functions.test:1416
PREPARE stmt FROM "SELECT ST_GeoHash(10, 10, ?)";
--#
-- source: suite/gis/t/geohash_functions.test:1419
SELECT ST_GeoHash(10, 10, @maxlen);
--#
-- source: suite/gis/t/geohash_functions.test:1431
CREATE TABLE t1 (a VARCHAR(255));
--#
-- source: suite/gis/t/geohash_functions.test:1432
INSERT INTO t1 (a) VALUES ('  ');
--#
-- source: suite/gis/t/geohash_functions.test:1434
SELECT ST_LONGFROMGEOHASH(a) FROM t1;
--#
-- source: suite/gis/t/geohash_functions.test:1436
SELECT ST_LATFROMGEOHASH(a) FROM t1;
--#
-- source: suite/gis/t/geohash_functions.test:1438
SELECT ST_POINTFROMGEOHASH(a, 0) FROM t1;
--#
-- source: suite/gis/t/geohash_functions.test:1441
INSERT INTO t1 VALUES ('swpwwwwww'), ('guqtjvooguqtjvoo');
--#
-- source: suite/gis/t/geohash_functions.test:1450
DROP TABLE geohashes;
--#
-- source: suite/gis/t/geohash_functions.test:1458
SELECT ST_GeoHash(ST_PointFromGeoHash('xkcd', 0), 4);
--#
-- source: suite/gis/t/geohash_functions.test:1459
SELECT ST_LongFromGeoHash('xkcd');
--#
-- source: suite/gis/t/geohash_functions.test:1460
SELECT ST_LatFromGeoHash('xkcd');
--#
-- source: suite/gis/t/geohash_functions.test:1461
SELECT ST_GeoHash(ST_PointFromGeoHash('ebrb', 0), 4);
--#
-- source: suite/gis/t/geohash_functions.test:1462
SELECT ST_LatFromGeoHash('m7s9pyctu9bbwqkgbw5x6vutzkztd9szjh86gmz9w9nsz6792d');
--#
-- source: suite/gis/t/geohash_functions.test:1469
DO ST_Disjoint(
  POLYGON(
    LINESTRING(POINT(1, 1))
  ),
  ST_LatFromGeoHash(ExtractValue(1, NULL))
);
--#
-- source: suite/gis/t/geohash_functions.test:1477
DO ST_Disjoint(
  POLYGON(
    LINESTRING(POINT(1, 1))
  ),
  ST_LongFromGeoHash(ExtractValue(1, NULL))
);
--#
-- source: suite/gis/t/geohash_functions.test:1485
DO ST_Disjoint(
  POLYGON(
    LINESTRING(POINT(1, 1))
  ),
  ST_LatFromGeoHash(UpdateXML(1, NULL, NULL))
);
--#
-- source: suite/gis/t/geohash_functions.test:1493
DO ST_Disjoint(
  POLYGON(
    LINESTRING(POINT(1, 1))
  ),
  ST_LongFromGeoHash(UpdateXML(1, NULL, NULL))
);
--#
-- source: suite/gis/t/geohash_functions.test:1505
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('POINT(0 0)', 0), 10);
--#
-- source: suite/gis/t/geohash_functions.test:1509
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('POINT(0 0)', 2000), 10);
--#
-- source: suite/gis/t/geohash_functions.test:1512
SELECT ST_GEOHASH(ST_GEOMFROMTEXT('POINT(0 0)', 4326), 10);
--#
-- source: suite/gis/t/geohash_functions.test:1518
CREATE TABLE t1 (col1 CHAR(4));
--#
-- source: suite/gis/t/geohash_functions.test:1519
INSERT INTO t1 VALUES ('bbbb');
--#
-- source: suite/gis/t/geohash_functions.test:1520
SELECT ST_LatFromGeohash(col1) FROM t1;
--#
-- source: suite/gis/t/geohash_functions.test:1521
SELECT ST_LongFromGeohash(col1) FROM t1;
--#
-- source: suite/gis/t/geohash_functions.test:1522
SELECT ST_AsText(ST_PointFromGeohash(col1, 4326)) FROM t1;
--#
-- source: suite/gis/t/geohash_functions.test:1531
DO ST_GEOHASH(x'0A000000010100000000000000000000000000000000000000', 10);
--#
-- source: suite/gis/t/geohash_functions.test:1533
DO ST_POINTFROMGEOHASH('0', 10);
--#
-- source: suite/gis/t/geohash_functions.test:1537
DO ST_GEOHASH(ST_GEOMFROMTEXT('POINT(0 0)', 3819), 10);
--#
-- source: suite/gis/t/geohash_functions.test:1545
DO ST_POINTFROMGEOHASH(ST_GEOHASH(POINT(129, 224), 84),
                       CONVERT((1 <=> 2), UNSIGNED INT)
                      );
--#
-- source: suite/gis/t/geohash_functions.test:1550
DO ST_POINTFROMGEOHASH(ST_GEOHASH(POINT(129, CAST(-1 AS UNSIGNED) + 10), 84),
                       CONVERT((1 <=> 2), UNSIGNED INT));
--#
-- source: suite/gis/t/geojson_functions.test:16
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 11)"));
--#
-- source: suite/gis/t/geojson_functions.test:18
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(-10 -11)"));
--#
-- source: suite/gis/t/geojson_functions.test:20
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(1.7976931348623157E+308 1.7976931348623157E+308)"));
--#
-- source: suite/gis/t/geojson_functions.test:22
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(1.7976931348623157E-308 1.7976931348623157E-308)"));
--#
-- source: suite/gis/t/geojson_functions.test:24
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("LINESTRING(30 10, 10 30, 40 40)"));
--#
-- source: suite/gis/t/geojson_functions.test:26
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("LINESTRING(0 0, 0 10, 10 10, 10 0)"));
--#
-- source: suite/gis/t/geojson_functions.test:28
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POLYGON((30 10, 40 40, 20 40, 10 20, 30 10))"));
--#
-- source: suite/gis/t/geojson_functions.test:30
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POLYGON((35 10, 45 45, 15 40, 10 20, 35 10),"
                                    "(20 30, 35 35, 30 20, 20 30))"));
--#
-- source: suite/gis/t/geojson_functions.test:33
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("MULTIPOINT(10 40, 40 30, 20 20, 30 10)"));
--#
-- source: suite/gis/t/geojson_functions.test:35
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("MULTIPOINT(0 0, 10 10, 20 20, 30 30, 40 40)"));
--#
-- source: suite/gis/t/geojson_functions.test:37
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("MULTILINESTRING((10 10, 20 20, 10 40),"
                                    "(40 40, 30 30, 40 20, 30 10))"));
--#
-- source: suite/gis/t/geojson_functions.test:40
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("MULTILINESTRING((10 10, 20 20, 10 40),"
                                    "(40 40, 30 30, 40 20, 30 10),"
                                    "(10 10, 20 20, 50 50, 100 100))"));
--#
-- source: suite/gis/t/geojson_functions.test:44
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("MULTIPOLYGON(((40 40, 20 45, 45 30, 40 40)),"
                                    "((20 35, 10 30, 10 10, 30 5, 45 20, 20 35)))"));
--#
-- source: suite/gis/t/geojson_functions.test:47
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("MULTIPOLYGON(((40 40, 20 45, 45 30, 40 40)),"
                                    "((20 35, 10 30, 10 10, 30 5, 45 20, 20 35),"
                                    "(30 20, 20 15, 20 25, 30 20)))"));
--#
-- source: suite/gis/t/geojson_functions.test:51
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("GEOMETRYCOLLECTION()"));
--#
-- source: suite/gis/t/geojson_functions.test:53
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(10 20)))"));
--#
-- source: suite/gis/t/geojson_functions.test:55
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION()))"));
--#
-- source: suite/gis/t/geojson_functions.test:57
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("GEOMETRYCOLLECTION( "
                                    "GEOMETRYCOLLECTION(POINT(10 20)),"
                                    "GEOMETRYCOLLECTION(LINESTRING(0 0, 100 100)),"
                                    "GEOMETRYCOLLECTION(POLYGON((0 0, 0 10, 10 10, 0 0)))"
                                    ")"
                                  ));
--#
-- source: suite/gis/t/geojson_functions.test:64
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("GEOMETRYCOLLECTION( "
                                    "POINT(4 6),"
                                    "LINESTRING(4 6,7 10),"
                                    "POLYGON ((30 10, 40 40, 20 40, 10 20, 30 10)),"
                                    "MULTIPOINT (10 40, 40 30, 20 20, 30 10),"
                                    "MULTILINESTRING ((10 10, 20 20, 10 40),"
                                      "(40 40, 30 30, 40 20, 30 10)),"
                                    "MULTIPOLYGON (((30 20, 45 40, 10 40, 30 20)),"
                                      "((15 5, 40 10, 10 20, 5 10, 15 5)))"
                                    ")"
                                  ));
--#
-- source: suite/gis/t/geojson_functions.test:76
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("GEOMETRYCOLLECTION( "
                                    "POINT(4 6),"
                                    "GEOMETRYCOLLECTION("
                                      "POLYGON ((30 10, 40 40, 20 40, 10 20, 30 10)),"
                                      "MULTIPOINT (10 40, 40 30, 20 20, 30 10),"
                                      "MULTILINESTRING ((10 10, 20 20, 10 40),"
                                        "(40 40, 30 30, 40 20, 30 10)),"
                                      "MULTIPOLYGON (((30 20, 45 40, 10 40, 30 20)),"
                                        "((15 5, 40 10, 10 20, 5 10, 15 5)))"
                                      "),"
                                    "POINT(6 4)"
                                    ")"
                                  ));
--#
-- source: suite/gis/t/geojson_functions.test:91
SELECT ST_ASGEOJSON(NULL);
--#
-- source: suite/gis/t/geojson_functions.test:93
SELECT ST_ASGEOJSON(NULL, NULL);
--#
-- source: suite/gis/t/geojson_functions.test:94
SELECT ST_ASGEOJSON(NULL, 10);
--#
-- source: suite/gis/t/geojson_functions.test:95
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 11)"), NULL);
--#
-- source: suite/gis/t/geojson_functions.test:97
SELECT ST_ASGEOJSON(NULL, 10, 0);
--#
-- source: suite/gis/t/geojson_functions.test:98
SELECT ST_ASGEOJSON(NULL, NULL, 0);
--#
-- source: suite/gis/t/geojson_functions.test:99
SELECT ST_ASGEOJSON(NULL, 10, NULL);
--#
-- source: suite/gis/t/geojson_functions.test:100
SELECT ST_ASGEOJSON(NULL, NULL, NULL);
--#
-- source: suite/gis/t/geojson_functions.test:101
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 11)"), NULL, 0);
--#
-- source: suite/gis/t/geojson_functions.test:102
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 11)"), 10, NULL);
--#
-- source: suite/gis/t/geojson_functions.test:103
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 11)"), NULL, NULL);
--#
-- source: suite/gis/t/geojson_functions.test:106
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 11)", 4326), 100, 2);
--#
-- source: suite/gis/t/geojson_functions.test:107
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 11)", 4326), 100, 4);
--#
-- source: suite/gis/t/geojson_functions.test:108
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 11)", 4326), 100, 6);
--#
-- source: suite/gis/t/geojson_functions.test:109
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 11)", 0), 100, 5);
--#
-- source: suite/gis/t/geojson_functions.test:110
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 11)", 0), 100, 2);
--#
-- source: suite/gis/t/geojson_functions.test:112
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 11)", -1), 100, 4);
--#
-- source: suite/gis/t/geojson_functions.test:114
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 11)", -1000), 100, 6);
--#
-- source: suite/gis/t/geojson_functions.test:116
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 11)", 4294967296), 100, 6);
--#
-- source: suite/gis/t/geojson_functions.test:118
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 11)", 4294967295123), 100, 7);
--#
-- source: suite/gis/t/geojson_functions.test:120
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10.123456789 11.123456789)", 0), 0, 0);
--#
-- source: suite/gis/t/geojson_functions.test:121
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10.123456789 11.123456789)", 0), 4, 7);
--#
-- source: suite/gis/t/geojson_functions.test:122
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10.123456789 11.123456789)", 0), 10, 0);
--#
-- source: suite/gis/t/geojson_functions.test:124
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10.123456789 11.123456789)", 0), 0);
--#
-- source: suite/gis/t/geojson_functions.test:125
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10.123456789 11.123456789)", 0), 4);
--#
-- source: suite/gis/t/geojson_functions.test:126
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10.123456789 11.123456789)", 0), 10);
--#
-- source: suite/gis/t/geojson_functions.test:127
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10.1234567890123456789 11.123456789)", 0), 10000);
--#
-- source: suite/gis/t/geojson_functions.test:128
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10.1234567890123456789 11.123456789)", 0), 1000000);
--#
-- source: suite/gis/t/geojson_functions.test:129
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10.1234567890123456789 11.123456789)", 0), 2147483647);
--#
-- source: suite/gis/t/geojson_functions.test:131
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10.1234567890123456789 11.1234567890123456789)", 0), 10, 0);
--#
-- source: suite/gis/t/geojson_functions.test:132
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10.1234567890123456789 11.1234567890123456789)", 0), 10, 1);
--#
-- source: suite/gis/t/geojson_functions.test:133
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10.1234567890123456789 11.1234567890123456789)", 0), 10, 2);
--#
-- source: suite/gis/t/geojson_functions.test:134
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10.1234567890123456789 11.1234567890123456789)", 0), 10, 3);
--#
-- source: suite/gis/t/geojson_functions.test:135
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10.1234567890123456789 11.1234567890123456789)", 0), 10, 4);
--#
-- source: suite/gis/t/geojson_functions.test:136
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10.1234567890123456789 11.1234567890123456789)", 0), 10, 5);
--#
-- source: suite/gis/t/geojson_functions.test:137
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10.1234567890123456789 11.1234567890123456789)", 0), 10, 6);
--#
-- source: suite/gis/t/geojson_functions.test:138
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10.1234567890123456789 11.1234567890123456789)", 0), 10, 7);
--#
-- source: suite/gis/t/geojson_functions.test:140
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 11)", "0"), 100, 1);
--#
-- source: suite/gis/t/geojson_functions.test:142
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 11)", "-1"), 100, 2);
--#
-- source: suite/gis/t/geojson_functions.test:144
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 11)", "-1000"), 100, 3);
--#
-- source: suite/gis/t/geojson_functions.test:146
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 11)", "4294967296"), 100, 5);
--#
-- source: suite/gis/t/geojson_functions.test:148
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 11)", "4294967295123"), 100, 6);
--#
-- source: suite/gis/t/geojson_functions.test:149
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 11)", (CAST(4326 AS CHAR))), 100, 7);
--#
-- source: suite/gis/t/geojson_functions.test:151
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10.123456789 11.123456789)", 0), "0", 1);
--#
-- source: suite/gis/t/geojson_functions.test:152
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10.123456789 11.123456789)", 0), "4", 2);
--#
-- source: suite/gis/t/geojson_functions.test:153
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10.123456789 11.123456789)", 0), "10", 3);
--#
-- source: suite/gis/t/geojson_functions.test:154
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10.1234567890123456789 11.1234567890123456789)", 0), "10000", 4);
--#
-- source: suite/gis/t/geojson_functions.test:155
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10.1234567890123456789 11.1234567890123456789)", 0), "1000000", 5);
--#
-- source: suite/gis/t/geojson_functions.test:156
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10.1234567890123456789 11.1234567890123456789)", 0), "2147483647", 6);
--#
-- source: suite/gis/t/geojson_functions.test:157
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10.1234567890123456789 11.1234567890123456789)", 0), (CAST(20 AS CHAR)), 7);
--#
-- source: suite/gis/t/geojson_functions.test:159
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10.1234567890123456789 11.1234567890123456789)", 0), 10, (CAST(7 AS CHAR)));
--#
-- source: suite/gis/t/geojson_functions.test:161
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 11)", " 4326.34 "), 100, 1);
--#
-- source: suite/gis/t/geojson_functions.test:162
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 11)", "*&$%4326"), 100, 2);
--#
-- source: suite/gis/t/geojson_functions.test:163
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 11)", 0), "12.34", 3);
--#
-- source: suite/gis/t/geojson_functions.test:164
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 11)", 4326), "*&$%$123", 4);
--#
-- source: suite/gis/t/geojson_functions.test:165
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 11)", 4236), 10, "06.34");
--#
-- source: suite/gis/t/geojson_functions.test:166
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 11)", 4326), 10, "*&$%$123");
--#
-- source: suite/gis/t/geojson_functions.test:168
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("MULTIPOLYGON(((40 40, 20 45, 45 30, 40 40)),"
                                    "((20 35, 10 30, 10 10, 30 5, 45 20, 20 35),"
                                    "(30 20, 20 15, 20 25, 30 20)))"), 10, 1);
--#
-- source: suite/gis/t/geojson_functions.test:172
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("GEOMETRYCOLLECTION( "
                                    "GEOMETRYCOLLECTION(POINT(10 20)),"
                                    "GEOMETRYCOLLECTION(LINESTRING(0 0, 100 100)),"
                                    "GEOMETRYCOLLECTION(POLYGON((0 0, 0 10, 10 10, 0 0)))"
                                    ")"
                                  ), 5, 1);
--#
-- source: suite/gis/t/geojson_functions.test:179
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("GEOMETRYCOLLECTION("
                                    "POINT(4 6),"
                                    "GEOMETRYCOLLECTION("
                                      "POLYGON ((30 10, 40 40, 20 40, 10 20, 30 10)),"
                                      "MULTIPOINT (10 40, 40 30, 20 20, 30 10),"
                                      "MULTILINESTRING ((10 10, 20 20, 10 40),"
                                        "(40 40, 30 30, 40 20, 30 10)),"
                                      "MULTIPOLYGON (((30 20, 45 40, 10 40, 30 20)),"
                                        "((15 5, 40 10, 10 20, 5 10, 15 5)))"
                                      "),"
                                    "POINT(6 4)"
                                    ")"
                                  ), 10, 1 );
--#
-- source: suite/gis/t/geojson_functions.test:193
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("GEOMETRYCOLLECTION()"), 10, 1);
--#
-- source: suite/gis/t/geojson_functions.test:195
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(1.7976931348623157E+308 1.7976931348623157E-308)"), 0, 1);
--#
-- source: suite/gis/t/geojson_functions.test:197
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(1.7976931348623157E+308 1.7976931348623157E-308)"), 10, 1);
--#
-- source: suite/gis/t/geojson_functions.test:199
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(1.7976931348623157E+308 1.7976931348623157E-308)"), 20, 1);
--#
-- source: suite/gis/t/geojson_functions.test:201
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(1.7976931348623157E+308 1.7976931348623157E-308)"), 30, 1);
--#
-- source: suite/gis/t/geojson_functions.test:203
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(1.7976931348623157E+308 1.7976931348623157E-308)"), 40, 1);
--#
-- source: suite/gis/t/geojson_functions.test:205
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(1.7976931348623157E+308 1.7976931348623157E-308)"), 1000, 1);
--#
-- source: suite/gis/t/geojson_functions.test:208
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT('POINT(1.2345678901234567890 2.345678901234567890)'), SUM(3));
--#
-- source: suite/gis/t/geojson_functions.test:211
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT('POINT(1.2345678901234567890 2.345678901234567890)'), AVG(3));
--#
-- source: suite/gis/t/geojson_functions.test:219
SELECT CHARSET(ST_ASGEOJSON(POINT(-1.42, 283.12)));
--#
-- source: suite/gis/t/geojson_functions.test:226
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("1"));
--#
-- source: suite/gis/t/geojson_functions.test:229
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT"));
--#
-- source: suite/gis/t/geojson_functions.test:232
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT()"));
--#
-- source: suite/gis/t/geojson_functions.test:235
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10)"));
--#
-- source: suite/gis/t/geojson_functions.test:238
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(a b)"));
--#
-- source: suite/gis/t/geojson_functions.test:241
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 b)"));
--#
-- source: suite/gis/t/geojson_functions.test:244
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(a 11)"));
--#
-- source: suite/gis/t/geojson_functions.test:247
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10, 11)"));
--#
-- source: suite/gis/t/geojson_functions.test:250
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POLYGON((40 40, 20 45, 45 30, 40 40)"), 10);
--#
-- source: suite/gis/t/geojson_functions.test:253
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("MULTIPOLYGON(((40 40, 20 45, 45 30, 40 40)),"
                                    "((20 35, 10 30, 10 10, 30 5, 45 20, 20 35),"), 10, 2);
--#
-- source: suite/gis/t/geojson_functions.test:257
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("GEOMETRYCOLLECTION( "
                                    "GEOMETRYCOLLECTION(POINT(10 20)),"
                                    "GEOMETRYCOLLECTION(LINESTRING(0 0, 100 100)),"
                                    "GEOMETRYCOLLECTION(POLYGON((0 0, 0 10, 10 10, 0 0))),"
                                    ")"
                                  ));
--#
-- source: suite/gis/t/geojson_functions.test:265
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("MULTIPOINT()"), 10);
--#
-- source: suite/gis/t/geojson_functions.test:268
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("MULTILINESTRING(())"), 10);
--#
-- source: suite/gis/t/geojson_functions.test:271
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("MULTIPOLYGON((()))"), 10);
--#
-- source: suite/gis/t/geojson_functions.test:274
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("LINESTRING(1)"), 10);
--#
-- source: suite/gis/t/geojson_functions.test:277
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("MULTILINESTRING((0 0, 10 10),())"), 10);
--#
-- source: suite/gis/t/geojson_functions.test:280
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 20)"), 2, -1);
--#
-- source: suite/gis/t/geojson_functions.test:283
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 20)"), 2, -1000);
--#
-- source: suite/gis/t/geojson_functions.test:286
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 20)"), 2, 8);
--#
-- source: suite/gis/t/geojson_functions.test:289
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 20)"), 2, 1000);
--#
-- source: suite/gis/t/geojson_functions.test:292
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 20)"), 2, "-1");
--#
-- source: suite/gis/t/geojson_functions.test:295
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 20)"), 2, "-1000");
--#
-- source: suite/gis/t/geojson_functions.test:298
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 20)"), 2, "8");
--#
-- source: suite/gis/t/geojson_functions.test:301
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 20)"), 2, "1000");
--#
-- source: suite/gis/t/geojson_functions.test:304
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 11)", 4236), 10, "16.34");
--#
-- source: suite/gis/t/geojson_functions.test:307
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 20)"), -1, 0);
--#
-- source: suite/gis/t/geojson_functions.test:310
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 20)"), -1000, 0);
--#
-- source: suite/gis/t/geojson_functions.test:313
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 20)"), 2147483648, 0);
--#
-- source: suite/gis/t/geojson_functions.test:316
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 20)"), 2147483647000, 0);
--#
-- source: suite/gis/t/geojson_functions.test:319
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 20)"), "-1", 0);
--#
-- source: suite/gis/t/geojson_functions.test:322
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 20)"), "-1000", 0);
--#
-- source: suite/gis/t/geojson_functions.test:325
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 20)"), "2147483648", 0);
--#
-- source: suite/gis/t/geojson_functions.test:328
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 20)"), "2147483647000", 0);
--#
-- source: suite/gis/t/geojson_functions.test:331
SELECT ST_ASGEOJSON();
--#
-- source: suite/gis/t/geojson_functions.test:334
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 11)"), 10, 0, 0);
--#
-- source: suite/gis/t/geojson_functions.test:337
SELECT ST_ASGEOJSON(1);
--#
-- source: suite/gis/t/geojson_functions.test:340
SELECT ST_ASGEOJSON(1, 2);
--#
-- source: suite/gis/t/geojson_functions.test:343
SELECT ST_ASGEOJSON(1, 0, 1);
--#
-- source: suite/gis/t/geojson_functions.test:346
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 20)"), 2.1, 0);
--#
-- source: suite/gis/t/geojson_functions.test:349
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 20)"), 10, 0.1);
--#
-- source: suite/gis/t/geojson_functions.test:352
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 20)"), (CAST(10 AS BINARY)), 0);
--#
-- source: suite/gis/t/geojson_functions.test:355
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 20)"), 10, (CAST(4 AS BINARY)));
--#
-- source: suite/gis/t/geojson_functions.test:358
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 20)"), (CAST(10 AS DECIMAL)), 0);
--#
-- source: suite/gis/t/geojson_functions.test:361
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 20)"), 10, (CAST(4 AS DECIMAL)));
--#
-- source: suite/gis/t/geojson_functions.test:364
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 11)"), abc, 0);
--#
-- source: suite/gis/t/geojson_functions.test:367
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 11)"), 0, abc);
--#
-- source: suite/gis/t/geojson_functions.test:370
SELECT ST_ASGEOJSON("*&$%$123", abc, 0);
--#
-- source: suite/gis/t/geojson_functions.test:372
PREPARE stmt FROM "SELECT ST_ASGEOJSON(?, 10, 0)";
--#
-- source: suite/gis/t/geojson_functions.test:373
PREPARE stmt FROM "SELECT ST_ASGEOJSON(POINT(10, 10), ?, 0)";
--#
-- source: suite/gis/t/geojson_functions.test:374
PREPARE stmt FROM "SELECT ST_ASGEOJSON(POINT(10, 10), 10, ?)";
--#
-- source: suite/gis/t/geojson_functions.test:375
PREPARE stmt FROM "SELECT ST_ASGEOJSON(?, ?, 0)";
--#
-- source: suite/gis/t/geojson_functions.test:376
PREPARE stmt FROM "SELECT ST_ASGEOJSON(?, 10, ?)";
--#
-- source: suite/gis/t/geojson_functions.test:377
PREPARE stmt FROM "SELECT ST_ASGEOJSON(POINT(10, 10), ?, ?)";
--#
-- source: suite/gis/t/geojson_functions.test:378
PREPARE stmt FROM "SELECT ST_ASGEOJSON(?, ?, ?)";
--#
-- source: suite/gis/t/geojson_functions.test:380
CREATE TABLE t1 (g GEOMETRY);
--#
-- source: suite/gis/t/geojson_functions.test:384
INSERT INTO t1 VALUES (ST_GEOMFROMTEXT(
  "  LINESTRING(1 2, 3 4, 5 6, 7 8, 9 10, 11 12, 13 14, 15 16, 17 18, 19 20,    "
  "  21 22, 23 24, 25 26, 27 28, 29 30, 31 32, 33 34, 35 36, 37 38, 39 40,      "
  "  41 42, 43 44, 45 46, 47 48, 49 50)                                         "
));
--#
-- source: suite/gis/t/geojson_functions.test:389
SELECT ST_ASTEXT(g) FROM t1;
--#
-- source: suite/gis/t/geojson_functions.test:390
UPDATE t1 SET g = GEOMETRYCOLLECTION(g, g, g, g, g, g, g, g, g, g);
--#
-- source: suite/gis/t/geojson_functions.test:393
SELECT LENGTH(ST_ASTEXT(g)) FROM t1;
--#
-- source: suite/gis/t/geojson_functions.test:394
SELECT LENGTH(ST_ASGEOJSON(g)) FROM t1;
--#
-- source: suite/gis/t/geojson_functions.test:402
SELECT ST_ASGEOJSON(g) FROM t1;
--#
-- source: suite/gis/t/geojson_functions.test:417
INSERT INTO t1 VALUES (0x00000000010200000000000000000024400000000000002440);
--#
-- source: suite/gis/t/geojson_functions.test:422
INSERT INTO t1 VALUES (0x00000000010300000000000000000024400000000000002440);
--#
-- source: suite/gis/t/geojson_functions.test:432
INSERT INTO t1 VALUES (0x0000000001040000000100000001010000000000000000000000000000);
--#
-- source: suite/gis/t/geojson_functions.test:437
INSERT INTO t1 VALUES (0x000000000107000000010000000107000000010000000101000000000000000000244000000000000024);
--#
-- source: suite/gis/t/geojson_functions.test:442
INSERT INTO t1 VALUES (0x00000000010300000001000000050000000000000000003E4000000000000024400000000000004440000000000000444000000000000034400000000000004440000000000000244000000000000034400000000000003E4000000000000024);
--#
-- source: suite/gis/t/geojson_functions.test:447
INSERT INTO t1 VALUES (0x00000000010300000001000000000000000000000000003E4000000000000024400000000000004440000000000000444000000000000034400000000000004440000000000000244000000000000034400000000000003E400000000000002440);
--#
-- source: suite/gis/t/geojson_functions.test:452
INSERT INTO t1 VALUES (0x00000000010200000001000000000000000000244000000000000024);
--#
-- source: suite/gis/t/geojson_functions.test:457
INSERT INTO t1 VALUES (0x0000000001050000000000000001020000000100000000000000000024400000000000003440);
--#
-- source: suite/gis/t/geojson_functions.test:462
INSERT INTO t1 VALUES (0x0000000001050000000200000001020000000100000000000000000024400000000000003440);
--#
-- source: suite/gis/t/geojson_functions.test:467
INSERT INTO t1 VALUES (0x000000000107000000010000000107000000010000000107000000010000000107000000010000000107000000010000000107000000010000000107000000);
--#
-- source: suite/gis/t/geojson_functions.test:477
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [102.0, 0.0]}"));
--#
-- source: suite/gis/t/geojson_functions.test:480
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"LineString\", \"coordinates\": "
  "[ [102.0, 0.0], [103.0, 1.0], [104.0, 0.0], [105.0, 1.0] ] }"));
--#
-- source: suite/gis/t/geojson_functions.test:484
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"MultiPoint\", \"coordinates\": "
  "[ [-105.01, 39.57],[-80.66, 35.0] ] }"));
--#
-- source: suite/gis/t/geojson_functions.test:488
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"MultiLineString\", \"coordinates\":      "
"  [                                                      "
"    [                                                    "
"      [-101.5, 39.662],                                  "
"      [-101.75, 39.2415],                                "
"      [-101.23, 39.2415],                                "
"      [-101.749, 39.7984],                               "
"      [-101.5, 39.011]                                   "
"    ],                                                   "
"    [                                                    "
"      [-99.23, 38.6605],                                 "
"      [-99.56, 38.727],                                  "
"      [-99.25, 38.018]                                   "
"    ],                                                   "
"    [                                                    "
"      [-98.499, 38.913],                                 "
"      [-98.499, 38.913],                                 "
"      [-98.38, 38.15],                                   "
"      [-97.5, 38.629]                                    "
"    ]                                                    "
"  ]                                                      "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:512
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Polygon\", \"coordinates\":      "
"  [                                              "
"    [                                            "
"      [41.83, 71.01],                            "
"      [56.95, 33.75],                            "
"      [21.79, 36.56],                            "
"      [41.83, 71.01]                             "
"    ]                                            "
"  ]                                              "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:524
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Polygon\", \"coordinates\":      "
"  [                                              "
"    [                                            "
"      [41.83, 71.01],                            "
"      [56.95, 33.75],                            "
"      [21.79, 36.56],                            "
"      [41.83, 71.01]                             "
"    ],                                           "
"    [                                            "
"      [15.40, 15.40],                            "
"      [15.40, 25.40],                            "
"      [25.40, 25.40],                            "
"      [15.40, 15.40]                             "
"    ]                                            "
"  ]                                              "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:542
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"MultiPolygon\", \"coordinates\":     "
"  [                                                  "
"    [                                                "
"      [                                              "
"        [102.0, 2.0],                                "
"        [103.0, 2.0],                                "
"        [103.0, 3.0],                                "
"        [102.0, 3.0],                                "
"        [102.0, 2.0]                                 "
"      ]                                              "
"    ],                                               "
"    [                                                "
"      [                                              "
"        [100.0, 0.0],                                "
"        [101.0, 0.0],                                "
"        [101.0, 1.0],                                "
"        [100.0, 1.0],                                "
"        [100.0, 0.0]                                 "
"      ]                                              "
"    ]                                                "
"  ]                                                  "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:566
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"MultiPolygon\", \"coordinates\":     "
"  [                                                  "
"    [                                                "
"      [                                              "
"        [102.0, 2.0],                                "
"        [103.0, 2.0],                                "
"        [103.0, 3.0],                                "
"        [102.0, 3.0],                                "
"        [102.0, 2.0]                                 "
"      ],                                             "
"      [                                              "
"        [1.0, 0.0],                                  "
"        [0.0, 0.0],                                  "
"        [0.0, 1.0],                                  "
"        [1.0, 0.0]                                   "
"      ]                                              "
"    ],                                               "
"    [                                                "
"      [                                              "
"        [100.0, 0.0],                                "
"        [101.0, 0.0],                                "
"        [101.0, 1.0],                                "
"        [100.0, 1.0],                                "
"        [100.0, 0.0]                                 "
"      ]                                              "
"    ]                                                "
"  ]                                                  "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:596
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"GeometryCollection\", \"geometries\":    "
"    [ ]                                                  "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:601
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"GeometryCollection\", \"geometries\":          "
"    [                                                          "
"      { \"type\": \"GeometryCollection\", \"geometries\":      "
"        [                                                      "
"          { \"type\": \"GeometryCollection\", \"geometries\":  "
"            [ ]                                                "
"          }                                                    "
"        ]                                                      "
"      }                                                        "
"    ]                                                          "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:614
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"GeometryCollection\", \"geometries\":    "
"    [                                                    "
"      { \"type\": \"LineString\", \"coordinates\":       "
"        [                                                "
"          [102.0, 0.0],                                  "
"          [103.0, 1.0],                                  "
"          [104.0, 0.0],                                  "
"          [105.0, 1.0]                                   "
"        ]                                                "
"      },                                                 "
"      { \"type\": \"LineString\", \"coordinates\":       "
"        [                                                "
"          [102.0, 0.0],                                  "
"          [103.0, 1.0],                                  "
"          [104.0, 0.0],                                  "
"          [105.0, 1.0]                                   "
"        ]                                                "
"      }                                                  "
"    ]                                                    "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:636
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"GeometryCollection\", \"geometries\":    "
"    [                                                    "
"      { \"type\": \"LineString\", \"coordinates\":       "
"        [                                                "
"          [102.0, 0.0],                                  "
"          [103.0, 1.0],                                  "
"          [104.0, 0.0],                                  "
"          [105.0, 1.0]                                   "
"        ]                                                "
"      },                                                 "
"      { \"type\": \"LineString\", \"coordinates\":       "
"        [                                                "
"          [102.0, 0.0],                                  "
"          [103.0, 1.0],                                  "
"          [104.0, 0.0],                                  "
"          [105.0, 1.0]                                   "
"        ]                                                "
"      },                                                 "
"      { \"type\": \"Point\", \"coordinates\":            "
"        [102.0, 0.0]                                     "
"      }                                                  "
"    ]                                                    "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:661
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"GeometryCollection\", \"geometries\":      "
"    [                                                      "
"      { \"type\": \"Point\", \"coordinates\":              "
"        [102.0, 0.5]                                       "
"      },                                                   "
"      { \"type\": \"Point\", \"coordinates\":              "
"        [102.0, 0.5]                                       "
"      },                                                   "
"      { \"type\": \"GeometryCollection\", \"geometries\":  "
"        [                                                  "
"          { \"type\": \"Point\", \"coordinates\":          "
"            [102.0, 0.5]                                   "
"          },                                               "
"          { \"type\": \"Point\", \"coordinates\":          "
"            [102.0, 0.5]                                   "
"          }                                                "
"        ]                                                  "
"      },                                                   "
"      { \"type\": \"Point\", \"coordinates\":              "
"        [102.0, 0.5]                                       "
"      }                                                    "
"    ]                                                      "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:686
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"GeometryCollection\", \"geometries\":      "
"    [                                                      "
"      { \"type\": \"MultiPoint\", \"coordinates\":         "
"        [                                                  "
"          [-105.01, 39.57],                                "
"          [-80.66, 35.0]                                   "
"        ]                                                  "
"      },                                                   "
"      { \"type\": \"Point\", \"coordinates\":              "
"        [102.0, 0.5]                                       "
"      },                                                   "
"      { \"type\": \"Point\", \"coordinates\":              "
"        [102.0, 0.5]                                       "
"      },                                                   "
"      { \"type\": \"GeometryCollection\", \"geometries\":  "
"        [                                                  "
"          { \"type\": \"Point\", \"coordinates\":          "
"            [102.0, 0.5]                                   "
"          },                                               "
"          { \"type\": \"Point\", \"coordinates\":          "
"            [102.0, 0.5]                                   "
"          }                                                "
"        ]                                                  "
"      },                                                   "
"      { \"type\": \"Point\", \"coordinates\":              "
"        [102.0, 0.5]                                       "
"      }                                                    "
"    ]                                                      "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:717
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"GeometryCollection\", \"geometries\":      "
"  [                                                        "
"    { \"type\": \"Point\", \"coordinates\":                "
"      [-105.01621, 39.57422]                               "
"    },                                                     "
"    { \"type\": \"MultiPoint\", \"coordinates\":           "
"      [                                                    "
"        [-105.01, 39.57],                                  "
"        [-80.66, 35.05]                                    "
"      ]                                                    "
"    },                                                     "
"    { \"type\": \"LineString\", \"coordinates\":           "
"      [                                                    "
"        [-101.5, 39.662],                                  "
"        [-101.75, 39.2415],                                "
"        [-101.64, 39.2415]                                 "
"      ]                                                    "
"    },                                                     "
"    { \"type\": \"MultiLineString\", \"coordinates\":      "
"      [                                                    "
"        [                                                  "
"          [-101.5, 39.662],                                "
"          [-101.75, 39.2415],                              "
"          [-101.23, 39.2415],                              "
"          [-101.749, 39.7984],                             "
"          [-101.5, 39.011]                                 "
"        ],                                                 "
"        [                                                  "
"          [-99.23, 38.6605],                               "
"          [-99.56, 38.727],                                "
"          [-99.25, 38.018]                                 "
"        ],                                                 "
"        [                                                  "
"          [-98.499, 38.913],                               "
"          [-98.499, 38.913],                               "
"          [-98.38, 38.15],                                 "
"          [-97.5, 38.629]                                  "
"        ]                                                  "
"      ]                                                    "
"    },                                                     "
"    { \"type\": \"Polygon\", \"coordinates\":              "
"      [                                                    "
"        [                                                  "
"          [41.83,71.01],                                   "
"          [56.95,33.75],                                   "
"          [21.79,36.56],                                   "
"          [41.83,71.01]                                    "
"        ]                                                  "
"      ]                                                    "
"    },                                                     "
"    {   \"type\": \"MultiPolygon\", \"coordinates\":       "
"      [                                                    "
"        [                                                  "
"          [                                                "
"            [102.0, 2.0],                                  "
"            [103.0, 2.0],                                  "
"            [103.0, 3.0],                                  "
"            [102.0, 3.0],                                  "
"            [102.0, 2.0]                                   "
"          ]                                                "
"        ],                                                 "
"        [                                                  "
"          [                                                "
"            [100.0, 0.0],                                  "
"            [101.0, 0.0],                                  "
"            [101.0, 1.0],                                  "
"            [100.0, 1.0],                                  "
"            [100.0, 0.0]                                   "
"          ]                                                "
"        ]                                                  "
"      ]                                                    "
"    }                                                      "
"  ]                                                        "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:793
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  {                                                              "
"  \"type\": \"Feature\", \"id\": \"stadium\", \"geometry\":      "
"    { \"type\": \"Point\", \"coordinates\":                      "
"      [-104.99404, 39.75621]                                     "
"    },                                                           "
"  \"properties\":                                                "
"    {                                                            "
"      \"name\": \"Coors Field\",                                 "
"      \"amenity\": \"Baseball Stadium\",                         "
"      \"popupContent\": \"This is where the Rockies play!\"      "
"    }                                                            "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:807
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"FeatureCollection\", \"features\":     "
"    [                                                  "
"      { \"type\": \"Feature\", \"geometry\":           "
"        { \"type\": \"Point\", \"coordinates\":        "
"          [-80.83775386582222, 35.24980190252168]      "
"        },                                             "
"      \"properties\":                                  "
"        {                                              "
"          \"name\": \"DOUBLE OAKS CENTER\",            "
"          \"address\": \"1326 WOODWARD AV\"            "
"        }                                              "
"      },                                               "
"      { \"type\": \"Feature\", \"geometry\":           "
"        { \"type\": \"Point\", \"coordinates\":        "
"          [-80.83827000459532, 35.25674709224663]      "
"        },                                             "
"      \"properties\":                                  "
"        {                                              "
"          \"name\": \"DOUBLE OAKS NEIGHBORHOOD PARK\", "
"          \"address\": \"2605  DOUBLE OAKS RD\"        "
"        }                                              "
"      }                                                "
"    ]                                                  "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:833
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  {   \"type\": \"FeatureCollection\", \"features\":   "
"    [                                                  "
"      { \"type\": \"Feature\", \"geometry\":           "
"        { \"type\": \"Point\", \"coordinates\":        "
"          [-80.83775386582222, 35.24980190252168]      "
"        },                                             "
"      \"properties\":                                  "
"        {                                              "
"          \"name\": \"DOUBLE OAKS CENTER\",            "
"          \"address\": \"1326 WOODWARD AV\"            "
"        }                                              "
"      },                                               "
"      { \"type\": \"Feature\", \"geometry\":           "
"        { \"type\": \"Point\", \"coordinates\":        "
"          [-80.83827000459532, 35.25674709224663]      "
"        },                                             "
"      \"properties\":                                  "
"        {                                              "
"          \"name\": \"DOUBLE OAKS NEIGHBORHOOD PARK\", "
"          \"address\": \"2605  DOUBLE OAKS RD\"        "
"        }                                              "
"      },                                               "
"      { \"type\": \"Feature\", \"geometry\":           "
"        null,                                          "
"      \"properties\":                                  "
"        {                                              "
"          \"descr\": \"A NULL/EMPTY POINT\"            "
"        }                                              "
"      },                                               "
"      { \"type\": \"Feature\", \"geometry\":           "
"        { \"type\": \"Point\", \"coordinates\":        "
"          [-87.83827000459532, 42.0]                   "
"        },                                             "
"      \"properties\":                                  "
"        {                                              "
"          \"name\": \"DOUBLE OAKS NEIGHBORHOOD PARK\", "
"          \"address\": \"2605  DOUBLE OAKS RD\"        "
"        }                                              "
"      }                                                "
"    ]                                                  "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:878
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [1.23e3, 2.2e-1]}", 1, 0));
--#
-- source: suite/gis/t/geojson_functions.test:882
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [1e-300, 1e300]}", 1, 0));
--#
-- source: suite/gis/t/geojson_functions.test:886
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [1.7976931348623157E+308, -1.7976931348623157E+308]}", 1, 0));
--#
-- source: suite/gis/t/geojson_functions.test:890
SELECT ST_GEOMFROMGEOJSON(NULL);
--#
-- source: suite/gis/t/geojson_functions.test:892
SELECT ST_GEOMFROMGEOJSON(NULL, 1);
--#
-- source: suite/gis/t/geojson_functions.test:894
SELECT ST_GEOMFROMGEOJSON("{ \"type\": \"Point\", \"coordinates\": [102.0, 0.0]}",
                          NULL);
--#
-- source: suite/gis/t/geojson_functions.test:897
SELECT ST_GEOMFROMGEOJSON(NULL, NULL, NULL);
--#
-- source: suite/gis/t/geojson_functions.test:899
SELECT ST_GEOMFROMGEOJSON("{ \"type\": \"Point\", \"coordinates\": [102.0, 0.0]}",
                          NULL, NULL);
--#
-- source: suite/gis/t/geojson_functions.test:902
SELECT ST_GEOMFROMGEOJSON(NULL, 1, NULL);
--#
-- source: suite/gis/t/geojson_functions.test:904
SELECT ST_GEOMFROMGEOJSON(NULL, NULL, 4326);
--#
-- source: suite/gis/t/geojson_functions.test:906
SELECT ST_GEOMFROMGEOJSON("{ \"type\": \"Point\", \"coordinates\": [102.0, 0.0]}",
                          1, NULL);
--#
-- source: suite/gis/t/geojson_functions.test:909
SELECT ST_GEOMFROMGEOJSON("{ \"type\": \"Point\", \"coordinates\": [102.0, 0.0]}",
                          NULL, 4326);
--#
-- source: suite/gis/t/geojson_functions.test:912
SELECT ST_GEOMFROMGEOJSON(NULL, 1, 4326);
--#
-- source: suite/gis/t/geojson_functions.test:914
SELECT ST_GEOMFROMGEOJSON(
"  { \"type\": \"Feature\", \"geometry\": null,   \"properties\":     "
"    { \"foo\": \"bar\" }                                             "
"  }");
--#
-- source: suite/gis/t/geojson_functions.test:920
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  {                                                              "
"  \"type\": \"Feature\", \"GeOmEtRy\":                           "
"    { \"TYPE\": \"Point\", \"COORDINATES\":                      "
"      [-104.99404, 39.75621]                                     "
"    },                                                           "
"  \"PrOPERtiES\":                                                "
"    {                                                            "
"      \"name\": \"Coors Field\",                                 "
"      \"amenity\": \"Baseball Stadium\",                         "
"      \"popupContent\": \"This is where the Rockies play!\"      "
"    }                                                            "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:934
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"TyPe\": \"Point\", \"cOoRdInAtEs\": [102.0, 0.0]}"));
--#
-- source: suite/gis/t/geojson_functions.test:938
SELECT ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],      "
"      \"CRS\":                                           "
"        { \"TYPE\": \"name\", \"PROPERTIES\":            "
"          { \"NAME\": \"urn:ogc:def:crs:EPSG::1234\" }   "
"        }                                                "
"  }");
--#
-- source: suite/gis/t/geojson_functions.test:946
SELECT ST_SRID(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],               "
"      \"crs\":                                                    "
"        { \"type\": \"name\", \"properties\":                     "
"          { \"name\": \"urn:ogc:def:crs:OGC:1.3:crs84\" }         "
"        }                                                         "
"  }", 1));
--#
-- source: suite/gis/t/geojson_functions.test:955
SELECT ST_SRID(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],               "
"      \"crs\":                                                    "
"        { \"type\": \"name\", \"properties\":                     "
"          { \"name\": \"urn:ogc:def:crs:OGC:1.3:crs84\" }         "
"        }                                                         "
"  }", 1, 10));
--#
-- source: suite/gis/t/geojson_functions.test:965
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"point\", \"coordinates\": [102.0, 0.0]}"));
--#
-- source: suite/gis/t/geojson_functions.test:969
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"multiPoint\", \"coordinates\": [102.0, 0.0]}"));
--#
-- source: suite/gis/t/geojson_functions.test:973
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Linestring\", \"coordinates\": [102.0, 0.0]}"));
--#
-- source: suite/gis/t/geojson_functions.test:977
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"multiLinestring\", \"coordinates\": [102.0, 0.0]}"));
--#
-- source: suite/gis/t/geojson_functions.test:981
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"polygon\", \"coordinates\": [102.0, 0.0]}"));
--#
-- source: suite/gis/t/geojson_functions.test:985
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"MultiPolyGoN\", \"coordinates\": [102.0, 0.0]}"));
--#
-- source: suite/gis/t/geojson_functions.test:989
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"GEOMETRYCOLLECTION\", \"coordinates\": [102.0, 0.0]}"));
--#
-- source: suite/gis/t/geojson_functions.test:994
SELECT ST_GEOMFROMGEOJSON("");
--#
-- source: suite/gis/t/geojson_functions.test:997
SELECT ST_GEOMFROMGEOJSON("{}");
--#
-- source: suite/gis/t/geojson_functions.test:1000
SELECT ST_GEOMFROMGEOJSON("()");
--#
-- source: suite/gis/t/geojson_functions.test:1003
SELECT ST_GEOMFROMGEOJSON("[]");
--#
-- source: suite/gis/t/geojson_functions.test:1006
SELECT ST_GEOMFROMGEOJSON("NULL");
--#
-- source: suite/gis/t/geojson_functions.test:1009
SELECT ST_GEOMFROMGEOJSON(
"{                                                                        "
"  \"type\": \"FeatureCollection\",                                       "
"  \"features\": [                                                        "
"    {                                                                    "
"      \"type\": \"FeatureCollection\",                                   "
"      \"features\": []                                                   "
"    },                                                                   "
"    {                                                                    "
"      \"type\": \"Feature\",                                             "
"      \"geometry\": { \"type\": \"Point\", \"coordinates\": [10, 10] },  "
"      \"properties\": null                                               "
"    }                                                                    "
"  ]                                                                      "
"}");
--#
-- source: suite/gis/t/geojson_functions.test:1026
SELECT ST_GEOMFROMGEOJSON(CAST(
"{                                                                        "
"  \"type\": \"FeatureCollection\",                                       "
"  \"features\": [                                                        "
"    {                                                                    "
"      \"type\": \"FeatureCollection\",                                   "
"      \"features\": []                                                   "
"    },                                                                   "
"    {                                                                    "
"      \"type\": \"Feature\",                                             "
"      \"geometry\": { \"type\": \"Point\", \"coordinates\": [10, 10] },  "
"      \"properties\": null                                               "
"    }                                                                    "
"  ]                                                                      "
"}" AS BINARY));
--#
-- source: suite/gis/t/geojson_functions.test:1043
SELECT ST_GEOMFROMGEOJSON(CAST(
"{                                                                        "
"  \"type\": \"FeatureCollection\",                                       "
"  \"features\": [                                                        "
"    {                                                                    "
"      \"type\": \"FeatureCollection\",                                   "
"      \"features\": []                                                   "
"    },                                                                   "
"    {                                                                    "
"      \"type\": \"Feature\",                                             "
"      \"geometry\": { \"type\": \"Point\", \"coordinates\": [10, 10] },  "
"      \"properties\": null                                               "
"    }                                                                    "
"  ]                                                                      "
"}" AS DATE));
--#
-- source: suite/gis/t/geojson_functions.test:1061
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [] }"));
--#
-- source: suite/gis/t/geojson_functions.test:1065
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10] }"));
--#
-- source: suite/gis/t/geojson_functions.test:1068
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }"));
--#
-- source: suite/gis/t/geojson_functions.test:1072
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15, 20] }"));
--#
-- source: suite/gis/t/geojson_functions.test:1076
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15, 20, 25] }"));
--#
-- source: suite/gis/t/geojson_functions.test:1080
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [] }", 1));
--#
-- source: suite/gis/t/geojson_functions.test:1084
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10] }", 1));
--#
-- source: suite/gis/t/geojson_functions.test:1087
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", 1));
--#
-- source: suite/gis/t/geojson_functions.test:1091
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15, 20] }", 1));
--#
-- source: suite/gis/t/geojson_functions.test:1095
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15, 20, 25] }", 1));
--#
-- source: suite/gis/t/geojson_functions.test:1099
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [] }", "1"));
--#
-- source: suite/gis/t/geojson_functions.test:1103
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10] }", "1"));
--#
-- source: suite/gis/t/geojson_functions.test:1106
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", "1"));
--#
-- source: suite/gis/t/geojson_functions.test:1110
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15, 20] }", "1"));
--#
-- source: suite/gis/t/geojson_functions.test:1114
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15, 20, 25] }", "1"));
--#
-- source: suite/gis/t/geojson_functions.test:1119
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [] }", 2));
--#
-- source: suite/gis/t/geojson_functions.test:1123
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10] }", 2));
--#
-- source: suite/gis/t/geojson_functions.test:1126
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", 2));
--#
-- source: suite/gis/t/geojson_functions.test:1129
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15, 20] }", 2));
--#
-- source: suite/gis/t/geojson_functions.test:1132
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15, 20, 25] }", 2));
--#
-- source: suite/gis/t/geojson_functions.test:1136
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [] }", "2"));
--#
-- source: suite/gis/t/geojson_functions.test:1140
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10] }", "2"));
--#
-- source: suite/gis/t/geojson_functions.test:1143
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", "2"));
--#
-- source: suite/gis/t/geojson_functions.test:1146
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15, 20] }", "2"));
--#
-- source: suite/gis/t/geojson_functions.test:1149
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15, 20, 25] }", "2"));
--#
-- source: suite/gis/t/geojson_functions.test:1154
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [] }", 3));
--#
-- source: suite/gis/t/geojson_functions.test:1158
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10] }", 3));
--#
-- source: suite/gis/t/geojson_functions.test:1161
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", 3));
--#
-- source: suite/gis/t/geojson_functions.test:1164
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15, 20] }", 3));
--#
-- source: suite/gis/t/geojson_functions.test:1167
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15, 20, 25] }", 3));
--#
-- source: suite/gis/t/geojson_functions.test:1171
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [] }", "3"));
--#
-- source: suite/gis/t/geojson_functions.test:1175
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10] }", "3"));
--#
-- source: suite/gis/t/geojson_functions.test:1178
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", "3"));
--#
-- source: suite/gis/t/geojson_functions.test:1181
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15, 20] }", "3"));
--#
-- source: suite/gis/t/geojson_functions.test:1184
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15, 20, 25] }", "3"));
--#
-- source: suite/gis/t/geojson_functions.test:1189
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [] }", 4));
--#
-- source: suite/gis/t/geojson_functions.test:1193
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10] }", 4));
--#
-- source: suite/gis/t/geojson_functions.test:1196
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", 4));
--#
-- source: suite/gis/t/geojson_functions.test:1199
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15, 20] }", 4));
--#
-- source: suite/gis/t/geojson_functions.test:1202
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15, 20, 25] }", 4));
--#
-- source: suite/gis/t/geojson_functions.test:1206
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [] }", "4"));
--#
-- source: suite/gis/t/geojson_functions.test:1210
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10] }", "4"));
--#
-- source: suite/gis/t/geojson_functions.test:1213
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", "4"));
--#
-- source: suite/gis/t/geojson_functions.test:1216
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15, 20] }", "4"));
--#
-- source: suite/gis/t/geojson_functions.test:1219
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15, 20, 25] }", "4"));
--#
-- source: suite/gis/t/geojson_functions.test:1223
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", 1, 0));
--#
-- source: suite/gis/t/geojson_functions.test:1226
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15, 20] }", 2, 0));
--#
-- source: suite/gis/t/geojson_functions.test:1229
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15, 20] }", 3, 0));
--#
-- source: suite/gis/t/geojson_functions.test:1232
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15, 20, 25] }", 4, 0));
--#
-- source: suite/gis/t/geojson_functions.test:1235
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", 1, "0"));
--#
-- source: suite/gis/t/geojson_functions.test:1239
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [102.0, 0.0]}", SUM(1), SUM(4326)));
--#
-- source: suite/gis/t/geojson_functions.test:1243
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [102.0, 0.0]}", AVG(1), AVG(4326)));
--#
-- source: suite/gis/t/geojson_functions.test:1249
SELECT ST_GEOMFROMGEOJSON("{ type: \"Point\", \"coordinates\": [42, 42] }");
--#
-- source: suite/gis/t/geojson_functions.test:1253
SELECT ST_GEOMFROMGEOJSON(
"  { \"label\": \"foo\", \"data\":            "
"    { \"type\": \"Point\", \"coordinates\":  "
"      [10, 12]                               "
"    }                                        "
"  }");
--#
-- source: suite/gis/t/geojson_functions.test:1262
SELECT ST_GEOMFROMGEOJSON("{ \"type\": Point, \"coordinates\": [10, 10] }");
--#
-- source: suite/gis/t/geojson_functions.test:1265
SELECT ST_GEOMFROMGEOJSON("{ \"type\": [ \"Point\" ], \"coordinates\": [10, 10] }");
--#
-- source: suite/gis/t/geojson_functions.test:1268
SELECT ST_GEOMFROMGEOJSON("{ \"typ\": \"Point\", \"coordinates\": [10, 10] }");
--#
-- source: suite/gis/t/geojson_functions.test:1272
SELECT ST_GEOMFROMGEOJSON("{ \"type\": \"point\", \"coordinates\": [10, 10] }");
--#
-- source: suite/gis/t/geojson_functions.test:1275
SELECT ST_GEOMFROMGEOJSON("{ \"type\": \"POINT\", \"coordinates\": [10, 10] }");
--#
-- source: suite/gis/t/geojson_functions.test:1278
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"linestring\", \"coordinates\": "
  "[ [102.0, 0.0], [103.0, 1.0], [104.0, 0.0], [105.0, 1.0] ] }"));
--#
-- source: suite/gis/t/geojson_functions.test:1283
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"LINESTRING\", \"coordinates\": "
  "[ [102.0, 0.0], [103.0, 1.0], [104.0, 0.0], [105.0, 1.0] ] }"));
--#
-- source: suite/gis/t/geojson_functions.test:1288
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"polygon\", \"coordinates\":      "
"  [                                              "
"    [                                            "
"      [41.83, 71.01],                            "
"      [56.95, 33.75],                            "
"      [21.79, 36.56],                            "
"      [41.83, 71.01]                             "
"    ]                                            "
"  ]                                              "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:1301
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"POLYGON\", \"coordinates\":      "
"  [                                              "
"    [                                            "
"      [41.83, 71.01],                            "
"      [56.95, 33.75],                            "
"      [21.79, 36.56],                            "
"      [41.83, 71.01]                             "
"    ]                                            "
"  ]                                              "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:1314
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"multipoint\", \"coordinates\": "
  "[ [-105.01,39.57],[-80.66,35.0] ] }"));
--#
-- source: suite/gis/t/geojson_functions.test:1319
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"MULTIPOINT\", \"coordinates\": "
  "[ [-105.01,39.57],[-80.66,35.0] ] }"));
--#
-- source: suite/gis/t/geojson_functions.test:1324
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"multilinestring\", \"coordinates\":      "
"  [                                                      "
"    [                                                    "
"      [-101.5, 39.662],                                  "
"      [-101.75, 39.2415],                                "
"      [-101.23, 39.2415],                                "
"      [-101.749, 39.7984],                               "
"      [-101.5, 39.011]                                   "
"    ],                                                   "
"    [                                                    "
"      [-99.23, 38.6605],                                 "
"      [-99.56, 38.727],                                  "
"      [-99.25, 38.018]                                   "
"    ],                                                   "
"    [                                                    "
"      [-98.499, 38.913],                                 "
"      [-98.499, 38.913],                                 "
"      [-98.38, 38.15],                                   "
"      [-97.5, 38.629]                                    "
"    ]                                                    "
"  ]                                                      "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:1349
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"MULTILINESTRING\", \"coordinates\":      "
"  [                                                      "
"    [                                                    "
"      [-101.5, 39.662],                                  "
"      [-101.75, 39.2415],                                "
"      [-101.23, 39.2415],                                "
"      [-101.749, 39.7984],                               "
"      [-101.5, 39.011]                                   "
"    ],                                                   "
"    [                                                    "
"      [-99.23, 38.6605],                                 "
"      [-99.56, 38.727],                                  "
"      [-99.25, 38.018]                                   "
"    ],                                                   "
"    [                                                    "
"      [-98.499, 38.913],                                 "
"      [-98.499, 38.913],                                 "
"      [-98.38, 38.15],                                   "
"      [-97.5, 38.629]                                    "
"    ]                                                    "
"  ]                                                      "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:1374
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"multipolygon\", \"coordinates\":     "
"  [                                                  "
"    [                                                "
"      [                                              "
"        [102.0, 2.0],                                "
"        [103.0, 2.0],                                "
"        [103.0, 3.0],                                "
"        [102.0, 3.0],                                "
"        [102.0, 2.0]                                 "
"      ]                                              "
"    ],                                               "
"    [                                                "
"      [                                              "
"        [100.0, 0.0],                                "
"        [101.0, 0.0],                                "
"        [101.0, 1.0],                                "
"        [100.0, 1.0],                                "
"        [100.0, 0.0]                                 "
"      ]                                              "
"    ]                                                "
"  ]                                                  "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:1399
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"MULTIPOLYGON\", \"coordinates\":     "
"  [                                                  "
"    [                                                "
"      [                                              "
"        [102.0, 2.0],                                "
"        [103.0, 2.0],                                "
"        [103.0, 3.0],                                "
"        [102.0, 3.0],                                "
"        [102.0, 2.0]                                 "
"      ]                                              "
"    ],                                               "
"    [                                                "
"      [                                              "
"        [100.0, 0.0],                                "
"        [101.0, 0.0],                                "
"        [101.0, 1.0],                                "
"        [100.0, 1.0],                                "
"        [100.0, 0.0]                                 "
"      ]                                              "
"    ]                                                "
"  ]                                                  "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:1424
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"geometrycollection\", \"geometries\":    "
"    [                                                    "
"      { \"type\": \"LineString\", \"coordinates\":       "
"        [                                                "
"          [102.0, 0.0],                                  "
"          [103.0, 1.0],                                  "
"          [104.0, 0.0],                                  "
"          [105.0, 1.0]                                   "
"        ]                                                "
"      },                                                 "
"      { \"type\": \"LineString\", \"coordinates\":       "
"        [                                                "
"          [102.0, 0.0],                                  "
"          [103.0, 1.0],                                  "
"          [104.0, 0.0],                                  "
"          [105.0, 1.0]                                   "
"        ]                                                "
"      }                                                  "
"    ]                                                    "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:1447
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"GEOMETRYCOLLECTION\", \"geometries\":    "
"    [                                                    "
"      { \"type\": \"LineString\", \"coordinates\":       "
"        [                                                "
"          [102.0, 0.0],                                  "
"          [103.0, 1.0],                                  "
"          [104.0, 0.0],                                  "
"          [105.0, 1.0]                                   "
"        ]                                                "
"      },                                                 "
"      { \"type\": \"LineString\", \"coordinates\":       "
"        [                                                "
"          [102.0, 0.0],                                  "
"          [103.0, 1.0],                                  "
"          [104.0, 0.0],                                  "
"          [105.0, 1.0]                                   "
"        ]                                                "
"      }                                                  "
"    ]                                                    "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:1470
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  {                                                              "
"  \"type\": \"feature\", \"id\": \"stadium\", \"geometry\":      "
"    { \"type\": \"Point\", \"coordinates\":                      "
"      [-104.99404, 39.75621]                                     "
"    },                                                           "
"  \"properties\":                                                "
"    {                                                            "
"      \"name\": \"Coors Field\",                                 "
"      \"amenity\": \"Baseball Stadium\",                         "
"      \"popupContent\": \"This is where the Rockies play!\"      "
"    }                                                            "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:1485
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  {                                                              "
"  \"type\": \"FEATURE\", \"id\": \"stadium\", \"geometry\":      "
"    { \"type\": \"Point\", \"coordinates\":                      "
"      [-104.99404, 39.75621]                                     "
"    },                                                           "
"  \"properties\":                                                "
"    {                                                            "
"      \"name\": \"Coors Field\",                                 "
"      \"amenity\": \"Baseball Stadium\",                         "
"      \"popupContent\": \"This is where the Rockies play!\"      "
"    }                                                            "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:1500
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"featurecollection\", \"features\":     "
"    [                                                  "
"      { \"type\": \"Feature\", \"geometry\":           "
"        { \"type\": \"Point\", \"coordinates\":        "
"          [-80.83775386582222, 35.24980190252168]      "
"        },                                             "
"      \"properties\":                                  "
"        {                                              "
"          \"name\": \"DOUBLE OAKS CENTER\",            "
"          \"address\": \"1326 WOODWARD AV\"            "
"        }                                              "
"      },                                               "
"      { \"type\": \"Feature\", \"geometry\":           "
"        { \"type\": \"Point\", \"coordinates\":        "
"          [-80.83827000459532, 35.25674709224663]      "
"        },                                             "
"      \"properties\":                                  "
"        {                                              "
"          \"name\": \"DOUBLE OAKS NEIGHBORHOOD PARK\", "
"          \"address\": \"2605  DOUBLE OAKS RD\"        "
"        }                                              "
"      }                                                "
"    ]                                                  "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:1527
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"FEATURECOLLECTION\", \"features\":     "
"    [                                                  "
"      { \"type\": \"Feature\", \"geometry\":           "
"        { \"type\": \"Point\", \"coordinates\":        "
"          [-80.83775386582222, 35.24980190252168]      "
"        },                                             "
"      \"properties\":                                  "
"        {                                              "
"          \"name\": \"DOUBLE OAKS CENTER\",            "
"          \"address\": \"1326 WOODWARD AV\"            "
"        }                                              "
"      },                                               "
"      { \"type\": \"Feature\", \"geometry\":           "
"        { \"type\": \"Point\", \"coordinates\":        "
"          [-80.83827000459532, 35.25674709224663]      "
"        },                                             "
"      \"properties\":                                  "
"        {                                              "
"          \"name\": \"DOUBLE OAKS NEIGHBORHOOD PARK\", "
"          \"address\": \"2605  DOUBLE OAKS RD\"        "
"        }                                              "
"      }                                                "
"    ]                                                  "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:1554
SELECT ST_GEOMFROMGEOJSON("{ \"type\": \"Feature\", \"coordinates\": [10, 10] }");
--#
-- source: suite/gis/t/geojson_functions.test:1557
SELECT ST_GEOMFROMGEOJSON("{ \"type\": \"FeatureCollection\", \"coordinates\": [10, 10] }");
--#
-- source: suite/gis/t/geojson_functions.test:1562
SELECT ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\",\"coordinates\": \"[42, 42]\" }");
--#
-- source: suite/gis/t/geojson_functions.test:1566
SELECT ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\",\"cordinates\": [42, 42] }");
--#
-- source: suite/gis/t/geojson_functions.test:1570
SELECT ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\",\"cordinates\": \"42, 42\" }");
--#
-- source: suite/gis/t/geojson_functions.test:1577
SELECT ST_GEOMFROMGEOJSON(
"  { \"type\": \"GeometryCollection\", \"geometrie\":     "
"    [                                                    "
"      { \"type\": \"Point\", \"coordinates\":            "
"        [0, 0]                                           "
"      }                                                  "
"    ]                                                    "
"  }");
--#
-- source: suite/gis/t/geojson_functions.test:1587
SELECT ST_GEOMFROMGEOJSON("{ \"type\": \"GeometryCollection\", \"geometries\": { \"type\": \"Point\", \"coordinates\": [0, 0] } }");
--#
-- source: suite/gis/t/geojson_functions.test:1590
SELECT ST_GEOMFROMGEOJSON("{ \"type\": \"Feature\", \"geometry\": { \"type\": \"Point\", \"coordinates\": [0, 0] } }");
--#
-- source: suite/gis/t/geojson_functions.test:1595
SELECT ST_SRID(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 20] }"));
--#
-- source: suite/gis/t/geojson_functions.test:1599
SELECT ST_SRID(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],      "
"      \"crs\":                                           "
"        { \"type\": \"name\", \"properties\":            "
"          { \"name\": \"urn:ogc:def:crs:EPSG::1234\" }   "
"        }                                                "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:1608
SELECT ST_SRID(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],      "
"      \"crs\":                                           "
"        { \"type\": \"name\", \"properties\":            "
"          { \"name\": \"urn:ogc:def:crs:EPSG::1\" }      "
"        }                                                "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:1617
SELECT ST_SRID(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],            "
"      \"crs\":                                                 "
"        { \"type\": \"name\", \"properties\":                  "
"          { \"name\": \"urn:ogc:def:crs:EPSG::4294967295\" }   "
"        }                                                      "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:1626
SELECT ST_SRID(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],      "
"      \"crs\":                                           "
"        { \"type\": \"name\", \"properties\":            "
"          { \"name\": \"EPSG:234\" }                     "
"        }                                                "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:1635
SELECT ST_SRID(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],      "
"      \"crs\":                                           "
"        { \"type\": \"name\", \"properties\":            "
"          { \"name\": \"EPSG:1\" }                       "
"        }                                                "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:1644
SELECT ST_SRID(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],      "
"      \"crs\":                                           "
"        { \"type\": \"name\", \"properties\":            "
"          { \"name\": \"EPSG:4294967295\" }              "
"        }                                                "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:1652
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],      "
"      \"crs\": null                                      "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:1658
SELECT ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],      "
"      \"crs\":                                           "
"        { \"type\": \"name\", \"properties\":            "
"          { \"name\": \"EPSG:4294967296\" }              "
"        }                                                "
"  }");
--#
-- source: suite/gis/t/geojson_functions.test:1667
SELECT ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],      "
"      \"crs\":                                           "
"        { \"type\": \"name\", \"properties\":            "
"          { \"name\": \"EPSG:0\" }                       "
"        }                                                "
"  }");
--#
-- source: suite/gis/t/geojson_functions.test:1676
SELECT ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],      "
"      \"crs\":                                           "
"        { \"type\": \"name\", \"properties\":            "
"          { \"name\": \"EPSG:-1\" }                      "
"        }                                                "
"  }");
--#
-- source: suite/gis/t/geojson_functions.test:1685
SELECT ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],      "
"      \"crs\":                                           "
"        { \"type\": \"name\", \"properties\":            "
"          { \"name\": \"EPSG:-2147483648\" }             "
"        }                                                "
"  }");
--#
-- source: suite/gis/t/geojson_functions.test:1694
SELECT ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],      "
"      \"crs\":                                           "
"        { \"type\": \"name\", \"properties\":            "
"          { \"name\": \"urn:ogc:def:crs:EPSG::0\" }      "
"        }                                                "
"  }");
--#
-- source: suite/gis/t/geojson_functions.test:1703
SELECT ST_GEOMFROMGEOJSON(
"  {   \"type\": \"Point\", \"coordinates\": [10, 20],    "
"      \"crs\":                                           "
"        { \"type\": \"name\", \"properties\":            "
"          { \"name\": \"urn:ogc:def:crs:EPSG::-1\" }     "
"        }                                                "
"  }");
--#
-- source: suite/gis/t/geojson_functions.test:1712
SELECT ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],            "
"      \"crs\":                                                 "
"        { \"type\": \"name\", \"properties\":                  "
"          { \"name\": \"urn:ogc:def:crs:EPSG::-2147483648\" }  "
"        }                                                      "
"  }");
--#
-- source: suite/gis/t/geojson_functions.test:1721
SELECT ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],            "
"      \"crs\":                                                 "
"        { \"type\": \"name\", \"properties\":                  "
"          { \"name\": \"urn:ogc:def:crs:EPSG:4326\" }          "
"        }                                                      "
"  }");
--#
-- source: suite/gis/t/geojson_functions.test:1730
SELECT ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],            "
"      \"crs\":                                                 "
"        { \"type\": \"name\", \"properties\":                  "
"          { \"name\": \"ogc:def:crs:EPSG::4326\" }             "
"        }                                                      "
"  }");
--#
-- source: suite/gis/t/geojson_functions.test:1739
SELECT ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],            "
"      \"crs\":                                                 "
"        { \"type\": \"name\", \"properties\":                  "
"          { \"name\": \"ogc:def:crs:EPSG::\" }                 "
"        }                                                      "
"  }");
--#
-- source: suite/gis/t/geojson_functions.test:1748
SELECT ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],      "
"      \"crs\":                                           "
"        { \"type\": \"name\", \"properties\":            "
"          { \"name\": \"urn:ogc:def:crs:EPSG::\" }       "
"        }                                                "
"  }");
--#
-- source: suite/gis/t/geojson_functions.test:1757
SELECT ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],      "
"      \"crs\":                                           "
"        { \"type\": \"name\", \"properties\":            "
"          { \"name\": \"\" }                             "
"        }                                                "
"  }");
--#
-- source: suite/gis/t/geojson_functions.test:1766
SELECT ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],      "
"      \"crs\":                                           "
"        { \"type\": \"name\", \"properties\":            "
"          { \"name\": \"EPSG=1\" }                       "
"        }                                                "
"  }");
--#
-- source: suite/gis/t/geojson_functions.test:1775
SELECT ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],      "
"      \"crs\":                                           "
"        { \"type\": \"name\", \"properties\":            "
"          { \"name\": \":1\" }                           "
"        }                                                "
"  }");
--#
-- source: suite/gis/t/geojson_functions.test:1784
SELECT ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],      "
"      \"crs\":                                           "
"        { \"type\": \"name\", \"properties\":            "
"          { \"name\": \"EPS:1\" }                        "
"        }                                                "
"  }");
--#
-- source: suite/gis/t/geojson_functions.test:1793
SELECT ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],      "
"      \"crs\":                                           "
"        { \"type\": \"link\", \"properties\":            "
"          { \"href\": \"http://example.com/crs/42\",     "
"            \"type\": \"proj4\"                          "
"          }                                              "
"        }                                                "
"  }");
--#
-- source: suite/gis/t/geojson_functions.test:1803
SELECT ST_SRID(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],      "
"      \"crs\":                                           "
"        { \"type\": \"name\", \"properties\":            "
"          { \"name\": \"EPS:1\" }                        "
"        }                                                "
"  } ", 1 , 4326 ));
--#
-- source: suite/gis/t/geojson_functions.test:1811
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],            "
"      \"crs\":                                                 "
"        { \"type\": \"name\", \"properties\":                  "
"          { \"name\": \"urn:ogc:def:crs:EPSG::1\" }            "
"        }                                                      "
"  }", 1, 0));
--#
-- source: suite/gis/t/geojson_functions.test:1819
SELECT ST_SRID(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],            "
"      \"crs\":                                                 "
"        { \"type\": \"name\", \"properties\":                  "
"          { \"name\": \"urn:ogc:def:crs:EPSG::0\" }            "
"        }                                                      "
"  }", 1, 4326));
--#
-- source: suite/gis/t/geojson_functions.test:1828
SELECT ST_SRID(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],               "
"      \"crs\":                                                    "
"        { \"type\": \"name\", \"properties\":                     "
"          { \"name\": \"urn:ogc:def:crs:OGC:1.3:CRS100\" }        "
"        }                                                         "
"  }", 1));
--#
-- source: suite/gis/t/geojson_functions.test:1837
SELECT ST_SRID(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],               "
"      \"crs\":                                                    "
"        { \"type\": \"name\", \"properties\":                     "
"          { \"name\": \"urn:ogc:def:crs:OGC:1.30:CRS84\" }        "
"        }                                                         "
"  }", 1));
--#
-- source: suite/gis/t/geojson_functions.test:1846
SELECT ST_SRID(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],               "
"      \"crs\":                                                    "
"        { \"type\": \"name\", \"properties\":                     "
"          { : \"urn:ogc:def:crs:OGC:1.3:CRS84\" }                 "
"        }                                                         "
"  }", 1));
--#
-- source: suite/gis/t/geojson_functions.test:1855
SELECT ST_SRID(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],               "
"      \"crs\":                                                    "
"        { \"type\": \"name\", \"properties\":                     "
"          { \"name\": { \"urn:ogc:def:crs:OGC:1.3:CRS84\" } }     "
"        }                                                         "
"  }", 1));
--#
-- source: suite/gis/t/geojson_functions.test:1864
SELECT ST_SRID(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],               "
"      \"crs\":                                                    "
"        { \"type\": \"name\":                                     "
"          { \"name\": \"urn:ogc:def:crs:OGC:1.3:CRS84\" }         "
"        }                                                         "
"  }", 1));
--#
-- source: suite/gis/t/geojson_functions.test:1873
SELECT ST_SRID(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],               "
"      \"crs\":                                                    "
"        { \"type\": \"properties\":                               "
"          { \"name\": \"urn:ogc:def:crs:OGC:1.3:CRS84\" }         "
"        }                                                         "
"  }", 1));
--#
-- source: suite/gis/t/geojson_functions.test:1882
SELECT ST_SRID(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],               "
"      \"crs\":                                                    "
"        { \"type\": \"name\", \"properties\":                     "
"          { \"name\": \" \" }                                     "
"        }                                                         "
"  }", 1));
--#
-- source: suite/gis/t/geojson_functions.test:1891
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],            "
"      \"crs\":                                                 "
"        [                                                      "
"          { \"type\": \"name\", \"properties\":                "
"            { \"name\": \"urn:ogc:def:crs:EPSG::1\" }          "
"          }                                                    "
"        ]                                                      "
"  }", 1));
--#
-- source: suite/gis/t/geojson_functions.test:1902
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],            "
"      \"crs\":                                                 "
"        { \"type\": \"name\", \"properties\":                  "
"          {  }                                                 "
"        }                                                      "
"  }", 1));
--#
-- source: suite/gis/t/geojson_functions.test:1911
SELECT ST_SRID(ST_GEOMFROMGEOJSON(
"  { \"type\": \"GeometryCollection\", \"geometries\":    "
"    [                                                    "
"      { \"type\": \"LineString\", \"coordinates\":       "
"        [                                                "
"          [102.0, 0.0],                                  "
"          [103.0, 1.0],                                  "
"          [104.0, 0.0],                                  "
"          [105.0, 1.0]                                   "
"        ],                                               "
"        \"crs\":                                         "
"          { \"type\": \"name\", \"properties\":          "
"            { \"name\": \"urn:ogc:def:crs:EPSG::2000\" } "
"          }                                              "
"      },                                                 "
"      { \"type\": \"LineString\", \"coordinates\":       "
"        [                                                "
"          [102.0, 0.0],                                  "
"          [103.0, 1.0],                                  "
"          [104.0, 0.0],                                  "
"          [105.0, 1.0]                                   "
"        ],                                               "
"        \"crs\":                                         "
"          { \"type\": \"name\", \"properties\":          "
"            { \"name\": \"urn:ogc:def:crs:EPSG::4326\" } "
"          }                                              "
"      }                                                  "
"    ]                                                    "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:1942
SELECT ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 20], \"crs\": { } }");
--#
-- source: suite/gis/t/geojson_functions.test:1946
SELECT ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, \"20\"] } ");
--#
-- source: suite/gis/t/geojson_functions.test:1950
SELECT ST_GEOMFROMGEOJSON("", -9223372036854775808);
--#
-- source: suite/gis/t/geojson_functions.test:1953
SELECT ST_GEOMFROMGEOJSON("", 9223372036854775807);
--#
-- source: suite/gis/t/geojson_functions.test:1956
SELECT ST_GEOMFROMGEOJSON("", 9223372036854775808);
--#
-- source: suite/gis/t/geojson_functions.test:1959
SELECT ST_GEOMFROMGEOJSON("", 1, -9223372036854775808);
--#
-- source: suite/gis/t/geojson_functions.test:1962
SELECT ST_GEOMFROMGEOJSON("", 1, 9223372036854775807);
--#
-- source: suite/gis/t/geojson_functions.test:1965
SELECT ST_GEOMFROMGEOJSON("", 1, 9223372036854775808);
--#
-- source: suite/gis/t/geojson_functions.test:1969
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", 0));
--#
-- source: suite/gis/t/geojson_functions.test:1973
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", -10));
--#
-- source: suite/gis/t/geojson_functions.test:1977
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", -1000));
--#
-- source: suite/gis/t/geojson_functions.test:1981
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", 5));
--#
-- source: suite/gis/t/geojson_functions.test:1985
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", 100));
--#
-- source: suite/gis/t/geojson_functions.test:1989
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", 10000));
--#
-- source: suite/gis/t/geojson_functions.test:1993
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", "0"));
--#
-- source: suite/gis/t/geojson_functions.test:1997
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", "-10"));
--#
-- source: suite/gis/t/geojson_functions.test:2001
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", "-1000"));
--#
-- source: suite/gis/t/geojson_functions.test:2005
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", "5"));
--#
-- source: suite/gis/t/geojson_functions.test:2009
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", "100"));
--#
-- source: suite/gis/t/geojson_functions.test:2013
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", "10000"));
--#
-- source: suite/gis/t/geojson_functions.test:2017
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", 1.1));
--#
-- source: suite/gis/t/geojson_functions.test:2021
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", (CAST(1 AS DECIMAL))));
--#
-- source: suite/gis/t/geojson_functions.test:2025
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", (CAST(1 AS BINARY))));
--#
-- source: suite/gis/t/geojson_functions.test:2029
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", a));
--#
-- source: suite/gis/t/geojson_functions.test:2034
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", 1, -1));
--#
-- source: suite/gis/t/geojson_functions.test:2038
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", 1, -1000));
--#
-- source: suite/gis/t/geojson_functions.test:2042
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", 1, 4294967296));
--#
-- source: suite/gis/t/geojson_functions.test:2046
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", 1, 4294967295000));
--#
-- source: suite/gis/t/geojson_functions.test:2050
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", 1, "-1"));
--#
-- source: suite/gis/t/geojson_functions.test:2054
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", 1, "-1000"));
--#
-- source: suite/gis/t/geojson_functions.test:2058
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", 1, "4294967296"));
--#
-- source: suite/gis/t/geojson_functions.test:2062
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", 1, "4294967295000"));
--#
-- source: suite/gis/t/geojson_functions.test:2066
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", 1, 1.1));
--#
-- source: suite/gis/t/geojson_functions.test:2070
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", 1, (CAST(1 AS DECIMAL))));
--#
-- source: suite/gis/t/geojson_functions.test:2074
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", 1, (CAST(1 AS BINARY))));
--#
-- source: suite/gis/t/geojson_functions.test:2078
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", 1, a));
--#
-- source: suite/gis/t/geojson_functions.test:2083
SELECT ST_GEOMFROMGEOJSON("{ \"type\": \"Feature\", \"geometry\": [10, 20] }");
--#
-- source: suite/gis/t/geojson_functions.test:2086
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON());
--#
-- source: suite/gis/t/geojson_functions.test:2089
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", 1, 0, 2));
--#
-- source: suite/gis/t/geojson_functions.test:2093
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\":: \"Point\", \"coordinates\": [10, 15] }", 1, 0));
--#
-- source: suite/gis/t/geojson_functions.test:2097
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": [ \"Point\" ], \"coordinates\": [10, 15] }", 1, 0));
--#
-- source: suite/gis/t/geojson_functions.test:2101
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\":  }", 1, 0));
--#
-- source: suite/gis/t/geojson_functions.test:2105
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Geometry\", \"coordinates\": [10, 15] }", 1, 0));
--#
-- source: suite/gis/t/geojson_functions.test:2109
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": { \"Point\" }, \"coordinates\": [10, 15] }", 1, 0));
--#
-- source: suite/gis/t/geojson_functions.test:2113
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"LineString\", \"coordinates\": [[100.0, 0.0, 1.0, 2.0], [101.0, 0.0]] }"));
--#
-- source: suite/gis/t/geojson_functions.test:2117
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Polygon\", \"coordinates\":      "
"    [                                            "
"      [                                          "
"        [100.0, 0.0, 1.0],                       "
"        [101.0, 0.0],                            "
"        [101.0, 1.0],                            "
"        [100.0, 0.0]                             "
"      ]                                          "
"    ]                                            "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:2130
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  {                                                              "
"  \"type\": \"Feature\", \"Point\":                              "
"    { \"type\": \"Point\", \"coordinates\":                      "
"      [-104.99404, 39.75621]                                     "
"    },                                                           "
"  \"properties\":                                                "
"    {                                                            "
"      \"name\": \"Coors Field\",                                 "
"      \"amenity\": \"Baseball Stadium\",                         "
"      \"popupContent\": \"This is where the Rockies play!\"      "
"    }                                                            "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:2145
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  {                                                              "
"  \"type\": \"Feature\", \"name\": , \"geometry\":               "
"    { \"type\": \"Point\", \"coordinates\":                      "
"      [-104.99404, 39.75621]                                     "
"    },                                                           "
"  \"properties\":                                                "
"    {                                                            "
"      \"name\": \"Coors Field\",                                 "
"      \"amenity\": \"Baseball Stadium\",                         "
"      \"popupContent\": \"This is where the Rockies play!\"      "
"    }                                                            "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:2160
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  {                                                              "
"  \"type\": \"Feature\", \"geometry\":                           "
"    { \"type\": \"Point\", \"coordinates\":                      "
"      [-104.99404, 39.75621]                                     "
"    },                                                           "
"  \"properties\":                                                "
"    {                                                            "
"      \"name\": \"Coors Field\", \"abc\",                        "
"      \"amenity\": \"Baseball Stadium\",                         "
"      \"popupContent\": \"This is where the Rockies play!\"      "
"    }                                                            "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:2175
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  {                                                              "
"  \"type\": \"Feature\", \"geometry\":                           "
"    { \"type\": \"Point\", \"coordinates\":                      "
"      [-104.99404, 39.75621]                                     "
"    },                                                           "
"  \"properties\":                                                "
"    {                                                            "
"      \"name\": \"Coors Field\",                                 "
"      \"amenity\": \"Baseball Stadium\",                         "
"      \"type\": \"Point\", \"coordinates\":                      "
"    }                                                            "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:2190
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  {                                                              "
"  \"type\": \"Feature\", \"geometry\":                           "
"    { \"type\": \"Point\", \"coordinates\":                      "
"      [-104.99404, 39.75621]                                     "
"    },                                                           "
"  \"properties\":                                                "
"    {                                                            "
"      \"name\": \"Coors Field\",                                 "
"      \"amenity\": \"Baseball Stadium\",                         "
"      { \"type\": \"Point\", \"coordinates\":                    "
"        [-104.99404, 39.75621]                                   "
"      },                                                         "
"    }                                                            "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:2207
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Polygon\", \"coordinates\":      "
"    [                                            "
"      [                                          "
"        [1, 1]                                   "
"      ]                                          "
"    ]                                            "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:2217
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Polygon\", \"coordinates\":      "
"    [                                            "
"      [                                          "
"        [1, 1],                                  "
"        [2, 2]                                   "
"      ]                                          "
"    ]                                            "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:2228
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Polygon\", \"coordinates\":      "
"    [                                            "
"      [                                          "
"        [1, 1],                                  "
"        [2, 2],                                  "
"        [3, 3]                                   "
"      ]                                          "
"    ]                                            "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:2240
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Polygon\", \"coordinates\":      "
"    [                                            "
"      [                                          "
"        [1, 1],                                  "
"        [1, 4],                                  "
"        [4, 4],                                  "
"        [1, 1]                                   "
"      ],                                         "
"      [                                          "
"        [2, 2]                                   "
"      ]                                          "
"    ]                                            "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:2256
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Polygon\", \"coordinates\":      "
"    [                                            "
"      [                                          "
"        [1, 1],                                  "
"        [1, 4],                                  "
"        [4, 4],                                  "
"        [1, 1]                                   "
"      ],                                         "
"      [                                          "
"        [2, 2],                                  "
"        [2, 3]                                   "
"      ]                                          "
"    ]                                            "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:2273
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Polygon\", \"coordinates\":      "
"    [                                            "
"      [                                          "
"        [1, 1],                                  "
"        [1, 4],                                  "
"        [4, 4],                                  "
"        [1, 1]                                   "
"      ],                                         "
"      [                                          "
"        [2, 2],                                  "
"        [2, 3],                                  "
"        [3, 3]                                   "
"      ]                                          "
"    ]                                            "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:2291
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Polygon\", \"coordinates\":      "
"    [                                            "
"      [                                          "
"        [1, 1],                                  "
"        1,                                       "
"        [4, 4],                                  "
"        [1, 1]                                   "
"      ],                                         "
"      [                                          "
"        [2, 2],                                  "
"        [2, 3],                                  "
"        [3, 3]                                   "
"      ]                                          "
"    ]                                            "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:2309
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Polygon\", \"coordinates\":      "
"    [                                            "
"      [                                          "
"        [1, 1],                                  "
"        [1, 4],                                  "
"        [4, 4],                                  "
"        [1, 1]                                   "
"      ],                                         "
"      [                                          "
"        [2, 2],                                  "
"        0,                                       "
"        [3, 3]                                   "
"      ]                                          "
"    ]                                            "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:2327
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Polygon\", \"coordinates\":      "
"    [                                            "
"      [                                          "
"        [1, 1],                                  "
"        [2, 2, 2],                               "
"        [3, 3, 3, 3],                            "
"        [1, 1]                                   "
"      ]                                          "
"    ]                                            "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:2340
SELECT ST_GEOMFROMGEOJSON(
"{                                      "
"  \"type\" : \"firstName\": \"John\"   "
"}                                      "
);
--#
-- source: suite/gis/t/geojson_functions.test:2346
PREPARE stmt FROM "SELECT ST_GEOMFROMGEOJSON(?, 0, 0)";
--#
-- source: suite/gis/t/geojson_functions.test:2347
PREPARE stmt FROM "SELECT ST_GEOMFROMGEOJSON('', ?, 0)";
--#
-- source: suite/gis/t/geojson_functions.test:2348
PREPARE stmt FROM "SELECT ST_GEOMFROMGEOJSON('', 0, ?)";
--#
-- source: suite/gis/t/geojson_functions.test:2349
PREPARE stmt FROM "SELECT ST_GEOMFROMGEOJSON(?, ?, 0)";
--#
-- source: suite/gis/t/geojson_functions.test:2350
PREPARE stmt FROM "SELECT ST_GEOMFROMGEOJSON(?, 0, ?)";
--#
-- source: suite/gis/t/geojson_functions.test:2351
PREPARE stmt FROM "SELECT ST_GEOMFROMGEOJSON('', ?, ?)";
--#
-- source: suite/gis/t/geojson_functions.test:2352
PREPARE stmt FROM "SELECT ST_GEOMFROMGEOJSON(?, ?, ?)";
--#
-- source: suite/gis/t/geojson_functions.test:2355
SELECT ST_GEOMFROMGEOJSON("{}foo");
--#
-- source: suite/gis/t/geojson_functions.test:2358
SELECT ST_GEOMFROMGEOJSON("[12 foo 13]");
--#
-- source: suite/gis/t/geojson_functions.test:2361
SELECT ST_GEOMFROMGEOJSON("{ \"type\": nul123 } ");
--#
-- source: suite/gis/t/geojson_functions.test:2364
SELECT ST_GEOMFROMGEOJSON("{ \"true\": true, \"false\": false } ");
--#
-- source: suite/gis/t/geojson_functions.test:2367
SELECT ST_GEOMFROMGEOJSON("{ \"true\": tru123 } ");
--#
-- source: suite/gis/t/geojson_functions.test:2370
SELECT ST_GEOMFROMGEOJSON("{ \"false\": fals123 } ");
--#
-- source: suite/gis/t/geojson_functions.test:2373
SELECT ST_GEOMFROMGEOJSON("{ \"hex\": \"\\u0Aa\" } ");
--#
-- source: suite/gis/t/geojson_functions.test:2376
SELECT ST_GEOMFROMGEOJSON("{ \"hex\": \"\\\\0000b\" } ");
--#
-- source: suite/gis/t/geojson_functions.test:2379
SELECT ST_GEOMFROMGEOJSON("{ \"hex\": \"\\uD811b\" } ");
--#
-- source: suite/gis/t/geojson_functions.test:2382
SELECT ST_GEOMFROMGEOJSON("{ \"hex\": \"\\uD811\\uDB99\" } ");
--#
-- source: suite/gis/t/geojson_functions.test:2385
SELECT ST_GEOMFROMGEOJSON("{ \"hex\": \"\\uD811\\uDC01\" } ");
--#
-- source: suite/gis/t/geojson_functions.test:2388
SELECT ST_GEOMFROMGEOJSON("{ \"hex\": \"\\e000G\" } ");
--#
-- source: suite/gis/t/geojson_functions.test:2391
SELECT ST_GEOMFROMGEOJSON("{ \"test ");
--#
-- source: suite/gis/t/geojson_functions.test:2394
SELECT ST_GEOMFROMGEOJSON("{ \"\nabel\": 123 ");
--#
-- source: suite/gis/t/geojson_functions.test:2397
SELECT ST_GEOMFROMGEOJSON("[ -2147483651, 4294967395 ] ");
--#
-- source: suite/gis/t/geojson_functions.test:2400
SELECT ST_GEOMFROMGEOJSON("[ -9223372036854775900, 184467440737095516700] ");
--#
-- source: suite/gis/t/geojson_functions.test:2403
SELECT ST_GEOMFROMGEOJSON("["
  "900000000000000000000000000000000000000000000000000000000000000000000000000000"
  "000000000000000000000000000000000000000000000000000000000000000000000000000000"
  "000000000000000000000000000000000000000000000000000000000000000000000000000000"
  "000000000000000000000000000000000000000000000000000000000000000000000000000"
"]");
--#
-- source: suite/gis/t/geojson_functions.test:2411
SELECT ST_GEOMFROMGEOJSON("[ 1. ] ");
--#
-- source: suite/gis/t/geojson_functions.test:2414
SELECT ST_GEOMFROMGEOJSON("[ 1e1000 ] ");
--#
-- source: suite/gis/t/geojson_functions.test:2417
SELECT ST_GEOMFROMGEOJSON("[ 1e ] ");
--#
-- source: suite/gis/t/geojson_functions.test:2420
SELECT ST_GEOMFROMGEOJSON("[ -92233720368547759, 1844674407370955167] ");
--#
-- source: suite/gis/t/geojson_functions.test:2423
SELECT ST_GEOMFROMGEOJSON("[ -214748365, 429496739 ] ");
--#
-- source: suite/gis/t/geojson_functions.test:2426
SELECT ST_GEOMFROMGEOJSON("[ -0 ]");
--#
-- source: suite/gis/t/geojson_functions.test:2429
SELECT ST_GEOMFROMGEOJSON("{ \"\\u0000\" }");
--#
-- source: suite/gis/t/geojson_functions.test:2432
SELECT ST_GEOMFROMGEOJSON("{ \"\\u06FF\" }");
--#
-- source: suite/gis/t/geojson_functions.test:2435
SELECT ST_GEOMFROMGEOJSON("{ \"\\uFFFF\" }");
--#
-- source: suite/gis/t/geojson_functions.test:2438
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON("{ \"type\": \"Point\", \"coordinates\": [4294967295, 9223372036854775807] }", 1, 0));
--#
-- source: suite/gis/t/geojson_functions.test:2441
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON("{ \"type\": \"Point\", \"coordinates\": [18446744073709551615, 9223372036854775807] }", 1, 0));
--#
-- source: suite/gis/t/geojson_functions.test:2444
SELECT ST_AsGeoJSON(ST_GeomFromGeoJSON('{"type":"Point","coordinates":[2e308,-0]}'));
--#
-- source: suite/gis/t/geojson_functions.test:2452
SELECT ST_GEOMFROMGEOJSON(
"{                      "
"  \"type\": \"Point\", "
"  \"coordinates\": [ ] "
"}                      "
);
--#
-- source: suite/gis/t/geojson_functions.test:2460
SELECT ST_GEOMFROMGEOJSON(
"{                                "
"  \"type\": \"Point\",           "
"  \"coordinates\": [ [ 1, 2 ] ]  "
"}                                "
);
--#
-- source: suite/gis/t/geojson_functions.test:2468
SELECT ST_GEOMFROMGEOJSON(
"{                            "
"  \"type\": \"Point\",       "
"  \"coordinates\": [ [ ] ]   "
"}                            "
);
--#
-- source: suite/gis/t/geojson_functions.test:2476
SELECT ST_GEOMFROMGEOJSON(
"{                              "
"  \"type\": \"Point\",         "
"  \"coordinates\": [ [ [ ] ] ] "
"}                              "
);
--#
-- source: suite/gis/t/geojson_functions.test:2486
SELECT ST_GEOMFROMGEOJSON(
"{                            "
"  \"type\": \"LineString\",  "
"  \"coordinates\": [ ]       "
"}                            "
);
--#
-- source: suite/gis/t/geojson_functions.test:2494
SELECT ST_GEOMFROMGEOJSON(
"{                            "
"  \"type\": \"LineString\",  "
"  \"coordinates\": [ [ ] ]   "
"}                            "
);
--#
-- source: suite/gis/t/geojson_functions.test:2502
SELECT ST_GEOMFROMGEOJSON(
"{                                    "
"  \"type\": \"LineString\",          "
"  \"coordinates\": [ 101.0, 1.0 ]    "
"}                                    "
);
--#
-- source: suite/gis/t/geojson_functions.test:2510
SELECT ST_GEOMFROMGEOJSON(
"{                                          "
"  \"type\": \"LineString\",                "
"  \"coordinates\": [ [ [ 101.0, 1.0 ] ] ]  "
"}                                          "
);
--#
-- source: suite/gis/t/geojson_functions.test:2520
SELECT ST_GEOMFROMGEOJSON(
"{                          "
"  \"type\": \"Polygon\",   "
"  \"coordinates\": [ ]     "
"}                          "
);
--#
-- source: suite/gis/t/geojson_functions.test:2528
SELECT ST_GEOMFROMGEOJSON(
"{                          "
"  \"type\": \"Polygon\",   "
"  \"coordinates\": [ [ ] ] "
"}                          "
);
--#
-- source: suite/gis/t/geojson_functions.test:2536
SELECT ST_GEOMFROMGEOJSON(
"{                                "
"  \"type\": \"Polygon\",         "
"  \"coordinates\": [ [ [ ] ] ]   "
"}                                "
);
--#
-- source: suite/gis/t/geojson_functions.test:2544
SELECT ST_GEOMFROMGEOJSON(
"{                                    "
"  \"type\": \"Polygon\",             "
"  \"coordinates\": [ [ [ [ ] ] ] ]   "
"}                                    "
);
--#
-- source: suite/gis/t/geojson_functions.test:2552
SELECT ST_GEOMFROMGEOJSON(
"{                                    "
"  \"type\": \"Polygon\",             "
"  \"coordinates\": [ 100.0, 0.0 ]    "
"}                                    "
);
--#
-- source: suite/gis/t/geojson_functions.test:2560
SELECT ST_GEOMFROMGEOJSON(
"{                                      "
"  \"type\": \"Polygon\",               "
"  \"coordinates\": [ [ 100.0, 0.0 ] ]  "
"}                                      "
);
--#
-- source: suite/gis/t/geojson_functions.test:2568
SELECT ST_GEOMFROMGEOJSON(
"{                                              "
"  \"type\": \"Polygon\",                       "
"  \"coordinates\": [ [ [ [ 100.0, 0.0 ] ] ] ]  "
"}                                              "
);
--#
-- source: suite/gis/t/geojson_functions.test:2585
SELECT ST_GEOMFROMGEOJSON(
"{                                              "
"  \"type\": \"Polygon\",                       "
"  \"coordinates\": [ [ [ 100.0, 0.0 ] ] ]      "
"}                                              "
);
--#
-- source: suite/gis/t/geojson_functions.test:2593
SELECT ST_GEOMFROMGEOJSON(
"{                        "
"  \"type\": \"Polygon\", "
"  \"coordinates\":       "
"  [ [                    "
"    [ 100.0, 0.0 ],      "
"    [ 100.0, 0.0 ]       "
"  ] ]                    "
"}                        "
);
--#
-- source: suite/gis/t/geojson_functions.test:2605
SELECT ST_GEOMFROMGEOJSON(
"{                          "
"  \"type\": \"Polygon\",   "
"  \"coordinates\":         "
"  [ [                      "
"    [ 100.0, 0.0 ],        "
"    [ 100.0, 0.0 ],        "
"    [ 100.0, 0.0 ]         "
"  ] ]                      "
"}                          "
);
--#
-- source: suite/gis/t/geojson_functions.test:2619
SELECT ST_GEOMFROMGEOJSON(
"{                          "
"  \"type\": \"Polygon\",   "
"  \"coordinates\":         "
"  [ [                      "
"    [ 100.0, 0.0 ],        "
"    [ 101.0, 0.0 ],        "
"    [ 102.0, 0.0 ],        "
"    [ 100.1, 0.0 ]         "
"  ] ]                      "
"}                          "
);
--#
-- source: suite/gis/t/geojson_functions.test:2633
SELECT ST_GEOMFROMGEOJSON(
"{                        "
"  \"type\": \"Polygon\", "
"  \"coordinates\":       "
"  [ [                    "
"    [ 100.0, 0.0 ],      "
"    [ 101.0, 0.0 ],      "
"    [ 102.0, 0.0 ],      "
"    [ 100.0, 0.1 ]       "
"  ] ]                    "
"}                        "
);
--#
-- source: suite/gis/t/geojson_functions.test:2647
SELECT ST_GEOMFROMGEOJSON(
"{                          "
"  \"type\": \"Polygon\",   "
"  \"coordinates\":         "
"  [                        "
"    [                      "
"      [ 100.0, 0.0 ],      "
"      [ 101.0, 0.0 ],      "
"      [ 102.0, 0.0 ],      "
"      [ 100.0, 0.0 ]       "
"    ],                     "
"    [                      "
"      [ 10.0, 2.0 ],       "
"      [ 11.0, 2.2 ],       "
"      [ 12.0, 2.3 ],       "
"      [ 10.0, 2.1 ]        "
"    ]                      "
"  ]                        "
"}                          "
);
--#
-- source: suite/gis/t/geojson_functions.test:2669
SELECT ST_GEOMFROMGEOJSON(
"{                        "
"  \"type\": \"Polygon\", "
"  \"coordinates\":       "
"  [                      "
"    [                    "
"      [ 100.0, 0.0 ],    "
"      [ 101.0, 0.0 ],    "
"      [ 102.0, 0.0 ],    "
"      [ 100.0, 0.0 ]     "
"    ],                   "
"    [                    "
"      [ 10.0, 2.0 ],     "
"      [ 11.0, 2.2 ],     "
"      [ 12.0, 2.3 ],     "
"      [ 10.1, 2.0 ]      "
"    ]                    "
"  ]                      "
"}                        "
);
--#
-- source: suite/gis/t/geojson_functions.test:2693
SELECT ST_GEOMFROMGEOJSON(
"{                            "
"  \"type\": \"MultiPoint\",  "
"  \"coordinates\": [ ]       "
"}                            "
);
--#
-- source: suite/gis/t/geojson_functions.test:2701
SELECT ST_GEOMFROMGEOJSON(
"{                            "
"  \"type\": \"MultiPoint\",  "
"  \"coordinates\": [ [ ] ]   "
"}                            "
);
--#
-- source: suite/gis/t/geojson_functions.test:2709
SELECT ST_GEOMFROMGEOJSON(
"{                                "
"  \"type\": \"MultiPoint\",      "
"  \"coordinates\": [ [ [ ] ] ]   "
"}                                "
);
--#
-- source: suite/gis/t/geojson_functions.test:2717
SELECT ST_GEOMFROMGEOJSON(
"{                                  "
"  \"type\": \"MultiPoint\",        "
"  \"coordinates\": [ 100.0, 0.0 ]  "
"}                                  "
);
--#
-- source: suite/gis/t/geojson_functions.test:2725
SELECT ST_GEOMFROMGEOJSON(
"{                                          "
"  \"type\": \"MultiPoint\",                "
"  \"coordinates\": [ [ [ 100.0, 0.0 ] ] ]  "
"}                                          "
);
--#
-- source: suite/gis/t/geojson_functions.test:2735
SELECT ST_GEOMFROMGEOJSON(
"{                                "
"  \"type\": \"MultiLineString\", "
"  \"coordinates\": [ ]           "
"}                                "
);
--#
-- source: suite/gis/t/geojson_functions.test:2743
SELECT ST_GEOMFROMGEOJSON(
"{                                  "
"  \"type\": \"MultiLineString\",   "
"  \"coordinates\": [ [ ] ]         "
"}                                  "
);
--#
-- source: suite/gis/t/geojson_functions.test:2751
SELECT ST_GEOMFROMGEOJSON(
"{                                  "
"  \"type\": \"MultiLineString\",   "
"  \"coordinates\": [ [ [ ] ] ]     "
"}                                  "
);
--#
-- source: suite/gis/t/geojson_functions.test:2759
SELECT ST_GEOMFROMGEOJSON(
"{                                    "
"  \"type\": \"MultiLineString\",     "
"  \"coordinates\": [ [ [ [ ] ] ] ]   "
"}                                    "
);
--#
-- source: suite/gis/t/geojson_functions.test:2767
SELECT ST_GEOMFROMGEOJSON(
"{                                  "
"  \"type\": \"MultiLineString\",   "
"  \"coordinates\": [ 100.0, 0.0 ]  "
"}                                  "
);
--#
-- source: suite/gis/t/geojson_functions.test:2775
SELECT ST_GEOMFROMGEOJSON(
"{                                      "
"  \"type\": \"MultiLineString\",       "
"  \"coordinates\": [ [ 100.0, 0.0 ] ]  "
"}                                      "
);
--#
-- source: suite/gis/t/geojson_functions.test:2783
SELECT ST_GEOMFROMGEOJSON(
"{                                              "
"  \"type\": \"MultiLineString\",               "
"  \"coordinates\": [ [ [ [ 100.0, 0.0 ] ] ] ]  "
"}                                              "
);
--#
-- source: suite/gis/t/geojson_functions.test:2793
SELECT ST_GEOMFROMGEOJSON(
"{                              "
"  \"type\": \"MultiPolygon\",  "
"  \"coordinates\": [ ]         "
"}                              "
);
--#
-- source: suite/gis/t/geojson_functions.test:2801
SELECT ST_GEOMFROMGEOJSON(
"{                              "
"  \"type\": \"MultiPolygon\",  "
"  \"coordinates\": [ [ ] ]     "
"}                              "
);
--#
-- source: suite/gis/t/geojson_functions.test:2809
SELECT ST_GEOMFROMGEOJSON(
"{                              "
"  \"type\": \"MultiPolygon\",  "
"  \"coordinates\": [ [ [ ] ] ] "
"}                              "
);
--#
-- source: suite/gis/t/geojson_functions.test:2817
SELECT ST_GEOMFROMGEOJSON(
"{                                  "
"  \"type\": \"MultiPolygon\",      "
"  \"coordinates\": [ [ [ [ ] ] ] ] "
"}                                  "
);
--#
-- source: suite/gis/t/geojson_functions.test:2825
SELECT ST_GEOMFROMGEOJSON(
"{                                  "
"  \"type\": \"MultiPolygon\",      "
"  \"coordinates\": [ 102.0, 2.0 ]  "
"}                                  "
);
--#
-- source: suite/gis/t/geojson_functions.test:2833
SELECT ST_GEOMFROMGEOJSON(
"{                              "
"  \"type\": \"MultiPolygon\",  "
"  \"coordinates\":             "
"  [                            "
"    [ 102.0, 2.0 ],            "
"    [ 103.0, 2.0 ],            "
"    [ 103.0, 3.0 ],            "
"    [ 102.0, 3.0 ],            "
"    [ 102.0, 2.0 ],            "
"    [ 100.0, 0.0 ],            "
"    [ 101.0, 0.0 ],            "
"    [ 101.0, 1.0 ],            "
"    [ 100.0, 1.0 ],            "
"    [ 100.0, 0.0 ]             "
"  ]                            "
"}                              "
);
--#
-- source: suite/gis/t/geojson_functions.test:2853
SELECT ST_GEOMFROMGEOJSON(
"{                              "
"  \"type\": \"MultiPolygon\",  "
"  \"coordinates\":             "
"  [                            "
"    [                          "
"      [ 102.0, 2.0 ],          "
"      [ 103.0, 2.0 ],          "
"      [ 103.0, 3.0 ],          "
"      [ 102.0, 3.0 ],          "
"      [ 102.0, 2.0 ]           "
"    ],                         "
"    [                          "
"      [ 100.0, 0.0 ],          "
"      [ 101.0, 0.0 ],          "
"      [ 101.0, 1.0 ],          "
"      [ 100.0, 1.0 ],          "
"      [ 100.0, 0.0 ]           "
"    ]                          "
"  ]                            "
"}                              "
);
--#
-- source: suite/gis/t/geojson_functions.test:2877
SELECT ST_GEOMFROMGEOJSON(
"{                              "
"  \"type\": \"MultiPolygon\",  "
"  \"coordinates\":             "
"  [                            "
"    [                          "
"      [                        "
"        [                      "
"          [ 102.0, 2.0 ],      "
"          [ 103.0, 2.0 ],      "
"          [ 103.0, 3.0 ],      "
"          [ 102.0, 3.0 ],      "
"          [ 102.0, 2.0 ]       "
"        ]                      "
"      ]                        "
"    ],                         "
"    [                          "
"      [ 100.0, 0.0 ],          "
"      [ 101.0, 0.0 ],          "
"      [ 101.0, 1.0 ],          "
"      [ 100.0, 1.0 ],          "
"      [ 100.0, 0.0 ]           "
"    ]                          "
"  ]                            "
"}                              "
);
--#
-- source: suite/gis/t/geojson_functions.test:2907
SELECT ST_GEOMFROMGEOJSON(
"{                                              "
"  \"type\": \"MultiPolygon\",                  "
"  \"coordinates\": [ [ [ [ 102.0, 2.0 ] ] ] ]  "
"}                                              "
);
--#
-- source: suite/gis/t/geojson_functions.test:2915
SELECT ST_GEOMFROMGEOJSON(
"{                              "
"  \"type\": \"MultiPolygon\",  "
"  \"coordinates\":             "
"  [                            "
"    [                          "
"      [                        "
"        [ 103.0, 3.0 ],        "
"        [ 102.0, 2.0 ]         "
"      ]                        "
"    ]                          "
"  ]                            "
"}                              "
);
--#
-- source: suite/gis/t/geojson_functions.test:2931
SELECT ST_GEOMFROMGEOJSON(
"{                              "
"  \"type\": \"MultiPolygon\",  "
"  \"coordinates\":             "
"  [                            "
"    [                          "
"      [                        "
"        [ 102.0, 2.0 ],        "
"        [ 103.0, 3.0 ],        "
"        [ 102.0, 2.0 ]         "
"      ]                        "
"    ]                          "
"  ]                            "
"}                              "
);
--#
-- source: suite/gis/t/geojson_functions.test:2949
SELECT ST_GEOMFROMGEOJSON(
"{                              "
"  \"type\": \"MultiPolygon\",  "
"  \"coordinates\":             "
"  [                            "
"    [                          "
"      [                        "
"        [ 102.0, 2.0 ],        "
"        [ 103.0, 2.0 ],        "
"        [ 103.0, 3.0 ],        "
"        [ 102.1, 2.0 ]         "
"      ]                        "
"    ]                          "
"  ]                            "
"}                              "
);
--#
-- source: suite/gis/t/geojson_functions.test:2967
SELECT ST_GEOMFROMGEOJSON(
"{                              "
"  \"type\": \"MultiPolygon\",  "
"  \"coordinates\":             "
"  [                            "
"    [                          "
"      [                        "
"        [ 102.0, 2.0 ],        "
"        [ 103.0, 2.0 ],        "
"        [ 103.0, 3.0 ],        "
"        [ 102.0, 2.1 ]         "
"      ]                        "
"    ]                          "
"  ]                            "
"}                              "
);
--#
-- source: suite/gis/t/geojson_functions.test:2991
SELECT ST_GEOMFROMGEOJSON(
"{                                    "
"  \"type\": \"GeometryCollection\",  "
"  \"geometries\": [ [ ] ]            "
"}                                    "
);
--#
-- source: suite/gis/t/geojson_functions.test:2999
SELECT ST_GEOMFROMGEOJSON(
"{                                    "
"  \"type\": \"GeometryCollection\",  "
"  \"geometries\": [10, 20]           "
"}                                    "
);
--#
-- source: suite/gis/t/geojson_functions.test:3007
SELECT ST_GEOMFROMGEOJSON(
"{                                      "
"  \"type\": \"GeometryCollection\",    "
"  \"geometries\": [\"foo\", \"bar\"]   "
"}                                      "
);
--#
-- source: suite/gis/t/geojson_functions.test:3015
SELECT ST_GEOMFROMGEOJSON(
"{                                    "
"  \"type\": \"GeometryCollection\",  "
"  \"geometries\": [ foo ]            "
"}                                    "
);
--#
-- source: suite/gis/t/geojson_functions.test:3023
SELECT ST_GEOMFROMGEOJSON(
"{                                    "
"  \"type\": \"GeometryCollection\",  "
"  \"geometries\": [ null ]           "
"}                                    "
);
--#
-- source: suite/gis/t/geojson_functions.test:3031
SELECT ST_GEOMFROMGEOJSON(
"{                                                          "
"  \"type\": \"GeometryCollection\",                        "
"  \"geometries\":                                          "
"  [                                                        "
"    {   \"type\": \"Point\",   \"coordinates\": [1, 2] },  "
"    [ ]                                                    "
"  ]                                                        "
"}                                                          "
);
--#
-- source: suite/gis/t/geojson_functions.test:3043
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 11)"), 5, 0)));
--#
-- source: suite/gis/t/geojson_functions.test:3045
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(-10 -11)"), 5, 1)));
--#
-- source: suite/gis/t/geojson_functions.test:3048
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(1.7976931348623157E+308 1.7976931348623157E+308)"), 100, 2), 1, 0));
--#
-- source: suite/gis/t/geojson_functions.test:3051
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(1.7976931348623157E-308 1.7976931348623157E-308)"), 100, 3), 1, 0));
--#
-- source: suite/gis/t/geojson_functions.test:3053
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(ST_ASGEOJSON(ST_GEOMFROMTEXT("LINESTRING(30 10, 10 30, 40 40)"), 10, 4)));
--#
-- source: suite/gis/t/geojson_functions.test:3055
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(ST_ASGEOJSON(ST_GEOMFROMTEXT("LINESTRING(0 0, 0 10, 10 10, 10 0)"), 10, 5)));
--#
-- source: suite/gis/t/geojson_functions.test:3057
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(ST_ASGEOJSON(ST_GEOMFROMTEXT("POLYGON((30 10, 40 40, 20 40, 10 20,30 10))"), 20, 6)));
--#
-- source: suite/gis/t/geojson_functions.test:3059
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(ST_ASGEOJSON(ST_GEOMFROMTEXT("POLYGON((35 10, 45 45, 15 40, 10 20, 35 10),"
                                    "(20 30, 35 35, 30 20,20 30))"), 20, 7)));
--#
-- source: suite/gis/t/geojson_functions.test:3062
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(ST_ASGEOJSON(ST_GEOMFROMTEXT("MULTIPOINT(10 40, 40 30, 20 20, 30 10)"))));
--#
-- source: suite/gis/t/geojson_functions.test:3064
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(ST_ASGEOJSON(ST_GEOMFROMTEXT("MULTIPOINT(0 0, 10 10, 20 20, 30 30, 40 40)"))));
--#
-- source: suite/gis/t/geojson_functions.test:3066
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(ST_ASGEOJSON(ST_GEOMFROMTEXT("MULTILINESTRING((10 10, 20 20, 10 40),"
                                    "(40 40, 30 30, 40 20, 30 10))"))));
--#
-- source: suite/gis/t/geojson_functions.test:3070
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(ST_ASGEOJSON(ST_GEOMFROMTEXT("MULTILINESTRING((10 10, 20 20, 10 40),"
                                    "(40 40, 30 30, 40 20, 30 10),"
                                    "(10 10, 20 20, 50 50, 100 100))")), 1, 0));
--#
-- source: suite/gis/t/geojson_functions.test:3074
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(ST_ASGEOJSON(ST_GEOMFROMTEXT("MULTIPOLYGON(((40 40, 20 45, 45 30, 40 40)),"
                                    "((20 35, 10 30, 10 10, 30 5, 45 20, 20 35)))"))));
--#
-- source: suite/gis/t/geojson_functions.test:3077
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(ST_ASGEOJSON(ST_GEOMFROMTEXT("MULTIPOLYGON(((40 40, 20 45, 45 30, 40 40)),"
                                    "((20 35, 10 30, 10 10, 30 5, 45 20, 20 35),"
                                    "(30 20, 20 15, 20 25, 30 20)))"))));
--#
-- source: suite/gis/t/geojson_functions.test:3081
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(ST_ASGEOJSON(ST_GEOMFROMTEXT("GEOMETRYCOLLECTION()"))));
--#
-- source: suite/gis/t/geojson_functions.test:3083
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(ST_ASGEOJSON(ST_GEOMFROMTEXT("GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(10 20)))"))));
--#
-- source: suite/gis/t/geojson_functions.test:3085
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(ST_ASGEOJSON(ST_GEOMFROMTEXT("GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION()))"))));
--#
-- source: suite/gis/t/geojson_functions.test:3088
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(ST_ASGEOJSON(ST_GEOMFROMTEXT("GEOMETRYCOLLECTION( "
                                    "GEOMETRYCOLLECTION(POINT(10 20)),"
                                    "GEOMETRYCOLLECTION(LINESTRING(0 0, 100 100)),"
                                    "GEOMETRYCOLLECTION(POLYGON((0 0, 0 10, 10 10, 0 0)))"
                                    ")"
                                  )), 1, 0));
--#
-- source: suite/gis/t/geojson_functions.test:3095
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(ST_ASGEOJSON(ST_GEOMFROMTEXT("GEOMETRYCOLLECTION( "
                                    "POINT(4 6),"
                                    "LINESTRING(4 6,7 10),"
                                    "POLYGON ((30 10, 40 40, 20 40, 10 20, 30 10)),"
                                    "MULTIPOINT (10 40, 40 30, 20 20, 30 10),"
                                    "MULTILINESTRING ((10 10, 20 20, 10 40),"
                                      "(40 40, 30 30, 40 20, 30 10)),"
                                    "MULTIPOLYGON (((30 20, 45 40, 10 40, 30 20)),"
                                      "((15 5, 40 10, 10 20, 5 10, 15 5)))"
                                    ")"
                                  ))));
--#
-- source: suite/gis/t/geojson_functions.test:3107
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(ST_ASGEOJSON(ST_GEOMFROMTEXT("GEOMETRYCOLLECTION( "
                                    "POINT(4 6),"
                                    "GEOMETRYCOLLECTION("
                                      "POLYGON ((30 10, 40 40, 20 40, 10 20, 30 10)),"
                                      "MULTIPOINT (10 40, 40 30, 20 20, 30 10),"
                                      "MULTILINESTRING ((10 10, 20 20, 10 40),"
                                        "(40 40, 30 30, 40 20, 30 10)),"
                                      "MULTIPOLYGON (((30 20, 45 40, 10 40, 30 20)),"
                                        "((15 5, 40 10, 10 20, 5 10, 15 5)))"
                                      "),"
                                    "POINT(6 4)"
                                    ")"
                                  ))));
--#
-- source: suite/gis/t/geojson_functions.test:3121
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [102.0, 0.0]}"));
--#
-- source: suite/gis/t/geojson_functions.test:3124
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"LineString\", \"coordinates\": "
  "[ [102.0, 0.0], [103.0, 1.0], [104.0, 0.0], [105.0, 1.0] ] }"));
--#
-- source: suite/gis/t/geojson_functions.test:3128
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"MultiPoint\", \"coordinates\": "
  "[ [-105.01, 39.57],[-80.66, 35.0] ] }"));
--#
-- source: suite/gis/t/geojson_functions.test:3132
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
"  { \"type\": \"MultiLineString\", \"coordinates\":      "
"  [                                                      "
"    [                                                    "
"      [-101.5, 39.662],                                  "
"      [-101.75, 39.2415],                                "
"      [-101.23, 39.2415],                                "
"      [-101.749, 39.7984],                               "
"      [-101.5, 39.011]                                   "
"    ],                                                   "
"    [                                                    "
"      [-99.23, 38.6605],                                 "
"      [-99.56, 38.727],                                  "
"      [-99.25, 38.018]                                   "
"    ],                                                   "
"    [                                                    "
"      [-98.499, 38.913],                                 "
"      [-98.499, 38.913],                                 "
"      [-98.38, 38.15],                                   "
"      [-97.5, 38.629]                                    "
"    ]                                                    "
"  ]                                                      "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:3156
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Polygon\", \"coordinates\":      "
"  [                                              "
"    [                                            "
"      [41.83, 71.01],                            "
"      [56.95, 33.75],                            "
"      [21.79, 36.56],                            "
"      [41.83, 71.01]                             "
"    ]                                            "
"  ]                                              "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:3168
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Polygon\", \"coordinates\":      "
"  [                                              "
"    [                                            "
"      [41.83, 71.01],                            "
"      [56.95, 33.75],                            "
"      [21.79, 36.56],                            "
"      [41.83, 71.01]                             "
"    ],                                           "
"    [                                            "
"      [15.40, 15.40],                            "
"      [15.40, 25.40],                            "
"      [25.40, 25.40],                            "
"      [15.40, 15.40]                             "
"    ]                                            "
"  ]                                              "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:3186
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
"  { \"type\": \"MultiPolygon\", \"coordinates\":     "
"  [                                                  "
"    [                                                "
"      [                                              "
"        [102.0, 2.0],                                "
"        [103.0, 2.0],                                "
"        [103.0, 3.0],                                "
"        [102.0, 3.0],                                "
"        [102.0, 2.0]                                 "
"      ]                                              "
"    ],                                               "
"    [                                                "
"      [                                              "
"        [100.0, 0.0],                                "
"        [101.0, 0.0],                                "
"        [101.0, 1.0],                                "
"        [100.0, 1.0],                                "
"        [100.0, 0.0]                                 "
"      ]                                              "
"    ]                                                "
"  ]                                                  "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:3210
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
"  { \"type\": \"MultiPolygon\", \"coordinates\":     "
"  [                                                  "
"    [                                                "
"      [                                              "
"        [102.0, 2.0],                                "
"        [103.0, 2.0],                                "
"        [103.0, 3.0],                                "
"        [102.0, 3.0],                                "
"        [102.0, 2.0]                                 "
"      ],                                             "
"      [                                              "
"        [1.0, 0.0],                                  "
"        [0.0, 0.0],                                  "
"        [0.0, 1.0],                                  "
"        [1.0, 0.0]                                   "
"      ]                                              "
"    ],                                               "
"    [                                                "
"      [                                              "
"        [100.0, 0.0],                                "
"        [101.0, 0.0],                                "
"        [101.0, 1.0],                                "
"        [100.0, 1.0],                                "
"        [100.0, 0.0]                                 "
"      ]                                              "
"    ]                                                "
"  ]                                                  "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:3240
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
"  { \"type\": \"GeometryCollection\", \"geometries\":    "
"    [ ]                                                  "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:3245
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
"  { \"type\": \"GeometryCollection\", \"geometries\":          "
"    [                                                          "
"      { \"type\": \"GeometryCollection\", \"geometries\":      "
"        [                                                      "
"          { \"type\": \"GeometryCollection\", \"geometries\":  "
"            [ ]                                                "
"          }                                                    "
"        ]                                                      "
"      }                                                        "
"    ]                                                          "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:3258
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
"  { \"type\": \"GeometryCollection\", \"geometries\":    "
"    [                                                    "
"      { \"type\": \"LineString\", \"coordinates\":       "
"        [                                                "
"          [102.0, 0.0],                                  "
"          [103.0, 1.0],                                  "
"          [104.0, 0.0],                                  "
"          [105.0, 1.0]                                   "
"        ]                                                "
"      },                                                 "
"      { \"type\": \"LineString\", \"coordinates\":       "
"        [                                                "
"          [102.0, 0.0],                                  "
"          [103.0, 1.0],                                  "
"          [104.0, 0.0],                                  "
"          [105.0, 1.0]                                   "
"        ]                                                "
"      }                                                  "
"    ]                                                    "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:3280
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
"  { \"type\": \"GeometryCollection\", \"geometries\":    "
"    [                                                    "
"      { \"type\": \"LineString\", \"coordinates\":       "
"        [                                                "
"          [102.0, 0.0],                                  "
"          [103.0, 1.0],                                  "
"          [104.0, 0.0],                                  "
"          [105.0, 1.0]                                   "
"        ]                                                "
"      },                                                 "
"      { \"type\": \"LineString\", \"coordinates\":       "
"        [                                                "
"          [102.0, 0.0],                                  "
"          [103.0, 1.0],                                  "
"          [104.0, 0.0],                                  "
"          [105.0, 1.0]                                   "
"        ]                                                "
"      },                                                 "
"      { \"type\": \"Point\", \"coordinates\":            "
"        [102.0, 0.0]                                     "
"      }                                                  "
"    ]                                                    "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:3305
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
"  { \"type\": \"GeometryCollection\", \"geometries\":      "
"    [                                                      "
"      { \"type\": \"Point\", \"coordinates\":              "
"        [102.0, 0.5]                                       "
"      },                                                   "
"      { \"type\": \"Point\", \"coordinates\":              "
"        [102.0, 0.5]                                       "
"      },                                                   "
"      { \"type\": \"GeometryCollection\", \"geometries\":  "
"        [                                                  "
"          { \"type\": \"Point\", \"coordinates\":          "
"            [102.0, 0.5]                                   "
"          },                                               "
"          { \"type\": \"Point\", \"coordinates\":          "
"            [102.0, 0.5]                                   "
"          }                                                "
"        ]                                                  "
"      },                                                   "
"      { \"type\": \"Point\", \"coordinates\":              "
"        [102.0, 0.5]                                       "
"      }                                                    "
"    ]                                                      "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:3330
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
"  { \"type\": \"GeometryCollection\", \"geometries\":      "
"    [                                                      "
"      { \"type\": \"MultiPoint\", \"coordinates\":         "
"        [                                                  "
"          [-105.01, 39.57],                                "
"          [-80.66, 35.0]                                   "
"        ]                                                  "
"      },                                                   "
"      { \"type\": \"Point\", \"coordinates\":              "
"        [102.0, 0.5]                                       "
"      },                                                   "
"      { \"type\": \"Point\", \"coordinates\":              "
"        [102.0, 0.5]                                       "
"      },                                                   "
"      { \"type\": \"GeometryCollection\", \"geometries\":  "
"        [                                                  "
"          { \"type\": \"Point\", \"coordinates\":          "
"            [102.0, 0.5]                                   "
"          },                                               "
"          { \"type\": \"Point\", \"coordinates\":          "
"            [102.0, 0.5]                                   "
"          }                                                "
"        ]                                                  "
"      },                                                   "
"      { \"type\": \"Point\", \"coordinates\":              "
"        [102.0, 0.5]                                       "
"      }                                                    "
"    ]                                                      "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:3361
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
"  { \"type\": \"GeometryCollection\", \"geometries\":      "
"  [                                                        "
"    { \"type\": \"Point\", \"coordinates\":                "
"      [-105.01621, 39.57422]                               "
"    },                                                     "
"    { \"type\": \"MultiPoint\", \"coordinates\":           "
"      [                                                    "
"        [-105.01, 39.57],                                  "
"        [-80.66, 35.05]                                    "
"      ]                                                    "
"    },                                                     "
"    { \"type\": \"LineString\", \"coordinates\":           "
"      [                                                    "
"        [-101.5, 39.662],                                  "
"        [-101.75, 39.2415],                                "
"        [-101.64, 39.2415]                                 "
"      ]                                                    "
"    },                                                     "
"    { \"type\": \"MultiLineString\", \"coordinates\":      "
"      [                                                    "
"        [                                                  "
"          [-101.5, 39.662],                                "
"          [-101.75, 39.2415],                              "
"          [-101.23, 39.2415],                              "
"          [-101.749, 39.7984],                             "
"          [-101.5, 39.011]                                 "
"        ],                                                 "
"        [                                                  "
"          [-99.23, 38.6605],                               "
"          [-99.56, 38.727],                                "
"          [-99.25, 38.018]                                 "
"        ],                                                 "
"        [                                                  "
"          [-98.499, 38.913],                               "
"          [-98.499, 38.913],                               "
"          [-98.38, 38.15],                                 "
"          [-97.5, 38.629]                                  "
"        ]                                                  "
"      ]                                                    "
"    },                                                     "
"    { \"type\": \"Polygon\", \"coordinates\":              "
"      [                                                    "
"        [                                                  "
"          [41.83,71.01],                                   "
"          [56.95,33.75],                                   "
"          [21.79,36.56],                                   "
"          [41.83,71.01]                                    "
"        ]                                                  "
"      ]                                                    "
"    },                                                     "
"    {   \"type\": \"MultiPolygon\", \"coordinates\":       "
"      [                                                    "
"        [                                                  "
"          [                                                "
"            [102.0, 2.0],                                  "
"            [103.0, 2.0],                                  "
"            [103.0, 3.0],                                  "
"            [102.0, 3.0],                                  "
"            [102.0, 2.0]                                   "
"          ]                                                "
"        ],                                                 "
"        [                                                  "
"          [                                                "
"            [100.0, 0.0],                                  "
"            [101.0, 0.0],                                  "
"            [101.0, 1.0],                                  "
"            [100.0, 1.0],                                  "
"            [100.0, 0.0]                                   "
"          ]                                                "
"        ]                                                  "
"      ]                                                    "
"    }                                                      "
"  ]                                                        "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:3437
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
"  {                                                              "
"  \"type\": \"Feature\", \"id\": \"stadium\", \"geometry\":      "
"    { \"type\": \"Point\", \"coordinates\":                      "
"      [-104.99404, 39.75621]                                     "
"    },                                                           "
"  \"properties\":                                                "
"    {                                                            "
"      \"name\": \"Coors Field\",                                 "
"      \"amenity\": \"Baseball Stadium\",                         "
"      \"popupContent\": \"This is where the Rockies play!\"      "
"    }                                                            "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:3451
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
"  { \"type\": \"FeatureCollection\", \"features\":     "
"    [                                                  "
"      { \"type\": \"Feature\", \"geometry\":           "
"        { \"type\": \"Point\", \"coordinates\":        "
"          [-80.83775386582222, 35.24980190252168]      "
"        },                                             "
"      \"properties\":                                  "
"        {                                              "
"          \"name\": \"DOUBLE OAKS CENTER\",            "
"          \"address\": \"1326 WOODWARD AV\"            "
"        }                                              "
"      },                                               "
"      { \"type\": \"Feature\", \"geometry\":           "
"        { \"type\": \"Point\", \"coordinates\":        "
"          [-80.83827000459532, 35.25674709224663]      "
"        },                                             "
"      \"properties\":                                  "
"        {                                              "
"          \"name\": \"DOUBLE OAKS NEIGHBORHOOD PARK\", "
"          \"address\": \"2605  DOUBLE OAKS RD\"        "
"        }                                              "
"      }                                                "
"    ]                                                  "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:3477
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
"  {   \"type\": \"FeatureCollection\", \"features\":   "
"    [                                                  "
"      { \"type\": \"Feature\", \"geometry\":           "
"        { \"type\": \"Point\", \"coordinates\":        "
"          [-80.83775386582222, 35.24980190252168]      "
"        },                                             "
"      \"properties\":                                  "
"        {                                              "
"          \"name\": \"DOUBLE OAKS CENTER\",            "
"          \"address\": \"1326 WOODWARD AV\"            "
"        }                                              "
"      },                                               "
"      { \"type\": \"Feature\", \"geometry\":           "
"        { \"type\": \"Point\", \"coordinates\":        "
"          [-80.83827000459532, 35.25674709224663]      "
"        },                                             "
"      \"properties\":                                  "
"        {                                              "
"          \"name\": \"DOUBLE OAKS NEIGHBORHOOD PARK\", "
"          \"address\": \"2605  DOUBLE OAKS RD\"        "
"        }                                              "
"      },                                               "
"      { \"type\": \"Feature\", \"geometry\":           "
"        null,                                          "
"      \"properties\":                                  "
"        {                                              "
"          \"descr\": \"A NULL/EMPTY POINT\"            "
"        }                                              "
"      },                                               "
"      { \"type\": \"Feature\", \"geometry\":           "
"        { \"type\": \"Point\", \"coordinates\":        "
"          [-87.83827000459532, 42.0]                   "
"        },                                             "
"      \"properties\":                                  "
"        {                                              "
"          \"name\": \"DOUBLE OAKS NEIGHBORHOOD PARK\", "
"          \"address\": \"2605  DOUBLE OAKS RD\"        "
"        }                                              "
"      }                                                "
"    ]                                                  "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:3521
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [1.23e3, 2.2e-1]}", 1, 0));
--#
-- source: suite/gis/t/geojson_functions.test:3525
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [1e-300, 1e300]}", 1, 0));
--#
-- source: suite/gis/t/geojson_functions.test:3529
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [1.7976931348623157E+308, -1.7976931348623157E+308]}", 1, 0));
--#
-- source: suite/gis/t/geojson_functions.test:3532
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 20] }"));
--#
-- source: suite/gis/t/geojson_functions.test:3536
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],      "
"      \"crs\":                                           "
"        { \"type\": \"name\", \"properties\":            "
"          { \"name\": \"urn:ogc:def:crs:EPSG::1234\" }   "
"        }                                                "
"  }"), 5, 0);
--#
-- source: suite/gis/t/geojson_functions.test:3545
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],      "
"      \"crs\":                                           "
"        { \"type\": \"name\", \"properties\":            "
"          { \"name\": \"urn:ogc:def:crs:EPSG::1\" }      "
"        }                                                "
"  }"), 5, 1);
--#
-- source: suite/gis/t/geojson_functions.test:3554
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],            "
"      \"crs\":                                                 "
"        { \"type\": \"name\", \"properties\":                  "
"          { \"name\": \"urn:ogc:def:crs:EPSG::4294967295\" }   "
"        }                                                      "
"  }"), 5, 2);
--#
-- source: suite/gis/t/geojson_functions.test:3563
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],      "
"      \"crs\":                                           "
"        { \"type\": \"name\", \"properties\":            "
"          { \"name\": \"EPSG:234\" }                     "
"        }                                                "
"  }"), 5, 3);
--#
-- source: suite/gis/t/geojson_functions.test:3572
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],      "
"      \"crs\":                                           "
"        { \"type\": \"name\", \"properties\":            "
"          { \"name\": \"EPSG:1\" }                       "
"        }                                                "
"  }"), 5, 5);
--#
-- source: suite/gis/t/geojson_functions.test:3581
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],      "
"      \"crs\":                                           "
"        { \"type\": \"name\", \"properties\":            "
"          { \"name\": \"EPSG:4294967295\" }              "
"        }                                                "
"  }"), 5, 7);
--#
-- source: suite/gis/t/geojson_functions.test:3589
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],      "
"      \"crs\": null                                      "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:3596
CREATE TABLE json_tbl
(
  id INT NOT NULL AUTO_INCREMENT,
  json_value JSON,
  PRIMARY KEY (id)
);
--#
-- source: suite/gis/t/geojson_functions.test:3603
INSERT INTO json_tbl (json_value) VALUES
('{ "type": "Point", "coordinates": [100.0, 0.0] }'),
('{
  "type": "LineString",
  "coordinates":
    [ [100.0, 0.0], [101.0, 1.0] ]
}'),
('{
  "type": "Polygon",
  "coordinates":
    [ [ [100.0, 0.0], [101.0, 0.0], [101.0, 1.0], [100.0, 1.0], [100.0, 0.0] ] ]
}'),
('{
  "type": "Polygon",
  "coordinates": [
    [ [100.0, 0.0], [101.0, 0.0], [101.0, 1.0], [100.0, 1.0], [100.0, 0.0] ],
    [ [100.2, 0.2], [100.8, 0.2], [100.8, 0.8], [100.2, 0.8], [100.2, 0.2] ]
  ]
}'),
('{
  "type": "MultiPoint",
  "coordinates": [ [100.0, 0.0], [101.0, 1.0] ]
}'),
('{ "type": "Point", "coordinates": [-12.144, 13.736489] }');
--#
-- source: suite/gis/t/geojson_functions.test:3628
SELECT ST_AsText(ST_GeomFromGeoJSON(json_value)) FROM json_tbl;
--#
-- source: suite/gis/t/geojson_functions.test:3629
DROP TABLE json_tbl;
--#
-- source: suite/gis/t/geojson_functions.test:3638
SELECT ST_GEOMFROMGEOJSON(
"{                                "
"  \"type1234567890\": \"Point\", "
"  \"coordinates\": [102, 11]     "
"}                                "
);
--#
-- source: suite/gis/t/geojson_functions.test:3646
SELECT ST_GEOMFROMGEOJSON(
"{                                "
"  \"type \": \"Point\",          "
"  \"coordinates\": [102, 11]     "
"}                                "
);
--#
-- source: suite/gis/t/geojson_functions.test:3654
SELECT ST_GEOMFROMGEOJSON(
"{                                "
"  \"type\": \"Point \",          "
"  \"coordinates\": [102, 11]     "
"}                                "
);
--#
-- source: suite/gis/t/geojson_functions.test:3662
SELECT ST_GEOMFROMGEOJSON(
"{                                "
"  \"type\": \"Pointt\",          "
"  \"coordinates\": [102, 11]     "
"}                                "
);
--#
-- source: suite/gis/t/geojson_functions.test:3670
SELECT ST_GEOMFROMGEOJSON(
"{                                "
"  \"type\": \"Point\",           "
"  \"coordinates \": [102, 11]    "
"}                                "
);
--#
-- source: suite/gis/t/geojson_functions.test:3678
SELECT ST_GEOMFROMGEOJSON(
"{                                "
"  \"type\": \"Point\",           "
"  \"coordinatess\": [102, 11]    "
"}                                "
);
--#
-- source: suite/gis/t/geojson_functions.test:3691
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"{                                  "
"  \"type\": \"Point\",             "
"  \"coordinates\": [102.0000, 11]  "
"}                                  "
));
--#
-- source: suite/gis/t/geojson_functions.test:3698
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"{                                    "
"  \"type\": \"Point\",               "
"  \"coordinates\": [102.00000, 11]   "
"}                                    "
));
--#
-- source: suite/gis/t/geojson_functions.test:3705
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"{                                    "
"  \"type\": \"Point\",               "
"  \"coordinates\": [102.000000, 11]  "
"}                                    "
));
--#
-- source: suite/gis/t/geojson_functions.test:3712
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"{                                  "
"  \"type\": \"Point\",             "
"  \"coordinates\": [10.0000, 11]  "
"}                                  "
));
--#
-- source: suite/gis/t/geojson_functions.test:3719
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"{                                    "
"  \"type\": \"Point\",               "
"  \"coordinates\": [10.00000, 11]   "
"}                                    "
));
--#
-- source: suite/gis/t/geojson_functions.test:3726
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"{                                    "
"  \"type\": \"Point\",               "
"  \"coordinates\": [10.000000, 11]  "
"}                                    "
));
--#
-- source: suite/gis/t/geojson_functions.test:3733
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"{                                                                "
"  \"type\": \"Point\",                                           "
"  \"coordinates\": [10.00000000000000000000000000000000000, 11]  "
"}                                                                "
));
--#
-- source: suite/gis/t/geojson_functions.test:3740
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"{                                  "
"  \"type\": \"Point\",             "
"  \"coordinates\": [102, 11.0000]  "
"}                                  "
));
--#
-- source: suite/gis/t/geojson_functions.test:3747
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"{                                   "
"  \"type\": \"Point\",              "
"  \"coordinates\": [102, 11.00000]  "
"}                                   "
));
--#
-- source: suite/gis/t/geojson_functions.test:3754
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"{                                    "
"  \"type\": \"Point\",               "
"  \"coordinates\": [102, 11.000000]  "
"}                                    "
));
--#
-- source: suite/gis/t/geojson_functions.test:3765
SELECT ST_ASGEOJSON(POINT(1, 1), -9223372036854775808);
--#
-- source: suite/gis/t/geojson_functions.test:3768
SELECT ST_ASGEOJSON(POINT(1, 1), 10, -9223372036854775808);
--#
-- source: suite/gis/t/geojson_functions.test:3771
SELECT ST_ASGEOJSON(POINT(1, 1), 18446744073709551615);
--#
-- source: suite/gis/t/geojson_functions.test:3774
SELECT ST_ASGEOJSON(POINT(1, 1), 10, 18446744073709551615);
--#
-- source: suite/gis/t/geojson_functions.test:3777
SELECT ST_GEOMFROMGEOJSON('{"type":"Point", "coordinates":[10, 20]}', 1, -9223372036854775808);
--#
-- source: suite/gis/t/geojson_functions.test:3780
SELECT ST_GEOMFROMGEOJSON('{"type":"Point", "coordinates":[10, 20]}', -9223372036854775808);
--#
-- source: suite/gis/t/geojson_functions.test:3783
SELECT ST_GEOMFROMGEOJSON('{"type":"Point", "coordinates":[10, 20]}', 1, 18446744073709551615);
--#
-- source: suite/gis/t/geojson_functions.test:3786
SELECT ST_GEOMFROMGEOJSON('{"type":"Point", "coordinates":[10, 20]}', 18446744073709551615);
--#
-- source: suite/gis/t/geojson_functions.test:3790
SELECT ST_ASGEOJSON(POINT(1, 1), -9223372036854775809);
--#
-- source: suite/gis/t/geojson_functions.test:3793
SELECT ST_ASGEOJSON(POINT(1, 1), 10, -9223372036854775809);
--#
-- source: suite/gis/t/geojson_functions.test:3796
SELECT ST_ASGEOJSON(POINT(1, 1), 18446744073709551616);
--#
-- source: suite/gis/t/geojson_functions.test:3799
SELECT ST_ASGEOJSON(POINT(1, 1), 10, 18446744073709551616);
--#
-- source: suite/gis/t/geojson_functions.test:3802
SELECT ST_GEOMFROMGEOJSON('{"type":"Point", "coordinates":[10, 20]}', 1, -9223372036854775809);
--#
-- source: suite/gis/t/geojson_functions.test:3805
SELECT ST_GEOMFROMGEOJSON('{"type":"Point", "coordinates":[10, 20]}', -9223372036854775809);
--#
-- source: suite/gis/t/geojson_functions.test:3808
SELECT ST_GEOMFROMGEOJSON('{"type":"Point", "coordinates":[10, 20]}', 1, 18446744073709551616);
--#
-- source: suite/gis/t/geojson_functions.test:3811
SELECT ST_GEOMFROMGEOJSON('{"type":"Point", "coordinates":[10, 20]}', 18446744073709551616);
--#
-- source: suite/gis/t/geojson_functions.test:3816
CREATE TABLE geojson(
  gid INT NOT NULL AUTO_INCREMENT,
  geojson_value TEXT,
  PRIMARY KEY (`gid`)
);
--#
-- source: suite/gis/t/geojson_functions.test:3822
INSERT INTO geojson (geojson_value) VALUES
(ST_AsGeoJSON(ST_GeomFromText('POINT(10 11)', 4326), 100, 2)),
(ST_AsGeoJSON(ST_GeomFromText('POINT(-1.324 66.231)', 0), 100, 2)),
(ST_AsGeoJSON(ST_GeomFromText('POINT(98.344 -23.001)', 0), 100, 2)),
(ST_AsGeoJSON(ST_GeomFromText('POINT(0.0 0.0)', 0), 100, 2));
--#
-- source: suite/gis/t/geojson_functions.test:3828
SELECT ST_AsText(ST_GeomFromGeoJSON(geojson_value)) FROM geojson;
--#
-- source: suite/gis/t/geojson_functions.test:3830
SELECT ST_SRID(ST_GeomFromGeoJSON(geojson_value)) FROM geojson;
--#
-- source: suite/gis/t/geojson_functions.test:3832
DROP TABLE geojson;
--#
-- source: suite/gis/t/geojson_functions.test:3839
SELECT ST_GEOMFROMGEOJSON('1E-36181012216111515851075235238');
--#
-- source: suite/gis/t/geojson_functions.test:3841
SELECT ST_GEOMFROMGEOJSON('-1E-36181012216111515851075235238');
--#
-- source: suite/gis/t/geojson_functions.test:3843
SELECT ST_GEOMFROMGEOJSON('1E+36181012216111515851075235238');
--#
-- source: suite/gis/t/geojson_functions.test:3845
SELECT ST_GEOMFROMGEOJSON('-1E+36181012216111515851075235238');
--#
-- source: suite/gis/t/geojson_functions.test:3854
SELECT ST_GeomFromGeoJSON(REPEAT('[', 1000));
--#
-- source: suite/gis/t/geojson_functions.test:3857
SELECT ST_GeomFromGeoJSON(REPEAT('{"foo":', 1000));
--#
-- source: suite/gis/t/geojson_functions.test:3865
CREATE TABLE t (a INT) ENGINE=InnoDB;
--#
-- source: suite/gis/t/geojson_functions.test:3866
INSERT INTO t (a) VALUES (0), (1);
--#
-- source: suite/gis/t/geojson_functions.test:3867
SELECT 1 FROM t GROUP BY ST_AsGeoJSON(NULL, "1", NULL);
--#
-- source: suite/gis/t/geojson_functions.test:3868
SELECT 1 FROM t GROUP BY ST_AsGeoJSON(NULL, 5, 0);
--#
-- source: suite/gis/t/geojson_functions.test:3878
SELECT DISTINCT SQL_BIG_RESULT ST_GeomFromGeoJSON('1', 1, ST_SRID(a)) FROM t;
--#
-- source: suite/gis/t/geojson_functions.test:3885
SET @geometry := ST_GeomFromText("POINT(4.9 52.366667)");
--#
-- source: suite/gis/t/geojson_functions.test:3886
SELECT ST_AsGeoJSON(@geometry);
--#
-- source: suite/gis/t/geojson_functions.test:3892
CREATE TABLE t1 (col1 JSON);
--#
-- source: suite/gis/t/geojson_functions.test:3894
INSERT INTO t1 (col1) VALUES
  ('{ "type": "Feature", "geometry": null, "properties": {} }');
--#
-- source: suite/gis/t/geojson_functions.test:3897
ALTER TABLE t1 ADD COLUMN `col2` geometry
  GENERATED ALWAYS AS (ST_GeomFromGeoJSON(col1->'$.geometry')) VIRTUAL;
--#
-- source: suite/gis/t/geojson_functions.test:3902
SELECT ST_GeomFromGeoJSON(CAST('null' AS JSON));
--#
-- source: suite/gis/t/geojson_functions.test:3903
SELECT ST_GeomFromGeoJSON('null');
--#
-- source: suite/gis/t/geojson_functions.test:3905
SELECT ST_GeomFromGeoJSON('Null');
--#
-- source: suite/gis/t/geojson_functions.test:3914
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT('POINT(0 0)', 0));
--#
-- source: suite/gis/t/geojson_functions.test:3915
SELECT ST_SRID(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],               "
"      \"crs\":                                                    "
"        { \"type\": \"name\", \"properties\":                     "
"          { \"name\": \"urn:ogc:def:crs:OGC:1.3:crs84\" }         "
"        }                                                         "
"  }", 1, 0));
--#
-- source: suite/gis/t/geojson_functions.test:3924
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT('POINT(0 0)', 2000));
--#
-- source: suite/gis/t/geojson_functions.test:3925
SELECT ST_SRID(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],               "
"      \"crs\":                                                    "
"        { \"type\": \"name\", \"properties\":                     "
"          { \"name\": \"urn:ogc:def:crs:OGC:1.3:crs84\" }         "
"        }                                                         "
"  }", 1, 2000));
--#
-- source: suite/gis/t/geojson_functions.test:3934
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT('POINT(0 0)', 4326));
--#
-- source: suite/gis/t/geojson_functions.test:3935
SELECT ST_SRID(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],               "
"      \"crs\":                                                    "
"        { \"type\": \"name\", \"properties\":                     "
"          { \"name\": \"urn:ogc:def:crs:OGC:1.3:crs84\" }         "
"        }                                                         "
"  }", 1, 4326));
--#
-- source: suite/gis/t/geojson_functions.test:3948
SELECT ST_AsText(
  ST_GeomFromGeoJSON('{"type": "Point", "coordinates":[-180.0, 0.0]}')
);
--#
-- source: suite/gis/t/geojson_functions.test:3952
SELECT ST_AsText(
  ST_GeomFromGeoJSON('{"type": "Point", "coordinates":[-179.99999999999, 0.0]}')
);
--#
-- source: suite/gis/t/geojson_functions.test:3956
SELECT ST_AsText(
  ST_GeomFromGeoJSON('{"type": "Point", "coordinates":[180.0, 0.0]}')
);
--#
-- source: suite/gis/t/geojson_functions.test:3961
SELECT ST_AsText(
  ST_GeomFromGeoJSON('{"type": "Point", "coordinates":[180.000000000001, 0.0]}')
);
--#
-- source: suite/gis/t/geojson_functions.test:3966
SELECT ST_AsText(
  ST_GeomFromGeoJSON('{"type": "Point", "coordinates":[0.0, -90.000000000001]}')
);
--#
-- source: suite/gis/t/geojson_functions.test:3970
SELECT ST_AsText(
  ST_GeomFromGeoJSON('{"type": "Point", "coordinates":[0.0, -90.0]}')
);
--#
-- source: suite/gis/t/geojson_functions.test:3974
SELECT ST_AsText(
  ST_GeomFromGeoJSON('{"type": "Point", "coordinates":[0.0, 90.0]}')
);
--#
-- source: suite/gis/t/geojson_functions.test:3979
SELECT ST_AsText(
  ST_GeomFromGeoJSON('{"type": "Point", "coordinates":[0.0, 90.0000000000001]}')
);
--#
-- source: suite/gis/t/geojson_functions.test:3983
SELECT ST_SRID(ST_GEOMFROMGEOJSON(
"  {   \"type\": \"FeatureCollection\",                 "
"      \"features\":                                    "
"    [                                                  "
"      { \"type\": \"Feature\", \"geometry\":           "
"        { \"type\": \"Point\", \"coordinates\":        "
"          [-80.83775386582222, 35.24980190252168]      "
"        },                                             "
"      \"properties\":                                  "
"        {                                              "
"          \"name\": \"DOUBLE OAKS CENTER\",            "
"          \"address\": \"1326 WOODWARD AV\"            "
"        }                                              "
"      },                                               "
"      { \"type\": \"Feature\", \"geometry\":           "
"        { \"type\": \"Point\", \"coordinates\":        "
"          [-80.83827000459532, 35.25674709224663]      "
"        },                                             "
"      \"properties\":                                  "
"        {                                              "
"          \"name\": \"DOUBLE OAKS NEIGHBORHOOD PARK\", "
"          \"address\": \"2605  DOUBLE OAKS RD\"        "
"        }                                              "
"      },                                               "
"      { \"type\": \"Feature\", \"geometry\":           "
"        null,                                          "
"      \"properties\":                                  "
"        {                                              "
"          \"descr\": \"A NULL/EMPTY POINT\"            "
"        }                                              "
"      },                                               "
"      { \"type\": \"Feature\", \"geometry\":           "
"        { \"type\": \"Point\",                         "
"          \"crs\":                                     "
"            { \"type\": \"name\", \"properties\":      "
"              { \"name\": \"EPSG:4326\" }              "
"            },                                         "
"          \"coordinates\":                             "
"          [-87.83827000459532, 42.0]                   "
"        },                                             "
"      \"properties\":                                  "
"        {                                              "
"          \"name\": \"DOUBLE OAKS NEIGHBORHOOD PARK\", "
"          \"address\": \"2605  DOUBLE OAKS RD\"        "
"        }                                              "
"      }                                                "
"    ]                                                  "
"  }")) AS srid;
--#
-- source: suite/gis/t/geojson_functions.test:4033
SELECT ST_SRID(ST_GEOMFROMGEOJSON(
"  {   \"type\": \"FeatureCollection\",                 "
"      \"features\":                                    "
"    [                                                  "
"      { \"type\": \"Feature\", \"geometry\":           "
"        { \"type\": \"Point\", \"coordinates\":        "
"          [-80.83775386582222, 35.24980190252168]      "
"        },                                             "
"      \"properties\":                                  "
"        {                                              "
"          \"name\": \"DOUBLE OAKS CENTER\",            "
"          \"address\": \"1326 WOODWARD AV\"            "
"        }                                              "
"      },                                               "
"      { \"type\": \"Feature\", \"geometry\":           "
"        { \"type\": \"Point\", \"coordinates\":        "
"          [-80.83827000459532, 35.25674709224663]      "
"        },                                             "
"      \"properties\":                                  "
"        {                                              "
"          \"name\": \"DOUBLE OAKS NEIGHBORHOOD PARK\", "
"          \"address\": \"2605  DOUBLE OAKS RD\"        "
"        }                                              "
"      },                                               "
"      { \"type\": \"Feature\", \"geometry\":           "
"        null,                                          "
"      \"properties\":                                  "
"        {                                              "
"          \"descr\": \"A NULL/EMPTY POINT\"            "
"        }                                              "
"      },                                               "
"      { \"type\": \"Feature\", \"geometry\":           "
"        { \"type\": \"Point\",                         "
"          \"crs\":                                     "
"            { \"type\": \"name\", \"properties\":      "
"              { \"name\": \"EPSG:2000\" }              "
"            },                                         "
"          \"coordinates\":                             "
"          [-87.83827000459532, 42.0]                   "
"        },                                             "
"      \"properties\":                                  "
"        {                                              "
"          \"name\": \"DOUBLE OAKS NEIGHBORHOOD PARK\", "
"          \"address\": \"2605  DOUBLE OAKS RD\"        "
"        }                                              "
"      }                                                "
"    ]                                                  "
"  }")) AS srid;
--#
-- source: suite/gis/t/geojson_functions.test:4088
SELECT JSON_ARRAY(ST_ASGEOJSON(ST_GEOMFROMTEXT('')), 1);
--#
-- source: suite/gis/t/geojson_functions.test:4092
SELECT JSON_ARRAY(ST_ASGEOJSON(0x00), 1);
--#
-- source: suite/gis/t/geojson_functions.test:4101
SELECT JSON_OBJECT('geom', ST_GeomFromText('POINT(1 2)'));
--#
-- source: suite/gis/t/geojson_functions.test:4102
SELECT CAST(ST_GeomFromText('POINT(1 2)') AS JSON);
--#
-- source: suite/gis/t/geojson_functions.test:4103
SELECT JSON_SET('{}', '$.geom', ST_GeomFromText('POINT(1 2)'));
--#
-- source: suite/gis/t/geojson_functions.test:4104
SELECT JSON_INSERT('{}', '$.geom', ST_GeomFromText('POINT(1 2)'));
--#
-- source: suite/gis/t/geojson_functions.test:4105
SELECT JSON_ARRAY_APPEND('[]', '$', ST_GeomFromText('POINT(1 2)'));
--#
-- source: suite/gis/t/geojson_functions.test:4108
SELECT JSON_OBJECT('geom', ST_GeomFromText('POINT(1 2)', 0));
--#
-- source: suite/gis/t/geojson_functions.test:4109
SELECT CAST(ST_GeomFromText('POINT(1 2)', 0) AS JSON);
--#
-- source: suite/gis/t/geojson_functions.test:4110
SELECT JSON_SET('{}', '$.geom', ST_GeomFromText('POINT(1 2)', 0));
--#
-- source: suite/gis/t/geojson_functions.test:4111
SELECT JSON_INSERT('{}', '$.geom', ST_GeomFromText('POINT(1 2)', 0));
--#
-- source: suite/gis/t/geojson_functions.test:4112
SELECT JSON_ARRAY_APPEND('[]', '$', ST_GeomFromText('POINT(1 2)', 0));
--#
-- source: suite/gis/t/geojson_functions.test:4115
SELECT JSON_OBJECT('geom', ST_GeomFromText('POINT(1 2)', 3857));
--#
-- source: suite/gis/t/geojson_functions.test:4116
SELECT CAST(ST_GeomFromText('POINT(1 2)', 3857) AS JSON);
--#
-- source: suite/gis/t/geojson_functions.test:4117
SELECT JSON_SET('{}', '$.geom', ST_GeomFromText('POINT(1 2)', 3857));
--#
-- source: suite/gis/t/geojson_functions.test:4118
SELECT JSON_INSERT('{}', '$.geom', ST_GeomFromText('POINT(1 2)', 3857));
--#
-- source: suite/gis/t/geojson_functions.test:4119
SELECT JSON_ARRAY_APPEND('[]', '$', ST_GeomFromText('POINT(1 2)', 3857));
--#
-- source: suite/gis/t/geojson_functions.test:4125
SELECT ST_AsGeoJSON(ST_GeomFromText('POINT(1 2)'), 0, 2);
--#
-- source: suite/gis/t/geojson_functions.test:4126
SELECT ST_AsGeoJSON(ST_GeomFromText('POINT(1 2)', 0), 0, 2);
--#
-- source: suite/gis/t/geojson_functions.test:4129
SELECT ST_AsGeoJSON(ST_GeomFromText('POINT(1 2)'), 0, 4);
--#
-- source: suite/gis/t/geojson_functions.test:4130
SELECT ST_AsGeoJSON(ST_GeomFromText('POINT(1 2)', 0), 0, 4);
--#
-- source: suite/gis/t/geojson_functions.test:4133
SELECT ST_SRID(ST_GeomFromGeoJSON('{"type": "Point", "coordinates": [1, 2]}'));
--#
-- source: suite/gis/t/geojson_functions.test:4137
SELECT ST_SRID(ST_GeomFromGeoJSON(
                 '{"crs": {"type": "name", "properties": '
                 '{"name": "MySQL:0"}}, '
                 '"type": "Point", "coordinates": [1, 2]}'));
--#
-- source: suite/gis/t/geojson_functions.test:4141
SELECT ST_SRID(ST_GeomFromGeoJSON(
                 '{"crs": {"type": "name", "properties": '
                 '{"name": "urn:ogc:def:crs:MySQL::0"}}, '
                 '"type": "Point", "coordinates": [1, 2]}'));
--#
-- source: suite/gis/t/geojson_functions.test:4148
SELECT ST_GeomFromGeoJSON(
                 '{"crs": {"type": "name", "properties": '
                 '{"name": "MySQL:1"}}, '
                 '"type": "Point", "coordinates": [1, 2]}');
--#
-- source: suite/gis/t/geojson_functions.test:4153
SELECT ST_GeomFromGeoJSON(
                 '{"crs": {"type": "name", "properties": '
                 '{"name": "urn:ogc:def:crs:MySQL::1"}}, '
                 '"type": "Point", "coordinates": [1, 2]}');
--#
-- source: suite/gis/t/geojson_functions.test:4161
SELECT ST_SRID(ST_GeomFromGeoJSON(ST_AsGeoJSON(ST_GeomFromText('POINT(1 2)'), 0, 2)));
--#
-- source: suite/gis/t/geojson_functions.test:4162
SELECT ST_SRID(ST_GeomFromGeoJSON(ST_AsGeoJSON(ST_GeomFromText('POINT(1 2)'), 0, 4)));
--#
-- source: suite/gis/t/geojson_functions.test:4163
SELECT ST_SRID(ST_GeomFromGeoJSON(ST_AsGeoJSON(ST_GeomFromText('POINT(1 2)', 0), 0, 2)));
--#
-- source: suite/gis/t/geojson_functions.test:4164
SELECT ST_SRID(ST_GeomFromGeoJSON(ST_AsGeoJSON(ST_GeomFromText('POINT(1 2)', 0), 0, 4)));
--#
-- source: suite/gis/t/geojson_functions.test:4165
SELECT ST_SRID(ST_GeomFromGeoJSON(ST_AsGeoJSON(ST_GeomFromText('POINT(1 2)', 3857), 0, 2)));
--#
-- source: suite/gis/t/geojson_functions.test:4166
SELECT ST_SRID(ST_GeomFromGeoJSON(ST_AsGeoJSON(ST_GeomFromText('POINT(1 2)', 3857), 0, 4)));
--#
-- source: suite/gis/t/geojson_functions.test:4167
SELECT ST_SRID(ST_GeomFromGeoJSON(ST_AsGeoJSON(ST_GeomFromText('POINT(1 2)', 4326), 0, 2)));
--#
-- source: suite/gis/t/geojson_functions.test:4168
SELECT ST_SRID(ST_GeomFromGeoJSON(ST_AsGeoJSON(ST_GeomFromText('POINT(1 2)', 4326), 0, 4)));
--#
-- source: suite/gis/t/geojson_functions.test:4170
SELECT ST_SRID(ST_GeomFromGeoJSON(CAST(ST_GeomFromText('POINT(1 2)') AS JSON)));
--#
-- source: suite/gis/t/geojson_functions.test:4171
SELECT ST_SRID(ST_GeomFromGeoJSON(CAST(ST_GeomFromText('POINT(1 2)', 0) AS JSON)));
--#
-- source: suite/gis/t/geojson_functions.test:4172
SELECT ST_SRID(ST_GeomFromGeoJSON(CAST(ST_GeomFromText('POINT(1 2)', 3857) AS JSON)));
--#
-- source: suite/gis/t/geojson_functions.test:4173
SELECT ST_SRID(ST_GeomFromGeoJSON(CAST(ST_GeomFromText('POINT(1 2)', 4326) AS JSON)));
--#
-- source: suite/gis/t/geojson_functions.test:4213
SELECT CAST(g AS JSON) FROM t1;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:45
INSERT INTO gis_point VALUES
    (106, ST_POINTFROMWKB(ST_ASWKB(POINT(0,0)))),
    (107, ST_POINTFROMWKB(ST_ASWKB(POINT(10,0)))),
    (108, ST_POINTFROMWKB(ST_ASWKB(POINT(0,10)))),
    (109, ST_POINTFROMWKB(ST_ASWKB(POINT(-10,0)))),
    (110, ST_POINTFROMWKB(ST_ASWKB(POINT(0,-10))));
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:52
INSERT INTO gis_point VALUES
    (111, ST_POINTFROMWKB(ST_ASWKB(ST_POINTFROMTEXT('POINT(1 1)')))),
    (112, ST_POINTFROMWKB(ST_ASWKB(ST_POINTFROMTEXT('POINT(1000 1000)')))),
    (113, ST_POINTFROMWKB(ST_ASWKB(ST_POINTFROMTEXT('POINT(1000 -1000)')))),
    (114, ST_POINTFROMWKB(ST_ASWKB(ST_POINTFROMTEXT('POINT(-1000 1000)')))),
    (115, ST_POINTFROMWKB(ST_ASWKB(ST_POINTFROMTEXT('POINT(-1000 -1000)'))));
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:75
INSERT INTO gis_linestring VALUES
    (210, ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(5,5))))),
    (211, ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(-50,-50), POINT(10,-10))))),
    (212, ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(1000,1000), POINT(1000,-1000)))));
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:80
INSERT INTO gis_linestring VALUES
    (213, ST_LINEFROMWKB(ST_ASWKB(ST_LINEFROMTEXT('LINESTRING(1000 1000,1000 -1000)')))),
    (214, ST_LINEFROMWKB(ST_ASWKB(ST_LINEFROMTEXT('LINESTRING(1 1,2 2,3 3,4 4,5 5,6 6,7 7,8 8,9 9)')))),
    (215, ST_LINESTRINGFROMWKB(ST_ASWKB(ST_LINESTRINGFROMTEXT('LINESTRING(10 10,10 -10,-10 -10,-10 10,10 10)'))));
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:119
INSERT INTO gis_multi_point VALUES
    (404, ST_MULTIPOINTFROMTEXT('MULTIPOINT(0 0,100 100)')),
    (405, ST_MULTIPOINTFROMTEXT('MULTIPOINT(0 0,1000 1000)')),
    (406, ST_MULTIPOINTFROMTEXT('MULTIPOINT(1000 1000,1000 -1000,-1000 1000,-1000 -1000)'));
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:129
INSERT INTO gis_multi_point VALUES
    (410, ST_MULTIPOINTFROMWKB(ST_ASWKB(MULTIPOINT(POINT(0,0))))),
    (411, ST_MULTIPOINTFROMWKB(ST_ASWKB(MULTIPOINT(POINT(0,0), POINT(1000,1000))))),
    (412, ST_MULTIPOINTFROMWKB(ST_ASWKB(MULTIPOINT(POINT(1000,1000), POINT(-1000,1000), POINT(1000,-1000), POINT(-1000,-1000)))));
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:134
INSERT INTO gis_multi_point VALUES
    (413, ST_MPOINTFROMWKB(ST_ASWKB(ST_MPOINTFROMTEXT('MULTIPOINT(0 0)')))),
    (414, ST_MPOINTFROMWKB(ST_ASWKB(ST_MPOINTFROMTEXT('MULTIPOINT(0 0,1000 1000,-1000 -1000)')))),
    (415, ST_MPOINTFROMWKB(ST_ASWKB(ST_MPOINTFROMTEXT('MULTIPOINT(1000 1000,1000 -1000,-1000 1000,-1000 -1000,1000 1000)'))));
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:145
INSERT INTO gis_multi_linestring VALUES
    (504, ST_MULTILINESTRINGFROMTEXT('MULTILINESTRING((0 0,100 100,-100 -100))')),
    (505, ST_MULTILINESTRINGFROMTEXT('MULTILINESTRING((1000 1000,-1000 -1000))')),
    (506, ST_MULTILINESTRINGFROMTEXT('MULTILINESTRING((1000 1000,-1000 -1000),(1000 -1000,-1000 1000))'));
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:310
SELECT fid, ST_ASTEXT(g) FROM gis_point;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:312
SELECT fid, ST_ASTEXT(g) FROM gis_linestring;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:314
SELECT fid, ST_ASTEXT(g) FROM gis_polygon;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:316
SELECT fid, ST_ASTEXT(g) FROM gis_multi_point;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:318
SELECT fid, ST_ASTEXT(g) FROM gis_multi_linestring;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:320
SELECT fid, ST_ASTEXT(g) FROM gis_multi_polygon;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:322
SELECT fid, ST_ASTEXT(g) FROM gis_geometrycollection;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:324
SELECT fid, ST_ASTEXT(g) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:331
SELECT fid, ST_GEOMETRYTYPE(g) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:333
SELECT COUNT(ST_GEOMETRYTYPE(g)) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:335
SELECT COUNT(DISTINCT(ST_GEOMETRYTYPE(g))) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:342
SELECT fid, ST_SRID(g) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:344
SELECT COUNT(ST_SRID(g)) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:346
SELECT COUNT(DISTINCT(ST_SRID(g))) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:353
SELECT fid, ST_DIMENSION(g) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:355
SELECT COUNT(ST_DIMENSION(g)) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:357
SELECT COUNT(DISTINCT(ST_DIMENSION(g))) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:364
SELECT fid, ST_ISSIMPLE(g) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:366
SELECT COUNT(ST_ISSIMPLE(g)) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:368
SELECT COUNT(DISTINCT(ST_ISSIMPLE(g))) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:375
SELECT fid, ST_ASTEXT(ST_ENVELOPE(g)) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:377
SELECT COUNT(ST_ENVELOPE(g)) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:379
SELECT COUNT(DISTINCT(ST_ENVELOPE(g))) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:387
SELECT fid, ST_ASTEXT(ST_CENTROID(g)) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:389
SELECT COUNT(ST_CENTROID(g)) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:391
SELECT COUNT(DISTINCT(ST_CENTROID(g))) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:398
SELECT fid, ST_ASTEXT(ST_CONVEXHULL(g)) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:400
SELECT COUNT(ST_CONVEXHULL(g)) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:402
SELECT COUNT(DISTINCT(ST_CONVEXHULL(g))) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:409
SELECT fid, ST_ISEMPTY(g) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:411
SELECT COUNT(ST_ISEMPTY(g)) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:413
SELECT COUNT(DISTINCT(ST_ISEMPTY(g))) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:422
CREATE PROCEDURE geom_attri()
BEGIN
    SELECT fid, ST_GEOMETRYTYPE(g) FROM gis_geometry; 
    SELECT fid, ST_SRID(g) FROM gis_geometry;
    SELECT fid, ST_DIMENSION(g) FROM gis_geometry;
    SELECT fid, ST_ISSIMPLE(g) FROM gis_geometry;
    SELECT fid, ST_ASTEXT(ST_ENVELOPE(g)) FROM gis_geometry;
    SELECT fid, ST_ASTEXT(ST_CENTROID(g)) FROM gis_geometry;
    SELECT fid, ST_ASTEXT(ST_CONVEXHULL(g)) FROM gis_geometry;
    SELECT fid, ST_ISEMPTY(g) FROM gis_geometry;
END |
DELIMITER ;|

--echo 
--replace_numeric_round 10
CALL geom_attri;

--echo 
DROP PROCEDURE geom_attri;





--echo 
CREATE TABLE gis_geometry_1 AS SELECT * FROM gis_geometry;
TRUNCATE TABLE gis_geometry_1;

--echo 
DELIMITER;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:452
CREATE TRIGGER geom_trigger AFTER UPDATE ON gis_geometry
FOR EACH ROW
BEGIN
    INSERT INTO gis_geometry_1 SELECT * FROM gis_geometry;
END|
DELIMITER ;|

--echo 
UPDATE gis_geometry SET fid = 999 where fid = 111;

--echo 
SELECT fid, ST_GEOMETRYTYPE(g) FROM gis_geometry_1;
SELECT fid, ST_SRID(g) FROM gis_geometry_1;
SELECT fid, ST_DIMENSION(g) FROM gis_geometry_1;
SELECT fid, ST_ISSIMPLE(g) FROM gis_geometry_1;
SELECT fid, ST_ASTEXT(ST_ENVELOPE(g)) FROM gis_geometry_1;
--replace_numeric_round 10
SELECT fid, ST_ASTEXT(ST_CENTROID(g)) FROM gis_geometry_1;
SELECT fid, ST_ASTEXT(ST_CONVEXHULL(g)) FROM gis_geometry_1;
SELECT fid, ST_ISEMPTY(g) FROM gis_geometry_1;

--echo 
DROP TRIGGER geom_trigger;





--echo 

DELIMITER;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:483
CREATE PROCEDURE geom_cursor()
BEGIN
    DECLARE v GEOMETRY;
    DECLARE c CURSOR FOR SELECT g FROM gis_geometry;
    OPEN c;
    FETCH c INTO v;
    CLOSE c;
    SELECT ST_GEOMETRYTYPE(v);
    SELECT ST_SRID(v);
    SELECT ST_DIMENSION(v);
    SELECT ST_ASTEXT(ST_ENVELOPE(v));
    SELECT ST_ISSIMPLE(v);
    SELECT ST_ASTEXT(ST_CENTROID(v));
    SELECT ST_ASTEXT(ST_CONVEXHULL(v));
    SELECT ST_ISEMPTY(v);
END|
DELIMITER ;|

--echo 
CALL geom_cursor();

--echo 
DROP PROCEDURE geom_cursor;





--echo 

SELECT
    ST_GEOMETRYTYPE(tableX.g), ST_GEOMETRYTYPE(tableY.g),
    ST_SRID(tableX.g), ST_SRID(tableX.g),
    ST_DIMENSION(tableX.g), ST_DIMENSION(tableX.g),
    ST_ISSIMPLE(tableX.g), ST_ISSIMPLE(tableX.g),
    ST_ISEMPTY(tableX.g), ST_ISEMPTY(tableX.g)
FROM gis_geometry AS tableX, gis_geometry AS tableY
WHERE
    ST_GEOMETRYTYPE(tableX.g) = ST_GEOMETRYTYPE(tableY.g) AND
    ST_SRID(tableX.g) = ST_SRID(tableY.g) AND
    ST_DIMENSION(tableX.g) = ST_DIMENSION(tableY.g) AND
    ST_ISSIMPLE(tableX.g) = ST_ISSIMPLE(tableY.g) AND
    ST_ISEMPTY(tableX.g) = ST_ISEMPTY(tableY.g);





--echo 

--echo 
SELECT SUM(ST_GEOMETRYTYPE(g)) FROM gis_geometry WHERE fid % 100 = 1;

SELECT SUM(ST_SRID(g)) FROM gis_geometry;

SELECT SUM(ST_DIMENSION(g)) FROM gis_geometry;

SELECT SUM(ST_ISSIMPLE(g)) FROM gis_geometry;

SELECT SUM(ST_ISEMPTY(g)) FROM gis_geometry;

--echo 
SELECT MAX(ST_GEOMETRYTYPE(g)) FROM gis_geometry;

SELECT MAX(ST_SRID(g)) FROM gis_geometry;

SELECT MAX(ST_DIMENSION(g)) FROM gis_geometry;

SELECT MAX(ST_ISSIMPLE(g)) FROM gis_geometry;

SELECT MAX(ST_ISEMPTY(g)) FROM gis_geometry;

--echo 
SELECT MIN(ST_GEOMETRYTYPE(g)) FROM gis_geometry;

SELECT MIN(ST_SRID(g)) FROM gis_geometry;

SELECT MIN(ST_DIMENSION(g)) FROM gis_geometry;

SELECT MIN(ST_ISSIMPLE(g)) FROM gis_geometry;

SELECT MIN(ST_ISEMPTY(g)) FROM gis_geometry;

--echo 
SELECT STD(ST_GEOMETRYTYPE(g)) FROM gis_geometry WHERE fid % 100 = 1;

SELECT STD(ST_SRID(g)) FROM gis_geometry;

--replace_numeric_round 10
SELECT STD(ST_DIMENSION(g)) FROM gis_geometry;

SELECT STD(ST_ISSIMPLE(g)) FROM gis_geometry;

SELECT STD(ST_ISEMPTY(g)) FROM gis_geometry;

--echo 
SELECT AVG(ST_GEOMETRYTYPE(g)) FROM gis_geometry WHERE fid % 100 = 1;

SELECT AVG(ST_SRID(g)) FROM gis_geometry;

SELECT AVG(ST_DIMENSION(g)) FROM gis_geometry;

SELECT AVG(ST_ISSIMPLE(g)) FROM gis_geometry;

SELECT AVG(ST_ISEMPTY(g)) FROM gis_geometry;

--echo 
SELECT COUNT(DISTINCT(ST_GEOMETRYTYPE(g))) FROM gis_geometry;

SELECT COUNT(DISTINCT(ST_SRID(g))) FROM gis_geometry;

SELECT COUNT(DISTINCT(ST_DIMENSION(g))) FROM gis_geometry;

SELECT COUNT(DISTINCT(ST_ENVELOPE(g))) FROM gis_geometry;

SELECT COUNT(DISTINCT(ST_ISSIMPLE(g))) FROM gis_geometry;

SELECT COUNT(DISTINCT(ST_CENTROID(g))) FROM gis_geometry;

SELECT COUNT(DISTINCT(ST_CONVEXHULL(g))) FROM gis_geometry;

SELECT COUNT(DISTINCT(ST_ISEMPTY(g))) FROM gis_geometry;

--echo 
DROP TABLE gis_point;
DROP TABLE gis_linestring;
DROP TABLE gis_polygon;
DROP TABLE gis_multi_point;
DROP TABLE gis_multi_linestring;
DROP TABLE gis_multi_polygon;
DROP TABLE gis_geometrycollection;
DROP TABLE gis_geometry;
DROP TABLE gis_geometry_1;
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:20
SELECT ST_ISSIMPLE(NULL);
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:23
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:24
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOINT((0 0))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:25
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('LINESTRING(0 0, 0 1)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:26
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0, 0 1))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:27
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POLYGON((0 0, 0 1, 1 0, 0 0))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:28
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0, 0 1, 1 0, 0 0)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:29
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), POINT(0 1))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:32
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POINT(0 0)', 4326));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:33
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOINT((0 0))', 4326));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:34
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('LINESTRING(0 0, 0 1)', 4326));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:35
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0, 0 1))', 4326));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:36
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POLYGON((0 0, 0 1, 1 0, 0 0))', 4326));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:37
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0, 0 1, 1 0, 0 0)))', 4326));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:38
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), POINT(0 1))', 4326));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:41
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POINT(0 0)', 3857));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:42
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOINT((0 0))', 3857));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:43
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('LINESTRING(0 0, 0 1)', 3857));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:44
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0, 0 1))', 3857));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:45
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POLYGON((0 0, 0 1, 1 0, 0 0))', 3857));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:46
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0, 0 1, 1 0, 0 0)))', 3857));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:47
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), POINT(0 1))', 3857));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:56
CREATE TABLE gis_geometrycollection (fid INTEGER NOT NULL PRIMARY KEY, g GEOMETRY);
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:67
SET @star_elem_vertical= 'POLYGON((5 0,15 25,25 0,15 5,5 0))';
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:68
SET @star_elem_horizontal= 'POLYGON((25 0,0 15,30 15,22 10,25 0))';
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:70
SET @star_top= 'POINT(15 25)';
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:71
SET @star_bottom_left= 'POINT(5 0)';
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:72
SET @star_bottom_right= 'POINT(25 0)';
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:73
SET @star_bottom_points= 'MULTIPOINT(5 0,25 0)';
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:75
SET @star_line_horizontal= 'LINESTRING(10 15,20 15)';
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:76
SET @star_line_vertical= 'LINESTRING(15 5,15 25)';
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:77
SET @star_top_to_center= 'LINESTRING(15 25,15 10)';
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:78
SET @star_lines_near_horizontal= 'MULTILINESTRING((25 0,0 15,15 30,0 5))';
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:79
SET @star_lines_near_vertical= 'MULTILINESTRING((0 5,15 25,0 25))';
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:80
SET @star= 'POLYGON((5 0,7 10,0 15,10 15,15 25,20 15,30 15,22 10,25 0,15 5,5 0))';
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:81
SET @star_of_elems='MULTIPOLYGON(((5 0,15 25,25 0,15 5,5 0)),((25 0,0 15,30 15,22 10,25 0)))';
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:82
SET @star_collection_elems='GEOMETRYCOLLECTION(MULTIPOLYGON(((5 0,15 25,25 0,15 5,5 0)),((25 0,0 15,30 15,22 10,25 0))),POLYGON((5 0,7 10,0 15,10 15,15 25,20 15,30 15,22 10,25 0,15 5,5 0)),LINESTRING(15 25,15 10),MULTIPOINT(5 0,25 0),POINT(15 25))';
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:83
SET @star_collection_multilinestr='GEOMETRYCOLLECTION(MULTIPOLYGON(((5 0,15 25,25 0,15 5,5 0)),((25 0,0 15,30 15,22 10,25 0))),POLYGON((5 0,7 10,0 15,10 15,15 25,20 15,30 15,22 10,25 0,15 5,5 0)),MULTILINESTRING((25 0,0 15,15 30,0 5)),LINESTRING(15 25,15 10),MULTIPOINT(5 0,25 0),POINT(15 25))';
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:87
INSERT INTO gis_geometrycollection VALUES
 (100,ST_GEOMFROMTEXT(@star)),
 (101,ST_GEOMFROMTEXT(@star_elem_vertical)),
 (102,ST_GEOMFROMTEXT(@star_elem_horizontal)),
 (103,ST_GEOMFROMTEXT(@star_of_elems)),
 (104,ST_GEOMFROMTEXT(@star_top)),
 (105,ST_GEOMFROMTEXT(@star_center)),
 (106,ST_GEOMFROMTEXT(@star_bottom_left)),
 (107,ST_GEOMFROMTEXT(@star_bottom_right)),
 (108,ST_GEOMFROMTEXT(@star_bottom_points)),
 (109,ST_GEOMFROMTEXT(@star_all_points)),
 (110,ST_GEOMFROMTEXT(@star_line_horizontal)),
 (111,ST_GEOMFROMTEXT(@star_line_vertical)),
 (112,ST_GEOMFROMTEXT(@star_top_to_center)),
 (113,ST_GEOMFROMTEXT(@star_lines_near_horizontal)),
 (114,ST_GEOMFROMTEXT(@star_lines_near_vertical)),
 (115,ST_GEOMFROMTEXT(@star_collection_elems)),
 (116,ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:110
SELECT count(ST_ASTEXT(g) != 'NULL') FROM gis_geometrycollection;
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:119
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:121
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:123
SELECT ST_ISSIMPLE(g) FROM gis_geometrycollection WHERE fid=105;
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:127
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POINT(2.34 -2.34)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:129
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POINT(1e100 -1e100)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:134
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:136
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:138
SELECT ST_ISSIMPLE(g) FROM gis_geometrycollection WHERE fid=108;
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:140
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOINT(0 0,1 1,-0 +0)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:142
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0.0 -0,-0.0 0.000)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:144
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 5,5 5,5 0)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:146
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 5,5 5,5 0,0 0)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:148
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOINT(1 -1,1e100 -1e100,0.0001 0.000)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:150
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOINT(1 -1,1e100 1e100,1 1,1e100 1e100)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:155
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:157
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:159
SELECT ST_ISSIMPLE(g) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:162
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('LINESTRING(0 0)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:164
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('LINESTRING(0 0,-0.00 0)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:166
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('LINESTRING(0 0,1 1,1 1)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:168
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('LINESTRING(0 0,1 1,0 0)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:170
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('LINESTRING(0 0,0 5,5 5,5 0,0 0)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:172
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('LINESTRING(0 0,10 10,10 0,0 10)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:174
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('LINESTRING(0 0,10 10,10 0,0 10,0 0)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:176
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('LINESTRING(0 0,1e100 1e100,0.0001 0.000)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:184
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:186
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:188
SELECT ST_ISSIMPLE(g) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:191
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:193
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,1 1,1 1))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:195
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,0 0),(1 1,3 3))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:197
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,-0.00 0),(0.0 0,0 +0))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:199
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,0 5,5 5,5 0,0 0))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:201
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 10,10 0,0 10))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:203
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 10),(10 0,0 10))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:205
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 10,0 0),(10 10,20 20))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:207
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTILINESTRING((0 10,10 0),(10 0,0 0),(0 0,10 10))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:209
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTILINESTRING((1 -1,1e100 -1e100,0.0001 0.000),(2 2,4 -9.002))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:214
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:216
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:218
SELECT ST_ISSIMPLE(g) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:220
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POLYGON((0 0,0 5,5 5,0 0))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:222
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POLYGON((0 0,0 0,0 5,5 5,0 0))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:224
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POLYGON((0 0,0 5,5 5,5 5,0 0))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:226
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:228
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,5 10,0 0))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:230
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POLYGON((0 0,10 10,-10 10,0 0,10 -10,-10 -10,0 0))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:232
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,-10 0,-10 -10,0 -10,0 0))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:234
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:236
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(0 0,0 10,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:238
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POLYGON((4 4,4 6,6 6,6 4,4 4),(0 0,0 10,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:240
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POLYGON((4 4,4 6,6 6,6 4,4 4),(8 8,8 10,10 10,10 8,8 8))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:242
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,6 4,6 6,4 6,4 4),(4 4,4 6,6 6,6 4,4 4))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:244
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,6 4,6 6,4 6,4 4),(6 6,6 8,8 8,8 6,6 6))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:249
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:251
SELECT ST_ISSIMPLE(g) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:253
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5,0 0)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:255
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 0,0 5,5 5,0 0)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:257
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,0 5,5 5,0 0)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:259
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,5 10,0 0)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:261
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)),((3 3,3 6,6 6,6 3,3 3)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:263
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 10,10 0,0 0,0 10)),((0 0,10 10,10 0,0 0)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:265
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,-10 0,-10 -10,0 -10,0 0)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:267
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,0 0)),((10 10,10 15,15 15,10 10)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:269
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)),((4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:271
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:273
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(0 0,0 10,10 10,10 0,0 0)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:275
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOLYGON(((4 4,4 6,6 6,6 4,4 4),(0 0,0 10,10 10,10 0,0 0)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:277
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOLYGON(((4 4,4 6,6 6,6 4,4 4),(8 8,8 10,10 10,10 8,8 8)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:279
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOLYGON(((10 10,10 0,5 10,10 10)),((0 10,0 20,5 10,0 10)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:281
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)),((4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:283
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(0 0,0 10,10 10,10 0,0 0)),((0 0,0 10,10 10,10 0,0 0)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:285
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(0 0,0 10,10 10,10 0,0 0)),((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,4 4)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:290
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:292
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:294
SELECT ST_ISSIMPLE(g) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:296
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:299
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:301
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION()))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:303
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(),MULTIPOINT(0 0,0 0))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:305
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(),LINESTRING(0 0,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:307
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(),LINESTRING(0 0,10 10,10 0,0 10))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:309
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(),MULTILINESTRING((0 0,10 10),(10 10,20 20)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:311
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(),MULTILINESTRING((0 0,10 10),(0 0,10 10,20 20)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:313
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(10 10),POINT(10 10))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:315
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(10 10),MULTIPOINT(0 0,10 10))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:317
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(10 10),POINT(10 10)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:319
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,10 10),POINT(5 5))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:321
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(5 0,5 10),POLYGON((0 0,0 10,10 10,10 0,0 0)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:323
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,0 10,10 10,10 0),POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:325
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3),'
                                                      'MULTILINESTRING((0 0,0 10,10 10,10 0),(10 10,10 15,15 15,10 10)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:328
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(10 10),'
                                                      'MULTIPOINT(0 0,10 10),'
                                                      'LINESTRING(1 1,2 2,3 3),'
                                                      'MULTILINESTRING((0 0,0 10,10 10,10 0),(10 10,10 15,15 15,10 10)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:333
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:335
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION('
                                                      'GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0)))))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:338
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)),'
                                                      'MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)),((10 10,10 15,15 15,15 10,10 10))))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:341
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(10 10),'
                                                                         'MULTIPOINT(0 0,10 10)),'
                                                      'GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3),'
                                                                         'MULTILINESTRING((0 0,0 10,10 10),(10 10,10 15,15 15))))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:346
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(10 10),'
                                                                         'MULTIPOINT(0 0,10 10)),'
                                                      'GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3),'
                                                                         'MULTILINESTRING((0 0,0 10,10 10),(10 10,10 15,15 15))),'
                                                      'GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)),'
                                                                         'MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)),((10 10,10 15,15 15,15 10,10 10)))))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:353
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(10 10),'
                                                                         'MULTIPOINT(0 0,10 10)),'
                                                      'GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3),'
                                                                         'MULTILINESTRING((0 0,0 10,10 10),(10 10,10 15,15 15))),'
                                                      'GEOMETRYCOLLECTION(GEOMETRYCOLLECTION()))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:359
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0),'
                                                      'LINESTRING(0 0,0 1,1 1,1 0,0 0),'
                                                      'POLYGON((0 0,0 10,10 10,10 0,0 0)),'
                                                      'MULTIPOINT(0 0,1 1,2 2,3 3),'
                                                      'MULTILINESTRING((0 0,0 10),(10 10,10 0)),'
                                                      'MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)),((10 10,10 15,15 15,15 10,10 10))))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:366
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0),'
                                                      'LINESTRING(0 0,1 1,1 0,0 1),'
                                                      'POLYGON((0 0,0 10,10 10,10 0,0 0)),'
                                                      'MULTIPOINT(0 0,1 1,2 2,3 3),'
                                                      'MULTILINESTRING((0 0,0 10),(10 10,10 0)),'
                                                      'MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)),((10 10,10 15,15 15,15 10,10 10))))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:373
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0),'
                                                      'LINESTRING(0 0,0 1,1 1,1 0,0 0),'
                                                      'POLYGON((0 0,0 10,10 10,10 0,0 0)),'
                                                      'MULTIPOINT(0 0,1 1,2 2,3 3,0 0),'
                                                      'MULTILINESTRING((0 0,0 10),(10 10,10 0)),'
                                                      'MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)),((10 10,10 15,15 15,15 10,10 10))))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:380
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0),'
                                                      'LINESTRING(0 0,0 1,1 1,1 0,0 0),'
                                                      'POLYGON((0 0,0 10,10 10,10 0,0 0)),'
                                                      'MULTIPOINT(0 0,1 1,2 2,3 3),'
                                                      'MULTILINESTRING((0 0,10 10),(0 10,10 0)),'
                                                      'MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)),((10 10,10 15,15 15,15 10,10 10))))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:387
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0),'
                                                      'LINESTRING(0 0,0 1,1 1,1 0,0 0),'
                                                      'POLYGON((0 0,0 10,10 10,10 0,0 0,0 0)),'
                                                      'MULTIPOINT(0 0,1 1,2 2,3 3),'
                                                      'MULTILINESTRING((0 0,10 0),(0 10,10 10)),'
                                                      'MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)),((10 10,10 15,15 15,15 10,10 10))))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:399
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT(@star_center,-1024));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:402
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT(@star_all_points,-1));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:404
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT(@star_top_to_center,0));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:406
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT(@star_lines_near_vertical,4326));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:409
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT(@star_of_elems,4294967296));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:412
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT(@star_collection_elems,4294967295000));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:419
SELECT ST_ISSIMPLE();
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:424
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POINT()'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:427
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('LINESTRING()'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:430
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POLYGON(())'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:433
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOINT()'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:436
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTILINESTRING(())'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:439
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOLYGON((()))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:442
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POINT(a 0)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:445
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POINT(! 0)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:448
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POINT('!' 0)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:451
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POINT(12,34 0)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:454
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('LINESTRING(a 0,10 10)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:457
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('LINESTRING(0 0,! 10)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:460
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('LINESTRING('!' 0,10 10)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:463
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('LINESTRING(12,34 0,10 10)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:466
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POLYGON((a 0,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:469
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POLYGON((0 0))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:472
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POLYGON((0 0,2 2,4 4))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:475
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POLYGON((0 0,2 2,0 0))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:478
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POLYGON((0 0,! 10,10 0,0 0))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:481
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POLYGON(('!' 0,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:484
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:487
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5)),((0 0)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:490
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5)),((0 0,2 2,3 3)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:493
SELECT ST_ISSIMPLE(0x000000000200000000000000000000000000000000);
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:496
SELECT ST_ISSIMPLE(0x000000000600000001000000000200000002000000);
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:499
SELECT ST_ISSIMPLE(0x000000000200000001000000050000000000000000);
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:502
DROP TABLE gis_geometrycollection;
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:509
CREATE TABLE t1 (id INT, g GEOMETRY);
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:510
INSERT INTO t1 VALUES (2, ST_GeomFromText('POINT(0 0)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:514
PREPARE stmt FROM 'SELECT ST_IsSimple(g) AS a1
FROM t1 RIGHT OUTER JOIN t2 ON (t1.id > t2.id) GROUP BY a1';
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:530
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POINT(0 0)', 0));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:533
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POINT(0 0)', 2000));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:544
DO ST_ISSIMPLE(x'0A000000010100000000000000000000000000000000000000');
--#
-- source: suite/gis/t/geometry_property_functions.test:66
SELECT COUNT(g) FROM gis_point;
--#
-- source: suite/gis/t/geometry_property_functions.test:68
SELECT COUNT(ST_ASTEXT(g)) FROM gis_point;
--#
-- source: suite/gis/t/geometry_property_functions.test:70
SELECT COUNT(DISTINCT(g)) FROM gis_point;
--#
-- source: suite/gis/t/geometry_property_functions.test:72
SELECT COUNT(DISTINCT(ST_ASTEXT(g))) FROM gis_point;
--#
-- source: suite/gis/t/geometry_property_functions.test:109
SELECT COUNT(g) FROM gis_linestring;
--#
-- source: suite/gis/t/geometry_property_functions.test:111
SELECT COUNT(ST_ASTEXT(g)) FROM gis_linestring;
--#
-- source: suite/gis/t/geometry_property_functions.test:113
SELECT COUNT(DISTINCT(g)) FROM gis_linestring;
--#
-- source: suite/gis/t/geometry_property_functions.test:115
SELECT COUNT(DISTINCT(ST_ASTEXT(g))) FROM gis_linestring;
--#
-- source: suite/gis/t/geometry_property_functions.test:154
SELECT COUNT(g) FROM gis_polygon;
--#
-- source: suite/gis/t/geometry_property_functions.test:156
SELECT COUNT(ST_ASTEXT(g)) FROM gis_polygon;
--#
-- source: suite/gis/t/geometry_property_functions.test:158
SELECT COUNT(DISTINCT(g)) FROM gis_polygon;
--#
-- source: suite/gis/t/geometry_property_functions.test:160
SELECT COUNT(DISTINCT(ST_ASTEXT(g))) FROM gis_polygon;
--#
-- source: suite/gis/t/geometry_property_functions.test:197
SELECT COUNT(g) FROM gis_multi_point;
--#
-- source: suite/gis/t/geometry_property_functions.test:199
SELECT COUNT(ST_ASTEXT(g)) FROM gis_multi_point;
--#
-- source: suite/gis/t/geometry_property_functions.test:201
SELECT COUNT(DISTINCT(g)) FROM gis_multi_point;
--#
-- source: suite/gis/t/geometry_property_functions.test:203
SELECT COUNT(DISTINCT(ST_ASTEXT(g))) FROM gis_multi_point;
--#
-- source: suite/gis/t/geometry_property_functions.test:242
SELECT COUNT(g) FROM gis_multi_linestring;
--#
-- source: suite/gis/t/geometry_property_functions.test:244
SELECT COUNT(ST_ASTEXT(g)) FROM gis_multi_linestring;
--#
-- source: suite/gis/t/geometry_property_functions.test:246
SELECT COUNT(DISTINCT(g)) FROM gis_multi_linestring;
--#
-- source: suite/gis/t/geometry_property_functions.test:248
SELECT COUNT(DISTINCT(ST_ASTEXT(g))) FROM gis_multi_linestring;
--#
-- source: suite/gis/t/geometry_property_functions.test:290
SELECT COUNT(g) FROM gis_multi_polygon;
--#
-- source: suite/gis/t/geometry_property_functions.test:292
SELECT COUNT(ST_ASTEXT(g)) FROM gis_multi_polygon;
--#
-- source: suite/gis/t/geometry_property_functions.test:294
SELECT COUNT(DISTINCT(g)) FROM gis_multi_polygon;
--#
-- source: suite/gis/t/geometry_property_functions.test:296
SELECT COUNT(DISTINCT(ST_ASTEXT(g))) FROM gis_multi_polygon;
--#
-- source: suite/gis/t/geometry_property_functions.test:386
SELECT COUNT(g) FROM gis_geometrycollection;
--#
-- source: suite/gis/t/geometry_property_functions.test:388
SELECT COUNT(ST_ASTEXT(g)) FROM gis_geometrycollection;
--#
-- source: suite/gis/t/geometry_property_functions.test:390
SELECT COUNT(DISTINCT(g)) FROM gis_geometrycollection;
--#
-- source: suite/gis/t/geometry_property_functions.test:392
SELECT COUNT(DISTINCT(ST_ASTEXT(g))) FROM gis_geometrycollection;
--#
-- source: suite/gis/t/geometry_property_functions.test:402
SELECT ST_X(ST_POINTFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:404
SELECT ST_X(ST_POINTFROMTEXT('POINT(10 10)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:406
SELECT ST_X(ST_POINTFROMTEXT('POINT(1e308 1e308)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:408
SELECT ST_X(ST_POINTFROMWKB(ST_ASWKB(POINT(1.1111,-1.1111))));
--#
-- source: suite/gis/t/geometry_property_functions.test:410
SELECT ST_X(ST_POINTFROMWKB(ST_ASWKB(POINT(10.0000,10.0000))));
--#
-- source: suite/gis/t/geometry_property_functions.test:412
SELECT ST_X(ST_POINTFROMWKB(ST_ASWKB(POINT(-1e308,-1e308))));
--#
-- source: suite/gis/t/geometry_property_functions.test:418
SELECT ST_Y(ST_POINTFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:420
SELECT ST_Y(ST_POINTFROMTEXT('POINT(10 10)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:422
SELECT ST_Y(ST_POINTFROMTEXT('POINT(1e308 1e308)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:424
SELECT ST_Y(ST_POINTFROMWKB(ST_ASWKB(POINT(1.1111,-1.1111))));
--#
-- source: suite/gis/t/geometry_property_functions.test:426
SELECT ST_Y(ST_POINTFROMWKB(ST_ASWKB(POINT(10.0000,10.0000))));
--#
-- source: suite/gis/t/geometry_property_functions.test:428
SELECT ST_Y(ST_POINTFROMWKB(ST_ASWKB(POINT(-1e308,-1e308))));
--#
-- source: suite/gis/t/geometry_property_functions.test:438
SELECT ST_ISCLOSED(ST_LINEFROMTEXT('LINESTRING(0 0,2 2)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:440
SELECT ST_ISCLOSED(ST_LINEFROMTEXT('LINESTRING(0 0,2 2,0 0)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:442
SELECT ST_ISCLOSED(ST_LINESTRINGFROMTEXT('LINESTRING(0 0,0 5,5 5,5 0)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:444
SELECT ST_ISCLOSED(ST_LINESTRINGFROMTEXT('LINESTRING(0 0,0 5,5 5,5 0,0 0)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:446
SELECT ST_ISCLOSED(ST_LINEFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(5,5), POINT(10,10)))));
--#
-- source: suite/gis/t/geometry_property_functions.test:448
SELECT ST_ISCLOSED(ST_LINEFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(5,5), POINT(10,10), POINT(0,0)))));
--#
-- source: suite/gis/t/geometry_property_functions.test:450
SELECT ST_ISCLOSED(ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(10,10), POINT(10,0), POINT(0,10)))));
--#
-- source: suite/gis/t/geometry_property_functions.test:452
SELECT ST_ISCLOSED(ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(10,10), POINT(10,0), POINT(0,10), POINT(0,0)))));
--#
-- source: suite/gis/t/geometry_property_functions.test:458
SELECT ST_LENGTH(ST_LINEFROMTEXT('LINESTRING(0 0,2 2)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:460
SELECT ST_LENGTH(ST_LINESTRINGFROMTEXT('LINESTRING(0 0,0 5,5 5,5 0,0 0)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:462
SELECT ST_LENGTH(ST_LINEFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(5,5), POINT(-10,-10)))));
--#
-- source: suite/gis/t/geometry_property_functions.test:464
SELECT ST_LENGTH(ST_LINEFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(5,5), POINT(-5,5), POINT(0,0)))));
--#
-- source: suite/gis/t/geometry_property_functions.test:466
SELECT ST_LENGTH(ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(10,10), POINT(10,0), POINT(0,10)))));
--#
-- source: suite/gis/t/geometry_property_functions.test:468
SELECT ST_LENGTH(ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(10,10), POINT(10,0), POINT(0,10), POINT(0,0)))));
--#
-- source: suite/gis/t/geometry_property_functions.test:471
SELECT ST_LENGTH(ST_GEOMFROMTEXT('LINESTRING(0 0,2 2,4 4,6 6,8 8, 10 10, 10 10)', 2000));
--#
-- source: suite/gis/t/geometry_property_functions.test:475
SELECT ROUND(ST_LENGTH(ST_GEOMFROMTEXT('LINESTRING(0 0,2 2,4 4,6 6,8 8, 10 10, 10 10)', 4326)),7);
--#
-- source: suite/gis/t/geometry_property_functions.test:479
SELECT ST_LENGTH(ST_GEOMFROMTEXT('LINESTRING(1e-300 0,1e300 0,1e-300 0,1e300 0,1e-300 0, 1e300 0, 1e-300 0)', 0));
--#
-- source: suite/gis/t/geometry_property_functions.test:485
SELECT ST_NUMPOINTS(ST_LINEFROMTEXT('LINESTRING(0 0,2 2)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:487
SELECT ST_NUMPOINTS(ST_LINEFROMTEXT('LINESTRING(0 0,1e308 1e308)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:489
SELECT ST_NUMPOINTS(ST_LINESTRINGFROMTEXT('LINESTRING(1e308 1e308,-1e308 -1e308)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:491
SELECT ST_NUMPOINTS(ST_LINESTRINGFROMTEXT('LINESTRING(0 0,0 5,5 5,5 0,0 0)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:493
SELECT ST_NUMPOINTS(ST_LINEFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(5,5), POINT(-10,-10)))));
--#
-- source: suite/gis/t/geometry_property_functions.test:495
SELECT ST_NUMPOINTS(ST_LINEFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(5,5), POINT(-5,5), POINT(0,0)))));
--#
-- source: suite/gis/t/geometry_property_functions.test:497
SELECT ST_NUMPOINTS(ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(10,10), POINT(10,0), POINT(0,10)))));
--#
-- source: suite/gis/t/geometry_property_functions.test:499
SELECT ST_NUMPOINTS(ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(10,10), POINT(10,0), POINT(0,10), POINT(0,0)))));
--#
-- source: suite/gis/t/geometry_property_functions.test:505
SELECT ST_ASTEXT(ST_STARTPOINT(ST_LINEFROMTEXT('LINESTRING(0 0,2 2)')));
--#
-- source: suite/gis/t/geometry_property_functions.test:507
SELECT ST_ASTEXT(ST_STARTPOINT(ST_LINEFROMTEXT('LINESTRING(0 0,1e308 1e308)')));
--#
-- source: suite/gis/t/geometry_property_functions.test:509
SELECT ST_ASTEXT(ST_STARTPOINT(ST_LINESTRINGFROMTEXT('LINESTRING(1e308 1e308,-1e308 -1e308)')));
--#
-- source: suite/gis/t/geometry_property_functions.test:511
SELECT ST_ASTEXT(ST_STARTPOINT(ST_LINESTRINGFROMTEXT('LINESTRING(0 0,0 5,5 5,5 0,0 0)')));
--#
-- source: suite/gis/t/geometry_property_functions.test:513
SELECT ST_ASTEXT(ST_STARTPOINT(ST_LINEFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(5,5), POINT(-10,-10))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:515
SELECT ST_ASTEXT(ST_STARTPOINT(ST_LINEFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(5,5), POINT(-5,5), POINT(0,0))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:517
SELECT ST_ASTEXT(ST_STARTPOINT(ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(10,10), POINT(10,0), POINT(0,10))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:519
SELECT ST_ASTEXT(ST_STARTPOINT(ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(10,10), POINT(10,0), POINT(0,10), POINT(0,0))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:525
SELECT ST_ASTEXT(ST_ENDPOINT(ST_LINEFROMTEXT('LINESTRING(0 0,2 2)')));
--#
-- source: suite/gis/t/geometry_property_functions.test:527
SELECT ST_ASTEXT(ST_ENDPOINT(ST_LINEFROMTEXT('LINESTRING(0 0,1e308 1e308)')));
--#
-- source: suite/gis/t/geometry_property_functions.test:529
SELECT ST_ASTEXT(ST_ENDPOINT(ST_LINESTRINGFROMTEXT('LINESTRING(1e308 1e308,-1e308 -1e308)')));
--#
-- source: suite/gis/t/geometry_property_functions.test:531
SELECT ST_ASTEXT(ST_ENDPOINT(ST_LINESTRINGFROMTEXT('LINESTRING(0 0,0 5,5 5,5 0,0 0)')));
--#
-- source: suite/gis/t/geometry_property_functions.test:533
SELECT ST_ASTEXT(ST_ENDPOINT(ST_LINEFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(5,5), POINT(-10,-10))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:535
SELECT ST_ASTEXT(ST_ENDPOINT(ST_LINEFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(5,5), POINT(-5,5), POINT(0,0))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:537
SELECT ST_ASTEXT(ST_ENDPOINT(ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(10,10), POINT(10,0), POINT(0,10))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:539
SELECT ST_ASTEXT(ST_ENDPOINT(ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(10,10), POINT(10,0), POINT(0,10), POINT(0,0))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:545
SELECT ST_ASTEXT(ST_POINTN(ST_LINEFROMTEXT('LINESTRING(0 0,2 2)'), 1));
--#
-- source: suite/gis/t/geometry_property_functions.test:547
SELECT ST_ASTEXT(ST_POINTN(ST_LINEFROMTEXT('LINESTRING(0 0,1e308 1e308)'), 2));
--#
-- source: suite/gis/t/geometry_property_functions.test:549
SELECT ST_ASTEXT(ST_POINTN(ST_LINESTRINGFROMTEXT('LINESTRING(1e308 1e308,-1e308 -1e308)'), 2));
--#
-- source: suite/gis/t/geometry_property_functions.test:551
SELECT ST_ASTEXT(ST_POINTN(ST_LINESTRINGFROMTEXT('LINESTRING(0 0,0 5,5 5,5 0,0 0)'), 3));
--#
-- source: suite/gis/t/geometry_property_functions.test:553
SELECT ST_ASTEXT(ST_POINTN(ST_LINEFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(5,5), POINT(-10,-10)))), 3));
--#
-- source: suite/gis/t/geometry_property_functions.test:555
SELECT ST_ASTEXT(ST_POINTN(ST_LINEFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(5,5), POINT(-5,5), POINT(0,0)))), 4));
--#
-- source: suite/gis/t/geometry_property_functions.test:557
SELECT ST_ASTEXT(ST_POINTN(ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(10,10), POINT(10,0), POINT(0,10)))), 4));
--#
-- source: suite/gis/t/geometry_property_functions.test:559
SELECT ST_ASTEXT(ST_POINTN(ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(10,10), POINT(10,0), POINT(0,10), POINT(0,0)))), 4));
--#
-- source: suite/gis/t/geometry_property_functions.test:569
SELECT ST_NUMINTERIORRINGS(ST_POLYFROMTEXT('POLYGON((0 0,0 5,5 5,5 0,0 0))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:571
SELECT ST_NUMINTERIORRINGS(ST_POLYFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:573
SELECT ST_NUMINTERIORRINGS(ST_POLYGONFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(2 2,2 4,4 4,4 2,2 2),(6 6,6 8,8 8,8 6,6 6))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:575
SELECT ST_NUMINTERIORRINGS(ST_POLYGONFROMTEXT('POLYGON((0 0,0 -115,-115 -115,-115 0,0 0))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:577
SELECT ST_NUMINTERIORRINGS(ST_POLYFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(0,0), POINT(0,5), POINT(5,5), POINT(0,0))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:579
SELECT ST_NUMINTERIORRINGS(ST_POLYFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(0,0), POINT(0,15), POINT(15,15), POINT(15,0), POINT(0,0)),
                                                  LINESTRING(POINT(4,4), POINT(4,6), POINT(6,6), POINT(6,4), POINT(4,4))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:582
SELECT ST_NUMINTERIORRINGS(ST_POLYGONFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(0,0), POINT(0,15), POINT(15,15), POINT(15,0), POINT(0,0)),
                                                     LINESTRING(POINT(4,4), POINT(4,6), POINT(6,6), POINT(6,4), POINT(4,4)),
                                                     LINESTRING(POINT(8,8), POINT(8,10), POINT(10,10), POINT(10,8), POINT(8,8))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:586
SELECT ST_NUMINTERIORRINGS(ST_POLYGONFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(110,110), POINT(110,5), POINT(5,5), POINT(110,110))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:592
SELECT ST_ASTEXT(ST_EXTERIORRING(ST_POLYFROMTEXT('POLYGON((0 0,0 5,5 5,5 0,0 0))')));
--#
-- source: suite/gis/t/geometry_property_functions.test:594
SELECT ST_ASTEXT(ST_EXTERIORRING(ST_POLYFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4))')));
--#
-- source: suite/gis/t/geometry_property_functions.test:596
SELECT ST_ASTEXT(ST_EXTERIORRING(ST_POLYGONFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(2 2,2 4,4 4,4 2,2 2),(6 6,6 8,8 8,8 6,6 6))')));
--#
-- source: suite/gis/t/geometry_property_functions.test:598
SELECT ST_ASTEXT(ST_EXTERIORRING(ST_POLYGONFROMTEXT('POLYGON((0 0,0 -115,-115 -115,-115 0,0 0))')));
--#
-- source: suite/gis/t/geometry_property_functions.test:600
SELECT ST_ASTEXT(ST_EXTERIORRING(ST_POLYFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(0,0), POINT(0,5), POINT(5,5), POINT(0,0)))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:602
SELECT ST_ASTEXT(ST_EXTERIORRING(ST_POLYFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(0,0), POINT(0,15), POINT(15,15), POINT(15,0), POINT(0,0)),
                                                        LINESTRING(POINT(4,4), POINT(4,6), POINT(6,6), POINT(6,4), POINT(4,4)))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:605
SELECT ST_ASTEXT(ST_EXTERIORRING(ST_POLYGONFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(0,0), POINT(0,15), POINT(15,15), POINT(15,0), POINT(0,0)),
                                                           LINESTRING(POINT(4,4), POINT(4,6), POINT(6,6), POINT(6,4), POINT(4,4)),
                                                           LINESTRING(POINT(8,8), POINT(8,10), POINT(10,10), POINT(10,8), POINT(8,8)))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:609
SELECT ST_ASTEXT(ST_EXTERIORRING(ST_POLYGONFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(110,110), POINT(110,5), POINT(5,5), POINT(110,110)))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:615
SELECT ST_ASTEXT(ST_INTERIORRINGN(ST_POLYFROMTEXT('POLYGON((0 0,0 5,5 5,5 0,0 0))'), 1));
--#
-- source: suite/gis/t/geometry_property_functions.test:617
SELECT ST_ASTEXT(ST_INTERIORRINGN(ST_POLYFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4))'), 1));
--#
-- source: suite/gis/t/geometry_property_functions.test:619
SELECT ST_ASTEXT(ST_INTERIORRINGN(ST_POLYGONFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(2 2,2 4,4 4,4 2,2 2),(6 6,6 8,8 8,8 6,6 6))'), 2));
--#
-- source: suite/gis/t/geometry_property_functions.test:621
SELECT ST_ASTEXT(ST_INTERIORRINGN(ST_POLYGONFROMTEXT('POLYGON((0 0,0 -115,-115 -115,-115 0,0 0))'), 1));
--#
-- source: suite/gis/t/geometry_property_functions.test:623
SELECT ST_ASTEXT(ST_INTERIORRINGN(ST_POLYFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(0,0), POINT(0,5), POINT(5,5), POINT(0,0))))), 1));
--#
-- source: suite/gis/t/geometry_property_functions.test:625
SELECT ST_ASTEXT(ST_INTERIORRINGN(ST_POLYFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(0,0), POINT(0,15), POINT(15,15), POINT(15,0), POINT(0,0)),
                                                         LINESTRING(POINT(4,4), POINT(4,6), POINT(6,6), POINT(6,4), POINT(4,4))))), 1));
--#
-- source: suite/gis/t/geometry_property_functions.test:628
SELECT ST_ASTEXT(ST_INTERIORRINGN(ST_POLYGONFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(0,0), POINT(0,15), POINT(15,15), POINT(15,0), POINT(0,0)),
                                                            LINESTRING(POINT(4,4), POINT(4,6), POINT(6,6), POINT(6,4), POINT(4,4)),
                                                            LINESTRING(POINT(8,8), POINT(8,10), POINT(10,10), POINT(10,8), POINT(8,8))))), 2));
--#
-- source: suite/gis/t/geometry_property_functions.test:632
SELECT ST_ASTEXT(ST_INTERIORRINGN(ST_POLYGONFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(110,110), POINT(110,5), POINT(5,5), POINT(110,110))))), 2));
--#
-- source: suite/gis/t/geometry_property_functions.test:642
SELECT ST_ISCLOSED(ST_MLINEFROMTEXT('MULTILINESTRING((0 0,10 0,0 0))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:644
SELECT ST_ISCLOSED(ST_MLINEFROMTEXT('MULTILINESTRING((0 0,10 0),(0 0,-10 0,0 0))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:646
SELECT ST_ISCLOSED(ST_MULTILINESTRINGFROMTEXT('MULTILINESTRING((0 0,10 10,0 0),(0 0,-10 -10,0 0))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:648
SELECT ST_ISCLOSED(ST_MULTILINESTRINGFROMTEXT('MULTILINESTRING((0 0,5 0,0 0),(0 0,0 5),(0 0,-5 0),(0 0,0 -5))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:650
SELECT ST_ISCLOSED(ST_MLINEFROMWKB(ST_ASWKB(MULTILINESTRING(LINESTRING(POINT(0,0), POINT(0,0))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:652
SELECT ST_ISCLOSED(ST_MLINEFROMWKB(ST_ASWKB(MULTILINESTRING(LINESTRING(POINT(0,0), POINT(1e308,1e308))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:654
SELECT ST_ISCLOSED(ST_MLINEFROMWKB(ST_ASWKB(MULTILINESTRING(LINESTRING(POINT(0,0), POINT(10,10), POINT(0,0)),
                                                   LINESTRING(POINT(1e308,1e308), POINT(-1e308,-1e308), POINT(1e308,1e308))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:657
SELECT ST_ISCLOSED(ST_MLINEFROMWKB(ST_ASWKB(MULTILINESTRING(LINESTRING(POINT(0,0), POINT(1e10,1e10))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:663
SELECT ST_LENGTH(ST_MLINEFROMTEXT('MULTILINESTRING((0 0,10 0,0 0))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:665
SELECT ST_LENGTH(ST_MLINEFROMTEXT('MULTILINESTRING((0 0,10 0,0 0),(0 0,-10 0,0 0))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:667
SELECT ST_LENGTH(ST_MULTILINESTRINGFROMTEXT('MULTILINESTRING((0 0,10 10,0 0),(0 0,-10 -10,0 0))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:669
SELECT ST_LENGTH(ST_MULTILINESTRINGFROMTEXT('MULTILINESTRING((0 0,5 0),(0 0,0 5),(0 0,-5 0),(0 0,0 -5))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:671
SELECT ST_LENGTH(ST_MLINEFROMWKB(ST_ASWKB(MULTILINESTRING(LINESTRING(POINT(0,0), POINT(0,0))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:673
SELECT ST_LENGTH(ST_MLINEFROMWKB(ST_ASWKB(MULTILINESTRING(LINESTRING(POINT(0,0), POINT(1e10,1e10))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:676
SELECT ST_LENGTH(ST_MULTILINESTRINGFROMTEXT('MULTILINESTRING((0 0,5 0),(0 0,0 5),(0 0,-5 0),(0 0,0 -5))', 2000));
--#
-- source: suite/gis/t/geometry_property_functions.test:679
SELECT ROUND(ST_LENGTH(ST_MULTILINESTRINGFROMTEXT('MULTILINESTRING((0 0,5 0),(0 0,0 5),(0 0,-5 0),(0 0,0 -5))', 4326)), 7);
--#
-- source: suite/gis/t/geometry_property_functions.test:688
SELECT ST_NUMGEOMETRIES(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:690
SELECT ST_NUMGEOMETRIES(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION('
                                                  'POINT(0 0),'
                                                  'LINESTRING(0 0,2 2,4 4,6 6,8 8,10 10),'
                                                  'POLYGON((0 0,0 5,5 5,5 0,0 0)))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:695
SELECT ST_NUMGEOMETRIES(ST_GEOMETRYCOLLECTIONFROMTEXT('GEOMETRYCOLLECTION('
                                                            'MULTIPOINT(0 0),'
                                                            'MULTILINESTRING((0 0,5 5,10 10),'
                                                                            '(0 0,-5 -5,-10 -10)),'
                                                            'MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)),'
                                                                         '((5 5,5 10,10 10,10 5,5 5))))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:702
SELECT ST_NUMGEOMETRIES(ST_GEOMETRYCOLLECTIONFROMTEXT('GEOMETRYCOLLECTION('
                                                            'POINT(0 0),'
                                                            'GEOMETRYCOLLECTION(),'
                                                            'GEOMETRYCOLLECTION('
                                                                  'GEOMETRYCOLLECTION()),'
                                                            'LINESTRING(0 0,2 2,4 4,6 6,8 8,10 10))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:709
SELECT ST_NUMGEOMETRIES(ST_GEOMCOLLFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(
                                                 POINT(10,10),
                                                 LINESTRING(POINT(0,0), POINT(2,2), POINT(4,4), POINT(6,6), POINT(8,8)),
                                                 POLYGON(LINESTRING(POINT(0,0), POINT(10,0), POINT(10,10), POINT(0,10), POINT(0,0)),
                                                         LINESTRING(POINT(4,4), POINT(4,6), POINT(6,6), POINT(6,4), POINT(4,4)))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:715
SELECT ST_NUMGEOMETRIES(ST_GEOMCOLLFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(
                                                 MULTIPOINT(POINT(1e308,1e308), POINT(-1e308,1e308), POINT(1e308,-1e308)),
                                                 MULTILINESTRING(LINESTRING(POINT(0,0), POINT(5,5), POINT(10,10)),
                                                                 LINESTRING(POINT(0,0), POINT(-5,-5), POINT(-10,-10))),
                                                 MULTIPOLYGON(POLYGON(LINESTRING(POINT(0,0), POINT(0,1), POINT(1,1), POINT(1,0), POINT(0,0))),
                                                              POLYGON(LINESTRING(POINT(2,2), POINT(2,13), POINT(13,13), POINT(13,2), POINT(2,2)),
                                                                      LINESTRING(POINT(4,4), POINT(4,6), POINT(6,6), POINT(6,4), POINT(4,4))))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:723
SELECT ST_NUMGEOMETRIES(ST_GEOMETRYCOLLECTIONFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(
                                                           POINT(0,0),
                                                           LINESTRING(POINT(0,0), POINT(2,2), POINT(4,4), POINT(6,6)),
                                                           POLYGON(LINESTRING(POINT(0,0), POINT(10,0), POINT(10,10), POINT(0,10), POINT(0,0)),
                                                                   LINESTRING(POINT(4,4), POINT(4,6), POINT(6,6), POINT(6,4), POINT(4,4))),
                                                           MULTIPOINT(POINT(1e308,1e308), POINT(-1e308,1e308), POINT(1e308,-1e308)),
                                                           MULTILINESTRING(LINESTRING(POINT(0,0), POINT(5,5), POINT(10,10)),
                                                                           LINESTRING(POINT(0,0), POINT(-5,-5), POINT(-10,-10))),
                                                           MULTIPOLYGON(POLYGON(LINESTRING(POINT(0,0), POINT(0,1), POINT(1,1), POINT(1,0), POINT(0,0))),
                                                                        POLYGON(LINESTRING(POINT(2,2), POINT(2,3), POINT(3,3), POINT(3,2), POINT(2,2))))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:737
SELECT ST_ASTEXT(ST_GEOMETRYN(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))'), 1));
--#
-- source: suite/gis/t/geometry_property_functions.test:739
SELECT ST_ASTEXT(ST_GEOMETRYN(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION('
                                                  'POINT(0 0),'
                                                  'LINESTRING(0 0,2 2,4 4,6 6,8 8,10 10),'
                                                  'POLYGON((0 0,0 5,5 5,5 0,0 0)))'), 2));
--#
-- source: suite/gis/t/geometry_property_functions.test:744
SELECT ST_ASTEXT(ST_GEOMETRYN(ST_GEOMETRYCOLLECTIONFROMTEXT('GEOMETRYCOLLECTION('
                                                            'MULTIPOINT(0 0),'
                                                            'MULTILINESTRING((0 0,5 5,10 10),'
                                                                            '(0 0,-5 -5,-10 -10)),'
                                                            'MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)),'
                                                                         '((5 5,5 10,10 10,10 5,5 5))))'), 3));
--#
-- source: suite/gis/t/geometry_property_functions.test:751
SELECT ST_ASTEXT(ST_GEOMETRYN(ST_GEOMETRYCOLLECTIONFROMTEXT('GEOMETRYCOLLECTION('
                                                            'POINT(0 0),'
                                                            'GEOMETRYCOLLECTION(),'
                                                            'GEOMETRYCOLLECTION('
                                                                  'GEOMETRYCOLLECTION()),'
                                                            'LINESTRING(0 0,2 2,4 4,6 6,8 8,10 10))'), 2));
--#
-- source: suite/gis/t/geometry_property_functions.test:758
SELECT ST_ASTEXT(ST_GEOMETRYN(ST_GEOMCOLLFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(
                                                 POINT(10,10),
                                                 LINESTRING(POINT(0,0), POINT(2,2), POINT(4,4), POINT(6,6), POINT(8,8)),
                                                 POLYGON(LINESTRING(POINT(0,0), POINT(10,0), POINT(10,10), POINT(0,10), POINT(0,0)),
                                                         LINESTRING(POINT(4,4), POINT(4,6), POINT(6,6), POINT(6,4), POINT(4,4)))))), 2));
--#
-- source: suite/gis/t/geometry_property_functions.test:763
SELECT ST_ASTEXT(ST_GEOMETRYN(ST_GEOMCOLLFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(
                                                 MULTIPOINT(POINT(1e308,1e308), POINT(-1e308,1e308), POINT(1e308,-1e308)),
                                                 MULTILINESTRING(LINESTRING(POINT(0,0), POINT(5,5), POINT(10,10)),
                                                                 LINESTRING(POINT(0,0), POINT(-5,-5), POINT(-10,-10))),
                                                 MULTIPOLYGON(POLYGON(LINESTRING(POINT(0,0), POINT(0,1), POINT(1,1), POINT(1,0), POINT(0,0))),
                                                              POLYGON(LINESTRING(POINT(2,2), POINT(2,13), POINT(13,13), POINT(13,2), POINT(2,2)),
                                                                      LINESTRING(POINT(4,4), POINT(4,6), POINT(6,6), POINT(6,4), POINT(4,4))))))), 3));
--#
-- source: suite/gis/t/geometry_property_functions.test:771
SELECT ST_ASTEXT(ST_GEOMETRYN(ST_GEOMETRYCOLLECTIONFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(
                                                           POINT(0,0),
                                                           LINESTRING(POINT(0,0), POINT(2,2), POINT(4,4), POINT(6,6)),
                                                           POLYGON(LINESTRING(POINT(0,0), POINT(10,0), POINT(10,10), POINT(0,10), POINT(0,0)),
                                                                   LINESTRING(POINT(4,4), POINT(4,6), POINT(6,6), POINT(6,4), POINT(4,4))),
                                                           MULTIPOINT(POINT(1e308,1e308), POINT(-1e308,1e308), POINT(1e308,-1e308)),
                                                           MULTILINESTRING(LINESTRING(POINT(0,0), POINT(5,5), POINT(10,10)),
                                                                           LINESTRING(POINT(0,0), POINT(-5,-5), POINT(-10,-10))),
                                                           MULTIPOLYGON(POLYGON(LINESTRING(POINT(0,0), POINT(0,1), POINT(1,1), POINT(1,0), POINT(0,0))),
                                                                        POLYGON(LINESTRING(POINT(2,2), POINT(2,3), POINT(3,3), POINT(3,2), POINT(2,2))))))), 2));
--#
-- source: suite/gis/t/geometry_property_functions.test:782
SELECT ST_ASTEXT(ST_GEOMETRYN(ST_GEOMETRYCOLLECTIONFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(
                                                           POINT(0,0),
                                                           LINESTRING(POINT(0,0), POINT(2,2), POINT(4,4), POINT(6,6)),
                                                           POLYGON(LINESTRING(POINT(0,0), POINT(10,0), POINT(10,10), POINT(0,10), POINT(0,0)),
                                                                   LINESTRING(POINT(4,4), POINT(4,6), POINT(6,6), POINT(6,4), POINT(4,4))),
                                                           MULTIPOINT(POINT(1e308,1e308), POINT(-1e308,1e308), POINT(1e308,-1e308)),
                                                           MULTILINESTRING(LINESTRING(POINT(0,0), POINT(5,5), POINT(10,10)),
                                                                           LINESTRING(POINT(0,0), POINT(-5,-5), POINT(-10,-10))),
                                                           MULTIPOLYGON(POLYGON(LINESTRING(POINT(0,0), POINT(0,1), POINT(1,1), POINT(1,0), POINT(0,0))),
                                                                        POLYGON(LINESTRING(POINT(2,2), POINT(2,3), POINT(3,3), POINT(3,2), POINT(2,2))))))), 5));
--#
-- source: suite/gis/t/geometry_property_functions.test:793
SELECT ST_ASTEXT(ST_GEOMETRYN(ST_GEOMETRYCOLLECTIONFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(
                                                           POINT(0,0),
                                                           LINESTRING(POINT(0,0), POINT(2,2), POINT(4,4), POINT(6,6)),
                                                           POLYGON(LINESTRING(POINT(0,0), POINT(10,0), POINT(10,10), POINT(0,10), POINT(0,0)),
                                                                   LINESTRING(POINT(4,4), POINT(4,6), POINT(6,6), POINT(6,4), POINT(4,4))),
                                                           MULTIPOINT(POINT(1e308,1e308), POINT(-1e308,1e308), POINT(1e308,-1e308)),
                                                           MULTILINESTRING(LINESTRING(POINT(0,0), POINT(5,5), POINT(10,10)),
                                                                           LINESTRING(POINT(0,0), POINT(-5,-5), POINT(-10,-10))),
                                                           MULTIPOLYGON(POLYGON(LINESTRING(POINT(0,0), POINT(0,1), POINT(1,1), POINT(1,0), POINT(0,0))),
                                                                        POLYGON(LINESTRING(POINT(2,2), POINT(2,3), POINT(3,3), POINT(3,2), POINT(2,2))))))), 6));
--#
-- source: suite/gis/t/geometry_property_functions.test:813
SELECT ST_X();
--#
-- source: suite/gis/t/geometry_property_functions.test:815
SELECT ST_X(NULL);
--#
-- source: suite/gis/t/geometry_property_functions.test:818
SELECT ST_X(ST_POINTFROMWKB());
--#
-- source: suite/gis/t/geometry_property_functions.test:820
SELECT ST_X(ST_POINTFROMWKB(NULL));
--#
-- source: suite/gis/t/geometry_property_functions.test:826
SELECT ST_X(ST_POINTFROMWKB(ST_ASWKB(POINT(1,a))));
--#
-- source: suite/gis/t/geometry_property_functions.test:829
SELECT ST_X(ST_POINTFROMWKB(ST_ASWKB(POINT(a,b))));
--#
-- source: suite/gis/t/geometry_property_functions.test:832
SELECT ST_X(ST_POINTFROMTEXT());
--#
-- source: suite/gis/t/geometry_property_functions.test:835
SELECT ST_X(ST_POINTFROMTEXT('NULL'));
--#
-- source: suite/gis/t/geometry_property_functions.test:838
SELECT ST_X(ST_POINTFROMTEXT('POINT()'));
--#
-- source: suite/gis/t/geometry_property_functions.test:841
SELECT ST_X(ST_POINTFROMTEXT('POINT(1)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:844
SELECT ST_X(ST_POINTFROMTEXT('POINT(a 1)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:847
SELECT ST_X(ST_POINTFROMTEXT('POINT(1 1,2)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:850
SELECT ST_X(ST_POINTFROMTEXT('POINT('!' 0)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:857
SELECT ST_Y();
--#
-- source: suite/gis/t/geometry_property_functions.test:859
SELECT ST_Y(NULL);
--#
-- source: suite/gis/t/geometry_property_functions.test:862
SELECT ST_Y(ST_POINTFROMWKB());
--#
-- source: suite/gis/t/geometry_property_functions.test:864
SELECT ST_Y(ST_POINTFROMWKB(NULL));
--#
-- source: suite/gis/t/geometry_property_functions.test:870
SELECT ST_Y(ST_POINTFROMWKB(ST_ASWKB(POINT(1,a))));
--#
-- source: suite/gis/t/geometry_property_functions.test:873
SELECT ST_Y(ST_POINTFROMWKB(ST_ASWKB(POINT(a,b))));
--#
-- source: suite/gis/t/geometry_property_functions.test:876
SELECT ST_Y(ST_POINTFROMTEXT());
--#
-- source: suite/gis/t/geometry_property_functions.test:879
SELECT ST_Y(ST_POINTFROMTEXT('NULL'));
--#
-- source: suite/gis/t/geometry_property_functions.test:882
SELECT ST_Y(ST_POINTFROMTEXT('POINT()'));
--#
-- source: suite/gis/t/geometry_property_functions.test:885
SELECT ST_Y(ST_POINTFROMTEXT('POINT(1)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:888
SELECT ST_Y(ST_POINTFROMTEXT('POINT(a 1)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:891
SELECT ST_Y(ST_POINTFROMTEXT('POINT(1 1,2)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:894
SELECT ST_Y(ST_POINTFROMTEXT('POINT('!' 0)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:901
SELECT ST_ISCLOSED();
--#
-- source: suite/gis/t/geometry_property_functions.test:903
SELECT ST_ISCLOSED(NULL);
--#
-- source: suite/gis/t/geometry_property_functions.test:906
SELECT ST_ISCLOSED(ST_LINEFROMWKB());
--#
-- source: suite/gis/t/geometry_property_functions.test:909
SELECT ST_ISCLOSED(ST_LINEFROMWKB(LINESTRING(POINT(0,0), POINT(2,2))), 2);
--#
-- source: suite/gis/t/geometry_property_functions.test:912
SELECT ST_ISCLOSED(ST_LINESTRINGFROMWKB(LINESTRING(POINT(a,1), POINT(2,2))));
--#
-- source: suite/gis/t/geometry_property_functions.test:915
SELECT ST_ISCLOSED(ST_LINESTRINGFROMWKB(LINESTRING(POINT(a,1), POINT(2,b))));
--#
-- source: suite/gis/t/geometry_property_functions.test:918
SELECT ST_ISCLOSED(ST_LINEFROMTEXT());
--#
-- source: suite/gis/t/geometry_property_functions.test:921
SELECT ST_ISCLOSED(ST_LINEFROMTEXT('NULL'));
--#
-- source: suite/gis/t/geometry_property_functions.test:924
SELECT ST_ISCLOSED(ST_LINEFROMTEXT('LINESTRING()'));
--#
-- source: suite/gis/t/geometry_property_functions.test:927
SELECT ST_ISCLOSED(ST_LINEFROMTEXT('LINESTRING(0)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:930
SELECT ST_ISCLOSED(ST_LINESTRINGFROMTEXT('LINESTRING(1 2,1'));
--#
-- source: suite/gis/t/geometry_property_functions.test:933
SELECT ST_ISCLOSED(ST_LINESTRINGFROMTEXT('LINESTRING(1 1,2 2,a 3)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:936
SELECT ST_ISCLOSED(ST_LINESTRINGFROMTEXT('LINESTRING('!' 0,1 1,2 2)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:944
SELECT ST_NUMPOINTS();
--#
-- source: suite/gis/t/geometry_property_functions.test:946
SELECT ST_NUMPOINTS(NULL);
--#
-- source: suite/gis/t/geometry_property_functions.test:949
SELECT ST_NUMPOINTS(ST_LINEFROMWKB());
--#
-- source: suite/gis/t/geometry_property_functions.test:952
SELECT ST_NUMPOINTS(ST_LINEFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(2,2)))), 2);
--#
-- source: suite/gis/t/geometry_property_functions.test:955
SELECT ST_NUMPOINTS(ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(a,1), POINT(2,2)))));
--#
-- source: suite/gis/t/geometry_property_functions.test:958
SELECT ST_NUMPOINTS(ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(a,1), POINT(2,b)))));
--#
-- source: suite/gis/t/geometry_property_functions.test:961
SELECT ST_NUMPOINTS(ST_LINEFROMTEXT());
--#
-- source: suite/gis/t/geometry_property_functions.test:964
SELECT ST_NUMPOINTS(ST_LINEFROMTEXT('NULL'));
--#
-- source: suite/gis/t/geometry_property_functions.test:967
SELECT ST_NUMPOINTS(ST_LINEFROMTEXT('LINESTRING()'));
--#
-- source: suite/gis/t/geometry_property_functions.test:970
SELECT ST_NUMPOINTS(ST_LINEFROMTEXT('LINESTRING(0)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:973
SELECT ST_NUMPOINTS(ST_LINESTRINGFROMTEXT('LINESTRING(1 2,1'));
--#
-- source: suite/gis/t/geometry_property_functions.test:976
SELECT ST_NUMPOINTS(ST_LINESTRINGFROMTEXT('LINESTRING(1 1,2 2,a 3)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:979
SELECT ST_NUMPOINTS(ST_LINESTRINGFROMTEXT('LINESTRING('!' 0,1 1,2 2)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:986
SELECT ST_STARTPOINT();
--#
-- source: suite/gis/t/geometry_property_functions.test:988
SELECT ST_STARTPOINT(NULL);
--#
-- source: suite/gis/t/geometry_property_functions.test:991
SELECT ST_STARTPOINT(ST_LINEFROMWKB());
--#
-- source: suite/gis/t/geometry_property_functions.test:994
SELECT ST_STARTPOINT(ST_LINEFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(2,2)))), 2);
--#
-- source: suite/gis/t/geometry_property_functions.test:997
SELECT ST_STARTPOINT(ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(a,1), POINT(2,2)))));
--#
-- source: suite/gis/t/geometry_property_functions.test:1000
SELECT ST_STARTPOINT(ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(a,1), POINT(2,b)))));
--#
-- source: suite/gis/t/geometry_property_functions.test:1003
SELECT ST_STARTPOINT(ST_LINEFROMTEXT());
--#
-- source: suite/gis/t/geometry_property_functions.test:1006
SELECT ST_STARTPOINT(ST_LINEFROMTEXT('NULL'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1009
SELECT ST_STARTPOINT(ST_LINEFROMTEXT('LINESTRING()'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1012
SELECT ST_STARTPOINT(ST_LINEFROMTEXT('LINESTRING(0)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1015
SELECT ST_STARTPOINT(ST_LINESTRINGFROMTEXT('LINESTRING(1 2,1'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1018
SELECT ST_STARTPOINT(ST_LINESTRINGFROMTEXT('LINESTRING(1 1,2 2,a 3)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1021
SELECT ST_STARTPOINT(ST_LINESTRINGFROMTEXT('LINESTRING('!' 0,1 1,2 2)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1028
SELECT ST_ENDPOINT();
--#
-- source: suite/gis/t/geometry_property_functions.test:1030
SELECT ST_ENDPOINT(NULL);
--#
-- source: suite/gis/t/geometry_property_functions.test:1033
SELECT ST_ENDPOINT(ST_LINEFROMWKB());
--#
-- source: suite/gis/t/geometry_property_functions.test:1036
SELECT ST_ENDPOINT(ST_LINEFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(2,2)))), 2);
--#
-- source: suite/gis/t/geometry_property_functions.test:1039
SELECT ST_ENDPOINT(ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(a,1), POINT(2,2)))));
--#
-- source: suite/gis/t/geometry_property_functions.test:1042
SELECT ST_ENDPOINT(ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(a,1), POINT(2,b)))));
--#
-- source: suite/gis/t/geometry_property_functions.test:1045
SELECT ST_ENDPOINT(ST_LINEFROMTEXT());
--#
-- source: suite/gis/t/geometry_property_functions.test:1048
SELECT ST_ENDPOINT(ST_LINEFROMTEXT('NULL'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1051
SELECT ST_ENDPOINT(ST_LINEFROMTEXT('LINESTRING()'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1054
SELECT ST_ENDPOINT(ST_LINEFROMTEXT('LINESTRING(0)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1057
SELECT ST_ENDPOINT(ST_LINESTRINGFROMTEXT('LINESTRING(1 2,1'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1060
SELECT ST_ENDPOINT(ST_LINESTRINGFROMTEXT('LINESTRING(1 1,2 2,a 3)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1063
SELECT ST_ENDPOINT(ST_LINESTRINGFROMTEXT('LINESTRING('!' 0,1 1,2 2)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1070
SELECT ST_POINTN();
--#
-- source: suite/gis/t/geometry_property_functions.test:1073
SELECT ST_POINTN(NULL);
--#
-- source: suite/gis/t/geometry_property_functions.test:1075
SELECT ST_POINTN(NULL, 1);
--#
-- source: suite/gis/t/geometry_property_functions.test:1078
SELECT ST_POINTN(ST_LINEFROMWKB());
--#
-- source: suite/gis/t/geometry_property_functions.test:1081
SELECT ST_POINTN(ST_LINEFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(2,2)))));
--#
-- source: suite/gis/t/geometry_property_functions.test:1084
SELECT ST_POINTN(ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(a,1), POINT(2,2)))), 1);
--#
-- source: suite/gis/t/geometry_property_functions.test:1087
SELECT ST_POINTN(ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(a,1), POINT(2,b)))), 1);
--#
-- source: suite/gis/t/geometry_property_functions.test:1090
SELECT ST_POINTN(ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(1,1), POINT(2,2)))), a);
--#
-- source: suite/gis/t/geometry_property_functions.test:1093
SELECT ST_POINTN(ST_LINEFROMTEXT());
--#
-- source: suite/gis/t/geometry_property_functions.test:1096
SELECT ST_POINTN(ST_LINEFROMTEXT('NULL'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1099
SELECT ST_POINTN(ST_LINEFROMTEXT('NULL'), 1);
--#
-- source: suite/gis/t/geometry_property_functions.test:1102
SELECT ST_POINTN(ST_LINEFROMTEXT('LINESTRING()'), 2);
--#
-- source: suite/gis/t/geometry_property_functions.test:1105
SELECT ST_POINTN(ST_LINEFROMTEXT('LINESTRING(0)'), 3);
--#
-- source: suite/gis/t/geometry_property_functions.test:1108
SELECT ST_POINTN(ST_LINESTRINGFROMTEXT('LINESTRING(1 2,1'), 4);
--#
-- source: suite/gis/t/geometry_property_functions.test:1111
SELECT ST_POINTN(ST_LINESTRINGFROMTEXT('LINESTRING(1 1,2 2,a 3)'), 5);
--#
-- source: suite/gis/t/geometry_property_functions.test:1114
SELECT ST_POINTN(ST_LINESTRINGFROMTEXT('LINESTRING('!' 0,1 1,2 2)'), 6);
--#
-- source: suite/gis/t/geometry_property_functions.test:1116
SELECT ST_POINTN(ST_LINESTRINGFROMTEXT('LINESTRING(0 0,1 1,2 2)'), 0);
--#
-- source: suite/gis/t/geometry_property_functions.test:1118
SELECT ST_POINTN(ST_LINESTRINGFROMTEXT('LINESTRING(0 0,1 1,2 2)'), -1);
--#
-- source: suite/gis/t/geometry_property_functions.test:1120
SELECT ST_POINTN(ST_LINESTRINGFROMTEXT('LINESTRING(0 0,1 1,2 2)'), -1024);
--#
-- source: suite/gis/t/geometry_property_functions.test:1122
SELECT ST_POINTN(ST_LINESTRINGFROMTEXT('LINESTRING(0 0,1 1,2 2)'), 10000);
--#
-- source: suite/gis/t/geometry_property_functions.test:1124
SELECT ST_POINTN(ST_LINESTRINGFROMTEXT('LINESTRING(0 0,1 1,2 2)'), 1234567890);
--#
-- source: suite/gis/t/geometry_property_functions.test:1126
SELECT ST_POINTN(ST_LINESTRINGFROMTEXT('LINESTRING(0 0,1 1,2 2)'), 'a');
--#
-- source: suite/gis/t/geometry_property_functions.test:1133
SELECT ST_NUMINTERIORRINGS();
--#
-- source: suite/gis/t/geometry_property_functions.test:1135
SELECT ST_NUMINTERIORRINGS(NULL);
--#
-- source: suite/gis/t/geometry_property_functions.test:1138
SELECT ST_NUMINTERIORRINGS(ST_POLYFROMWKB());
--#
-- source: suite/gis/t/geometry_property_functions.test:1141
SELECT ST_NUMINTERIORRINGS(ST_POLYFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(0,0), POINT(0,1), POINT(1,1), POINT(0,0))))), 1);
--#
-- source: suite/gis/t/geometry_property_functions.test:1144
SELECT ST_NUMINTERIORRINGS(ST_POLYGONFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(a,0), POINT(0,1), POINT(1,1), POINT(0,0))))));
