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
-- source: suite/innodb_gis/t/point_big.test:106
SELECT COUNT(*), ST_AsText(p2) FROM gis_point WHERE ST_Contains(@poly2, p2) GROUP BY p2;
--#
-- source: suite/innodb_gis/t/point_big.test:107
SELECT COUNT(*), ST_AsText(p2) FROM gis_point WHERE ST_Equals(p2, @p1) GROUP BY p2;
--#
-- source: suite/innodb_gis/t/point_big.test:109
SELECT COUNT(*), ST_AsText(p1) FROM gis_point WHERE ST_TOUCHES(@poly3, p1) AND MBRWithin(p2, @poly4) GROUP BY p1;
--#
-- source: suite/innodb_gis/t/point_big.test:111
SELECT COUNT(*), ST_AsText(p1), ST_AsText(p2) FROM gis_point WHERE ST_Contains(@mpoly, p1) GROUP BY p1, p2;
--#
-- source: suite/innodb_gis/t/point_big.test:112
SELECT COUNT(*), ST_AsText(p1), ST_AsText(p2) FROM gis_point WHERE ST_Contains(@mpoly, p1) AND NOT MBRWithin(p1, @mpoly) GROUP BY p1, p2;
--#
-- source: suite/innodb_gis/t/point_big.test:118
CREATE TABLE p(p1 POINT NOT NULL, p2 POINT NOT NULL SRID 0, SPATIAL INDEX k1(p2)) ENGINE=InnoDB;
--#
-- source: suite/innodb_gis/t/point_big.test:120
INSERT INTO p VALUES(ST_PointFromText('POINT(1000 -1000)'), ST_PointFromText('POINT(-201 203.56)'));
--#
-- source: suite/innodb_gis/t/point_big.test:121
INSERT INTO p VALUES(ST_PointFromText('POINT(20.5 43.9832)'), ST_PointFromText('POINT(-0 0)'));
--#
-- source: suite/innodb_gis/t/point_big.test:122
INSERT INTO p VALUES(ST_PointFromText('POINT(-4.2 -6.98)'), ST_PointFromText('POINT(-120.5 343.9832)'));
--#
-- source: suite/innodb_gis/t/point_big.test:124
INSERT INTO p SELECT * FROM p WHERE MBRWithin(p1, ST_GeomFromText('POLYGON((0 0, 0 2000, 2000 2000, 2000 -2000, 0 -2000, 0 0))'));
--#
-- source: suite/innodb_gis/t/point_big.test:125
INSERT INTO p SELECT * FROM p WHERE MBRWithin(p1, ST_GeomFromText('POLYGON((0 0, -10 0, -100 -100, 0 -50, 0 0))'));
--#
-- source: suite/innodb_gis/t/point_big.test:127
SELECT COUNT(*), ST_AsText(p1), ST_AsText(p2) FROM p GROUP BY p1, p2;
--#
-- source: suite/innodb_gis/t/point_big.test:129
INSERT INTO gis_point SELECT * FROM p;
--#
-- source: suite/innodb_gis/t/point_big.test:146
SELECT COUNT(*), ST_AsText(p2) FROM gis_point WHERE MBRWithin(p2, @poly2) GROUP BY p2;
--#
-- source: suite/innodb_gis/t/point_big.test:193
UPDATE gis_point SET p2 = ST_PointFromText('POINT(2000 2000)') WHERE ST_Contains(ST_GeomFromText('POLYGON((-100 100, -400 100, -400 400, -100 400, -100 100))'), p2) OR ST_Contains(ST_GeomFromText('POLYGON((-0.0001 -0.0002, -0.0001 0.00002, 0.00000005 0.000001, 0.0000025 -0.001, -0.0001 -0.0002))'), p2);
--#
-- source: suite/innodb_gis/t/point_big.test:198
DELETE FROM gis_point WHERE ST_Intersection(ST_GeomFromText('LINESTRING(1800 1900, 2200 2100)'), ST_GeomFromText('LINESTRING(0 0, 2001 2001)')) = p2;
--#
-- source: suite/innodb_gis/t/point_big.test:200
INSERT INTO gis_point VALUES
(ST_PointFromText('POINT(8 16)'), ST_PointFromText('POINT(0 0)')),
(ST_PointFromText('POINT(8 16)'), ST_PointFromText('POINT(0 0)'));
--#
-- source: suite/innodb_gis/t/point_big.test:211
SELECT COUNT(*), ST_AsText(p1), ST_AsText(p2)
FROM gis_point
WHERE ST_Contains(ST_GeomFromText('POLYGON((-1000 -1000, -1000 1000, 1000 1000, 1001 -1001, -1000 -1000))'), p1)
GROUP BY p1, p2;
--#
-- source: suite/innodb_gis/t/point_big.test:221
SELECT COUNT(*), ST_AsText(p2) FROM gis_point WHERE ST_Contains(@poly2, p2) GROUP BY p2 ORDER BY p2;
--#
-- source: suite/innodb_gis/t/point_big.test:225
SELECT COUNT(*), ST_AsText(p1), ST_AsText(p2) FROM gis_point WHERE ST_Contains(@mpoly, p1) GROUP BY p1, p2 ORDER BY p1, p2;
--#
-- source: suite/innodb_gis/t/precise.test:20
create table t1 (g point)engine=innodb;
--#
-- source: suite/innodb_gis/t/precise.test:30
select 'Intersects';
--#
-- source: suite/innodb_gis/t/precise.test:59
select ST_DISTANCE(ST_geomfromtext('polygon((0 0, 1 2, 2 1, 0 0))'), ST_geomfromtext('polygon((2 2, 3 4, 4 3, 2 2))'));
--#
-- source: suite/innodb_gis/t/precise.test:60
select ST_DISTANCE(ST_geomfromtext('polygon((0 0, 1 2, 2 1, 0 0))'), ST_geomfromtext('linestring(0 1, 1 0)'));
--#
-- source: suite/innodb_gis/t/precise.test:61
select ST_DISTANCE(ST_geomfromtext('polygon((0 0, 3 6, 6 3, 0 0))'), ST_geomfromtext('polygon((2 2, 3 4, 4 3, 2 2))'));
--#
-- source: suite/innodb_gis/t/precise.test:62
select ST_DISTANCE(ST_geomfromtext('polygon((0 0, 3 6, 6 3, 0 0),(2 2, 3 4, 4 3, 2 2))'), ST_geomfromtext('point(3 3)'));
--#
-- source: suite/innodb_gis/t/precise.test:63
select ST_DISTANCE(ST_geomfromtext('linestring(0 0, 3 6, 6 3, 0 0)'), ST_geomfromtext('polygon((2 2, 3 4, 4 3, 2 2))'));
--#
-- source: suite/innodb_gis/t/precise.test:75
select ST_astext(ST_intersection(ST_geomfromtext('polygon((0 0, 1 0, 0 1, 0 0))'), ST_geomfromtext('polygon((0 0, 1 1, 0 2, 0 0))')));
--#
-- source: suite/innodb_gis/t/precise.test:77
select ST_astext(ST_symdifference(ST_geomfromtext('polygon((0 0, 1 0, 0 1, 0 0))'), ST_geomfromtext('polygon((0 0, 1 1, 0 2, 0 0))')));
--#
-- source: suite/innodb_gis/t/precise.test:83
create table t1(geom geometrycollection)engine=innodb;
--#
-- source: suite/innodb_gis/t/precise.test:85
insert into t1 values (ST_geomfromtext('POLYGON((0 0, 10 10, 0 8, 0 0))'));
--#
-- source: suite/innodb_gis/t/precise.test:87
insert into t1 values (ST_geomfromtext('POLYGON((1 1, 10 10, 0 8, 1 1))'));
--#
-- source: suite/innodb_gis/t/precise.test:91
set @geom=ST_geomfromtext('LINESTRING(2 1, 4 2, 2 3, 2 5)');
--#
-- source: suite/innodb_gis/t/precise.test:99
select st_touches(ST_geomfromtext('point(0 0)'), ST_geomfromtext('point(1 1)'));
--#
-- source: suite/innodb_gis/t/precise.test:100
select st_touches(ST_geomfromtext('point(1 1)'), ST_geomfromtext('point(1 1)'));
--#
-- source: suite/innodb_gis/t/precise.test:101
select st_touches(ST_geomfromtext('polygon((0 0, 2 2, 0 4, 0 0))'), ST_geomfromtext('point(1 1)'));
--#
-- source: suite/innodb_gis/t/precise.test:102
select st_touches(ST_geomfromtext('polygon((0 0, 2 2, 0 4, 0 0))'), ST_geomfromtext('point(1 0)'));
--#
-- source: suite/innodb_gis/t/precise.test:103
select st_touches(ST_geomfromtext('polygon((0 0, 2 2, 0 4, 0 0))'), ST_geomfromtext('point(1 2)'));
--#
-- source: suite/innodb_gis/t/precise.test:104
select st_touches(ST_geomfromtext('polygon((0 0, 2 2, 0 4, 0 0))'), ST_geomfromtext('polygon((1 1.2, 1 0, 2 0, 1 1.2))'));
--#
-- source: suite/innodb_gis/t/precise.test:105
select st_touches(ST_geomfromtext('polygon((0 0, 2 2, 0 4, 0 0))'), ST_geomfromtext('polygon((1 1, 1 0, 2 0, 1 1))'));
--#
-- source: suite/innodb_gis/t/repeatable_spatial.test:31
SELECT c1,ST_AsText(c2),ST_AsText(c3),ST_AsText(c4),ST_AsText(c5) FROM tab;
--#
-- source: suite/innodb_gis/t/repeatable_spatial.test:34
SELECT COUNT(*) FROM tab;
--#
-- source: suite/innodb_gis/t/repeatable_spatial.test:66
SET @g2 = ST_GeomFromText('POINT(10 10)');
--#
-- source: suite/innodb_gis/t/repeatable_spatial.test:69
UPDATE tab SET C5 = ST_GeomFromText('POLYGON((300 300,400 400,500 500,300 500,300 400,300 300))')
WHERE MBREquals(tab.c4, @g1) AND MBREquals(tab.c2, @g2);
--#
-- source: suite/innodb_gis/t/repeatable_spatial.test:75
SET @g3 = ST_GeomFromText('POLYGON((40 50,40 70,50 100,70 100,80 80,70 50,40 50))');
--#
-- source: suite/innodb_gis/t/repeatable_spatial.test:78
SELECT c1,ST_AsText(c2),ST_AsText(c4),ST_AsText(c5) FROM tab WHERE MBREquals(tab.c5, @g3);
--#
-- source: suite/innodb_gis/t/repeatable_spatial.test:105
SET @g4 = ST_GeomFromText('POLYGON((300 300,400 400,500 500,300 500,300 400,300 300))');
--#
-- source: suite/innodb_gis/t/repeatable_spatial.test:108
SELECT ST_AsText(c5) FROM tab  WHERE MBREquals(tab.c5, @g4);
--#
-- source: suite/innodb_gis/t/repeatable_spatial.test:119
SELECT c1,ST_AsText(c2),ST_AsText(c4),ST_AsText(c5) FROM tab;
--#
-- source: suite/innodb_gis/t/rollback.test:8
CREATE TABLE t4 (id bigint(12) unsigned NOT NULL auto_increment,
  c2 varchar(15) COLLATE utf8mb3_bin default NULL,
  c1 varchar(15) COLLATE utf8mb3_bin default NULL,
  c3 varchar(10) COLLATE utf8mb3_bin default NULL,
  spatial_point point NOT NULL SRID 0,
  PRIMARY KEY(id),
  SPATIAL KEY (spatial_point)
  )ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE utf8mb3_bin;
--#
-- source: suite/innodb_gis/t/rollback.test:17
INSERT INTO t4 (c2, c1, c3, spatial_point) VALUES
  ('y', 's', 'j', ST_GeomFromText('POINT(167 74)')),
  ('r', 'n', 'd', ST_GeomFromText('POINT(215 118)')),
  ('g', 'n', 'e', ST_GeomFromText('POINT(203 98)')),
  ('h', 'd', 'd', ST_GeomFromText('POINT(54 193)')),
  ('r', 'x', 'y', ST_GeomFromText('POINT(47 69)')),
  ('t', 'q', 'r', ST_GeomFromText('POINT(109 42)')),
  ('a', 'z', 'd', ST_GeomFromText('POINT(0 154)')),
  ('x', 'v', 'o', ST_GeomFromText('POINT(174 131)')),
  ('b', 'r', 'a', ST_GeomFromText('POINT(114 253)')),
  ('x', 'z', 'i', ST_GeomFromText('POINT(163 21)')),
  ('w', 'p', 'i', ST_GeomFromText('POINT(42 102)')),
  ('g', 'j', 'j', ST_GeomFromText('POINT(170 133)')),
  ('m', 'g', 'n', ST_GeomFromText('POINT(28 22)')),
  ('b', 'z', 'h', ST_GeomFromText('POINT(174 28)')),
  ('q', 'k', 'f', ST_GeomFromText('POINT(233 73)')),
  ('w', 'w', 'a', ST_GeomFromText('POINT(124 200)')),
  ('t', 'j', 'w', ST_GeomFromText('POINT(252 101)')),
  ('d', 'r', 'd', ST_GeomFromText('POINT(98 18)')),
  ('w', 'o', 'y', ST_GeomFromText('POINT(165 31)')),
  ('y', 'h', 't', ST_GeomFromText('POINT(14 220)')),
  ('d', 'p', 'u', ST_GeomFromText('POINT(223 196)')),
  ('g', 'y', 'g', ST_GeomFromText('POINT(207 96)')),
  ('x', 'm', 'n', ST_GeomFromText('POINT(214 3)')),
  ('g', 'v', 'e', ST_GeomFromText('POINT(140 205)')),
  ('g', 'm', 'm', ST_GeomFromText('POINT(10 236)')),
  ('i', 'r', 'j', ST_GeomFromText('POINT(137 228)')),
  ('w', 's', 'p', ST_GeomFromText('POINT(115 6)')),
  ('o', 'n', 'k', ST_GeomFromText('POINT(158 129)')),
  ('j', 'h', 'l', ST_GeomFromText('POINT(129 72)')),
  ('f', 'x', 'l', ST_GeomFromText('POINT(139 207)')),
  ('u', 'd', 'n', ST_GeomFromText('POINT(125 109)')),
  ('b', 'a', 'z', ST_GeomFromText('POINT(30 32)')),
  ('m', 'h', 'o', ST_GeomFromText('POINT(251 251)')),
  ('f', 'r', 'd', ST_GeomFromText('POINT(243 211)')),
  ('b', 'd', 'r', ST_GeomFromText('POINT(232 80)')),
  ('g', 'k', 'v', ST_GeomFromText('POINT(15 100)')),
  ('i', 'f', 'c', ST_GeomFromText('POINT(109 66)')),
  ('r', 't', 'j', ST_GeomFromText('POINT(178 6)')),
  ('y', 'n', 'f', ST_GeomFromText('POINT(233 211)')),
  ('f', 'y', 'm', ST_GeomFromText('POINT(99 16)')),
  ('z', 'q', 'l', ST_GeomFromText('POINT(39 49)')),
  ('j', 'c', 'r', ST_GeomFromText('POINT(75 187)')),
  ('c', 'y', 'y', ST_GeomFromText('POINT(246 253)')),
  ('w', 'u', 'd', ST_GeomFromText('POINT(56 190)')),
  ('n', 'q', 'm', ST_GeomFromText('POINT(73 149)')),
  ('d', 'y', 'a', ST_GeomFromText('POINT(134 6)')),
  ('z', 's', 'w', ST_GeomFromText('POINT(216 225)')),
  ('d', 'u', 'k', ST_GeomFromText('POINT(132 70)')),
  ('f', 'v', 't', ST_GeomFromText('POINT(187 141)')),
  ('r', 'r', 'a', ST_GeomFromText('POINT(152 39)')),
  ('y', 'p', 'o', ST_GeomFromText('POINT(45 27)')),
  ('p', 'n', 'm', ST_GeomFromText('POINT(228 148)')),
  ('e', 'g', 'e', ST_GeomFromText('POINT(88 81)')),
  ('m', 'a', 'h', ST_GeomFromText('POINT(35 29)')),
  ('m', 'h', 'f', ST_GeomFromText('POINT(30 71)')),
  ('h', 'k', 'i', ST_GeomFromText('POINT(244 78)')),
  ('z', 'v', 'd', ST_GeomFromText('POINT(241 38)')),
  ('q', 'l', 'j', ST_GeomFromText('POINT(13 71)')),
  ('s', 'p', 'g', ST_GeomFromText('POINT(108 38)')),
  ('q', 's', 'j', ST_GeomFromText('POINT(92 101)')),
  ('l', 'h', 'g', ST_GeomFromText('POINT(120 78)')),
  ('w', 't', 'b', ST_GeomFromText('POINT(193 109)')),
  ('b', 's', 's', ST_GeomFromText('POINT(223 211)')),
  ('w', 'w', 'y', ST_GeomFromText('POINT(122 42)')),
  ('q', 'c', 'c', ST_GeomFromText('POINT(104 102)')),
  ('w', 'g', 'n', ST_GeomFromText('POINT(213 120)')),
  ('p', 'q', 'a', ST_GeomFromText('POINT(247 148)')),
  ('c', 'z', 'e', ST_GeomFromText('POINT(18 106)')),
  ('z', 'u', 'n', ST_GeomFromText('POINT(70 133)')),
  ('j', 'n', 'x', ST_GeomFromText('POINT(232 13)')),
  ('e', 'h', 'f', ST_GeomFromText('POINT(22 135)')),
  ('w', 'l', 'f', ST_GeomFromText('POINT(9 180)')),
  ('a', 'v', 'q', ST_GeomFromText('POINT(163 228)')),
  ('i', 'z', 'o', ST_GeomFromText('POINT(180 100)')),
  ('e', 'c', 'l', ST_GeomFromText('POINT(182 231)')),
  ('c', 'k', 'o', ST_GeomFromText('POINT(19 60)')),
  ('q', 'f', 'p', ST_GeomFromText('POINT(79 95)')),
  ('m', 'd', 'r', ST_GeomFromText('POINT(3 127)')),
  ('m', 'e', 't', ST_GeomFromText('POINT(136 154)')),
  ('w', 'w', 'w', ST_GeomFromText('POINT(102 15)')),
  ('l', 'n', 'q', ST_GeomFromText('POINT(71 196)')),
  ('p', 'k', 'c', ST_GeomFromText('POINT(47 139)')),
  ('j', 'o', 'r', ST_GeomFromText('POINT(177 128)')),
  ('j', 'q', 'a', ST_GeomFromText('POINT(170 6)')),
  ('b', 'a', 'o', ST_GeomFromText('POINT(63 211)')),
  ('g', 's', 'o', ST_GeomFromText('POINT(144 251)')),
  ('w', 'u', 'w', ST_GeomFromText('POINT(221 214)')),
  ('g', 'a', 'm', ST_GeomFromText('POINT(14 102)')),
  ('u', 'q', 'z', ST_GeomFromText('POINT(86 200)')),
  ('k', 'a', 'm', ST_GeomFromText('POINT(144 222)')),
  ('j', 'u', 'r', ST_GeomFromText('POINT(216 142)')),
  ('q', 'k', 'v', ST_GeomFromText('POINT(121 236)')),
  ('p', 'o', 'r', ST_GeomFromText('POINT(108 102)')),
  ('b', 'd', 'x', ST_GeomFromText('POINT(127 198)')),
  ('k', 's', 'a', ST_GeomFromText('POINT(2 150)')),
  ('f', 'm', 'f', ST_GeomFromText('POINT(160 191)')),
  ('q', 'y', 'x', ST_GeomFromText('POINT(98 111)')),
  ('o', 'f', 'm', ST_GeomFromText('POINT(232 218)')),
  ('c', 'w', 'j', ST_GeomFromText('POINT(156 165)')),
  ('s', 'q', 'v', ST_GeomFromText('POINT(98 161)'));
--#
-- source: suite/innodb_gis/t/rollback.test:118
INSERT INTO t4 (c2, c1, c3, spatial_point) VALUES
  ('f', 'y', 'p', ST_GeomFromText('POINT(109 235)')),
  ('b', 'e', 'v', ST_GeomFromText('POINT(20 48)')),
  ('i', 'u', 'f', ST_GeomFromText('POINT(15 55)')),
  ('o', 'r', 'z', ST_GeomFromText('POINT(105 64)')),
  ('a', 'p', 'a', ST_GeomFromText('POINT(142 236)')),
  ('g', 'i', 'k', ST_GeomFromText('POINT(10 49)')),
  ('x', 'z', 'x', ST_GeomFromText('POINT(192 200)')),
  ('c', 'v', 'r', ST_GeomFromText('POINT(94 168)')),
  ('y', 'z', 'e', ST_GeomFromText('POINT(141 51)')),
  ('h', 'm', 'd', ST_GeomFromText('POINT(35 251)')),
  ('v', 'm', 'q', ST_GeomFromText('POINT(44 90)')),
  ('j', 'l', 'z', ST_GeomFromText('POINT(67 237)')),
  ('i', 'v', 'a', ST_GeomFromText('POINT(75 14)')),
  ('b', 'q', 't', ST_GeomFromText('POINT(153 33)')),
  ('e', 'm', 'a', ST_GeomFromText('POINT(247 49)')),
  ('l', 'y', 'g', ST_GeomFromText('POINT(56 203)')),
  ('v', 'o', 'r', ST_GeomFromText('POINT(90 54)')),
  ('r', 'n', 'd', ST_GeomFromText('POINT(135 83)')),
  ('j', 't', 'u', ST_GeomFromText('POINT(174 239)')),
  ('u', 'n', 'g', ST_GeomFromText('POINT(104 191)')),
  ('p', 'q', 'y', ST_GeomFromText('POINT(63 171)')),
  ('o', 'q', 'p', ST_GeomFromText('POINT(192 103)')),
  ('f', 'x', 'e', ST_GeomFromText('POINT(244 30)')),
  ('n', 'x', 'c', ST_GeomFromText('POINT(92 103)')),
  ('r', 'q', 'z', ST_GeomFromText('POINT(166 20)')),
  ('s', 'a', 'j', ST_GeomFromText('POINT(137 205)')),
  ('z', 't', 't', ST_GeomFromText('POINT(99 134)')),
  ('o', 'm', 'j', ST_GeomFromText('POINT(217 3)')),
  ('n', 'h', 'j', ST_GeomFromText('POINT(211 17)')),
  ('v', 'v', 'a', ST_GeomFromText('POINT(41 137)')),
  ('q', 'o', 'j', ST_GeomFromText('POINT(5 92)')),
  ('z', 'y', 'e', ST_GeomFromText('POINT(175 212)')),
  ('j', 'z', 'h', ST_GeomFromText('POINT(224 194)')),
  ('a', 'g', 'm', ST_GeomFromText('POINT(31 119)')),
  ('p', 'c', 'f', ST_GeomFromText('POINT(17 221)')),
  ('t', 'h', 'k', ST_GeomFromText('POINT(26 203)')),
  ('u', 'w', 'p', ST_GeomFromText('POINT(47 185)')),
  ('z', 'a', 'c', ST_GeomFromText('POINT(61 133)')),
  ('u', 'k', 'a', ST_GeomFromText('POINT(210 115)')),
  ('k', 'f', 'h', ST_GeomFromText('POINT(125 113)')),
  ('t', 'v', 'y', ST_GeomFromText('POINT(12 239)')),
  ('u', 'v', 'd', ST_GeomFromText('POINT(90 24)')),
  ('m', 'y', 'w', ST_GeomFromText('POINT(25 243)')),
  ('d', 'n', 'g', ST_GeomFromText('POINT(122 92)')),
  ('z', 'm', 'f', ST_GeomFromText('POINT(235 110)')),
  ('q', 'd', 'f', ST_GeomFromText('POINT(233 217)')),
  ('a', 'v', 'u', ST_GeomFromText('POINT(69 59)')),
  ('x', 'k', 'p', ST_GeomFromText('POINT(240 14)')),
  ('i', 'v', 'r', ST_GeomFromText('POINT(154 42)')),
  ('w', 'h', 'l', ST_GeomFromText('POINT(178 156)')),
  ('d', 'h', 'n', ST_GeomFromText('POINT(65 157)')),
  ('c', 'k', 'z', ST_GeomFromText('POINT(62 33)')),
  ('e', 'l', 'w', ST_GeomFromText('POINT(162 1)')),
  ('r', 'f', 'i', ST_GeomFromText('POINT(127 71)')),
  ('q', 'm', 'c', ST_GeomFromText('POINT(63 118)')),
  ('c', 'h', 'u', ST_GeomFromText('POINT(205 203)')),
  ('d', 't', 'p', ST_GeomFromText('POINT(234 87)')),
  ('s', 'g', 'h', ST_GeomFromText('POINT(149 34)')),
  ('o', 'b', 'q', ST_GeomFromText('POINT(159 179)')),
  ('k', 'u', 'f', ST_GeomFromText('POINT(202 254)')),
  ('u', 'f', 'g', ST_GeomFromText('POINT(70 15)')),
  ('x', 's', 'b', ST_GeomFromText('POINT(25 181)')),
  ('s', 'c', 'g', ST_GeomFromText('POINT(252 17)')),
  ('a', 'c', 'f', ST_GeomFromText('POINT(89 67)')),
  ('r', 'e', 'q', ST_GeomFromText('POINT(55 54)')),
  ('f', 'i', 'k', ST_GeomFromText('POINT(178 230)')),
  ('p', 'e', 'l', ST_GeomFromText('POINT(198 28)')),
  ('w', 'o', 'd', ST_GeomFromText('POINT(204 189)')),
  ('c', 'a', 'g', ST_GeomFromText('POINT(230 178)')),
  ('r', 'o', 'e', ST_GeomFromText('POINT(61 116)')),
  ('w', 'a', 'a', ST_GeomFromText('POINT(178 237)')),
  ('v', 'd', 'e', ST_GeomFromText('POINT(70 85)')),
  ('k', 'c', 'e', ST_GeomFromText('POINT(147 118)')),
  ('d', 'q', 't', ST_GeomFromText('POINT(218 77)')),
  ('k', 'g', 'f', ST_GeomFromText('POINT(192 113)')),
  ('w', 'n', 'e', ST_GeomFromText('POINT(92 124)')),
  ('r', 'm', 'q', ST_GeomFromText('POINT(130 65)')),
  ('o', 'r', 'r', ST_GeomFromText('POINT(174 233)')),
  ('k', 'n', 't', ST_GeomFromText('POINT(175 147)')),
  ('q', 'm', 'r', ST_GeomFromText('POINT(18 208)')),
  ('l', 'd', 'i', ST_GeomFromText('POINT(13 104)')),
  ('w', 'o', 'y', ST_GeomFromText('POINT(207 39)')),
  ('p', 'u', 'o', ST_GeomFromText('POINT(114 31)')),
  ('y', 'a', 'p', ST_GeomFromText('POINT(106 59)')),
  ('a', 'x', 'z', ST_GeomFromText('POINT(17 57)')),
  ('v', 'h', 'x', ST_GeomFromText('POINT(170 13)')),
  ('t', 's', 'u', ST_GeomFromText('POINT(84 18)')),
  ('z', 'z', 'f', ST_GeomFromText('POINT(250 197)')),
  ('l', 'z', 't', ST_GeomFromText('POINT(59 80)')),
  ('j', 'g', 's', ST_GeomFromText('POINT(54 26)')),
  ('g', 'v', 'm', ST_GeomFromText('POINT(89 98)')),
  ('q', 'v', 'b', ST_GeomFromText('POINT(39 240)')),
  ('x', 'k', 'v', ST_GeomFromText('POINT(246 207)')),
  ('k', 'u', 'i', ST_GeomFromText('POINT(105 111)')),
  ('w', 'z', 's', ST_GeomFromText('POINT(235 8)')),
  ('d', 'd', 'd', ST_GeomFromText('POINT(105 4)')),
  ('c', 'z', 'q', ST_GeomFromText('POINT(13 140)')),
  ('m', 'k', 'i', ST_GeomFromText('POINT(208 120)')),
  ('g', 'a', 'g', ST_GeomFromText('POINT(9 182)')),
  ('z', 'j', 'r', ST_GeomFromText('POINT(149 153)')),
  ('h', 'f', 'g', ST_GeomFromText('POINT(81 236)')),
  ('m', 'e', 'q', ST_GeomFromText('POINT(209 215)')),
  ('c', 'h', 'y', ST_GeomFromText('POINT(235 70)')),
  ('i', 'e', 'g', ST_GeomFromText('POINT(138 26)')),
  ('m', 't', 'u', ST_GeomFromText('POINT(119 237)')),
  ('o', 'w', 's', ST_GeomFromText('POINT(193 166)')),
  ('f', 'm', 'q', ST_GeomFromText('POINT(85 96)')),
  ('x', 'l', 'x', ST_GeomFromText('POINT(58 115)')),
  ('x', 'q', 'u', ST_GeomFromText('POINT(108 210)')),
  ('b', 'h', 'i', ST_GeomFromText('POINT(250 139)')),
  ('y', 'd', 'x', ST_GeomFromText('POINT(199 135)')),
  ('w', 'h', 'p', ST_GeomFromText('POINT(247 233)')),
  ('p', 'z', 't', ST_GeomFromText('POINT(148 249)')),
  ('q', 'a', 'u', ST_GeomFromText('POINT(174 78)')),
  ('v', 't', 'm', ST_GeomFromText('POINT(70 228)')),
  ('t', 'n', 'f', ST_GeomFromText('POINT(123 2)')),
  ('x', 't', 'b', ST_GeomFromText('POINT(35 50)')),
  ('r', 'j', 'f', ST_GeomFromText('POINT(200 51)')),
  ('s', 'q', 'o', ST_GeomFromText('POINT(23 184)')),
  ('u', 'v', 'z', ST_GeomFromText('POINT(7 113)')),
  ('v', 'u', 'l', ST_GeomFromText('POINT(145 190)')),
  ('o', 'k', 'i', ST_GeomFromText('POINT(161 122)')),
  ('l', 'y', 'e', ST_GeomFromText('POINT(17 232)')),
  ('t', 'b', 'e', ST_GeomFromText('POINT(120 50)')),
  ('e', 's', 'u', ST_GeomFromText('POINT(254 1)')),
  ('d', 'd', 'u', ST_GeomFromText('POINT(167 140)')),
  ('o', 'b', 'x', ST_GeomFromText('POINT(186 237)')),
  ('m', 's', 's', ST_GeomFromText('POINT(172 149)')),
  ('t', 'y', 'a', ST_GeomFromText('POINT(149 85)')),
  ('x', 't', 'r', ST_GeomFromText('POINT(10 165)')),
  ('g', 'c', 'e', ST_GeomFromText('POINT(95 165)')),
  ('e', 'e', 'z', ST_GeomFromText('POINT(98 65)')),
  ('f', 'v', 'i', ST_GeomFromText('POINT(149 144)')),
  ('o', 'p', 'm', ST_GeomFromText('POINT(233 67)')),
  ('t', 'u', 'b', ST_GeomFromText('POINT(109 215)')),
  ('o', 'o', 'b', ST_GeomFromText('POINT(130 48)')),
  ('e', 'm', 'h', ST_GeomFromText('POINT(88 189)')),
  ('e', 'v', 'y', ST_GeomFromText('POINT(55 29)')),
  ('e', 't', 'm', ST_GeomFromText('POINT(129 55)')),
  ('p', 'p', 'i', ST_GeomFromText('POINT(126 222)')),
  ('c', 'i', 'c', ST_GeomFromText('POINT(19 158)')),
  ('c', 'b', 's', ST_GeomFromText('POINT(13 19)')),
  ('u', 'y', 'a', ST_GeomFromText('POINT(114 5)')),
  ('a', 'o', 'f', ST_GeomFromText('POINT(227 232)')),
  ('t', 'c', 'z', ST_GeomFromText('POINT(63 62)')),
  ('d', 'o', 'k', ST_GeomFromText('POINT(48 228)')),
  ('x', 'c', 'e', ST_GeomFromText('POINT(204 2)')),
  ('e', 'e', 'g', ST_GeomFromText('POINT(125 43)')),
  ('o', 'r', 'f', ST_GeomFromText('POINT(171 140)'));
--#
-- source: suite/innodb_gis/t/rollback.test:268
INSERT INTO t4 (c2, c1, c3, spatial_point) VALUES
  ('b', 'c', 'e', ST_GeomFromText('POINT(41 137)')),
  ('p', 'y', 'k', ST_GeomFromText('POINT(50 22)')),
  ('s', 'c', 'h', ST_GeomFromText('POINT(208 173)')),
  ('x', 'u', 'l', ST_GeomFromText('POINT(199 175)')),
  ('s', 'r', 'h', ST_GeomFromText('POINT(85 192)')),
  ('j', 'k', 'u', ST_GeomFromText('POINT(18 25)')),
  ('p', 'w', 'h', ST_GeomFromText('POINT(152 197)')),
  ('e', 'd', 'c', ST_GeomFromText('POINT(229 3)')),
  ('o', 'x', 'k', ST_GeomFromText('POINT(187 155)')),
  ('o', 'b', 'k', ST_GeomFromText('POINT(208 150)')),
  ('d', 'a', 'j', ST_GeomFromText('POINT(70 87)')),
  ('f', 'e', 'k', ST_GeomFromText('POINT(156 96)')),
  ('u', 'y', 'p', ST_GeomFromText('POINT(239 193)')),
  ('n', 'v', 'p', ST_GeomFromText('POINT(223 98)')),
  ('z', 'j', 'r', ST_GeomFromText('POINT(87 89)')),
  ('h', 'x', 'x', ST_GeomFromText('POINT(92 0)')),
  ('r', 'v', 'r', ST_GeomFromText('POINT(159 139)')),
  ('v', 'g', 'g', ST_GeomFromText('POINT(16 229)')),
  ('z', 'k', 'u', ST_GeomFromText('POINT(99 52)')),
  ('p', 'p', 'o', ST_GeomFromText('POINT(105 125)')),
  ('w', 'h', 'y', ST_GeomFromText('POINT(105 154)')),
  ('v', 'y', 'z', ST_GeomFromText('POINT(134 238)')),
  ('x', 'o', 'o', ST_GeomFromText('POINT(178 88)')),
  ('z', 'w', 'd', ST_GeomFromText('POINT(123 60)')),
  ('q', 'f', 'u', ST_GeomFromText('POINT(64 90)')),
  ('s', 'n', 't', ST_GeomFromText('POINT(50 138)')),
  ('v', 'p', 't', ST_GeomFromText('POINT(114 91)')),
  ('a', 'o', 'n', ST_GeomFromText('POINT(78 43)')),
  ('k', 'u', 'd', ST_GeomFromText('POINT(185 161)')),
  ('w', 'd', 'n', ST_GeomFromText('POINT(25 92)')),
  ('k', 'w', 'a', ST_GeomFromText('POINT(59 238)')),
  ('t', 'c', 'f', ST_GeomFromText('POINT(65 87)')),
  ('g', 's', 'p', ST_GeomFromText('POINT(238 126)')),
  ('d', 'n', 'y', ST_GeomFromText('POINT(107 173)')),
  ('l', 'a', 'w', ST_GeomFromText('POINT(125 152)')),
  ('m', 'd', 'j', ST_GeomFromText('POINT(146 53)')),
  ('q', 'm', 'c', ST_GeomFromText('POINT(217 187)')),
  ('i', 'r', 'r', ST_GeomFromText('POINT(6 113)')),
  ('e', 'j', 'b', ST_GeomFromText('POINT(37 83)')),
  ('w', 'w', 'h', ST_GeomFromText('POINT(83 199)')),
  ('k', 'b', 's', ST_GeomFromText('POINT(170 64)')),
  ('s', 'b', 'c', ST_GeomFromText('POINT(163 130)')),
  ('c', 'h', 'a', ST_GeomFromText('POINT(141 3)')),
  ('k', 'j', 'u', ST_GeomFromText('POINT(143 76)')),
  ('r', 'h', 'o', ST_GeomFromText('POINT(243 92)')),
  ('i', 'd', 'b', ST_GeomFromText('POINT(205 13)')),
  ('r', 'y', 'q', ST_GeomFromText('POINT(138 8)')),
  ('m', 'o', 'i', ST_GeomFromText('POINT(36 45)')),
  ('v', 'g', 'm', ST_GeomFromText('POINT(0 40)')),
  ('f', 'e', 'i', ST_GeomFromText('POINT(76 6)')),
  ('c', 'q', 'q', ST_GeomFromText('POINT(115 248)')),
  ('x', 'c', 'i', ST_GeomFromText('POINT(29 74)')),
  ('l', 's', 't', ST_GeomFromText('POINT(83 18)')),
  ('t', 't', 'a', ST_GeomFromText('POINT(26 168)')),
  ('u', 'n', 'x', ST_GeomFromText('POINT(200 110)')),
  ('j', 'b', 'd', ST_GeomFromText('POINT(216 136)')),
  ('s', 'p', 'w', ST_GeomFromText('POINT(38 156)')),
  ('f', 'b', 'v', ST_GeomFromText('POINT(29 186)')),
  ('v', 'e', 'r', ST_GeomFromText('POINT(149 40)')),
  ('v', 't', 'm', ST_GeomFromText('POINT(184 24)')),
  ('y', 'g', 'a', ST_GeomFromText('POINT(219 105)')),
  ('s', 'f', 'i', ST_GeomFromText('POINT(114 130)')),
  ('e', 'q', 'h', ST_GeomFromText('POINT(203 135)')),
  ('h', 'g', 'b', ST_GeomFromText('POINT(9 208)')),
  ('o', 'l', 'r', ST_GeomFromText('POINT(245 79)')),
  ('s', 's', 'v', ST_GeomFromText('POINT(238 198)')),
  ('w', 'w', 'z', ST_GeomFromText('POINT(209 232)')),
  ('v', 'd', 'n', ST_GeomFromText('POINT(30 193)')),
  ('q', 'w', 'k', ST_GeomFromText('POINT(133 18)')),
  ('o', 'h', 'o', ST_GeomFromText('POINT(42 140)')),
  ('f', 'f', 'h', ST_GeomFromText('POINT(145 1)')),
  ('u', 's', 'r', ST_GeomFromText('POINT(70 62)')),
  ('x', 'n', 'q', ST_GeomFromText('POINT(33 86)')),
  ('u', 'p', 'v', ST_GeomFromText('POINT(232 220)')),
  ('z', 'e', 'a', ST_GeomFromText('POINT(130 69)')),
  ('r', 'u', 'z', ST_GeomFromText('POINT(243 241)')),
  ('b', 'n', 't', ST_GeomFromText('POINT(120 12)')),
  ('u', 'f', 's', ST_GeomFromText('POINT(190 212)')),
  ('a', 'd', 'q', ST_GeomFromText('POINT(235 191)')),
  ('f', 'q', 'm', ST_GeomFromText('POINT(176 2)')),
  ('n', 'c', 's', ST_GeomFromText('POINT(218 163)')),
  ('e', 'm', 'h', ST_GeomFromText('POINT(163 108)')),
  ('c', 'f', 'l', ST_GeomFromText('POINT(220 115)')),
  ('c', 'v', 'q', ST_GeomFromText('POINT(66 45)')),
  ('w', 'v', 'x', ST_GeomFromText('POINT(251 220)')),
  ('f', 'w', 'z', ST_GeomFromText('POINT(146 149)')),
  ('h', 'n', 'h', ST_GeomFromText('POINT(148 128)')),
  ('y', 'k', 'v', ST_GeomFromText('POINT(28 110)')),
  ('c', 'x', 'q', ST_GeomFromText('POINT(13 13)')),
  ('e', 'd', 's', ST_GeomFromText('POINT(91 190)')),
  ('c', 'w', 'c', ST_GeomFromText('POINT(10 231)')),
  ('u', 'j', 'n', ST_GeomFromText('POINT(250 21)')),
  ('w', 'n', 'x', ST_GeomFromText('POINT(141 69)')),
  ('f', 'p', 'y', ST_GeomFromText('POINT(228 246)')),
  ('d', 'q', 'f', ST_GeomFromText('POINT(194 22)')),
  ('d', 'z', 'l', ST_GeomFromText('POINT(233 181)')),
  ('c', 'a', 'q', ST_GeomFromText('POINT(183 96)')),
  ('m', 'i', 'd', ST_GeomFromText('POINT(117 226)')),
  ('z', 'y', 'y', ST_GeomFromText('POINT(62 81)')),
  ('g', 'v', 'm', ST_GeomFromText('POINT(66 158)'));
--#
-- source: suite/innodb_gis/t/rollback.test:374
INSERT INTO t4 (c2, c1, c3, spatial_point) VALUES
  ('f', 'x', 'p', ST_GeomFromText('POINT(92 181)'));
--#
-- source: suite/innodb_gis/t/rollback.test:385
INSERT INTO t4 (c2, c1, c3, spatial_point) VALUES  ('n', 'x', 'p', ST_GeomFromText('POINT(0 1280)'));
--#
-- source: suite/innodb_gis/t/rollback.test:388
INSERT INTO t4 (c2, c1, c3, spatial_point) VALUES  ('n', 'x', 'p', ST_GeomFromText('POINT(45 1280)'));
--#
-- source: suite/innodb_gis/t/rollback.test:391
INSERT INTO t4  VALUES  (1280, 'n', 'x', 'p', ST_GeomFromText('POINT(44 253)'));
--#
-- source: suite/innodb_gis/t/rollback.test:394
DELETE FROM t4 WHERE id = 1280;
--#
-- source: suite/innodb_gis/t/rollback.test:404
INSERT INTO t4 (c2, c1, c3, spatial_point) VALUES
  ('m', 'u', 'p', ST_GeomFromText('POINT(1192 1181)'));
--#
-- source: suite/innodb_gis/t/rollback.test:441
create table t1(i int primary key,
a geometry not null SRID 0, b geometry not null SRID 0,
c int,
spatial index(a),
unique key (c),
spatial index(b))engine=innodb;
--#
-- source: suite/innodb_gis/t/rollback.test:448
insert into t1 values(0, point(0,0), point(0,0), 0);
--#
-- source: suite/innodb_gis/t/rollback.test:449
insert into t1 values(1, point(1,1), point(1,1), 1);
--#
-- source: suite/innodb_gis/t/rollback.test:450
insert into t1 values(2, point(2,2), point(2,2), 2);
--#
-- source: suite/innodb_gis/t/rollback.test:451
insert into t1 values(3, point(3,3), point(3,3), 3);
--#
-- source: suite/innodb_gis/t/rollback.test:452
insert into t1 values(4, point(4,4), point(4,4), 4);
--#
-- source: suite/innodb_gis/t/rollback.test:457
update t1 set a=point(5,5), b=point(5,5), c=5 where i < 3;
--#
-- source: suite/innodb_gis/t/rollback.test:463
set session debug="+d,row_mysql_crash_if_error";
--#
-- source: suite/innodb_gis/t/rollback.test:469
insert into t1 values(5, point(5,5), point(5,5), 5);
--#
-- source: suite/innodb_gis/t/rt_precise.test:15
CREATE TABLE t1 (
  fid INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  g GEOMETRY NOT NULL
) ENGINE=InnoDB;
--#
-- source: suite/innodb_gis/t/rt_precise.test:39
SELECT fid, ST_AsText(g) FROM t1 WHERE ST_Within(g, ST_GeomFromText('Polygon((140 140,160 140,160 160,140 160,140 140))')) ORDER BY fid;
--#
-- source: suite/innodb_gis/t/rt_precise.test:43
CREATE TABLE t1 (
  fid INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  g GEOMETRY NOT NULL SRID 0
) ENGINE=InnoDB;
--#
-- source: suite/innodb_gis/t/rt_precise.test:66
SELECT fid, ST_AsText(g) FROM t1 WHERE ST_Within(g,
  ST_GeomFromText('Polygon((40 40,60 40,60 60,40 40))')) ORDER BY fid;
--#
-- source: suite/innodb_gis/t/rtree.test:19
set @g1 = ST_GeomFromText('Polygon((0 0,0 3,3 3,3 0,0 0))');
--#
-- source: suite/innodb_gis/t/rtree.test:20
explain select ST_astext(t1.g) from t1 where MBRWithin(t1.g, @g1);
--#
-- source: suite/innodb_gis/t/rtree.test:22
select ST_astext(t1.g) from t1 where MBRWithin(t1.g, @g1);
--#
-- source: suite/innodb_gis/t/rtree.test:26
delete from t1 where MBRWithin(t1.g, @g1);
--#
-- source: suite/innodb_gis/t/rtree.test:30
select ST_astext(t1.g) from t1;
--#
-- source: suite/innodb_gis/t/rtree.test:33
set @g1 = ST_GeomFromText('Polygon((5 5,5 5,5 5,5 5,5 5))');
--#
-- source: suite/innodb_gis/t/rtree.test:34
update t1 set g = POINT(2,2) where MBRWithin(t1.g, @g1);
--#
-- source: suite/innodb_gis/t/rtree.test:48
create table t1 (name VARCHAR(100), square GEOMETRY not null SRID 0, spatial index (square))engine=innodb;
--#
-- source: suite/innodb_gis/t/rtree.test:70
SET @p = ST_GeomFromText('POLYGON (( 0 0, 0 2, 2 2, 2 0, 0 0))');
--#
-- source: suite/innodb_gis/t/rtree.test:72
SELECT name, ST_AsText(square) from t1 where MBRContains(@p, square);
--#
-- source: suite/innodb_gis/t/rtree.test:74
SELECT name, ST_AsText(square) from t1 where MBRDisjoint(@p, square);
--#
-- source: suite/innodb_gis/t/rtree.test:76
SELECT name, ST_AsText(square) from t1 where MBREquals(@p, square);
--#
-- source: suite/innodb_gis/t/rtree.test:78
SELECT name, ST_AsText(square) from t1 where MBRIntersects(@p, square);
--#
-- source: suite/innodb_gis/t/rtree.test:80
SELECT name, ST_AsText(square) from t1 where MBROverlaps(@p, square);
--#
-- source: suite/innodb_gis/t/rtree.test:82
SELECT name, ST_AsText(square) from t1 where MBRTouches(@p, square);
--#
-- source: suite/innodb_gis/t/rtree.test:84
SELECT name, ST_AsText(square) from t1 where MBRWithin(@p, square);
--#
-- source: suite/innodb_gis/t/rtree.test:112
create table t1 (i int not null, g geometry not null SRID 0)engine=innodb;
--#
-- source: suite/innodb_gis/t/rtree.test:116
insert into t1 values (2, POINT(1.5,1.5));
--#
-- source: suite/innodb_gis/t/rtree.test:117
insert into t1 values (3, POINT(3,3));
--#
-- source: suite/innodb_gis/t/rtree.test:118
insert into t1 values (4, POINT(3.1,3.1));
--#
-- source: suite/innodb_gis/t/rtree.test:119
insert into t1 values (5, POINT(5,5));
--#
-- source: suite/innodb_gis/t/rtree.test:121
alter table t1 add primary key(i), algorithm=inplace;
--#
-- source: suite/innodb_gis/t/rtree.test:124
create spatial index idx on t1(g) algorithm=inplace;
--#
-- source: suite/innodb_gis/t/rtree.test:126
create spatial index idx2 on t1(g);
--#
-- source: suite/innodb_gis/t/rtree.test:137
create table t1 (i int, i2 char(10), g geometry not null SRID 0, primary key (i, i2), spatial index (g))engine=innodb;
--#
-- source: suite/innodb_gis/t/rtree.test:140
insert into t1 values (1, "111", POINT(1,1));
--#
-- source: suite/innodb_gis/t/rtree.test:141
insert into t1 values (2, "222", POINT(1.5,1.5));
--#
-- source: suite/innodb_gis/t/rtree.test:142
insert into t1 values (3, "333", POINT(3,3));
--#
-- source: suite/innodb_gis/t/rtree.test:143
insert into t1 values (4, "444", POINT(3.1,3.1));
--#
-- source: suite/innodb_gis/t/rtree.test:144
insert into t1 values (5, "555", POINT(5,5));
--#
-- source: suite/innodb_gis/t/rtree.test:177
CREATE TABLE `t1` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `way` geometry NOT NULL SRID 0,
  PRIMARY KEY (`id`),
  SPATIAL KEY `way` (`way`)
) ENGINE=InnoDB;
--#
-- source: suite/innodb_gis/t/rtree.test:184
INSERT INTO t1 SET way = ST_GeomFromText('POINT(1 1)');
--#
-- source: suite/innodb_gis/t/rtree.test:185
INSERT INTO t1 SET way = ST_GeomFromText('POINT(1 2)');
--#
-- source: suite/innodb_gis/t/rtree.test:186
INSERT INTO t1 SET way = ST_GeomFromText('POINT(1 3)');
--#
-- source: suite/innodb_gis/t/rtree.test:187
INSERT INTO t1 SET way = ST_GeomFromText('POINT(1 4)');
--#
-- source: suite/innodb_gis/t/rtree.test:188
INSERT INTO t1 SET way = ST_GeomFromText('POINT(1 5)');
--#
-- source: suite/innodb_gis/t/rtree.test:189
INSERT INTO t1 SET way = ST_GeomFromText('POINT(2 1)');
--#
-- source: suite/innodb_gis/t/rtree.test:190
INSERT INTO t1 SET way = ST_GeomFromText('POINT(2 2)');
--#
-- source: suite/innodb_gis/t/rtree.test:191
INSERT INTO t1 SET way = ST_GeomFromText('POINT(2 3)');
--#
-- source: suite/innodb_gis/t/rtree.test:192
INSERT INTO t1 SET way = ST_GeomFromText('POINT(2 4)');
--#
-- source: suite/innodb_gis/t/rtree.test:193
INSERT INTO t1 SET way = ST_GeomFromText('POINT(2 5)');
--#
-- source: suite/innodb_gis/t/rtree.test:194
INSERT INTO t1 SET way = ST_GeomFromText('POINT(3 1)');
--#
-- source: suite/innodb_gis/t/rtree.test:195
INSERT INTO t1 SET way = ST_GeomFromText('POINT(3 2)');
--#
-- source: suite/innodb_gis/t/rtree.test:196
INSERT INTO t1 SET way = ST_GeomFromText('POINT(3 3)');
--#
-- source: suite/innodb_gis/t/rtree.test:197
INSERT INTO t1 SET way = ST_GeomFromText('POINT(3 4)');
--#
-- source: suite/innodb_gis/t/rtree.test:198
INSERT INTO t1 SET way = ST_GeomFromText('POINT(3 5)');
--#
-- source: suite/innodb_gis/t/rtree.test:199
INSERT INTO t1 SET way = ST_GeomFromText('POINT(4 1)');
--#
-- source: suite/innodb_gis/t/rtree.test:200
INSERT INTO t1 SET way = ST_GeomFromText('POINT(4 2)');
--#
-- source: suite/innodb_gis/t/rtree.test:201
INSERT INTO t1 SET way = ST_GeomFromText('POINT(4 3)');
--#
-- source: suite/innodb_gis/t/rtree.test:202
INSERT INTO t1 SET way = ST_GeomFromText('POINT(4 4)');
--#
-- source: suite/innodb_gis/t/rtree.test:203
INSERT INTO t1 SET way = ST_GeomFromText('POINT(4 5)');
--#
-- source: suite/innodb_gis/t/rtree.test:204
INSERT INTO t1 SET way = ST_GeomFromText('POINT(5 1)');
--#
-- source: suite/innodb_gis/t/rtree.test:205
INSERT INTO t1 SET way = ST_GeomFromText('POINT(5 2)');
--#
-- source: suite/innodb_gis/t/rtree.test:206
INSERT INTO t1 SET way = ST_GeomFromText('POINT(5 3)');
--#
-- source: suite/innodb_gis/t/rtree.test:207
INSERT INTO t1 SET way = ST_GeomFromText('POINT(5 4)');
--#
-- source: suite/innodb_gis/t/rtree.test:208
INSERT INTO t1 SET way = ST_GeomFromText('POINT(5 5)');
--#
-- source: suite/innodb_gis/t/rtree.test:210
SELECT COUNT(*)
  FROM t1
 WHERE ST_CONTAINS(ST_GeomFromText('POLYGON((2 2,4 2, 4 4, 2 4, 2 2))'),way);
--#
-- source: suite/innodb_gis/t/rtree.test:225
CREATE TABLE t1( i INT, g GEOMETRY NOT NULL SRID 0, SPATIAL INDEX (g)) ENGINE=InnoDB;
--#
-- source: suite/innodb_gis/t/rtree.test:228
INSERT INTO t1 VALUES(1, LINESTRING(POINT(1,1), POINT(4, 4)));
--#
-- source: suite/innodb_gis/t/rtree.test:229
INSERT INTO t1 VALUES(2, LINESTRING(POINT(2,2), POINT(5, 5)));
--#
-- source: suite/innodb_gis/t/rtree.test:232
UPDATE t1 SET g = LINESTRING(POINT(1,1), POINT(2,2), POINT(3,3), POINT(4,4))
 WHERE i = 1;
--#
-- source: suite/innodb_gis/t/rtree.test:234
UPDATE t1 SET g = LINESTRING(POINT(1,1), POINT(2,2), POINT(3,3), POINT(8,8))
 WHERE i = 2;
--#
-- source: suite/innodb_gis/t/rtree.test:240
DELETE FROM t1
 WHERE ST_CONTAINS(ST_GeomFromText('POLYGON((0 0,4 0, 4 4, 0 4, 0 0))'),g);
--#
-- source: suite/innodb_gis/t/rtree.test:246
CREATE TABLE address (
  address_id SMALLINT UNSIGNED NOT NULL AUTO_INCREMENT,
  address VARCHAR(50) NOT NULL,
  address2 VARCHAR(50) DEFAULT NULL,
  district VARCHAR(20) NOT NULL,
  city_id SMALLINT UNSIGNED NOT NULL,
  postal_code VARCHAR(10) DEFAULT NULL,
  phone VARCHAR(20) NOT NULL,
  location GEOMETRY NOT NULL SRID 0,
  last_update TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY  (address_id),
  SPATIAL KEY `idx_location` (location)
)ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
--#
-- source: suite/innodb_gis/t/rtree_compress.test:15
create table t1 (c1 int, c2 geometry not null SRID 0, spatial index (c2))engine=innodb ROW_FORMAT=COMPRESSED;
--#
-- source: suite/innodb_gis/t/rtree_compress.test:19
insert into t1 values(2, Point(2,2));
--#
-- source: suite/innodb_gis/t/rtree_compress.test:20
insert into t1 values(3, Point(3,3));
--#
-- source: suite/innodb_gis/t/rtree_compress.test:21
insert into t1 values(4, Point(4,4));
--#
-- source: suite/innodb_gis/t/rtree_compress.test:22
insert into t1 values(5, Point(5,5));
--#
-- source: suite/innodb_gis/t/rtree_compress.test:23
insert into t1 values(6, Point(6,6));
--#
-- source: suite/innodb_gis/t/rtree_compress.test:24
insert into t1 values(7, Point(7,7));
--#
-- source: suite/innodb_gis/t/rtree_compress.test:25
insert into t1 values(8, Point(8,8));
--#
-- source: suite/innodb_gis/t/rtree_compress.test:26
insert into t1 values(9, Point(9,9));
--#
-- source: suite/innodb_gis/t/rtree_compress.test:48
select count(*) from t1 where MBRWithin(t1.c2, @g1);
--#
-- source: suite/innodb_gis/t/rtree_compress.test:50
set @g1 = ST_GeomFromText('Polygon((10 10,10 800,800 800,800 10,10 10))');
--#
-- source: suite/innodb_gis/t/rtree_compress.test:53
SET DEBUG='+d,page_copy_rec_list_start_compress_fail';
--#
-- source: suite/innodb_gis/t/rtree_compress.test:55
SET DEBUG='-d,page_copy_rec_list_start_compress_fail';
--#
-- source: suite/innodb_gis/t/rtree_compress2.test:17
create procedure insert_t1(IN total int)
begin
	declare i int default 1;
	while (i <= total) DO
		insert into t1 values (i, Point(i, i));
		set i = i + 1;
	end while;
end|
delimiter ;|


CALL insert_t1(70000);
select count(*) from t1;


check table t1;

truncate table t1;




call mtr.add_suppression("page [0-9]+ in the doublewrite buffer is not within space bounds.*");


START TRANSACTION;
CALL insert_t1(5000);





COMMIT;

--source include/kill_and_restart_mysqld.inc


drop procedure insert_t1;
drop table t1;
--#
-- source: suite/innodb_gis/t/rtree_concurrent_srch.test:36
SET SESSION debug="+d,rtr_pcur_move_to_next_return";
--#
-- source: suite/innodb_gis/t/rtree_concurrent_srch.test:38
set session transaction isolation level serializable;
--#
-- source: suite/innodb_gis/t/rtree_concurrent_srch.test:41
SET DEBUG_SYNC = 'row_search_for_mysql_before_return SIGNAL started WAIT_FOR go_ahead';
--#
-- source: suite/innodb_gis/t/rtree_concurrent_srch.test:49
SET DEBUG_SYNC = 'now WAIT_FOR started';
--#
-- source: suite/innodb_gis/t/rtree_concurrent_srch.test:72
INSERT INTO t1  VALUES (1, ST_GeomFromText('LineString(2 2, 150 150)'));
--#
-- source: suite/innodb_gis/t/rtree_concurrent_srch.test:73
INSERT INTO t1  VALUES (1, ST_GeomFromText('LineString(3 3, 160 160)'));
--#
-- source: suite/innodb_gis/t/rtree_concurrent_srch.test:74
INSERT INTO t1  VALUES (1, ST_GeomFromText('LineString(4 4, 170 170)'));
--#
-- source: suite/innodb_gis/t/rtree_concurrent_srch.test:75
INSERT INTO t1  VALUES (1, ST_GeomFromText('LineString(5 5, 180 180)'));
--#
-- source: suite/innodb_gis/t/rtree_concurrent_srch.test:76
INSERT INTO t1  VALUES (1, ST_GeomFromText('LineString(6 6, 190 190)'));
--#
-- source: suite/innodb_gis/t/rtree_concurrent_srch.test:77
INSERT INTO t1  VALUES (1, ST_GeomFromText('LineString(7 7, 200 200)'));
--#
-- source: suite/innodb_gis/t/rtree_concurrent_srch.test:78
INSERT INTO t1  VALUES (1, ST_GeomFromText('LineString(8 8, 210 210)'));
--#
-- source: suite/innodb_gis/t/rtree_concurrent_srch.test:88
select @@transaction_isolation;
--#
-- source: suite/innodb_gis/t/rtree_concurrent_srch.test:90
set @g1 = ST_GeomFromText('Polygon((100 100, 100 110, 110 110, 110 100, 100 100))');
--#
-- source: suite/innodb_gis/t/rtree_concurrent_srch.test:91
select count(*) from t1 where MBRwithin(t1.c2, @g1);
--#
-- source: suite/innodb_gis/t/rtree_concurrent_srch.test:97
set session innodb_lock_wait_timeout = 1;
--#
-- source: suite/innodb_gis/t/rtree_concurrent_srch.test:115
insert into t1 values (105, Point(105, 105));
--#
-- source: suite/innodb_gis/t/rtree_concurrent_srch.test:187
select count(*) from t1 where MBRIntersects(t1.c2, @g1);
--#
-- source: suite/innodb_gis/t/rtree_concurrent_srch.test:195
INSERT INTO t1  VALUES (1, ST_GeomFromText('LineString(8 105, 200 105)'));
--#
-- source: suite/innodb_gis/t/rtree_concurrent_srch.test:215
set @g1 = ST_GeomFromText('Polygon((3 3, 3 5, 5 5, 5 3, 3 3))');
--#
-- source: suite/innodb_gis/t/rtree_concurrent_srch.test:217
delete from t1 where MBRWithin(t1.c2, @g1);
--#
-- source: suite/innodb_gis/t/rtree_concurrent_srch.test:244
select count(*) from t1 where MBRWithin(t1.c2, @g1) for update;
--#
-- source: suite/innodb_gis/t/rtree_concurrent_srch.test:411
create procedure insert_t1(IN total int)
begin
        declare i int default 1;
        while (i <= total) DO
                insert into t1 values (i, Point(i, i));
                set i = i + 1;
        end while;
end|
delimiter ;|

start transaction;

CALL insert_t1(100);

connection a;
set @g1 = ST_GeomFromText('Polygon((0 0,0 1000,1000 1000,1000 0,0 0))');
SET DEBUG_SYNC= 'rtr_pcur_move_to_next_return SIGNAL siga WAIT_FOR sigb';
--send select count(*) from t1 where MBRWithin(t1.c2, @g1);

connection default;
SET DEBUG_SYNC= 'now WAIT_FOR siga';
rollback;

SET DEBUG_SYNC= 'now SIGNAL sigb';

connection a;
--reap;

connection default;
drop procedure insert_t1;
DROP TABLE t1;

connection a;
SET SESSION debug="-d,rtr_pcur_move_to_next_return";
disconnect a;
--source include/wait_until_disconnected.inc

connection b;
disconnect b;
--source include/wait_until_disconnected.inc

connection default;
SET DEBUG_SYNC = 'RESET';
--#
-- source: suite/innodb_gis/t/rtree_concurrent_srch_2.test:5
CREATE TABLE g (
  id INT PRIMARY KEY,
  p GEOMETRY NOT NULL SRID 0,
  SPATIAL KEY p_idx(p)
) ENGINE=InnoDB;
--#
-- source: suite/innodb_gis/t/rtree_concurrent_srch_2.test:12
create procedure populate_g(IN `rows` INT)
begin
        declare i int default 1;
        while (i <= `rows`) DO
                insert into test.g (id, p) values (i, POINT(i, i));
                set i = i + 1;
        end while;
end|
delimiter ;|

call populate_g(650);

start transaction;
select id from g WHERE MBRContains(ST_GeomFromText('Polygon((100 0,100 5,105
5,105 0,100 0))'),p) for update;

connect (a,localhost,root,,);
connection a;
set innodb_lock_wait_timeout = 1;
set transaction isolation level serializable;

--error ER_LOCK_WAIT_TIMEOUT
insert into g values(1103, POINT(100, 1));

connect (b,localhost,root,,);
connection b;
start transaction;
select id from g WHERE MBRContains(ST_GeomFromText('Polygon((100 0,100 5,105
5,105 0,100 0))'),p) for update;

connection default;
commit;

connection a;
set innodb_lock_wait_timeout = 1;
set transaction isolation level serializable;

--error ER_LOCK_WAIT_TIMEOUT
insert into g values(1103, POINT(100, 1));
disconnect a;
--source include/wait_until_disconnected.inc

connection b;
commit;
disconnect b;
--source include/wait_until_disconnected.inc

connection default;
DROP TABLE g;
DROP PROCEDURE populate_g;
set innodb_lock_wait_timeout = default;
--#
-- source: suite/innodb_gis/t/rtree_create_inplace.test:7
CREATE TABLE t1 (c1 INT, c2 GEOMETRY NOT NULL SRID 0, c3 GEOMETRY NOT NULL SRID 0) ENGINE=INNODB;
--#
-- source: suite/innodb_gis/t/rtree_create_inplace.test:10
INSERT INTO t1 VALUES(1, Point(1,1), ST_GeomFromText('POLYGON (( 0 -1, 0  1, 2  1, 2 -1, 0 -1))'));
--#
-- source: suite/innodb_gis/t/rtree_create_inplace.test:11
INSERT INTO t1 VALUES(2, Point(2,2), ST_GeomFromText('POLYGON (( 0 -3, 0 -1, 2 -1, 2 -3, 0 -3))'));
--#
-- source: suite/innodb_gis/t/rtree_create_inplace.test:12
INSERT INTO t1 VALUES(3, Point(3,3), ST_GeomFromText('POLYGON (( 1 0, 1 2, 3 2, 3 0, 1 0))'));
--#
-- source: suite/innodb_gis/t/rtree_create_inplace.test:13
INSERT INTO t1 VALUES(4, Point(4,4), ST_GeomFromText('POLYGON (( -3 0, -3 2, -1 2, -1 0, -3 0))'));
--#
-- source: suite/innodb_gis/t/rtree_create_inplace.test:14
INSERT INTO t1 VALUES(5, Point(5,5), ST_GeomFromText('POLYGON (( 0 0, 0 1, 1 1, 1 0, 0 0))'));
--#
-- source: suite/innodb_gis/t/rtree_create_inplace.test:15
INSERT INTO t1 VALUES(6, Point(6,6), ST_GeomFromText('POLYGON (( 2 0, 2 2, 4 2, 4 0, 2 0))'));
--#
-- source: suite/innodb_gis/t/rtree_create_inplace.test:16
INSERT INTO t1 VALUES(7, Point(7,7), ST_GeomFromText('POLYGON (( 0 3, 0 5, 2 5, 2 3, 0 3))'));
--#
-- source: suite/innodb_gis/t/rtree_create_inplace.test:17
INSERT INTO t1 VALUES(8, Point(8,8), ST_GeomFromText('POLYGON (( 0 1, 0 3, 2 3, 2 1, 0 1))'));
--#
-- source: suite/innodb_gis/t/rtree_create_inplace.test:18
INSERT INTO t1 VALUES(9, Point(9,9), ST_GeomFromText('POLYGON (( 0 0, 0 3, 3 3, 3 0, 0 0))'));
--#
-- source: suite/innodb_gis/t/rtree_create_inplace.test:32
CREATE SPATIAL INDEX idx ON t1(c2);
--#
-- source: suite/innodb_gis/t/rtree_create_inplace.test:36
SET @g1 = ST_GeomFromText('Polygon((0 0,0 100,100 100,100 0,0 0))');
--#
-- source: suite/innodb_gis/t/rtree_create_inplace.test:37
SELECT COUNT(*) FROM t1 WHERE MBRWithin(t1.c2, @g1);
--#
-- source: suite/innodb_gis/t/rtree_create_inplace.test:39
SET @g1 = ST_GeomFromText('Polygon((10 10,10 800,800 800,800 10,10 10))');
--#
-- source: suite/innodb_gis/t/rtree_create_inplace.test:42
ALTER TABLE t1 DROP INDEX idx, ADD SPATIAL INDEX idx3(c2);
--#
-- source: suite/innodb_gis/t/rtree_create_inplace.test:45
ALTER TABLE t1  DROP INDEX idx3, ADD SPATIAL INDEX idx4(c2), ADD SPATIAL INDEX idx5(c3);
--#
-- source: suite/innodb_gis/t/rtree_debug.test:13
create procedure insert_t1(IN total int)
begin
	declare i int default 1;
	while (i <= total) DO
		insert into t1 values
		(i, Point(i, i)),
		(i + 1, Point(i + 1, i + 1)),
		(i + 2, Point(i + 2, i + 2)),
		(i + 3, Point(i + 3, i + 3)),
		(i + 4, Point(i + 4, i + 4)),
		(i + 5, Point(i + 5, i + 5)),
		(i + 6, Point(i + 6, i + 6)),
		(i + 7, Point(i + 7, i + 7)),
		(i + 8, Point(i + 8, i + 8)),
		(i + 9, Point(i + 9, i + 9));
		set i = i + 10;
	end while;
end|
delimiter ;|


CALL insert_t1(5000);
select count(*) from t1;


check table t1;


truncate table t1;
CALL insert_t1(10000);
select count(*) from t1;

drop index c2 on t1;

create spatial index idx on t1(c2);

show create table t1;

SET DEBUG='+d,ddl_ins_spatial_fail';
--error ER_GET_ERRNO
create spatial index idx2 on t1(c2);
SET DEBUG='-d,ddl_ins_spatial_fail';
show create table t1;


check table t1;


truncate table t1;
CALL insert_t1(100000);
select count(*) from t1;


check table t1;

truncate table t1;


drop procedure insert_t1;
drop table t1;
--#
-- source: suite/innodb_gis/t/rtree_drop_index.test:8
CREATE TABLE t1 (
  p     INT NOT NULL AUTO_INCREMENT,
  g     LINESTRING NOT NULL,
  PRIMARY KEY(p)
) ENGINE=InnoDB ROW_FORMAT=dynamic;
--#
-- source: suite/innodb_gis/t/rtree_drop_index.test:15
ALTER TABLE t1 ADD INDEX`si`(g(500));
--#
-- source: suite/innodb_gis/t/rtree_drop_index.test:18
UPDATE t1 SET g = ST_linefromtext('linestring(-5 -576,0 -576,0 -571,0 -571,5 -568,6 -564,6 -565,6 -563)') WHERE p = 2;
--#
-- source: suite/innodb_gis/t/rtree_estimate.test:7
CREATE TABLE t1 (
  g GEOMETRY NOT NULL SRID 0
) ENGINE=InnoDB;
--#
-- source: suite/innodb_gis/t/rtree_estimate.test:11
ALTER TABLE t1 ADD SPATIAL(g);
--#
-- source: suite/innodb_gis/t/rtree_estimate.test:13
SET @g1 = ST_GeomFromText('POINT(10 10)');
--#
-- source: suite/innodb_gis/t/rtree_estimate.test:14
SET @g2 = ST_GeomFromText('POLYGON((5 5, 20 5, 20 21, 5 21, 5 5))');
--#
-- source: suite/innodb_gis/t/rtree_estimate.test:15
SET @g3 = ST_GeomFromText('POLYGON((1.79769e+308 1.79769e+308, 20 5, -1.79769e+308 -1.79769e+308, 1.79769e+308 1.79769e+308))');
--#
-- source: suite/innodb_gis/t/rtree_estimate.test:18
EXPLAIN SELECT ST_AsText(g) FROM t1 WHERE MBRContains(g, @g1);
--#
-- source: suite/innodb_gis/t/rtree_estimate.test:19
SELECT ST_AsText(g) FROM t1 WHERE MBRWithin(g, @g1);
--#
-- source: suite/innodb_gis/t/rtree_estimate.test:22
INSERT INTO t1 VALUES(@g1);
--#
-- source: suite/innodb_gis/t/rtree_estimate.test:23
INSERT INTO t1 VALUES(@g2);
--#
-- source: suite/innodb_gis/t/rtree_estimate.test:24
INSERT INTO t1 VALUES(@g3);
--#
-- source: suite/innodb_gis/t/rtree_estimate.test:26
SELECT ST_AsText(g) FROM t1;
--#
-- source: suite/innodb_gis/t/rtree_estimate.test:34
EXPLAIN SELECT ST_AsText(g) FROM t1 WHERE MBRDisjoint(g, @g1);
--#
-- source: suite/innodb_gis/t/rtree_estimate.test:37
EXPLAIN SELECT ST_AsText(g) FROM t1 WHERE MBREquals(g, @g1);
--#
-- source: suite/innodb_gis/t/rtree_estimate.test:40
EXPLAIN SELECT ST_AsText(g) FROM t1 WHERE MBRIntersects(g, @g1);
--#
-- source: suite/innodb_gis/t/rtree_estimate.test:43
EXPLAIN SELECT ST_AsText(g) FROM t1 WHERE MBRWithin(g, @g1);
--#
-- source: suite/innodb_gis/t/rtree_estimate.test:47
EXPLAIN SELECT ST_AsText(g) FROM t1 WHERE MBRContains(g, @g2);
--#
-- source: suite/innodb_gis/t/rtree_estimate.test:48
SELECT ST_AsText(g) FROM t1 WHERE MBRWithin(g, @g2);
--#
-- source: suite/innodb_gis/t/rtree_estimate.test:50
EXPLAIN SELECT ST_AsText(g) FROM t1 WHERE MBRDisjoint(g, @g2);
--#
-- source: suite/innodb_gis/t/rtree_estimate.test:53
EXPLAIN SELECT ST_AsText(g) FROM t1 WHERE MBREquals(g, @g2);
--#
-- source: suite/innodb_gis/t/rtree_estimate.test:56
EXPLAIN SELECT ST_AsText(g) FROM t1 WHERE MBRIntersects(g, @g2);
--#
-- source: suite/innodb_gis/t/rtree_estimate.test:59
EXPLAIN SELECT ST_AsText(g) FROM t1 WHERE MBRWithin(g, @g2);
--#
-- source: suite/innodb_gis/t/rtree_estimate.test:63
EXPLAIN SELECT ST_AsText(g) FROM t1 WHERE MBRContains(g, @g3);
--#
-- source: suite/innodb_gis/t/rtree_estimate.test:64
SELECT ST_AsText(g) FROM t1 WHERE MBRWithin(g, @g3);
--#
-- source: suite/innodb_gis/t/rtree_estimate.test:66
EXPLAIN SELECT ST_AsText(g) FROM t1 WHERE MBRDisjoint(g, @g3);
--#
-- source: suite/innodb_gis/t/rtree_estimate.test:69
EXPLAIN SELECT ST_AsText(g) FROM t1 WHERE MBREquals(g, @g3);
--#
-- source: suite/innodb_gis/t/rtree_estimate.test:72
EXPLAIN SELECT ST_AsText(g) FROM t1 WHERE MBRIntersects(g, @g3);
--#
-- source: suite/innodb_gis/t/rtree_estimate.test:75
EXPLAIN SELECT ST_AsText(g) FROM t1 WHERE MBRWithin(g, @g3);
--#
-- source: suite/innodb_gis/t/rtree_old.test:11
CREATE TABLE t1 (
  fid INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  g GEOMETRY NOT NULL SRID 0,
  SPATIAL KEY(g)
) ENGINE=InnoDB;
--#
-- source: suite/innodb_gis/t/rtree_old.test:29
SELECT fid, ST_AsText(g) FROM t1 WHERE MBRWithin(g, ST_GeomFromText('Polygon((140 140,160 140,160 160,140 160,140 140))')) ORDER BY fid;
--#
-- source: suite/innodb_gis/t/rtree_old.test:33
CREATE TABLE t2 (
  fid INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  g GEOMETRY NOT NULL SRID 0
) ENGINE=InnoDB;
--#
-- source: suite/innodb_gis/t/rtree_old.test:53
SELECT fid, ST_AsText(g) FROM t2 WHERE MBRWithin(g,
  ST_GeomFromText('Polygon((40 40,60 40,60 60,40 60,40 40))')) ORDER BY fid;
--#
-- source: suite/innodb_gis/t/rtree_old.test:107
CREATE TABLE t1 (
  line LINESTRING NOT NULL SRID 0,
  kind ENUM('po', 'pp', 'rr', 'dr', 'rd', 'ts', 'cl') NOT NULL DEFAULT 'po',
  name VARCHAR(32),

  SPATIAL KEY (line)


) engine=InnoDB;
--#
-- source: suite/innodb_gis/t/rtree_old.test:162
CREATE TABLE t1 (`geometry` geometry NOT NULL SRID 0,SPATIAL KEY `gndx` (`geometry`)) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: suite/innodb_gis/t/rtree_old.test:179
INSERT INTO t1 (geometry) VALUES
(ST_PolygonFromText('POLYGON((2 2, 2 8, 10 8, 10 2, 2 2))'));
--#
-- source: suite/innodb_gis/t/rtree_old.test:182
INSERT INTO t1 (geometry) VALUES
(ST_PolygonFromText('POLYGON((2 12, 15 12, 15 18, 2 18, 2 12))'));
--#
-- source: suite/innodb_gis/t/rtree_old.test:185
INSERT INTO t1 (geometry) VALUES
(ST_PolygonFromText('POLYGON((3 5, 3 18, 10 18, 10 5, 3 5))'));
--#
-- source: suite/innodb_gis/t/rtree_old.test:188
INSERT INTO t1 (geometry) VALUES
(ST_PolygonFromText('POLYGON((4 6, 4 8, 10 8, 10 4, 4 6))'));
--#
-- source: suite/innodb_gis/t/rtree_old.test:191
set @g1 = ST_GeomFromText('Polygon((0 0,0 1000,1000 1000,1000 0,0 0))');
--#
-- source: suite/innodb_gis/t/rtree_old.test:193
select count(*) from t1 where MBRWithin(t1.geometry, @g1);
--#
-- source: suite/innodb_gis/t/rtree_old.test:206
set @g2 = ST_GeomFromText('POINT(2 2)');
--#
-- source: suite/innodb_gis/t/rtree_old.test:208
select count(*) from t1 where MBRcontains(t1.geometry, @g2);
--#
-- source: suite/innodb_gis/t/rtree_old.test:210
select count(*) from t1 where MBRintersects(t1.geometry, @g2);
--#
-- source: suite/innodb_gis/t/rtree_old.test:212
set @g3 = ST_GeomFromText('LINESTRING(2 2, 2 12)');
--#
-- source: suite/innodb_gis/t/rtree_old.test:214
select count(*) from t1 where MBRintersects(t1.geometry, @g3);
--#
-- source: suite/innodb_gis/t/rtree_old.test:221
CREATE TABLE t1 (
  c1 geometry NOT NULL SRID 0,
  SPATIAL KEY i1 (c1)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: suite/innodb_gis/t/rtree_old.test:277
CREATE TABLE t1 (id bigint(12) unsigned NOT NULL auto_increment,
  c2 varchar(15) COLLATE utf8mb3_bin default NULL,
  c1 varchar(15) COLLATE utf8mb3_bin default NULL,
  c3 varchar(10) COLLATE utf8mb3_bin default NULL,
  spatial_point point NOT NULL SRID 0,
  PRIMARY KEY(id),
  SPATIAL KEY (spatial_point)
  )ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE utf8mb3_bin;
--#
-- source: suite/innodb_gis/t/rtree_old.test:979
CREATE TABLE t1(a LINESTRING NOT NULL SRID 0, b GEOMETRY NOT NULL SRID 0,
  SPATIAL KEY(a), SPATIAL KEY(b)) ENGINE=InnoDB;
--#
-- source: suite/innodb_gis/t/rtree_old.test:990
CREATE TABLE t1(a INT NOT NULL, b GEOMETRY NOT NULL SRID 0,
  KEY(a), SPATIAL KEY(b)) ENGINE=InnoDB;
--#
-- source: suite/innodb_gis/t/rtree_purge.test:14
create table t (
  a point not null,b point not null SRID 0,c point,
  d point not null SRID 0,e point,f point,
  spatial key (d),spatial key (b)
) engine=innodb;
--#
-- source: suite/innodb_gis/t/rtree_purge.test:21
create procedure p(i int)
begin
  declare n int default 0;
  declare continue handler for sqlexception begin end;
  delete from t;
  repeat
    set @p=point(1,1);
    insert into t values(@p,@p,@p,@p,@p,@p);
    insert into t values(@p,@p,@p,@p,@p,@p);
    insert into t select @p,@p,@p,@p,@p,@p
    from t a,t b,t c,t d,t e,t f,t g,t h,t i,t j;
    delete from t;
    set n:=n+1;
  until n >= i end repeat;
end|
delimiter ;|

call p(200);

--source include/wait_innodb_all_purged.inc


drop procedure p;
drop table t;
--#
-- source: suite/innodb_gis/t/rtree_recovery.test:14
create procedure insert_t1(IN total int)
begin
	declare i int default 1;
	while (i <= total) DO
		insert into t1 values (i, Point(i, i));
		set i = i + 1;
	end while;
end|
delimiter ;|


delimiter;
--#
-- source: suite/innodb_gis/t/rtree_recovery.test:26
create procedure update_t1(IN total int)
begin
        declare i int default 1;
        while (i <= total) DO
                update t1 set c2 = Point(i + 10000, i + 10000) where c2 = Point(i, i);
                set i = i + 1;
        end while;
end|
delimiter ;|






CALL insert_t1(367);
COMMIT;

--source include/kill_and_restart_mysqld.inc


check table t1;


drop table t1;


create table t1 (c1 int, c2 point not null SRID 0, spatial index (c2))engine=innodb;


CALL insert_t1(367);
CALL update_t1(367);

SET @poly1 = ST_GeomFromText('POLYGON((10000 10000, 10000 10350, 10350 10350, 10350 10000, 10000 10000))');
delete from t1 where ST_Contains(@poly1, c2);
COMMIT;

--source include/kill_and_restart_mysqld.inc


check table t1;

select count(*) from t1;
select c1, ST_astext(c2) from t1;


drop procedure insert_t1;
drop procedure update_t1;
drop table t1;
--#
-- source: suite/innodb_gis/t/rtree_rollback2.test:13
create procedure insert_t1(IN total int)
begin
	declare i int default 1;
	while (i <= total) DO
		insert into t1 values (i, Point(i, i));
		set i = i + 1;
	end while;
end|
delimiter ;|

start transaction;
CALL insert_t1(70000);
rollback;
check table t1;


drop procedure insert_t1;
drop table t1;
--#
-- source: suite/innodb_gis/t/rtree_search.test:11
create procedure insert_t1(IN total int)
begin
	declare i int default 1;
	while (i <= total) DO
		insert into t1 values (i, Point(i, i));
		set i = i + 1;
	end while;
end|
delimiter ;|


CALL insert_t1(1000);
select count(*) from t1;

set @g1 = ST_GeomFromText('Polygon((0 0,0 1000,1000 1000,1000 0,0 0))');

select count(*) from t1 where MBRWithin(t1.c2, @g1);

set @g1 = ST_GeomFromText('Polygon((0 0,0 100,100 100,100 0,0 0))');
select count(*) from t1 where MBRWithin(t1.c2, @g1);

set @g1 = ST_GeomFromText('Polygon((10 10,10 800,800 800,800 10,10 10))');
select count(*) from t1 where MBRWithin(t1.c2, @g1);

set @g1 = ST_GeomFromText('Polygon((100 100,100 800,800 800,800 100,100 100))');
select count(*) from t1 where MBRWithin(t1.c2, @g1);






set @g1 =  ST_GeomFromText('Point(1 1)');
select count(*) from t1 where MBRequals(t1.c2, @g1);


set @g1 = ST_GeomFromText('Polygon((0 0,0 100,100 100,100 0,0 0))');
select count(*) from t1 where MBRdisjoint(t1.c2, @g1);


DROP PROCEDURE insert_t1;

truncate t1;

let $1=150;
let $2=150;
while ($1)
{
  eval INSERT INTO t1  VALUES ($1, ST_GeomFromText('LineString($1 $1, $2 $2)'));
  dec $1;
  inc $2;
}

select count(*) from t1;

set @g1 = ST_GeomFromText('Polygon((0 0,0 1000,1000 1000,1000 0,0 0))');
select count(*) from t1 where MBRwithin(t1.c2, @g1);
truncate t1;

INSERT INTO t1  VALUES (1, ST_GeomFromText('LineString(2 2, 150 150)'));
INSERT INTO t1  VALUES (1, ST_GeomFromText('LineString(3 3, 160 160)'));
INSERT INTO t1  VALUES (1, ST_GeomFromText('LineString(4 4, 170 170)'));
INSERT INTO t1  VALUES (1, ST_GeomFromText('LineString(5 5, 180 180)'));
INSERT INTO t1  VALUES (1, ST_GeomFromText('LineString(6 6, 190 190)'));
INSERT INTO t1  VALUES (1, ST_GeomFromText('LineString(7 7, 200 200)'));
INSERT INTO t1  VALUES (1, ST_GeomFromText('LineString(8 8, 210 210)'));

insert into t1 select * from t1;
insert into t1 select * from t1;
insert into t1 select * from t1;
insert into t1 select * from t1;
insert into t1 select * from t1;
insert into t1 select * from t1;
insert into t1 select * from t1;
insert into t1 select * from t1;
insert into t1 select * from t1;
insert into t1 select * from t1;
insert into t1 select * from t1;



set @g1 = ST_GeomFromText('Polygon((0 0,0 2, 2 2, 2 0, 0 0))');
select count(*) from t1 where MBRtouches(t1.c2, @g1);

set @g1 = ST_GeomFromText('Polygon((0 0,0 200,200 200,200 0,0 0))');
select count(*) from t1 where MBRWithin(t1.c2, @g1);


set @g1 = ST_GeomFromText('LineString(2 2, 150 150)');
select count(*) from t1 where MBRequals(t1.c2, @g1);


set @g1 = ST_GeomFromText('Polygon((0 0,0 200,200 200,200 0,0 0))');
create table t3 (a int) engine = innodb;

delimiter;
--#
-- source: suite/innodb_gis/t/rtree_search.test:108
CREATE PROCEDURE curdemo()
BEGIN
  DECLARE done INT DEFAULT FALSE;
  DECLARE a INT;

  DECLARE cur1 CURSOR FOR SELECT c1 from t1 where  MBRWithin(t1.c2, @g1);
  DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

  OPEN cur1;
  read_loop: LOOP
    FETCH cur1 INTO a;
   IF done THEN
      LEAVE read_loop;
   END IF;
  INSERT INTO test.t3 VALUES (a);
END LOOP;

CLOSE cur1;
END|

delimiter ;|

call curdemo();

select count(*) from t3;

drop procedure curdemo;
drop table t3;
drop table t1;
--#
-- source: suite/innodb_gis/t/rtree_split.test:32
SET SESSION debug="+d, rtr_page_need_second_split";
--#
-- source: suite/innodb_gis/t/rtree_split.test:34
SET SESSION debug="-d, rtr_page_need_second_split";
--#
-- source: suite/innodb_gis/t/rtree_split.test:77
drop index c2 on t1;
--#
-- source: suite/innodb_gis/t/rtree_split.test:80
create spatial index idx2 on t1(c2);
--#
-- source: suite/innodb_gis/t/rtree_split.test:93
set @g1 = ST_GeomFromText('Polygon((2 2,2 800,800 800,800 2,2 2))');
--#
-- source: suite/innodb_gis/t/rtree_split.test:138
SET SESSION debug="+d, rtr_page_need_first_split";
--#
-- source: suite/innodb_gis/t/rtree_split.test:140
SET SESSION debug="-d, rtr_page_need_first_split";
--#
-- source: suite/innodb_gis/t/rtree_split_geographic.test:10
create table t1 (c1 int, c2 geometry srid 4326 not null, spatial index (c2))engine=innodb;
--#
-- source: suite/innodb_gis/t/rtree_split_geographic.test:13
insert into t1 values(1, ST_SRID(Point(1,1), 4326));
--#
-- source: suite/innodb_gis/t/rtree_split_geographic.test:14
insert into t1 values(2, ST_SRID(Point(2,2), 4326));
--#
-- source: suite/innodb_gis/t/rtree_split_geographic.test:15
insert into t1 values(3, ST_SRID(Point(3,3), 4326));
--#
-- source: suite/innodb_gis/t/rtree_split_geographic.test:16
insert into t1 values(4, ST_SRID(Point(4,4), 4326));
--#
-- source: suite/innodb_gis/t/rtree_split_geographic.test:17
insert into t1 values(5, ST_SRID(Point(5,5), 4326));
--#
-- source: suite/innodb_gis/t/rtree_split_geographic.test:18
insert into t1 values(6, ST_SRID(Point(6,6), 4326));
--#
-- source: suite/innodb_gis/t/rtree_split_geographic.test:19
insert into t1 values(7, ST_SRID(Point(7,7), 4326));
--#
-- source: suite/innodb_gis/t/rtree_split_geographic.test:20
insert into t1 values(8, ST_SRID(Point(8,8), 4326));
--#
-- source: suite/innodb_gis/t/rtree_split_geographic.test:21
insert into t1 values(9, ST_SRID(Point(9,9), 4326));
--#
-- source: suite/innodb_gis/t/rtree_split_geographic.test:70
set @g1 = ST_GeomFromText('Polygon((-90 -180,-90 180,90 180,90 -180,-90 -180))', 4326);
--#
-- source: suite/innodb_gis/t/rtree_split_geographic.test:73
set @g1 = ST_GeomFromText('Polygon((10 10,10 180,90 180,90 10,10 10))', 4326);
--#
-- source: suite/innodb_gis/t/rtree_split_geographic.test:92
set @g1 = ST_GeomFromText('Polygon((2 2,2 180,90 180,90 2,2 2))', 4326);
--#
-- source: suite/innodb_gis/t/types.test:15
CREATE TABLE t_wl6455 ( i INT, g GEOMETRY NOT NULL) ENGINE=InnoDB;
--#
-- source: suite/innodb_gis/t/types.test:16
SHOW CREATE TABLE t_wl6455;
--#
-- source: suite/innodb_gis/t/types.test:19
INSERT INTO t_wl6455 VALUES(1, POINT(1,1));
--#
-- source: suite/innodb_gis/t/types.test:21
INSERT INTO t_wl6455 VALUES(2, POINT(2,2));
--#
-- source: suite/innodb_gis/t/types.test:24
SET @mp = 'MULTIPOINT(0 0, 20 20, 60 60)';
--#
-- source: suite/innodb_gis/t/types.test:25
INSERT INTO t_wl6455 VALUES(3, ST_GeomFromText(@mp));
--#
-- source: suite/innodb_gis/t/types.test:28
INSERT INTO t_wl6455 VALUES(4, LINESTRING(POINT(1,1), POINT(4, 4)));
--#
-- source: suite/innodb_gis/t/types.test:30
INSERT INTO t_wl6455 VALUES(5, LINESTRING(POINT(2,2), POINT(5, 5)));
--#
-- source: suite/innodb_gis/t/types.test:33
SET @mls = 'MultiLineString((1 1,2 2,3 3),(4 4,5 5))';
--#
-- source: suite/innodb_gis/t/types.test:34
INSERT INTO t_wl6455 VALUES(6, ST_GeomFromText(@mls));
--#
-- source: suite/innodb_gis/t/types.test:37
SET @poly = 'Polygon((0 0,0 3,3 0,0 0),(1 1,1 2,2 1,1 1))';
--#
-- source: suite/innodb_gis/t/types.test:38
INSERT INTO t_wl6455 VALUES(7, ST_GeomFromText(@poly));
--#
-- source: suite/innodb_gis/t/types.test:41
SET @mpoly = 'MultiPolygon(((0 0,0 3,3 3,3 0,0 0),(1 1,1 2,2 2,2 1,1 1)))';
--#
-- source: suite/innodb_gis/t/types.test:42
INSERT INTO t_wl6455 VALUES(8, ST_GeomFromText(@mpoly));
--#
-- source: suite/innodb_gis/t/types.test:45
SET @gc = 'GeometryCollection(Point(1 1),LineString(2 2, 3 3))';
--#
-- source: suite/innodb_gis/t/types.test:46
INSERT INTO t_wl6455 VALUES(9, ST_GeomFromText(@gc));
--#
-- source: suite/innodb_gis/t/types.test:49
SELECT ST_AsText(g) FROM t_wl6455;
--#
-- source: suite/innodb_gis/t/types.test:53
CREATE INDEX i_p ON t_wl6455 (g(10));
--#
-- source: suite/innodb_gis/t/types.test:57
EXPLAIN SELECT ST_AsText(g) FROM t_wl6455 WHERE g = POINT(2,2);
--#
-- source: suite/innodb_gis/t/types.test:58
SELECT ST_AsText(g) FROM t_wl6455 WHERE g = POINT(2,2);
--#
-- source: suite/innodb_gis/t/types.test:62
INSERT INTO t_wl6455 VALUES(10, POINT(10,10));
--#
-- source: suite/innodb_gis/t/types.test:63
SELECT ST_AsText(g) FROM t_wl6455 WHERE g = POINT(10,10);
--#
-- source: suite/innodb_gis/t/types.test:70
INSERT INTO t_wl6455 VALUES(11, POINT(11,11));
--#
-- source: suite/innodb_gis/t/types.test:76
CHECK TABLE t_wl6455;
--#
-- source: suite/innodb_gis/t/types.test:80
SELECT sc.name, sc.pos, sc.mtype
FROM information_schema.innodb_columns sc
INNER JOIN information_schema.innodb_tables st
ON sc.TABLE_ID=st.TABLE_ID
WHERE st.NAME='test/t_wl6455' AND sc.NAME='g';
--#
-- source: suite/innodb_gis/t/types.test:87
DROP TABLE t_wl6455;
--#
-- source: suite/innodb_gis/t/update_root.test:13
create procedure insert_t1(IN total int)
begin
	declare i int default 1;
	while (i <= total) DO
		insert into t1 values (i, Point(i, i));
		set i = i + 1;
	end while;
end|
delimiter ;|


CALL insert_t1(70000);

CALL insert_t1(90);
CALL insert_t1(90);
CALL insert_t1(83);

insert into t1 values (0, Point(0.9, 0.9));


check table t1;

drop procedure insert_t1;
drop table t1;
--#
-- source: suite/innodb_stress/t/innodb_bigstress.test:15
CREATE TABLE t1(id INT AUTO_INCREMENT PRIMARY KEY,
                msg_prefix VARCHAR(255),
                msg VARCHAR(255),
                msg_length int,
                msg_checksum varchar(128),
                KEY msg_i(msg_prefix))
ENGINE=INNODB
ROW_FORMAT=COMPRESSED
KEY_BLOCK_SIZE=16;
--#
-- source: suite/innodb_stress/t/innodb_bigstress_blob.test:15
CREATE TABLE t1(id INT AUTO_INCREMENT PRIMARY KEY,
                msg_prefix VARCHAR(255),
                msg longtext,
                msg_length int,
                msg_checksum varchar(128),
                KEY msg_i(msg_prefix))
ENGINE=INNODB
ROW_FORMAT=COMPRESSED
KEY_BLOCK_SIZE=16;
--#
-- source: suite/innodb_stress/t/innodb_bigstress_blob_nocompress.test:15
CREATE TABLE t1(id INT AUTO_INCREMENT PRIMARY KEY,
                msg_prefix VARCHAR(255),
                msg longtext,
                msg_length int,
                msg_checksum varchar(128),
                KEY msg_i(msg_prefix))
ENGINE=INNODB;
--#
-- source: suite/innodb_stress/t/innodb_bigstress_crash_nocompress.test:15
CREATE TABLE t1(id INT AUTO_INCREMENT PRIMARY KEY,
                msg_prefix VARCHAR(255),
                msg VARCHAR(255),
                msg_length int,
                msg_checksum varchar(128),
                KEY msg_i(msg_prefix))
ENGINE=INNODB;
--#
-- source: suite/innodb_undo/t/purge_on_replica.test:11
set @orig_max_undo_log_size = @@innodb_max_undo_log_size;
--#
-- source: suite/innodb_undo/t/purge_on_replica.test:12
set @orig_truncate_frequency = @@innodb_purge_rseg_truncate_frequency;
--#
-- source: suite/innodb_undo/t/truncate_xa.test:10
CREATE TABLE t1 (a SERIAL, b INT, c TEXT);
--#
-- source: suite/innodb_undo/t/truncate_xa.test:15
INSERT INTO t1(b, c) VALUES (0,"zero");
--#
-- source: suite/innodb_undo/t/truncate_xa.test:33
XA START 'x1';
--#
-- source: suite/innodb_undo/t/truncate_xa.test:34
INSERT INTO t1(b, c) VALUES (1,"one");
--#
-- source: suite/innodb_undo/t/truncate_xa.test:36
XA END 'x1';
--#
-- source: suite/innodb_undo/t/truncate_xa.test:37
XA PREPARE 'x1';
--#
-- source: suite/innodb_undo/t/truncate_xa.test:41
XA START 'x2';
--#
-- source: suite/innodb_undo/t/truncate_xa.test:42
INSERT INTO t1(b, c) VALUES (2,"two");
--#
-- source: suite/innodb_undo/t/truncate_xa.test:44
XA END 'x2';
--#
-- source: suite/innodb_undo/t/truncate_xa.test:45
XA PREPARE 'x2';
--#
-- source: suite/innodb_undo/t/truncate_xa.test:59
XA COMMIT 'x1';
--#
-- source: suite/innodb_undo/t/truncate_xa.test:63
XA ROLLBACK 'x2';
--#
-- source: suite/innodb_undo/t/truncate_xa.test:164
XA START 'x3';
--#
-- source: suite/innodb_undo/t/truncate_xa.test:167
XA END 'x3';
--#
-- source: suite/innodb_undo/t/truncate_xa.test:168
XA PREPARE 'x3';
--#
-- source: suite/innodb_undo/t/truncate_xa.test:172
XA START 'x4';
--#
-- source: suite/innodb_undo/t/truncate_xa.test:175
XA END 'x4';
--#
-- source: suite/innodb_undo/t/truncate_xa.test:176
XA PREPARE 'x4';
--#
-- source: suite/innodb_undo/t/truncate_xa.test:195
XA COMMIT 'x3';
--#
-- source: suite/innodb_undo/t/truncate_xa.test:196
XA ROLLBACK 'x4';
--#
-- source: suite/innodb_undo/t/truncate_xa.test:227
call mtr.add_suppression('Found 2 prepared XA transactions');
--#
-- source: suite/innodb_undo/t/undo_ddl_recover.test:21
CREATE TABLE t1 (c1 INT, c2 TEXT, c3 TEXT, PRIMARY KEY(c1));
--#
-- source: suite/innodb_undo/t/undo_ddl_vs_dml.test:13
CREATE DATABASE africa;
--#
-- source: suite/innodb_undo/t/undo_ddl_vs_dml.test:14
USE africa;
--#
-- source: suite/innodb_undo/t/undo_ddl_vs_dml.test:16
CREATE TABLE serengeti (a INT PRIMARY KEY, b TEXT);
--#
-- source: suite/innodb_undo/t/undo_settings.test:24
CREATE TABLE t1 (a INT, b TEXT) TABLESPACE=`ts1`;
--#
-- source: suite/innodb_undo/t/undo_settings.test:25
CREATE TABLE t2 (a INT, b TEXT) TABLESPACE=`innodb_system`;
--#
-- source: suite/innodb_undo/t/undo_settings.test:26
CREATE TABLE t3 (a INT, b TEXT) TABLESPACE=`innodb_file_per_table`;
--#
-- source: suite/innodb_undo/t/undo_settings.test:30
INSERT INTO t1 VALUES (1, repeat('a',15));
--#
-- source: suite/innodb_undo/t/undo_settings.test:31
INSERT INTO t2 VALUES (1, repeat('a',15));
--#
-- source: suite/innodb_undo/t/undo_settings.test:32
INSERT INTO t3 VALUES (1, repeat('a',15));
--#
-- source: suite/innodb_undo/t/undo_settings.test:43
INSERT INTO t1 VALUES (101, repeat('x1 ',5));
--#
-- source: suite/innodb_undo/t/undo_settings.test:44
INSERT INTO t2 VALUES (101, repeat('x1 ',5));
--#
-- source: suite/innodb_undo/t/undo_settings.test:45
INSERT INTO t3 VALUES (101, repeat('x1 ',5));
--#
-- source: suite/innodb_undo/t/undo_settings.test:49
SHOW VARIABLES LIKE 'innodb_rollback_segments';
--#
-- source: suite/innodb_undo/t/undo_settings.test:50
SHOW GLOBAL STATUS LIKE '%undo%';
--#
-- source: suite/innodb_undo/t/undo_settings.test:51
SELECT NAME, ROW_FORMAT, SPACE_TYPE, STATE FROM INFORMATION_SCHEMA.INNODB_TABLESPACES
       WHERE name LIKE '%undo%' ORDER BY NAME;
--#
-- source: suite/innodb_undo/t/undo_settings.test:53
SELECT TABLESPACE_NAME, FILE_TYPE, FILE_NAME FROM INFORMATION_SCHEMA.FILES
       WHERE FILE_NAME LIKE '%undo%' ORDER BY TABLESPACE_NAME;
--#
-- source: suite/innodb_undo/t/undo_settings.test:74
INSERT INTO t1 VALUES (2, repeat('b',15));
--#
-- source: suite/innodb_undo/t/undo_settings.test:75
INSERT INTO t2 VALUES (2, repeat('b',15));
--#
-- source: suite/innodb_undo/t/undo_settings.test:76
INSERT INTO t3 VALUES (2, repeat('b',15));
--#
-- source: suite/innodb_undo/t/undo_settings.test:87
INSERT INTO t1 VALUES (102, repeat('x2 ',5));
--#
-- source: suite/innodb_undo/t/undo_settings.test:88
INSERT INTO t2 VALUES (102, repeat('x2 ',5));
--#
-- source: suite/innodb_undo/t/undo_settings.test:89
INSERT INTO t3 VALUES (102, repeat('x2 ',5));
--#
-- source: suite/innodb_undo/t/undo_settings.test:123
INSERT INTO t1 VALUES (3, repeat('c',15));
--#
-- source: suite/innodb_undo/t/undo_settings.test:124
INSERT INTO t2 VALUES (3, repeat('c',15));
--#
-- source: suite/innodb_undo/t/undo_settings.test:125
INSERT INTO t3 VALUES (3, repeat('c',15));
--#
-- source: suite/innodb_undo/t/undo_settings.test:130
XA COMMIT 'x2';
--#
-- source: suite/innodb_undo/t/undo_settings.test:135
INSERT INTO t1 VALUES (103, repeat('x3 ',5));
--#
-- source: suite/innodb_undo/t/undo_settings.test:136
INSERT INTO t2 VALUES (103, repeat('x3 ',5));
--#
-- source: suite/innodb_undo/t/undo_settings.test:137
INSERT INTO t3 VALUES (103, repeat('x3 ',5));
--#
-- source: suite/innodb_undo/t/undo_settings.test:173
INSERT INTO t1 VALUES (4, repeat('d',15));
--#
-- source: suite/innodb_undo/t/undo_settings.test:174
INSERT INTO t2 VALUES (4, repeat('d',15));
--#
-- source: suite/innodb_undo/t/undo_settings.test:175
INSERT INTO t3 VALUES (4, repeat('d',15));
--#
-- source: suite/innodb_undo/t/undo_settings.test:203
INSERT INTO t1 VALUES (5, repeat('e',15));
--#
-- source: suite/innodb_undo/t/undo_settings.test:204
INSERT INTO t2 VALUES (5, repeat('e',15));
--#
-- source: suite/innodb_undo/t/undo_settings.test:205
INSERT INTO t3 VALUES (5, repeat('e',15));
--#
-- source: suite/innodb_undo/t/undo_settings.test:272
INSERT INTO t1  VALUES (6, repeat('f',15));
--#
-- source: suite/innodb_undo/t/undo_settings.test:273
INSERT INTO t2  VALUES (6, repeat('f',15));
--#
-- source: suite/innodb_undo/t/undo_settings.test:274
INSERT INTO t3  VALUES (6, repeat('f',15));
--#
-- source: suite/innodb_undo/t/undo_settings.test:300
INSERT INTO t1  VALUES (7, repeat('g',15));
--#
-- source: suite/innodb_undo/t/undo_settings.test:301
INSERT INTO t2  VALUES (7, repeat('g',15));
--#
-- source: suite/innodb_undo/t/undo_settings.test:302
INSERT INTO t3  VALUES (7, repeat('g',15));
--#
-- source: suite/innodb_undo/t/undo_settings.test:329
INSERT INTO t1  VALUES (8, repeat('h',15));
--#
-- source: suite/innodb_undo/t/undo_settings.test:330
INSERT INTO t2  VALUES (8, repeat('h',15));
--#
-- source: suite/innodb_undo/t/undo_settings.test:331
INSERT INTO t3  VALUES (8, repeat('h',15));
--#
-- source: suite/innodb_undo/t/undo_settings.test:388
INSERT INTO t1  VALUES (9, repeat('i',15));
--#
-- source: suite/innodb_undo/t/undo_settings.test:389
INSERT INTO t2  VALUES (9, repeat('i',15));
--#
-- source: suite/innodb_undo/t/undo_settings.test:390
INSERT INTO t3  VALUES (9, repeat('i',15));
--#
-- source: suite/innodb_undo/t/undo_settings.test:393
INSERT INTO t1  VALUES (10, repeat('j',15));
--#
-- source: suite/innodb_undo/t/undo_settings.test:394
INSERT INTO t2  VALUES (10, repeat('j',15));
--#
-- source: suite/innodb_undo/t/undo_settings.test:395
INSERT INTO t3  VALUES (10, repeat('j',15));
--#
-- source: suite/innodb_undo/t/undo_settings.test:414
INSERT INTO t1  VALUES (11, repeat('k',15));
--#
-- source: suite/innodb_undo/t/undo_settings.test:415
INSERT INTO t2  VALUES (11, repeat('k',15));
--#
-- source: suite/innodb_undo/t/undo_settings.test:416
INSERT INTO t3  VALUES (11, repeat('k',15));
--#
-- source: suite/innodb_undo/t/undo_settings.test:460
call mtr.add_suppression("Skip re-populating collations and character sets tables in InnoDB read-only mode");
--#
-- source: suite/innodb_undo/t/undo_settings.test:461
call mtr.add_suppression("\\[Warning\\].*Cannot set innodb_rollback_segments to [8,3] when in read-only mode");
--#
-- source: suite/innodb_undo/t/undo_settings.test:462
call mtr.add_suppression("\\[Warning\\].*Cannot set innodb_rollback_segments to [8,3] when in innodb_force_recovery > 0");
--#
-- source: suite/innodb_undo/t/undo_settings.test:463
call mtr.add_suppression("\\[Warning\\].*Doublewrite page .* could not be restored. File name unknown for tablespace ID");
--#
-- source: suite/innodb_undo/t/undo_tablespace.test:22
SELECT TABLESPACE_NAME, FILE_TYPE, FILE_NAME FROM INFORMATION_SCHEMA.FILES
       WHERE FILE_NAME LIKE '%.ibu' ORDER BY TABLESPACE_NAME;
--#
-- source: suite/innodb_undo/t/undo_tablespace.test:26
CREATE TABLE t1 (a int primary key) TABLESPACE ts1;
--#
-- source: suite/innodb_undo/t/undo_tablespace_125.test:49
call mtr.add_suppression("\\[Warning\\] .* Log writer is waiting for checkpointer to to catch up lag");
--#
-- source: suite/innodb_undo/t/undo_tablespace_125.test:50
call mtr.add_suppression("\\[ERROR\\] .* Cannot create undo tablespace undo_128 at undo_128.ibu because 127 undo tablespaces already exist");
--#
-- source: suite/innodb_undo/t/undo_tablespace_debug.test:15
SET @old_truncate_frequency = @@innodb_purge_rseg_truncate_frequency;
--#
-- source: suite/innodb_undo/t/undo_tablespace_debug.test:19
call mtr.add_suppression("\\[Warning\\] .* Failed to truncate undo tablespace");
--#
-- source: suite/innodb_undo/t/undo_tablespace_debug.test:20
call mtr.add_suppression("\\[Warning\\] .* Purge reached the head of the history list");
--#
-- source: suite/innodb_undo/t/undo_tablespace_debug.test:21
call mtr.add_suppression("\\[ERROR\\] .* Error 65 opening newly created undo tablespace");
--#
-- source: suite/innodb_undo/t/undo_tablespace_debug.test:22
call mtr.add_suppression("\\[ERROR\\] .* Cannot create truncate log for undo tablespace");
--#
-- source: suite/innodb_undo/t/undo_tablespace_win.test:42
call mtr.add_suppression("\\[ERROR\\] .* File .*undo.*");
--#
-- source: suite/innodb_undo/t/undo_tablespace_win.test:43
call mtr.add_suppression("\\[ERROR\\] .* Operating system error number 123 in a file operation");
--#
-- source: suite/innodb_undo/t/undo_tablespace_win.test:44
call mtr.add_suppression("\\[ERROR\\] .* Can't create UNDO tablespace undo_99");
--#
-- source: suite/innodb_undo/t/undo_tablespace_win.test:68
CREATE TABLE t1 (id INT) ENGINE=InnoDB;
--#
-- source: suite/innodb_undo/t/undo_tablespace_win.test:127
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* \\[InnoDB\\] Operating system error number 32 in a file operation");
--#
-- source: suite/innodb_undo/t/undo_tablespace_win.test:128
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* \\[InnoDB\\] Operating system error number 80 in a file operation");
--#
-- source: suite/innodb_undo/t/undo_tablespace_win.test:129
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* \\[InnoDB\\] The error means that another program is using InnoDB's files.");
--#
-- source: suite/innodb_undo/t/undo_tablespace_win.test:130
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* \\[InnoDB\\] Cannot create file '\..undo_003.ibu'");
--#
-- source: suite/innodb_undo/t/undo_tablespace_win.test:131
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* \\[InnoDB\\] The file '\..undo_003.ibu' already exists though the corresponding table did not exist.");
--#
-- source: suite/innodb_undo/t/undo_tablespace_win.test:132
call mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* \\[InnoDB\\] Failed to delete file '\..undo_003.ibu'. Please check if any other process is using it.");
--#
-- source: suite/innodb_undo/t/undo_tablespace_win.test:133
call mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* \\[InnoDB\\] Failed to truncate undo tablespace 'undo_003'");
--#
-- source: suite/innodb_zip/t/16k.test:40
SELECT	t.name table_name, t.n_cols, t.flag table_flags,
	i.name index_name, i.page_no root_page, i.type,
	i.n_fields, i.merge_threshold
	FROM	INFORMATION_SCHEMA.INNODB_TABLES  t,
		INFORMATION_SCHEMA.INNODB_INDEXES i
	WHERE	t.table_id = i.table_id
	AND	t.name LIKE 'mysql%'
        AND     t.name NOT LIKE 'mysql/ndb_binlog_index'
	ORDER BY t.name, i.index_id;
--#
-- source: suite/innodb_zip/t/16k.test:50
CREATE TABLE t1 (a INT KEY, b TEXT) ROW_FORMAT=REDUNDANT ENGINE=innodb;
--#
-- source: suite/innodb_zip/t/16k.test:51
CREATE TABLE t2 (a INT KEY, b TEXT) ROW_FORMAT=COMPACT ENGINE=innodb;
--#
-- source: suite/innodb_zip/t/16k.test:52
CREATE TABLE t3 (a INT KEY, b TEXT) ROW_FORMAT=COMPRESSED ENGINE=innodb;
--#
-- source: suite/innodb_zip/t/16k.test:53
CREATE TABLE t4 (a INT KEY, b TEXT) ROW_FORMAT=DYNAMIC ENGINE=innodb;
--#
-- source: suite/innodb_zip/t/16k.test:59
SELECT	t.name table_name, t.n_cols, t.flag table_flags,
	i.name index_name, i.page_no root_page, i.type,
	i.n_fields, i.merge_threshold
	FROM	INFORMATION_SCHEMA.INNODB_TABLES  t,
		INFORMATION_SCHEMA.INNODB_INDEXES i
	WHERE	t.table_id = i.table_id
	AND	t.name LIKE 'test%'
	ORDER BY t.name, i.name;
--#
-- source: suite/innodb_zip/t/16k.test:89
CREATE TABLE t1 (
c01 char(200), c02 char(200), c03 char(200), c04 char(200), c05 char(200),
c06 char(200), c07 char(200), c08 char(200), c09 char(200), c10 char(200),
c11 char(200), c12 char(200), c13 char(200), c14 char(200), c15 char(200),
c16 char(200), c17 char(200), c18 char(200), c19 char(200), c20 char(200),
c21 char(200), c22 char(200), c23 char(200), c24 char(200), c25 char(200),
c26 char(200), c27 char(200), c28 char(200), c29 char(200), c30 char(200),
c31 char(200), c32 char(200), c33 char(200), c34 char(200), c35 char(200),
c36 char(200), c37 char(200), c38 char(200), c39 char(200), c40 char(211)
) charset latin1 ROW_FORMAT=redundant;
--#
-- source: suite/innodb_zip/t/16k.test:102
CREATE TABLE t1 (
c01 char(200), c02 char(200), c03 char(200), c04 char(200), c05 char(200),
c06 char(200), c07 char(200), c08 char(200), c09 char(200), c10 char(200),
c11 char(200), c12 char(200), c13 char(200), c14 char(200), c15 char(200),
c16 char(200), c17 char(200), c18 char(200), c19 char(200), c20 char(200),
c21 char(200), c22 char(200), c23 char(200), c24 char(200), c25 char(200),
c26 char(200), c27 char(200), c28 char(200), c29 char(200), c30 char(200),
c31 char(200), c32 char(200), c33 char(200), c34 char(200), c35 char(200),
c36 char(200), c37 char(200), c38 char(200), c39 char(200), c40 char(212)
) charset latin1 ROW_FORMAT=redundant;
--#
-- source: suite/innodb_zip/t/16k.test:125
CREATE TABLE t1 (
c01 char(200), c02 char(200), c03 char(200), c04 char(200), c05 char(200),
c06 char(200), c07 char(200), c08 char(200), c09 char(200), c10 char(200),
c11 char(200), c12 char(200), c13 char(200), c14 char(200), c15 char(200),
c16 char(200), c17 char(200), c18 char(200), c19 char(200), c20 char(200),
c21 char(200), c22 char(200), c23 char(200), c24 char(200), c25 char(200),
c26 char(200), c27 char(200), c28 char(200), c29 char(200), c30 char(200),
c31 char(200), c32 char(200), c33 char(200), c34 char(200), c35 char(200),
c36 char(200), c37 char(200), c38 char(200), c39 char(250), c40 char(246)
) charset latin1 ROW_FORMAT=compact;
--#
-- source: suite/innodb_zip/t/16k.test:138
CREATE TABLE t1 (
c01 char(200), c02 char(200), c03 char(200), c04 char(200), c05 char(200),
c06 char(200), c07 char(200), c08 char(200), c09 char(200), c10 char(200),
c11 char(200), c12 char(200), c13 char(200), c14 char(200), c15 char(200),
c16 char(200), c17 char(200), c18 char(200), c19 char(200), c20 char(200),
c21 char(200), c22 char(200), c23 char(200), c24 char(200), c25 char(200),
c26 char(200), c27 char(200), c28 char(200), c29 char(200), c30 char(200),
c31 char(200), c32 char(200), c33 char(200), c34 char(200), c35 char(200),
c36 char(200), c37 char(200), c38 char(200), c39 char(250), c40 char(247)
) charset latin1 ROW_FORMAT=compact;
--#
-- source: suite/innodb_zip/t/16k.test:151
CREATE TABLE t1 (
c01 char(200), c02 char(200), c03 char(200), c04 char(200), c05 char(200),
c06 char(200), c07 char(200), c08 char(200), c09 char(200), c10 char(200),
c11 char(200), c12 char(200), c13 char(200), c14 char(200), c15 char(200),
c16 char(200), c17 char(200), c18 char(200), c19 char(200), c20 char(200),
c21 char(200), c22 char(200), c23 char(200), c24 char(200), c25 char(200),
c26 char(200), c27 char(200), c28 char(200), c29 char(200), c30 char(200),
c31 char(200), c32 char(200), c33 char(200), c34 char(200), c35 char(200),
c36 char(200), c37 char(200), c38 char(200), c39 char(200), c40 char(157)
) ROW_FORMAT=compressed;
--#
-- source: suite/innodb_zip/t/16k.test:163
CREATE TABLE t1 (
c01 char(200), c02 char(200), c03 char(200), c04 char(200), c05 char(200),
c06 char(200), c07 char(200), c08 char(200), c09 char(200), c10 char(200),
c11 char(200), c12 char(200), c13 char(200), c14 char(200), c15 char(200),
c16 char(200), c17 char(200), c18 char(200), c19 char(200), c20 char(200),
c21 char(200), c22 char(200), c23 char(200), c24 char(200), c25 char(200),
c26 char(200), c27 char(200), c28 char(200), c29 char(200), c30 char(200),
c31 char(200), c32 char(200), c33 char(200), c34 char(200), c35 char(200),
c36 char(200), c37 char(200), c38 char(200), c39 char(200), c40 char(160)
) charset latin1 ROW_FORMAT=compressed;
--#
-- source: suite/innodb_zip/t/16k.test:175
CREATE TABLE t1 (
c01 char(200), c02 char(200), c03 char(200), c04 char(200), c05 char(200),
c06 char(200), c07 char(200), c08 char(200), c09 char(200), c10 char(200),
c11 char(200), c12 char(200), c13 char(200), c14 char(200), c15 char(200),
c16 char(200), c17 char(200), c18 char(200), c19 char(200), c20 char(200),
c21 char(200), c22 char(200), c23 char(200), c24 char(200), c25 char(200),
c26 char(200), c27 char(200), c28 char(200), c29 char(200), c30 char(200),
c31 char(200), c32 char(200), c33 char(200), c34 char(200), c35 char(200),
c36 char(200), c37 char(200), c38 char(200), c39 char(250), c40 char(246)
) ROW_FORMAT=dynamic;
--#
-- source: suite/innodb_zip/t/16k.test:187
CREATE TABLE t1 (
c01 char(200), c02 char(200), c03 char(200), c04 char(200), c05 char(200),
c06 char(200), c07 char(200), c08 char(200), c09 char(200), c10 char(200),
c11 char(200), c12 char(200), c13 char(200), c14 char(200), c15 char(200),
c16 char(200), c17 char(200), c18 char(200), c19 char(200), c20 char(200),
c21 char(200), c22 char(200), c23 char(200), c24 char(200), c25 char(200),
c26 char(200), c27 char(200), c28 char(200), c29 char(200), c30 char(200),
c31 char(200), c32 char(200), c33 char(200), c34 char(200), c35 char(200),
c36 char(200), c37 char(200), c38 char(200), c39 char(250), c40 char(247)
) charset latin1 ROW_FORMAT=dynamic;
--#
-- source: suite/innodb_zip/t/16k.test:205
CREATE TABLE t1 (a varchar(255) character set utf8mb3,
                 b varchar(255) character set utf8mb3,
                 c varchar(255) character set utf8mb3,
                 d varchar(255) character set utf8mb3,
                 e varchar(4) character set utf8mb3,
                 PRIMARY KEY (a,b,c,d,e))
		 ENGINE=innodb;
--#
-- source: suite/innodb_zip/t/16k.test:214
CREATE TABLE t1 (a varchar(255) character set utf8mb3,
                 b varchar(255) character set utf8mb3,
                 c varchar(255) character set utf8mb3,
                 d varchar(255) character set utf8mb3,
                 e varchar(5) character set utf8mb3,
                 PRIMARY KEY (a,b,c,d,e))
		 ENGINE=innodb;
--#
-- source: suite/innodb_zip/t/16k.test:221
CREATE TABLE t1 (a varchar(255) character set utf8mb3,
                 b varchar(255) character set utf8mb3,
                 c varchar(255) character set utf8mb3,
                 d varchar(255) character set utf8mb3,
                 e varchar(255) character set utf8mb3,
                 f varchar(4)   character set utf8mb3,
                 PRIMARY KEY (a), KEY (b,c,d,e,f))
		 ENGINE=innodb;
--#
-- source: suite/innodb_zip/t/16k.test:231
CREATE TABLE t1 (a varchar(255) character set utf8mb3,
                 b varchar(255) character set utf8mb3,
                 c varchar(255) character set utf8mb3,
                 d varchar(255) character set utf8mb3,
                 e varchar(255) character set utf8mb3,
                 f varchar(5)   character set utf8mb3,
                 PRIMARY KEY (a), KEY (b,c,d,e,f))
		 ENGINE=innodb;
--#
-- source: suite/innodb_zip/t/16k.test:245
CREATE TABLE t1 (i int) ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=16;
--#
-- source: suite/innodb_zip/t/16k.test:247
SELECT table_name, row_format, create_options
   FROM information_schema.tables WHERE table_name = 't1';
--#
-- source: suite/innodb_zip/t/16k.test:255
ALTER TABLE t1 KEY_BLOCK_SIZE=4;
--#
-- source: suite/innodb_zip/t/16k.test:260
ALTER TABLE t1 KEY_BLOCK_SIZE=2;
--#
-- source: suite/innodb_zip/t/16k.test:265
ALTER TABLE t1 KEY_BLOCK_SIZE=1;
--#
-- source: suite/innodb_zip/t/16k.test:270
ALTER TABLE t1 KEY_BLOCK_SIZE=0;
--#
-- source: suite/innodb_zip/t/16k.test:317
CREATE TABLE t4 (id int PRIMARY KEY) ENGINE=innodb KEY_BLOCK_SIZE=8;
--#
-- source: suite/innodb_zip/t/16k.test:320
CREATE TABLE t5 (id int PRIMARY KEY) ENGINE=innodb KEY_BLOCK_SIZE=16;
--#
-- source: suite/innodb_zip/t/16k.test:327
DROP TABLE t4,t5;
--#
-- source: suite/innodb_zip/t/16k.test:335
CREATE TABLE t2(d varchar(17) PRIMARY KEY) ENGINE=innodb DEFAULT CHARSET=utf8mb3;
--#
-- source: suite/innodb_zip/t/16k.test:336
CREATE TABLE t3(a int PRIMARY KEY) ENGINE=innodb;
--#
-- source: suite/innodb_zip/t/16k.test:338
INSERT INTO t3 VALUES (22),(44),(33),(55),(66);
--#
-- source: suite/innodb_zip/t/16k.test:340
INSERT INTO t2 VALUES ('jejdkrun87'),('adfd72nh9k'),
('adfdpplkeock'),('adfdijnmnb78k'),('adfdijn0loKNHJik');
--#
-- source: suite/innodb_zip/t/16k.test:343
CREATE TABLE t1(a int, b blob, c text, d text NOT NULL)
ENGINE=innodb DEFAULT CHARSET=utf8mb3 STATS_PERSISTENT=0;
--#
-- source: suite/innodb_zip/t/16k.test:346
INSERT INTO t1
SELECT a,LEFT(REPEAT(d,100*a),65535),REPEAT(d,20*a),d FROM t2,t3 order by a, d;
--#
-- source: suite/innodb_zip/t/16k.test:349
SELECT COUNT(*) FROM t1 WHERE a=44;
--#
-- source: suite/innodb_zip/t/16k.test:350
SET SESSION sort_buffer_size = 1048576;
--#
-- source: suite/innodb_zip/t/16k.test:351
SELECT a,
LENGTH(b),b=LEFT(REPEAT(d,100*a),65535),LENGTH(c),c=REPEAT(d,20*a),d FROM t1
ORDER BY 1, 2, 3, 4, 5, 6;
--#
-- source: suite/innodb_zip/t/16k.test:354
SET SESSION sort_buffer_size = DEFAULT;
--#
-- source: suite/innodb_zip/t/16k.test:358
ALTER TABLE t1 ADD PRIMARY KEY (a), ADD KEY (b(20));
--#
-- source: suite/innodb_zip/t/16k.test:359
DELETE FROM t1 WHERE d='null';
--#
-- source: suite/innodb_zip/t/16k.test:363
DELETE FROM t1 WHERE a%2;
--#
-- source: suite/innodb_zip/t/16k.test:367
ALTER TABLE t1 ADD PRIMARY KEY (a,b(255),c(255)), ADD KEY (b(767));
--#
-- source: suite/innodb_zip/t/16k.test:369
SELECT a,
LENGTH(b), b=LEFT(REPEAT(d,100*a), 65535),LENGTH(c), c=REPEAT(d,20*a), d FROM t1;
--#
-- source: suite/innodb_zip/t/16k.test:373
EXPLAIN SELECT * FROM t1 WHERE b LIKE 'adfd%';
--#
-- source: suite/innodb_zip/t/16k.test:445
CREATE TABLE t1(a blob,b blob,c blob,d blob,e blob,f blob,g blob,
                h blob,i blob,j blob,k blob,l blob,m blob,n blob,
		o blob,p blob,q blob,r blob,s blob,t blob,u blob)
		ENGINE=InnoDB ROW_FORMAT=dynamic;
--#
-- source: suite/innodb_zip/t/16k.test:449
SET @a = repeat('a', 767);
--#
-- source: suite/innodb_zip/t/16k.test:450
SET @b = repeat('b', 767);
--#
-- source: suite/innodb_zip/t/16k.test:451
SET @c = repeat('c', 767);
--#
-- source: suite/innodb_zip/t/16k.test:452
SET @d = repeat('d', 767);
--#
-- source: suite/innodb_zip/t/16k.test:453
SET @e = repeat('e', 767);
--#
-- source: suite/innodb_zip/t/16k.test:456
INSERT INTO t1 VALUES (@a,@a,@a,@a,@a,@a,@a,@a,@a,@a,@a,@a,@a,@a,@a,@a,@a,@a,@a,@a,@a);
--#
-- source: suite/innodb_zip/t/16k.test:457
UPDATE t1 SET a=@b,b=@b,c=@b,d=@b,e=@b,f=@b,g=@b,h=@b,i=@b,j=@b,
              k=@b,l=@b,m=@b,n=@b,o=@b,p=@b,q=@b,r=@b,s=@b,t=@b,u=@b;
--#
-- source: suite/innodb_zip/t/16k.test:461
CREATE INDEX t1a ON t1 (a(767));
--#
-- source: suite/innodb_zip/t/16k.test:462
CREATE INDEX t1b ON t1 (b(767));
--#
-- source: suite/innodb_zip/t/16k.test:463
CREATE INDEX t1c ON t1 (c(767));
--#
-- source: suite/innodb_zip/t/16k.test:464
CREATE INDEX t1d ON t1 (d(767));
--#
-- source: suite/innodb_zip/t/16k.test:465
CREATE INDEX t1e ON t1 (e(767));
--#
-- source: suite/innodb_zip/t/16k.test:466
UPDATE t1 SET a=@c,b=@c,c=@c,d=@c,e=@c,f=@c,g=@c,h=@c,i=@c,j=@c,
              k=@c,l=@c,m=@c,n=@c,o=@c,p=@c,q=@c,r=@c,s=@c,t=@c,u=@c;
--#
-- source: suite/innodb_zip/t/16k.test:472
CREATE INDEX t1f ON t1 (f(767));
--#
-- source: suite/innodb_zip/t/16k.test:474
UPDATE t1 SET a=@d,b=@d,c=@d,d=@d,e=@d,f=@d,g=@d,h=@d,i=@d,j=@d,
              k=@d,l=@d,m=@d,n=@d,o=@d,p=@d,q=@d,r=@d,s=@d,t=@d,u=@d;
--#
-- source: suite/innodb_zip/t/16k.test:477
UPDATE t1 SET a=@d,b=@d,c=@d,d=@d,e=@d;
--#
-- source: suite/innodb_zip/t/16k.test:478
UPDATE t1 SET f=@d,g=@d,h=@d,i=@d,j=@d,k=@d,l=@d,m=@d,
              n=@d,o=@d,p=@d,q=@d,r=@d,s=@d,t=@d,u=@d;
--#
-- source: suite/innodb_zip/t/16k.test:483
CREATE INDEX t1g ON t1 (g(767));
--#
-- source: suite/innodb_zip/t/16k.test:484
UPDATE t1 SET g=@e;
--#
-- source: suite/innodb_zip/t/16k.test:485
CREATE INDEX t1h ON t1 (h(767));
--#
-- source: suite/innodb_zip/t/16k.test:486
UPDATE t1 SET h=@e;
--#
-- source: suite/innodb_zip/t/16k.test:487
CREATE INDEX t1i ON t1 (i(767));
--#
-- source: suite/innodb_zip/t/16k.test:488
UPDATE t1 SET i=@e;
--#
-- source: suite/innodb_zip/t/16k.test:489
CREATE INDEX t1j ON t1 (j(767));
--#
-- source: suite/innodb_zip/t/16k.test:490
UPDATE t1 SET j=@e;
--#
-- source: suite/innodb_zip/t/16k.test:491
CREATE INDEX t1k ON t1 (k(767));
--#
-- source: suite/innodb_zip/t/16k.test:492
UPDATE t1 SET k=@e;
--#
-- source: suite/innodb_zip/t/16k.test:493
CREATE INDEX t1l ON t1 (l(767));
--#
-- source: suite/innodb_zip/t/16k.test:494
UPDATE t1 SET l=@e;
--#
-- source: suite/innodb_zip/t/16k.test:495
CREATE INDEX t1m ON t1 (m(767));
--#
-- source: suite/innodb_zip/t/16k.test:496
UPDATE t1 SET m=@e;
--#
-- source: suite/innodb_zip/t/16k.test:497
CREATE INDEX t1n ON t1 (n(767));
--#
-- source: suite/innodb_zip/t/16k.test:498
UPDATE t1 SET n=@e;
--#
-- source: suite/innodb_zip/t/16k.test:499
CREATE INDEX t1o ON t1 (o(767));
--#
-- source: suite/innodb_zip/t/16k.test:500
UPDATE t1 SET o=@e;
--#
-- source: suite/innodb_zip/t/16k.test:501
CREATE INDEX t1p ON t1 (p(767));
--#
-- source: suite/innodb_zip/t/16k.test:502
UPDATE t1 SET p=@e;
--#
-- source: suite/innodb_zip/t/16k.test:503
CREATE INDEX t1q ON t1 (q(767));
--#
-- source: suite/innodb_zip/t/16k.test:504
UPDATE t1 SET q=@e;
--#
-- source: suite/innodb_zip/t/16k.test:505
CREATE INDEX t1r ON t1 (r(767));
--#
-- source: suite/innodb_zip/t/16k.test:506
UPDATE t1 SET r=@e;
--#
-- source: suite/innodb_zip/t/16k.test:507
CREATE INDEX t1s ON t1 (s(767));
--#
-- source: suite/innodb_zip/t/16k.test:508
UPDATE t1 SET s=@e;
--#
-- source: suite/innodb_zip/t/16k.test:513
CREATE INDEX t1t ON t1 (t(767));
--#
-- source: suite/innodb_zip/t/16k.test:515
UPDATE t1 SET t=@e;
--#
-- source: suite/innodb_zip/t/16k.test:517
CREATE INDEX t1u ON t1 (u(767));
--#
-- source: suite/innodb_zip/t/16k.test:518
CREATE INDEX t1ut ON t1 (u(767), t(767));
--#
-- source: suite/innodb_zip/t/16k.test:519
CREATE INDEX t1st ON t1 (s(767), t(767));
--#
-- source: suite/innodb_zip/t/16k.test:527
CREATE TABLE t1_purge (
A int,
B blob, C blob, D blob, E blob,
F blob, G blob, H blob,
PRIMARY KEY (B(767), C(767), D(767), E(767), A),
INDEX (A)
) ENGINE=InnoDB ROW_FORMAT=DYNAMIC;
--#
-- source: suite/innodb_zip/t/16k.test:535
INSERT INTO t1_purge VALUES (1,
REPEAT('b', 766), REPEAT('c', 766), REPEAT('d', 766), REPEAT('e', 766),
REPEAT('f', 766), REPEAT('g', 766), REPEAT('h', 766));
--#
-- source: suite/innodb_zip/t/16k.test:539
CREATE TABLE t2_purge (
A int PRIMARY KEY,
B blob, C blob, D blob, E blob,
F blob, G blob, H blob, I blob,
J blob, K blob, L blob,
INDEX (B(767))) ENGINE=InnoDB ROW_FORMAT=DYNAMIC;
--#
-- source: suite/innodb_zip/t/16k.test:546
INSERT INTO t2_purge VALUES (1,
REPEAT('b', 766), REPEAT('c', 766), REPEAT('d', 766), REPEAT('e', 766),
REPEAT('f', 766), REPEAT('g', 766), REPEAT('h', 766), REPEAT('i', 766),
REPEAT('j', 766), REPEAT('k', 766), REPEAT('l', 766));
--#
-- source: suite/innodb_zip/t/16k.test:551
CREATE TABLE t3_purge (
A int,
B varchar(800), C varchar(800), D varchar(800), E varchar(800),
F varchar(800), G varchar(800), H varchar(800),
PRIMARY KEY (B(767), C(767), D(767), E(767), A),
INDEX (A)
) charset latin1 ENGINE=InnoDB ROW_FORMAT=DYNAMIC;
--#
-- source: suite/innodb_zip/t/16k.test:559
INSERT INTO t3_purge SELECT * FROM t1_purge;
--#
-- source: suite/innodb_zip/t/16k.test:561
CREATE TABLE t4_purge (
A int PRIMARY KEY,
B varchar(800), C varchar(800), D varchar(800), E varchar(800),
F varchar(800), G varchar(800), H varchar(800), I varchar(800),
J varchar(800), K varchar(800), L varchar(800),
INDEX (B(767))) ENGINE=InnoDB ROW_FORMAT=DYNAMIC;
--#
-- source: suite/innodb_zip/t/16k.test:568
INSERT INTO t4_purge SELECT * FROM t2_purge;
--#
-- source: suite/innodb_zip/t/16k.test:572
DELETE FROM t1_purge;
--#
-- source: suite/innodb_zip/t/16k.test:573
DELETE FROM t2_purge;
--#
-- source: suite/innodb_zip/t/16k.test:574
DELETE FROM t3_purge;
--#
-- source: suite/innodb_zip/t/16k.test:575
DELETE FROM t4_purge;
--#
-- source: suite/innodb_zip/t/16k.test:583
SET @r=REPEAT('a',500);
--#
-- source: suite/innodb_zip/t/16k.test:584
CREATE TABLE t12637786(a int,
 v1 varchar(500), v2 varchar(500), v3 varchar(500),
 v4 varchar(500), v5 varchar(500), v6 varchar(500),
 v7 varchar(500), v8 varchar(500), v9 varchar(500),
 v10 varchar(500), v11 varchar(500), v12 varchar(500),
 v13 varchar(500), v14 varchar(500), v15 varchar(500),
 v16 varchar(500), v17 varchar(500), v18 varchar(500)
) ENGINE=InnoDB ROW_FORMAT=DYNAMIC;
--#
-- source: suite/innodb_zip/t/16k.test:592
CREATE INDEX idx1 ON t12637786(a,v1);
--#
-- source: suite/innodb_zip/t/16k.test:593
INSERT INTO t12637786 VALUES(9,@r,@r,@r,@r,@r,@r,@r,@r,@r,@r,@r,@r,@r,@r,@r,@r,@r,@r);
--#
-- source: suite/innodb_zip/t/16k.test:594
UPDATE t12637786 SET a=1000;
--#
-- source: suite/innodb_zip/t/16k.test:595
DELETE FROM t12637786;
--#
-- source: suite/innodb_zip/t/16k.test:604
CREATE TABLE t12963823(a blob,b blob,c blob,d blob,e blob,f blob,g blob,h blob,
		       i blob,j blob,k blob,l blob,m blob,n blob,o blob,p blob)
	ENGINE=innodb ROW_FORMAT=dynamic;
--#
-- source: suite/innodb_zip/t/16k.test:607
SET @r = REPEAT('a', 767);
--#
-- source: suite/innodb_zip/t/16k.test:608
INSERT INTO t12963823 VALUES (@r,@r,@r,@r, @r,@r,@r,@r, @r,@r,@r,@r, @r,@r,@r,@r);
--#
-- source: suite/innodb_zip/t/16k.test:609
CREATE INDEX ndx_a ON t12963823 (a(500));
--#
-- source: suite/innodb_zip/t/16k.test:610
CREATE INDEX ndx_b ON t12963823 (b(500));
--#
-- source: suite/innodb_zip/t/16k.test:611
CREATE INDEX ndx_c ON t12963823 (c(500));
--#
-- source: suite/innodb_zip/t/16k.test:612
CREATE INDEX ndx_d ON t12963823 (d(500));
--#
-- source: suite/innodb_zip/t/16k.test:613
CREATE INDEX ndx_e ON t12963823 (e(500));
--#
-- source: suite/innodb_zip/t/16k.test:614
CREATE INDEX ndx_f ON t12963823 (f(500));
--#
-- source: suite/innodb_zip/t/16k.test:615
CREATE INDEX ndx_k ON t12963823 (k(500));
--#
-- source: suite/innodb_zip/t/16k.test:616
CREATE INDEX ndx_l ON t12963823 (l(500));
--#
-- source: suite/innodb_zip/t/16k.test:618
SET @r = REPEAT('b', 500);
--#
-- source: suite/innodb_zip/t/16k.test:619
UPDATE t12963823 set a=@r,b=@r,c=@r,d=@r;
--#
-- source: suite/innodb_zip/t/16k.test:620
UPDATE t12963823 set e=@r,f=@r,g=@r,h=@r;
--#
-- source: suite/innodb_zip/t/16k.test:621
UPDATE t12963823 set i=@r,j=@r,k=@r,l=@r;
--#
-- source: suite/innodb_zip/t/16k.test:622
UPDATE t12963823 set m=@r,n=@r,o=@r,p=@r;
--#
-- source: suite/innodb_zip/t/16k.test:623
ALTER TABLE t12963823 DROP INDEX ndx_a;
--#
-- source: suite/innodb_zip/t/16k.test:624
ALTER TABLE t12963823 DROP INDEX ndx_b;
--#
-- source: suite/innodb_zip/t/16k.test:625
CREATE INDEX ndx_g ON t12963823 (g(500));
--#
-- source: suite/innodb_zip/t/16k.test:626
CREATE INDEX ndx_h ON t12963823 (h(500));
--#
-- source: suite/innodb_zip/t/16k.test:627
CREATE INDEX ndx_i ON t12963823 (i(500));
--#
-- source: suite/innodb_zip/t/16k.test:628
CREATE INDEX ndx_j ON t12963823 (j(500));
--#
-- source: suite/innodb_zip/t/16k.test:629
CREATE INDEX ndx_m ON t12963823 (m(500));
--#
-- source: suite/innodb_zip/t/16k.test:630
CREATE INDEX ndx_n ON t12963823 (n(500));
--#
-- source: suite/innodb_zip/t/16k.test:631
CREATE INDEX ndx_o ON t12963823 (o(500));
--#
-- source: suite/innodb_zip/t/16k.test:632
CREATE INDEX ndx_p ON t12963823 (p(500));
--#
-- source: suite/innodb_zip/t/16k.test:633
SHOW CREATE TABLE t12963823;
--#
-- source: suite/innodb_zip/t/16k.test:645
CREATE TABLE bug12547647(
a int NOT NULL, b blob NOT NULL, c text,
PRIMARY KEY (b(10), a), INDEX (c(767)), INDEX(b(767))
) ENGINE=InnoDB ROW_FORMAT=DYNAMIC;
--#
-- source: suite/innodb_zip/t/16k.test:649
INSERT INTO bug12547647 VALUES (5,REPEAT('khdfo5AlOq',1900),REPEAT('g',7751));
--#
-- source: suite/innodb_zip/t/16k.test:653
UPDATE bug12547647 SET c = REPEAT('b',16928);
--#
-- source: suite/innodb_zip/t/16k.test:655
DROP TABLE bug12547647;
--#
-- source: suite/innodb_zip/t/16k.test:659
SET SESSION innodb_strict_mode = off;
--#
-- source: suite/innodb_zip/t/16k.test:660
CREATE TABLE t1(
	c text NOT NULL, d text NOT NULL,
	PRIMARY KEY (c(767),d(767)))
ENGINE=InnoDB ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=1 CHARSET=ASCII;
--#
-- source: suite/innodb_zip/t/16k.test:665
CREATE TABLE t1(
	c text NOT NULL, d text NOT NULL,
	PRIMARY KEY (c(767),d(767)))
ENGINE=InnoDB ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=2 CHARSET=ASCII;
--#
-- source: suite/innodb_zip/t/16k.test:670
CREATE TABLE t1(
	c text NOT NULL, d text NOT NULL,
	PRIMARY KEY (c(767),d(767)))
ENGINE=InnoDB ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=4 CHARSET=ASCII;
--#
-- source: suite/innodb_zip/t/16k.test:675
CREATE TABLE t1(c text, PRIMARY KEY (c(440)))
ENGINE=InnoDB ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=1 CHARSET=ASCII;
--#
-- source: suite/innodb_zip/t/16k.test:678
CREATE TABLE t1(c text, PRIMARY KEY (c(438)))
ENGINE=InnoDB ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=1 CHARSET=ASCII;
--#
-- source: suite/innodb_zip/t/16k.test:680
INSERT INTO t1 VALUES(REPEAT('A',512)),(REPEAT('B',512));
--#
-- source: suite/innodb_zip/t/16k.test:691
CREATE TABLE t1 (
  pk int NOT NULL AUTO_INCREMENT PRIMARY KEY,
  a int,
  b int,
  INDEX idx(a))
ENGINE=INNODB;
--#
-- source: suite/innodb_zip/t/16k.test:698
INSERT INTO t1(a,b) VALUES
  (11, 1100), (2, 200), (1, 100), (14, 1400), (5, 500),
  (3, 300), (17, 1700), (4, 400), (12, 1200), (8, 800),
  (6, 600), (18, 1800), (9, 900), (10, 1000), (7, 700),
  (13, 1300), (15, 1500), (19, 1900), (16, 1600), (20, 2000);
--#
-- source: suite/innodb_zip/t/16k.test:703
INSERT INTO t1(a,b) SELECT a+20, b+2000 FROM t1;
--#
-- source: suite/innodb_zip/t/16k.test:704
INSERT INTO t1(a,b) SELECT a+40, b+4000 FROM t1;
--#
-- source: suite/innodb_zip/t/16k.test:705
INSERT INTO t1(a,b) SELECT a+80, b+8000 FROM t1;
--#
-- source: suite/innodb_zip/t/16k.test:706
INSERT INTO t1(a,b) SELECT a,b FROM t1;
--#
-- source: suite/innodb_zip/t/16k.test:714
INSERT INTO t1 VALUES (1000000, 0, 0);
--#
-- source: suite/innodb_zip/t/16k.test:717
SET SESSION optimizer_switch='derived_merge=off';
--#
-- source: suite/innodb_zip/t/16k.test:718
SET SESSION sort_buffer_size = 1024*36;
--#
-- source: suite/innodb_zip/t/16k.test:720
EXPLAIN
SELECT COUNT(*) FROM
  (SELECT * FROM t1 FORCE INDEX (idx,PRIMARY)
     WHERE a BETWEEN 2 AND 7 OR pk=1000000) AS t;
--#
-- source: suite/innodb_zip/t/16k.test:725
SELECT COUNT(*) FROM
  (SELECT * FROM t1 FORCE INDEX (idx,PRIMARY)
     WHERE a BETWEEN 2 AND 7 OR pk=1000000) AS t;
--#
-- source: suite/innodb_zip/t/16k.test:738
DROP TABLE t1_purge, t2_purge, t3_purge, t4_purge;
--#
-- source: suite/innodb_zip/t/16k.test:739
DROP TABLE t12637786;
--#
-- source: suite/innodb_zip/t/16k.test:740
DROP TABLE t12963823;
--#
-- source: suite/innodb_zip/t/4k.test:85
CREATE TABLE t1 (
c01 char(200), c02 char(200), c03 char(200), c04 char(200), c05 char(200),
c06 char(200), c07 char(200), c08 char(200), c09 char(200), c10 char(127)
) charset latin1 ROW_FORMAT=redundant;
--#
-- source: suite/innodb_zip/t/4k.test:93
CREATE TABLE t1 (
c01 char(200), c02 char(200), c03 char(200), c04 char(200), c05 char(200),
c06 char(200), c07 char(200), c08 char(200), c09 char(200), c10 char(128)
) charset latin1 ROW_FORMAT=redundant;
--#
-- source: suite/innodb_zip/t/4k.test:109
CREATE TABLE t1 (
c01 char(200), c02 char(200), c03 char(200), c04 char(200), c05 char(200),
c06 char(200), c07 char(200), c08 char(200), c09 char(200), c10 char(155)
) charset latin1 ROW_FORMAT=compact;
--#
-- source: suite/innodb_zip/t/4k.test:117
CREATE TABLE t1 (
c01 char(200), c02 char(200), c03 char(200), c04 char(200), c05 char(200),
c06 char(200), c07 char(200), c08 char(200), c09 char(200), c10 char(156)
) charset latin1 ROW_FORMAT=compact;
--#
-- source: suite/innodb_zip/t/4k.test:124
CREATE TABLE t1 (
c01 char(200), c02 char(200), c03 char(200), c04 char(200), c05 char(200),
c06 char(200), c07 char(200), c08 char(200), c09 char(200), c10 char(76)
) ROW_FORMAT=compressed;
--#
-- source: suite/innodb_zip/t/4k.test:131
CREATE TABLE t1 (
c01 char(200), c02 char(200), c03 char(200), c04 char(200), c05 char(200),
c06 char(200), c07 char(200), c08 char(200), c09 char(200), c10 char(79)
) charset latin1 ROW_FORMAT=compressed;
--#
-- source: suite/innodb_zip/t/4k.test:137
CREATE TABLE t1 (
c01 char(200), c02 char(200), c03 char(200), c04 char(200), c05 char(200),
c06 char(200), c07 char(200), c08 char(200), c09 char(200), c10 char(155)
) ROW_FORMAT=dynamic;
--#
-- source: suite/innodb_zip/t/4k.test:144
CREATE TABLE t1 (
c01 char(200), c02 char(200), c03 char(200), c04 char(200), c05 char(200),
c06 char(200), c07 char(200), c08 char(200), c09 char(200), c10 char(156)
) charset latin1 ROW_FORMAT=dynamic;
--#
-- source: suite/innodb_zip/t/4k.test:156
CREATE TABLE t1 (a varchar(64) character set utf8mb3,
                 b varchar(64) character set utf8mb3,
                 c varchar(64) character set utf8mb3,
                 d varchar(64) character set utf8mb3,
                 PRIMARY KEY (a,b,c,d))
		 charset latin1
		 ENGINE=innodb;
--#
-- source: suite/innodb_zip/t/4k.test:165
CREATE TABLE t1 (a varchar(64) character set utf8mb3,
                 b varchar(64) character set utf8mb3,
                 c varchar(64) character set utf8mb3,
                 d varchar(65) character set utf8mb3,
                 PRIMARY KEY (a,b,c,d))
		 charset latin1
		 ENGINE=innodb;
--#
-- source: suite/innodb_zip/t/4k.test:172
CREATE TABLE t1 (a varchar(64) character set utf8mb3,
                 b varchar(64) character set utf8mb3,
                 c varchar(64) character set utf8mb3,
                 d varchar(64) character set utf8mb3,
                 e varchar(64) character set utf8mb3,
                 PRIMARY KEY (a), KEY (b,c,d,e))
		 charset latin1
		 ENGINE=innodb;
--#
-- source: suite/innodb_zip/t/4k.test:182
CREATE TABLE t1 (a varchar(64) character set utf8mb3,
                 b varchar(64) character set utf8mb3,
                 c varchar(64) character set utf8mb3,
                 d varchar(64) character set utf8mb3,
                 e varchar(65) character set utf8mb3,
                 PRIMARY KEY (a), KEY (b,c,d,e))
		 charset latin1
		 ENGINE=innodb;
--#
-- source: suite/innodb_zip/t/4k.test:202
CREATE TABLE t1 ( i INT ) ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8;
--#
-- source: suite/innodb_zip/t/4k.test:205
CREATE TABLE t1 ( i INT ) ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=4;
--#
-- source: suite/innodb_zip/t/4k.test:321
UPDATE t1 SET c=@e;
--#
-- source: suite/innodb_zip/t/4k.test:380
SET @r = repeat('a', 48);
--#
-- source: suite/innodb_zip/t/4k.test:381
INSERT INTO t1 VALUES(@r,@r,@r,@r,@r,@r,@r,@r,@r,@r,@r,@r,@r,@r,@r,@r,
                      @r,@r,@r,@r,@r,@r,@r,@r,@r,@r,@r,@r,@r,@r,@r,@r);
--#
-- source: suite/innodb_zip/t/4k.test:383
SET @r = repeat('b', 48);
--#
-- source: suite/innodb_zip/t/4k.test:386
SET @r = repeat('c', 48);
--#
-- source: suite/innodb_zip/t/4k.test:389
SET @r = repeat('d', 48);
--#
-- source: suite/innodb_zip/t/4k.test:392
SET @r = repeat('e', 48);
--#
-- source: suite/innodb_zip/t/4k.test:445
CREATE TABLE t1(
	c text NOT NULL, d text NOT NULL,
	PRIMARY KEY (c(767)))
ENGINE=InnoDB ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=1 CHARSET=ASCII;
--#
-- source: suite/innodb_zip/t/4k.test:450
CREATE TABLE t1(
	c text NOT NULL, d text NOT NULL,
	PRIMARY KEY (c(767)))
ENGINE=InnoDB ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=2 CHARSET=ASCII;
--#
-- source: suite/innodb_zip/t/4k.test:455
CREATE TABLE t1(
	c text NOT NULL, d text NOT NULL,
	PRIMARY KEY (c(767)))
ENGINE=InnoDB ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=4 CHARSET=ASCII;
--#
-- source: suite/innodb_zip/t/4k.test:474
RENAME TABLE mysql.slave_master_info to mysql.slave_master_info_28490361;
--#
-- source: suite/innodb_zip/t/4k.test:478
CREATE TABLE mysql.slave_master_info(Number_of_lines int(10)unsigned COMMENT 'Number of lines in the file.',Master_log_name text COLLATE utf8mb3_bin COMMENT 'The name of the master binary log currently being read from the master.',Master_log_pos INT(20) unsigned COMMENT 'The master log position of the last read event.',Host char(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT''COMMENT 'The host name of the master.',User_name text CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT 'The user name used to connect to the master.',User_password text CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT 'The password used to connect to the master.',Port int(10) unsigned COMMENT 'The network port used to connect to the master.',Connect_retry int(10) unsigned COMMENT 'The period (in seconds) that the slave will wait before trying to reconnect to the master.',Enabled_ssl INT(1) COMMENT 'Indicates whether the server supports SSL connections.',Ssl_ca text CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT 'The file used for the Certificate Authority (CA) certificate.',Ssl_capath text CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT 'The path to the Certificate Authority (CA) certificates.',Ssl_cert text CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT 'The name of the SSL certificate file.',Ssl_cipher text CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT 'The name of the cipher in use for the SSL connection.',Sslk text CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT 'The name of the SSL key file.',Ssl_verify_server_cert INT(1) COMMENT 'Whether to verify the server certificate.',Heartbeat float,Bind text CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT 'Displays which interface is employed when connecting to the MySQL server',Ignored_server_ids text CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT 'The number of server IDs to be ignored,followed by the actual server IDs',Uuid text CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT 'The master server uuid.',Retry_count INT(20) unsigned COMMENT 'Number of reconnect attempts,to the master,before giving up.',Ssl_crl text CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT 'The file used for the Certificate Revocation List (CRL)',Ssl_crlpath text CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT 'The path used for Certificate Revocation List (CRL) files',Enabled_auto_position INT(1) COMMENT 'Indicates whether GTIDs will be used to retrieve events from the master.',PRIMARY KEY (Host,Port)) DEFAULT CHARSET=utf8mb3 STATS_PERSISTENT=0 COMMENT='Master Information' ENGINE=ARCHIVE;
--#
-- source: suite/innodb_zip/t/4k.test:482
create temporary table mysql.slave_master_info (a varchar(334) character set utf32 primary key) ROW_FORMAT=COMPACT ENGINE=INNODB;
--#
-- source: suite/innodb_zip/t/4k.test:485
create table mysql.slave_master_info (a varchar(334) character set utf32 primary key) ROW_FORMAT=COMPACT ENGINE=INNODB;
--#
-- source: suite/innodb_zip/t/4k.test:488
DROP TABLE mysql.slave_master_info;
--#
-- source: suite/innodb_zip/t/4k.test:489
RENAME TABLE mysql.slave_master_info_28490361 to mysql.slave_master_info;
--#
-- source: suite/innodb_zip/t/8k.test:85
CREATE TABLE t1 (
c01 char(200), c02 char(200), c03 char(200), c04 char(200), c05 char(200),
c06 char(200), c07 char(200), c08 char(200), c09 char(200), c10 char(200),
c11 char(200), c12 char(200), c13 char(200), c14 char(200), c15 char(200),
c16 char(200), c17 char(200), c18 char(200), c19 char(200), c20 char(155)
) charset latin1 ROW_FORMAT=redundant;
--#
-- source: suite/innodb_zip/t/8k.test:95
CREATE TABLE t1 (
c01 char(200), c02 char(200), c03 char(200), c04 char(200), c05 char(200),
c06 char(200), c07 char(200), c08 char(200), c09 char(200), c10 char(200),
c11 char(200), c12 char(200), c13 char(200), c14 char(200), c15 char(200),
c16 char(200), c17 char(200), c18 char(200), c19 char(200), c20 char(156)
) charset latin1 ROW_FORMAT=redundant;
--#
-- source: suite/innodb_zip/t/8k.test:113
CREATE TABLE t1 (
c01 char(200), c02 char(200), c03 char(200), c04 char(200), c05 char(200),
c06 char(200), c07 char(200), c08 char(200), c09 char(200), c10 char(200),
c11 char(200), c12 char(200), c13 char(200), c14 char(200), c15 char(200),
c16 char(200), c17 char(200), c18 char(200), c19 char(200), c20 char(202)
) charset latin1 ROW_FORMAT=compact;
--#
-- source: suite/innodb_zip/t/8k.test:123
CREATE TABLE t1 (
c01 char(200), c02 char(200), c03 char(200), c04 char(200), c05 char(200),
c06 char(200), c07 char(200), c08 char(200), c09 char(200), c10 char(200),
c11 char(200), c12 char(200), c13 char(200), c14 char(200), c15 char(200),
c16 char(200), c17 char(200), c18 char(200), c19 char(200), c20 char(203)
) charset latin1 ROW_FORMAT=compact;
--#
-- source: suite/innodb_zip/t/8k.test:132
CREATE TABLE t1 (
c01 char(200), c02 char(200), c03 char(200), c04 char(200), c05 char(200),
c06 char(200), c07 char(200), c08 char(200), c09 char(200), c10 char(200),
c11 char(200), c12 char(200), c13 char(200), c14 char(200), c15 char(200),
c16 char(200), c17 char(200), c18 char(200), c19 char(200), c20 char(103)
) ROW_FORMAT=compressed;
--#
-- source: suite/innodb_zip/t/8k.test:141
CREATE TABLE t1 (
c01 char(200), c02 char(200), c03 char(200), c04 char(200), c05 char(200),
c06 char(200), c07 char(200), c08 char(200), c09 char(200), c10 char(200),
c11 char(200), c12 char(200), c13 char(200), c14 char(200), c15 char(200),
c16 char(200), c17 char(200), c18 char(200), c19 char(200), c20 char(106)
) charset latin1 ROW_FORMAT=compressed;
--#
-- source: suite/innodb_zip/t/8k.test:149
CREATE TABLE t1 (
c01 char(200), c02 char(200), c03 char(200), c04 char(200), c05 char(200),
c06 char(200), c07 char(200), c08 char(200), c09 char(200), c10 char(200),
c11 char(200), c12 char(200), c13 char(200), c14 char(200), c15 char(200),
c16 char(200), c17 char(200), c18 char(200), c19 char(200), c20 char(202)
) ROW_FORMAT=dynamic;
--#
-- source: suite/innodb_zip/t/8k.test:158
CREATE TABLE t1 (
c01 char(200), c02 char(200), c03 char(200), c04 char(200), c05 char(200),
c06 char(200), c07 char(200), c08 char(200), c09 char(200), c10 char(200),
c11 char(200), c12 char(200), c13 char(200), c14 char(200), c15 char(200),
c16 char(200), c17 char(200), c18 char(200), c19 char(200), c20 char(203)
) charset latin1 ROW_FORMAT=dynamic;
--#
-- source: suite/innodb_zip/t/8k.test:172
CREATE TABLE t1 (a varchar(128) character set utf8mb3,
                 b varchar(128) character set utf8mb3,
                 c varchar(128) character set utf8mb3,
                 d varchar(128) character set utf8mb3,
                 PRIMARY KEY (a,b,c,d))
		 charset latin1
		 ENGINE=innodb;
--#
-- source: suite/innodb_zip/t/8k.test:181
CREATE TABLE t1 (a varchar(128) character set utf8mb3,
                 b varchar(128) character set utf8mb3,
                 c varchar(128) character set utf8mb3,
                 d varchar(129) character set utf8mb3,
                 PRIMARY KEY (a,b,c,d))
		 charset latin1
		 ENGINE=innodb;
--#
-- source: suite/innodb_zip/t/8k.test:188
CREATE TABLE t1 (a varchar(128) character set utf8mb3,
                 b varchar(128) character set utf8mb3,
                 c varchar(128) character set utf8mb3,
                 d varchar(128) character set utf8mb3,
                 e varchar(128) character set utf8mb3,
                 PRIMARY KEY (a), KEY (b,c,d,e))
		 charset latin1
		 ENGINE=innodb;
--#
-- source: suite/innodb_zip/t/8k.test:198
CREATE TABLE t1 (a varchar(128) character set utf8mb3,
                 b varchar(128) character set utf8mb3,
                 c varchar(128) character set utf8mb3,
                 d varchar(128) character set utf8mb3,
                 e varchar(129) character set utf8mb3,
                 PRIMARY KEY (a), KEY (b,c,d,e))
		 charset latin1
		 ENGINE=innodb;
--#
-- source: suite/innodb_zip/t/8k.test:339
UPDATE t1 SET d=@e;
--#
-- source: suite/innodb_zip/t/8k.test:341
UPDATE t1 SET e=@e;
--#
-- source: suite/innodb_zip/t/8k.test:343
UPDATE t1 SET f=@e;
--#
-- source: suite/innodb_zip/t/8k.test:352
CREATE INDEX t1k ON t1 (j(767));
--#
-- source: suite/innodb_zip/t/8k.test:359
CREATE INDEX t1j ON t1 (j(500));
--#
-- source: suite/innodb_zip/t/8k.test:405
SET @r = repeat('a', 96);
--#
-- source: suite/innodb_zip/t/8k.test:408
SET @r = repeat('b', 96);
--#
-- source: suite/innodb_zip/t/8k.test:411
SET @r = repeat('c', 96);
--#
-- source: suite/innodb_zip/t/8k.test:414
SET @r = repeat('d', 96);
--#
-- source: suite/innodb_zip/t/8k.test:417
SET @r = repeat('e', 96);
--#
-- source: suite/innodb_zip/t/bug36169.test:24
DROP TABLE IF EXISTS `table0`;
--#
-- source: suite/innodb_zip/t/bug36169.test:28
CREATE TABLE IF NOT EXISTS `table0`
(`col0` BOOL,
`col1` BOOL,
`col2` TINYINT,
`col3` DATE,
`col4` TIME,
`col5` SET ('test1','test2','test3'),
`col6` TIME,
`col7` TEXT,
`col8` DECIMAL,
`col9` SET ('test1','test2','test3'),
`col10` FLOAT,
`col11` DOUBLE PRECISION,
`col12` ENUM ('test1','test2','test3'),
`col13` TINYBLOB,
`col14` YEAR,
`col15` SET ('test1','test2','test3'),
`col16` NUMERIC,
`col17` NUMERIC,
`col18` BLOB,
`col19` DATETIME,
`col20` DOUBLE PRECISION,
`col21` DECIMAL,
`col22` DATETIME,
`col23` NUMERIC,
`col24` NUMERIC,
`col25` LONGTEXT,
`col26` TINYBLOB,
`col27` TIME,
`col28` TINYBLOB,
`col29` ENUM ('test1','test2','test3'),
`col30` SMALLINT,
`col31` REAL,
`col32` FLOAT,
`col33` CHAR (175),
`col34` TINYTEXT,
`col35` TINYTEXT,
`col36` TINYBLOB,
`col37` TINYBLOB,
`col38` TINYTEXT,
`col39` MEDIUMBLOB,
`col40` TIMESTAMP,
`col41` DOUBLE,
`col42` SMALLINT,
`col43` LONGBLOB,
`col44` VARCHAR (80),
`col45` MEDIUMTEXT,
`col46` NUMERIC,
`col47` BIGINT,
`col48` DATE,
`col49` TINYBLOB,
`col50` DATE,
`col51` BOOL,
`col52` MEDIUMINT,
`col53` FLOAT,
`col54` TINYBLOB,
`col55` LONGTEXT,
`col56` SMALLINT,
`col57` ENUM ('test1','test2','test3'),
`col58` DATETIME,
`col59` MEDIUMTEXT,
`col60` VARCHAR (232),
`col61` NUMERIC,
`col62` YEAR,
`col63` SMALLINT,
`col64` TIMESTAMP,
`col65` BLOB,
`col66` LONGBLOB,
`col67` INT,
`col68` LONGTEXT,
`col69` ENUM ('test1','test2','test3'),
`col70` INT,
`col71` TIME,
`col72` TIMESTAMP,
`col73` TIMESTAMP,
`col74` VARCHAR (170),
`col75` SET ('test1','test2','test3'),
`col76` TINYBLOB,
`col77` BIGINT,
`col78` NUMERIC,
`col79` DATETIME,
`col80` YEAR,
`col81` NUMERIC,
`col82` LONGBLOB,
`col83` TEXT,
`col84` CHAR (83),
`col85` DECIMAL,
`col86` FLOAT,
`col87` INT,
`col88` VARCHAR (145),
`col89` DATE,
`col90` DECIMAL,
`col91` DECIMAL,
`col92` MEDIUMBLOB,
`col93` TIME,
KEY `idx0` (`col69`,`col90`,`col8`),
KEY `idx1` (`col60`),
KEY `idx2` (`col60`,`col70`,`col74`),
KEY `idx3` (`col22`,`col32`,`col72`,`col30`),
KEY `idx4` (`col29`),
KEY `idx5` (`col19`,`col45`(143)),
KEY `idx6` (`col46`,`col48`,`col5`,`col39`(118)),
KEY `idx7` (`col48`,`col61`),
KEY `idx8` (`col93`),
KEY `idx9` (`col31`),
KEY `idx10` (`col30`,`col21`),
KEY `idx11` (`col67`),
KEY `idx12` (`col44`,`col6`,`col8`,`col38`(226)),
KEY `idx13` (`col71`,`col41`,`col15`,`col49`(88)),
KEY `idx14` (`col78`),
KEY `idx15` (`col63`,`col67`,`col64`),
KEY `idx16` (`col17`,`col86`),
KEY `idx17` (`col77`,`col56`,`col10`,`col55`(24)),
KEY `idx18` (`col62`),
KEY `idx19` (`col31`,`col57`,`col56`,`col53`),
KEY `idx20` (`col46`),
KEY `idx21` (`col83`(54)),
KEY `idx22` (`col51`,`col7`(120)),
KEY `idx23` (`col7`(163),`col31`,`col71`,`col14`)
)engine=innodb ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=1;
--#
-- source: suite/innodb_zip/t/bug36169.test:151
DROP TABLE IF EXISTS `table1`;
--#
-- source: suite/innodb_zip/t/bug36169.test:153
CREATE TABLE IF NOT EXISTS `table1`
(`col0` CHAR (113),
`col1` FLOAT,
`col2` BIGINT,
`col3` DECIMAL,
`col4` BLOB,
`col5` LONGTEXT,
`col6` SET ('test1','test2','test3'),
`col7` BIGINT,
`col8` BIGINT,
`col9` TINYBLOB,
KEY `idx0` (`col5`(101),`col7`,`col8`),
KEY `idx1` (`col8`),
KEY `idx2` (`col4`(177),`col9`(126),`col6`,`col3`),
KEY `idx3` (`col5`(160)),
KEY `idx4` (`col9`(242)),
KEY `idx5` (`col4`(139),`col2`,`col3`),
KEY `idx6` (`col7`),
KEY `idx7` (`col6`,`col2`,`col0`,`col3`),
KEY `idx8` (`col9`(66)),
KEY `idx9` (`col5`(253)),
KEY `idx10` (`col1`,`col7`,`col2`),
KEY `idx11` (`col9`(242),`col0`,`col8`,`col5`(163)),
KEY `idx12` (`col8`),
KEY `idx13` (`col0`,`col9`(37)),
KEY `idx14` (`col0`),
KEY `idx15` (`col5`(111)),
KEY `idx16` (`col8`,`col0`,`col5`(13)),
KEY `idx17` (`col4`(139)),
KEY `idx18` (`col5`(189),`col2`,`col3`,`col9`(136)),
KEY `idx19` (`col0`,`col3`,`col1`,`col8`),
KEY `idx20` (`col8`),
KEY `idx21` (`col0`,`col7`,`col9`(227),`col3`),
KEY `idx22` (`col0`),
KEY `idx23` (`col2`),
KEY `idx24` (`col3`),
KEY `idx25` (`col2`,`col3`),
KEY `idx26` (`col0`),
KEY `idx27` (`col5`(254)),
KEY `idx28` (`col3`),
KEY `idx29` (`col3`),
KEY `idx30` (`col7`,`col3`,`col0`,`col4`(220)),
KEY `idx31` (`col4`(1),`col0`)
)engine=innodb ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=1;
--#
-- source: suite/innodb_zip/t/bug36169.test:199
DROP TABLE IF EXISTS `table2`;
--#
-- source: suite/innodb_zip/t/bug36169.test:202
CREATE TABLE IF NOT EXISTS `table2`
(`col0` BOOL,
`col1` MEDIUMINT,
`col2` VARCHAR (209),
`col3` MEDIUMBLOB,
`col4` CHAR (13),
`col5` DOUBLE,
`col6` TINYTEXT,
`col7` REAL,
`col8` SMALLINT,
`col9` BLOB,
`col10` TINYINT,
`col11` DECIMAL,
`col12` BLOB,
`col13` DECIMAL,
`col14` LONGBLOB,
`col15` SMALLINT,
`col16` LONGBLOB,
`col17` TINYTEXT,
`col18` FLOAT,
`col19` CHAR (78),
`col20` MEDIUMTEXT,
`col21` SET ('test1','test2','test3'),
`col22` MEDIUMINT,
`col23` INT,
`col24` MEDIUMBLOB,
`col25` ENUM ('test1','test2','test3'),
`col26` TINYBLOB,
`col27` VARCHAR (116),
`col28` TIMESTAMP,
`col29` BLOB,
`col30` SMALLINT,
`col31` DOUBLE PRECISION,
`col32` DECIMAL,
`col33` DECIMAL,
`col34` TEXT,
`col35` MEDIUMINT,
`col36` MEDIUMINT,
`col37` BIGINT,
`col38` VARCHAR (253),
`col39` TINYBLOB,
`col40` MEDIUMBLOB,
`col41` BIGINT,
`col42` DOUBLE,
`col43` TEXT,
`col44` BLOB,
`col45` TIME,
`col46` MEDIUMINT,
`col47` DOUBLE PRECISION,
`col48` SET ('test1','test2','test3'),
`col49` DOUBLE PRECISION,
`col50` VARCHAR (97),
`col51` TEXT,
`col52` NUMERIC,
`col53` ENUM ('test1','test2','test3'),
`col54` MEDIUMTEXT,
`col55` MEDIUMINT,
`col56` DATETIME,
`col57` DATETIME,
`col58` MEDIUMTEXT,
`col59` CHAR (244),
`col60` LONGBLOB,
`col61` MEDIUMBLOB,
`col62` DOUBLE,
`col63` SMALLINT,
`col64` BOOL,
`col65` SMALLINT,
`col66` VARCHAR (212),
`col67` TIME,
`col68` REAL,
`col69` BOOL,
`col70` BIGINT,
`col71` DATE,
`col72` TINYINT,
`col73` ENUM ('test1','test2','test3'),
`col74` DATE,
`col75` TIME,
`col76` DATETIME,
`col77` BOOL,
`col78` TINYTEXT,
`col79` MEDIUMINT,
`col80` NUMERIC,
`col81` LONGTEXT,
`col82` SET ('test1','test2','test3'),
`col83` DOUBLE PRECISION,
`col84` NUMERIC,
`col85` VARCHAR (184),
`col86` DOUBLE PRECISION,
`col87` MEDIUMTEXT,
`col88` MEDIUMBLOB,
`col89` BOOL,
`col90` SMALLINT,
`col91` TINYINT,
`col92` ENUM ('test1','test2','test3'),
`col93` BOOL,
`col94` TIMESTAMP,
`col95` BOOL,
`col96` MEDIUMTEXT,
`col97` DECIMAL,
`col98` BOOL,
`col99` DECIMAL,
`col100` MEDIUMINT,
`col101` DOUBLE PRECISION,
`col102` TINYINT,
`col103` BOOL,
`col104` MEDIUMINT,
`col105` DECIMAL,
`col106` NUMERIC,
`col107` TIMESTAMP,
`col108` MEDIUMBLOB,
`col109` TINYBLOB,
`col110` SET ('test1','test2','test3'),
`col111` YEAR,
`col112` TIMESTAMP,
`col113` CHAR (201),
`col114` BOOL,
`col115` TINYINT,
`col116` DOUBLE,
`col117` TINYINT,
`col118` TIMESTAMP,
`col119` SET ('test1','test2','test3'),
`col120` SMALLINT,
`col121` TINYBLOB,
`col122` TIMESTAMP,
`col123` BLOB,
`col124` DATE,
`col125` SMALLINT,
`col126` ENUM ('test1','test2','test3'),
`col127` MEDIUMBLOB,
`col128` DOUBLE PRECISION,
`col129` REAL,
`col130` VARCHAR (159),
`col131` MEDIUMBLOB,
`col132` BIGINT,
`col133` INT,
`col134` SET ('test1','test2','test3'),
`col135` CHAR (198),
`col136` SET ('test1','test2','test3'),
`col137` MEDIUMTEXT,
`col138` SMALLINT,
`col139` BLOB,
`col140` LONGBLOB,
KEY `idx0` (`col14`(139),`col24`(208),`col38`,`col35`),
KEY `idx1` (`col48`,`col118`,`col29`(131),`col100`),
KEY `idx2` (`col86`,`col67`,`col43`(175)),
KEY `idx3` (`col19`),
KEY `idx4` (`col40`(220),`col67`),
KEY `idx5` (`col99`,`col56`),
KEY `idx6` (`col68`,`col28`,`col137`(157)),
KEY `idx7` (`col51`(160),`col99`,`col45`,`col39`(9)),
KEY `idx8` (`col15`,`col52`,`col90`,`col94`),
KEY `idx9` (`col24`(3),`col139`(248),`col108`(118),`col41`),
KEY `idx10` (`col36`,`col92`,`col114`),
KEY `idx11` (`col115`,`col9`(116)),
KEY `idx12` (`col130`,`col93`,`col134`),
KEY `idx13` (`col123`(65)),
KEY `idx14` (`col44`(90),`col86`,`col119`),
KEY `idx15` (`col69`),
KEY `idx16` (`col132`,`col81`(118),`col18`),
KEY `idx17` (`col24`(250),`col7`,`col92`,`col45`)
)engine=innodb ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=1;
--#
-- source: suite/innodb_zip/t/bug36169.test:365
DROP TABLE IF EXISTS `table3`;
--#
-- source: suite/innodb_zip/t/bug36169.test:367
CREATE TABLE IF NOT EXISTS `table3`
(`col0` SMALLINT,
`col1` SET ('test1','test2','test3'),
`col2` TINYTEXT,
`col3` DOUBLE,
`col4` NUMERIC,
`col5` DATE,
`col6` BIGINT,
`col7` DOUBLE,
`col8` TEXT,
`col9` INT,
`col10` REAL,
`col11` TINYINT,
`col12` NUMERIC,
`col13` NUMERIC,
`col14` TIME,
`col15` DOUBLE,
`col16` REAL,
`col17` MEDIUMBLOB,
`col18` YEAR,
`col19` TINYTEXT,
`col20` YEAR,
`col21` CHAR (250),
`col22` TINYINT,
`col23` TINYINT,
`col24` SMALLINT,
`col25` DATETIME,
`col26` MEDIUMINT,
`col27` LONGBLOB,
`col28` VARCHAR (106),
`col29` FLOAT,
`col30` MEDIUMTEXT,
`col31` TINYBLOB,
`col32` BIGINT,
`col33` YEAR,
`col34` REAL,
`col35` MEDIUMBLOB,
`col36` LONGTEXT,
`col37` LONGBLOB,
`col38` BIGINT,
`col39` FLOAT,
`col40` TIME,
`col41` DATETIME,
`col42` BOOL,
`col43` BIGINT,
`col44` SMALLINT,
`col45` TIME,
`col46` DOUBLE PRECISION,
`col47` TIME,
`col48` TINYTEXT,
`col49` DOUBLE PRECISION,
`col50` BIGINT,
`col51` NUMERIC,
`col52` TINYBLOB,
`col53` DATE,
`col54` DECIMAL,
`col55` SMALLINT,
`col56` TINYTEXT,
`col57` ENUM ('test1','test2','test3'),
`col58` YEAR,
`col59` TIME,
`col60` TINYINT,
`col61` DECIMAL,
`col62` DOUBLE,
`col63` DATE,
`col64` LONGTEXT,
`col65` DOUBLE,
`col66` VARCHAR (88),
`col67` MEDIUMTEXT,
`col68` DATE,
`col69` MEDIUMINT,
`col70` DECIMAL,
`col71` MEDIUMTEXT,
`col72` LONGTEXT,
`col73` REAL,
`col74` DOUBLE,
`col75` TIME,
`col76` DATE,
`col77` DECIMAL,
`col78` MEDIUMBLOB,
`col79` NUMERIC,
`col80` BIGINT,
`col81` YEAR,
`col82` SMALLINT,
`col83` MEDIUMINT,
`col84` TINYINT,
`col85` MEDIUMBLOB,
`col86` TIME,
`col87` MEDIUMBLOB,
`col88` LONGTEXT,
`col89` BOOL,
`col90` BLOB,
`col91` LONGBLOB,
`col92` YEAR,
`col93` BLOB,
`col94` INT,
`col95` TINYTEXT,
`col96` TINYINT,
`col97` DECIMAL,
`col98` ENUM ('test1','test2','test3'),
`col99` MEDIUMINT,
`col100` TINYINT,
`col101` MEDIUMBLOB,
`col102` TINYINT,
`col103` SET ('test1','test2','test3'),
`col104` TIMESTAMP,
`col105` TEXT,
`col106` DATETIME,
`col107` MEDIUMTEXT,
`col108` CHAR (220),
`col109` TIME,
`col110` VARCHAR (131),
`col111` DECIMAL,
`col112` FLOAT,
`col113` SMALLINT,
`col114` BIGINT,
`col115` LONGBLOB,
`col116` SET ('test1','test2','test3'),
`col117` ENUM ('test1','test2','test3'),
`col118` BLOB,
`col119` MEDIUMTEXT,
`col120` SET ('test1','test2','test3'),
`col121` DATETIME,
`col122` FLOAT,
`col123` VARCHAR (242),
`col124` YEAR,
`col125` MEDIUMBLOB,
`col126` TIME,
`col127` BOOL,
`col128` TINYBLOB,
`col129` DOUBLE,
`col130` TINYINT,
`col131` BIGINT,
`col132` SMALLINT,
`col133` INT,
`col134` DOUBLE PRECISION,
`col135` MEDIUMBLOB,
`col136` SET ('test1','test2','test3'),
`col137` TINYTEXT,
`col138` DOUBLE PRECISION,
`col139` NUMERIC,
`col140` BLOB,
`col141` SET ('test1','test2','test3'),
`col142` INT,
`col143` VARCHAR (26),
`col144` BLOB,
`col145` REAL,
`col146` SET ('test1','test2','test3'),
`col147` LONGBLOB,
`col148` TEXT,
`col149` BLOB,
`col150` CHAR (189),
`col151` LONGTEXT,
`col152` INT,
`col153` FLOAT,
`col154` LONGTEXT,
`col155` DATE,
`col156` LONGBLOB,
`col157` TINYBLOB,
`col158` REAL,
`col159` DATE,
`col160` TIME,
`col161` YEAR,
`col162` DOUBLE,
`col163` VARCHAR (90),
`col164` FLOAT,
`col165` NUMERIC,
`col166` ENUM ('test1','test2','test3'),
`col167` DOUBLE PRECISION,
`col168` DOUBLE PRECISION,
`col169` TINYBLOB,
`col170` TIME,
`col171` SMALLINT,
`col172` TINYTEXT,
`col173` SMALLINT,
`col174` DOUBLE,
`col175` VARCHAR (14),
`col176` VARCHAR (90),
`col177` REAL,
`col178` MEDIUMINT,
`col179` TINYBLOB,
`col180` FLOAT,
`col181` TIMESTAMP,
`col182` REAL,
`col183` DOUBLE PRECISION,
`col184` BIGINT,
`col185` INT,
`col186` MEDIUMTEXT,
`col187` TIME,
`col188` FLOAT,
`col189` TIME,
`col190` INT,
`col191` FLOAT,
`col192` MEDIUMINT,
`col193` TINYINT,
`col194` MEDIUMTEXT,
`col195` DATE,
`col196` TIME,
`col197` YEAR,
`col198` CHAR (206),
KEY `idx0` (`col39`,`col23`)
)engine=innodb ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=1;
--#
-- source: suite/innodb_zip/t/bug36169.test:571
DROP TABLE IF EXISTS `table4`;
--#
-- source: suite/innodb_zip/t/bug36169.test:573
CREATE TABLE IF NOT EXISTS `table4`
(`col0` VARCHAR (60),
`col1` NUMERIC,
`col2` LONGTEXT,
`col3` MEDIUMTEXT,
`col4` LONGTEXT,
`col5` LONGBLOB,
`col6` LONGBLOB,
`col7` DATETIME,
`col8` TINYTEXT,
`col9` BLOB,
`col10` BOOL,
`col11` BIGINT,
`col12` TEXT,
`col13` VARCHAR (213),
`col14` TINYBLOB,
`col15` BOOL,
`col16` MEDIUMTEXT,
`col17` DOUBLE,
`col18` TEXT,
`col19` BLOB,
`col20` SET ('test1','test2','test3'),
`col21` TINYINT,
`col22` DATETIME,
`col23` TINYINT,
`col24` ENUM ('test1','test2','test3'),
`col25` REAL,
`col26` BOOL,
`col27` FLOAT,
`col28` LONGBLOB,
`col29` DATETIME,
`col30` FLOAT,
`col31` SET ('test1','test2','test3'),
`col32` LONGBLOB,
`col33` NUMERIC,
`col34` YEAR,
`col35` VARCHAR (146),
`col36` BIGINT,
`col37` DATETIME,
`col38` DATE,
`col39` SET ('test1','test2','test3'),
`col40` CHAR (112),
`col41` FLOAT,
`col42` YEAR,
`col43` TIME,
`col44` DOUBLE,
`col45` NUMERIC,
`col46` FLOAT,
`col47` DECIMAL,
`col48` BIGINT,
`col49` DECIMAL,
`col50` YEAR,
`col51` MEDIUMTEXT,
`col52` LONGBLOB,
`col53` SET ('test1','test2','test3'),
`col54` BLOB,
`col55` FLOAT,
`col56` REAL,
`col57` REAL,
`col58` TEXT,
`col59` MEDIUMBLOB,
`col60` INT,
`col61` INT,
`col62` DATE,
`col63` TEXT,
`col64` DATE,
`col65` ENUM ('test1','test2','test3'),
`col66` DOUBLE PRECISION,
`col67` TINYTEXT,
`col68` TINYBLOB,
`col69` FLOAT,
`col70` BLOB,
`col71` DATETIME,
`col72` DOUBLE,
`col73` LONGTEXT,
`col74` TIME,
`col75` DATETIME,
`col76` VARCHAR (122),
`col77` MEDIUMTEXT,
`col78` MEDIUMTEXT,
`col79` BOOL,
`col80` LONGTEXT,
`col81` TINYTEXT,
`col82` NUMERIC,
`col83` DOUBLE PRECISION,
`col84` DATE,
`col85` YEAR,
`col86` BLOB,
`col87` TINYTEXT,
`col88` DOUBLE PRECISION,
`col89` MEDIUMINT,
`col90` MEDIUMTEXT,
`col91` NUMERIC,
`col92` DATETIME,
`col93` NUMERIC,
`col94` SET ('test1','test2','test3'),
`col95` TINYTEXT,
`col96` SET ('test1','test2','test3'),
`col97` YEAR,
`col98` MEDIUMINT,
`col99` TEXT,
`col100` TEXT,
`col101` TIME,
`col102` VARCHAR (225),
`col103` TINYTEXT,
`col104` TEXT,
`col105` MEDIUMTEXT,
`col106` TINYINT,
`col107` TEXT,
`col108` LONGBLOB,
`col109` LONGTEXT,
`col110` TINYTEXT,
`col111` CHAR (56),
`col112` YEAR,
`col113` ENUM ('test1','test2','test3'),
`col114` TINYBLOB,
`col115` DATETIME,
`col116` DATE,
`col117` TIME,
`col118` MEDIUMTEXT,
`col119` DOUBLE PRECISION,
`col120` FLOAT,
`col121` TIMESTAMP,
`col122` MEDIUMINT,
`col123` YEAR,
`col124` DATE,
`col125` TEXT,
`col126` FLOAT,
`col127` TINYTEXT,
`col128` BOOL,
`col129` NUMERIC,
`col130` TIMESTAMP,
`col131` INT,
`col132` MEDIUMBLOB,
KEY `idx0` (`col130`),
KEY `idx1` (`col30`,`col55`,`col19`(31)),
KEY `idx2` (`col104`(186)),
KEY `idx3` (`col131`),
KEY `idx4` (`col64`,`col93`,`col2`(11)),
KEY `idx5` (`col34`,`col121`,`col22`),
KEY `idx6` (`col33`,`col55`,`col83`),
KEY `idx7` (`col17`,`col87`(245),`col99`(17)),
KEY `idx8` (`col65`,`col120`),
KEY `idx9` (`col82`),
KEY `idx10` (`col9`(72)),
KEY `idx11` (`col88`),
KEY `idx12` (`col128`,`col9`(200),`col71`,`col66`),
KEY `idx13` (`col77`(126)),
KEY `idx14` (`col105`(26),`col13`,`col117`),
KEY `idx15` (`col4`(246),`col130`,`col115`,`col3`(141))
)engine=innodb ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=1;
--#
-- source: suite/innodb_zip/t/bug36169.test:726
DROP TABLE IF EXISTS `table5`;
--#
-- source: suite/innodb_zip/t/bug36169.test:728
CREATE TABLE IF NOT EXISTS `table5`
(`col0` MEDIUMTEXT,
`col1` VARCHAR (90),
`col2` TINYTEXT,
`col3` TIME,
`col4` BOOL,
`col5` TINYTEXT,
`col6` BOOL,
`col7` TIMESTAMP,
`col8` TINYBLOB,
`col9` TINYINT,
`col10` YEAR,
`col11` SET ('test1','test2','test3'),
`col12` TEXT,
`col13` CHAR (248),
`col14` BIGINT,
`col15` TEXT,
`col16` TINYINT,
`col17` NUMERIC,
`col18` SET ('test1','test2','test3'),
`col19` LONGBLOB,
`col20` FLOAT,
`col21` INT,
`col22` TEXT,
`col23` BOOL,
`col24` DECIMAL,
`col25` DOUBLE PRECISION,
`col26` FLOAT,
`col27` TINYBLOB,
`col28` NUMERIC,
`col29` MEDIUMBLOB,
`col30` DATE,
`col31` LONGTEXT,
`col32` DATE,
`col33` FLOAT,
`col34` BIGINT,
`col35` TINYTEXT,
`col36` MEDIUMTEXT,
`col37` TIME,
`col38` INT,
`col39` TINYINT,
`col40` SET ('test1','test2','test3'),
`col41` CHAR (130),
`col42` SMALLINT,
`col43` INT,
`col44` MEDIUMTEXT,
`col45` VARCHAR (126),
`col46` INT,
`col47` DOUBLE PRECISION,
`col48` BIGINT,
`col49` MEDIUMTEXT,
`col50` TINYBLOB,
`col51` MEDIUMINT,
`col52` TEXT,
`col53` VARCHAR (208),
`col54` VARCHAR (207),
`col55` NUMERIC,
`col56` DATETIME,
`col57` ENUM ('test1','test2','test3'),
`col58` NUMERIC,
`col59` TINYBLOB,
`col60` VARCHAR (73),
`col61` MEDIUMTEXT,
`col62` TINYBLOB,
`col63` DATETIME,
`col64` NUMERIC,
`col65` MEDIUMINT,
`col66` DATETIME,
`col67` NUMERIC,
`col68` TINYINT,
`col69` VARCHAR (58),
`col70` DECIMAL,
`col71` MEDIUMTEXT,
`col72` DATE,
`col73` TIME,
`col74` DOUBLE PRECISION,
`col75` DECIMAL,
`col76` MEDIUMBLOB,
`col77` REAL,
`col78` YEAR,
`col79` YEAR,
`col80` LONGBLOB,
`col81` BLOB,
`col82` BIGINT,
`col83` ENUM ('test1','test2','test3'),
`col84` NUMERIC,
`col85` SET ('test1','test2','test3'),
`col86` MEDIUMTEXT,
`col87` LONGBLOB,
`col88` TIME,
`col89` ENUM ('test1','test2','test3'),
`col90` DECIMAL,
`col91` FLOAT,
`col92` DATETIME,
`col93` TINYTEXT,
`col94` TIMESTAMP,
`col95` TIMESTAMP,
`col96` TEXT,
`col97` REAL,
`col98` VARCHAR (198),
`col99` TIME,
`col100` TINYINT,
`col101` BIGINT,
`col102` LONGBLOB,
`col103` LONGBLOB,
`col104` MEDIUMINT,
`col105` MEDIUMTEXT,
`col106` TIMESTAMP,
`col107` SMALLINT,
`col108` NUMERIC,
`col109` DECIMAL,
`col110` FLOAT,
`col111` DECIMAL,
`col112` REAL,
`col113` TINYTEXT,
`col114` FLOAT,
`col115` VARCHAR (7),
`col116` LONGTEXT,
`col117` DATE,
`col118` BIGINT,
`col119` TEXT,
`col120` BIGINT,
`col121` BLOB,
`col122` CHAR (110),
`col123` NUMERIC,
`col124` MEDIUMBLOB,
`col125` NUMERIC,
`col126` NUMERIC,
`col127` BOOL,
`col128` TIME,
`col129` TINYBLOB,
`col130` TINYBLOB,
`col131` DATE,
`col132` INT,
`col133` VARCHAR (123),
`col134` CHAR (238),
`col135` VARCHAR (225),
`col136` LONGTEXT,
`col137` LONGBLOB,
`col138` REAL,
`col139` TINYBLOB,
`col140` DATETIME,
`col141` TINYTEXT,
`col142` LONGBLOB,
`col143` BIGINT,
`col144` VARCHAR (236),
`col145` TEXT,
`col146` YEAR,
`col147` DECIMAL,
`col148` TEXT,
`col149` MEDIUMBLOB,
`col150` TINYINT,
`col151` BOOL,
`col152` VARCHAR (72),
`col153` INT,
`col154` VARCHAR (165),
`col155` TINYINT,
`col156` MEDIUMTEXT,
`col157` DOUBLE PRECISION,
`col158` TIME,
`col159` MEDIUMBLOB,
`col160` LONGBLOB,
`col161` DATETIME,
`col162` DOUBLE PRECISION,
`col163` BLOB,
`col164` ENUM ('test1','test2','test3'),
`col165` TIMESTAMP,
`col166` DATE,
`col167` TINYBLOB,
`col168` TINYBLOB,
`col169` LONGBLOB,
`col170` DATETIME,
`col171` BIGINT,
`col172` VARCHAR (30),
`col173` LONGTEXT,
`col174` TIME,
`col175` FLOAT,
KEY `idx0` (`col16`,`col156`(139),`col97`,`col120`),
KEY `idx1` (`col24`,`col0`(108)),
KEY `idx2` (`col117`,`col173`(34),`col132`,`col82`),
KEY `idx3` (`col2`(86)),
KEY `idx4` (`col2`(43)),
KEY `idx5` (`col83`,`col35`(87),`col111`),
KEY `idx6` (`col6`,`col134`,`col92`),
KEY `idx7` (`col56`),
KEY `idx8` (`col30`,`col53`,`col129`(66)),
KEY `idx9` (`col53`,`col113`(211),`col32`,`col15`(75)),
KEY `idx10` (`col34`),
KEY `idx11` (`col126`),
KEY `idx12` (`col24`)
)engine=innodb ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=1;
--#
-- source: suite/innodb_zip/t/bug36169.test:921
DROP TABLE IF EXISTS `table6`;
--#
-- source: suite/innodb_zip/t/bug36169.test:924
CREATE TABLE IF NOT EXISTS `table6`
(`col0` ENUM ('test1','test2','test3'),
`col1` MEDIUMBLOB,
`col2` MEDIUMBLOB,
`col3` DATETIME,
`col4` DATE,
`col5` YEAR,
`col6` REAL,
`col7` NUMERIC,
`col8` MEDIUMBLOB,
`col9` TEXT,
`col10` TIMESTAMP,
`col11` DOUBLE,
`col12` DOUBLE,
`col13` SMALLINT,
`col14` TIMESTAMP,
`col15` DECIMAL,
`col16` DATE,
`col17` TEXT,
`col18` LONGBLOB,
`col19` BIGINT,
`col20` FLOAT,
`col21` DATETIME,
`col22` TINYINT,
`col23` MEDIUMBLOB,
`col24` SET ('test1','test2','test3'),
`col25` TIME,
`col26` TEXT,
`col27` LONGTEXT,
`col28` BIGINT,
`col29` REAL,
`col30` YEAR,
`col31` MEDIUMBLOB,
`col32` MEDIUMINT,
`col33` FLOAT,
`col34` TEXT,
`col35` DATE,
`col36` TIMESTAMP,
`col37` REAL,
`col38` BLOB,
`col39` BLOB,
`col40` BLOB,
`col41` TINYBLOB,
`col42` INT,
`col43` TINYINT,
`col44` REAL,
`col45` BIGINT,
`col46` TIMESTAMP,
`col47` BLOB,
`col48` ENUM ('test1','test2','test3'),
`col49` BOOL,
`col50` CHAR (109),
`col51` DOUBLE,
`col52` DOUBLE PRECISION,
`col53` ENUM ('test1','test2','test3'),
`col54` FLOAT,
`col55` DOUBLE PRECISION,
`col56` CHAR (166),
`col57` TEXT,
`col58` TIME,
`col59` DECIMAL,
`col60` TEXT,
`col61` ENUM ('test1','test2','test3'),
`col62` LONGTEXT,
`col63` YEAR,
`col64` DOUBLE,
`col65` CHAR (87),
`col66` DATE,
`col67` BOOL,
`col68` MEDIUMBLOB,
`col69` DATETIME,
`col70` DECIMAL,
`col71` TIME,
`col72` REAL,
`col73` LONGTEXT,
`col74` BLOB,
`col75` REAL,
`col76` INT,
`col77` INT,
`col78` FLOAT,
`col79` DOUBLE,
`col80` MEDIUMINT,
`col81` ENUM ('test1','test2','test3'),
`col82` VARCHAR (221),
`col83` BIGINT,
`col84` TINYINT,
`col85` BIGINT,
`col86` FLOAT,
`col87` MEDIUMBLOB,
`col88` CHAR (126),
`col89` MEDIUMBLOB,
`col90` DATETIME,
`col91` TINYINT,
`col92` DOUBLE,
`col93` NUMERIC,
`col94` DATE,
`col95` BLOB,
`col96` DATETIME,
`col97` TIME,
`col98` LONGBLOB,
`col99` INT,
`col100` SET ('test1','test2','test3'),
`col101` TINYBLOB,
`col102` INT,
`col103` MEDIUMBLOB,
`col104` MEDIUMTEXT,
`col105` FLOAT,
`col106` TINYBLOB,
`col107` VARCHAR (26),
`col108` TINYINT,
`col109` TIME,
`col110` TINYBLOB,
`col111` LONGBLOB,
`col112` TINYTEXT,
`col113` FLOAT,
`col114` TINYINT,
`col115` NUMERIC,
`col116` TIME,
`col117` SET ('test1','test2','test3'),
`col118` DATE,
`col119` SMALLINT,
`col120` BLOB,
`col121` TINYTEXT,
`col122` REAL,
`col123` YEAR,
`col124` REAL,
`col125` BOOL,
`col126` BLOB,
`col127` REAL,
`col128` MEDIUMBLOB,
`col129` TIMESTAMP,
`col130` LONGBLOB,
`col131` MEDIUMBLOB,
`col132` YEAR,
`col133` YEAR,
`col134` INT,
`col135` MEDIUMINT,
`col136` MEDIUMINT,
`col137` TINYTEXT,
`col138` TINYBLOB,
`col139` BLOB,
`col140` SET ('test1','test2','test3'),
`col141` ENUM ('test1','test2','test3'),
`col142` ENUM ('test1','test2','test3'),
`col143` TINYTEXT,
`col144` DATETIME,
`col145` TEXT,
`col146` DOUBLE PRECISION,
`col147` DECIMAL,
`col148` MEDIUMTEXT,
`col149` TINYTEXT,
`col150` SET ('test1','test2','test3'),
`col151` MEDIUMTEXT,
`col152` CHAR (126),
`col153` DOUBLE,
`col154` CHAR (243),
`col155` SET ('test1','test2','test3'),
`col156` SET ('test1','test2','test3'),
`col157` DATETIME,
`col158` DOUBLE,
`col159` NUMERIC,
`col160` DECIMAL,
`col161` FLOAT,
`col162` LONGBLOB,
`col163` LONGTEXT,
`col164` INT,
`col165` TIME,
`col166` CHAR (27),
`col167` VARCHAR (63),
`col168` TEXT,
`col169` TINYBLOB,
`col170` TINYBLOB,
`col171` ENUM ('test1','test2','test3'),
`col172` INT,
`col173` TIME,
`col174` DECIMAL,
`col175` DOUBLE,
`col176` MEDIUMBLOB,
`col177` LONGBLOB,
`col178` CHAR (43),
KEY `idx0` (`col131`(219)),
KEY `idx1` (`col67`,`col122`,`col59`,`col87`(33)),
KEY `idx2` (`col83`,`col42`,`col57`(152)),
KEY `idx3` (`col106`(124)),
KEY `idx4` (`col173`,`col80`,`col165`,`col89`(78)),
KEY `idx5` (`col174`,`col145`(108),`col23`(228),`col141`),
KEY `idx6` (`col157`,`col140`),
KEY `idx7` (`col130`(188),`col15`),
KEY `idx8` (`col52`),
KEY `idx9` (`col144`),
KEY `idx10` (`col155`),
KEY `idx11` (`col62`(230),`col1`(109)),
KEY `idx12` (`col151`(24),`col95`(85)),
KEY `idx13` (`col114`),
KEY `idx14` (`col42`,`col98`(56),`col146`),
KEY `idx15` (`col147`,`col39`(254),`col35`),
KEY `idx16` (`col79`),
KEY `idx17` (`col65`),
KEY `idx18` (`col149`(165),`col168`(119),`col32`,`col117`),
KEY `idx19` (`col64`),
KEY `idx20` (`col93`),
KEY `idx21` (`col64`,`col113`,`col104`(182)),
KEY `idx22` (`col52`,`col111`(189)),
KEY `idx23` (`col45`),
KEY `idx24` (`col154`,`col107`,`col110`(159)),
KEY `idx25` (`col149`(1),`col87`(131)),
KEY `idx26` (`col58`,`col115`,`col63`),
KEY `idx27` (`col95`(9),`col0`,`col87`(113)),
KEY `idx28` (`col92`,`col130`(1)),
KEY `idx29` (`col151`(129),`col137`(254),`col13`),
KEY `idx30` (`col49`),
KEY `idx31` (`col28`),
KEY `idx32` (`col83`,`col146`),
KEY `idx33` (`col155`,`col90`,`col17`(245)),
KEY `idx34` (`col174`,`col169`(44),`col107`),
KEY `idx35` (`col113`),
KEY `idx36` (`col52`),
KEY `idx37` (`col16`,`col120`(190)),
KEY `idx38` (`col28`),
KEY `idx39` (`col131`(165)),
KEY `idx40` (`col135`,`col26`(86)),
KEY `idx41` (`col69`,`col94`),
KEY `idx42` (`col105`,`col151`(38),`col97`),
KEY `idx43` (`col88`),
KEY `idx44` (`col176`(100),`col42`,`col73`(189),`col94`),
KEY `idx45` (`col2`(27),`col27`(116))
)engine=innodb ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=1;
--#
-- source: suite/innodb_zip/t/bug36169.test:1152
DROP TABLE IF EXISTS table0;
--#
-- source: suite/innodb_zip/t/bug36169.test:1154
DROP TABLE IF EXISTS table2;
--#
-- source: suite/innodb_zip/t/bug36169.test:1155
DROP TABLE IF EXISTS table3;
--#
-- source: suite/innodb_zip/t/bug36169.test:1156
DROP TABLE IF EXISTS table4;
--#
-- source: suite/innodb_zip/t/bug36169.test:1157
DROP TABLE IF EXISTS table5;
--#
-- source: suite/innodb_zip/t/bug36169.test:1158
DROP TABLE IF EXISTS table6;
--#
-- source: suite/innodb_zip/t/bug36172.test:23
CREATE TABLE `table0` (   `col0` tinyint(1) DEFAULT NULL,   `col1` tinyint(1) DEFAULT NULL,   `col2` tinyint(4) DEFAULT NULL,   `col3` date DEFAULT NULL,   `col4` time DEFAULT NULL,   `col5` set('test1','test2','test3') DEFAULT NULL,   `col6` time DEFAULT NULL,   `col7` text,   `col8` decimal(10,0) DEFAULT NULL,   `col9` set('test1','test2','test3') DEFAULT NULL,   `col10` float DEFAULT NULL,   `col11` double DEFAULT NULL,   `col12` enum('test1','test2','test3') DEFAULT NULL,   `col13` tinyblob,   `col14` year(4) DEFAULT NULL,   `col15` set('test1','test2','test3') DEFAULT NULL,   `col16` decimal(10,0) DEFAULT NULL,   `col17` decimal(10,0) DEFAULT NULL,   `col18` blob,   `col19` datetime DEFAULT NULL,   `col20` double DEFAULT NULL,   `col21` decimal(10,0) DEFAULT NULL,   `col22` datetime DEFAULT NULL,   `col23` decimal(10,0) DEFAULT NULL,   `col24` decimal(10,0) DEFAULT NULL,   `col25` longtext,   `col26` tinyblob,   `col27` time DEFAULT NULL,   `col28` tinyblob,   `col29` enum('test1','test2','test3') DEFAULT NULL,   `col30` smallint(6) DEFAULT NULL,   `col31` double DEFAULT NULL,   `col32` float DEFAULT NULL,   `col33` char(175) DEFAULT NULL,   `col34` tinytext,   `col35` tinytext,   `col36` tinyblob,   `col37` tinyblob,   `col38` tinytext,   `col39` mediumblob,   `col40` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,   `col41` double DEFAULT NULL,   `col42` smallint(6) DEFAULT NULL,   `col43` longblob,   `col44` varchar(80) DEFAULT NULL,   `col45` mediumtext,   `col46` decimal(10,0) DEFAULT NULL,   `col47` bigint(20) DEFAULT NULL,   `col48` date DEFAULT NULL,   `col49` tinyblob,   `col50` date DEFAULT NULL,   `col51` tinyint(1) DEFAULT NULL,   `col52` mediumint(9) DEFAULT NULL,   `col53` float DEFAULT NULL,   `col54` tinyblob,   `col55` longtext,   `col56` smallint(6) DEFAULT NULL,   `col57` enum('test1','test2','test3') DEFAULT NULL,   `col58` datetime DEFAULT NULL,   `col59` mediumtext,   `col60` varchar(232) DEFAULT NULL,   `col61` decimal(10,0) DEFAULT NULL,   `col62` year(4) DEFAULT NULL,   `col63` smallint(6) DEFAULT NULL,   `col64` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00',   `col65` blob,   `col66` longblob,   `col67` int(11) DEFAULT NULL,   `col68` longtext,   `col69` enum('test1','test2','test3') DEFAULT NULL,   `col70` int(11) DEFAULT NULL,   `col71` time DEFAULT NULL,   `col72` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00',   `col73` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00',   `col74` varchar(170) DEFAULT NULL,   `col75` set('test1','test2','test3') DEFAULT NULL,   `col76` tinyblob,   `col77` bigint(20) DEFAULT NULL,   `col78` decimal(10,0) DEFAULT NULL,   `col79` datetime DEFAULT NULL,   `col80` year(4) DEFAULT NULL,   `col81` decimal(10,0) DEFAULT NULL,   `col82` longblob,   `col83` text,   `col84` char(83) DEFAULT NULL,   `col85` decimal(10,0) DEFAULT NULL,   `col86` float DEFAULT NULL,   `col87` int(11) DEFAULT NULL,   `col88` varchar(145) DEFAULT NULL,   `col89` date DEFAULT NULL,   `col90` decimal(10,0) DEFAULT NULL,   `col91` decimal(10,0) DEFAULT NULL,   `col92` mediumblob,   `col93` time DEFAULT NULL,   KEY `idx0` (`col69`,`col90`,`col8`),   KEY `idx1` (`col60`),   KEY `idx2` (`col60`,`col70`,`col74`),   KEY `idx3` (`col22`,`col32`,`col72`,`col30`),   KEY `idx4` (`col29`),   KEY `idx5` (`col19`,`col45`(143)),   KEY `idx6` (`col46`,`col48`,`col5`,`col39`(118)),   KEY `idx7` (`col48`,`col61`),   KEY `idx8` (`col93`),   KEY `idx9` (`col31`),   KEY `idx10` (`col30`,`col21`),   KEY `idx11` (`col67`),   KEY `idx12` (`col44`,`col6`,`col8`,`col38`(226)),   KEY `idx13` (`col71`,`col41`,`col15`,`col49`(88)),   KEY `idx14` (`col78`),   KEY `idx15` (`col63`,`col67`,`col64`),   KEY `idx16` (`col17`,`col86`),   KEY `idx17` (`col77`,`col56`,`col10`,`col55`(24)),   KEY `idx18` (`col62`),   KEY `idx19` (`col31`,`col57`,`col56`,`col53`),   KEY `idx20` (`col46`),   KEY `idx21` (`col83`(54)),   KEY `idx22` (`col51`,`col7`(120)),   KEY `idx23` (`col7`(163),`col31`,`col71`,`col14`) ) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=2;
--#
-- source: suite/innodb_zip/t/bug36172.test:25
insert ignore into `table0` set  `col23` = 7887371.5084383683, `col24` = 4293854615.6906948000, `col25` = 'vitalist', `col26` = 'widespread', `col27` = '3570490', `col28` = 'habitual', `col30` = -5471, `col31` = 4286985783.6771750000, `col32` = 6354540.9826654866, `col33` = 'defoliation', `col34` = 'logarithms', `col35` = 'tegument\'s', `col36` = 'scouting\'s', `col37` = 'intermittency', `col38` = 'elongates', `col39` = 'prophecies', `col40` = '20560103035939', `col41` = 4292809130.0544143000, `col42` = 22057, `col43` = 'Hess\'s', `col44` = 'bandstand', `col45` = 'phenylketonuria', `col46` = 6338767.4018677324, `col47` = 5310247, `col48` = '12592418', `col49` = 'churchman\'s', `col50` = '32226125', `col51` = -58, `col52` = -6207968, `col53` = 1244839.3255104220, `col54` = 'robotized', `col55` = 'monotonous', `col56` = -26909, `col58` = '20720107023550', `col59` = 'suggestiveness\'s', `col60` = 'gemology', `col61` = 4287800670.2229986000, `col62` = '1944', `col63` = -16827, `col64` = '20700107212324', `col65` = 'Nicolais', `col66` = 'apteryx', `col67` = 6935317, `col68` = 'stroganoff', `col70` = 3316430, `col71` = '3277608', `col72` = '19300511045918', `col73` = '20421201003327', `col74` = 'attenuant', `col75` = '15173', `col76` = 'upstroke\'s', `col77` = 8118987, `col78` = 6791516.2735374002, `col79` = '20780701144624', `col80` = '2134', `col81` = 4290682351.3127537000, `col82` = 'unexplainably', `col83` = 'Storm', `col84` = 'Greyso\'s', `col85` = 4289119212.4306774000, `col86` = 7617575.8796655172, `col87` = -6325335, `col88` = 'fondue\'s', `col89` = '40608940', `col90` = 1659421.8093508712, `col91` = 8346904.6584368423, `col92` = 'reloads', `col93` = '5188366';
--#
-- source: suite/innodb_zip/t/bug36172.test:26
CHECK TABLE table0 EXTENDED;
--#
-- source: suite/innodb_zip/t/bug36172.test:27
INSERT IGNORE INTO `table0` SET `col19` = '19940127002709', `col20` = 2383927.9055146948, `col21` = 4293243420.5621204000, `col22` = '20511211123705', `col23` = 4289899778.6573381000, `col24` = 4293449279.0540481000, `col25` = 'emphysemic', `col26` = 'dentally', `col27` = '2347406', `col28` = 'eruct', `col30` = 1222, `col31` = 4294372994.9941406000, `col32` = 4291385574.1173744000, `col33` = 'borrowing\'s', `col34` = 'septics', `col35` = 'ratter\'s', `col36` = 'Kaye', `col37` = 'Florentia', `col38` = 'allium', `col39` = 'barkeep', `col40` = '19510407003441', `col41` = 4293559200.4215522000, `col42` = 22482, `col43` = 'decussate', `col44` = 'Brom\'s', `col45` = 'violated', `col46` = 4925506.4635456400, `col47` = 930549, `col48` = '51296066', `col49` = 'voluminously', `col50` = '29306676', `col51` = -88, `col52` = -2153690, `col53` = 4290250202.1464887000, `col54` = 'expropriation', `col55` = 'Aberdeen\'s', `col56` = 20343, `col58` = '19640415171532', `col59` = 'extern', `col60` = 'Ubana', `col61` = 4290487961.8539081000, `col62` = '2147', `col63` = -24271, `col64` = '20750801194548', `col65` = 'Cunaxa\'s', `col66` = 'pasticcio', `col67` = 2795817, `col68` = 'Indore\'s', `col70` = 6864127, `col71` = '1817832', `col72` = '20540506114211', `col73` = '20040101012300', `col74` = 'rationalized', `col75` = '45522', `col76` = 'indene', `col77` = -6964559, `col78` = 4247535.5266884370, `col79` = '20720416124357', `col80` = '2143', `col81` = 4292060102.4466386000, `col82` = 'striving', `col83` = 'boneblack\'s', `col84` = 'redolent', `col85` = 6489697.9009369183, `col86` = 4287473465.9731131000, `col87` = 7726015, `col88` = 'perplexed', `col89` = '17153791', `col90` = 5478587.1108127078, `col91` = 4287091404.7004304000, `col92` = 'Boulez\'s', `col93` = '2931278';
--#
-- source: suite/innodb_zip/t/bug36172.test:29
DROP TABLE table0;
--#
-- source: suite/innodb_zip/t/bug52745.test:10
CREATE TABLE bug52745 (
  a2 int(10) unsigned DEFAULT NULL,
  col37 time DEFAULT NULL,
  col38 char(229) CHARACTER SET utf8mb3 DEFAULT NULL,
  col39 text,
  col40 timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  col41 int(10) unsigned DEFAULT NULL,
  col42 varchar(248) CHARACTER SET utf8mb3 DEFAULT NULL,
  col43 smallint(5) unsigned zerofill DEFAULT NULL,
  col44 varchar(150) CHARACTER SET utf8mb3 DEFAULT NULL,
  col45 float unsigned zerofill DEFAULT NULL,
  col46 binary(1) DEFAULT NULL,
  col47 tinyint(4) DEFAULT NULL,
  col48 tinyint(1) DEFAULT NULL,
  col49 timestamp NOT NULL DEFAULT '0000-00-00 00:00:00',
  col50 binary(1) DEFAULT NULL,
  col51 double unsigned zerofill DEFAULT NULL,
  col52 int(10) unsigned DEFAULT NULL,
  col53 time DEFAULT NULL,
  col54 double unsigned DEFAULT NULL,
  col55 time DEFAULT NULL,
  col56 mediumtext CHARACTER SET latin2,
  col57 blob,
  col58 decimal(52,16) unsigned zerofill NOT NULL DEFAULT '000000000000000000000000000000000000.0000000000000000',
  col59 binary(1) DEFAULT NULL,
  col60 longblob,
  col61 time DEFAULT NULL,
  col62 longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_persian_ci,
  col63 timestamp NOT NULL DEFAULT '0000-00-00 00:00:00',
  col64 int(10) unsigned DEFAULT NULL,
  col65 date DEFAULT NULL,
  col66 timestamp NOT NULL DEFAULT '0000-00-00 00:00:00',
  col67 binary(1) DEFAULT NULL,
  col68 tinyblob,
  col69 date DEFAULT NULL,
  col70 tinyint(3) unsigned zerofill DEFAULT NULL,
  col71 varchar(44) CHARACTER SET utf8mb3 DEFAULT NULL,
  col72 datetime DEFAULT NULL,
  col73 smallint(5) unsigned zerofill DEFAULT NULL,
  col74 longblob,
  col75 bit(34) DEFAULT NULL,
  col76 float unsigned zerofill DEFAULT NULL,
  col77 year DEFAULT NULL,
  col78 tinyint(3) unsigned DEFAULT NULL,
  col79 set('msfheowh','tbpxbgf','by','wahnrjw','myqfasxz','rsokyumrt') CHARACTER SET latin2 DEFAULT NULL,
  col80 datetime DEFAULT NULL,
  col81 smallint(6) DEFAULT NULL,
  col82 enum('xtaurnqfqz','rifrse','kuzwpbvb','niisabk','zxavro','rbvasv','','uulrfaove','','') DEFAULT NULL,
  col83 bigint(20) unsigned zerofill DEFAULT NULL,
  col84 float unsigned zerofill DEFAULT NULL,
  col85 double DEFAULT NULL,
  col86 enum('ylannv','','vlkhycqc','snke','cxifustp','xiaxaswzp','oxl') CHARACTER SET latin1 COLLATE latin1_german2_ci DEFAULT NULL,
  col87 varbinary(221) DEFAULT NULL,
  col88 double unsigned DEFAULT NULL,
  col89 float unsigned zerofill DEFAULT NULL,
  col90 tinyblob
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=1;
--#
-- source: suite/innodb_zip/t/bug52745.test:68
SET sql_mode = (SELECT replace(@@sql_mode,'NO_ZERO_DATE',''));
--#
-- source: suite/innodb_zip/t/bug52745.test:69
INSERT IGNORE INTO bug52745 SET
col40='0000-00-00 00:00:00',
col51=16547,
col53='7711484',
col54=-28604,
col55='7112612',
col56='wakefulness\'',
col57=repeat('absorbefacient\'',106),
col58=11027,
col59='AM09gW7',
col60=repeat('Noelani\'',16),
col61='2520576',
col62='substitutiv',
col63='19950106155112',
col64=-12038,
col65='86238806',
col66='19600719080256',
col68=repeat('Sagittarius\'',54),
col69='38943902',
col70=1232,
col71='Elora\'',
col74=repeat('zipp',11),
col75='0',
col76=23254,
col78=13247,
col79='56219',
col80='20500609035724',
col81=11632,
col82=7,
col84=-23863,
col85=6341,
col87='HZdkf.4 s7t,5Rmq	8so fmr,ruGLUG25TrtI.yQ	2SuHq0ML7rw7.4 b2yf2E5TJxOtBBZImezDnzpj,uPYfznnEUDN1e9aQoO 2DsplB7TFWy	oQJ br  HLF :F,eQ p4i1oWsr lL3PG,hjCz6hYqN h1QTjLCjrv:QCdSzpYBibJAtZCxLOk3l6Blsh.W',
col88=16894,
col89=6161,
col90=repeat('gale',48);
--#
-- source: suite/innodb_zip/t/bug52745.test:108
DROP TABLE bug52745;
--#
-- source: suite/innodb_zip/t/bug53591.test:13
ALTER TABLE bug53591 ADD PRIMARY KEY(a(220));
--#
-- source: suite/innodb_zip/t/bug53591.test:17
DROP TABLE bug53591;
--#
-- source: suite/innodb_zip/t/bug56680.test:9
SET @transaction_isolation_orig = @@transaction_isolation;
--#
-- source: suite/innodb_zip/t/bug56680.test:10
SET @innodb_file_per_table_orig = @@innodb_file_per_table;
--#
-- source: suite/innodb_zip/t/bug56680.test:23
CREATE TABLE bug56680(
       a INT AUTO_INCREMENT PRIMARY KEY,
       b CHAR(1),
       c INT,
       INDEX(b))
ENGINE=InnoDB STATS_PERSISTENT=0;
--#
-- source: suite/innodb_zip/t/bug56680.test:30
INSERT INTO bug56680 VALUES(0,'x',1);
--#
-- source: suite/innodb_zip/t/bug56680.test:32
SELECT b FROM bug56680;
--#
-- source: suite/innodb_zip/t/bug56680.test:37
UPDATE bug56680 SET b='X';
--#
-- source: suite/innodb_zip/t/bug56680.test:44
SELECT * FROM bug56680;
--#
-- source: suite/innodb_zip/t/bug56680.test:62
INSERT INTO bug56680 SELECT 0,b,c FROM bug56680;
--#
-- source: suite/innodb_zip/t/bug56680.test:75
SELECT b FROM bug56680 LIMIT 2;
--#
-- source: suite/innodb_zip/t/bug56680.test:80
DELETE FROM bug56680 WHERE a=1;
--#
-- source: suite/innodb_zip/t/bug56680.test:82
INSERT INTO bug56680 VALUES(1,'X',1);
--#
-- source: suite/innodb_zip/t/bug56680.test:85
SELECT b FROM bug56680 LIMIT 3;
--#
-- source: suite/innodb_zip/t/bug56680.test:89
CHECK TABLE bug56680;
--#
-- source: suite/innodb_zip/t/bug56680.test:111
SELECT HEX(b) FROM bug56680_2 LIMIT 2;
--#
-- source: suite/innodb_zip/t/bug56680.test:112
DELETE FROM bug56680_2 WHERE a=1;
--#
-- source: suite/innodb_zip/t/bug56680.test:114
INSERT INTO bug56680_2 VALUES(1,'SS',1);
--#
-- source: suite/innodb_zip/t/bug56680.test:117
SELECT HEX(b) FROM bug56680_2 LIMIT 3;
--#
-- source: suite/innodb_zip/t/bug56680.test:118
CHECK TABLE bug56680_2;
--#
-- source: suite/innodb_zip/t/bug56680.test:121
ALTER TABLE bug56680_2 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=1;
--#
-- source: suite/innodb_zip/t/bug56680.test:132
DROP TABLE bug56680_2;
--#
-- source: suite/innodb_zip/t/bug56680.test:133
DROP TABLE bug56680;
--#
-- source: suite/innodb_zip/t/cmp_drop_table.test:8
create table t1(a text) engine=innodb key_block_size=8;
--#
-- source: suite/innodb_zip/t/cmp_drop_table.test:16
insert into t1 values(repeat('abcdefghijklmnopqrstuvwxyz',100));
--#
-- source: suite/innodb_zip/t/cmp_drop_table.test:32
create table t2(a text) engine=innodb;
--#
-- source: suite/innodb_zip/t/cmp_drop_table.test:39
insert into t2 values(repeat('abcdefghijklmnopqrstuvwxyz',1000));
--#
-- source: suite/innodb_zip/t/cmp_per_index.test:11
select @@global.innodb_log_compressed_pages into @save_innodb_log_compressed_pages;
--#
-- source: suite/innodb_zip/t/cmp_per_index.test:21
SELECT * FROM information_schema.innodb_cmp_per_index_reset;
--#
-- source: suite/innodb_zip/t/cmp_per_index.test:26
SELECT * FROM information_schema.innodb_cmp_per_index;
--#
-- source: suite/innodb_zip/t/cmp_per_index.test:29
CREATE TABLE t (
	a INT,
	b VARCHAR(512),
	c VARCHAR(16),
	PRIMARY KEY (a),
	INDEX (b(512)),
	INDEX (c(16))
) charset latin1 ENGINE=INNODB KEY_BLOCK_SIZE=2;
--#
-- source: suite/innodb_zip/t/cmp_per_index.test:38
SELECT
database_name,
table_name,
index_name,
compress_ops,
compress_ops_ok,
uncompress_ops
FROM information_schema.innodb_cmp_per_index
ORDER BY 1, 2, 3;
--#
-- source: suite/innodb_zip/t/cmp_per_index.test:60
ALTER TABLE t DROP INDEX c;
--#
-- source: suite/innodb_zip/t/cmp_per_index.test:62
CREATE USER 'tuser01'@'localhost' IDENTIFIED BY 'cDJvI9s_Uq';
--#
-- source: suite/innodb_zip/t/cmp_per_index.test:74
DROP USER 'tuser01'@'localhost';
--#
-- source: suite/innodb_zip/t/cmp_per_index.test:76
SELECT
database_name,
table_name,
index_name,
CASE WHEN compress_ops=47 and @@innodb_compression_level IN (4,8,9) THEN 65
ELSE compress_ops END as compress_ops,
CASE WHEN compress_ops_ok=47 and @@innodb_compression_level IN (4,8,9) THEN 65
ELSE compress_ops_ok END as compress_ops_ok,
uncompress_ops
FROM information_schema.innodb_cmp_per_index
ORDER BY 1, 2, 3;
--#
-- source: suite/innodb_zip/t/cmp_per_index.test:100
CREATE TABLE tmp_table SELECT * FROM t;
--#
-- source: suite/innodb_zip/t/cmp_per_index.test:102
SELECT
database_name,
table_name,
index_name,
compress_ops,
compress_ops_ok,
CASE WHEN uncompress_ops=6 and @@innodb_compression_level IN (4,8,9) THEN 9
ELSE uncompress_ops END as uncompress_ops
FROM information_schema.innodb_cmp_per_index
ORDER BY 1, 2, 3;
--#
-- source: suite/innodb_zip/t/cmp_per_index.test:113
DROP TABLE tmp_table;
--#
-- source: suite/innodb_zip/t/config_compress_level.test:15
DROP TABLE IF EXISTS tab5;
--#
-- source: suite/innodb_zip/t/config_compress_level.test:16
DROP TABLE IF EXISTS tab6;
--#
-- source: suite/innodb_zip/t/config_compress_level.test:26
SELECT @@innodb_compression_level;
--#
-- source: suite/innodb_zip/t/config_compress_level.test:30
CREATE TABLE tab5 (col_1 CHAR (255) ,
col_2 VARCHAR (255), col_3 longtext,
col_4 longtext,col_5 longtext,
col_6 longtext , col_7 longtext ,
col_8 longtext ,col_9 longtext ,
col_10 longtext ,col_11  int auto_increment primary key) 
ENGINE = innodb ROW_FORMAT=compressed key_block_size=1;
--#
-- source: suite/innodb_zip/t/config_compress_level.test:39
CREATE INDEX idx1 ON tab5(col_4(10));
--#
-- source: suite/innodb_zip/t/config_compress_level.test:40
CREATE INDEX idx2 ON tab5(col_5(10));
--#
-- source: suite/innodb_zip/t/config_compress_level.test:41
CREATE INDEX idx3 ON tab5(col_6(10));
--#
-- source: suite/innodb_zip/t/config_compress_level.test:42
CREATE INDEX idx4 ON tab5(col_7(10));
--#
-- source: suite/innodb_zip/t/config_compress_level.test:43
CREATE INDEX idx5 ON tab5(col_8(10));
--#
-- source: suite/innodb_zip/t/config_compress_level.test:44
CREATE INDEX idx6 ON tab5(col_11);
--#
-- source: suite/innodb_zip/t/config_compress_level.test:47
SET @col_1 = repeat('a', 100);
--#
-- source: suite/innodb_zip/t/config_compress_level.test:48
SET @col_2 = repeat('b', 100);
--#
-- source: suite/innodb_zip/t/config_compress_level.test:49
SET @col_3 = repeat('c', 100);
--#
-- source: suite/innodb_zip/t/config_compress_level.test:50
SET @col_4 = repeat('d', 100);
--#
-- source: suite/innodb_zip/t/config_compress_level.test:51
SET @col_5 = repeat('e', 100);
--#
-- source: suite/innodb_zip/t/config_compress_level.test:52
SET @col_6 = repeat('f', 100);
--#
-- source: suite/innodb_zip/t/config_compress_level.test:53
SET @col_7 = repeat('g', 100);
--#
-- source: suite/innodb_zip/t/config_compress_level.test:54
SET @col_8 = repeat('h', 100);
--#
-- source: suite/innodb_zip/t/config_compress_level.test:55
SET @col_9 = repeat('i', 100);
--#
-- source: suite/innodb_zip/t/config_compress_level.test:56
SET @col_10 = repeat('j', 100);
--#
-- source: suite/innodb_zip/t/config_compress_level.test:72
CREATE TABLE tab6 (col_1 CHAR (255) ,
col_2 VARCHAR (255), col_3 longtext,
col_4 longtext,col_5 longtext,
col_6 longtext , col_7 longtext ,
col_8 longtext ,col_9 longtext ,
col_10 longtext ,col_11  int auto_increment primary key) 
ENGINE = innodb ROW_FORMAT=compressed key_block_size=1;
--#
-- source: suite/innodb_zip/t/config_compress_level.test:81
CREATE INDEX idx1 ON tab6(col_4(10));
--#
-- source: suite/innodb_zip/t/config_compress_level.test:82
CREATE INDEX idx2 ON tab6(col_5(10));
--#
-- source: suite/innodb_zip/t/config_compress_level.test:83
CREATE INDEX idx3 ON tab6(col_6(10));
--#
-- source: suite/innodb_zip/t/config_compress_level.test:84
CREATE INDEX idx4 ON tab6(col_7(10));
--#
-- source: suite/innodb_zip/t/config_compress_level.test:85
CREATE INDEX idx5 ON tab6(col_8(10));
--#
-- source: suite/innodb_zip/t/config_compress_level.test:86
CREATE INDEX idx6 ON tab6(col_11);
--#
-- source: suite/innodb_zip/t/config_compress_level.test:109
ANALYZE TABLE tab5;
--#
-- source: suite/innodb_zip/t/config_compress_level.test:110
ANALYZE TABLE tab6;
--#
-- source: suite/innodb_zip/t/config_compress_level.test:113
SET @size=(SELECT 
(SELECT (SUM(DATA_LENGTH+INDEX_LENGTH)/1024/1024) 
FROM INFORMATION_SCHEMA.TABLES 
WHERE table_name='tab5' AND ENGINE='InnoDB'  AND table_schema='test')
-
(SELECT SUM(DATA_LENGTH+INDEX_LENGTH)/1024/1024 
FROM INFORMATION_SCHEMA.TABLES 
WHERE table_name='tab6' AND ENGINE='InnoDB' AND table_schema='test')
FROM DUAL);
--#
-- source: suite/innodb_zip/t/config_compress_level.test:125
SELECT @size >= 0;
--#
-- source: suite/innodb_zip/t/create_options.test:80
CREATE TABLE t1 ( i INT ) ROW_FORMAT=FIXED;
--#
-- source: suite/innodb_zip/t/create_options.test:82
CREATE TABLE t1 ( i INT ) ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=0;
--#
-- source: suite/innodb_zip/t/create_options.test:84
SELECT TABLE_NAME,ROW_FORMAT,CREATE_OPTIONS FROM information_schema.tables WHERE TABLE_NAME = 't1';
--#
-- source: suite/innodb_zip/t/create_options.test:85
ALTER TABLE t1 ROW_FORMAT=COMPACT KEY_BLOCK_SIZE=0;
--#
-- source: suite/innodb_zip/t/create_options.test:88
ALTER TABLE t1 ROW_FORMAT=DYNAMIC KEY_BLOCK_SIZE=0;
--#
-- source: suite/innodb_zip/t/create_options.test:91
ALTER TABLE t1 ROW_FORMAT=REDUNDANT KEY_BLOCK_SIZE=0;
--#
-- source: suite/innodb_zip/t/create_options.test:94
ALTER TABLE t1 ROW_FORMAT=DEFAULT KEY_BLOCK_SIZE=0;
--#
-- source: suite/innodb_zip/t/create_options.test:98
ALTER TABLE t1 ROW_FORMAT=FIXED KEY_BLOCK_SIZE=0;
--#
-- source: suite/innodb_zip/t/create_options.test:107
CREATE TABLE t1 ( i INT ) ROW_FORMAT=COMPACT KEY_BLOCK_SIZE=1;
--#
-- source: suite/innodb_zip/t/create_options.test:110
CREATE TABLE t1 ( i INT ) ROW_FORMAT=REDUNDANT KEY_BLOCK_SIZE=2;
--#
-- source: suite/innodb_zip/t/create_options.test:113
CREATE TABLE t1 ( i INT ) ROW_FORMAT=DYNAMIC KEY_BLOCK_SIZE=4;
--#
-- source: suite/innodb_zip/t/create_options.test:115
CREATE TABLE t1 ( i INT ) ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=2;
--#
-- source: suite/innodb_zip/t/create_options.test:118
ALTER TABLE t1 ADD COLUMN f1 INT;
--#
-- source: suite/innodb_zip/t/create_options.test:122
CREATE TABLE t1 ( i INT ) ROW_FORMAT=DEFAULT KEY_BLOCK_SIZE=1;
--#
-- source: suite/innodb_zip/t/create_options.test:134
ALTER TABLE t1 ROW_FORMAT=FIXED KEY_BLOCK_SIZE=1;
--#
-- source: suite/innodb_zip/t/create_options.test:137
ALTER TABLE t1 ROW_FORMAT=COMPACT KEY_BLOCK_SIZE=2;
--#
-- source: suite/innodb_zip/t/create_options.test:140
ALTER TABLE t1 ROW_FORMAT=DYNAMIC KEY_BLOCK_SIZE=4;
--#
-- source: suite/innodb_zip/t/create_options.test:143
ALTER TABLE t1 ROW_FORMAT=REDUNDANT KEY_BLOCK_SIZE=2;
--#
-- source: suite/innodb_zip/t/create_options.test:145
ALTER TABLE t1 ROW_FORMAT=DEFAULT KEY_BLOCK_SIZE=1;
--#
-- source: suite/innodb_zip/t/create_options.test:148
ALTER TABLE t1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=1;
--#
-- source: suite/innodb_zip/t/create_options.test:155
CREATE TABLE t1 ( i INT ) ROW_FORMAT=COMPACT;
--#
-- source: suite/innodb_zip/t/create_options.test:166
ALTER TABLE t1 ROW_FORMAT=DYNAMIC;
--#
-- source: suite/innodb_zip/t/create_options.test:187
CREATE TABLE t1 ( i INT ) KEY_BLOCK_SIZE=2;
--#
-- source: suite/innodb_zip/t/create_options.test:213
CREATE TABLE t1 ( i INT ) KEY_BLOCK_SIZE=9;
--#
-- source: suite/innodb_zip/t/create_options.test:217
CREATE TABLE t1 ( i INT ) KEY_BLOCK_SIZE=4;
--#
-- source: suite/innodb_zip/t/create_options.test:220
CREATE TABLE t1 ( i INT ) ROW_FORMAT=COMPRESSED;
--#
-- source: suite/innodb_zip/t/create_options.test:223
CREATE TABLE t1 ( i INT ) ROW_FORMAT=DYNAMIC;
--#
-- source: suite/innodb_zip/t/create_options.test:226
CREATE TABLE t1 ( i INT ) ROW_FORMAT=REDUNDANT;
--#
-- source: suite/innodb_zip/t/create_options.test:234
CREATE TABLE t1 ( i INT ) ROW_FORMAT=DEFAULT;
--#
-- source: suite/innodb_zip/t/create_options.test:260
CREATE TABLE t1 ( i INT ) KEY_BLOCK_SIZE=1;
--#
-- source: suite/innodb_zip/t/create_options.test:290
ALTER TABLE t1 ROW_FORMAT=DEFAULT;
--#
-- source: suite/innodb_zip/t/create_options.test:418
ALTER TABLE t1 ROW_FORMAT=DEFAULT KEY_BLOCK_SIZE=2;
--#
-- source: suite/innodb_zip/t/create_options.test:453
CREATE TABLE t1 ( i INT ) KEY_BLOCK_SIZE=15;
--#
-- source: suite/innodb_zip/t/create_options.test:459
CREATE TABLE t1 ( i INT ) ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=1;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:16
create table worklog5743(a TEXT not null, primary key (a(1000))) charset latin1 ROW_FORMAT=DYNAMIC;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:21
insert into worklog5743 values(repeat("a", 20000));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:24
update worklog5743 set a = (repeat("b", 16000));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:27
create index idx on worklog5743(a(2000));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:38
update worklog5743 set a = (repeat("x", 17000));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:45
select a = repeat("x", 17000) from worklog5743;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:46
select a = repeat("b", 16000) from worklog5743;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:59
drop table worklog5743;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:63
create table worklog5743(a1 int, a2 TEXT not null) charset latin1 ROW_FORMAT=DYNAMIC;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:65
create index idx on worklog5743(a1, a2(2000));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:68
insert into worklog5743 values(9, repeat("a", 10000));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:72
update worklog5743 set a1 = 1000;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:77
explain select a1, a2 = repeat("a", 10000) from worklog5743 where a1 = 9;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:78
select a1, a2 = repeat("a", 10000) from worklog5743 where a1 = 9;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:94
create table worklog5743(a1 int, a2 TEXT not null) ROW_FORMAT=DYNAMIC;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:96
create index idx on worklog5743(a1, a2(50));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:124
create table worklog5743_1(a1 int, a2 TEXT not null) charset latin1 KEY_BLOCK_SIZE=1;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:125
create table worklog5743_2(a1 int, a2 TEXT not null) charset latin1 KEY_BLOCK_SIZE=2;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:126
create table worklog5743_4(a1 int, a2 TEXT not null) charset latin1 KEY_BLOCK_SIZE=4;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:127
create table worklog5743_8(a1 int, a2 TEXT, a3 TEXT) charset latin1 KEY_BLOCK_SIZE=8;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:128
create table worklog5743_16(a1 int, a2 TEXT, a3 TEXT) charset latin1 KEY_BLOCK_SIZE=16;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:139
create index idx2 on worklog5743_1(a2(4000));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:142
create index idx3 on worklog5743_1(a2(436));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:145
create index idx4 on worklog5743_1(a2(434));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:148
create index idx5 on worklog5743_1(a1, a2(430));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:151
create index idx6 on worklog5743_1(a1, a2(428));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:158
create index idx2 on worklog5743_2(a2(4000));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:161
create index idx3 on worklog5743_2(a2(948));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:164
create index idx4 on worklog5743_2(a2(946));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:167
create index idx5 on worklog5743_2(a1, a2(942));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:170
create index idx6 on worklog5743_2(a1, a2(940));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:175
create index idx2 on worklog5743_4(a2(4000));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:178
create index idx3 on worklog5743_4(a2(1972));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:181
create index idx4 on worklog5743_4(a2(1970));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:184
create index idx5 on worklog5743_4(a1, a2(1966));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:187
create index idx6 on worklog5743_4(a1, a2(1964));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:191
create index idx2 on worklog5743_8(a2(3073));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:193
create index idx3 on worklog5743_8(a2(3072));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:196
create index idx4 on worklog5743_8(a1, a2(3069));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:198
create index idx5 on worklog5743_8(a1, a2(3068));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:201
create index idx6 on worklog5743_8(a1, a2(2000), a3(1069));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:203
create index idx7 on worklog5743_8(a1, a2(2000), a3(1068));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:207
create index idx2 on worklog5743_16(a2(3073));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:209
create index idx3 on worklog5743_16(a2(3072));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:212
create index idx4 on worklog5743_16(a1, a2(3069));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:214
create index idx5 on worklog5743_16(a1, a2(3068));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:217
create index idx6 on worklog5743_16(a1, a2(2000), a3(1069));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:219
create index idx7 on worklog5743_16(a1, a2(2000), a3(1068));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:224
insert into worklog5743_1 values(9, repeat("a", 10000));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:225
insert into worklog5743_2 values(9, repeat("a", 10000));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:226
insert into worklog5743_4 values(9, repeat("a", 10000));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:227
insert into worklog5743_8 values(9, repeat("a", 10000), repeat("a", 10000));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:228
insert into worklog5743_16 values(9, repeat("a", 10000), repeat("a", 10000));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:230
insert into worklog5743_1 values(2, repeat("b", 10000));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:231
insert into worklog5743_2 values(2, repeat("b", 10000));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:232
insert into worklog5743_4 values(2, repeat("b", 10000));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:233
insert into worklog5743_8 values(2, repeat("b", 10000), repeat("b", 10000));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:234
insert into worklog5743_16 values(2, repeat("b", 10000), repeat("b", 10000));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:236
select a1, left(a2, 20) from worklog5743_1;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:237
select a1, left(a2, 20) from worklog5743_2;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:238
select a1, left(a2, 20) from worklog5743_4;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:239
select a1, left(a2, 20) from worklog5743_8;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:240
select a1, left(a2, 20) from worklog5743_16;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:244
update worklog5743_1 set a1 = 1000;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:245
update worklog5743_2 set a1 = 1000;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:246
update worklog5743_4 set a1 = 1000;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:247
update worklog5743_8 set a1 = 1000;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:248
update worklog5743_16 set a1 = 1000;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:259
explain select a1, left(a2, 20) from worklog5743_1 where a1 = 9;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:260
explain select a1, left(a2, 20) from worklog5743_2 where a1 = 9;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:261
explain select a1, left(a2, 20) from worklog5743_4 where a1 = 9;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:262
explain select a1, left(a2, 20) from worklog5743_8 where a1 = 9;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:263
explain select a1, left(a2, 20) from worklog5743_16 where a1 = 9;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:264
select a1, left(a2, 20) from worklog5743_1 where a1 = 9;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:265
select a1, left(a2, 20) from worklog5743_2 where a1 = 9;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:266
select a1, left(a2, 20) from worklog5743_4 where a1 = 9;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:267
select a1, left(a2, 20) from worklog5743_8 where a1 = 9;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:268
select a1, left(a2, 20) from worklog5743_16 where a1 = 9;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:284
drop table worklog5743_1;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:285
drop table worklog5743_2;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:286
drop table worklog5743_4;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:287
drop table worklog5743_8;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:288
drop table worklog5743_16;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:294
create table worklog5743(a1 int,
   a2 varchar(20000),
   a3 varchar(3073),
   a4 varchar(3072),
   a5 varchar(3069),
   a6 varchar(3068))
   charset latin1
   ROW_FORMAT=DYNAMIC;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:304
create index idx1 on worklog5743(a2);
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:305
create index idx2 on worklog5743(a3);
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:306
create index idx3 on worklog5743(a4);
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:310
create index idx4 on worklog5743(a1, a2);
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:313
create index idx5 on worklog5743(a1, a5);
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:315
create index idx6 on worklog5743(a1, a6);
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:317
show create table worklog5743;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:319
insert into worklog5743 values(9,
   repeat("a", 20000), repeat("a", 3073),
   repeat("a", 3072), repeat("a", 3069),
   repeat("a", 3068));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:331
explain select a1 from worklog5743 where a1 = 9;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:332
select a1 from worklog5743 where a1 = 9;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:348
create table worklog5743(a TEXT not null, primary key (a(1000)))
charset latin1
row_format=compact;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:352
create table worklog5743(a TEXT)
charset latin1
row_format=compact;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:358
create index idx on worklog5743(a(768));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:361
create index idx on worklog5743(a(767));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:367
insert into worklog5743 values(repeat("b", 20000));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:368
update worklog5743 set a = (repeat("x", 25000));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:374
select a = repeat("a", 20000) from worklog5743;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:380
select a = repeat("x", 25000) from worklog5743;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:391
create table worklog5743(a TEXT not null) ROW_FORMAT=DYNAMIC;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:397
create index idx1 on worklog5743(a(3073));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:398
create index idx2 on worklog5743(a(3072));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:404
create table worklog5743(a TEXT not null) charset latin1 ROW_FORMAT=REDUNDANT;
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:407
create index idx2 on worklog5743(a(767));
--#
-- source: suite/innodb_zip/t/index_large_prefix.test:410
create table worklog5743(a TEXT not null) charset latin1 ROW_FORMAT=COMPACT;
--#
-- source: suite/innodb_zip/t/index_large_prefix_4k.test:16
create table worklog5743(a TEXT not null, primary key (a(768))) charset latin1 ROW_FORMAT=DYNAMIC;
--#
-- source: suite/innodb_zip/t/index_large_prefix_4k.test:28
create index idx on worklog5743(a(900));
--#
-- source: suite/innodb_zip/t/index_large_prefix_4k.test:66
create index idx on worklog5743(a1, a2(750));
--#
-- source: suite/innodb_zip/t/index_large_prefix_4k.test:73
update worklog5743 set a1 = 1111;
--#
-- source: suite/innodb_zip/t/index_large_prefix_4k.test:103
update worklog5743 set a1 = 2222;
--#
-- source: suite/innodb_zip/t/index_large_prefix_4k.test:138
create index idx1 on worklog5743_1(a2(4000));
--#
-- source: suite/innodb_zip/t/index_large_prefix_4k.test:155
create index idx1 on worklog5743_2(a2(4000));
--#
-- source: suite/innodb_zip/t/index_large_prefix_4k.test:157
show create table worklog5743_2;
--#
-- source: suite/innodb_zip/t/index_large_prefix_4k.test:158
create index idx3 on worklog5743_2(a2(769));
--#
-- source: suite/innodb_zip/t/index_large_prefix_4k.test:160
create index idx4 on worklog5743_2(a2(768));
--#
-- source: suite/innodb_zip/t/index_large_prefix_4k.test:163
create index idx5 on worklog5743_2(a1, a2(765));
--#
-- source: suite/innodb_zip/t/index_large_prefix_4k.test:165
create index idx6 on worklog5743_2(a1, a2(764));
--#
-- source: suite/innodb_zip/t/index_large_prefix_4k.test:168
create index idx1 on worklog5743_4(a2(4000));
--#
-- source: suite/innodb_zip/t/index_large_prefix_4k.test:170
show create table worklog5743_4;
--#
-- source: suite/innodb_zip/t/index_large_prefix_4k.test:171
create index idx3 on worklog5743_4(a2(769));
--#
-- source: suite/innodb_zip/t/index_large_prefix_4k.test:173
create index idx4 on worklog5743_4(a2(768));
--#
-- source: suite/innodb_zip/t/index_large_prefix_4k.test:176
create index idx5 on worklog5743_4(a1, a2(765));
--#
-- source: suite/innodb_zip/t/index_large_prefix_4k.test:178
create index idx6 on worklog5743_4(a1, a2(764));
--#
-- source: suite/innodb_zip/t/index_large_prefix_4k.test:264
create table worklog5743(a1 int, a2 varchar(20000)) charset latin1 ROW_FORMAT=DYNAMIC;
--#
-- source: suite/innodb_zip/t/index_large_prefix_4k.test:270
create table worklog5743(a1 int, a2 varchar(3072)) charset latin1 ROW_FORMAT=DYNAMIC;
--#
-- source: suite/innodb_zip/t/index_large_prefix_4k.test:276
create table worklog5743(a1 int, a2 varchar(769)) charset latin1 ROW_FORMAT=DYNAMIC;
--#
-- source: suite/innodb_zip/t/index_large_prefix_4k.test:282
create table worklog5743(a1 int, a2 varchar(768)) charset latin1 ROW_FORMAT=DYNAMIC;
--#
-- source: suite/innodb_zip/t/index_large_prefix_4k.test:285
insert into worklog5743 values(9, repeat("a", 768));
--#
-- source: suite/innodb_zip/t/index_large_prefix_4k.test:286
update worklog5743 set a1 = 3333;
--#
-- source: suite/innodb_zip/t/index_large_prefix_4k.test:289
create table worklog5743(a1 int, a2 varchar(765)) charset latin1 ROW_FORMAT=DYNAMIC;
--#
-- source: suite/innodb_zip/t/index_large_prefix_4k.test:291
create index idx1 on worklog5743(a1, a2);
--#
-- source: suite/innodb_zip/t/index_large_prefix_4k.test:295
create table worklog5743(a1 int, a2 varchar(764)) charset latin1 ROW_FORMAT=DYNAMIC;
--#
-- source: suite/innodb_zip/t/index_large_prefix_4k.test:298
insert into worklog5743 values(9, repeat("a", 764));
--#
-- source: suite/innodb_zip/t/index_large_prefix_4k.test:301
update worklog5743 set a1 = 4444;
--#
-- source: suite/innodb_zip/t/index_large_prefix_4k.test:323
create table worklog5743(a TEXT not null, primary key (a(1000)));
--#
-- source: suite/innodb_zip/t/index_large_prefix_4k.test:325
create table worklog5743(a TEXT) charset latin1 ROW_FORMAT=COMPACT;
--#
-- source: suite/innodb_zip/t/index_large_prefix_4k.test:362
create table worklog5743(a TEXT not null) charset latin1 ROW_FORMAT=DYNAMIC;
--#
-- source: suite/innodb_zip/t/index_large_prefix_4k.test:368
create index idx1 on worklog5743(a(769));
--#
-- source: suite/innodb_zip/t/index_large_prefix_4k.test:371
create index idx2 on worklog5743(a(768));
--#
-- source: suite/innodb_zip/t/index_large_prefix_4k.test:374
insert into worklog5743 values(repeat("a", 768));
--#
-- source: suite/innodb_zip/t/index_large_prefix_8k.test:67
create index idx on worklog5743(a1, a2(1250));
--#
-- source: suite/innodb_zip/t/index_large_prefix_8k.test:176
create index idx3 on worklog5743_4(a2(1537));
--#
-- source: suite/innodb_zip/t/index_large_prefix_8k.test:178
create index idx4 on worklog5743_4(a2(1536));
--#
-- source: suite/innodb_zip/t/index_large_prefix_8k.test:181
create index idx5 on worklog5743_4(a1, a2(1533));
--#
-- source: suite/innodb_zip/t/index_large_prefix_8k.test:183
create index idx6 on worklog5743_4(a1, a2(1532));
--#
-- source: suite/innodb_zip/t/index_large_prefix_8k.test:192
create index idx4 on worklog5743_8(a1, a2(1533));
--#
-- source: suite/innodb_zip/t/index_large_prefix_8k.test:194
create index idx5 on worklog5743_8(a1, a2(1532));
--#
-- source: suite/innodb_zip/t/index_large_prefix_8k.test:296
create table worklog5743(a1 int, a2 varchar(1537)) charset latin1 ROW_FORMAT=DYNAMIC;
--#
-- source: suite/innodb_zip/t/index_large_prefix_8k.test:301
create table worklog5743(a1 int, a2 varchar(1536)) charset latin1 ROW_FORMAT=DYNAMIC;
--#
-- source: suite/innodb_zip/t/index_large_prefix_8k.test:304
insert into worklog5743 values(9, repeat("a", 1536));
--#
-- source: suite/innodb_zip/t/index_large_prefix_8k.test:308
create table worklog5743(a1 int, a2 varchar(1533)) charset latin1 ROW_FORMAT=DYNAMIC;
--#
-- source: suite/innodb_zip/t/index_large_prefix_8k.test:314
create table worklog5743(a1 int, a2 varchar(1532)) charset latin1 ROW_FORMAT=DYNAMIC;
--#
-- source: suite/innodb_zip/t/index_large_prefix_8k.test:317
insert into worklog5743 values(9, repeat("a", 1532));
--#
-- source: suite/innodb_zip/t/index_level_comp_stat.test:34
SET @inl_val=1;
--#
-- source: suite/innodb_zip/t/index_level_comp_stat.test:43
SET @inl_val=2;
--#
-- source: suite/innodb_zip/t/index_level_comp_stat.test:76
SET @comp_val=0;
--#
-- source: suite/innodb_zip/t/index_level_comp_stat.test:77
SET @uncomp_val=1;
--#
-- source: suite/innodb_zip/t/index_level_comp_stat.test:139
SET @uncomp_val=2;
--#
-- source: suite/innodb_zip/t/index_level_comp_stat.test:784
SELECT @@innodb_cmp_per_index_enabled;
--#
-- source: suite/innodb_zip/t/index_level_comp_stat.test:785
SELECT @@innodb_compression_failure_threshold_pct;
--#
-- source: suite/innodb_zip/t/index_level_comp_stat.test:1296
CREATE TABLE tab5(col_1 TINYBLOB, col_2 TINYTEXT,col_3 BLOB,
col_4 TEXT,col_5 MEDIUMBLOB,col_6 MEDIUMTEXT,
col_7 LONGBLOB,col_8 LONGTEXT,col_9 VARCHAR(255))
ENGINE=INNODB ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=1;
--#
-- source: suite/innodb_zip/t/index_level_comp_stat.test:1301
CREATE INDEX idx1 ON tab5(col_1(10));
--#
-- source: suite/innodb_zip/t/index_level_comp_stat.test:1304
SELECT database_name,table_name,index_name,compress_ops,compress_ops_ok
FROM information_schema.innodb_cmp_per_index
WHERE database_name='test' and table_name='tab5'
ORDER BY index_name,table_name,database_name ;
--#
-- source: suite/innodb_zip/t/index_level_comp_stat.test:1309
CREATE DATABASE sb;
--#
-- source: suite/innodb_zip/t/index_level_comp_stat.test:1310
USE sb;
--#
-- source: suite/innodb_zip/t/index_level_comp_stat.test:1320
SELECT database_name,table_name,index_name,compress_ops,compress_ops_ok
FROM information_schema.innodb_cmp_per_index
WHERE database_name='sb' and table_name='tab5'
ORDER BY index_name,table_name,database_name ;
--#
-- source: suite/innodb_zip/t/index_level_comp_stat.test:1325
DROP TABLE tab5, test.tab5;
--#
-- source: suite/innodb_zip/t/index_level_comp_stat.test:1326
DROP DATABASE sb;
--#
-- source: suite/innodb_zip/t/innochecksum.test:14
call mtr.add_suppression("Unable to read tablespace .* page no .* into the buffer pool after 100 attempts");
--#
-- source: suite/innodb_zip/t/innochecksum.test:15
call mtr.add_suppression("Warning: database page corruption or a failed");
--#
-- source: suite/innodb_zip/t/innochecksum.test:19
CREATE TABLE tab1(c1 INT PRIMARY KEY,c2 VARCHAR(20)) ENGINE=InnoDB;
--#
-- source: suite/innodb_zip/t/innochecksum.test:22
CREATE TABLE t1(id INT AUTO_INCREMENT PRIMARY KEY, msg VARCHAR(255)) ENGINE=INNODB ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=4;
--#
-- source: suite/innodb_zip/t/innochecksum.test:23
insert into t1 values(1,"i");
--#
-- source: suite/innodb_zip/t/innochecksum.test:24
insert into t1 values(2,"am");
--#
-- source: suite/innodb_zip/t/innochecksum.test:25
insert into t1 values(3,"compressed table");
--#
-- source: suite/innodb_zip/t/innochecksum.test:164
INSERT INTO tab1 VALUES(2, 'Innochecksum CRC32');
--#
-- source: suite/innodb_zip/t/innochecksum.test:165
SELECT c1,c2 FROM tab1 order by c1,c2;
--#
-- source: suite/innodb_zip/t/innochecksum.test:182
INSERT INTO tab1 VALUES(3, 'Innochecksum None');
--#
-- source: suite/innodb_zip/t/innochecksum.test:197
DELETE FROM tab1 where c1=3;
--#
-- source: suite/innodb_zip/t/innochecksum.test:210
DELETE FROM tab1 where c1=2;
--#
-- source: suite/innodb_zip/t/innochecksum_2.test:11
call mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* Difficult to find free blocks in the buffer pool.*");
--#
-- source: suite/innodb_zip/t/innochecksum_2.test:20
CREATE TABLE t1 (j LONGBLOB) ENGINE = InnoDB ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=1;
--#
-- source: suite/innodb_zip/t/innochecksum_2.test:21
INSERT INTO t1 VALUES (repeat('abcdefghijklmnopqrstuvwxyz',200));
--#
-- source: suite/innodb_zip/t/innochecksum_2.test:24
INSERT INTO t1 SELECT * from t1;
--#
-- source: suite/innodb_zip/t/innochecksum_3.test:19
call mtr.add_suppression("innodb_checksum_algorithm is set to");
--#
-- source: suite/innodb_zip/t/innochecksum_3.test:25
CREATE TABLE tab1 (pk INTEGER NOT NULL PRIMARY KEY,
linestring_key GEOMETRY NOT NULL,
linestring_nokey GEOMETRY NOT NULL)
ENGINE=InnoDB ;
--#
-- source: suite/innodb_zip/t/innochecksum_3.test:30
INSERT INTO tab1 (pk, linestring_key, linestring_nokey)
VALUES (1, ST_GeomFromText('POINT(10 10) '), ST_GeomFromText('POINT(10 10) '));
--#
-- source: suite/innodb_zip/t/innochecksum_3.test:34
CREATE INDEX linestring_index ON tab1(linestring_nokey(5));
--#
-- source: suite/innodb_zip/t/innochecksum_3.test:36
ALTER TABLE tab1 ADD  KEY (linestring_key(5));
--#
-- source: suite/innodb_zip/t/innochecksum_3.test:39
CREATE TABLE tab2(col_1 CHAR (255) ,
col_2 VARCHAR (255), col_3 longtext,
col_4 longtext,col_5 longtext,
col_6 longtext , col_7 int )
engine = innodb row_format=compressed key_block_size=4;
--#
-- source: suite/innodb_zip/t/innochecksum_3.test:45
CREATE INDEX idx1 ON tab2(col_3(10));
--#
-- source: suite/innodb_zip/t/innochecksum_3.test:46
CREATE INDEX idx2 ON tab2(col_4(10));
--#
-- source: suite/innodb_zip/t/innochecksum_3.test:47
CREATE INDEX idx3 ON tab2(col_5(10));
--#
-- source: suite/innodb_zip/t/innochecksum_3.test:50
SET @col_1 = repeat('a', 5);
--#
-- source: suite/innodb_zip/t/innochecksum_3.test:51
SET @col_2 = repeat('b', 20);
--#
-- source: suite/innodb_zip/t/innochecksum_3.test:66
SELECT * FROM tab2 ORDER BY col_7;
--#
-- source: suite/innodb_zip/t/innochecksum_3.test:85
INSERT INTO tab1 (pk, linestring_key, linestring_nokey)
VALUES (2, ST_GeomFromText('LINESTRING(10 10,20 20,30 30)'), ST_GeomFromText('LINESTRING(10 10,20 20,30 30)'));
--#
-- source: suite/innodb_zip/t/innochecksum_3.test:102
SELECT pk,ST_AsText(linestring_key),ST_AsText(linestring_nokey)
FROM tab1 ORDER BY pk;
--#
-- source: suite/innodb_zip/t/innochecksum_3.test:126
INSERT INTO tab1 (pk, linestring_key, linestring_nokey)
VALUES (3, ST_GeomFromText('POLYGON((0 0,5 5,10 10,15 15,0 0),(10 10,20 20,30 30,40 40,10 10))'),
ST_GeomFromText('POLYGON((0 0,5 5,10 10,15 15,0 0),(10 10,20 20,30 30,40 40,10 10))'));
--#
-- source: suite/innodb_zip/t/innochecksum_3.test:131
SET @col_1 = repeat('g', 5);
--#
-- source: suite/innodb_zip/t/innochecksum_3.test:132
SET @col_2 = repeat('h', 20);
--#
-- source: suite/innodb_zip/t/innochecksum_3.test:133
SET @col_3 = repeat('i', 100);
--#
-- source: suite/innodb_zip/t/innochecksum_3.test:134
SET @col_4 = repeat('j', 100);
--#
-- source: suite/innodb_zip/t/innochecksum_3.test:135
SET @col_5 = repeat('k', 100);
--#
-- source: suite/innodb_zip/t/innochecksum_3.test:136
SET @col_6 = repeat('l', 100);
--#
-- source: suite/innodb_zip/t/innochecksum_3.test:172
INSERT INTO tab1 (pk, linestring_key, linestring_nokey)
VALUES (4, ST_GeomFromText('MULTIPOINT(0 0,5 5,10 10,20 20) '), ST_GeomFromText('MULTIPOINT(0 0,5 5,10 10,20 20) '));
--#
-- source: suite/innodb_zip/t/innochecksum_3.test:176
SET @col_1 = repeat('m', 5);
--#
-- source: suite/innodb_zip/t/innochecksum_3.test:177
SET @col_2 = repeat('n', 20);
--#
-- source: suite/innodb_zip/t/innochecksum_3.test:178
SET @col_3 = repeat('o', 100);
--#
-- source: suite/innodb_zip/t/innochecksum_3.test:179
SET @col_4 = repeat('p', 100);
--#
-- source: suite/innodb_zip/t/innochecksum_3.test:180
SET @col_5 = repeat('q', 100);
--#
-- source: suite/innodb_zip/t/innochecksum_3.test:181
SET @col_6 = repeat('r', 100);
--#
-- source: suite/innodb_zip/t/large_blob.test:14
set @alphabet="abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ";
--#
-- source: suite/innodb_zip/t/large_blob.test:15
set @r=abs(rand()*52) + 1;
--#
-- source: suite/innodb_zip/t/large_blob.test:16
set @blob=substr(@alphabet,@r,1);
--#
-- source: suite/innodb_zip/t/large_blob.test:21
set @letter=substr(@alphabet,@r,1);
--#
-- source: suite/innodb_zip/t/large_blob.test:29
call mtr.add_suppression("Warning: a long semaphore wait");
--#
-- source: suite/innodb_zip/t/large_blob.test:36
CREATE TABLE t1 (
	c1 INT DEFAULT NULL,
	c2 LONGBLOB NOT NULL,
	KEY k2 (c2(250), c1)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=REDUNDANT;
--#
-- source: suite/innodb_zip/t/large_blob.test:48
CREATE TABLE t1 (
	c1 INT DEFAULT NULL,
	c2 LONGBLOB NOT NULL,
	KEY k2 (c2(250), c1)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=COMPACT;
--#
-- source: suite/innodb_zip/t/large_blob.test:86
CREATE TABLE t1 (
	c1 INT DEFAULT NULL,
	c2 LONGBLOB NOT NULL,
	KEY k2 (c2(250), c1)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 KEY_BLOCK_SIZE=2;
--#
-- source: suite/innodb_zip/t/large_blob.test:98
CREATE TABLE t1 (
	c1 INT DEFAULT NULL,
	c2 LONGBLOB NOT NULL,
	KEY k2 (c2(250), c1)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 KEY_BLOCK_SIZE=1;
--#
-- source: suite/innodb_zip/t/large_blob.test:110
CREATE TABLE t1 (
	c1 INT DEFAULT NULL,
	c2 LONGBLOB NOT NULL,
	KEY k2 (c2(250), c1)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=DYNAMIC;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:32
CREATE TABLE worklog5743 (
col_1_varchar VARCHAR (4000) , col_2_varchar VARCHAR (4000) ,
PRIMARY KEY (col_1_varchar(3072))
) charset latin1 ROW_FORMAT=DYNAMIC, engine = innodb;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:36
INSERT INTO worklog5743 VALUES(REPEAT("a", 4000) , REPEAT("o", 4000));
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:37
CREATE INDEX prefix_idx ON worklog5743(col_1_varchar (3072));
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:40
SELECT COLUMN_NAME,INDEX_NAME,SUB_PART,INDEX_TYPE FROM
INFORMATION_SCHEMA.STATISTICS WHERE table_name = 'worklog5743' ;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:42
INSERT INTO worklog5743 VALUES(REPEAT("b", 4000) , REPEAT("p", 4000));
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:43
SELECT col_1_varchar = REPEAT("a", 4000) , col_2_varchar = REPEAT("o", 4000)
FROM worklog5743;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:45
UPDATE worklog5743 SET col_1_varchar = REPEAT("c", 4000)
WHERE col_1_varchar = REPEAT("a", 4000) AND col_2_varchar = REPEAT("o", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:47
SELECT col_1_varchar = REPEAT("c", 4000) FROM worklog5743
WHERE col_1_varchar = REPEAT("c", 4000) AND col_2_varchar = REPEAT("o", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:49
INSERT INTO worklog5743 VALUES(REPEAT("a", 4000),REPEAT("o", 4000));
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:50
DELETE FROM worklog5743 WHERE col_1_varchar = REPEAT("b", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:51
SELECT col_1_varchar = REPEAT("c", 4000) FROM worklog5743;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:53
ALTER TABLE worklog5743 ROW_FORMAT=REDUNDANT;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:55
ALTER TABLE worklog5743 ROW_FORMAT=COMPACT;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:56
ALTER TABLE worklog5743 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=16;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:62
CREATE TABLE worklog5743 (
col_1_text TEXT (4000) , col_2_text TEXT (4000) ,
PRIMARY KEY (col_1_text(3072))
) charset latin1 ROW_FORMAT=DYNAMIC, engine = innodb;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:67
CREATE INDEX prefix_idx ON worklog5743(col_1_text (3072));
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:73
SELECT col_1_text = REPEAT("a", 4000) , col_2_text = REPEAT("o", 4000)
FROM worklog5743;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:75
UPDATE worklog5743 SET col_1_text = REPEAT("c", 4000)
WHERE col_1_text = REPEAT("a", 4000) AND col_2_text = REPEAT("o", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:77
SELECT col_1_text = REPEAT("c", 4000) FROM worklog5743
WHERE col_1_text = REPEAT("c", 4000) AND col_2_text = REPEAT("o", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:80
DELETE FROM worklog5743 WHERE col_1_text = REPEAT("b", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:81
SELECT col_1_text = REPEAT("c", 4000) FROM worklog5743;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:86
CREATE TABLE worklog5743 (
col_1_mediumtext MEDIUMTEXT , col_2_mediumtext MEDIUMTEXT ,
PRIMARY KEY (col_1_mediumtext(3072))
) charset latin1 ROW_FORMAT=DYNAMIC, engine = innodb;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:91
CREATE INDEX prefix_idx ON worklog5743(col_1_mediumtext (3072));
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:93
SELECT col_1_mediumtext = REPEAT("a", 4000),col_2_mediumtext = REPEAT("o", 4000)
FROM worklog5743;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:95
UPDATE worklog5743 SET col_1_mediumtext = REPEAT("c", 4000)
WHERE col_1_mediumtext = REPEAT("a", 4000)
AND col_2_mediumtext = REPEAT("o", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:98
SELECT col_1_mediumtext = REPEAT("c", 4000) FROM worklog5743
WHERE col_1_mediumtext = REPEAT("c", 4000)
AND col_2_mediumtext = REPEAT("o", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:102
DELETE FROM worklog5743 WHERE col_1_mediumtext = REPEAT("b", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:103
SELECT col_1_mediumtext = REPEAT("c", 4000) FROM worklog5743;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:109
CREATE TABLE worklog5743 (
col_1_longtext LONGTEXT , col_2_longtext LONGTEXT ,
PRIMARY KEY (col_1_longtext(3072))
) charset latin1 ROW_FORMAT=DYNAMIC, engine = innodb;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:114
CREATE INDEX prefix_idx ON worklog5743(col_1_longtext (3072));
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:116
SELECT col_1_longtext = REPEAT("a", 4000) , col_2_longtext = REPEAT("o", 4000)
FROM worklog5743;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:118
UPDATE worklog5743 SET col_1_longtext = REPEAT("c", 4000)
WHERE col_1_longtext = REPEAT("a", 4000)
AND col_2_longtext = REPEAT("o", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:121
SELECT col_1_longtext = REPEAT("c", 4000) FROM worklog5743
WHERE col_1_longtext = REPEAT("c", 4000)
AND col_2_longtext = REPEAT("o", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:125
DELETE FROM worklog5743 WHERE col_1_longtext = REPEAT("b", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:126
SELECT col_1_longtext = REPEAT("c", 4000) FROM worklog5743;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:132
CREATE TABLE worklog5743 (
col_1_blob BLOB (4000) , col_2_blob BLOB (4000) ,
PRIMARY KEY (col_1_blob(3072))
) ROW_FORMAT=DYNAMIC, engine = innodb;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:137
CREATE INDEX prefix_idx ON worklog5743(col_1_blob (3072));
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:143
SELECT col_1_blob = REPEAT("a", 4000) , col_2_blob = REPEAT("o", 4000)
FROM worklog5743;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:145
UPDATE worklog5743 SET col_1_blob = REPEAT("c", 4000)
WHERE col_1_blob = REPEAT("a", 4000) AND col_2_blob = REPEAT("o", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:147
SELECT col_1_blob = REPEAT("c", 4000) FROM worklog5743
WHERE col_1_blob = REPEAT("c", 4000) AND col_2_blob = REPEAT("o", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:150
DELETE FROM worklog5743 WHERE col_1_blob = REPEAT("b", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:151
SELECT col_1_blob = REPEAT("c", 4000) FROM worklog5743;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:157
CREATE TABLE worklog5743 (
col_1_mediumblob MEDIUMBLOB  , col_2_mediumblob MEDIUMBLOB  ,
PRIMARY KEY (col_1_mediumblob(3072))
) ROW_FORMAT=DYNAMIC, engine = innodb;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:162
CREATE INDEX prefix_idx ON worklog5743(col_1_mediumblob (3072));
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:164
SELECT col_1_mediumblob = REPEAT("a", 4000),col_2_mediumblob = REPEAT("o", 4000)
FROM worklog5743;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:166
UPDATE worklog5743 SET col_1_mediumblob = REPEAT("c", 4000)
WHERE col_1_mediumblob = REPEAT("a", 4000)
AND col_2_mediumblob = REPEAT("o", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:169
SELECT col_1_mediumblob = REPEAT("c", 4000) FROM worklog5743
WHERE col_1_mediumblob = REPEAT("c", 4000)
AND col_2_mediumblob = REPEAT("o", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:173
DELETE FROM worklog5743 WHERE col_1_mediumblob = REPEAT("b", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:174
SELECT col_1_mediumblob = REPEAT("c", 4000) FROM worklog5743;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:179
CREATE TABLE worklog5743 (
col_1_longblob LONGBLOB  , col_2_longblob LONGBLOB  ,
PRIMARY KEY (col_1_longblob(3072))
) ROW_FORMAT=DYNAMIC, engine = innodb;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:184
CREATE INDEX prefix_idx ON worklog5743(col_1_longblob (3072));
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:186
SELECT col_1_longblob = REPEAT("a", 4000) , col_2_longblob = REPEAT("o", 4000)
FROM worklog5743;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:188
UPDATE worklog5743 SET col_1_longblob = REPEAT("c", 4000)
WHERE col_1_longblob = REPEAT("a", 4000)
AND col_2_longblob = REPEAT("o", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:191
SELECT col_1_longblob = REPEAT("c", 4000) FROM worklog5743
WHERE col_1_longblob = REPEAT("c", 4000)
AND col_2_longblob = REPEAT("o", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:195
DELETE FROM worklog5743 WHERE col_1_longblob = REPEAT("b", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:196
SELECT col_1_longblob = REPEAT("c", 4000) FROM worklog5743;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:201
CREATE TABLE worklog5743 (
col_1_varbinary VARBINARY (4000) , col_2_varbinary VARBINARY (4000) ,
PRIMARY KEY (col_1_varbinary(3072))
) ROW_FORMAT=DYNAMIC, engine = innodb;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:206
CREATE INDEX prefix_idx ON worklog5743(col_1_varbinary (3072));
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:208
SELECT col_1_varbinary = REPEAT("a", 4000) , col_2_varbinary = REPEAT("o", 4000)
FROM worklog5743;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:210
UPDATE worklog5743 SET col_1_varbinary = REPEAT("c", 4000)
WHERE col_1_varbinary = REPEAT("a", 4000)
AND col_2_varbinary = REPEAT("o", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:213
SELECT col_1_varbinary = REPEAT("c", 4000) FROM worklog5743
WHERE col_1_varbinary = REPEAT("c", 4000)
AND col_2_varbinary = REPEAT("o", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:217
DELETE FROM worklog5743 WHERE col_1_varbinary = REPEAT("b", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:218
SELECT col_1_varbinary = REPEAT("c", 4000) FROM worklog5743;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:223
CREATE TABLE worklog5743 (col_1_char CHAR (255) , col_2_char CHAR (255),
col_3_char CHAR (255), col_4_char CHAR (255),col_5_char CHAR (255),
col_6_char CHAR (255), col_7_char CHAR (255),col_8_char CHAR (255),
col_9_char CHAR (255), col_10_char CHAR (255),col_11_char CHAR (255),
col_12_char CHAR (255), col_13_char CHAR (255),col_14_char CHAR (255)
) charset latin1 ROW_FORMAT=DYNAMIC, engine = innodb;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:229
INSERT INTO worklog5743 VALUES(REPEAT("a", 255) , REPEAT("o", 255),
REPEAT("a", 255) , REPEAT("o", 255),REPEAT("a", 255),
REPEAT("a", 255) , REPEAT("o", 255),REPEAT("a", 255),
REPEAT("a", 255) , REPEAT("o", 255),REPEAT("a", 255),
REPEAT("a", 255) , REPEAT("o", 255),REPEAT("a", 255)
);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:236
CREATE INDEX prefix_idx ON worklog5743(col_1_char(250),col_2_char(250),
col_3_char(250),col_4_char(250),col_5_char(250),col_6_char(250),
col_7_char(250),col_8_char(250),col_9_char(250),col_10_char(250),
col_11_char(250),col_12_char(250),col_13_char(72)
);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:241
INSERT INTO worklog5743 VALUES(REPEAT("b", 255) , REPEAT("p", 255),
REPEAT("a", 255) , REPEAT("o", 255),REPEAT("a", 255),
REPEAT("a", 255) , REPEAT("o", 255),REPEAT("a", 255),
REPEAT("a", 255) , REPEAT("o", 255),REPEAT("a", 255),
REPEAT("a", 255) , REPEAT("o", 255),REPEAT("a", 255)
);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:247
SELECT col_1_char = REPEAT("a", 255) , col_2_char = REPEAT("o", 255) FROM worklog5743;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:248
UPDATE worklog5743 SET col_1_char = REPEAT("c", 255)
WHERE col_1_char = REPEAT("a", 255) AND col_2_char = REPEAT("o", 255);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:250
SELECT col_1_char = REPEAT("c", 255) FROM worklog5743
WHERE col_1_char = REPEAT("c", 255) AND col_2_char = REPEAT("o", 255);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:258
DELETE FROM worklog5743 WHERE col_1_char = REPEAT("b", 255);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:259
SELECT col_1_char = REPEAT("c", 255) FROM worklog5743;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:264
CREATE TABLE worklog5743 (col_1_binary BINARY (255) , col_2_binary BINARY (255),
col_3_binary BINARY(255),col_4_binary BINARY (255),col_5_binary BINARY (255),
col_6_binary BINARY(255),col_7_binary BINARY (255),col_8_binary BINARY (255),
col_9_binary BINARY(255),col_10_binary BINARY (255),col_11_binary BINARY (255),
col_12_binary BINARY(255),col_13_binary BINARY (255),col_14_binary BINARY (255)
) ROW_FORMAT=DYNAMIC, engine = innodb;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:270
INSERT INTO worklog5743 VALUES(REPEAT("a", 255) , REPEAT("o", 255),
REPEAT("a", 255) , REPEAT("o", 255), REPEAT("a", 255),
REPEAT("a", 255) , REPEAT("o", 255), REPEAT("a", 255),
REPEAT("a", 255) , REPEAT("o", 255), REPEAT("a", 255),
REPEAT("a", 255) , REPEAT("o", 255), REPEAT("a", 255)
);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:277
CREATE INDEX prefix_idx ON worklog5743(col_1_binary (250),col_2_binary (250),
col_3_binary (250),col_4_binary (250),col_5_binary (250),
col_6_binary (250),col_7_binary (250),col_8_binary (250),
col_9_binary (250),col_10_binary (250),col_11_binary (250),
col_12_binary (250),col_13_binary (72)
);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:283
INSERT INTO worklog5743 VALUES(REPEAT("b", 255) , REPEAT("p", 255),
REPEAT("a", 255) , REPEAT("o", 255), REPEAT("a", 255),
REPEAT("a", 255) , REPEAT("o", 255), REPEAT("a", 255),
REPEAT("a", 255) , REPEAT("o", 255), REPEAT("a", 255),
REPEAT("a", 255) , REPEAT("o", 255), REPEAT("a", 255)
);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:289
SELECT col_1_binary = REPEAT("a", 255) , col_2_binary = REPEAT("o", 255) FROM worklog5743;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:290
UPDATE worklog5743 SET col_1_binary = REPEAT("c", 255)
WHERE col_1_binary = REPEAT("a", 255)
AND col_2_binary = REPEAT("o", 255);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:293
SELECT col_1_binary = REPEAT("c", 255) FROM worklog5743
WHERE col_1_binary = REPEAT("c", 255)
AND col_2_binary = REPEAT("o", 255);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:302
DELETE FROM worklog5743 WHERE col_1_binary = REPEAT("b", 255);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:303
SELECT col_1_binary = REPEAT("c", 255) FROM worklog5743;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:311
CREATE TABLE worklog5743_key2 (
col_1_varchar VARCHAR (4000) , col_2_varchar VARCHAR (4000) ,
PRIMARY KEY (col_1_varchar(948))
) charset latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=2, engine = innodb;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:315
INSERT INTO worklog5743_key2 VALUES(REPEAT("a", 4000) , REPEAT("o", 4000));
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:317
INSERT INTO worklog5743_key2 VALUES(REPEAT("b", 4000) , REPEAT("p", 4000));
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:318
SELECT col_1_varchar  = REPEAT("a", 4000) , col_2_varchar = REPEAT("o", 4000)
FROM worklog5743_key2;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:320
UPDATE worklog5743_key2 SET col_1_varchar = REPEAT("c", 4000)
WHERE col_1_varchar = REPEAT("a", 4000) AND col_2_varchar = REPEAT("o", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:322
SELECT col_1_varchar = REPEAT("c", 4000) FROM worklog5743_key2
WHERE col_2_varchar = REPEAT("o", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:324
INSERT INTO worklog5743_key2 VALUES(REPEAT("a", 4000),REPEAT("o", 4000));
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:325
DELETE FROM worklog5743_key2 WHERE col_1_varchar = REPEAT("b", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:326
SELECT col_1_varchar = REPEAT("c", 4000) FROM worklog5743_key2;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:327
DROP TABLE worklog5743_key2;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:330
CREATE TABLE worklog5743_key4 (
col_1_varchar VARCHAR (4000) , col_2_varchar VARCHAR (4000) ,
PRIMARY KEY (col_1_varchar(1964))
) charset latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=4, engine = innodb;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:334
INSERT INTO worklog5743_key4 VALUES(REPEAT("a", 4000) , REPEAT("o", 4000));
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:336
INSERT INTO worklog5743_key4 VALUES(REPEAT("b", 4000) , REPEAT("p", 4000));
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:337
SELECT col_1_varchar  = REPEAT("a", 4000) , col_2_varchar = REPEAT("o", 4000)
FROM worklog5743_key4;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:339
UPDATE worklog5743_key4 SET col_1_varchar = REPEAT("c", 4000)
WHERE col_1_varchar = REPEAT("a", 4000)
AND col_2_varchar = REPEAT("o", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:342
SELECT col_1_varchar = REPEAT("b", 3500) FROM worklog5743_key4
WHERE col_1_varchar = REPEAT("c", 4000) AND col_2_varchar = REPEAT("o", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:344
INSERT INTO worklog5743_key4 VALUES(REPEAT("a", 4000),REPEAT("o", 4000));
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:345
DELETE FROM worklog5743_key4 WHERE col_1_varchar = REPEAT("b", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:346
SELECT col_1_varchar = REPEAT("c", 4000) FROM worklog5743_key4;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:347
DROP TABLE worklog5743_key4;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:350
CREATE TABLE worklog5743_key8 (
col_1_varchar VARCHAR (4000) , col_2_varchar VARCHAR (4000) ,
PRIMARY KEY (col_1_varchar(3072))
) charset latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8, engine = innodb;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:354
INSERT INTO worklog5743_key8 VALUES(REPEAT("a", 4000) , REPEAT("o", 4000));
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:356
INSERT INTO worklog5743_key8 VALUES(REPEAT("b", 4000) , REPEAT("p", 4000));
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:357
SELECT col_1_varchar  = REPEAT("a", 4000) , col_2_varchar = REPEAT("o", 4000)
FROM worklog5743_key8;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:359
UPDATE worklog5743_key8 SET col_1_varchar = REPEAT("c", 4000)
WHERE col_1_varchar = REPEAT("a", 4000) AND col_2_varchar = REPEAT("o", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:361
SELECT col_1_varchar = REPEAT("b", 3500) FROM worklog5743_key8
WHERE col_1_varchar = REPEAT("c", 4000) AND col_2_varchar = REPEAT("o", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:363
INSERT INTO worklog5743_key8 VALUES(REPEAT("a", 4000),REPEAT("o", 4000));
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:364
DELETE FROM worklog5743_key8 WHERE col_1_varchar = REPEAT("b", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:365
SELECT col_1_varchar = REPEAT("c", 4000) FROM worklog5743_key8;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:366
DROP TABLE worklog5743_key8;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:372
CREATE TABLE worklog5743_key2 (
col_1_text TEXT (4000) , col_2_text TEXT (4000) ,
PRIMARY KEY (col_1_text(948))
) charset latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=2, engine = innodb;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:379
SELECT col_1_text  = REPEAT("a", 4000) , col_2_text = REPEAT("o", 4000)
FROM worklog5743_key2;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:381
UPDATE worklog5743_key2 SET col_1_text = REPEAT("c", 4000)
WHERE col_1_text = REPEAT("a", 4000) AND col_2_text = REPEAT("o", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:383
SELECT col_1_text = REPEAT("b", 3500) FROM worklog5743_key2
WHERE col_1_text = REPEAT("c", 4000) AND col_2_text = REPEAT("o", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:386
DELETE FROM worklog5743_key2 WHERE col_1_text = REPEAT("b", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:387
SELECT col_1_text = REPEAT("c", 4000) FROM worklog5743_key2;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:391
CREATE TABLE worklog5743_key4 (
col_1_text TEXT (4000) , col_2_text TEXT (4000) ,
PRIMARY KEY (col_1_text(1964))
) charset latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=4, engine = innodb;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:398
SELECT col_1_text  = REPEAT("a", 4000) , col_2_text = REPEAT("o", 4000)
FROM worklog5743_key4;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:400
UPDATE worklog5743_key4 SET col_1_text = REPEAT("c", 4000)
WHERE col_1_text = REPEAT("a", 4000) AND col_2_text = REPEAT("o", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:402
SELECT col_1_text = REPEAT("b", 3500) FROM worklog5743_key4
WHERE col_1_text = REPEAT("c", 4000) AND col_2_text = REPEAT("o", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:405
DELETE FROM worklog5743_key4 WHERE col_1_text = REPEAT("b", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:406
SELECT col_1_text = REPEAT("c", 4000) FROM worklog5743_key4;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:410
CREATE TABLE worklog5743_key8 (
col_1_text TEXT (4000) , col_2_text TEXT (4000) ,
PRIMARY KEY (col_1_text(3072))
) charset latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8, engine = innodb;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:417
SELECT col_1_text  = REPEAT("a", 4000) , col_2_text = REPEAT("o", 4000)
FROM worklog5743_key8;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:419
UPDATE worklog5743_key8 SET col_1_text = REPEAT("c", 4000)
WHERE col_1_text = REPEAT("a", 4000) AND col_2_text = REPEAT("o", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:421
SELECT col_1_text = REPEAT("b", 3500) FROM worklog5743_key8
WHERE col_1_text = REPEAT("c", 4000) AND col_2_text = REPEAT("o", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:424
DELETE FROM worklog5743_key8 WHERE col_1_text = REPEAT("b", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:425
SELECT col_1_text = REPEAT("c", 4000) FROM worklog5743_key8;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:432
CREATE TABLE worklog5743_key2 (
col_1_blob BLOB (4000) , col_2_blob BLOB (4000) ,
PRIMARY KEY (col_1_blob(948))
) ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=2, engine = innodb;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:439
SELECT col_1_blob  = REPEAT("a", 4000) , col_2_blob = REPEAT("o", 4000)
FROM worklog5743_key2;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:441
UPDATE worklog5743_key2 SET col_1_blob = REPEAT("c", 4000)
WHERE col_1_blob = REPEAT("a", 4000) AND col_2_blob = REPEAT("o", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:443
SELECT col_1_blob = REPEAT("b", 3500) FROM worklog5743_key2
WHERE col_1_blob = REPEAT("c", 4000) AND col_2_blob = REPEAT("o", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:446
DELETE FROM worklog5743_key2 WHERE col_1_blob = REPEAT("b", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:447
SELECT col_1_blob = REPEAT("c", 4000) FROM worklog5743_key2;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:451
CREATE TABLE worklog5743_key4 (
col_1_blob BLOB (4000) , col_2_blob BLOB (4000) ,
PRIMARY KEY (col_1_blob(1964))
) ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=4, engine = innodb;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:458
SELECT col_1_blob  = REPEAT("a", 4000) , col_2_blob = REPEAT("o", 4000)
FROM worklog5743_key4;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:460
UPDATE worklog5743_key4 SET col_1_blob = REPEAT("c", 4000)
WHERE col_1_blob = REPEAT("a", 4000) AND col_2_blob = REPEAT("o", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:462
SELECT col_1_blob = REPEAT("b", 3500) FROM worklog5743_key4
WHERE col_1_blob = REPEAT("c", 4000) AND col_2_blob = REPEAT("o", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:465
DELETE FROM worklog5743_key4 WHERE col_1_blob = REPEAT("b", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:466
SELECT col_1_blob = REPEAT("c", 4000) FROM worklog5743_key4;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:470
CREATE TABLE worklog5743_key8 (
col_1_blob BLOB (4000) , col_2_blob BLOB (4000) ,
PRIMARY KEY (col_1_blob(3072))
) ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8, engine = innodb;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:477
SELECT col_1_blob  = REPEAT("a", 4000) , col_2_blob = REPEAT("o", 4000)
FROM worklog5743_key8;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:479
UPDATE worklog5743_key8 SET col_1_blob = REPEAT("c", 4000)
WHERE col_1_blob = REPEAT("a", 4000) AND col_2_blob = REPEAT("o", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:481
SELECT col_1_blob = REPEAT("b", 3500) FROM worklog5743_key8
WHERE col_1_blob = REPEAT("c", 4000) AND col_2_blob = REPEAT("o", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:484
DELETE FROM worklog5743_key8 WHERE col_1_blob = REPEAT("b", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:485
SELECT col_1_blob = REPEAT("c", 4000) FROM worklog5743_key8;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:493
CREATE TABLE worklog5743 (
col_1_varbinary VARBINARY (4000) , col_2_varchar VARCHAR (4000) ,
col_3_text TEXT (4000), col_4_blob BLOB (4000), col_5_text TEXT (4000),
col_6_varchar VARCHAR (4000), col_7_binary BINARY (255)
) charset latin1 ROW_FORMAT=DYNAMIC, engine = innodb;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:498
INSERT INTO worklog5743 VALUES(REPEAT("a", 4000) , REPEAT("o", 4000),
REPEAT("a", 4000) , REPEAT("o", 4000), REPEAT("a", 4000),
REPEAT("a", 4000) ,  REPEAT("a", 255)
);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:505
CREATE INDEX prefix_idx1 ON worklog5743(col_1_varbinary (3072));
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:506
CREATE INDEX prefix_idx2 ON worklog5743(col_2_varchar (3072));
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:508
INSERT INTO worklog5743 VALUES(REPEAT("b", 4000) , REPEAT("p", 4000),
REPEAT("a", 4000) , REPEAT("o", 4000), REPEAT("a", 4000),
REPEAT("a", 4000) , REPEAT("a", 255)
);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:512
SELECT col_1_varbinary = REPEAT("a", 4000) , col_2_varchar = REPEAT("o", 4000)
FROM worklog5743;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:514
UPDATE worklog5743 SET col_1_varbinary = REPEAT("c", 4000)
WHERE col_1_varbinary = REPEAT("a", 4000) AND col_2_varchar = REPEAT("o", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:516
SELECT col_1_varbinary = REPEAT("c", 4000) FROM worklog5743
WHERE col_1_varbinary = REPEAT("c", 4000) AND col_2_varchar = REPEAT("o", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:533
CREATE INDEX prefix_idx3 ON worklog5743(col_3_text (3072));
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:534
CREATE INDEX prefix_idx4 ON worklog5743(col_4_blob (3072));
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:535
CREATE INDEX prefix_idx5 ON worklog5743(col_5_text (3072));
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:548
CREATE TABLE worklog5743 (
col_1_varbinary VARBINARY (4000) , col_2_varchar VARCHAR (4000) ,
col_3_text TEXT (4000), col_4_blob BLOB (4000),col_5_text TEXT (4000),
col_6_varchar VARCHAR (4000), col_7_binary BINARY (255)
) charset latin1 ROW_FORMAT=DYNAMIC, engine = innodb;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:612
CREATE INDEX prefix_idx ON worklog5743(col_1_text (1024));
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:630
CREATE INDEX prefix_idx ON worklog5743(col_1_varchar (1024));
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:653
CREATE INDEX prefix_idx2 ON worklog5743(col_2_varchar (500));
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:654
CREATE INDEX prefix_idx3 ON worklog5743(col_3_text (500));
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:722
INSERT INTO worklog5743 VALUES(REPEAT("a", 200) , REPEAT("o", 200));
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:723
SELECT col_1_text = REPEAT("a", 200) , col_2_text  = REPEAT("o", 200) FROM
worklog5743;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:736
INSERT INTO worklog5743 VALUES(REPEAT("b", 200) , REPEAT("o", 200));
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:748
SELECT col_1_text = REPEAT("b", 200) , col_2_text = REPEAT("o", 200) FROM
worklog5743;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:808
DELETE FROM worklog5743 WHERE col_1_text = REPEAT("a", 200);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:911
SELECT tbl1.col_1_varchar = tbl2.col_1_varchar
FROM worklog5743 tbl1 , worklog5743 tbl2
WHERE tbl1.col_1_varchar = tbl2.col_1_varchar ;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:916
SELECT tbl1.col_1_varchar = REPEAT("c", 4000) FROM worklog5743 tbl1
WHERE col_1_varchar IN (SELECT tbl2.col_1_varchar FROM worklog5743 tbl2) ;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:918
SELECT tbl1.col_1_varchar = REPEAT("c", 4000) FROM worklog5743 tbl1
WHERE col_1_varchar NOT IN (SELECT tbl2.col_1_varchar FROM worklog5743 tbl2) ;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:920
SELECT tbl1.col_1_varchar = REPEAT("c", 4000) FROM worklog5743 tbl1 WHERE
col_1_varchar IN (SELECT tbl2.col_1_varchar FROM worklog5743 tbl2)
AND col_1_varchar = REPEAT("c", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:923
SELECT tbl1.col_1_varchar = REPEAT("c", 4000) FROM worklog5743 tbl1
WHERE col_1_varchar in (
SELECT tbl2.col_1_varchar FROM worklog5743 tbl2
WHERE tbl1.col_1_varchar != tbl2.col_1_varchar
) ;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:928
SELECT tbl1.col_1_varchar = REPEAT("c", 4000) FROM worklog5743 tbl1
WHERE col_1_varchar in (
SELECT tbl2.col_1_varchar FROM worklog5743 tbl2
WHERE tbl1.col_1_varchar = tbl2.col_1_varchar
) ;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:935
SELECT
REVERSE(col_1_varchar) = REPEAT("c", 4000) ,
REVERSE(REVERSE(col_1_varchar)) = REPEAT("c", 4000)
FROM worklog5743;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:939
SELECT
UPPER(col_1_varchar) = REPEAT("c", 4000) ,
UPPER(col_1_varchar) = REPEAT("C", 4000) ,
LOWER(UPPER(col_1_varchar)) = REPEAT("c", 4000)
FROM worklog5743;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:944
SELECT
col_1_varchar = REPEAT("c", 4000)
FROM worklog5743 WHERE col_1_varchar like '%c__%';
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:947
SELECT SUBSTRING(INSERT(col_1_varchar, 1, 4, 'kkkk'),1,10) FROM worklog5743 ;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:948
SELECT CONCAT(SUBSTRING(col_1_varchar,-5,3),'append') FROM worklog5743 ;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:955
CREATE TABLE worklog5743 (
col_1_varchar VARCHAR (4000) ,
col_2_varchar VARCHAR (4000) ,
UNIQUE INDEX (col_1_varchar(3072))
) charset latin1 ROW_FORMAT=DYNAMIC, engine = innodb;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:960
INSERT INTO worklog5743
VALUES(concat(REPEAT("a", 2000),REPEAT("b", 1000),REPEAT("c", 1000)), REPEAT("o", 4000));
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:962
INSERT INTO worklog5743
VALUES(concat(REPEAT("a", 2000),REPEAT("b", 2000)), REPEAT("o", 4000));
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:964
INSERT INTO worklog5743 VALUES(NULL,NULL);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:970
SELECT col_1_varchar FROM worklog5743 WHERE col_1_varchar IS NULL;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:971
SELECT col_1_varchar = concat(REPEAT("a", 2000),REPEAT("b", 2000))
FROM worklog5743 WHERE col_1_varchar IS NOT NULL ORDER BY 1;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:979
CREATE TABLE worklog5743 (
col_1_varchar VARCHAR (4000) , col_2_varchar VARCHAR (4000) ,
PRIMARY KEY (col_1_varchar(3072))) charset latin1 ROW_FORMAT=DYNAMIC, engine = innodb;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:987
DROP INDEX prefix_idx ON worklog5743;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:1014
ALTER TABLE worklog5743 DROP PRIMARY KEY;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:1025
ALTER TABLE worklog5743 ADD PRIMARY KEY (col_1_varchar(3072));
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:1071
CREATE TABLE worklog5743 (
col_1_varchar VARCHAR(4000) , col_2_varchar VARCHAR(4000) ,
PRIMARY KEY (col_1_varchar (3072))
) charset latin1 ROW_FORMAT=DYNAMIC, engine = innodb;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:1075
INSERT INTO worklog5743 VALUES(REPEAT("c", 3500) , REPEAT("o", 3500));
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:1084
SELECT col_1_varchar = REPEAT("c", 3500) , col_2_varchar = REPEAT("o", 3500)
FROM worklog5743;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:1091
SELECT col_1_varchar = REPEAT("b", 3500) FROM worklog5743
WHERE col_2_varchar = REPEAT("o", 3500);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:1098
INSERT INTO worklog5743 VALUES(REPEAT("k", 3500),REPEAT("p", 3500));
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:1101
UPDATE worklog5743 SET col_1_varchar  = REPEAT("b", 3500)
WHERE col_1_varchar = REPEAT("a", 3500)
AND col_2_varchar = REPEAT("o", 3500);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:1109
DELETE FROM worklog5743 WHERE col_1_varchar  = REPEAT("b", 3500);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:1110
SELECT col_1_varchar = REPEAT("a", 3500) FROM worklog5743
WHERE col_2_varchar = REPEAT("p", 3500);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:1127
CREATE TABLE worklog5743 (
col_1_varbinary VARBINARY (4000) , col_2_varbinary VARBINARY (4000) ,
PRIMARY KEY (col_1_varbinary(3072))) ROW_FORMAT=DYNAMIC, engine = innodb;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:1142
DELETE FROM worklog5743 WHERE col_1_varbinary = REPEAT("c", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:1148
SELECT col_1_varbinary = REPEAT("b", 4000) FROM worklog5743
WHERE col_1_varbinary = REPEAT("b", 4000)
AND col_2_varbinary = REPEAT("p", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:1154
CREATE INDEX prefix_idx ON worklog5743(col_1_varbinary (2000));
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:1156
SELECT col_1_varbinary = REPEAT("a", 4000) FROM worklog5743;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:1172
CREATE INDEX prefix_idx ON worklog5743(col_1_varbinary (4000));
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:1190
CREATE TABLE worklog5743 (col_1_text TEXT (4000) , col_2_text TEXT (4000) ,
PRIMARY KEY (col_1_text(500))
) charset latin1 ROW_FORMAT=DYNAMIC, engine = innodb;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:1204
DELETE FROM worklog5743 WHERE col_1_text = REPEAT("c", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:1209
SELECT col_1_text = REPEAT("b", 4000) FROM worklog5743
WHERE col_1_text = REPEAT("b", 4000) AND col_2_text = REPEAT("p", 4000);
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:1213
CREATE INDEX prefix_idx ON worklog5743(col_1_text (1000));
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:1215
SELECT col_1_text = REPEAT("a", 4000) FROM worklog5743;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:1230
CREATE INDEX prefix_idx ON worklog5743(col_1_text (4000));
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:1246
CREATE TABLE worklog5743 (
col_1_text TEXT (4000) , col_2_text TEXT (4000) ,
PRIMARY KEY (col_1_text(948))
) charset latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=2, engine = innodb;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:1272
ALTER TABLE worklog5743 ADD PRIMARY KEY (col_1_text (700));
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:1288
ALTER TABLE worklog5743 ADD PRIMARY KEY (col_1_text (950));
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:1304
CREATE TABLE worklog5743 (
col_1_varchar VARCHAR (4000) , PRIMARY KEY (col_1_varchar(3072))
) charset latin1 ROW_FORMAT=DYNAMIC, engine = innodb;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:1308
ALTER TABLE worklog5743 ADD PRIMARY KEY (col_1_varchar (900));
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:1319
ALTER TABLE worklog5743 ADD PRIMARY KEY (col_1_varchar (3073));
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:1323
CREATE TABLE worklog5743 (
col_1_BLOB BLOB (4000) , PRIMARY KEY (col_1_BLOB(3072))
) ROW_FORMAT=DYNAMIC, engine = innodb;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:1327
ALTER TABLE worklog5743 ADD PRIMARY KEY (col_1_BLOB (500));
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:1335
ALTER TABLE worklog5743 ADD PRIMARY KEY (col_1_BLOB (3073));
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:1341
CREATE TABLE worklog5743 (
col_1_varchar VARCHAR (4000) , col_2_varchar VARCHAR (4000)
) charset latin1 ROW_FORMAT=DYNAMIC, engine = innodb;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:1358
SHOW CREATE TABLE worklog5743;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:1365
CREATE TABLE worklog5743 (
col_1_varchar VARCHAR (4000) , col_2_varchar VARCHAR (4000) ,
PRIMARY KEY (col_1_varchar(767))
) charset latin1 engine = innodb ROW_FORMAT=COMPACT;
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:1369
INSERT INTO worklog5743 VALUES(REPEAT('a',4000),REPEAT('b',4000));
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:1373
CREATE INDEX prefix_idx ON worklog5743(col_1_varchar (1000));
--#
-- source: suite/innodb_zip/t/prefix_index_liftedlimit.test:1374
CREATE INDEX prefix_idx ON worklog5743(col_1_varchar (767));
--#
-- source: suite/innodb_zip/t/restart.test:13
call mtr.add_suppression("\\[ERROR\\]  Error number 17 means 'File exists'");
--#
-- source: suite/innodb_zip/t/restart.test:14
call mtr.add_suppression("\\[ERROR\\]  Operating system error number (17|80) in a file operation.");
--#
-- source: suite/innodb_zip/t/restart.test:15
call mtr.add_suppression("\\[ERROR\\]  The link file: .* already exists.");
--#
-- source: suite/innodb_zip/t/restart.test:16
call mtr.add_suppression("\\[ERROR\\]  Cannot open datafile for read-only:");
--#
-- source: suite/innodb_zip/t/restart.test:17
call mtr.add_suppression("\\[ERROR\\]  Operating system error number 2 in a file operation.");
--#
-- source: suite/innodb_zip/t/restart.test:18
call mtr.add_suppression("\\[ERROR\\]  The error means the system cannot find the path specified.");
--#
-- source: suite/innodb_zip/t/restart.test:19
call mtr.add_suppression("\\[ERROR\\]  If you are installing InnoDB, remember that you must create directories yourself, InnoDB does not create them.");
--#
-- source: suite/innodb_zip/t/restart.test:20
call mtr.add_suppression("\\[Warning\\]  Tablespace .*, name 'innodb_file_per_table.*', file '.*alt_dir/move_test/.*\.ibd' has been moved to '.*alt_dir_moved/move_test/.*\.ibd'");
--#
-- source: suite/innodb_zip/t/restart.test:60
CREATE TABLE t1_restart(c1 BIGINT AUTO_INCREMENT KEY, c2 CHAR(10), c3 VARCHAR(100), c4 DATE, c5 TEXT)
	ROW_FORMAT=REDUNDANT  ENGINE=InnoDB;
--#
-- source: suite/innodb_zip/t/restart.test:62
INSERT INTO t1_restart VALUES (1000000000, 'MySQL', 'InnoDB', '2011-11-11', 'Read this after reboot');
--#
-- source: suite/innodb_zip/t/restart.test:68
SHOW CREATE TABLE t1_restart;
--#
-- source: suite/innodb_zip/t/restart.test:69
SELECT count(*) FROM t1_restart;
--#
-- source: suite/innodb_zip/t/restart.test:74
CREATE TABLE t2_restart(c1 BIGINT AUTO_INCREMENT KEY, c2 CHAR(10), c3 VARCHAR(100), c4 DATE, c5 TEXT)
	ROW_FORMAT=COMPACT  ENGINE=InnoDB;
--#
-- source: suite/innodb_zip/t/restart.test:76
INSERT INTO t2_restart VALUES (1000000000, 'MySQL', 'InnoDB', '2011-11-11', 'Read this after reboot');
--#
-- source: suite/innodb_zip/t/restart.test:82
SHOW CREATE TABLE t2_restart;
--#
-- source: suite/innodb_zip/t/restart.test:83
SELECT count(*) FROM t2_restart;
--#
-- source: suite/innodb_zip/t/restart.test:88
CREATE TABLE t3_restart(c1 BIGINT AUTO_INCREMENT KEY, c2 CHAR(10), c3 VARCHAR(100), c4 DATE, c5 TEXT)
	ROW_FORMAT=COMPRESSED  KEY_BLOCK_SIZE=2  ENGINE=InnoDB;
--#
-- source: suite/innodb_zip/t/restart.test:90
INSERT INTO t3_restart VALUES (1000000000, 'MySQL', 'InnoDB', '2011-11-11', 'Read this after reboot');
--#
-- source: suite/innodb_zip/t/restart.test:96
SHOW CREATE TABLE t3_restart;
--#
-- source: suite/innodb_zip/t/restart.test:97
SELECT count(*) FROM t3_restart;
--#
-- source: suite/innodb_zip/t/restart.test:102
CREATE TABLE t4_restart(c1 BIGINT AUTO_INCREMENT KEY, c2 CHAR(10), c3 VARCHAR(100), c4 DATE, c5 TEXT)
	ROW_FORMAT=DYNAMIC  ENGINE=InnoDB;
--#
-- source: suite/innodb_zip/t/restart.test:104
INSERT INTO t4_restart VALUES (1000000000, 'MySQL', 'InnoDB', '2011-11-11', 'Read this after reboot');
--#
-- source: suite/innodb_zip/t/restart.test:110
SHOW CREATE TABLE t4_restart;
--#
-- source: suite/innodb_zip/t/restart.test:111
SELECT count(*) FROM t4_restart;
--#
-- source: suite/innodb_zip/t/restart.test:120
INSERT INTO t5_restart VALUES (1000000000, 'MySQL', 'InnoDB', '2011-11-11', 'Read this after reboot');
--#
-- source: suite/innodb_zip/t/restart.test:126
SHOW CREATE TABLE t5_restart;
--#
-- source: suite/innodb_zip/t/restart.test:127
SELECT count(*) FROM t5_restart;
--#
-- source: suite/innodb_zip/t/restart.test:140
INSERT INTO t6_restart VALUES (0, 'MySQL', 'InnoDB', '2011-11-11', 'Read this after reboot');
--#
-- source: suite/innodb_zip/t/restart.test:146
SHOW CREATE TABLE t6_restart;
--#
-- source: suite/innodb_zip/t/restart.test:147
SELECT count(*) FROM t6_restart;
--#
-- source: suite/innodb_zip/t/restart.test:164
INSERT INTO t7_restart VALUES (0, 'MySQL', 'InnoDB', '2011-11-11', 'Read this after reboot');
--#
-- source: suite/innodb_zip/t/restart.test:170
SHOW CREATE TABLE t7_restart;
--#
-- source: suite/innodb_zip/t/restart.test:171
SELECT count(*) FROM t7_restart;
--#
-- source: suite/innodb_zip/t/restart.test:177
CREATE TABLE t8_restart(c1 BIGINT AUTO_INCREMENT KEY, c2 CHAR(10), c3 VARCHAR(100), c4 DATE, c5 TEXT)
	ROW_FORMAT=COMPACT  ENGINE=InnoDB TABLESPACE=s1_restart;
--#
-- source: suite/innodb_zip/t/restart.test:179
INSERT INTO t8_restart VALUES (1000000000, 'MySQL', 'InnoDB', '2011-11-11', 'Read this after reboot');
--#
-- source: suite/innodb_zip/t/restart.test:185
SHOW CREATE TABLE t8_restart;
--#
-- source: suite/innodb_zip/t/restart.test:186
SELECT count(*) FROM t8_restart;
--#
-- source: suite/innodb_zip/t/restart.test:187
CREATE TABLE t9_restart(c1 BIGINT AUTO_INCREMENT KEY, c2 CHAR(10), c3 VARCHAR(100), c4 DATE, c5 TEXT)
	ROW_FORMAT=DYNAMIC  ENGINE=InnoDB TABLESPACE=s1_restart;
--#
-- source: suite/innodb_zip/t/restart.test:189
INSERT INTO t9_restart VALUES (1000000000, 'MySQL', 'InnoDB', '2011-11-11', 'Read this after reboot');
--#
-- source: suite/innodb_zip/t/restart.test:195
SHOW CREATE TABLE t9_restart;
--#
-- source: suite/innodb_zip/t/restart.test:196
SELECT count(*) FROM t9_restart;
--#
-- source: suite/innodb_zip/t/restart.test:269
DROP TABLE t1_restart;
--#
-- source: suite/innodb_zip/t/restart.test:270
DROP TABLE t2_restart;
--#
-- source: suite/innodb_zip/t/restart.test:271
DROP TABLE t3_restart;
--#
-- source: suite/innodb_zip/t/restart.test:274
DROP TABLE t8_restart;
--#
-- source: suite/innodb_zip/t/restart.test:275
DROP TABLE t9_restart;
--#
-- source: suite/innodb_zip/t/restart.test:281
TRUNCATE TABLE t5_restart;
--#
-- source: suite/innodb_zip/t/restart.test:282
ALTER TABLE t6_restart TRUNCATE PARTITION p2;
--#
-- source: suite/innodb_zip/t/restart.test:283
ALTER TABLE t7_restart TRUNCATE PARTITION p1;
--#
-- source: suite/innodb_zip/t/restart.test:357
RENAME TABLE t5_restart TO t55_restart;
--#
-- source: suite/innodb_zip/t/restart.test:358
RENAME TABLE t6_restart TO t66_restart;
--#
-- source: suite/innodb_zip/t/restart.test:359
RENAME TABLE t7_restart TO t77_restart;
--#
-- source: suite/innodb_zip/t/restart.test:364
SELECT count(*) FROM t55_restart;
--#
-- source: suite/innodb_zip/t/restart.test:366
SHOW CREATE TABLE t55_restart;
--#
-- source: suite/innodb_zip/t/restart.test:369
SELECT count(*) FROM t66_restart;
--#
-- source: suite/innodb_zip/t/restart.test:371
SHOW CREATE TABLE t66_restart;
--#
-- source: suite/innodb_zip/t/restart.test:374
SELECT count(*) FROM t77_restart;
--#
-- source: suite/innodb_zip/t/restart.test:376
SHOW CREATE TABLE t77_restart;
--#
-- source: suite/innodb_zip/t/transportable_tbsp_debug_zip.test:23
SET SESSION innodb_strict_mode=1;
--#
-- source: suite/innodb_zip/t/transportable_tbsp_debug_zip.test:24
SELECT @@SESSION.innodb_strict_mode;
--#
-- source: suite/innodb_zip/t/transportable_tbsp_debug_zip.test:32
CREATE TABLE test_wl5522.t1 (c1 INT) ENGINE = Innodb
ROW_FORMAT=COMPRESSED;
--#
-- source: suite/innodb_zip/t/transportable_tbsp_debug_zip.test:320
CREATE TABLE test_wl5522.t1 (
	c1 BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
	c2 BIGINT,
	c3 VARCHAR(2048),
	c4 VARCHAR(2048),
	INDEX idx1(c2),
	INDEX idx2(c3(512)),
	INDEX idx3(c4(512))) Engine=InnoDB
        ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8;
--#
-- source: suite/innodb_zip/t/transportable_tbsp_debug_zip.test:438
CREATE TABLE test_wl5522.t1 (c1 INT, c2 VARCHAR(1024), c3 BLOB) ENGINE = Innodb
ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=4;
--#
-- source: suite/innodb_zip/t/transportable_tbsp_debug_zip.test:441
INSERT IGNORE INTO test_wl5522.t1 VALUES
	(100, REPEAT('Karanbir', 899), REPEAT('Ajeeth', 1200));
--#
-- source: suite/innodb_zip/t/transportable_tbsp_debug_zip.test:710
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* Unsupported tablespace format");
--#
-- source: suite/innodb_zip/t/transportable_tbsp_debug_zip.test:712
call mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* Ignoring tablespace `test_wl5522/t1` because it could not be opened.");
--#
-- source: suite/innodb_zip/t/transportable_tbsp_debug_zip.test:713
call mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* Monitor ibuf_merges is already enabled");
--#
-- source: suite/innodb_zip/t/transportable_tbsp_debug_zip.test:714
call mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* Monitor ibuf_merges_insert is already enabled");
--#
-- source: suite/innodb_zip/t/transportable_tbsp_debug_zip.test:715
call mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* Tablespace for table .* is set as discarded.");
--#
-- source: suite/innodb_zip/t/transportable_tbsp_debug_zip.test:718
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* Operating system error number 32 in a file operation.");
--#
-- source: suite/innodb_zip/t/transportable_tbsp_debug_zip.test:719
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* The error means that another program is using InnoDB's files.");
--#
-- source: suite/innodb_zip/t/transportable_tbsp_zip.test:8
call mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* cannot calculate statistics for table `test`\.`t1` because the \.ibd file is missing");
--#
-- source: suite/innodb_zip/t/transportable_tbsp_zip.test:9
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* Unable to import tablespace `test`\.`t1` because it already exists.  Please DISCARD the tablespace before IMPORT.");
--#
-- source: suite/innodb_zip/t/transportable_tbsp_zip.test:27
CREATE TABLE t1
(a INT AUTO_INCREMENT PRIMARY KEY,
 b char(22),
 c varchar(255),
 KEY (b))
ENGINE = InnoDB ROW_FORMAT=COMPRESSED ;
--#
-- source: suite/innodb_zip/t/transportable_tbsp_zip.test:73
SET innodb_strict_mode=off;
--#
-- source: suite/innodb_zip/t/transportable_tbsp_zip.test:75
SET innodb_strict_mode=default;
--#
-- source: suite/innodb_zip/t/transportable_tbsp_zip.test:97
CREATE TABLE t1(
	c1 INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
	c2 INT) ENGINE=InnoDB  ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=1;
--#
-- source: suite/innodb_zip/t/transportable_tbsp_zip.test:108
CREATE TABLE t1(
	c1 INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
	c2 INT) ENGINE=InnoDB  ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=2;
--#
-- source: suite/innodb_zip/t/transportable_tbsp_zip.test:159
CREATE TABLE t1(
	c1 INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
	c2 INT) ENGINE=InnoDB  ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=4;
--#
-- source: suite/innodb_zip/t/transportable_tbsp_zip.test:213
CREATE TABLE t1(
	c1 INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
	c2 INT, INDEX(c2)) ENGINE=InnoDB
        ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8;
--#
-- source: suite/innodb_zip/t/transportable_tbsp_zip.test:266
CREATE TABLE t1(
	c1 INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
	c2 INT, INDEX idx(c2)) ENGINE=InnoDB
        ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=16;
--#
-- source: suite/innodb_zip/t/transportable_tbsp_zip.test:291
CREATE TABLE t1(
	c1 INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
	c2 INT, INDEX x(c2)) ENGINE=InnoDB
        ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=16;
--#
-- source: suite/innodb_zip/t/transportable_tbsp_zip.test:362
CREATE TABLE t1(
	c1 INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
	c2 INT, INDEX idx(c2)) ENGINE=InnoDB
        ROW_FORMAT=COMPRESSED;
--#
-- source: suite/innodb_zip/t/transportable_tbsp_zip.test:389
CREATE TABLE t1(
	c1 INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
	c2 INT) ENGINE=InnoDB
        ROW_FORMAT=COMPRESSED;
--#
-- source: suite/innodb_zip/t/transportable_tbsp_zip.test:416
CREATE TABLE t1(
	c1 INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
	c2 INT,
	c3 INT, INDEX idx(c2)) ENGINE=InnoDB
        ROW_FORMAT=COMPRESSED;
--#
-- source: suite/innodb_zip/t/transportable_tbsp_zip.test:444
CREATE TABLE t1(
	c1 INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
	c2 BIGINT, INDEX idx(c2)) ENGINE=InnoDB
        ROW_FORMAT=COMPRESSED;
--#
-- source: suite/innodb_zip/t/transportable_tbsp_zip.test:471
CREATE TABLE t1(
        c1 INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
        c2 INT, INDEX idx(c2)) ENGINE=InnoDB
        ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=4;
--#
-- source: suite/innodb_zip/t/undo_log_tmp_table.test:32
call mtr.ADD_suppression(".*Resizing redo log.*");
--#
-- source: suite/innodb_zip/t/undo_log_tmp_table.test:33
call mtr.ADD_suppression(".*Starting to delete and rewrite redo log files.*");
--#
-- source: suite/innodb_zip/t/undo_log_tmp_table.test:34
call mtr.ADD_suppression(".*New redo log files created.*");
--#
-- source: suite/innodb_zip/t/zip.test:9
set session innodb_strict_mode=0;
--#
-- source: suite/innodb_zip/t/zip.test:13
create table t0(a int primary key) engine=innodb row_format=compressed;
--#
-- source: suite/innodb_zip/t/zip.test:14
create table t00(a int primary key) engine=innodb
key_block_size=4 row_format=compressed;
--#
-- source: suite/innodb_zip/t/zip.test:16
create table t1(a int primary key) engine=innodb row_format=dynamic;
--#
-- source: suite/innodb_zip/t/zip.test:17
create table t2(a int primary key) engine=innodb row_format=redundant;
--#
-- source: suite/innodb_zip/t/zip.test:18
create table t3(a int primary key) engine=innodb row_format=compact;
--#
-- source: suite/innodb_zip/t/zip.test:19
create table t4(a int primary key) engine=innodb key_block_size=9;
--#
-- source: suite/innodb_zip/t/zip.test:20
create table t5(a int primary key) engine=innodb
key_block_size=1 row_format=redundant;
--#
-- source: suite/innodb_zip/t/zip.test:24
create table t6(a int primary key) engine=innodb
key_block_size=1 row_format=redundant;
--#
-- source: suite/innodb_zip/t/zip.test:26
create table t7(a int primary key) engine=innodb
key_block_size=1 row_format=redundant;
--#
-- source: suite/innodb_zip/t/zip.test:28
create table t8(a int primary key) engine=innodb
key_block_size=1 row_format=fixed;
--#
-- source: suite/innodb_zip/t/zip.test:30
create table t9(a int primary key) engine=innodb
key_block_size=1 row_format=compact;
--#
-- source: suite/innodb_zip/t/zip.test:32
create table t10(a int primary key) engine=innodb
key_block_size=1 row_format=dynamic;
--#
-- source: suite/innodb_zip/t/zip.test:34
create table t11(a int primary key) engine=innodb
key_block_size=1 row_format=compressed;
--#
-- source: suite/innodb_zip/t/zip.test:36
create table t12(a int primary key) engine=innodb
key_block_size=1;
--#
-- source: suite/innodb_zip/t/zip.test:38
create table t13(a int primary key) engine=innodb
row_format=compressed;
--#
-- source: suite/innodb_zip/t/zip.test:40
create table t14(a int primary key) engine=innodb key_block_size=9;
--#
-- source: suite/innodb_zip/t/zip.test:42
analyze table t0 ,t00 ,t1 ,t2 ,t3 ,t4 ,t5 ,t6 ,t7 ,t8 ,t9 ,t10 ,t11 ,t12 ,t13 ,t14;
--#
-- source: suite/innodb_zip/t/zip.test:47
drop table t0,t00,t2,t3,t4,t5,t6,t7,t8,t9,t10,t11,t12,t13,t14;
--#
-- source: suite/innodb_zip/t/zip.test:49
alter table t1 row_format=dynamic;
--#
-- source: suite/innodb_zip/t/zip.test:57
alter table t1 row_format=redundant;
--#
-- source: suite/innodb_zip/t/zip.test:63
create table t1(a int not null, b text, index(b(10))) engine=innodb
key_block_size=1;
--#
-- source: suite/innodb_zip/t/zip.test:66
create table t2(b text)engine=innodb;
--#
-- source: suite/innodb_zip/t/zip.test:67
insert into t2 values(concat('1abcdefghijklmnopqrstuvwxyz', repeat('A',5000)));
--#
-- source: suite/innodb_zip/t/zip.test:69
insert into t1 select 1, b from t2;
--#
-- source: suite/innodb_zip/t/zip.test:77
update t1 set b=repeat('B',100);
--#
-- source: suite/innodb_zip/t/zip.test:80
select a,left(b,40) from t1 natural join t2;
--#
-- source: suite/innodb_zip/t/zip.test:106
create table t1( c1 int not null, c2 blob, c3 blob, c4 blob,
		primary key(c1, c2(22), c3(22)))
		engine = innodb row_format = dynamic;
--#
-- source: suite/innodb_zip/t/zip.test:110
insert into t1 values(1, repeat('A', 20000), repeat('B', 20000),
			repeat('C', 20000));
--#
-- source: suite/innodb_zip/t/zip.test:113
update t1 set c3 = repeat('D', 20000) where c1 = 1;
--#
-- source: suite/innodb_zip/t/zip.test:119
select count(*) from t1 where c2 = repeat('A', 20000);
--#
-- source: suite/innodb_zip/t/zip.test:120
select count(*) from t1 where c3 = repeat('D', 20000);
--#
-- source: suite/innodb_zip/t/zip.test:121
select count(*) from t1 where c4 = repeat('C', 20000);
--#
-- source: suite/innodb_zip/t/zip.test:123
update t1 set c3 = repeat('E', 20000) where c1 = 1;
--#
-- source: suite/innodb_zip/t/zip.test:131
set innodb_strict_mode = off;
--#
-- source: suite/innodb_zip/t/zip.test:132
create table t1 (id int primary key) engine = innodb key_block_size = 0;
--#
-- source: suite/innodb_zip/t/zip.test:136
set innodb_strict_mode = on;
--#
-- source: suite/innodb_zip/t/zip.test:143
create table t2 (id int primary key) engine = innodb key_block_size = 9;
--#
-- source: suite/innodb_zip/t/zip.test:147
create table t3 (id int primary key) engine = innodb key_block_size = 1;
--#
-- source: suite/innodb_zip/t/zip.test:148
create table t4 (id int primary key) engine = innodb key_block_size = 2;
--#
-- source: suite/innodb_zip/t/zip.test:149
create table t5 (id int primary key) engine = innodb key_block_size = 4;
--#
-- source: suite/innodb_zip/t/zip.test:156
create table t8 (id int primary key) engine = innodb row_format = compressed;
--#
-- source: suite/innodb_zip/t/zip.test:157
create table t9 (id int primary key) engine = innodb row_format = dynamic;
--#
-- source: suite/innodb_zip/t/zip.test:158
create table t10(id int primary key) engine = innodb row_format = compact;
--#
-- source: suite/innodb_zip/t/zip.test:159
create table t11(id int primary key) engine = innodb row_format = redundant;
--#
-- source: suite/innodb_zip/t/zip.test:164
analyze table t5;
--#
-- source: suite/innodb_zip/t/zip.test:165
analyze table t8;
--#
-- source: suite/innodb_zip/t/zip.test:166
analyze table t9;
--#
-- source: suite/innodb_zip/t/zip.test:167
analyze table t10;
--#
-- source: suite/innodb_zip/t/zip.test:168
analyze table t11;
--#
-- source: suite/innodb_zip/t/zip.test:171
drop table t1, t3, t4, t5, t8, t9, t10, t11;
--#
-- source: suite/innodb_zip/t/zip.test:174
create table t1 (id int primary key) engine = innodb
key_block_size = 4 row_format = compressed;
--#
-- source: suite/innodb_zip/t/zip.test:178
create table t2 (id int primary key) engine = innodb
key_block_size = 4 row_format = redundant;
--#
-- source: suite/innodb_zip/t/zip.test:183
create table t3 (id int primary key) engine = innodb
key_block_size = 4 row_format = compact;
--#
-- source: suite/innodb_zip/t/zip.test:188
create table t4 (id int primary key) engine = innodb
key_block_size = 4 row_format = dynamic;
--#
-- source: suite/innodb_zip/t/zip.test:192
create table t5 (id int primary key) engine = innodb
key_block_size = 4 row_format = default;
--#
-- source: suite/innodb_zip/t/zip.test:200
drop table t1, t5;
--#
-- source: suite/innodb_zip/t/zip.test:204
create table t1 (id int primary key) engine = innodb
key_block_size = 9 row_format = redundant;
--#
-- source: suite/innodb_zip/t/zip.test:209
create table t2 (id int primary key) engine = innodb
key_block_size = 9 row_format = compact;
--#
-- source: suite/innodb_zip/t/zip.test:214
create table t2 (id int primary key) engine = innodb
key_block_size = 9 row_format = dynamic;
--#
-- source: suite/innodb_zip/t/zip.test:225
create table t1 (id int primary key) engine = innodb key_block_size = 1;
--#
-- source: suite/innodb_zip/t/zip.test:228
create table t2 (id int primary key) engine = innodb key_block_size = 2;
--#
-- source: suite/innodb_zip/t/zip.test:231
create table t3 (id int primary key) engine = innodb key_block_size = 4;
--#
-- source: suite/innodb_zip/t/zip.test:238
create table t6 (id int primary key) engine = innodb row_format = compressed;
--#
-- source: suite/innodb_zip/t/zip.test:240
create table t7 (id int primary key) engine = innodb row_format = dynamic;
--#
-- source: suite/innodb_zip/t/zip.test:241
create table t8 (id int primary key) engine = innodb row_format = compact;
--#
-- source: suite/innodb_zip/t/zip.test:242
create table t9 (id int primary key) engine = innodb row_format = redundant;
--#
-- source: suite/innodb_zip/t/zip.test:244
analyze table t7;
--#
-- source: suite/innodb_zip/t/zip.test:249
drop table t7, t8, t9;
--#
-- source: suite/innodb_zip/t/zip.test:261
drop table t8, t9;
--#
-- source: suite/innodb_zip/t/zip.test:269
create table normal_table (
  c1 int
) engine = innodb;
--#
-- source: suite/innodb_zip/t/zip.test:272
create table zip_table (
  c1 int
) engine = innodb key_block_size = 4;
--#
-- source: suite/innodb_zip/t/zip.test:275
drop table normal_table, zip_table;
--#
-- source: suite/interactive_utilities/t/mysql_config_editor.test:16
CREATE USER 'user_1'@'localhost' identified by 'pass_1';
--#
-- source: suite/interactive_utilities/t/mysql_config_editor.test:17
CREATE USER 'user_2'@'localhost' identified by 'pass_2';
--#
-- source: suite/interactive_utilities/t/mysql_config_editor.test:18
CREATE USER 'user_3'@'localhost' identified by 'pass_3';
--#
-- source: suite/interactive_utilities/t/mysql_config_editor.test:249
DROP USER 'user_1'@'localhost';
--#
-- source: suite/interactive_utilities/t/mysql_config_editor.test:250
DROP USER 'user_2'@'localhost';
--#
-- source: suite/interactive_utilities/t/mysql_config_editor.test:251
DROP USER 'user_3'@'localhost';
--#
-- source: suite/interactive_utilities/t/mysql_secure_installation.test:7
SELECT plugin into @plugin from mysql.user where user= 'root' and host='localhost';
--#
-- source: suite/interactive_utilities/t/mysql_secure_installation.test:8
SELECT password_last_changed into @plc from mysql.user where user= 'root' and host='localhost';
--#
-- source: suite/interactive_utilities/t/mysql_secure_installation.test:9
SELECT authentication_string into @auth_str from mysql.user where user= 'root' and host='localhost';
--#
-- source: suite/interactive_utilities/t/mysql_secure_installation.test:10
SELECT user_attributes into @user_attrib from mysql.user where user='root' and host='localhost';
--#
-- source: suite/interactive_utilities/t/mysql_secure_installation.test:11
SELECT plugin into @sys_plugin from mysql.user where user= 'mysql.sys' and host='localhost';
--#
-- source: suite/interactive_utilities/t/mysql_secure_installation.test:12
SELECT password_last_changed into @sys_plc from mysql.user where user= 'mysql.sys' and host='localhost';
--#
-- source: suite/interactive_utilities/t/mysql_secure_installation.test:13
SELECT authentication_string into @sys_auth_str from mysql.user where user= 'mysql.sys' and host='localhost';
--#
-- source: suite/interactive_utilities/t/mysql_secure_installation.test:154
INSERT INTO mysql.db VALUES ('%','test','','Y','Y','Y','Y','Y','Y','N','Y','Y','Y','Y','Y','Y','Y','Y','N','N','Y','Y');
--#
-- source: suite/interactive_utilities/t/mysql_secure_installation.test:155
UPDATE mysql.user SET password_last_changed=@plc, authentication_string=@auth_str, plugin= @plugin, user_attributes=@user_attrib where user='root';
--#
-- source: suite/interactive_utilities/t/mysql_secure_installation.test:156
UPDATE mysql.user SET password_last_changed=@sys_plc, authentication_string=@sys_auth_str, plugin= @sys_plugin where user='mysql.sys';
--#
-- source: suite/interactive_utilities/t/mysql_secure_installation_ssl.test:12
update mysql.user set plugin= 'sha256_password', authentication_string= '' where user='root' and host='localhost';
--#
-- source: suite/jdv/t/jdv_aic.test:12
CREATE TABLE parent(ppk INT PRIMARY KEY, pc2 INT);
--#
-- source: suite/jdv/t/jdv_aic.test:13
CREATE TABLE singleton(spkai INT PRIMARY KEY AUTO_INCREMENT, sc2 INT);
--#
-- source: suite/jdv/t/jdv_aic.test:26
INSERT INTO singleton_dv VALUES ('{ "k_pc2": 42, "k_singleton": { "k_sc2": 43 }}');
--#
-- source: suite/jdv/t/jdv_aic.test:27
INSERT INTO singleton_dv VALUES ('{ "k_pc2": 420, "k_singleton": { "k_sc2": 430 }}');
--#
-- source: suite/jdv/t/jdv_aic.test:29
SELECT * FROM singleton_dv;
--#
-- source: suite/jdv/t/jdv_aic.test:31
SELECT * FROM singleton;
--#
-- source: suite/jdv/t/jdv_aic.test:33
DROP VIEW singleton_dv;
--#
-- source: suite/jdv/t/jdv_aic.test:35
DROP TABLE singleton;
--#
-- source: suite/jdv/t/jdv_aic.test:41
CREATE TABLE parent(ppkai INT PRIMARY KEY AUTO_INCREMENT, pc2 INT);
--#
-- source: suite/jdv/t/jdv_aic.test:42
CREATE TABLE singleton(spk INT PRIMARY KEY, sc2 INT);
--#
-- source: suite/jdv/t/jdv_aic.test:60
INSERT INTO singleton_dv VALUES ('{ "k_pc2": 420, "k_singleton": { "k_spk": 55, "k_sc2": 430 }}');
--#
-- source: suite/jdv/t/jdv_aic.test:73
CREATE TABLE nested(npkai INT PRIMARY KEY AUTO_INCREMENT, nc2 INT, nc3 INT);
--#
-- source: suite/jdv/t/jdv_aic.test:75
INSERT INTO parent VALUES (1, 1);
--#
-- source: suite/jdv/t/jdv_aic.test:76
INSERT INTO nested VALUES (1, 100, 1000);
--#
-- source: suite/jdv/t/jdv_aic.test:90
SELECT * FROM nested_dv;
--#
-- source: suite/jdv/t/jdv_aic.test:93
INSERT INTO nested_dv VALUES ('{ "k_pc2": 1000, "k_nested": [{"k_nc3": 2000},{"k_nc3": 3000},{"k_nc3":4000}]}');
--#
-- source: suite/jdv/t/jdv_aic.test:97
INSERT INTO nested_dv VALUES ('{ "k_pc2": 1001, "k_nested": [{"k_nc3":5000},{"k_npkai": 42, "k_nc3":6000},{"k_nc3":7000}]}');
--#
-- source: suite/jdv/t/jdv_aic.test:100
INSERT INTO nested_dv VALUES ('{
   "k_pc2": 666, "k_nested": [
    { "k_npkai": 0, "k_nc3":5000},
    {"k_npkai": 42, "k_nc3":6000},
    {"k_npkai": -103, "k_nc3":-2000},
    {"k_nc3":7000}]}');
--#
-- source: suite/jdv/t/jdv_aic.test:108
INSERT INTO nested_dv VALUES ('{ "k_pc2": 1002, "k_nested": [{"k_npkai": 43, "k_nc3":5000},{"k_npkai": 44, "k_nc3":6000},{"k_npkai":44, "k_nc3":6000}]}');
--#
-- source: suite/jdv/t/jdv_aic.test:112
INSERT INTO nested_dv VALUES ('{ "k_pc2": 1003, "k_nested": [{"k_npkai": 46, "k_nc3":5000},{"k_npkai": 46, "k_nc3":5000},{"k_npkai":46, "k_nc3":7000}]}');
--#
-- source: suite/jdv/t/jdv_aic.test:117
UPDATE nested_dv SET data = '{ "_id": 3,  "k_pc2": 1003, "k_nested": [
    { "k_npkai": 0, "k_nc3":5000},
    {"k_npkai": 420, "k_nc3":6000},
    {"k_npkai": -1030, "k_nc3":-2000},
    {"k_nc3":7000}]}' WHERE JSON_EXTRACT(data, '$._id') = 3;
--#
-- source: suite/jdv/t/jdv_aic.test:124
SELECT * FROM nested;
--#
-- source: suite/jdv/t/jdv_aic.test:127
DROP VIEW nested_dv;
--#
-- source: suite/jdv/t/jdv_aic.test:128
DROP TABLE nested;
--#
-- source: suite/jdv/t/jdv_aic.test:132
CREATE TABLE fk_parent_ai (pid INT PRIMARY KEY AUTO_INCREMENT, pdata INT);
--#
-- source: suite/jdv/t/jdv_aic.test:133
CREATE TABLE fk_child_noai (cid INT PRIMARY KEY, pid INT REFERENCES fk_parent_ai(pid), cdata INT);
--#
-- source: suite/jdv/t/jdv_aic.test:147
CREATE VIEW cv AS SELECT p.pid, p.pdata, c.cid, c.cdata FROM fk_parent_ai p, fk_child_noai c
WHERE p.pid = c.pid;
--#
-- source: suite/jdv/t/jdv_aic.test:150
INSERT INTO dv_singleton_noai_ai VALUES (
'{
  "_id" : 10,
  "cdata": 10,
  "parent": {
    "pdata": 20
  }
}');
--#
-- source: suite/jdv/t/jdv_aic.test:159
SELECT * FROM cv WHERE pid = 1;
--#
-- source: suite/jdv/t/jdv_aic.test:161
INSERT INTO dv_singleton_noai_ai VALUES (
'{
  "_id" : 20,
  "cdata": 21,
  "parent": {
    "pid" : 0,
    "pdata": 22
  }
}');
--#
-- source: suite/jdv/t/jdv_aic.test:172
SELECT * FROM cv WHERE pid = 2;
--#
-- source: suite/jdv/t/jdv_aic.test:174
INSERT INTO dv_singleton_noai_ai VALUES (
'{
  "_id" : 30,
  "cdata": 31,
  "parent": {
    "pid" : null,
    "pdata": 32
  }
}');
--#
-- source: suite/jdv/t/jdv_aic.test:184
SELECT * FROM cv WHERE pid = 3;
--#
-- source: suite/jdv/t/jdv_aic.test:186
SELECT pid, pdata FROM fk_parent_ai ORDER BY pid;
--#
-- source: suite/jdv/t/jdv_aic.test:187
SELECT cid, pid, cdata FROM fk_child_noai ORDER BY cid;
--#
-- source: suite/jdv/t/jdv_aic.test:189
DROP VIEW dv_singleton_noai_ai;
--#
-- source: suite/jdv/t/jdv_aic.test:191
DROP VIEW cv;
--#
-- source: suite/jdv/t/jdv_aic.test:195
CREATE TABLE fk_child_noai (cid INT PRIMARY KEY AUTO_INCREMENT, pid INT REFERENCES fk_parent_ai(pid), cdata INT);
--#
-- source: suite/jdv/t/jdv_aic.test:211
INSERT INTO dv_singleton_ai_noai VALUES ('{
  "pdata" : 1,
  "child" : [
    {
      "cid"   : null,
      "pdata" : 1
    },
    {
      "cid" : 2,
      "pdata" : 1
    }
  ]
}');
--#
-- source: suite/jdv/t/jdv_aic.test:230
INSERT INTO dv_singleton_ai_noai VALUES ('{
  "pdata" : 1,
  "child" : [
    {
      "pid" : 1,
      "pdata" : 1
    },
    {
      "cid"   : 0,
      "pdata" : 1
    },
    {
      "cid" : null,
      "pdata" : 1
    }
  ]
}');
--#
-- source: suite/jdv/t/jdv_aic.test:248
SELECT * FROM dv_singleton_ai_noai;
--#
-- source: suite/jdv/t/jdv_aic.test:250
DROP VIEW dv_singleton_ai_noai;
--#
-- source: suite/jdv/t/jdv_aic.test:254
CREATE TABLE parent_nested_ai (pid INT PRIMARY KEY AUTO_INCREMENT, pdata INT);
--#
-- source: suite/jdv/t/jdv_aic.test:255
CREATE TABLE child_nested_noai (cid INT PRIMARY KEY, pid INT REFERENCES parent_nested_ai(pid), cdata INT);
--#
-- source: suite/jdv/t/jdv_aic.test:270
INSERT INTO dv_nested_parent_ai VALUES ('{
  "pdata" : 101,
  "child" : [
    {
      "cid" : 11,
      "cdata" : 1100
    }
  ]
}');
--#
-- source: suite/jdv/t/jdv_aic.test:280
INSERT INTO dv_nested_parent_ai VALUES ('{
  "_id"   : 0,
  "pdata" : 102,
  "child" : [
    {
      "cid" : 12,
      "pid" : 2,
      "cdata" : 1200
    }
  ]
}');
--#
-- source: suite/jdv/t/jdv_aic.test:292
INSERT INTO dv_nested_parent_ai VALUES ('{
  "_id"   : null,
  "pdata" : 103,
  "child" : [
    {
      "cid" : 13,
      "pid" : 3,
      "cdata" : 1300
    }
  ]
}');
--#
-- source: suite/jdv/t/jdv_aic.test:304
INSERT INTO dv_nested_parent_ai VALUES ('{
  "_id"   : 4,
  "pdata" : 104,
  "child" : [
    {
      "cid" : 14,
      "cdata" : 1400
    }
  ]
}');
--#
-- source: suite/jdv/t/jdv_aic.test:315
SELECT pid, pdata FROM parent_nested_ai ORDER BY pid;
--#
-- source: suite/jdv/t/jdv_aic.test:316
SELECT cid, pid, cdata FROM child_nested_noai ORDER BY cid;
--#
-- source: suite/jdv/t/jdv_aic.test:318
DROP VIEW dv_nested_parent_ai;
--#
-- source: suite/jdv/t/jdv_aic.test:324
CREATE TABLE customers (
  customer_id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(100)
);
--#
-- source: suite/jdv/t/jdv_aic.test:329
CREATE TABLE orders (
  order_id INT PRIMARY KEY AUTO_INCREMENT,
  customer_id INT,
  product VARCHAR(100),
  amount DECIMAL(10,2),
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
--#
-- source: suite/jdv/t/jdv_aic.test:356
INSERT INTO customers_orders_dv VALUES (
'{  "customer_name": "Alice",
    "orders": [
      {"order_id": 1, "product": "Laptop", "amount": 1299.99},
      {"order_id": 1, "product": "Mouse", "amount": 19.99}
    ]
}');
--#
-- source: suite/jdv/t/jdv_aic.test:364
INSERT INTO customers_orders_dv VALUES (
'{  "customer_name": "Alice",
    "_id": 1,
    "orders": [
      {"order_id": 0, "product": "Laptop", "amount": 1299.99},
      {"order_id": 0, "product": "Mouse", "amount": 19.99}
    ]
}');
--#
-- source: suite/jdv/t/jdv_aic.test:372
SELECT * FROM orders;
--#
-- source: suite/jdv/t/jdv_aic.test:373
SELECT * FROM customers;
--#
-- source: suite/jdv/t/jdv_aic.test:376
INSERT INTO customers_orders_dv VALUES (
'{  "customer_name": "Bob",
    "orders": [
      {"order_id": 0, "product": "Laptop", "amount": 1299.99},
      {"order_id": 3, "product": "Mouse", "amount": 19.99}
    ]
}');
--#
-- source: suite/jdv/t/jdv_aic.test:387
INSERT INTO customers_orders_dv VALUES (
'{  "customer_name": "Candace",
    "orders": [
      {"product": "Laptop", "amount": 1299.99},
      {"order_id": 5, "product": "Mouse", "amount": 19.99}
    ]
}');
--#
-- source: suite/jdv/t/jdv_aic.test:398
SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
--#
-- source: suite/jdv/t/jdv_aic.test:412
INSERT INTO customers_orders_dv VALUES (
'{  "customer_name": "Bob",
    "_id": 2,
    "orders": [
      {"product": "Laptop", "amount": 1299.99},
      {"product": "Mouse", "amount": 19.99}
    ]
}');
--#
-- source: suite/jdv/t/jdv_aic.test:423
INSERT INTO customers_orders_dv VALUES (
'{  "customer_name": "Cathy",
    "_id": 3,
    "orders": [
      {"order_id": null, "product": "Laptop", "amount": 1299.99},
      {"order_id": null, "product": "Mouse", "amount": 19.99}
    ]
}');
--#
-- source: suite/jdv/t/jdv_aic.test:436
DROP VIEW customers_orders_dv;
--#
-- source: suite/jdv/t/jdv_aic.test:438
DROP TABLE customers;
--#
-- source: suite/jdv/t/jdv_aic.test:442
CREATE TABLE singleton1(s1c1 INT PRIMARY KEY AUTO_INCREMENT);
--#
-- source: suite/jdv/t/jdv_aic.test:443
CREATE TABLE singleton2(s2c1 INT PRIMARY KEY AUTO_INCREMENT);
--#
-- source: suite/jdv/t/jdv_aic.test:444
CREATE TABLE singleton3(s3c1 INT PRIMARY KEY AUTO_INCREMENT);
--#
-- source: suite/jdv/t/jdv_aic.test:445
CREATE TABLE singleton4(s4c1 INT PRIMARY KEY AUTO_INCREMENT);
--#
-- source: suite/jdv/t/jdv_aic.test:447
CREATE TABLE parent(pc1 INT PRIMARY KEY);
--#
-- source: suite/jdv/t/jdv_aic.test:466
INSERT INTO dv VALUES (
    '{
        "_singleton1" : {},
        "_singleton2" : {},
        "_singleton3" : {},
        "_singleton4" : {}
    }'
);
--#
-- source: suite/jdv/t/jdv_aic.test:474
SELECT * FROM dv;
--#
-- source: suite/jdv/t/jdv_aic.test:476
DROP VIEW dv;
--#
-- source: suite/jdv/t/jdv_aic.test:477
DROP TABLE singleton4;
--#
-- source: suite/jdv/t/jdv_aic.test:478
DROP TABLE singleton3;
--#
-- source: suite/jdv/t/jdv_aic.test:479
DROP TABLE singleton2;
--#
-- source: suite/jdv/t/jdv_aic.test:480
DROP TABLE singleton1;
--#
-- source: suite/jdv/t/jdv_aic.test:487
SET @orig_sql_mode = @@session.sql_mode;
--#
-- source: suite/jdv/t/jdv_aic.test:488
SET @@session.sql_mode=NO_AUTO_VALUE_ON_ZERO;
--#
-- source: suite/jdv/t/jdv_aic.test:506
CREATE VIEW cv AS SELECT c.cid, c.pid, c.cdata, p.pdata
FROM fk_child_noai c, fk_parent_ai p
WHERE c.pid = p.pid;
--#
-- source: suite/jdv/t/jdv_aic.test:512
INSERT INTO dv_singleton_noai_ai VALUES (
'{
  "_id" : 0,
  "cdata": 21,
  "parent": {
    "pid" : 0,
    "pdata": 22
  }
}');
--#
-- source: suite/jdv/t/jdv_aic.test:521
SELECT * FROM cv WHERE cdata = 21;
--#
-- source: suite/jdv/t/jdv_aic.test:524
INSERT INTO dv_singleton_noai_ai VALUES (
'{
  "_id" : 1,
  "cdata": 10,
  "parent": {
    "pdata": 20
  }
}');
--#
-- source: suite/jdv/t/jdv_aic.test:532
SELECT * FROM cv WHERE cdata = 10;
--#
-- source: suite/jdv/t/jdv_aic.test:535
INSERT INTO dv_singleton_noai_ai VALUES (
'{
  "_id" : 2,
  "cdata": 31,
  "parent": {
    "pid" : null,
    "pdata": 32
  }
}');
--#
-- source: suite/jdv/t/jdv_aic.test:544
SELECT * FROM cv WHERE cdata = 31;
--#
-- source: suite/jdv/t/jdv_aic.test:551
INSERT INTO dv_singleton_noai_ai VALUES (
'{
  "_id" : 3,
  "cdata": 31,
  "pid" : 3,
  "parent": {
    "pid" : null,
    "pdata": 32
  }
}');
--#
-- source: suite/jdv/t/jdv_aic.test:563
SELECT * FROM dv_singleton_noai_ai;
--#
-- source: suite/jdv/t/jdv_aic.test:597
INSERT INTO dv_nested_parent_ai VALUES ('{
  "_id"   : null,
  "pdata" : 103,
  "child" : [
    {
      "cid" : 13,
      "pid" : 2,
      "cdata" : 1300
    }
  ]
}');
--#
-- source: suite/jdv/t/jdv_aic.test:610
INSERT INTO dv_nested_parent_ai VALUES ('{
  "_id"   : 0,
  "pdata" : 102,
  "child" : [
    {
      "cid" : 12,
      "cdata" : 1200
    }
  ]
}');
--#
-- source: suite/jdv/t/jdv_aic.test:621
SELECT * FROM dv_nested_parent_ai;
--#
-- source: suite/jdv/t/jdv_aic.test:626
SET @@session.sql_mode=@orig_sql_mode;
--#
-- source: suite/jdv/t/jdv_bugs.test:8
INSERT INTO t1 VALUES (3, 8), (1, 7), (5, 5), (7, 5);
--#
-- source: suite/jdv/t/jdv_bugs.test:19
EXPLAIN SELECT * FROM dv1 WHERE json_value(data, '$._id') = 1;
--#
-- source: suite/jdv/t/jdv_bugs.test:20
SELECT * FROM dv1 WHERE json_value(data, '$._id') = 1;
--#
-- source: suite/jdv/t/jdv_bugs.test:22
EXPLAIN SELECT * FROM dv1 WHERE json_value(data, '$.f2') = 5;
--#
-- source: suite/jdv/t/jdv_bugs.test:23
SELECT * FROM dv1 WHERE json_value(data, '$.f2') = 5;
--#
-- source: suite/jdv/t/jdv_bugs.test:40
DROP VIEW dv1;
--#
-- source: suite/jdv/t/jdv_charset.test:5
CREATE TABLE jt(j JSON);
--#
-- source: suite/jdv/t/jdv_charset.test:10
SELECT * FROM jt;
--#
-- source: suite/jdv/t/jdv_charset.test:17
SHOW CREATE TABLE p_student;
--#
-- source: suite/jdv/t/jdv_charset.test:20
SELECT suid, sname, HEX(sname), HEX(sname_u8) FROM p_student;
--#
-- source: suite/jdv/t/jdv_charset.test:28
SELECT * FROM p_dv1;
--#
-- source: suite/jdv/t/jdv_charset.test:40
DROP TABLE p_student;
--#
-- source: suite/jdv/t/jdv_charset.test:41
DROP TABLE jt;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:15
CREATE TABLE T1 (C1 INT PRIMARY KEY, C2 INT);
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:19
CREATE JSON DUALITY VIEW SELECT AS
SELECT JSON_DUALITY_OBJECT(
    "_id" : C1,
    "C2" : C2
)
FROM T1;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:28
CREATE JSON DUALITY VIEW 123 AS
SELECT JSON_DUALITY_OBJECT(
    "_id" : C1,
    "C2" : C2
)
FROM T1;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:37
CREATE JSON DUALITY VIEW null AS
SELECT JSON_DUALITY_OBJECT(
    "_id" : C1,
    "C2" : C2
)
FROM T1;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:46
CREATE JSON DUALITY VIEW @ AS
SELECT JSON_DUALITY_OBJECT(
    "_id" : C1,
    "C2" : C2
)
FROM T1;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:109
CREATE VIEW V1 AS SELECT * FROM T1;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:127
CREATE TABLE T2 (C1 INT PRIMARY KEY, C2 INT REFERENCES T1(C1));
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:151
CREATE OR REPLACE VIEW dv1 AS SELECT * FROM T1;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:154
CREATE VIEW dv1 AS SELECT * FROM T1;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:157
CREATE TABLE IF NOT EXISTS dv1 (C1 INT, C2 INT);
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:197
CREATE SCHEMA db;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:198
CREATE TABLE dB.t(i int primary key);
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:206
DROP SCHEMA DB;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:234
CREATE OR REPLACE VIEW V1 AS SELECT * FROM dv1;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:240
CREATE TABLE T3(data INT PRIMARY KEY);
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:241
CREATE OR REPLACE VIEW V1 AS SELECT * FROM T3;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:243
DROP TABLE T3;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:244
CREATE TABLE T3_2 (C1 INT PRIMARY KEY);
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:251
SHOW CREATE VIEW V1;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:254
SELECT * FROM INFORMATION_SCHEMA.VIEWS WHERE TABLE_NAME='V1';
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:257
SELECT * FROM V1;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:259
DROP VIEW V1, T3;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:260
DROP TABLE T3_2;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:271
CREATE OR REPLACE JSON DUALITY VIEW dv1
AS SELECT JSON_DUALITY_OBJECT()
FROM T1;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:711
ALTER TABLE T2 ADD STR_COL VARCHAR(20);
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:737
ALTER TABLE T2 ADD JSON_COL JSON;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:758
ALTER TABLE T2 ADD POINT_COL POINT;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:779
ALTER TABLE T2 ADD LINESTRING_COL LINESTRING;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:800
ALTER TABLE T2 ADD POLYGON_COL POLYGON;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:821
ALTER TABLE T2 ADD JSON_MULTIPOINT MULTIPOINT;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:842
ALTER TABLE T2 ADD MULTILINESTRING_COL MULTILINESTRING;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:863
ALTER TABLE T2 ADD MULTIPOLYGON_COL MULTIPOLYGON;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:884
ALTER TABLE T2 ADD GEOMETRYCOLLECTION_COL GEOMETRYCOLLECTION;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:908
ALTER TABLE T2 ADD COLUMN C3 INT GENERATED ALWAYS AS (C1+C2) VIRTUAL;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:954
CREATE TABLE EMPLOYEE (
    ID INT PRIMARY KEY,
    NAME VARCHAR(20),
    CITY VARCHAR(20),
    MANAGER INT REFERENCES EMPLOYEE(ID)
);
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:1046
DROP VIEW DV;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:1047
DROP TABLE EMPLOYEE;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:1054
CREATE OR REPLACE JSON DUALITY VIEW dv1
AS SELECT JSON_DUALITY_OBJECT(
    "_id": T2.C1,
    "C2" : T2.C2,
    "T1" : (
                SELECT JSON_DUALITY_OBJECT()
                FROM T1 WHERE T1.C1 = T2.C1
           )
)
FROM T2;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:1506
CREATE OR REPLACE JSON DUALITY VIEW dv1
AS SELECT JSON_DUALITY_OBJECT(
    "C1" : T1.C1,
    "C2" : T1.C2,
    "T2" : (
                SELECT JSON_ARRAYAGG(
                        JSON_DUALITY_OBJECT()
                )
                FROM T2
                WHERE T1.C1 = T2.C2
            )
)
FROM T1;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:1555
INSERT INTO T1 (C1, C2) VALUES (1, 2);
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:1575
SELECT * FROM dv1;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:1576
SHOW CREATE VIEW dv1;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:1857
CREATE TABLE T1_TEMP (C1 INT PRIMARY KEY, C2 INT);
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:1858
CREATE TABLE T2_TEMP (C1 INT PRIMARY KEY, C2 INT, FOREIGN KEY (C1) REFERENCES T1(C1));
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:1859
CREATE TABLE T3_TEMP (C1 INT PRIMARY KEY, C2 INT, FOREIGN KEY (C2) REFERENCES T1(C1));
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:2006
CREATE OR REPLACE VIEW v1 AS SELECT * FROM T1 WITH WITH (DELETE, UPDATE);
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:2009
CREATE TABLE T3 AS SELECT * FROM T1 WITH WITH (DELETE, UPDATE);
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:2037
CREATE OR REPLACE VIEW V1 AS SELECT C1, C2 FROM T1;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:2047
CREATE TEMPORARY TABLE T3 AS
SELECT * FROM T1;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:2065
CREATE TABLE T4 (C1 INT, C2 INT);
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:2155
DROP TABLE T1_TEMP, T2_TEMP;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:2157
CREATE TABLE T1_TEMP (
    c1 INT,
    c2 INT,
    PRIMARY KEY (c1, c2)
);
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:2163
CREATE TABLE T2_TEMP (
    c1 INT,
    c2 INT,
    PRIMARY KEY (c1, c2)
);
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:2191
CREATE TABLE T5 (
    C1 INT PRIMARY KEY,
    C2 INT,
    FOREIGN KEY (C1) REFERENCES T1(C1)
);
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:2649
ALTER VIEW dv1 AS
SELECT * FROM T1;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:2720
CREATE TABLE T6 (C1 INT PRIMARY KEY, C2 INT);
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:2721
ALTER TABLE T2 ADD C4 INT REFERENCES T6(C1);
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:2763
CREATE SCHEMA Sch;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:2765
CREATE TABLE Sch.EMPLOYEE (
    ID INT PRIMARY KEY,
    NAME VARCHAR(20),
    CITY VARCHAR(20),
    MANAGER INT REFERENCES EMPLOYEE(ID)
);
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:2788
SHOW CREATE VIEW Sch.DV;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:2790
CREATE VIEW Sch.Vv AS SELECT * FROM Sch.EMPLOYEE;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:2791
SHOW CREATE VIEW Sch.Vv;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:2797
SELECT * FROM INFORMATION_SCHEMA.VIEW_TABLE_USAGE WHERE TABLE_SCHEMA = 'Sch' ORDER BY VIEW_NAME;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:2802
SELECT * FROM INFORMATION_SCHEMA.JSON_DUALITY_VIEWS ORDER BY TABLE_NAME;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:2807
SELECT * FROM INFORMATION_SCHEMA.JSON_DUALITY_VIEW_TABLES ORDER BY TABLE_NAME;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:2812
SELECT * FROM INFORMATION_SCHEMA.JSON_DUALITY_VIEW_COLUMNS ORDER BY TABLE_NAME;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:2817
SELECT * FROM INFORMATION_SCHEMA.JSON_DUALITY_VIEW_LINKS ORDER BY TABLE_NAME;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:2819
DROP VIEW Sch.Vv;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:2820
DROP VIEW Sch.DV;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:2821
DROP TABLE Sch.EMPLOYEE;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:2822
DROP SCHEMA Sch;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:2832
DROP VIEW V1;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:2833
DROP VIEW IF EXISTS dv1, dv2;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:2840
DROP VIEW IF EXISTS non_existent_view;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:2845
DROP VIEW non_existent_view;
--#
-- source: suite/jdv/t/jdv_ddl_ci.test:2849
DROP TABLE T1, T2, T3, T4, T5, T6, T1_TEMP, T2_TEMP, T3_TEMP;
--#
-- source: suite/jdv/t/jdv_ddl_cs.test:9
CREATE SCHEMA DB;
--#
-- source: suite/jdv/t/jdv_ddl_cs.test:10
CREATE TABLE t(i int primary key);
--#
-- source: suite/jdv/t/jdv_ddl_cs.test:11
CREATE TABLE T(i int primary key);
--#
-- source: suite/jdv/t/jdv_ddl_cs.test:71
CREATE TABLE DB.t(i int primary key);
--#
-- source: suite/jdv/t/jdv_ddl_cs.test:72
CREATE TABLE DB.T(i int primary key);
--#
-- source: suite/jdv/t/jdv_ddl_cs.test:150
DROP VIEW dv1, DV1;
--#
-- source: suite/jdv/t/jdv_ddl_cs.test:151
DROP TABLE T, t;
--#
-- source: suite/jdv/t/jdv_ddl_debug.test:3
CREATE TABLE t1 (c1 INT PRIMARY KEY, c2 INT);
--#
-- source: suite/jdv/t/jdv_ddl_debug.test:4
CREATE TABLE t2 (c1 INT PRIMARY KEY, c2 INT REFERENCES t1(c1));
--#
-- source: suite/jdv/t/jdv_ddl_debug.test:6
SET DEBUG = "+d,simulate_context_prepare_fail";
--#
-- source: suite/jdv/t/jdv_ddl_debug.test:23
SET DEBUG = "-d, simulate_context_prepare_fail";
--#
-- source: suite/jdv/t/jdv_delete.test:10
INSERT INTO p_t2 VALUES (1, 2);
--#
-- source: suite/jdv/t/jdv_delete.test:19
DELETE LOW_PRIORITY FROM p_dv1 WHERE json_value(data, '$._id') = 1;
--#
-- source: suite/jdv/t/jdv_delete.test:22
DELETE IGNORE FROM p_dv1 WHERE json_value(data, '$._id') = 1;
--#
-- source: suite/jdv/t/jdv_delete.test:25
DELETE p_dv1, p_t2 FROM p_dv1 INNER JOIN p_t2;
--#
-- source: suite/jdv/t/jdv_delete.test:28
DELETE FROM p_dv1;
--#
-- source: suite/jdv/t/jdv_delete.test:29
SELECT * FROM p_t2;
--#
-- source: suite/jdv/t/jdv_delete.test:31
DROP TABLE p_t2;
--#
-- source: suite/jdv/t/jdv_delete.test:42
CREATE TABLE p_t2 (f11 INT PRIMARY KEY REFERENCES p_t1(f1), f12 INT);
--#
-- source: suite/jdv/t/jdv_delete.test:44
INSERT INTO p_t1 VALUES (1, 2);
--#
-- source: suite/jdv/t/jdv_delete.test:59
DELETE FROM p_dv1 WHERE json_value(data, '$._id') = 100;
--#
-- source: suite/jdv/t/jdv_delete.test:62
DELETE FROM p_dv1 WHERE json_value(data, '$._id') = 1;
--#
-- source: suite/jdv/t/jdv_delete.test:64
SELECT * FROM p_t1;
--#
-- source: suite/jdv/t/jdv_delete.test:68
DROP TABLE p_t1;
--#
-- source: suite/jdv/t/jdv_delete.test:80
INSERT INTO p_t1 VALUES (1, 5), (2, 5);
--#
-- source: suite/jdv/t/jdv_delete.test:81
INSERT INTO p_t2 VALUES (1, 5), (2, 5);
--#
-- source: suite/jdv/t/jdv_delete.test:95
DELETE FROM p_dv1 WHERE json_value(data, '$.childN.f2') = 500;
--#
-- source: suite/jdv/t/jdv_delete.test:99
DELETE FROM p_dv1 WHERE json_value(data, '$.childN.f2') = 5;
--#
-- source: suite/jdv/t/jdv_delete.test:101
SELECT * FROM p_t1 ORDER BY f1;
--#
-- source: suite/jdv/t/jdv_delete.test:102
SELECT * FROM p_t2 ORDER BY f11;
--#
-- source: suite/jdv/t/jdv_delete.test:238
DELETE FROM p_dv1 WHERE json_value(data, '$.childN[0].f11') = 100;
--#
-- source: suite/jdv/t/jdv_delete.test:241
DELETE FROM p_dv1 WHERE json_value(data, '$.childN[0].f11') = 1;
--#
-- source: suite/jdv/t/jdv_delete.test:309
DELETE FROM p_dv1 WHERE json_value(data, '$.childN.f11') = 100;
--#
-- source: suite/jdv/t/jdv_delete.test:313
DELETE FROM p_dv1 WHERE json_value(data, '$.childN.f11') = 1;
--#
-- source: suite/jdv/t/jdv_delete.test:327
CREATE TABLE p_t2 (f11 INT PRIMARY KEY, f12 INT REFERENCES p_t1(f1), f13 INT);
--#
-- source: suite/jdv/t/jdv_delete.test:330
INSERT INTO p_t2 VALUES (1, 1, 1);
--#
-- source: suite/jdv/t/jdv_delete.test:331
INSERT INTO p_t2 VALUES (2, 1, 2);
--#
-- source: suite/jdv/t/jdv_delete.test:401
INSERT INTO p_t1 VALUES (1, 1);
--#
-- source: suite/jdv/t/jdv_delete.test:402
INSERT INTO p_t2 VALUES (1, 200);
--#
-- source: suite/jdv/t/jdv_dml_affected_rows.test:4
CREATE TABLE t1(f1 INT KEY, f2 INT);
--#
-- source: suite/jdv/t/jdv_dml_affected_rows.test:5
CREATE TABLE t2(f11 INT KEY, f12 INT);
--#
-- source: suite/jdv/t/jdv_dml_affected_rows.test:17
INSERT INTO dv1 VALUES('{"_id" : 1, "f2" : 1}');
--#
-- source: suite/jdv/t/jdv_dml_affected_rows.test:20
UPDATE dv1 SET data = '{"_id" : 1, "f2" : 2}';
--#
-- source: suite/jdv/t/jdv_dml_affected_rows.test:23
DELETE FROM dv1 WHERE JSON_VALUE(data, "$._id") = 1;
--#
-- source: suite/jdv/t/jdv_dml_affected_rows.test:50
UPDATE dv1 SET data = '{"_id" : 1, "f2" : 2, "child" : {"f11": 2, "f12" : 2}}';
--#
-- source: suite/jdv/t/jdv_dml_affected_rows.test:78
INSERT INTO dv1 VALUES('{"_id" : 1, "f2" : 1, "child" : { "f11" : 1, "f12" : 1 }}');
--#
-- source: suite/jdv/t/jdv_dml_affected_rows.test:82
UPDATE dv1 SET data = '{"_id" : 1, "f2" : 2, "child" : {"f11": 1, "f12" : 1}}';
--#
-- source: suite/jdv/t/jdv_dml_affected_rows.test:86
UPDATE dv1 SET data = '{"_id" : 1, "f2" : 3, "child" : {"f11": 1, "f12" : 2}}';
--#
-- source: suite/jdv/t/jdv_dml_affected_rows.test:90
UPDATE dv1 SET data = '{"_id" : 1, "f2" : 3, "child" : {"f11": 1, "f12" : 3}}';
--#
-- source: suite/jdv/t/jdv_dml_affected_rows.test:119
INSERT INTO dv1 VALUES('{"_id" : 1, "f2" : 1, "child" : []}');
--#
-- source: suite/jdv/t/jdv_dml_affected_rows.test:123
INSERT INTO dv1 VALUES('{"_id" : 2, "f2" : 2, "child" : [{"f11" : 2, "f12" : 2}]}');
--#
-- source: suite/jdv/t/jdv_dml_affected_rows.test:127
INSERT INTO dv1 VALUES('{"_id" : 3, "f2" : 3, "child" : [{"f11" : 3, "f12" : 3}, {"f11" : 4, "f12" : 3}]}');
--#
-- source: suite/jdv/t/jdv_dml_affected_rows.test:131
UPDATE dv1 set data = '{"_id" : 1, "f2" : 1, "child" : [{"f11" : 1, "f12" : 1}]}' WHERE JSON_VALUE(data, '$._id') = 1;
--#
-- source: suite/jdv/t/jdv_dml_affected_rows.test:135
UPDATE dv1 SET data = '{ "_id" : 1, "f2" : 3, "child" : [ {"f11" : 1, "f12" : 1} ] }' WHERE JSON_VALUE(data, '$._id') = 1;
--#
-- source: suite/jdv/t/jdv_dml_affected_rows.test:139
SELECT * FROM t2 WHERE f12 = 1;
--#
-- source: suite/jdv/t/jdv_dml_affected_rows.test:140
UPDATE dv1 SET data = '{ "_id" : 1, "f2" : 3, "child" : [ {"f11" : 5, "f12" : 1} ] }' WHERE JSON_VALUE(data, '$._id') = 1;
--#
-- source: suite/jdv/t/jdv_dml_affected_rows.test:145
UPDATE dv1 SET data = '{ "_id" : 3, "f2" : 3, "child" : [] }' WHERE JSON_VALUE(data, '$._id') = 3;
--#
-- source: suite/jdv/t/jdv_dml_affected_rows.test:149
DELETE FROM dv1 WHERE JSON_VALUE(data, "$._id") = 2;
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:10
INSERT INTO p_t1 VALUES (2, 1);
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:11
INSERT INTO p_t1 VALUES (3, 1);
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:12
INSERT INTO p_t2 VALUES (1, 1);
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:27
UPDATE p_dv1 SET data = ' {
    "_id" : 1,
    "f4" : 222,
    "_metadata": {"etag": "3710d2dcdbdc9eb3af57a53dc3fd2a27"},
    "ChildNode" : [{
                    "f1" : 33
                   },
                   {
                    "f1" : 4
                   },
                   {
                    "_metadata": 42,
                    "f1" : 5
                   }
                   ]
} ';
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:45
UPDATE p_dv1 SET data = ' {
    "_id" : 1,
    "f4" : 222,
    "_metadata": {"etag": "3710d2dcdbdc9eb3af57a53dc3fd2a27"},
    "ChildNode" : [{
                    "f1" : 33
                   },
                   {
                    "f1" : 4
                   },
                   {
                    "_metadata": {"etag": "2df8795d587963d9b7c987375c4fc0b1"},
                    "f1" : 5
                   }
                   ]
} ';
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:71
CREATE TABLE t1 (f1 INT PRIMARY KEY, f2 INT) ;
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:72
CREATE TABLE t2 (f11 INT PRIMARY KEY REFERENCES t1(f1), f12 INT);
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:93
UPDATE dv1 SET data = '{
    "_id" : 4,
    "f12" : 2,
    "childN" : [{
                "f1" : 1,
                "f2" : 30
               }]
}';
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:103
INSERT INTO dv1 VALUES ('{
    "_id" : 4,
    "f12" : 2,
    "childN" : [{
                "f1" : 1,
                "f2" : 30
               }]
}');
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:131
UPDATE dv2 SET data = '{
    "_id" : 4,
    "f12" : 2,
    "childN" : {
                "f1" : 1,
                "f2" : 30
               }
}';
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:141
INSERT INTO dv2 VALUES ('{
    "_id" : 4,
    "f12" : 2,
    "childN" : {
                "f1" : 1,
                "f2" : 30
               }
}');
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:150
DROP VIEW dv2;
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:176
INSERT INTO p_dv1 VALUES ('{
    "_id" : 4,
    "f4" : 2
}');
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:182
UPDATE p_dv1 SET data = ' {
    "_id" : 1,
    "f4" : 222,
    "_metadata": {"etag": "3710d2dcdbdc9eb3af57a53dc3fd2a27"},
    "ChildNode" : [{
                    "f1" : 33
                   },
                   {
                    "f1" : 4
                   },
                   {
                    "f1" : 5
                   }
                   ]
} ';
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:204
CREATE TABLE t1 (t1c1 INT PRIMARY KEY, t1c2 INT);
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:205
CREATE TABLE t2 (t2c1 INT PRIMARY KEY, t2c2 INT, t2c3 INT);
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:208
INSERT INTO t1 VALUES (3, 1);
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:226
SELECT * FROM dv0;
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:229
INSERT INTO dv0 VALUES ('{"_id": 1, "kt1c2": 64,
"Multi Child": [{"kt2c1": 42, "kt2c2": 1 }] }');
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:234
INSERT INTO dv0 VALUES ('{"_id": 1, "kt1c2": 100,
"Multi Child": [{"kt2c1": 1, "kt2c2": 1 }] }');
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:240
DELETE FROM t1 WHERE t1c1 = 1;
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:241
UPDATE t2 SET t2c3 = 3000 WHERE t2c1 = 1;
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:246
INSERT INTO dv0 VALUES ('{"_id": 1, "kt1c2": 100,
"Multi Child": [{"kt2c1": 1, "kt2c2": 1, "kt2c3": 5000 }] }');
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:257
INSERT INTO dv0 VALUES ('{"_id": 6, "kt1c2": 6,
"Multi Child": [{"kt2c1": 1, "kt2c2": 6 }] }');
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:264
DROP VIEW dv0;
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:284
SELECT data FROM dv1;
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:288
INSERT INTO dv1 VALUES ('{"_id": 1, "kt1c2": 100,
"Multi Child": [{"kt2c1": 1, "kt2c2": 1 }] }');
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:297
INSERT INTO dv1 VALUES ('{"_id": 4, "kt1c2": 4,
"Multi Child": [{"kt2c1": 1, "kt2c2": 4 }] }');
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:306
INSERT INTO dv1 VALUES ('{"_id": 5, "kt1c2": 3456,
"Multi Child": [{"kt2c1": 1, "kt2c2": 5 }] }');
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:324
CREATE TABLE t2 (c1 INT PRIMARY KEY, c2 INT);
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:343
INSERT INTO v1 VALUES('{
"c2": {"c1": 9, "c2": 24},
"t2": {"c1": 8, "c2": 22},
"_id": 8}');
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:349
INSERT INTO v1 VALUES('{
"c2": ["c1", 9, "c2", 24],
"t2": {"c1": 8, "c2": 22},
"_id": 8}');
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:368
INSERT INTO t1 VALUES (0,0),(1,1),(2,2);
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:369
INSERT INTO t2 VALUES (0,0),(1,1),(2,2);
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:384
SELECT data FROM v1 WHERE JSON_EXTRACT(data, '$._id') = 1;
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:387
UPDATE v1 SET data = JSON_remove(data, '$.t2') WHERE JSON_EXTRACT(data, '$._id') = 1;
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:392
UPDATE v1 SET data = '{"_id": 1, "c2": 2, "t2": null, "_metadata":
{"etag": "9b9bdae3bbea3e083f37e7d0a4bcc131"}}' WHERE JSON_EXTRACT(data, '$._id') = 1;
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:411
SELECT data FROM v1;
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:414
INSERT INTO v1 VALUES ('{"_id": 1}', 'foo');
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:417
INSERT INTO v1 VALUES ('{"_id": 2}', 'foo'), ('{"_id": 3}', 'foo');
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:431
CREATE TABLE students (
  student_id INT NOT NULL,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(100) DEFAULT NULL,
  age int DEFAULT NULL,
  created_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (student_id),
  UNIQUE KEY email (email),
  CONSTRAINT students_chk_1 CHECK ((age >= 5)));
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:441
CREATE TABLE marks (
  mark_id INT NOT NULL,
  student_id INT DEFAULT NULL,
  subject VARCHAR(50) NOT NULL,
  score INT DEFAULT NULL,
  PRIMARY KEY (mark_id),
  KEY student_id (student_id),
  CONSTRAINT marks_ibfk_1 FOREIGN KEY (student_id) REFERENCES students (student_id) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT marks_chk_1 CHECK ((score between 0 and 100)));
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:451
INSERT INTO students (student_id, name, email, age)
VALUES
(1, 'Alice', 'alice@example.com', 14),
(2, 'Bob', 'bob@example.com', 15);
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:456
INSERT INTO marks (mark_id, student_id, subject, score)
VALUES
(1, 1, 'Math', 90),
(2, 1, 'Science', 85),
(3, 2, 'Math', 88);
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:484
INSERT INTO student_dv VALUES
('{"_id": 2, "age": 15, "name": "Bob", "email": "bob@example.com",
"marks": [{"score": 88, "markId": 3, "subject": "Math"}]}');
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:488
DROP VIEW student_dv;
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:489
DROP TABLE marks;
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:490
DROP TABLE students;
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:500
INSERT INTO t1 VALUES (1,1),(2,2),(3,4),(4,2),(8,2),(10,10);
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:501
INSERT INTO t2 VALUES (1,1),(2,2),(3,2),(4,2),(10,12);
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:518
UPDATE v1 SET data = '{"c2": 11, "t2": {"c1": 11, "c2": 12}, "_id": 10, "_metadata": {"etag": "e4b53c42d61233f2c5a53b657f1b91a0"}}' WHERE JSON_EXTRACT(data, '$._id') = 10;
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:521
INSERT INTO t2 VALUES (11,11);
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:528
DELETE FROM t2 WHERE c1 = 11;
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:545
UPDATE v2 SET data = '{"c2": 11, "t2": {"c1": 11, "c2": 12}, "_id": 10, "_metadata": {"etag": "e4b53c42d61233f2c5a53b657f1b91a0"}}' WHERE JSON_EXTRACT(data, '$._id') = 10;
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:553
SELECT data FROM v2 WHERE JSON_EXTRACT(data, '$._id') = 10;
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:554
SELECT * FROM t2 WHERE c1 = 11;
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:556
UPDATE t1 SET c2 = 10 WHERE c1 = 10;
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:576
UPDATE v3 SET data = '{"c2": 11, "t2": {"c1": 11, "c2": 12}, "_id": 10, "_metadata": {"etag": "e4b53c42d61233f2c5a53b657f1b91a0"}}' WHERE JSON_EXTRACT(data, '$._id') = 10;
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:585
SELECT data FROM v3 WHERE JSON_EXTRACT(data, '$._id') = 10;
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:625
CREATE TABLE t1(c1 INT PRIMARY KEY, c2 INT, c3 INT);
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:626
INSERT INTO t1 VALUES (1,1,1),(2,2,2),(3,3,3);
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:628
CREATE TABLE t2(c1 INT PRIMARY KEY, c2 INT, c3 INT);
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:629
INSERT INTO t2 VALUES (1,1,10),(2,2,2),(3,3,3);
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:652
UPDATE  v1 SET data = '{"_id": 1, "child1": {"c1": 1, "c2": 1, "c3": 222}, "child2": {"c1": 1, "c2": 1, "c3": 111}, "_metadata": {"etag": "af74b18454e6d7054f7fa0b5b05f0b3c"}}' WHERE JSON_VALUE(data, '$._id') = 1;
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:662
CREATE TABLE p_t1 (f1 INT PRIMARY KEY, f2 INT, f5 INT);
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:682
INSERT INTO p_dv1 VALUES (
' {
     "_id" : 2,
     "f4" : 3,
     "ChildN1" :  {
                      "f1" : 2,
                      "f2" : 2
                  },
     "ChildN2" :  {
                      "f1" : 2,
                      "f2" : 2
                  }
  } ');
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:697
INSERT INTO p_dv1 VALUES (
' {
     "_id" : 3,
     "f4" : 4,
     "ChildN1" :  {
                      "f1" : 3,
                      "f2" : 111
                   },
     "ChildN2" :  {
                      "f1" : 3,
                      "f2" : 333
                  }
  } ');
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:714
TRUNCATE TABLE p_t2;
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:715
TRUNCATE TABLE p_t1;
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:738
INSERT INTO p_dv1 VALUES (
' {
     "_id" : 2,
     "f4" : 3,
     "ChildN1" :  [{
                      "f1" : 111,
                      "f2" : 2,
                      "f5" : 5
                   }],
     "ChildN2" :  [{
                      "f1" : 111,
                      "f2" : 2,
                      "f5" : 5
                  }]
  } ');
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:757
INSERT INTO p_dv1 VALUES (
' {
     "_id" : 3,
     "f4" : 4,
     "ChildN1" :  [{
                      "f1" : 111,
                      "f2" : 3,
                      "f5" : 5
                   }],
     "ChildN2" :  [{
                      "f1" : 111,
                      "f2" : 3,
                      "f5" : 6
                  }]
  } ');
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:785
CREATE TABLE t1(id INT PRIMARY key, x INT, y INT);
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:795
INSERT INTO v1 VALUES (IF(false, JSON_OBJECT(), NULL));
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:798
INSERT INTO v1 VALUES ((SELECT JSON_OBJECT() LIMIT 0));
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:804
INSERT INTO v1 VALUES (REPEAT('a', 10000000000000));
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:817
CREATE TABLE t1(id INT PRIMARY KEY, x INT, y INT);
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:818
INSERT INTO t1 VALUES (1,2,3), (2,3,4), (3,4,5);
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:829
UPDATE v1 SET data = data;
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:831
UPDATE v1 SET data = data WHERE JSON_EXTRACT(data, '$._id') = 3;
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:844
insert into t1 values (1,2,3), (2,3,4), (3,4,5);
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:855
UPDATE v1 SET data = '{"_id":1,"x":333,"y":999}' ORDER BY ID;
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:858
DELETE FROM v1 ORDER BY ID;
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:861
UPDATE v1 SET data = '{"_id":1,"x":333,"y":999}' LIMIT 1;
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:864
DELETE FROM v1 LIMIT 1;
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:874
CREATE TABLE t1 (id INT PRIMARY KEY, name VARCHAR(20));
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:875
INSERT INTO t1 VALUES (1, 'aaa'), (2, 'bbb');
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:881
EXPLAIN FORMAT = JSON INSERT INTO v1 VALUES('{"_id": 3, "Name": "ccc"}');
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:885
EXPLAIN FORMAT = JSON UPDATE v1 SET data = '{"_id": 2, "Name": "xxx"}'
WHERE JSON_EXTRACT(data, '$._id') = 2;
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:890
EXPLAIN FORMAT = JSON DELETE FROM v1 WHERE JSON_EXTRACT(data, '$._id') = 2;
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:902
CREATE SCHEMA db1;
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:904
CREATE TABLE db1.t1(id INT PRIMARY KEY);
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:905
INSERT INTO db1.t1 VALUES (1),(2);
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:934
INSERT INTO v1 VALUES ('{"_id":3}');
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:940
DELETE FROM v1 WHERE data->>'$._id'=2;
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:947
INSERT INTO v2 VALUES ('{"_id":3}');
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:961
DROP SCHEMA db1;
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:968
CREATE TABLE t1 (
  id int PRIMARY KEY,
  secret_data varchar(255) INVISIBLE,
  data_blob blob NOT NULL);
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:980
INSERT INTO t1(id, data_blob) VALUES (42, 'fortytwo');
--#
-- source: suite/jdv/t/jdv_dml_bugs.test:991
"_id", 5,
        "secret", 'hidden5',
        "blob", LOAD_FILE("$file")) AS RESULT;
--#
-- source: suite/jdv/t/jdv_dml_db.test:3
CREATE TABLE departments (name VARCHAR(32) PRIMARY KEY, building VARCHAR(32));
--#
-- source: suite/jdv/t/jdv_dml_db.test:4
INSERT INTO departments VALUES
('Mathematics', 'Matrix Mansion'),
('Computer Science', 'Compiler Complex'),
('Physics', 'Proton Palace'),
('Economics', 'Ebitda Emporium'),
('History', 'Humaities Hall');
--#
-- source: suite/jdv/t/jdv_dml_db.test:11
CREATE TABLE faculty (name VARCHAR(32) PRIMARY KEY, department VARCHAR(32),
office INT, FOREIGN KEY (department) REFERENCES departments(name));
--#
-- source: suite/jdv/t/jdv_dml_db.test:13
INSERT INTO faculty VALUES
('Abel', 'Mathematics', 101),
('Von Neuman', 'Computer Science', 201),
('Heisenberg', 'Physics', 301),
('Greenspan', 'Economics', 401),
('Harari','History', 501);
--#
-- source: suite/jdv/t/jdv_dml_db.test:20
CREATE TABLE courses (name VARCHAR(32) PRIMARY KEY, lecturer VARCHAR(32), level VARCHAR(32), FOREIGN KEY (lecturer) REFERENCES faculty(name));
--#
-- source: suite/jdv/t/jdv_dml_db.test:21
INSERT INTO courses VALUES ('Abstract Algebra', 'Abel', 'PhD'),
('Operating Systems', 'Von Neuman', 'Master'),
('Quantum Mechanics', 'Heisenberg', 'PhD'),
('Macroeconomics', 'Greenspan', 'Bachelor'),
('Ancient Civilizations','Harari', 'Master');
--#
-- source: suite/jdv/t/jdv_dml_db.test:27
CREATE TABLE students (name VARCHAR(32) PRIMARY KEY, phone INT, major VARCHAR(32),
FOREIGN KEY (major) REFERENCES departments(name));
--#
-- source: suite/jdv/t/jdv_dml_db.test:29
INSERT INTO students VALUES
('John', 12345678, 'Mathematics'),
('Melissa', 87654321, 'Computer Science'),
('Peter', NULL, 'Economics'),
('Karen', 56761234, 'Physics');
--#
-- source: suite/jdv/t/jdv_dml_db.test:35
CREATE TABLE registrations (student VARCHAR(32), course VARCHAR(32),
  PRIMARY KEY (student, course), FOREIGN KEY (student) REFERENCES
  students(name), FOREIGN KEY (course) REFERENCES courses(name));
--#
-- source: suite/jdv/t/jdv_dml_db.test:38
INSERT INTO registrations VALUES
('John', 'Abstract Algebra'), ('John', 'Macroeconomics'),
('Melissa', 'Macroeconomics'), ('Melissa', 'Operating Systems'),
('Peter', 'Quantum Mechanics'), ('Peter', 'Ancient Civilizations'),
('Karen', 'Ancient Civilizations'), ('Karen', 'Abstract Algebra');
--#
-- source: suite/jdv/t/jdv_dml_db.test:45
SELECT * FROM departments ORDER BY name;
--#
-- source: suite/jdv/t/jdv_dml_db.test:53
SELECT data FROM dv_departments;
--#
-- source: suite/jdv/t/jdv_dml_db.test:55
UPDATE dv_departments SET data = JSON_REPLACE(data, '$.blding', 'Compiler Cathedral')
WHERE JSON_EXTRACT(data, '$._id') = 'Computer Science';
--#
-- source: suite/jdv/t/jdv_dml_db.test:57
SELECT data FROM dv_departments WHERE JSON_EXTRACT(data, '$._id') = 'Computer Science';
--#
-- source: suite/jdv/t/jdv_dml_db.test:59
INSERT INTO dv_departments VALUES ('{"_id": "Philosophy", "blding": "Pantheon Place" }');
--#
-- source: suite/jdv/t/jdv_dml_db.test:61
SELECT * FROM departments WHERE name = 'Philosophy';
--#
-- source: suite/jdv/t/jdv_dml_db.test:63
UPDATE dv_departments SET data = '{"_id": "Philosophy", "blding": "Pantheon Plaza", "_metadata": {"etag": "e6ffbf92fc1cd6a0d3830258aebcba58"}}'
WHERE JSON_EXTRACT(data, '$._id') = 'Philosophy';
--#
-- source: suite/jdv/t/jdv_dml_db.test:79
SELECT data FROM dv_faculty;
--#
-- source: suite/jdv/t/jdv_dml_db.test:82
INSERT INTO dv_faculty VALUES ('{"_id": "Kant", "dept": {"nam": "Philosophy"}, "office": 601 }');
--#
-- source: suite/jdv/t/jdv_dml_db.test:84
SELECT * FROM faculty WHERE name = 'Kant';
--#
-- source: suite/jdv/t/jdv_dml_db.test:97
SELECT data FROM dv_deparment_agg_faculty;
--#
-- source: suite/jdv/t/jdv_dml_db.test:100
INSERT INTO dv_deparment_agg_faculty VALUES ('{
    "_id": "Chemistry",
    "faculty members": [
        { "nam": "Curie", "office": 1001, "dep": "Chemistry" },
        { "nam": "Avogadro", "office": 1101, "dep": "Chemistry" }
        ],
    "building": "Chemnitz Castle"
}');
--#
-- source: suite/jdv/t/jdv_dml_db.test:109
SELECT * FROM faculty f, departments d WHERE f.department = d.name ORDER BY
d.name, f.name;
--#
-- source: suite/jdv/t/jdv_dml_db.test:111
SELECT * FROM dv_deparment_agg_faculty;
--#
-- source: suite/jdv/t/jdv_dml_db.test:114
UPDATE dv_deparment_agg_faculty SET data = '{
    "_id": "Philosophy",
    "faculty members": [
        {"nam":"Kant", "office": 1201,"dep": "Philosophy"},
        {"nam":"Hegel", "office": 1301, "dep": "Philosophy"}],
    "building": "Pantheon Plaza", "_metadata": {"etag": "b8a195461f6ab80c0d1c3a564b376d6d"}
}' WHERE JSON_EXTRACT(data, '$._id') = 'Philosophy';
--#
-- source: suite/jdv/t/jdv_dml_db.test:125
SELECT data FROM dv_deparment_agg_faculty
WHERE JSON_EXTRACT(data, '$._id') = 'Philosophy';
--#
-- source: suite/jdv/t/jdv_dml_db.test:129
UPDATE dv_deparment_agg_faculty SET data = JSON_REPLACE(data,
'$."faculty members"[0].office',
10000)
WHERE JSON_EXTRACT(data, '$._id') = 'Philosophy';
--#
-- source: suite/jdv/t/jdv_dml_db.test:134
SELECT * FROM faculty WHERE office = 10000;
--#
-- source: suite/jdv/t/jdv_dml_db.test:138
DROP VIEW dv_deparment_agg_faculty;
--#
-- source: suite/jdv/t/jdv_dml_db.test:139
DROP VIEW dv_faculty;
--#
-- source: suite/jdv/t/jdv_dml_db.test:140
DROP VIEW dv_departments;
--#
-- source: suite/jdv/t/jdv_dml_db.test:142
DROP TABLE registrations;
--#
-- source: suite/jdv/t/jdv_dml_db.test:144
DROP TABLE courses;
--#
-- source: suite/jdv/t/jdv_dml_db.test:145
DROP TABLE faculty;
--#
-- source: suite/jdv/t/jdv_dml_db.test:146
DROP TABLE departments;
--#
-- source: suite/jdv/t/jdv_dml_json_check.test:3
CREATE TABLE t1(t1c1 INT PRIMARY KEY, t1c2 INT);
--#
-- source: suite/jdv/t/jdv_dml_json_check.test:6
CREATE TABLE t2(t2c1 INT PRIMARY KEY, t2c2 INT);
--#
-- source: suite/jdv/t/jdv_dml_json_check.test:7
INSERT INTO t2 VALUES (0,0), (1,1), (2,2);
--#
-- source: suite/jdv/t/jdv_dml_json_check.test:9
CREATE TABLE t3(t3c1 INT PRIMARY KEY, t3c2 INT);
--#
-- source: suite/jdv/t/jdv_dml_json_check.test:10
INSERT INTO t3 VALUES (0,0), (1,1), (2,2);
--#
-- source: suite/jdv/t/jdv_dml_json_check.test:24
INSERT INTO dv0 VALUES ('{ "": ]');
--#
-- source: suite/jdv/t/jdv_dml_json_check.test:28
INSERT INTO dv0 VALUES ('null');
--#
-- source: suite/jdv/t/jdv_dml_json_check.test:30
INSERT INTO dv0 VALUES ('3');
--#
-- source: suite/jdv/t/jdv_dml_json_check.test:32
INSERT INTO dv0 VALUES ('[ "foo", 3, 3.14 ]');
--#
-- source: suite/jdv/t/jdv_dml_json_check.test:37
UPDATE dv0 SET data = '{ "": ]';
--#
-- source: suite/jdv/t/jdv_dml_json_check.test:41
UPDATE dv0 SET data = 'null';
--#
-- source: suite/jdv/t/jdv_dml_json_check.test:43
UPDATE dv0 SET data = '3';
--#
-- source: suite/jdv/t/jdv_dml_json_check.test:45
UPDATE dv0 SET data = '[ "foo", 3, 3.14 ]';
--#
-- source: suite/jdv/t/jdv_dml_json_check.test:48
INSERT INTO dv0 VALUES ('{"kt1c2": 6}');
--#
-- source: suite/jdv/t/jdv_dml_json_check.test:51
UPDATE dv0 SET data = '{"_id": 2, "_metadata": {"etag": "e612272fdb58935f3d593e83c7719385"}}' WHERE data->'$._id' = 2;
--#
-- source: suite/jdv/t/jdv_dml_json_check.test:54
UPDATE dv0 SET data = '{"_id": 3, "kt1c2": 2, "_metadata": {"etag": "e612272fdb58935f3d593e83c7719385"}}' WHERE data->'$._id' = 2;
--#
-- source: suite/jdv/t/jdv_dml_json_check.test:57
UPDATE dv0 SET data = '{"_id": 2, "kt1c2": 65, "_metadata": {"etag": "3004248409575512764"}}' WHERE data->'$._id' = 2;
--#
-- source: suite/jdv/t/jdv_dml_json_check.test:83
INSERT INTO dv1 VALUES (
    '{ "_id": 3, "kt1c2": 3,
"T2 multi subobject": { "x": 3 ]}');
--#
-- source: suite/jdv/t/jdv_dml_json_check.test:90
INSERT INTO dv1 VALUES ('{ "_id": 3, "kt1c2": 3,
"T2 multi subobject": 3}');
--#
-- source: suite/jdv/t/jdv_dml_json_check.test:93
INSERT INTO dv1 VALUES ('{ "_id": 3, "kt1c2": 3,
"T2 multi subobject": {"x": 3}}');
--#
-- source: suite/jdv/t/jdv_dml_json_check.test:100
UPDATE dv1 SET data = JSON_REPLACE(data, '$."T2 multi subobject"', JSON_QUOTE('null'))
WHERE data->'$._id' = 2;
--#
-- source: suite/jdv/t/jdv_dml_json_check.test:104
UPDATE dv1 SET data = JSON_REPLACE(data, '$."T2 multi subobject"', JSON_QUOTE('3'))
WHERE data->'$._id' = 2;
--#
-- source: suite/jdv/t/jdv_dml_json_check.test:108
UPDATE dv1 SET data = JSON_REPLACE(data, '$."T2 multi subobject"', JSON_OBJECT('x', 3))
WHERE data->'$._id' = 2;
--#
-- source: suite/jdv/t/jdv_dml_json_check.test:114
INSERT INTO dv1 VALUES (
    '{ "_id": 3, "kt1c2": 3,
"T2 multi subobject": [{ "x": 3 ]]');
--#
-- source: suite/jdv/t/jdv_dml_json_check.test:121
INSERT INTO dv1 VALUES ('{ "_id": 3, "kt1c2": 3,
"T2 multi subobject": [3]}');
--#
-- source: suite/jdv/t/jdv_dml_json_check.test:124
INSERT INTO dv1 VALUES ('{ "_id": 3, "kt1c2": 3,
"T2 multi subobject": [["foo", 3, 3.14]]}');
--#
-- source: suite/jdv/t/jdv_dml_json_check.test:131
UPDATE dv1 SET data = JSON_REPLACE(data, '$."T2 multi subobject"', JSON_ARRAY(3))
WHERE data->'$._id' = 2;
--#
-- source: suite/jdv/t/jdv_dml_json_check.test:135
UPDATE dv1 SET data = JSON_REPLACE(data, '$."T2 multi subobject"', JSON_ARRAY('foo', 3, 3.14))
WHERE data->'$._id' = 2;
--#
-- source: suite/jdv/t/jdv_dml_json_check.test:146
CREATE TABLE t1(c1 INT PRIMARY KEY, c2 VARCHAR(256));
--#
-- source: suite/jdv/t/jdv_dml_json_check.test:148
INSERT INTO t1 VALUES (0, '{}'),(1,'{"a valid": "JSON object"}');
--#
-- source: suite/jdv/t/jdv_dml_json_check.test:158
INSERT INTO dv1 VALUES ('{
    "_id": 2,
    "kt1c2": "\\"some text in quotes\\""
}');
--#
-- source: suite/jdv/t/jdv_dml_json_check.test:163
INSERT INTO dv1 VALUES ('{
    "_id": 3,
    "kt1c2": "{\\"some key\\": 0}"
}');
--#
-- source: suite/jdv/t/jdv_dml_json_check.test:168
INSERT INTO dv1 VALUES ('{
    "_id": 4,
    "kt1c2": "{ \\"another string\\": 4, \\" which is a valid\\": [], \\"JSON object\\": null } " }');
--#
-- source: suite/jdv/t/jdv_etag_select.test:1
CREATE DATABASE DB1;
--#
-- source: suite/jdv/t/jdv_etag_select.test:3
USE DB1;
--#
-- source: suite/jdv/t/jdv_etag_select.test:5
CREATE TABLE `t1x` (
  `T1C1` int NOT NULL AUTO_INCREMENT,
  `T1C2` float DEFAULT NULL,
  PRIMARY KEY (`T1C1`)
);
--#
-- source: suite/jdv/t/jdv_etag_select.test:11
CREATE TABLE `t2x` (
  `T2C1` int NOT NULL,
  `T2C2` double DEFAULT NULL,
  PRIMARY KEY (`T2C1`),
  CONSTRAINT `t2x_ibfk_1` FOREIGN KEY (`T2C1`) REFERENCES `t1x` (`T1C1`)
);
--#
-- source: suite/jdv/t/jdv_etag_select.test:18
INSERT INTO t1x VALUES (1, 1.1), (2, 2.1), (3, 3.1);
--#
-- source: suite/jdv/t/jdv_etag_select.test:19
INSERT INTO t2x VALUES (1, 1.1), (2, 2.1), (3, 3.1);
--#
-- source: suite/jdv/t/jdv_etag_select.test:36
SELECT data FROM dv_float;
--#
-- source: suite/jdv/t/jdv_etag_select.test:40
CREATE TABLE t1 (f1 INT PRIMARY KEY, f2 int);
--#
-- source: suite/jdv/t/jdv_etag_select.test:41
INSERT INTO t1 VALUES (0, 0), (1, 10), (2, 20);
--#
-- source: suite/jdv/t/jdv_etag_select.test:46
SELECT * FROM dv_test;
--#
-- source: suite/jdv/t/jdv_etag_select.test:50
SELECT * FROM dv_test a, dv_test b;
--#
-- source: suite/jdv/t/jdv_etag_select.test:54
SELECT * FROM dv_test a, dv_test b WHERE EXISTS (SELECT * FROM dv_test);
--#
-- source: suite/jdv/t/jdv_etag_select.test:60
SELECT * FROM dv_float;
--#
-- source: suite/jdv/t/jdv_etag_select.test:64
SELECT * FROM dv_float a, dv_float b;
--#
-- source: suite/jdv/t/jdv_etag_select.test:68
SELECT * FROM dv_float a, dv_float b WHERE EXISTS (SELECT * FROM dv_float);
--#
-- source: suite/jdv/t/jdv_etag_select.test:70
DROP VIEW dv_float;
--#
-- source: suite/jdv/t/jdv_etag_select.test:71
DROP VIEW dv_test;
--#
-- source: suite/jdv/t/jdv_etag_select.test:73
DROP DATABASE DB1;
--#
-- source: suite/jdv/t/jdv_hospital_example_cs.test:7
CREATE DATABASE hospital;
--#
-- source: suite/jdv/t/jdv_hospital_example_cs.test:8
USE hospital;
--#
-- source: suite/jdv/t/jdv_hospital_example_cs.test:11
CREATE TABLE Patients (
    patient_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    dob DATE DEFAULT NULL,
    gender ENUM('Male', 'Female', 'Other') DEFAULT NULL,
    contact_number VARCHAR(15) DEFAULT NULL,
    email VARCHAR(100) DEFAULT NULL,
    address TEXT DEFAULT NULL,
    medical_history TEXT DEFAULT NULL
);
--#
-- source: suite/jdv/t/jdv_hospital_example_cs.test:24
CREATE TABLE Doctors (
    doctor_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    specialty VARCHAR(100) DEFAULT NULL,
    contact_number VARCHAR(15) DEFAULT NULL,
    email VARCHAR(100) DEFAULT NULL,
    department VARCHAR(100) DEFAULT NULL
);
--#
-- source: suite/jdv/t/jdv_hospital_example_cs.test:35
CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_time DATETIME NOT NULL,
    status ENUM('Scheduled', 'Completed', 'Cancelled') DEFAULT 'Scheduled',
    notes TEXT DEFAULT NULL,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);
--#
-- source: suite/jdv/t/jdv_hospital_example_cs.test:47
CREATE TABLE Lab_Reports (
    report_id INT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    test_name VARCHAR(255) DEFAULT NULL,
    test_date DATE DEFAULT NULL,
    results TEXT DEFAULT NULL,
    remarks TEXT DEFAULT NULL,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);
--#
-- source: suite/jdv/t/jdv_hospital_example_cs.test:60
INSERT INTO Doctors (doctor_id, first_name, last_name, specialty, contact_number, email, department) VALUES
(1, 'John', 'Doe', 'Cardiology', '1234567890', 'johndoe@example.com', 'Cardiology'),
(2, 'Sarah', 'Smith', 'Neurology', '1234567891', 'sarahsmith@example.com', 'Neurology'),
(3, 'James', 'Brown', 'Pediatrics', '1234567892', 'jamesbrown@example.com', 'Pediatrics'),
(4, 'Emily', 'Davis', 'Orthopedics', '1234567893', 'emilydavis@example.com', 'Orthopedics'),
(5, 'Michael', 'Wilson', 'General Medicine', '1234567894', 'michaelwilson@example.com', 'General Medicine');
--#
-- source: suite/jdv/t/jdv_hospital_example_cs.test:68
INSERT INTO Patients (patient_id, first_name, last_name, dob, gender, contact_number, email, address, medical_history) VALUES
(1, 'Alice', 'Johnson', '1985-06-15', 'Female', '9876543210', 'alicejohnson@example.com', '123 Elm Street', 'Diabetes'),
(2, 'Robert', 'Williams', '1990-09-22', 'Male', '9876543211', 'robertwilliams@example.com', '456 Oak Avenue', 'Hypertension'),
(3, 'Sophia', 'Martinez', '2000-01-05', 'Female', '9876543212', 'sophiamartinez@example.com', '789 Maple Lane', 'Asthma'),
(4, 'David', 'Anderson', '1982-04-17', 'Male', '9876543213', 'davidanderson@example.com', '159 Pine Road', 'No known conditions'),
(5, 'Emma', 'Harris', '1995-07-30', 'Female', '9876543214', 'emmaharris@example.com', '753 Birch Blvd', 'Migraine'),
(6, 'Daniel', 'Thomas', '1988-11-12', 'Male', '9876543215', 'danielthomas@example.com', '951 Cedar Dr', 'Allergic to Penicillin'),
(7, 'Olivia', 'White', '1975-12-25', 'Female', '9876543216', 'oliviawhite@example.com', '852 Spruce St', 'High Cholesterol');
--#
-- source: suite/jdv/t/jdv_hospital_example_cs.test:78
INSERT INTO Appointments (appointment_id, patient_id, doctor_id, appointment_time, status, notes) VALUES
(1, 1, 1, '2024-02-05 10:00:00', 'Scheduled', 'Routine check-up'),
(2, 2, 3, '2024-02-06 11:30:00', 'Scheduled', 'Follow-up on hypertension medication'),
(3, 3, 2, '2024-02-07 14:00:00', 'Scheduled', 'Neurology consultation'),
(4, 4, 4, '2024-02-08 09:15:00', 'Scheduled', 'Orthopedic assessment for knee pain'),
(5, 5, 5, '2024-02-09 16:45:00', 'Scheduled', 'General health check-up'),
(6, 6, 1, '2024-02-10 12:00:00', 'Scheduled', 'Heart condition follow-up'),
(7, 7, 2, '2024-02-11 15:30:00', 'Scheduled', 'MRI scan review');
--#
-- source: suite/jdv/t/jdv_hospital_example_cs.test:88
INSERT INTO Lab_Reports (report_id, patient_id, doctor_id, test_name, test_date, results, remarks) VALUES
(1, 1, 1, 'Blood Sugar Test', '2024-02-01', 'Fasting: 110 mg/dL, Post-meal: 140 mg/dL', 'Slightly elevated, monitor regularly'),
(2, 2, 3, 'Lipid Profile', '2024-02-02', 'Total Cholesterol: 220 mg/dL, LDL: 150 mg/dL', 'High cholesterol, dietary changes recommended'),
(3, 3, 2, 'MRI Brain Scan', '2024-02-03', 'No abnormalities detected', 'Normal scan, no concerns'),
(4, 4, 4, 'X-ray Knee', '2024-02-04', 'Mild arthritis detected', 'Physical therapy suggested'),
(5, 5, 5, 'Complete Blood Count', '2024-02-05', 'Normal hemoglobin levels', 'No issues detected');
--#
-- source: suite/jdv/t/jdv_hospital_example_cs.test:98
INSERT INTO Lab_Reports (report_id, patient_id, doctor_id, test_name, test_date, results, remarks) VALUES
(6, 1, 1, 'Cholesterol Test', '2024-02-10', 'Total: 200 mg/dL, LDL: 120 mg/dL', 'Normal levels, maintain diet.'),
(7, 1, 2, 'ECG', '2024-02-15', 'No abnormalities detected', 'Healthy heart rhythm.'),
(8, 1, 3, 'Vitamin D Test', '2024-02-20', 'Vitamin D: 22 ng/mL', 'Slightly low, consider supplements.'),


(9, 2, 3, 'Kidney Function Test', '2024-02-08', 'Creatinine: 1.1 mg/dL', 'Within normal range.'),
(10, 2, 4, 'CBC (Complete Blood Count)', '2024-02-12', 'WBC: 6.5k/uL, Hemoglobin: 14 g/dL', 'Normal results.'),
(11, 2, 5, 'Liver Function Test', '2024-02-18', 'ALT: 30 U/L, AST: 28 U/L', 'Liver function normal.'),


(12, 3, 2, 'Brain MRI', '2024-02-09', 'No lesions detected', 'Normal scan.'),
(13, 3, 4, 'Blood Pressure Test', '2024-02-14', '120/80 mmHg', 'Blood pressure normal.'),
(14, 3, 1, 'Glucose Tolerance Test', '2024-02-19', 'Fasting: 95 mg/dL, 2-hr: 140 mg/dL', 'Normal response.'),


(15, 4, 1, 'X-ray Chest', '2024-02-07', 'No abnormalities', 'Lungs are clear.'),
(16, 4, 5, 'Calcium Test', '2024-02-11', 'Calcium: 9.5 mg/dL', 'Within normal range.'),
(17, 4, 2, 'Thyroid Function Test', '2024-02-16', 'TSH: 2.5 uIU/mL', 'Thyroid function normal.'),


(18, 5, 3, 'Allergy Panel', '2024-02-05', 'Mild pollen allergy', 'Avoid exposure to allergens.'),
(19, 5, 4, 'Urine Analysis', '2024-02-13', 'Normal pH and composition', 'No concerns.'),
(20, 5, 2, 'Iron Panel', '2024-02-17', 'Ferritin: 55 ng/mL', 'Iron levels within range.'),


(21, 6, 5, 'Blood Sugar Test', '2024-02-06', 'Fasting: 100 mg/dL', 'Monitor periodically.'),
(22, 6, 1, 'Echocardiogram', '2024-02-10', 'Normal heart structure', 'No cardiac issues.'),
(23, 6, 2, 'Electrolyte Panel', '2024-02-14', 'Sodium: 140 mmol/L, Potassium: 4.0 mmol/L', 'Balanced electrolyte levels.'),


(24, 7, 3, 'Bone Density Test', '2024-02-07', 'T-score: -1.0', 'Mild osteopenia, calcium intake recommended.'),
(25, 7, 5, 'Lipid Profile', '2024-02-11', 'HDL: 50 mg/dL, LDL: 135 mg/dL', 'LDL slightly high, consider diet changes.'),
(26, 7, 4, 'Thyroid Ultrasound', '2024-02-15', 'No nodules detected', 'Thyroid appears normal.');
--#
-- source: suite/jdv/t/jdv_hospital_example_cs.test:267
INSERT INTO appointments_dv VALUES (
    '{
        "_id": 42, "time": "2024-02-25 10:00:00.000000", "status": "Cancelled",
        "doctor": {"doctor_id": 1, "last_name": "Doe", "first_name": "John"},
        "patient": {"last_name": "Johnson", "first_name": "Alice", "patient_id": 1}
    }'
);
--#
-- source: suite/jdv/t/jdv_hospital_example_cs.test:275
UPDATE appointments_dv
SET data = JSON_REPLACE(data, '$.status', 'Cancelled')
WHERE data->'$._id' = 4;
--#
-- source: suite/jdv/t/jdv_hospital_example_cs.test:279
UPDATE appointments_dv
SET data = '{"_id": 5, "time": "2024-02-09 16:45:00.000000", "doctor": {"doctor_id": 5, "last_name": "Wilson", "first_name": "Michael"}, "status": "Scheduled", "patient": {"last_name": "Harris", "first_name": "Emma", "patient_id": 5}, "_metadata": {"etag": "6d113f95099b1f41bbdb833aade3f082"}}'
WHERE data->'$._id' = 5;
--#
-- source: suite/jdv/t/jdv_hospital_example_cs.test:283
DELETE FROM appointments_dv WHERE data->'$._id' = 3;
--#
-- source: suite/jdv/t/jdv_hospital_example_cs.test:285
SELECT data FROM patient_dv;
--#
-- source: suite/jdv/t/jdv_hospital_example_cs.test:290
INSERT INTO patient_dv VALUES ('
{
"_id": 101,
"last_name": "Tauheed",
"first_name": "Farhan",
"dob": "1985-06-15", 
"gender": "Male",
"email": "farhan@example.com",

 "appointments": [
   {
     "notes": "Routine check-up",
     "doctor": {
       "doctor_id": 1,
       "last_name": "Doe",
       "specialty": "Cardiology",
       "first_name": "John"
     },
     "status": "Scheduled",
     "appointment_id": 101,
     "appointment_time": "2024-02-05 10:00:00.000000"
   }
 ]
}');
--#
-- source: suite/jdv/t/jdv_hospital_example_cs.test:314
SELECT data FROM patient_dv WHERE data->'$._id' = 101;
--#
-- source: suite/jdv/t/jdv_hospital_example_cs.test:316
SELECT data FROM patient_dv WHERE data->'$._id' = 1;
--#
-- source: suite/jdv/t/jdv_hospital_example_cs.test:318
UPDATE patient_dv
SET data = JSON_REPLACE(data, '$.gender', 'Female')
WHERE data->'$._id' = 1;
--#
-- source: suite/jdv/t/jdv_hospital_example_cs.test:324
UPDATE patient_dv
SET data = JSON_REPLACE(data, '$.gender', 'Male')
WHERE data->'$._id' = 1;
--#
-- source: suite/jdv/t/jdv_hospital_example_cs.test:331
SELECT * FROM INFORMATION_SCHEMA.JSON_DUALITY_VIEW_TABLES ORDER BY TABLE_NAME,REFERENCED_TABLE_NAME;
--#
-- source: suite/jdv/t/jdv_hospital_example_cs.test:332
SELECT * FROM INFORMATION_SCHEMA.JSON_DUALITY_VIEW_COLUMNS ORDER BY TABLE_NAME,REFERENCED_TABLE_NAME,REFERENCED_COLUMN_NAME;
--#
-- source: suite/jdv/t/jdv_hospital_example_cs.test:333
SELECT * FROM INFORMATION_SCHEMA.JSON_DUALITY_VIEW_LINKS ORDER BY TABLE_NAME,PARENT_TABLE_NAME,CHILD_TABLE_NAME,PARENT_COLUMN_NAME;
--#
-- source: suite/jdv/t/jdv_hospital_example_cs.test:335
DROP VIEW appointments_dv;
--#
-- source: suite/jdv/t/jdv_hospital_example_cs.test:336
DROP VIEW lab_reports_dv;
--#
-- source: suite/jdv/t/jdv_hospital_example_cs.test:337
DROP VIEW doctors_dv;
--#
-- source: suite/jdv/t/jdv_hospital_example_cs.test:338
DROP VIEW patient_dv;
--#
-- source: suite/jdv/t/jdv_hospital_example_cs.test:340
DROP TABLE Lab_Reports;
--#
-- source: suite/jdv/t/jdv_hospital_example_cs.test:341
DROP TABLE Appointments;
--#
-- source: suite/jdv/t/jdv_hospital_example_cs.test:342
DROP TABLE Doctors;
--#
-- source: suite/jdv/t/jdv_hospital_example_cs.test:343
DROP TABLE Patients;
--#
-- source: suite/jdv/t/jdv_hospital_example_cs.test:345
DROP SCHEMA hospital;
--#
-- source: suite/jdv/t/jdv_insert.test:24
REPLACE INTO p_dv1 VALUES (' { "_id" : 2, "f4" : 300 } ');
--#
-- source: suite/jdv/t/jdv_insert.test:27
REPLACE INTO p_dv1 SELECT * FROM p_dv1;
--#
-- source: suite/jdv/t/jdv_insert.test:30
INSERT INTO p_dv1 SELECT * FROM p_dv1;
--#
-- source: suite/jdv/t/jdv_insert.test:33
INSERT INTO p_dv1 VALUES (' { "_id" : 2, "f4" : 300 } ') ON DUPLICATE KEY UPDATE data = ' { "_id" : 2, "f4" : 444 }';
--#
-- source: suite/jdv/t/jdv_insert.test:36
INSERT HIGH_PRIORITY INTO p_dv1 VALUES (' { "_id" : 2, "f4" : 300 } ');
--#
-- source: suite/jdv/t/jdv_insert.test:39
INSERT LOW_PRIORITY INTO p_dv1 VALUES (' { "_id" : 2, "f4" : 300 } ');
--#
-- source: suite/jdv/t/jdv_insert.test:42
INSERT IGNORE INTO p_dv1 VALUES (' { "_id" : 2, "f4" : 300 } ');
--#
-- source: suite/jdv/t/jdv_insert.test:45
INSERT INTO p_dv1(data) VALUES (' { "_id" : 2, "f4" : 300 } ');
--#
-- source: suite/jdv/t/jdv_insert.test:48
INSERT INTO p_dv1 VALUES (' { "_id" : 2, "f4" : 300 } '), ('{"_id" : 3, "f4" : 300}');
--#
-- source: suite/jdv/t/jdv_insert.test:73
INSERT INTO p_dv1 VALUES ('{ "_id" : 2, "f4" : 300, "ChildNode" : {"f1" : 2, "f2" : 300 } }');
--#
-- source: suite/jdv/t/jdv_insert.test:76
SET sql_mode = 0;
--#
-- source: suite/jdv/t/jdv_insert.test:77
INSERT INTO p_dv1 VALUES (' { "_id" : 3, "f4" : "123abcd", "ChildNode" : {"f1" : 3, "f2" : "123abcd" } }');
--#
-- source: suite/jdv/t/jdv_insert.test:99
INSERT INTO p_dv1 VALUES (' { "_id" : 1, "f2" : 1 } ');
--#
-- source: suite/jdv/t/jdv_insert.test:108
CREATE TABLE p_t1 (f1 INT PRIMARY KEY, f2 INT DEFAULT 24);
--#
-- source: suite/jdv/t/jdv_insert.test:117
INSERT INTO p_dv1 VALUES (' {} ');
--#
-- source: suite/jdv/t/jdv_insert.test:120
INSERT INTO p_dv1 VALUES (NULL);
--#
-- source: suite/jdv/t/jdv_insert.test:126
INSERT INTO p_dv1 VALUES (' { "_id" : 2, "f2" : null } ');
--#
-- source: suite/jdv/t/jdv_insert.test:139
CREATE TABLE p_t2 (f3 INT PRIMARY KEY REFERENCES p_t1(f1), f4 INT);
--#
-- source: suite/jdv/t/jdv_insert.test:157
INSERT INTO p_dv1 VALUES (
' {
     "_id" : 2,
     "f4" : 300,
     "ChildNode" : {
                      "f1" : 2,
                      "f2" : 3
                    }
  } ');
--#
-- source: suite/jdv/t/jdv_insert.test:224
INSERT INTO p_t1 VALUES (3, 4);
--#
-- source: suite/jdv/t/jdv_insert.test:238
INSERT INTO p_dv1 VALUES (
' {
     "_id" : 3,
     "f4" : 400,
     "ChildNode" : {
                      "f1" : 3,
                      "f2" : 4
                    }
  } ');
--#
-- source: suite/jdv/t/jdv_insert.test:319
INSERT INTO p_dv1 VALUES (
' {
     "_id" : null,
     "f4" : 400,
     "ChildNode" : {
                      "f1" : null,
                      "f2" : 4
                    }
  } ');
--#
-- source: suite/jdv/t/jdv_insert.test:361
INSERT INTO p_dv1 VALUES (
' {
     "_id" : 3,
     "f4" : 400
  } ');
--#
-- source: suite/jdv/t/jdv_insert.test:397
INSERT INTO p_dv1 VALUES (
' {
     "_id" : 2,
     "ChildNode" : {
                      "f1" : 2
                    }
  } ');
--#
-- source: suite/jdv/t/jdv_insert.test:437
INSERT INTO p_dv1 VALUES (
' {
     "_id" : 3,
     "ChildNode" : {
                      "f1" : 3
                    }
  } ');
--#
-- source: suite/jdv/t/jdv_insert.test:476
INSERT INTO p_dv1 VALUES (
' {
     "f4" : 400,
     "ChildNode" : {
                      "f2" : 4
                    }
  } ');
--#
-- source: suite/jdv/t/jdv_insert.test:514
INSERT INTO p_dv1 VALUES (
' {
     "f4" : 400,
     "ChildNode" : {
                      "f1" : 3,
                      "f2" : 4
                    }
  } ');
--#
-- source: suite/jdv/t/jdv_insert.test:597
INSERT INTO p_dv1 VALUES (
' {
     "_id" : null,
     "f4" : 400,
     "ChildNode" : {
                      "f1" : 3,
                      "f2" : 4
                    }
  } ');
--#
-- source: suite/jdv/t/jdv_insert.test:639
INSERT INTO p_dv1 VALUES (
' {
     "_id" : 3,
     "f4" : 400,
     "ChildNode" : {
                      "f1" : 3,
                      "f2" : 444
                    }
  } ');
--#
-- source: suite/jdv/t/jdv_insert.test:702
CREATE TABLE p_t1 (f1 INT PRIMARY KEY AUTO_INCREMENT, f2 INT);
--#
-- source: suite/jdv/t/jdv_insert.test:703
CREATE TABLE p_t2 (f3 INT PRIMARY KEY AUTO_INCREMENT REFERENCES p_t1(f1), f4 INT);
--#
-- source: suite/jdv/t/jdv_insert.test:910
CREATE TABLE p_t1_trigger_tbl(msg VARCHAR(500));
--#
-- source: suite/jdv/t/jdv_insert.test:911
CREATE TRIGGER p_t1_trigger1 BEFORE INSERT ON p_t1
     FOR EACH ROW INSERT INTO p_t1_trigger_tbl VALUES("BEFORE INSERT EVENT");
--#
-- source: suite/jdv/t/jdv_insert.test:913
CREATE TRIGGER p_t1_trigger2 AFTER INSERT ON p_t1
     FOR EACH ROW INSERT INTO p_t1_trigger_tbl VALUES("AFTER INSERT EVENT");
--#
-- source: suite/jdv/t/jdv_insert.test:916
CREATE TABLE p_t2_trigger_tbl(msg VARCHAR(500));
--#
-- source: suite/jdv/t/jdv_insert.test:917
CREATE TRIGGER p_t2_trigger1 BEFORE INSERT ON p_t2
     FOR EACH ROW INSERT INTO p_t2_trigger_tbl VALUES("BEFORE INSERT EVENT");
--#
-- source: suite/jdv/t/jdv_insert.test:919
CREATE TRIGGER p_t2_trigger2 AFTER INSERT ON p_t2
     FOR EACH ROW INSERT INTO p_t2_trigger_tbl VALUES("AFTER INSERT EVENT");
--#
-- source: suite/jdv/t/jdv_insert.test:945
SELECT * FROM p_t1_trigger_tbl;
--#
-- source: suite/jdv/t/jdv_insert.test:946
SELECT * FROM p_t2_trigger_tbl;
--#
-- source: suite/jdv/t/jdv_insert.test:950
DROP TABLE p_t1_trigger_tbl;
--#
-- source: suite/jdv/t/jdv_insert.test:951
DROP TABLE p_t2_trigger_tbl;
--#
-- source: suite/jdv/t/jdv_insert.test:976
CREATE TRIGGER p_t1_trigger3 BEFORE UPDATE ON p_t1
     FOR EACH ROW INSERT INTO p_t1_trigger_tbl VALUES("BEFORE UPDATE EVENT");
--#
-- source: suite/jdv/t/jdv_insert.test:978
CREATE TRIGGER p_t1_trigger4 AFTER UPDATE ON p_t1
     FOR EACH ROW INSERT INTO p_t1_trigger_tbl VALUES("AFTER UPDATE EVENT");
--#
-- source: suite/jdv/t/jdv_insert.test:1054
INSERT INTO p_dv1 VALUES (
' {
     "_id" : 2,
     "f2" : 300,
     "ChildNode" : [{
                      "f3" : 2,
                      "f4" : 3
                    }]
  } ');
--#
-- source: suite/jdv/t/jdv_insert.test:1094
INSERT INTO p_dv1 VALUES (
' {
     "_id" : 3,
     "f2" : 400
  } ');
--#
-- source: suite/jdv/t/jdv_insert.test:1129
INSERT INTO p_dv1 VALUES (
' {
     "_id" : 2,
     "ChildNode" : [{
                      "f3" : 2
                    }]
  } ');
--#
-- source: suite/jdv/t/jdv_insert.test:1169
INSERT INTO p_dv1 VALUES (
' {
     "f2" : 400,
     "ChildNode" : [{
                      "f4" : 4
                    }]
  } ');
--#
-- source: suite/jdv/t/jdv_insert.test:1208
INSERT INTO p_dv1 VALUES (
' {
     "f2" : 400,
     "ChildNode" : [{
                      "f3" : 3,
                      "f4" : 4
                    }]
  } ');
--#
-- source: suite/jdv/t/jdv_insert.test:1248
INSERT INTO p_dv1 VALUES (
' {
     "_id" : 3,
     "f2" : 400,
     "ChildNode" : [{}]
  } ');
--#
-- source: suite/jdv/t/jdv_insert.test:1284
INSERT INTO p_dv1 VALUES (
' {
     "_id" : 3,
     "f2" : 400,
     "ChildNode" : [{
                      "f3" : 3,
                      "f4" : 4
                    }]
  } ');
--#
-- source: suite/jdv/t/jdv_insert.test:1324
INSERT INTO p_dv1 VALUES (
' {
     "f2" : 400,
     "ChildNode" : [{
                      "f4" : 4
                    } ]
  } ');
--#
-- source: suite/jdv/t/jdv_insert.test:1446
INSERT INTO p_dv1 VALUES (
' {
     "_id" : null,
     "f2" : 400,
     "ChildNode" : [{
                      "f3" : null,
                      "f4" : 4
                    }]
  } ');
--#
-- source: suite/jdv/t/jdv_insert.test:1615
CREATE TABLE p_t2 (f3 INT PRIMARY KEY, f4 INT REFERENCES p_t1(f1));
--#
-- source: suite/jdv/t/jdv_insert.test:1633
INSERT INTO p_dv1 VALUES (
' {
     "_id" : 2,
     "f2" : 300,
     "ChildNode" : [
                     {
                      "f3" : 111,
                      "f4" : 2
                     },
                     {
                      "f3" : 112,
                      "f4" : 2
                     }
                   ]
  } ');
--#
-- source: suite/jdv/t/jdv_insert.test:1660
CREATE TABLE p_employee (empid INT PRIMARY KEY,
                         name VARCHAR(100),
                         mgrid INT REFERENCES p_employee(empid));
--#
-- source: suite/jdv/t/jdv_insert.test:1678
INSERT INTO p_dv1 VALUES ('
{
  "_id" : 10,
  "name"  : "FirstEmployee",
  "mgr"   : {
              "empid" : 2,
              "name"  : "Mgr",
              "mgr"   : {
                           "empid" : 1,
                           "name"  : "M1"
                        }
            }
} ' );
--#
-- source: suite/jdv/t/jdv_insert.test:1693
SELECT * FROM p_employee;
--#
-- source: suite/jdv/t/jdv_insert.test:1695
DROP TABLE p_employee;
--#
-- source: suite/jdv/t/jdv_insert.test:1704
CREATE TABLE p_department (deptid INT PRIMARY KEY,
                           name varchar(100),
                           mgrid INT);
--#
-- source: suite/jdv/t/jdv_insert.test:1707
CREATE TABLE p_employee (empid INT PRIMARY KEY,
                         name VARCHAR(100),
                         deptid INT REFERENCES p_department(deptid));
--#
-- source: suite/jdv/t/jdv_insert.test:1726
INSERT INTO p_dv1 VALUES (
' {
    "_id" : 10,
    "name" : "FirstEmployee",
    "dept" : { "deptid" : 888,
               "name"   : "IMPACT",
               "dept_mgr" : {
                              "empid" : 1,
                              "name"  : "M1"
                            }
              }
    }');
--#
-- source: suite/jdv/t/jdv_insert.test:1740
SELECT * FROM p_department;
--#
-- source: suite/jdv/t/jdv_insert.test:1744
DROP TABLE p_department;
--#
-- source: suite/jdv/t/jdv_insert.test:1757
INSERT INTO p_t2 VALUES (2, 200);
--#
-- source: suite/jdv/t/jdv_insert.test:1777
INSERT INTO p_dv1 VALUES (
' {
     "_id" : 3,
     "f4" : 30,
     "ChildN1" :  {
                      "f1" : 3,
                      "f2" : 111
                   },
     "ChildN2" :  {
                      "f1" : 3,
                      "f2" : 111
                  }
  } ');
--#
-- source: suite/jdv/t/jdv_insert.test:1796
INSERT INTO p_dv1 VALUES (
' {
     "_id" : 4,
     "f4" : 3,
     "ChildN1" :  {
                      "f1" : 4,
                      "f2" : 111
                   },
     "ChildN2" :  {
                      "f1" : 4,
                      "f2" : 222
                  }
  } ');
--#
-- source: suite/jdv/t/jdv_insert.test:1843
INSERT INTO p_dv1 VALUES (
' {
     "_id" : 2,
     "f4" : 300,
     "ChildNode" : [{
                      "f1" : 2,
                      "f2" : 2
                    }]
  } ');
--#
-- source: suite/jdv/t/jdv_insert.test:1951
INSERT INTO p_t1 VALUES (2, 2);
--#
-- source: suite/jdv/t/jdv_insert.test:2009
INSERT INTO p_dv1 VALUES (
' {
     "_id" : 2,
     "f4" : 300
  } ');
--#
-- source: suite/jdv/t/jdv_insert.test:2047
INSERT INTO p_dv1 VALUES (
' {
     "f4" : 300,
     "ChildNode" : [{"f2" : 2}]
  } ');
--#
-- source: suite/jdv/t/jdv_insert.test:2056
INSERT INTO p_dv1 VALUES (
' {
     "_id" : 2,
     "f4" : 300,
     "ChildNode" : [{"f2" : 2}]
  } ');
--#
-- source: suite/jdv/t/jdv_insert.test:2065
INSERT INTO p_dv1 VALUES (
' {
     "f4" : 300,
     "ChildNode" : [{"f1" : 2, "f2" : 2}]
  } ');
--#
-- source: suite/jdv/t/jdv_insert.test:2103
INSERT INTO p_dv1 VALUES (
' {
     "_id" : 3,
     "f4" : 300,
     "ChildNode" : [{"f1" : 2}]
  } ');
--#
-- source: suite/jdv/t/jdv_insert.test:2129
INSERT INTO p_t1 VALUES (2, 3);
--#
-- source: suite/jdv/t/jdv_insert.test:2130
INSERT INTO p_t1 VALUES (3, 3);
--#
-- source: suite/jdv/t/jdv_insert.test:2144
INSERT INTO p_dv1 VALUES (
' {
     "_id" : 3,
     "f4" : 300
  } ');
--#
-- source: suite/jdv/t/jdv_insert.test:2167
INSERT INTO p_t1 VALUES (2, 3, 23);
--#
-- source: suite/jdv/t/jdv_insert.test:2182
INSERT INTO p_dv1 VALUES (
' {
     "_id" : 3,
     "f4" : 300,
     "ChildNode" : [{
                      "f1" : 2,
                      "f2" : 3,
                      "f5" : 222
                    }]
  } ');
--#
-- source: suite/jdv/t/jdv_insert.test:2226
INSERT INTO p_dv1 VALUES (
' {
     "_id" : 2,
     "f4" : 300,
     "ChildNode" : [{
                      "f1" : 2,
                      "f2" : 4,
                      "f5" : 23
                    }]
  } ');
--#
-- source: suite/jdv/t/jdv_insert.test:2268
INSERT INTO p_dv1 VALUES (
' {
     "_id" : 3,
     "f4" : 300,
     "ChildNode" : [
                     { "f1" : 2, "f2" : 3 },
                     { "f1" : 3, "f2" : 3 }
                   ]
  } ');
--#
-- source: suite/jdv/t/jdv_insert.test:2300
INSERT INTO p_t1 VALUES (4, 3);
--#
-- source: suite/jdv/t/jdv_insert.test:2301
INSERT INTO p_t1 VALUES (5, 3);
--#
-- source: suite/jdv/t/jdv_insert.test:2389
INSERT INTO p_t1 VALUES (1, 1, 55);
--#
-- source: suite/jdv/t/jdv_insert.test:2392
INSERT INTO p_t1 VALUES (2, 3, 55);
--#
-- source: suite/jdv/t/jdv_insert.test:2393
INSERT INTO p_t1 VALUES (3, 3, 55);
--#
-- source: suite/jdv/t/jdv_insert.test:2394
INSERT INTO p_t1 VALUES (4, 3, 55);
--#
-- source: suite/jdv/t/jdv_insert.test:2395
INSERT INTO p_t1 VALUES (5, 3, 55);
--#
-- source: suite/jdv/t/jdv_insert.test:2411
INSERT INTO p_dv1 VALUES (
' {
     "_id" : 3,
     "f4" : 300,
     "ChildNode" : [
                     { "f1" : 2, "f2" : 3, "f5" : 55 },
                     { "f1" : 3, "f2" : 3, "f5" : 111 },
                     { "f1" : 6, "f2" : 3, "f5" : 55 }
                   ]
  } ');
--#
-- source: suite/jdv/t/jdv_insert.test:2508
INSERT INTO p_dv1 VALUES (
' {
     "_id" : 3,
     "f4" : 300,
     "ChildNode" : [
                     { "f1" : 2 },
                     { "f1" : 3 }
                   ]
  } ');
--#
-- source: suite/jdv/t/jdv_insert.test:2550
INSERT INTO p_dv1 VALUES (
' {
     "_id" : 2,
     "f4" :  2,
     "ChildNode" : {
                      "f1" : 2,
                      "f2" : 3
                    }
  } ');
--#
-- source: suite/jdv/t/jdv_insert.test:2762
INSERT INTO p_dv1 VALUES (
' {
     "_id" : 2,
     "f4" :  2
  } ');
--#
-- source: suite/jdv/t/jdv_insert.test:2801
INSERT INTO p_dv1 VALUES (
' {
     "f4" :  2,
     "ChildNode" : {"f2" : 300}
  } ');
--#
-- source: suite/jdv/t/jdv_insert.test:2807
INSERT INTO p_dv1 VALUES (
' {
     "_id" : 2,
     "f4" :  2,
     "ChildNode" : {"f2" : 300}
  } ');
--#
-- source: suite/jdv/t/jdv_insert.test:2847
INSERT INTO p_dv1 VALUES (
' {
     "_id" : 2,
     "ChildNode" : {"f1" : 2, "f2" : 300}
  } ');
--#
-- source: suite/jdv/t/jdv_insert.test:2885
INSERT INTO p_dv1 VALUES (
' {
     "_id" : 2,
     "f4"  : 1,
     "ChildNode" : {"f1" : 1, "f2" : 1}
  } ');
--#
-- source: suite/jdv/t/jdv_insert.test:2909
INSERT INTO p_t1 VALUES (1, 1, 11);
--#
-- source: suite/jdv/t/jdv_insert.test:2925
INSERT INTO p_dv1 VALUES (
' {
     "_id" : 2,
     "f4"  : 1,
     "ChildNode" : {"f1" : 1, "f2" : 200, "f5" : 555}
  } ');
--#
-- source: suite/jdv/t/jdv_insert.test:3017
INSERT INTO customers_orders_dv VALUES (
'{  "customer_name": "Alice",
    "_id": 1,
    "orders": [
      {"order_id": 1, "product": "Laptop", "amount": 1299.99},
      {"order_id": 1, "product": "Mouse", "amount": 19.99}
    ]
}');
--#
-- source: suite/jdv/t/jdv_insert.test:3042
INSERT INTO customers_orders_dv VALUES (
'{  "customer_name": "Bob",
    "_id": 2,
    "orders": [
      {"order_id": 0, "product": "Laptop", "amount": 1299.99},
      {"order_id": 3, "product": "Mouse", "amount": 19.99}
    ]
}');
--#
-- source: suite/jdv/t/jdv_insert.test:3052
INSERT INTO customers_orders_dv VALUES (
'{  "customer_name": "Candace",
    "_id": 3,
    "orders": [
      {"order_id": 4, "product": "Laptop", "amount": 1299.99},
      {"order_id": 5, "product": "Mouse", "amount": 19.99}
    ]
}');
--#
-- source: suite/jdv/t/jdv_insert.test:3072
CREATE TABLE t2 (t2c1 INT PRIMARY KEY, t2c2 INT UNIQUE AUTO_INCREMENT);
--#
-- source: suite/jdv/t/jdv_insert.test:3088
INSERT INTO dv1 VALUES (
' {
     "_id" : 2,
     "k_t2c2": 0,
     "k_singleton_t1" : {
                      "k_t1c1" : 0,
                      "k_t1c2" : 4
                    }
  } ');
--#
-- source: suite/jdv/t/jdv_insert.test:3102
INSERT INTO dv1 VALUES (
' {
     "_id" : 3,
     "k_singleton_t1" : {
                      "k_t1c1": 0,
                      "k_t1c2" : 5
                    }
  } ');
--#
-- source: suite/jdv/t/jdv_insert.test:3132
INSERT INTO t2(t2c1,t2c2) VALUES (200, 1);
--#
-- source: suite/jdv/t/jdv_insert.test:3149
INSERT INTO dv1 VALUES (
' {
     "_id" : 2,
     "k_singleton_t1" : {
                      "k_t1c2" : 4
                    }
  } ');
--#
-- source: suite/jdv/t/jdv_insert.test:3165
CREATE TABLE t1 (t1c1 INT PRIMARY KEY, t1c2 INT UNIQUE AUTO_INCREMENT);
--#
-- source: suite/jdv/t/jdv_insert.test:3166
CREATE TABLE t2 (t2c1 INT PRIMARY KEY, t2c2 INT);
--#
-- source: suite/jdv/t/jdv_insert.test:3169
INSERT INTO t2(t2c1,t2c2) VALUES (2, 10);
--#
-- source: suite/jdv/t/jdv_insert.test:3189
INSERT INTO dv1 VALUES (
' {
     "k_t2c2" : 400,
     "nested_t1" : [{
                      "k_t1c1" : 42
                    }]
  } ');
--#
-- source: suite/jdv/t/jdv_insert.test:3206
CREATE TABLE t2 (t2c1 INT PRIMARY KEY REFERENCES t1(t1c1), t2c2 INT UNIQUE AUTO_INCREMENT);
--#
-- source: suite/jdv/t/jdv_insert.test:3209
INSERT INTO t2(t2c1,t2c2) VALUES (1, 200);
--#
-- source: suite/jdv/t/jdv_insert.test:3225
INSERT INTO dv1 VALUES (
' {
     "_id" : 3,
     "k_singleton_t1" : {
                      "k_t1c1" : 3,
                      "k_t1c2" : 4
                    }
  } ');
--#
-- source: suite/jdv/t/jdv_insert.test:3238
INSERT INTO dv1 VALUES (
' {

     "_id" : 4,
     "k_singleton_t1" : {
                      "k_t1c1" : 4
       }
  } ');
--#
-- source: suite/jdv/t/jdv_insert_granular_tags.test:3033
INSERT INTO dv2 VALUES ('{
        "_id" : 4,
        "c2"  : 4,
        "t2"  : [{
            "c1" : 4,
            "c2" :4
        }]
}');
--#
-- source: suite/jdv/t/jdv_insert_granular_tags.test:3045
INSERT INTO dv2 VALUES ('{
        "_id" : 1,
        "c2"  : 1,
        "t2"  : [{
            "c1" : 2,
            "c2" : 4
        }]
}');
--#
-- source: suite/jdv/t/jdv_insert_granular_tags.test:3058
INSERT INTO dv3 VALUES ('{
    "_id" : 4,
    "c2"  : 4,
    "t2"  : [{
        "c1" : 4,
        "c2" :4
        }]
}');
--#
-- source: suite/jdv/t/jdv_insert_granular_tags.test:3070
INSERT INTO dv1 VALUES ('{
    "_id" : 1,
    "c2"  : 1,
    "t1"  : {
        "c1" : 2,
        "c2" : 4
    }
}');
--#
-- source: suite/jdv/t/jdv_insert_granular_tags.test:3079
DROP VIEW dv1, dv2, dv3;
--#
-- source: suite/jdv/t/jdv_insert_granular_tags.test:3084
CREATE TABLE `t1` (
  `id` int NOT NULL,
  `Name` varchar(20) DEFAULT NULL,
  `age` int DEFAULT NULL,
  `child_id` int DEFAULT NULL,
  PRIMARY KEY (`id`)
);
--#
-- source: suite/jdv/t/jdv_insert_granular_tags.test:3093
INSERT INTO t1 VALUES (1, 'aa', 10, 1), (2, 'bb',12, 2), (3, 'cc', 15, 2);
--#
-- source: suite/jdv/t/jdv_insert_granular_tags.test:3115
INSERT INTO dv VALUES ('{"_id": 111, "age": 10, "name": "bbvbbv", "child": {"id": 3, "name": "hhh"}}');
--#
-- source: suite/jdv/t/jdv_opaque.test:7
SELECT FROM_BASE64();
--#
-- source: suite/jdv/t/jdv_opaque.test:11
SELECT FROM_BASE64(0);
--#
-- source: suite/jdv/t/jdv_opaque.test:13
SELECT FROM_BASE64('foo');
--#
-- source: suite/jdv/t/jdv_opaque.test:15
SELECT FROM_BASE64(TO_BASE64('This is a string'));
--#
-- source: suite/jdv/t/jdv_opaque.test:22
CREATE TABLE t1 (i INT PRIMARY KEY, name LONGBLOB);
--#
-- source: suite/jdv/t/jdv_opaque.test:24
INSERT INTO t1 VALUES (1, 'Johnson');
--#
-- source: suite/jdv/t/jdv_opaque.test:30
SELECT JSON_VALID(data->'$.name_key'), JSON_TYPE(data->'$.name_key') FROM dv1;
--#
-- source: suite/jdv/t/jdv_opaque.test:34
INSERT INTO dv1 VALUES('{"_id": 2, "name_key": "base64:type251:Zm9vYmFy"}');
--#
-- source: suite/jdv/t/jdv_opaque.test:37
INSERT INTO dv1 VALUES('{"_id": 3, "name_key": "Some random string value"}');
--#
-- source: suite/jdv/t/jdv_opaque.test:40
INSERT INTO dv1 VALUES('{"_id": 4, "name_key": "base64:type, some random string value which happens to start with base64:type"}');
--#
-- source: suite/jdv/t/jdv_opaque.test:44
INSERT INTO dv1 VALUES('{"_id": 2, "name_key": "base64:type251:Zm9_$_vYmFy"}');
--#
-- source: suite/jdv/t/jdv_ps.test:7
CREATE TABLE t2 (f11 INT PRIMARY KEY, f12 INT);
--#
-- source: suite/jdv/t/jdv_ps.test:13
PREPARE create_dv_stmt FROM 'CREATE JSON DUALITY VIEW dv1 AS SELECT
                             JSON_DUALITY_OBJECT(WITH (INSERT, UPDATE, DELETE)
                                               "_id" : f1,
                                               "f2" : f2) FROM t1';
--#
-- source: suite/jdv/t/jdv_ps.test:18
PREPARE replace_dv_stmt FROM 'CREATE OR REPLACE JSON DUALITY VIEW dv1 AS SELECT
                              JSON_DUALITY_OBJECT(WITH (INSERT, UPDATE, DELETE)
                                                "_id" : f11,
                                                "f12" : f12,
                                                "child" : (SELECT JSON_DUALITY_OBJECT(WITH (INSERT, UPDATE)
                                                                                      "f1" : f1,
                                                                                      "f2" : f2
                                                                                     ) FROM t1 WHERE t1.f1 = t2.f11))
                                                FROM t2';
--#
-- source: suite/jdv/t/jdv_ps.test:27
PREPARE drop_dv_stmt FROM 'DROP VIEW dv1';
--#
-- source: suite/jdv/t/jdv_ps.test:29
EXECUTE create_dv_stmt;
--#
-- source: suite/jdv/t/jdv_ps.test:30
EXECUTE drop_dv_stmt;
--#
-- source: suite/jdv/t/jdv_ps.test:33
EXECUTE replace_dv_stmt;
--#
-- source: suite/jdv/t/jdv_ps.test:46
CREATE TABLE t2 (f11 INT, f12 INT);
--#
-- source: suite/jdv/t/jdv_ps.test:63
DROP PREPARE create_dv_stmt;
--#
-- source: suite/jdv/t/jdv_ps.test:64
DROP PREPARE replace_dv_stmt;
--#
-- source: suite/jdv/t/jdv_ps.test:65
DROP PREPARE drop_dv_stmt;
--#
-- source: suite/jdv/t/jdv_ps.test:72
PREPARE insert_stmt FROM 'INSERT INTO dv1 VALUES (\' { "_id" : 1, "f12" : 1, "child" : {"f1" : 1, "f2" : 1}} \')';
--#
-- source: suite/jdv/t/jdv_ps.test:73
EXECUTE insert_stmt;
--#
-- source: suite/jdv/t/jdv_ps.test:80
PREPARE update_stmt FROM 'UPDATE dv1 SET data = \' { "_id" : 1, "f12" : 2, "child" : { "f1" : 1, "f2" : 2} } \'';
--#
-- source: suite/jdv/t/jdv_ps.test:81
EXECUTE update_stmt;
--#
-- source: suite/jdv/t/jdv_ps.test:89
PREPARE delete_stmt FROM 'DELETE FROM dv1 WHERE JSON_VALUE(data, \'$._id\') = 1';
--#
-- source: suite/jdv/t/jdv_ps.test:90
EXECUTE delete_stmt;
--#
-- source: suite/jdv/t/jdv_ps.test:96
DROP PREPARE insert_stmt;
--#
-- source: suite/jdv/t/jdv_ps.test:97
DROP PREPARE update_stmt;
--#
-- source: suite/jdv/t/jdv_ps.test:98
DROP PREPARE delete_stmt;
--#
-- source: suite/jdv/t/jdv_ps.test:105
SET @json_object1 = '{ "_id" : 1, "f12" : 1, "child" : {"f1" : 1, "f2" : 1}}';
--#
-- source: suite/jdv/t/jdv_ps.test:106
PREPARE insert_stmt FROM 'INSERT INTO dv1 VALUES (?)';
--#
-- source: suite/jdv/t/jdv_ps.test:107
EXECUTE insert_stmt USING @json_object1;
--#
-- source: suite/jdv/t/jdv_ps.test:114
SET @json_object2 = '{ "_id" : 1, "f12" : 2, "child" : {"f1" : 1, "f2" : 2}}';
--#
-- source: suite/jdv/t/jdv_ps.test:115
PREPARE update_stmt FROM 'UPDATE dv1 SET data = ?';
--#
-- source: suite/jdv/t/jdv_ps.test:116
EXECUTE update_stmt USING @json_object2;
--#
-- source: suite/jdv/t/jdv_ps.test:124
SET @id = 1;
--#
-- source: suite/jdv/t/jdv_ps.test:125
PREPARE delete_stmt FROM 'DELETE FROM dv1 WHERE JSON_VALUE(data, \'$._id\') = ?';
--#
-- source: suite/jdv/t/jdv_ps.test:126
EXECUTE delete_stmt USING @id;
--#
-- source: suite/jdv/t/jdv_ps.test:137
RENAME TABLE t2 TO t2_copy;
--#
-- source: suite/jdv/t/jdv_ps.test:138
RENAME TABLE t1 TO t1_copy;
--#
-- source: suite/jdv/t/jdv_ps.test:149
RENAME TABLE t2_copy TO t2;
--#
-- source: suite/jdv/t/jdv_ps.test:150
RENAME TABLE t1_copy TO t1;
--#
-- source: suite/jdv/t/jdv_quotes.test:6
CREATE TABLE `p t1` (`f 1` INT PRIMARY KEY, `f 2` INT);
--#
-- source: suite/jdv/t/jdv_quotes.test:7
CREATE TABLE `p t2` (`f 3` INT PRIMARY KEY REFERENCES `p t1`(`f 1`), `f 4` INT);
