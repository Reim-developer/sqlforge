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
-- source: suite/gis/t/spatial_testing_functions_contains.test:1181
SELECT ST_CONTAINS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1183
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0)),((0 0,0 -10,-10 -10,-10 0,0 0)))'),
                   ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1186
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0)),((0 0,0 -10,-10 -10,-10 0,0 0)))'),
                   ST_GEOMFROMTEXT('POLYGON((0 0,0 5,5 5,5 0,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1192
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1194
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,15 25,35 0,0 0),(5 0,15 25,25 0,15 5,5 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1196
SELECT ST_CONTAINS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1198
SELECT ST_CONTAINS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1203
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1205
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,15 25,35 0,0 0),(5 0,15 25,25 0,15 5,5 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1207
SELECT ST_CONTAINS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1209
SELECT ST_CONTAINS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=115 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1211
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1216
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1218
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('POINT(30 30)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1220
SELECT ST_CONTAINS(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1222
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,2 2),POINT(4 4))'),ST_GEOMFROMTEXT('POINT(4 4)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1224
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0,0 0)),POINT(4 4))'),ST_GEOMFROMTEXT('POINT(5 5)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1229
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1231
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTIPOINT(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1233
SELECT ST_CONTAINS(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1238
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1240
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('LINESTRING(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1242
SELECT ST_CONTAINS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1247
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1249
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTILINESTRING((0 30,30 30,0 35))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1251
SELECT ST_CONTAINS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1256
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1258
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1260
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('POLYGON((0 0,15 25,35 0,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1262
SELECT ST_CONTAINS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1271
SELECT ST_CONTAINS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1278
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1280
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_collection_elems_3));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1284
SELECT ST_CONTAINS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=115 and fid2=215;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1293
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_top,0),ST_GEOMFROMTEXT(@star_center,0));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1295
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_top,4145),ST_GEOMFROMTEXT(@star_center,4145));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1297
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_top,4326),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1299
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_top,4135),ST_GEOMFROMTEXT(@star_center,4135));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1308
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_top,-1),ST_GEOMFROMTEXT(@star_center,-1));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1311
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_top,-1024),ST_GEOMFROMTEXT(@star_center,-1024));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1314
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_top,4294967295000),ST_GEOMFROMTEXT(@star_center,4294967295000));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1319
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_top,0),ST_GEOMFROMTEXT(@star_center,0));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1321
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_top,4145),ST_GEOMFROMTEXT(@star_center,4145));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1323
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_top,4326),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1325
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_top,4135),ST_GEOMFROMTEXT(@star_center,4135));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1334
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_top,-1),ST_GEOMFROMTEXT(@star_center,-1));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1337
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_top,-1024),ST_GEOMFROMTEXT(@star_center,-1024));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1340
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_top,4294967295000),ST_GEOMFROMTEXT(@star_center,4294967295000));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1350
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1353
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_top,4145),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1358
SELECT ST_CONTAINS(NULL,ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1360
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_of_elems),NULL);
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1362
SELECT ST_CONTAINS(g,NULL) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1364
SELECT ST_CONTAINS(NULL,NULL);
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1366
SELECT ST_CONTAINS(fid,NULL) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1369
SELECT ST_CONTAINS(fid,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1372
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_of_elems),fid) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1375
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('POINT(a 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1378
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('POINT(! 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1381
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('POINT('!' 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1384
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('POINT(12,34 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1387
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('LINESTRING(a 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1390
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('LINESTRING(0 0,! 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1393
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('LINESTRING('!' 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1396
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('LINESTRING(12,34 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1399
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('POLYGON((a 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1402
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('POLYGON((0 0,! 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1405
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('POLYGON(('!' 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1408
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1411
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1414
SELECT ST_CONTAINS(,);
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1417
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_of_elems),);
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1420
SELECT ST_CONTAINS(,ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1426
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1429
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_top,4145),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1434
SELECT MBRCONTAINS(NULL,ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1436
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_of_elems),NULL);
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1438
SELECT MBRCONTAINS(g,NULL) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1440
SELECT MBRCONTAINS(NULL,NULL);
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1442
SELECT MBRCONTAINS(fid,NULL) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1445
SELECT MBRCONTAINS(fid,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1448
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_of_elems),fid) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1451
SELECT MBRCONTAINS(ST_GEOMFROMTEXT('POINT(a 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1454
SELECT MBRCONTAINS(ST_GEOMFROMTEXT('POINT(! 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1457
SELECT MBRCONTAINS(ST_GEOMFROMTEXT('POINT('!' 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1460
SELECT MBRCONTAINS(ST_GEOMFROMTEXT('POINT(12,34 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1463
SELECT MBRCONTAINS(ST_GEOMFROMTEXT('LINESTRING(a 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1466
SELECT MBRCONTAINS(ST_GEOMFROMTEXT('LINESTRING(0 0,! 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1469
SELECT MBRCONTAINS(ST_GEOMFROMTEXT('LINESTRING('!' 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1472
SELECT MBRCONTAINS(ST_GEOMFROMTEXT('LINESTRING(12,34 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1475
SELECT MBRCONTAINS(ST_GEOMFROMTEXT('POLYGON((a 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1478
SELECT MBRCONTAINS(ST_GEOMFROMTEXT('POLYGON((0 0,! 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1481
SELECT MBRCONTAINS(ST_GEOMFROMTEXT('POLYGON(('!' 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1484
SELECT MBRCONTAINS(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1487
SELECT MBRCONTAINS(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1490
SELECT MBRCONTAINS(,);
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1493
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_of_elems),);
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1496
SELECT MBRCONTAINS(,ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1500
CREATE TABLE t1 (g GEOMETRY NOT NULL);
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1502
INSERT INTO t1 VALUES (ST_GEOMFROMTEXT('POINT(1 1)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1503
INSERT INTO t1 VALUES (ST_GEOMFROMTEXT('LINESTRING(1 1, 2 2)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1504
INSERT INTO t1 VALUES (ST_GEOMFROMTEXT('POLYGON((0 0, 1 0, 1 1, 0 1, 0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1505
INSERT INTO t1 VALUES (ST_GEOMFROMTEXT(
    'POLYGON((0 0, 10 0, 10 10, 0 10, 0 0), (4 4, 6 4, 6 6, 4 6, 4 4))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1507
INSERT INTO t1 VALUES (ST_GEOMFROMTEXT('MULTIPOINT(1 1, 2 2)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1508
INSERT INTO t1 VALUES (ST_GEOMFROMTEXT('MULTILINESTRING((1 1, 2 2),'
    '(3 3, 4 4))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1510
INSERT INTO t1 VALUES (ST_GEOMFROMTEXT(
    'MULTIPOLYGON(((0 0, 1 0, 1 1, 0 1, 0 0)),((5 5, 10 5, 10 10, 5 10, 5 5)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1512
INSERT INTO t1 VALUES (ST_GEOMFROMTEXT(
    'MULTIPOLYGON(((0 0, 1 0, 1 1, 0 1, 0 0)), ((5 5, 10 5, 10 10, 5 10, 5 5), '
    '(6 6, 7 6, 7 7, 6 7, 6 6)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1515
INSERT INTO t1 VALUES (ST_GEOMFROMTEXT(
    'MULTIPOLYGON(((0 0, 1 0, 1 1, 0 1, 0 0)), ((1 1, 10 1, 10 10, 1 10, 1 1), '
    '(4 4, 6 4, 6 6, 4 6, 4 4)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1518
INSERT INTO t1 VALUES (ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(1 1))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1519
INSERT INTO t1 VALUES (ST_GEOMFROMTEXT(
    'GEOMETRYCOLLECTION(LINESTRING(1 1, 2 2))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1521
INSERT INTO t1 VALUES (ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0, 1 0, 1'
    ' 1, 0 1, 0 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1523
INSERT INTO t1 VALUES (ST_GEOMFROMTEXT(
    'GEOMETRYCOLLECTION(POLYGON((0 0, 10 0, 10 10, 0 10, 0 0), '
    '(4 4, 6 4, 6 6, 4 6, 4 4)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1526
INSERT INTO t1 VALUES (ST_GEOMFROMTEXT(
    'GEOMETRYCOLLECTION(MULTIPOINT(1 1, 2 2))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1528
INSERT INTO t1 VALUES (ST_GEOMFROMTEXT(
    'GEOMETRYCOLLECTION(MULTILINESTRING((1 1, 2 2), (3 3, 4 4)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1530
INSERT INTO t1 VALUES (ST_GEOMFROMTEXT(
    'GEOMETRYCOLLECTION(MULTIPOLYGON(((0 0, 1 0, 1 1, 0 1, 0 0)), '
    '((5 5, 10 5, 10 10, 5 10, 5 5))))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1533
INSERT INTO t1 VALUES (ST_GEOMFROMTEXT(
    'GEOMETRYCOLLECTION(MULTIPOLYGON(((0 0, 1 0, 1 1, 0 1, 0 0)), '
    '((5 5, 10 5, 10 10, 5 10, 5 5), (6 6, 7 6, 7 7, 6 7, 6 6))))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1536
INSERT INTO t1 VALUES (ST_GEOMFROMTEXT(
    'GEOMETRYCOLLECTION(MULTIPOLYGON(((0 0, 1 0, 1 1, 0 1, 0 0)), '
    '((1 1, 10 1, 10 10, 1 10, 1 1), (4 4, 6 4, 6 6, 4 6, 4 4))))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1539
INSERT INTO t1 VALUES (ST_GEOMFROMTEXT(
    'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(1 1, 2 2),'
    'POLYGON((0 0, 1 0, 1 1, 0 1, 0 0)),'
    'POLYGON((0 0, 10 0, 10 10, 0 10, 0 0), (4 4, 6 4, 6 6, 4 6, 4 4)),'
    'MULTIPOINT(1 1, 2 2),MULTILINESTRING((1 1, 2 2), (3 3, 4 4)),'
    'MULTIPOLYGON(((0 0, 1 0, 1 1, 0 1, 0 0)), ((5 5, 10 5, 10 10, 5 10, 5 5))),'
    'MULTIPOLYGON(((0 0, 1 0, 1 1, 0 1, 0 0)), ((5 5, 10 5, 10 10, 5 10, 5 5), '
    '(6 6, 7 6, 7 7, 6 7, 6 6))))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1548
INSERT INTO t1 VALUES(
    GEOMETRYCOLLECTION(POINT(1,1),LINESTRING(POINT(1,1),POINT(2,2)),
    POLYGON(LINESTRING(POINT(0,0),POINT(1,0),POINT(1,1),POINT(0,1),POINT(0,0))),
    POLYGON(LINESTRING(POINT(0,0),POINT(10,0),POINT(10,10),POINT(0,10),
    POINT(0,0)),LINESTRING(POINT(4,4),POINT(6,4),POINT(6,6),POINT(4,6),
    POINT(4,4))),MULTIPOINT(POINT(1,1),POINT(2,2)),
    MultiLINESTRING(LINESTRING(POINT(1,1),POINT(2,2)),LINESTRING(POINT(3,3),
    POINT(4,4))),MULTIPOLYGON(POLYGON(LINESTRING(POINT(0,0),POINT(1,0),POINT(1,1),
    POINT(0,1),POINT(0,0))),POLYGON(LINESTRING(POINT(5,5),POINT(10,5),
    POINT(10,10),POINT(5,10),POINT(5,5)))),
    MULTIPOLYGON(POLYGON(LINESTRING(POINT(0,0),POINT(1,0),POINT(1,1),POINT(0,1),
    POINT(0,0))),POLYGON(LINESTRING(POINT(5,5),POINT(10,5),POINT(10,10),
    POINT(5,10),POINT(5,5)),LINESTRING(POINT(6,6),POINT(7,6),POINT(7,7),
    POINT(6,7),POINT(6,6)))),GEOMETRYCOLLECTION(POINT(1,1)),
    GEOMETRYCOLLECTION(LINESTRING(POINT(1,1),POINT(2,2))),
    GEOMETRYCOLLECTION(POLYGON(LINESTRING(POINT(0,0),POINT(1,0),POINT(1,1),
    POINT(0,1),POINT(0,0)))),GEOMETRYCOLLECTION(POLYGON(LINESTRING(POINT(0,0),
    POINT(10,0),POINT(10,10),POINT(0,10),POINT(0,0)),LINESTRING(POINT(4,4),
    POINT(6,4),POINT(6,6),POINT(4,6),POINT(4,4)))),
    GEOMETRYCOLLECTION(MULTIPOINT(POINT(1,1),POINT(2,2))),
    GEOMETRYCOLLECTION(MultiLINESTRING(LINESTRING(POINT(1,1),POINT(2,2)),
    LINESTRING(POINT(3,3),POINT(4,4)))),
    GEOMETRYCOLLECTION(MULTIPOLYGON(POLYGON(LINESTRING(POINT(0,0),POINT(1,0),
    POINT(1,1),POINT(0,1),POINT(0,0))),POLYGON(LINESTRING(POINT(5,5),POINT(10,5),
    POINT(10,10),POINT(5,10),POINT(5,5))))),
    GEOMETRYCOLLECTION(MULTIPOLYGON(POLYGON(LINESTRING(POINT(0,0),POINT(1,0),
    POINT(1,1),POINT(0,1),POINT(0,0))),POLYGON(LINESTRING(POINT(5,5),POINT(10,5),
    POINT(10,10),POINT(5,10),POINT(5,5)),LINESTRING(POINT(6,6),POINT(7,6),
    POINT(7,7),POINT(6,7),POINT(6,6)))))));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1577
INSERT INTO t1 VALUES (
    GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(1,1)),
    GEOMETRYCOLLECTION(LINESTRING(POINT(1,1),POINT(2,2))),
    GEOMETRYCOLLECTION(POLYGON(LINESTRING(POINT(1,1), POINT(10,1), POINT(10,10),
    POINT(1,10), POINT(1,1)), LINESTRING(POINT(4,4),POINT(6,4),POINT(6,6),
    POINT(4,6),POINT(4,4))))));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1587
SELECT ST_CONTAINS(a.g, b.g) FROM t1 AS a JOIN t1 AS b;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1588
SELECT MBRCONTAINS(a.g, b.g) FROM t1 AS a JOIN t1 AS b;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1590
SELECT ST_CONTAINS(ST_SRID(a.g, 4326), ST_SRID(b.g, 4326))
FROM t1 AS a JOIN t1 AS b;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1592
SELECT MBRCONTAINS(ST_SRID(a.g, 4326), ST_SRID(b.g, 4326))
FROM t1 AS a JOIN t1 AS b;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1606
SELECT ST_CONTAINS(
  ST_GEOMFROMTEXT('POINT(0 0)', 0),
  ST_GEOMFROMTEXT('POINT(0 0)', 0)
);
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1610
SELECT MBRCONTAINS(
  ST_GEOMFROMTEXT('POINT(0 0)', 0),
  ST_GEOMFROMTEXT('POINT(0 0)', 0)
);
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1616
SELECT ST_CONTAINS(
  ST_GEOMFROMTEXT('POINT(0 0)', 2000),
  ST_GEOMFROMTEXT('POINT(0 0)', 2000)
);
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1620
SELECT MBRCONTAINS(
  ST_GEOMFROMTEXT('POINT(0 0)', 2000),
  ST_GEOMFROMTEXT('POINT(0 0)', 2000)
);
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1626
SELECT ST_CONTAINS(
  ST_GEOMFROMTEXT('POINT(0 0)', 4326),
  ST_GEOMFROMTEXT('POINT(0 0)', 4326)
);
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1630
SELECT MBRCONTAINS(
  ST_GEOMFROMTEXT('POINT(0 0)', 4326),
  ST_GEOMFROMTEXT('POINT(0 0)', 4326)
);
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1654
SELECT ST_Contains(@pt_lat_minus_91, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1656
SELECT ST_Contains(@pt_lat_plus_91, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1658
SELECT ST_Contains(@pt_long_minus_181, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1660
SELECT ST_Contains(@pt_long_plus_181, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1662
SELECT MBRContains(@pt_lat_minus_91, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1664
SELECT MBRContains(@pt_lat_plus_91, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1666
SELECT MBRContains(@pt_long_minus_181, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1668
SELECT MBRContains(@pt_long_plus_181, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1670
CREATE TABLE t1 (
  id INT,
  c GEOMETRY NOT NULL SRID 0,
  g GEOMETRY AS (ST_SRID(c, 4326)) STORED NOT NULL SRID 4326,
  SPATIAL INDEX c_idx (c),
  SPATIAL INDEX g_idx (g)
);
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1678
INSERT INTO t1 (id, c) VALUES
  (0, ST_GeomFromText('POINT(0 0)')),
  (1, ST_GeomFromText('POINT(1 1)')),
  (2, ST_GeomFromText('POINT(2 2)')),
  (3, ST_GeomFromText('POINT(3 3)')),
  (4, ST_GeomFromText('POINT(4 4)')),
  (5, ST_GeomFromText('POINT(5 5.00001)')),
  (6, ST_GeomFromText('POINT(6 6)')),
  (7, ST_GeomFromText('POINT(7 7)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1697
SELECT id, ST_AsText(c)
  FROM t1 IGNORE INDEX(c_idx)
  WHERE ST_Contains(@cart_py, c)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1701
SELECT id, ST_AsText(c)
  FROM t1 FORCE INDEX(c_idx)
  WHERE ST_Contains(@cart_py, c)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1707
SELECT id, ST_AsText(g)
  FROM t1 IGNORE INDEX(g_idx)
  WHERE ST_Contains(@geo_py, g)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1711
SELECT id, ST_AsText(g)
  FROM t1 FORCE INDEX(g_idx)
  WHERE ST_Contains(@geo_py, g)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1717
SELECT id, ST_AsText(c)
  FROM t1 IGNORE INDEX(c_idx)
  WHERE MBRContains(@cart_py, c)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1721
SELECT id, ST_AsText(c)
  FROM t1 FORCE INDEX(c_idx)
  WHERE MBRContains(@cart_py, c)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1725
SELECT id, ST_AsText(c)
  FROM t1 IGNORE INDEX(c_idx)
  WHERE MBRContains(@cart_mpt, c)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1729
SELECT id, ST_AsText(c)
  FROM t1 FORCE INDEX(c_idx)
  WHERE MBRContains(@cart_mpt, c)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1735
SELECT id, ST_AsText(g)
  FROM t1 IGNORE INDEX(g_idx)
  WHERE MBRContains(@geo_py, g)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1739
SELECT id, ST_AsText(g)
  FROM t1 FORCE INDEX(g_idx)
  WHERE MBRContains(@geo_py, g)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1743
SELECT id, ST_AsText(g)
  FROM t1 IGNORE INDEX(g_idx)
  WHERE MBRContains(@geo_mpt, g)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1747
SELECT id, ST_AsText(g)
  FROM t1 FORCE INDEX(g_idx)
  WHERE MBRContains(@geo_mpt, g)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:213
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_center),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:215
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:217
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=105;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:219
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:221
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POINT(10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:226
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_bottom_left),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:228
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:230
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=106;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:232
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:234
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:236
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:238
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT('POINT(10 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:240
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:245
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:247
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:249
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:251
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:253
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:255
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0,20 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:257
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:262
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:264
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:266
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:268
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:270
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT('POINT(10 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0),(5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:272
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:274
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0),(5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:279
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:281
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_center),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:283
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:285
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:287
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:289
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:291
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:293
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4))'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:295
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:300
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:302
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT('POINT(-0.01 0)'),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:304
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:306
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:308
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0)),((10 10,10 20,20 20,20 10,10 10)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:310
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:312
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:317
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:319
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT('POINT(-0.01 0)'),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:321
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:323
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:325
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:327
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(5 5))'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:329
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOINT(0 0,5 5,10 10),GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:331
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POLYGON((0 0,10 0,10 10,0 10,0 0))))'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:333
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POLYGON((0 0,10 0,10 10,0 10,0 0))))'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:338
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:340
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:342
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_bottom_left)) FROM gis_geometrycollection WHERE fid=108;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:347
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:349
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:351
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=208;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:353
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=308;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:358
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:360
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:362
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=209;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:364
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=309;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:369
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:371
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:373
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_lines_near_horizontal)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:378
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:380
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:382
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_elem_horizontal)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:384
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_elem_horizontal)) FROM gis_geometrycollection WHERE fid=209;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:386
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_elem_horizontal)) FROM gis_geometrycollection WHERE fid=309;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:391
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 30,30 25)'),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:393
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:395
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:397
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=209;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:399
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=309;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:404
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 30,30 25)'),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:406
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:408
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:410
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=209;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:412
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=309;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:414
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:419
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:421
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_bottom_left));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:423
SELECT MBRCOVEREDBY(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=110 and fid2=105;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:428
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:430
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:432
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)')) FROM gis_geometrycollection WHERE fid=111;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:434
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)')) FROM gis_geometrycollection WHERE fid=311;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:436
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)')) FROM gis_geometrycollection WHERE fid=411;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:441
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:443
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:445
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=111;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:447
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=311;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:449
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=411;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:454
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:456
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:458
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_lines_near_horizontal)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:463
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT('POLYGON((11 15,19 15,19 10,11 15))'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:465
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:467
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_elem_horizontal_2));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:469
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_elem_horizontal_3));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:472
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT('POLYGON((11 15,19 15,11 15))')) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:478
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT('MULTIPOLYGON(((11 15,19 15,11 15)),((25 0,0 15,25 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:480
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:482
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_of_elems_2));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:484
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_of_elems_3));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:487
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT('MULTIPOLYGON(((11 15,19 15,11 15)),((25 0,0 15,25 0)))')) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:492
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:494
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems_2));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:496
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems_3));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:498
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:500
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:505
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:507
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:509
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_center_2));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:511
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_center_3));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:513
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:518
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:520
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:522
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:524
SELECT MBRCOVEREDBY(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=114 and fid2=108;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:529
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:531
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:533
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_horizontal_2));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:535
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_horizontal_3));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:537
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:542
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT('MULTILINESTRING((0 5,15 25,0 15))'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:544
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:546
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal_3));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:548
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT('MULTILINESTRING((0 5,15 25,0 15))')) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:553
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:555
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:557
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_horizontal_2));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:559
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_horizontal_3));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:561
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:566
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT('MULTILINESTRING((0 25,25 0,25 30))'),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:568
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:570
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:575
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT('MULTILINESTRING((0 25,25 0,25 30))'),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:577
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:579
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:581
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:586
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_bottom_left));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:588
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:590
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:592
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=200;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:594
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:596
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:601
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:603
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT('MULTIPOINT(0 0,30 25)'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:605
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:607
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:609
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:614
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:616
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:618
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:620
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:622
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:624
SELECT MBRCOVEREDBY(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=100 and fid2=111;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:629
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:631
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:633
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:635
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:637
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:642
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:644
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:646
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT('POLYGON((25 0,25 5,30 0,25 0))')) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:648
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT('POLYGON((25 15,25 20,30 15,25 15))')) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:650
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:655
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:657
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:659
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT('MULTIPOLYGON(((25 0,25 5,30 0,25 0)),((25 15,25 20,30 15,25 15)))')) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:661
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:663
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:668
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:670
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:672
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:674
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:676
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:681
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:683
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('POINT(30 30)'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:685
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:687
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:692
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:694
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTIPOINT(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:696
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:698
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:703
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:705
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('LINESTRING(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:707
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:709
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:714
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:716
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTILINESTRING((0 30,30 30,0 35))'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:718
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:720
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:725
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:727
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('POLYGON((25 0,25 5,30 0,25 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:729
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('POLYGON((0 0,15 25,35 0,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:731
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:733
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=303;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:735
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:740
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTIPOLYGON(((25 0,25 5,30 0,25 0)),((25 15,25 20,30 15,25 15)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:742
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,15 25,35 0,0 0),(5 0,15 25,25 0,15 5,5 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:744
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:746
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=303;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:748
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:750
SELECT MBRCOVEREDBY(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:755
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:757
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=303;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:759
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:761
SELECT MBRCOVEREDBY(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=115;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:763
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:768
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:770
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('POINT(30 30)'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:772
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:774
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:779
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:781
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTIPOINT(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:783
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:785
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:790
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:792
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('LINESTRING(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:794
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:796
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:801
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:803
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTILINESTRING((0 30,30 30,0 35))'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:805
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:807
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:812
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:814
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('POLYGON((25 0,25 5,30 0,25 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:816
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('POLYGON((0 0,15 25,35 0,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:818
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:820
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=315;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:822
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:827
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTIPOLYGON(((25 0,25 5,30 0,25 0)),((25 15,25 20,30 15,25 15)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:829
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,15 25,35 0,0 0),(5 0,15 25,25 0,15 5,5 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:831
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:833
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=315;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:835
SELECT MBRCOVEREDBY(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:837
SELECT MBRCOVEREDBY(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=115 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:848
SELECT MBRCOVEREDBY(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=115 and fid2=115;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:850
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:856
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_top,0),ST_GEOMFROMTEXT(@star_center,0));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:858
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_top,4145),ST_GEOMFROMTEXT(@star_center,4145));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:860
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_top,4326),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:862
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_top,4135),ST_GEOMFROMTEXT(@star_center,4135));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:871
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_top,-1),ST_GEOMFROMTEXT(@star_center,-1));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:874
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_top,-1024),ST_GEOMFROMTEXT(@star_center,-1024));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:877
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_top,4294967295000),ST_GEOMFROMTEXT(@star_center,4294967295000));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:883
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:886
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_top,4145),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:891
SELECT MBRCOVEREDBY(NULL,ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:893
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_of_elems),NULL);
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:895
SELECT MBRCOVEREDBY(g,NULL) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:897
SELECT MBRCOVEREDBY(NULL,NULL);
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:899
SELECT MBRCOVEREDBY(fid,NULL) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:902
SELECT MBRCOVEREDBY(fid,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:905
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_of_elems),fid) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:908
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT('POINT(a 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:911
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT('POINT(! 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:914
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT('POINT('!' 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:917
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT('POINT(12,34 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:920
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT('LINESTRING(a 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:923
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT('LINESTRING(0 0,! 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:926
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT('LINESTRING('!' 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:929
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT('LINESTRING(12,34 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:932
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT('POLYGON((a 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:935
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT('POLYGON((0 0,! 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:938
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT('POLYGON(('!' 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:941
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:944
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:947
SELECT MBRCOVEREDBY(,);
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:950
SELECT MBRCOVEREDBY(ST_GEOMFROMTEXT(@star_of_elems),);
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:953
SELECT MBRCOVEREDBY(,ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:1044
SELECT MBRCOVEREDBY(a.g, b.g) FROM t1 AS a JOIN t1 AS b;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:1046
SELECT MBRCOVEREDBY(ST_SRID(a.g, 4326), ST_SRID(b.g, 4326))
FROM t1 AS a JOIN t1 AS b;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:1060
SELECT MBRCOVEREDBY(
  ST_GEOMFROMTEXT('POINT(0 0)', 0),
  ST_GEOMFROMTEXT('POINT(0 0)', 0)
);
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:1066
SELECT MBRCOVEREDBY(
  ST_GEOMFROMTEXT('POINT(0 0)', 2000),
  ST_GEOMFROMTEXT('POINT(0 0)', 2000)
);
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:1072
SELECT MBRCOVEREDBY(
  ST_GEOMFROMTEXT('POINT(0 0)', 4326),
  ST_GEOMFROMTEXT('POINT(0 0)', 4326)
);
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:1096
SELECT MBRCoveredBy(@pt_lat_minus_91, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:1098
SELECT MBRCoveredBy(@pt_lat_plus_91, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:1100
SELECT MBRCoveredBy(@pt_long_minus_181, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:1102
SELECT MBRCoveredBy(@pt_long_plus_181, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:1131
SELECT id, ST_AsText(c)
  FROM t1 IGNORE INDEX(c_idx)
  WHERE MBRCoveredBy(c, @cart_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:1135
SELECT id, ST_AsText(c)
  FROM t1 FORCE INDEX(c_idx)
  WHERE MBRCoveredBy(c, @cart_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:1139
SELECT id, ST_AsText(c)
  FROM t1 IGNORE INDEX(c_idx)
  WHERE MBRCoveredBy(c, @cart_mpt)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:1143
SELECT id, ST_AsText(c)
  FROM t1 FORCE INDEX(c_idx)
  WHERE MBRCoveredBy(c, @cart_mpt)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:1149
SELECT id, ST_AsText(g)
  FROM t1 IGNORE INDEX(g_idx)
  WHERE MBRCoveredBy(g, @geo_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:1153
SELECT id, ST_AsText(g)
  FROM t1 FORCE INDEX(g_idx)
  WHERE MBRCoveredBy(g, @geo_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:1157
SELECT id, ST_AsText(g)
  FROM t1 IGNORE INDEX(g_idx)
  WHERE MBRCoveredBy(g, @geo_mpt)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_coveredby.test:1161
SELECT id, ST_AsText(g)
  FROM t1 FORCE INDEX(g_idx)
  WHERE MBRCoveredBy(g, @geo_mpt)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:213
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_center),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:215
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:217
SELECT MBRCOVERS(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=105;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:219
SELECT MBRCOVERS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:221
SELECT MBRCOVERS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POINT(10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:226
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_bottom_left),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:228
SELECT MBRCOVERS(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=106;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:230
SELECT MBRCOVERS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:232
SELECT MBRCOVERS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:234
SELECT MBRCOVERS(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:239
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:241
SELECT MBRCOVERS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:244
SELECT MBRCOVERS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:246
SELECT MBRCOVERS(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:248
SELECT MBRCOVERS(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0,20 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:250
SELECT MBRCOVERS(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:255
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:257
SELECT MBRCOVERS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:260
SELECT MBRCOVERS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:262
SELECT MBRCOVERS(ST_GEOMFROMTEXT('POINT(10 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0),(5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:264
SELECT MBRCOVERS(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:266
SELECT MBRCOVERS(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0),(5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:271
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:273
SELECT MBRCOVERS(g,ST_GEOMFROMTEXT(@star)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:275
SELECT MBRCOVERS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:277
SELECT MBRCOVERS(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:279
SELECT MBRCOVERS(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4))'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:281
SELECT MBRCOVERS(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:286
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:288
SELECT MBRCOVERS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:290
SELECT MBRCOVERS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:292
SELECT MBRCOVERS(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0)),((10 10,10 20,20 20,20 10,10 10)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:294
SELECT MBRCOVERS(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:299
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:301
SELECT MBRCOVERS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:303
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:305
SELECT MBRCOVERS(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:309
SELECT MBRCOVERS(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(5 5))'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:311
SELECT MBRCOVERS(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOINT(0 0,5 5,10 10),GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:313
SELECT MBRCOVERS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POLYGON((0 0,10 0,10 10,0 10,0 0))))'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:318
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:320
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:322
SELECT MBRCOVERS(g,ST_GEOMFROMTEXT(@star_bottom_left)) FROM gis_geometrycollection WHERE fid=108;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:327
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:329
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:331
SELECT MBRCOVERS(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=108;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:336
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:338
SELECT MBRCOVERS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:343
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:345
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:347
SELECT MBRCOVERS(g,ST_GEOMFROMTEXT(@star_lines_near_horizontal)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:352
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:354
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:356
SELECT MBRCOVERS(g,ST_GEOMFROMTEXT(@star_elem_horizontal)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:361
SELECT MBRCOVERS(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 30,30 25)'),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:363
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:365
SELECT MBRCOVERS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:370
SELECT MBRCOVERS(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 30,30 25)'),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:372
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:374
SELECT MBRCOVERS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:376
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:378
SELECT MBRCOVERS(ST_GEOMFROMTEXT('MULTIPOINT(5 5,10 10)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:383
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:385
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_bottom_left));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:387
SELECT MBRCOVERS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=110 and fid2=105;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:394
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:396
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:398
SELECT MBRCOVERS(g,ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)')) FROM gis_geometrycollection WHERE fid=111;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:405
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:407
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:409
SELECT MBRCOVERS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=111;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:414
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:416
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:418
SELECT MBRCOVERS(g,ST_GEOMFROMTEXT(@star_lines_near_horizontal)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:423
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT('POLYGON((11 15,19 15,19 10,11 15))'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:425
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:428
SELECT MBRCOVERS(g,ST_GEOMFROMTEXT('POLYGON((11 15,19 15,11 15))')) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:436
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT('MULTIPOLYGON(((11 15,19 15,11 15)),((25 0,0 15,25 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:438
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:441
SELECT MBRCOVERS(g,ST_GEOMFROMTEXT('MULTIPOLYGON(((11 15,19 15,11 15)),((25 0,0 15,25 0)))')) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:446
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems_3));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:448
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:450
SELECT MBRCOVERS(g,ST_GEOMFROMTEXT(@star_collection_elems_3)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:452
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:454
SELECT MBRCOVERS(ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:459
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:461
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:463
SELECT MBRCOVERS(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:468
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:470
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:472
SELECT MBRCOVERS(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:474
SELECT MBRCOVERS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=114 and fid2=108;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:479
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:481
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:483
SELECT MBRCOVERS(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:488
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT('MULTILINESTRING((0 5,15 25,0 15))'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:490
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:492
SELECT MBRCOVERS(g,ST_GEOMFROMTEXT('MULTILINESTRING((0 5,15 25,0 15))')) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:499
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:501
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:503
SELECT MBRCOVERS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:508
SELECT MBRCOVERS(ST_GEOMFROMTEXT('MULTILINESTRING((0 25,25 0,25 30))'),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:510
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:512
SELECT MBRCOVERS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:517
SELECT MBRCOVERS(ST_GEOMFROMTEXT('MULTILINESTRING((0 25,25 0,25 30))'),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:519
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:521
SELECT MBRCOVERS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:523
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:525
SELECT MBRCOVERS(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 10))'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:530
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:532
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:534
SELECT MBRCOVERS(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:539
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:541
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT('MULTIPOINT(0 0,30 25)'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:543
SELECT MBRCOVERS(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:548
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:550
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:552
SELECT MBRCOVERS(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:554
SELECT MBRCOVERS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=100 and fid2=111;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:559
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:561
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:563
SELECT MBRCOVERS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:568
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:570
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:572
SELECT MBRCOVERS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:577
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:579
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:581
SELECT MBRCOVERS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:586
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:588
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:590
SELECT MBRCOVERS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:592
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:594
SELECT MBRCOVERS(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0))'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:599
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:601
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('POINT(30 30)'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:603
SELECT MBRCOVERS(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:608
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:610
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTIPOINT(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:612
SELECT MBRCOVERS(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:617
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:619
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('LINESTRING(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:621
SELECT MBRCOVERS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:626
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:628
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTILINESTRING((0 30,30 30,0 35))'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:630
SELECT MBRCOVERS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:635
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:637
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:639
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('POLYGON((0 0,15 25,35 0,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:641
SELECT MBRCOVERS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:646
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:648
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,15 25,35 0,0 0),(5 0,15 25,25 0,15 5,5 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:650
SELECT MBRCOVERS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:652
SELECT MBRCOVERS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:659
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:661
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_collection_elems_3));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:663
SELECT MBRCOVERS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:665
SELECT MBRCOVERS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=215;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:667
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:669
SELECT MBRCOVERS(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 4,4 4,0 0)),((0 5,0 10,10 5,0 5)))'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:674
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:676
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('POINT(30 30)'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:678
SELECT MBRCOVERS(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:680
Select MBRCOVERS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(),POLYGON((0 0,0 10,10 10,10 0,0 0,0 0)))'),ST_GEOMFROMTEXT('POINT(100 100)'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:682
Select MBRCOVERS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0,0 0)),GEOMETRYCOLLECTION())'),ST_GEOMFROMTEXT('POINT(100 100)'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:687
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:689
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTIPOINT(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:691
SELECT MBRCOVERS(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:693
SELECT MBRCOVERS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,10 10,20 20),GEOMETRYCOLLECTION())'),ST_GEOMFROMTEXT('MULTIPOINT(5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:698
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:700
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('LINESTRING(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:702
SELECT MBRCOVERS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:704
SELECT MBRCOVERS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,10 10,20 20),GEOMETRYCOLLECTION())'),ST_GEOMFROMTEXT('LINESTRING(5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:709
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:711
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTILINESTRING((0 30,30 30,0 35))'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:713
SELECT MBRCOVERS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:718
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:720
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:722
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('POLYGON((0 0,15 25,35 0,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:724
SELECT MBRCOVERS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:729
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:731
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,15 25,35 0,0 0),(5 0,15 25,25 0,15 5,5 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:733
SELECT MBRCOVERS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:735
SELECT MBRCOVERS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=115 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:740
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:742
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_collection_elems_3));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:746
SELECT MBRCOVERS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=115 and fid2=215;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:752
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_top,0),ST_GEOMFROMTEXT(@star_center,0));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:754
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_top,4145),ST_GEOMFROMTEXT(@star_center,4145));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:756
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_top,4326),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:758
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_top,4135),ST_GEOMFROMTEXT(@star_center,4135));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:767
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_top,-1),ST_GEOMFROMTEXT(@star_center,-1));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:770
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_top,-1024),ST_GEOMFROMTEXT(@star_center,-1024));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:773
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_top,4294967295000),ST_GEOMFROMTEXT(@star_center,4294967295000));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:779
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:782
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_top,4145),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:787
SELECT MBRCOVERS(NULL,ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:789
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_of_elems),NULL);
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:791
SELECT MBRCOVERS(g,NULL) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:793
SELECT MBRCOVERS(NULL,NULL);
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:795
SELECT MBRCOVERS(fid,NULL) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:798
SELECT MBRCOVERS(fid,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:801
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_of_elems),fid) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:804
SELECT MBRCOVERS(ST_GEOMFROMTEXT('POINT(a 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:807
SELECT MBRCOVERS(ST_GEOMFROMTEXT('POINT(! 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:810
SELECT MBRCOVERS(ST_GEOMFROMTEXT('POINT('!' 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:813
SELECT MBRCOVERS(ST_GEOMFROMTEXT('POINT(12,34 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:816
SELECT MBRCOVERS(ST_GEOMFROMTEXT('LINESTRING(a 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:819
SELECT MBRCOVERS(ST_GEOMFROMTEXT('LINESTRING(0 0,! 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:822
SELECT MBRCOVERS(ST_GEOMFROMTEXT('LINESTRING('!' 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:825
SELECT MBRCOVERS(ST_GEOMFROMTEXT('LINESTRING(12,34 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:828
SELECT MBRCOVERS(ST_GEOMFROMTEXT('POLYGON((a 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:831
SELECT MBRCOVERS(ST_GEOMFROMTEXT('POLYGON((0 0,! 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:834
SELECT MBRCOVERS(ST_GEOMFROMTEXT('POLYGON(('!' 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:837
SELECT MBRCOVERS(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:840
SELECT MBRCOVERS(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:843
SELECT MBRCOVERS(,);
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:846
SELECT MBRCOVERS(ST_GEOMFROMTEXT(@star_of_elems),);
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:849
SELECT MBRCOVERS(,ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:940
SELECT MBRCOVERS(a.g, b.g) FROM t1 AS a JOIN t1 AS b;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:942
SELECT MBRCOVERS(ST_SRID(a.g, 4326), ST_SRID(b.g, 4326))
FROM t1 AS a JOIN t1 AS b;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:956
SELECT MBRCOVERS(
  ST_GEOMFROMTEXT('POINT(0 0)', 0),
  ST_GEOMFROMTEXT('POINT(0 0)', 0)
);
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:962
SELECT MBRCOVERS(
  ST_GEOMFROMTEXT('POINT(0 0)', 2000),
  ST_GEOMFROMTEXT('POINT(0 0)', 2000)
);
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:968
SELECT MBRCOVERS(
  ST_GEOMFROMTEXT('POINT(0 0)', 4326),
  ST_GEOMFROMTEXT('POINT(0 0)', 4326)
);
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:992
SELECT MBRCovers(@pt_lat_minus_91, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:994
SELECT MBRCovers(@pt_lat_plus_91, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:996
SELECT MBRCovers(@pt_long_minus_181, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:998
SELECT MBRCovers(@pt_long_plus_181, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:1027
SELECT id, ST_AsText(c)
  FROM t1 IGNORE INDEX(c_idx)
  WHERE MBRCovers(@cart_py, c)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:1031
SELECT id, ST_AsText(c)
  FROM t1 FORCE INDEX(c_idx)
  WHERE MBRCovers(@cart_py, c)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:1035
SELECT id, ST_AsText(c)
  FROM t1 IGNORE INDEX(c_idx)
  WHERE MBRCovers(@cart_mpt, c)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:1039
SELECT id, ST_AsText(c)
  FROM t1 FORCE INDEX(c_idx)
  WHERE MBRCovers(@cart_mpt, c)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:1045
SELECT id, ST_AsText(g)
  FROM t1 IGNORE INDEX(g_idx)
  WHERE MBRCovers(@geo_py, g)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:1049
SELECT id, ST_AsText(g)
  FROM t1 FORCE INDEX(g_idx)
  WHERE MBRCovers(@geo_py, g)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:1053
SELECT id, ST_AsText(g)
  FROM t1 IGNORE INDEX(g_idx)
  WHERE MBRCovers(@geo_mpt, g)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_covers.test:1057
SELECT id, ST_AsText(g)
  FROM t1 FORCE INDEX(g_idx)
  WHERE MBRCovers(@geo_mpt, g)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:216
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_center),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:218
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:220
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=105;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:222
SELECT ST_CROSSES(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:224
SELECT ST_CROSSES(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POINT(10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:229
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_bottom_left),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:231
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:233
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=106;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:235
SELECT ST_CROSSES(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:237
SELECT ST_CROSSES(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:239
SELECT ST_CROSSES(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:241
SELECT ST_CROSSES(ST_GEOMFROMTEXT('POINT(10 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:243
SELECT ST_CROSSES(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:248
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:250
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:252
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:254
SELECT ST_CROSSES(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:256
SELECT ST_CROSSES(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:258
SELECT ST_CROSSES(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0,20 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:260
SELECT ST_CROSSES(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:265
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:267
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:269
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:271
SELECT ST_CROSSES(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:273
SELECT ST_CROSSES(ST_GEOMFROMTEXT('POINT(10 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0),(5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:275
SELECT ST_CROSSES(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:277
SELECT ST_CROSSES(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0),(5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:282
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:284
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:286
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:288
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:290
SELECT ST_CROSSES(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:292
SELECT ST_CROSSES(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:294
SELECT ST_CROSSES(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4))'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:296
SELECT ST_CROSSES(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:301
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:303
SELECT ST_CROSSES(ST_GEOMFROMTEXT('POINT(-0.01 0)'),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:305
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:307
SELECT ST_CROSSES(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:309
SELECT ST_CROSSES(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0)),((10 10,10 20,20 20,20 10,10 10)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:311
SELECT ST_CROSSES(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:313
SELECT ST_CROSSES(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:318
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:320
SELECT ST_CROSSES(ST_GEOMFROMTEXT('POINT(-0.01 0)'),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:322
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:324
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:326
SELECT ST_CROSSES(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:328
SELECT ST_CROSSES(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(5 5))'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:330
SELECT ST_CROSSES(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOINT(0 0,5 5,10 10),GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:332
SELECT ST_CROSSES(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POLYGON((0 0,10 0,10 10,0 10,0 0))))'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:334
SELECT ST_CROSSES(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POLYGON((0 0,10 0,10 10,0 10,0 0))))'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:339
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:341
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:343
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_bottom_left)) FROM gis_geometrycollection WHERE fid=108;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:348
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:350
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:352
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=208;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:354
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=308;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:359
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:361
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:363
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=209;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:365
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=309;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:370
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:372
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:374
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_lines_near_horizontal)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:379
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:381
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:383
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_elem_horizontal)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:385
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_elem_horizontal)) FROM gis_geometrycollection WHERE fid=209;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:387
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_elem_horizontal)) FROM gis_geometrycollection WHERE fid=309;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:392
SELECT ST_CROSSES(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 30,30 25)'),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:394
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:396
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:398
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=209;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:400
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=309;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:405
SELECT ST_CROSSES(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 30,30 25)'),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:407
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:409
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:411
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=209;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:413
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=309;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:415
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:420
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:422
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_bottom_left));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:424
SELECT ST_CROSSES(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=110 and fid2=105;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:429
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:431
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:433
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)')) FROM gis_geometrycollection WHERE fid=111;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:435
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)')) FROM gis_geometrycollection WHERE fid=311;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:437
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)')) FROM gis_geometrycollection WHERE fid=411;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:442
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:444
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:446
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=111;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:448
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=311;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:450
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=411;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:455
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:457
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:459
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_lines_near_horizontal)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:464
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT('POLYGON((11 15,19 15,19 10,11 15))'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:466
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:468
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_elem_horizontal_2));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:470
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_elem_horizontal_3));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:472
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT('POLYGON((11 15,19 15,19 25,11 15,11 15))')) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:477
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT('MULTIPOLYGON(((11 15,19 15,19 25,11 15,11 15)),((25 0,0 15,25 10,25 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:479
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:481
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_of_elems_2));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:483
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_of_elems_3));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:485
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT('MULTIPOLYGON(((11 15,19 15,19 25,11 15,11 15)),((25 0,0 15,25 10,25 0)))')) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:490
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems_3));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:492
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:494
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems_2));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:498
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:500
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:505
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:507
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:509
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_center_2));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:511
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_center_3));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:513
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:518
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:520
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:522
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:524
SELECT ST_CROSSES(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=114 and fid2=108;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:529
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:531
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:533
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_horizontal_2));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:535
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_horizontal_3));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:537
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:542
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT('MULTILINESTRING((0 5,15 25,0 15))'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:544
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:546
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal_3));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:548
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT('MULTILINESTRING((0 5,15 25,0 15))')) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:550
SELECT ST_CROSSES(ST_GEOMFROMTEXT('LINESTRING(3 10, 1 5, 1 10, 3 4, 7 8, 6 10, 10 2)'), ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:555
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:557
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:559
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_horizontal_2));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:561
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_horizontal_3));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:563
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:572
SELECT ST_CROSSES(ST_GEOMFROMTEXT('MULTILINESTRING((0 25,25 0,25 30))'),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:574
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:576
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:581
SELECT ST_CROSSES(ST_GEOMFROMTEXT('MULTILINESTRING((0 25,25 0,25 30))'),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:583
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:585
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:587
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:592
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:594
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:596
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:598
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=200;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:600
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:602
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:607
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:609
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT('MULTIPOINT(0 0,30 25)'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:611
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:613
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:615
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:620
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:622
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:624
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:626
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:628
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:630
SELECT ST_CROSSES(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=100 and fid2=111;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:635
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:637
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:639
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:641
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:643
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:648
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:650
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:652
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:654
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:656
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:661
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:663
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:665
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:667
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:669
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:674
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:676
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:678
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:680
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:682
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:684
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:689
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:691
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('POINT(30 30)'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:693
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:695
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:700
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:702
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTIPOINT(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:704
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:706
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:711
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:713
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('LINESTRING(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:715
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:717
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:722
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:724
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTILINESTRING((0 30,30 30,0 35))'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:726
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:728
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:733
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:735
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:737
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('POLYGON((0 0,15 25,35 0,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:739
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:741
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=303;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:743
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:748
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:750
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,15 25,35 0,0 0),(5 0,15 25,25 0,15 5,5 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:752
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:754
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=303;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:756
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:758
SELECT ST_CROSSES(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:763
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:765
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_collection_elems_3));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:767
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:769
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=303;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:771
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:773
SELECT ST_CROSSES(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=115 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:775
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:780
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:782
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('POINT(30 30)'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:784
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:786
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:791
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:793
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTIPOINT(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:795
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:797
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:802
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:804
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('LINESTRING(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:806
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:808
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:813
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:815
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTILINESTRING((0 30,30 30,0 35))'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:817
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:819
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:824
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:826
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:828
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('POLYGON((0 0,15 25,35 0,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:830
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:832
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=315;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:834
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:839
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:841
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,15 25,35 0,0 0),(5 0,15 25,25 0,15 5,5 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:843
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:845
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=315;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:847
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:849
SELECT ST_CROSSES(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=115;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:854
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:856
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_collection_elems_3));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:858
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:860
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=315;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:862
SELECT ST_CROSSES(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:864
SELECT ST_CROSSES(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=115 and fid2=215;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:866
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:872
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_top,0),ST_GEOMFROMTEXT(@star_center,0));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:874
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_top,4145),ST_GEOMFROMTEXT(@star_center,4145));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:876
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_top,2000),ST_GEOMFROMTEXT(@star_center,2000));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:878
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_top,4326),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:887
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_top,-1),ST_GEOMFROMTEXT(@star_center,-1));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:890
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_top,-1024),ST_GEOMFROMTEXT(@star_center,-1024));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:893
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_top,4294967295000),ST_GEOMFROMTEXT(@star_center,4294967295000));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:899
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:902
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_top,4145),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:907
SELECT ST_CROSSES(NULL,ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:909
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_of_elems),NULL);
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:911
SELECT ST_CROSSES(g,NULL) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:913
SELECT ST_CROSSES(NULL,NULL);
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:915
SELECT ST_CROSSES(fid,NULL) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:918
SELECT ST_CROSSES(fid,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:921
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_of_elems),fid) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:924
SELECT ST_CROSSES(ST_GEOMFROMTEXT('POINT(a 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:927
SELECT ST_CROSSES(ST_GEOMFROMTEXT('POINT(! 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:930
SELECT ST_CROSSES(ST_GEOMFROMTEXT('POINT('!' 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:933
SELECT ST_CROSSES(ST_GEOMFROMTEXT('POINT(12,34 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:936
SELECT ST_CROSSES(ST_GEOMFROMTEXT('LINESTRING(a 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:939
SELECT ST_CROSSES(ST_GEOMFROMTEXT('LINESTRING(0 0,! 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:942
SELECT ST_CROSSES(ST_GEOMFROMTEXT('LINESTRING('!' 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:945
SELECT ST_CROSSES(ST_GEOMFROMTEXT('LINESTRING(12,34 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:948
SELECT ST_CROSSES(ST_GEOMFROMTEXT('POLYGON((a 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:951
SELECT ST_CROSSES(ST_GEOMFROMTEXT('POLYGON((0 0,! 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:954
SELECT ST_CROSSES(ST_GEOMFROMTEXT('POLYGON(('!' 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:957
SELECT ST_CROSSES(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:960
SELECT ST_CROSSES(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:963
SELECT ST_CROSSES(,);
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:966
SELECT ST_CROSSES(ST_GEOMFROMTEXT(@star_of_elems),);
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:969
SELECT ST_CROSSES(,ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:1060
SELECT ST_CROSSES(a.g, b.g) FROM t1 AS a JOIN t1 AS b;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:1062
SELECT ST_CROSSES(ST_SRID(a.g, 4326), ST_SRID(b.g, 4326))
FROM t1 AS a JOIN t1 AS b;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:1076
SELECT ST_CROSSES(
  ST_GEOMFROMTEXT('POINT(0 0)', 0),
  ST_GEOMFROMTEXT('POINT(0 0)', 0)
);
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:1082
SELECT ST_CROSSES(
  ST_GEOMFROMTEXT('POINT(0 0)', 2000),
  ST_GEOMFROMTEXT('POINT(0 0)', 2000)
);
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:1088
SELECT ST_CROSSES(
  ST_GEOMFROMTEXT('POINT(0 0)', 4326),
  ST_GEOMFROMTEXT('POINT(0 0)', 4326)
);
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:1112
SELECT ST_Crosses(@pt_lat_minus_91, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:1114
SELECT ST_Crosses(@pt_lat_plus_91, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:1116
SELECT ST_Crosses(@pt_long_minus_181, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:1118
SELECT ST_Crosses(@pt_long_plus_181, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:1128
INSERT INTO t1 (id, c) VALUES
  (0, ST_GeomFromText('LINESTRING(0 10, 10 10)')),
  (1, ST_GeomFromText('LINESTRING(0 10, 5 10)')),
  (2, ST_GeomFromText('LINESTRING(-10 10, 5 10)')),
  (3, ST_GeomFromText('LINESTRING(0 10.00001, 10 10.00001)')),
  (4, ST_GeomFromText('LINESTRING(0 9.99999, 10 9.99999)')),
  (5, ST_GeomFromText('LINESTRING(1 10, 2 10)')),
  (6, ST_GeomFromText('LINESTRING(2 0, 2 20)')),
  (7, ST_GeomFromText('LINESTRING(2 10, 8 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:1143
SELECT id, ST_AsText(c)
  FROM t1 IGNORE INDEX(c_idx)
  WHERE ST_Crosses(c, @cart_ls)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:1147
SELECT id, ST_AsText(c)
  FROM t1 FORCE INDEX(c_idx)
  WHERE ST_Crosses(c, @cart_ls)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:1153
SELECT id, ST_AsText(g)
  FROM t1 IGNORE INDEX(g_idx)
  WHERE ST_Crosses(g, @geo_ls)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:1157
SELECT id, ST_AsText(g)
  FROM t1 FORCE INDEX(g_idx)
  WHERE ST_Crosses(g, @geo_ls)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:1171
SELECT ST_Crosses(
  ST_GeomFromText('GEOMETRYCOLLECTION(POINT(0 1),POINT(0 10))'),
  ST_GeomFromText('GEOMETRYCOLLECTION(LINESTRING(0 0, 0 2),POINT(0 10))')
) AS res;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:1175
SELECT ST_Crosses(
  ST_GeomFromText('GEOMETRYCOLLECTION(POINT(0 1),POINT(0 10))', 4326),
  ST_GeomFromText('GEOMETRYCOLLECTION(LINESTRING(0 0, 0 2),POINT(0 10))', 4326)
) AS res;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:1181
SELECT ST_Crosses(
  ST_GeomFromText('GEOMETRYCOLLECTION(LINESTRING(0 0, 0 1), POINT(0 11))'),
  ST_GeomFromText('GEOMETRYCOLLECTION(LINESTRING(0 0, 0 2))')
) AS res;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:1185
SELECT ST_Crosses(
  ST_GeomFromText('GEOMETRYCOLLECTION(LINESTRING(0 0, 0 1), POINT(0 11))',
                  4326),
  ST_GeomFromText('GEOMETRYCOLLECTION(LINESTRING(0 0, 0 2))', 4326)
) AS res;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:1192
SELECT ST_Crosses(
  ST_GeomFromText('GEOMETRYCOLLECTION(POINT(0 11),LINESTRING(0 1, 0 3))'),
  ST_GeomFromText('GEOMETRYCOLLECTION(POINT(0 11),LINESTRING(0 0, 0 2))')
) AS res;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:1196
SELECT ST_Crosses(
  ST_GeomFromText('GEOMETRYCOLLECTION(POINT(0 11),LINESTRING(0 1, 0 3))', 4326),
  ST_GeomFromText('GEOMETRYCOLLECTION(POINT(0 11),LINESTRING(0 0, 0 2))', 4326)
) AS res;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:1203
SELECT ST_Crosses(
  ST_GeomFromText('GEOMETRYCOLLECTION(LINESTRING(5 0, 5 5, 10 5), POINT(7 3))'),
  ST_GeomFromText('POLYGON((6 0, 6 4, 9 4, 6 0))')
) AS res;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:1207
SELECT ST_Crosses(
  ST_GeomFromText('GEOMETRYCOLLECTION(LINESTRING(5 0, 5 5, 10 5), POINT(7 3))',
                  4326),
  ST_GeomFromText('POLYGON((6 0, 6 4, 9 4, 6 0))', 4326)
) AS res;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:1215
SELECT ST_Crosses(
  ST_GeomFromText('MULTIPOINT((1 1),(3 3))'),
  ST_GeomFromText('GEOMETRYCOLLECTION(MULTILINESTRING((0 0, 2 2),(1 1, 2 2)))')
) AS res;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:1219
SELECT ST_Crosses(
  ST_GeomFromText('MULTIPOINT((1 1),(3 3))', 4326),
  ST_GeomFromText('GEOMETRYCOLLECTION(MULTILINESTRING((0 0, 2 2),(1 1, 2 2)))',
                  4326)
) AS res;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:1227
SELECT ST_Crosses(
  ST_GeomFromText('MULTIPOINT((1 1),(3 3))'),
  ST_GeomFromText('MULTILINESTRING((0 0, 2 2),(1 1, 2 2))')
) AS res;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:1231
SELECT ST_Crosses(
  ST_GeomFromText('MULTIPOINT((1 1),(3 3))', 4326),
  ST_GeomFromText('MULTILINESTRING((0 0, 2 2),(1 1, 2 2))', 4326)
) AS res;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:1238
SELECT ST_Crosses(
  ST_GeomFromText('MULTIPOINT((1 1),(3 3))'),
  ST_GeomFromText('GEOMETRYCOLLECTION(LINESTRING(0 0, 2 2), '
                  'LINESTRING(1 1, 2 2))')
) AS res;
--#
-- source: suite/gis/t/spatial_testing_functions_crosses.test:1243
SELECT ST_Crosses(
  ST_GeomFromText('MULTIPOINT((1 1),(3 3))', 4326),
  ST_GeomFromText('GEOMETRYCOLLECTION(LINESTRING(0 0, 2 2), '
                  'LINESTRING(1 1, 2 2))', 4326)
) AS res;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:213
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:215
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_center),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:217
SELECT MBRDISJOINT(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:219
SELECT MBRDISJOINT(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:221
SELECT MBRDISJOINT(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POINT(10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:226
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_center),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:228
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_bottom_left),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:230
SELECT MBRDISJOINT(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=108;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:232
SELECT MBRDISJOINT(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:234
SELECT MBRDISJOINT(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:236
SELECT MBRDISJOINT(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:238
SELECT MBRDISJOINT(ST_GEOMFROMTEXT('POINT(10 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:240
SELECT MBRDISJOINT(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:245
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_bottom_left),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:247
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:249
SELECT MBRDISJOINT(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:251
SELECT MBRDISJOINT(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:253
SELECT MBRDISJOINT(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:255
SELECT MBRDISJOINT(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0,20 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:257
SELECT MBRDISJOINT(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:262
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_center),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:264
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:266
SELECT MBRDISJOINT(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:268
SELECT MBRDISJOINT(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:270
SELECT MBRDISJOINT(ST_GEOMFROMTEXT('POINT(10 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0),(5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:272
SELECT MBRDISJOINT(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:274
SELECT MBRDISJOINT(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0),(5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:279
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_top_3),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:281
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:283
SELECT MBRDISJOINT(g,ST_GEOMFROMTEXT(@star)) FROM gis_geometrycollection WHERE fid=404;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:285
SELECT MBRDISJOINT(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:287
SELECT MBRDISJOINT(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:289
SELECT MBRDISJOINT(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4))'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:291
SELECT MBRDISJOINT(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:296
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:298
SELECT MBRDISJOINT(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:300
SELECT MBRDISJOINT(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:302
SELECT MBRDISJOINT(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0)),((10 10,10 20,20 20,20 10,10 10)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:304
SELECT MBRDISJOINT(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:306
SELECT MBRDISJOINT(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:311
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:313
SELECT MBRDISJOINT(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:315
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:317
SELECT MBRDISJOINT(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:319
SELECT MBRDISJOINT(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(5 5))'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:321
SELECT MBRDISJOINT(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOINT(0 0,5 5,10 10),GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:323
SELECT MBRDISJOINT(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POLYGON((0 0,10 0,10 10,0 10,0 0))))'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:325
SELECT MBRDISJOINT(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POLYGON((0 0,10 0,10 10,0 10,0 0))))'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:330
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:332
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:334
SELECT MBRDISJOINT(g,ST_GEOMFROMTEXT(@star_bottom_left)) FROM gis_geometrycollection WHERE fid=108;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:339
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_all_points_3),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:341
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:343
SELECT MBRDISJOINT(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=408;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:348
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:350
SELECT MBRDISJOINT(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=409;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:355
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:357
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:359
SELECT MBRDISJOINT(g,ST_GEOMFROMTEXT(@star_lines_near_horizontal)) FROM gis_geometrycollection WHERE fid=409;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:364
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:366
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:368
SELECT MBRDISJOINT(g,ST_GEOMFROMTEXT(@star_elem_horizontal)) FROM gis_geometrycollection WHERE fid=401;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:373
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_of_elems_3),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:375
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:377
SELECT MBRDISJOINT(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:383
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_of_elems_3),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:385
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:387
SELECT MBRDISJOINT(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:390
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_of_elems_3),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:395
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_bottom_left));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:397
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:399
SELECT MBRDISJOINT(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=110 and fid2=105;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:404
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_all_points_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:406
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:408
SELECT MBRDISJOINT(g,ST_GEOMFROMTEXT(@star_all_points_3)) FROM gis_geometrycollection WHERE fid=111;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:413
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:415
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:417
SELECT MBRDISJOINT(g,ST_GEOMFROMTEXT(@star_top_to_center_3)) FROM gis_geometrycollection WHERE fid=111;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:422
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:424
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_line_horizontal_3),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:426
SELECT MBRDISJOINT(g,ST_GEOMFROMTEXT(@star_lines_near_horizontal_3)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:431
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:433
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:435
SELECT MBRDISJOINT(g,ST_GEOMFROMTEXT(@star_elem_vertical_3)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:440
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_of_elems_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:442
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:444
SELECT MBRDISJOINT(g,ST_GEOMFROMTEXT(@star_of_elems_3)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:449
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:451
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:453
SELECT MBRDISJOINT(g,ST_GEOMFROMTEXT(@star_collection_elems_3)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:455
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:460
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:462
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:464
SELECT MBRDISJOINT(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:469
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_bottom_points_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:471
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:473
SELECT MBRDISJOINT(g,ST_GEOMFROMTEXT(@star_bottom_points_3)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:475
SELECT MBRDISJOINT(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=114 and fid2=108;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:480
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:482
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:484
SELECT MBRDISJOINT(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:489
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_near_vertical_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:491
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:493
SELECT MBRDISJOINT(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:495
SELECT MBRDISJOINT(g,ST_GEOMFROMTEXT(@star_line_vertical_3)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:500
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_verticali_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:502
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:504
SELECT MBRDISJOINT(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:509
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_elems_vertical_3),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:511
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:513
SELECT MBRDISJOINT(g,ST_GEOMFROMTEXT(@star_of_elems_3)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:518
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_elems_vertical_3),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:520
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:522
SELECT MBRDISJOINT(g,ST_GEOMFROMTEXT(@star_collection_elems_3)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:524
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:529
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:531
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:533
SELECT MBRDISJOINT(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:538
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_all_points_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:540
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT('MULTIPOINT(0 0,30 25)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:542
SELECT MBRDISJOINT(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:547
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_line_vertical_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:549
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:551
SELECT MBRDISJOINT(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:553
SELECT MBRDISJOINT(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=100 and fid2=111;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:558
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_3),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:560
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:562
SELECT MBRDISJOINT(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:567
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:569
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:571
SELECT MBRDISJOINT(g,ST_GEOMFROMTEXT(@star_elem_vertical_3)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:576
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_of_elems_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:578
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:580
SELECT MBRDISJOINT(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:585
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_collection_elems_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:587
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:589
SELECT MBRDISJOINT(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:591
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:596
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:598
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_top_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:600
SELECT MBRDISJOINT(g,ST_GEOMFROMTEXT(@star_top_3)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:605
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_bottom_points_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:607
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:609
SELECT MBRDISJOINT(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:614
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_top_to_center_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:616
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:618
SELECT MBRDISJOINT(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:623
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_lines_near_vertical_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:625
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTILINESTRING((0 30,30 30,0 35))'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:627
SELECT MBRDISJOINT(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:632
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:634
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:636
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('POLYGON((0 0,15 25,35 0,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:638
SELECT MBRDISJOINT(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:643
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_of_elems_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:645
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:649
SELECT MBRDISJOINT(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:654
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_collection_elems_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:656
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:660
SELECT MBRDISJOINT(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=115;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:662
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:667
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:669
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_top_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:671
SELECT MBRDISJOINT(g,ST_GEOMFROMTEXT(@star_top_3)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:676
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_bottom_points_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:678
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:680
SELECT MBRDISJOINT(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:685
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_top_to_center_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:687
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:689
SELECT MBRDISJOINT(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:694
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_lines_near_vertical_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:696
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTILINESTRING((0 30,30 30,0 35))'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:698
SELECT MBRDISJOINT(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:703
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:705
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:707
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('POLYGON((0 0,15 25,35 0,0 0,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:709
SELECT MBRDISJOINT(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:714
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_of_elems_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:716
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:718
SELECT MBRDISJOINT(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:725
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_collection_elems_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:727
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:733
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:742
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:744
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_center),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:746
SELECT ST_DISJOINT(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:748
SELECT ST_DISJOINT(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:750
SELECT ST_DISJOINT(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POINT(10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:755
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_center),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:757
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_bottom_left),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:759
SELECT ST_DISJOINT(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=108;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:761
SELECT ST_DISJOINT(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:763
SELECT ST_DISJOINT(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:765
SELECT ST_DISJOINT(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:767
SELECT ST_DISJOINT(ST_GEOMFROMTEXT('POINT(10 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:769
SELECT ST_DISJOINT(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:774
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_bottom_left),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:776
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:778
SELECT ST_DISJOINT(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:780
SELECT ST_DISJOINT(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:782
SELECT ST_DISJOINT(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:784
SELECT ST_DISJOINT(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0,20 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:786
SELECT ST_DISJOINT(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:791
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_center),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:793
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:795
SELECT ST_DISJOINT(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:797
SELECT ST_DISJOINT(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:799
SELECT ST_DISJOINT(ST_GEOMFROMTEXT('POINT(10 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0),(5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:801
SELECT ST_DISJOINT(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:803
SELECT ST_DISJOINT(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0),(5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:808
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_top_3),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:810
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:812
SELECT ST_DISJOINT(g,ST_GEOMFROMTEXT(@star)) FROM gis_geometrycollection WHERE fid=404;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:814
SELECT ST_DISJOINT(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:816
SELECT ST_DISJOINT(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:818
SELECT ST_DISJOINT(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4))'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:820
SELECT ST_DISJOINT(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:825
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:827
SELECT ST_DISJOINT(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:829
SELECT ST_DISJOINT(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:831
SELECT ST_DISJOINT(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0)),((10 10,10 20,20 20,20 10,10 10)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:833
SELECT ST_DISJOINT(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:835
SELECT ST_DISJOINT(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:840
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:842
SELECT ST_DISJOINT(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:844
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:846
SELECT ST_DISJOINT(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:848
SELECT ST_DISJOINT(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(5 5))'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:850
SELECT ST_DISJOINT(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOINT(0 0,5 5,10 10),GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:852
SELECT ST_DISJOINT(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POLYGON((0 0,10 0,10 10,0 10,0 0))))'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:854
SELECT ST_DISJOINT(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POLYGON((0 0,10 0,10 10,0 10,0 0))))'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:859
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:861
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:863
SELECT ST_DISJOINT(g,ST_GEOMFROMTEXT(@star_bottom_left)) FROM gis_geometrycollection WHERE fid=108;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:868
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_all_points_3),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:870
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:872
SELECT ST_DISJOINT(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=408;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:877
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:879
SELECT ST_DISJOINT(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=409;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:884
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:886
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:888
SELECT ST_DISJOINT(g,ST_GEOMFROMTEXT(@star_lines_near_horizontal)) FROM gis_geometrycollection WHERE fid=409;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:893
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:895
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:897
SELECT ST_DISJOINT(g,ST_GEOMFROMTEXT(@star_elem_horizontal)) FROM gis_geometrycollection WHERE fid=401;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:902
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_of_elems_3),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:904
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:906
SELECT ST_DISJOINT(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:911
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_of_elems_3),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:913
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:915
SELECT ST_DISJOINT(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:917
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_of_elems_3),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:922
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_bottom_left));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:924
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:926
SELECT ST_DISJOINT(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=110 and fid2=105;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:931
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_all_points_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:933
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:935
SELECT ST_DISJOINT(g,ST_GEOMFROMTEXT(@star_all_points_3)) FROM gis_geometrycollection WHERE fid=111;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:940
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:942
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:944
SELECT ST_DISJOINT(g,ST_GEOMFROMTEXT(@star_top_to_center_3)) FROM gis_geometrycollection WHERE fid=111;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:953
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:955
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_line_horizontal_3),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:957
SELECT ST_DISJOINT(g,ST_GEOMFROMTEXT(@star_lines_near_horizontal_3)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:962
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:964
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:966
SELECT ST_DISJOINT(g,ST_GEOMFROMTEXT(@star_elem_vertical_3)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:971
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_of_elems_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:973
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:975
SELECT ST_DISJOINT(g,ST_GEOMFROMTEXT(@star_of_elems_3)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:980
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:982
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:984
SELECT ST_DISJOINT(g,ST_GEOMFROMTEXT(@star_collection_elems_3)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:986
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:991
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:993
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:995
SELECT ST_DISJOINT(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1000
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_bottom_points_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1002
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1004
SELECT ST_DISJOINT(g,ST_GEOMFROMTEXT(@star_bottom_points_3)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1006
SELECT ST_DISJOINT(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=114 and fid2=108;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1011
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1013
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1015
SELECT ST_DISJOINT(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1020
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_near_vertical_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1022
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1024
SELECT ST_DISJOINT(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1026
SELECT ST_DISJOINT(g,ST_GEOMFROMTEXT(@star_line_vertical_3)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1031
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_verticali_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1033
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1035
SELECT ST_DISJOINT(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1040
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_elems_vertical_3),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1042
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1044
SELECT ST_DISJOINT(g,ST_GEOMFROMTEXT(@star_of_elems_3)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1049
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_elems_vertical_3),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1051
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1053
SELECT ST_DISJOINT(g,ST_GEOMFROMTEXT(@star_collection_elems_3)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1055
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_elems_vertical_3),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1060
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1062
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1064
SELECT ST_DISJOINT(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1069
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_all_points_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1071
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT('MULTIPOINT(0 0,30 25)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1073
SELECT ST_DISJOINT(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1078
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_line_vertical_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1080
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1082
SELECT ST_DISJOINT(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1084
SELECT ST_DISJOINT(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=100 and fid2=111;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1089
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_3),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1091
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1093
SELECT ST_DISJOINT(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1098
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1100
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1102
SELECT ST_DISJOINT(g,ST_GEOMFROMTEXT(@star_elem_vertical_3)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1107
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_of_elems_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1109
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1111
SELECT ST_DISJOINT(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1116
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_collection_elems_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1118
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1120
SELECT ST_DISJOINT(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1122
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1127
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1129
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_top_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1131
SELECT ST_DISJOINT(g,ST_GEOMFROMTEXT(@star_top_3)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1136
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_bottom_points_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1138
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1140
SELECT ST_DISJOINT(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1145
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_top_to_center_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1147
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1149
SELECT ST_DISJOINT(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1154
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_lines_near_vertical_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1156
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTILINESTRING((0 30,30 30,0 35))'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1158
SELECT ST_DISJOINT(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1163
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1165
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1167
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('POLYGON((0 0,15 25,35 0,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1169
SELECT ST_DISJOINT(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1174
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_of_elems_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1176
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1180
SELECT ST_DISJOINT(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1185
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_collection_elems_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1187
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1191
SELECT ST_DISJOINT(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=115;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1196
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1198
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_top_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1200
SELECT ST_DISJOINT(g,ST_GEOMFROMTEXT(@star_top_3)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1205
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_bottom_points_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1207
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1209
SELECT ST_DISJOINT(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1214
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_top_to_center_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1216
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1218
SELECT ST_DISJOINT(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1223
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_lines_near_vertical_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1225
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTILINESTRING((0 30,30 30,0 35))'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1227
SELECT ST_DISJOINT(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1232
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1234
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1236
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('POLYGON((0 0,15 25,35 0,0 0,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1238
SELECT ST_DISJOINT(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1243
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_of_elems_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1245
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1247
SELECT ST_DISJOINT(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1254
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_collection_elems_3));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1256
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1262
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1271
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_top,0),ST_GEOMFROMTEXT(@star_center,0));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1273
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_top,4145),ST_GEOMFROMTEXT(@star_center,4145));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1275
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_top,4326),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1277
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_top,4135),ST_GEOMFROMTEXT(@star_center,4135));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1286
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_top,-1),ST_GEOMFROMTEXT(@star_center,-1));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1289
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_top,-1024),ST_GEOMFROMTEXT(@star_center,-1024));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1292
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_top,4294967295000),ST_GEOMFROMTEXT(@star_center,4294967295000));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1297
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_top,0),ST_GEOMFROMTEXT(@star_center,0));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1299
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_top,4145),ST_GEOMFROMTEXT(@star_center,4145));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1301
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_top,4326),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1303
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_top,4135),ST_GEOMFROMTEXT(@star_center,4135));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1312
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_top,-1),ST_GEOMFROMTEXT(@star_center,-1));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1315
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_top,-1024),ST_GEOMFROMTEXT(@star_center,-1024));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1318
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_top,4294967295000),ST_GEOMFROMTEXT(@star_center,4294967295000));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1328
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1331
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_top,4145),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1336
SELECT ST_DISJOINT(NULL,ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1338
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_of_elems),NULL);
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1340
SELECT ST_DISJOINT(g,NULL) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1342
SELECT ST_DISJOINT(NULL,NULL);
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1344
SELECT ST_DISJOINT(fid,NULL) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1347
SELECT ST_DISJOINT(fid,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1350
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_of_elems),fid) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1353
SELECT ST_DISJOINT(ST_GEOMFROMTEXT('POINT(a 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1356
SELECT ST_DISJOINT(ST_GEOMFROMTEXT('POINT(! 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1359
SELECT ST_DISJOINT(ST_GEOMFROMTEXT('POINT('!' 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1362
SELECT ST_DISJOINT(ST_GEOMFROMTEXT('POINT(12,34 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1365
SELECT ST_DISJOINT(ST_GEOMFROMTEXT('LINESTRING(a 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1368
SELECT ST_DISJOINT(ST_GEOMFROMTEXT('LINESTRING(0 0,! 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1371
SELECT ST_DISJOINT(ST_GEOMFROMTEXT('LINESTRING('!' 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1374
SELECT ST_DISJOINT(ST_GEOMFROMTEXT('LINESTRING(12,34 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1377
SELECT ST_DISJOINT(ST_GEOMFROMTEXT('POLYGON((a 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1380
SELECT ST_DISJOINT(ST_GEOMFROMTEXT('POLYGON((0 0,! 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1383
SELECT ST_DISJOINT(ST_GEOMFROMTEXT('POLYGON(('!' 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1386
SELECT ST_DISJOINT(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1389
SELECT ST_DISJOINT(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1392
SELECT ST_DISJOINT(,);
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1395
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star_of_elems),);
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1398
SELECT ST_DISJOINT(,ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1404
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1407
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_top,4145),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1412
SELECT MBRDISJOINT(NULL,ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1414
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_of_elems),NULL);
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1416
SELECT MBRDISJOINT(g,NULL) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1418
SELECT MBRDISJOINT(NULL,NULL);
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1420
SELECT MBRDISJOINT(fid,NULL) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1423
SELECT MBRDISJOINT(fid,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1426
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_of_elems),fid) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1429
SELECT MBRDISJOINT(ST_GEOMFROMTEXT('POINT(a 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1432
SELECT MBRDISJOINT(ST_GEOMFROMTEXT('POINT(! 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1435
SELECT MBRDISJOINT(ST_GEOMFROMTEXT('POINT('!' 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1438
SELECT MBRDISJOINT(ST_GEOMFROMTEXT('POINT(12,34 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1441
SELECT MBRDISJOINT(ST_GEOMFROMTEXT('LINESTRING(a 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1444
SELECT MBRDISJOINT(ST_GEOMFROMTEXT('LINESTRING(0 0,! 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1447
SELECT MBRDISJOINT(ST_GEOMFROMTEXT('LINESTRING('!' 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1450
SELECT MBRDISJOINT(ST_GEOMFROMTEXT('LINESTRING(12,34 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1453
SELECT MBRDISJOINT(ST_GEOMFROMTEXT('POLYGON((a 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1456
SELECT MBRDISJOINT(ST_GEOMFROMTEXT('POLYGON((0 0,! 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1459
SELECT MBRDISJOINT(ST_GEOMFROMTEXT('POLYGON(('!' 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1462
SELECT MBRDISJOINT(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1465
SELECT MBRDISJOINT(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1468
SELECT MBRDISJOINT(,);
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1471
SELECT MBRDISJOINT(ST_GEOMFROMTEXT(@star_of_elems),);
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1474
SELECT MBRDISJOINT(,ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1565
SELECT ST_DISJOINT(a.g, b.g) FROM t1 AS a JOIN t1 AS b;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1566
SELECT MBRDISJOINT(a.g, b.g) FROM t1 AS a JOIN t1 AS b;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1568
SELECT ST_DISJOINT(ST_SRID(a.g, 4326), ST_SRID(b.g, 4326))
FROM t1 AS a JOIN t1 AS b;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1570
SELECT MBRDISJOINT(ST_SRID(a.g, 4326), ST_SRID(b.g, 4326))
FROM t1 AS a JOIN t1 AS b;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1584
SELECT ST_DISJOINT(
  ST_GEOMFROMTEXT('POINT(0 0)', 0),
  ST_GEOMFROMTEXT('POINT(0 0)', 0)
);
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1588
SELECT MBRDISJOINT(
  ST_GEOMFROMTEXT('POINT(0 0)', 0),
  ST_GEOMFROMTEXT('POINT(0 0)', 0)
);
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1594
SELECT ST_DISJOINT(
  ST_GEOMFROMTEXT('POINT(0 0)', 2000),
  ST_GEOMFROMTEXT('POINT(0 0)', 2000)
);
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1598
SELECT MBRDISJOINT(
  ST_GEOMFROMTEXT('POINT(0 0)', 2000),
  ST_GEOMFROMTEXT('POINT(0 0)', 2000)
);
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1604
SELECT ST_DISJOINT(
  ST_GEOMFROMTEXT('POINT(0 0)', 4326),
  ST_GEOMFROMTEXT('POINT(0 0)', 4326)
);
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1608
SELECT MBRDISJOINT(
  ST_GEOMFROMTEXT('POINT(0 0)', 4326),
  ST_GEOMFROMTEXT('POINT(0 0)', 4326)
);
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1632
SELECT ST_Disjoint(@pt_lat_minus_91, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1634
SELECT ST_Disjoint(@pt_lat_plus_91, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1636
SELECT ST_Disjoint(@pt_long_minus_181, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1638
SELECT ST_Disjoint(@pt_long_plus_181, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1640
SELECT MBRDisjoint(@pt_lat_minus_91, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1642
SELECT MBRDisjoint(@pt_lat_plus_91, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1644
SELECT MBRDisjoint(@pt_long_minus_181, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1646
SELECT MBRDisjoint(@pt_long_plus_181, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1675
SELECT id, ST_AsText(c)
  FROM t1 IGNORE INDEX(c_idx)
  WHERE ST_Disjoint(c, @cart_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1679
SELECT id, ST_AsText(c)
  FROM t1 FORCE INDEX(c_idx)
  WHERE ST_Disjoint(c, @cart_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1685
SELECT id, ST_AsText(g)
  FROM t1 IGNORE INDEX(g_idx)
  WHERE ST_Disjoint(g, @geo_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1689
SELECT id, ST_AsText(g)
  FROM t1 FORCE INDEX(g_idx)
  WHERE ST_Disjoint(g, @geo_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1695
SELECT id, ST_AsText(c)
  FROM t1 IGNORE INDEX(c_idx)
  WHERE MBRDisjoint(c, @cart_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1699
SELECT id, ST_AsText(c)
  FROM t1 FORCE INDEX(c_idx)
  WHERE MBRDisjoint(c, @cart_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1703
SELECT id, ST_AsText(c)
  FROM t1 IGNORE INDEX(c_idx)
  WHERE MBRDisjoint(c, @cart_mpt)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1707
SELECT id, ST_AsText(c)
  FROM t1 FORCE INDEX(c_idx)
  WHERE MBRDisjoint(c, @cart_mpt)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1713
SELECT id, ST_AsText(g)
  FROM t1 IGNORE INDEX(g_idx)
  WHERE MBRDisjoint(g, @geo_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1717
SELECT id, ST_AsText(g)
  FROM t1 FORCE INDEX(g_idx)
  WHERE MBRDisjoint(g, @geo_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1721
SELECT id, ST_AsText(g)
  FROM t1 IGNORE INDEX(g_idx)
  WHERE MBRDisjoint(g, @geo_mpt)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_disjoint.test:1725
SELECT id, ST_AsText(g)
  FROM t1 FORCE INDEX(g_idx)
  WHERE MBRDisjoint(g, @geo_mpt)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:195
INSERT INTO gis_geometrycollection VALUES
 (1100,ST_GEOMFROMTEXT(@star, 4326)),
 (1101,ST_GEOMFROMTEXT(@star_elem_vertical, 4326)),
 (1102,ST_GEOMFROMTEXT(@star_elem_horizontal, 4326)),
 (1103,ST_GEOMFROMTEXT(@star_of_elems, 4326)),
 (1104,ST_GEOMFROMTEXT(@star_top, 4326)),
 (1105,ST_GEOMFROMTEXT(@star_center, 4326)),
 (1106,ST_GEOMFROMTEXT(@star_bottom_left, 4326)),
 (1107,ST_GEOMFROMTEXT(@star_bottom_right, 4326)),
 (1108,ST_GEOMFROMTEXT(@star_bottom_points, 4326)),
 (1109,ST_GEOMFROMTEXT(@star_all_points, 4326)),
 (1110,ST_GEOMFROMTEXT(@star_line_horizontal, 4326)),
 (1111,ST_GEOMFROMTEXT(@star_line_vertical, 4326)),
 (1112,ST_GEOMFROMTEXT(@star_top_to_center, 4326)),
 (1113,ST_GEOMFROMTEXT(@star_lines_near_horizontal, 4326)),
 (1114,ST_GEOMFROMTEXT(@star_lines_near_vertical, 4326));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:233
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_top_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:235
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:237
SELECT MBREQUALS(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=105;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:241
SELECT MBREQUALS(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=204;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:243
SELECT MBREQUALS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=104 and fid2=204;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:245
SELECT MBREQUALS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:247
SELECT MBREQUALS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POINT(10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:252
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_center),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:254
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_bottom_left),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:256
SELECT MBREQUALS(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=108;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:258
SELECT MBREQUALS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:260
SELECT MBREQUALS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:262
SELECT MBREQUALS(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:264
SELECT MBREQUALS(ST_GEOMFROMTEXT('POINT(10 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:266
SELECT MBREQUALS(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:271
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_bottom_left),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:273
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:275
SELECT MBREQUALS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:278
SELECT MBREQUALS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:280
SELECT MBREQUALS(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:282
SELECT MBREQUALS(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0,20 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:284
SELECT MBREQUALS(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:289
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_center),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:291
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:293
SELECT MBREQUALS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:296
SELECT MBREQUALS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:298
SELECT MBREQUALS(ST_GEOMFROMTEXT('POINT(10 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0),(5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:300
SELECT MBREQUALS(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:302
SELECT MBREQUALS(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0),(5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:307
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_top_3),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:309
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:311
SELECT MBREQUALS(g,ST_GEOMFROMTEXT(@star)) FROM gis_geometrycollection WHERE fid=404;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:314
SELECT MBREQUALS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POLYGON((0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:316
SELECT MBREQUALS(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:318
SELECT MBREQUALS(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4))'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:320
SELECT MBREQUALS(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:325
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:327
SELECT MBREQUALS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:330
SELECT MBREQUALS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:332
SELECT MBREQUALS(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0)),((10 10,10 20,20 20,20 10,10 10)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:334
SELECT MBREQUALS(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:336
SELECT MBREQUALS(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:341
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:343
SELECT MBREQUALS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:345
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:347
SELECT MBREQUALS(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:349
SELECT MBREQUALS(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(5 5))'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:351
SELECT MBREQUALS(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOINT(0 0,5 5,10 10),GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:353
SELECT MBREQUALS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POLYGON((0 0,10 0,10 10,0 10,0 0))))'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:355
SELECT MBREQUALS(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POLYGON((0 0,10 0,10 10,0 10,0 0))))'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:360
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:364
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:368
SELECT MBREQUALS(g,ST_GEOMFROMTEXT(@star_bottom_left)) FROM gis_geometrycollection WHERE fid=108;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:373
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_all_points_1),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:375
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:377
SELECT MBREQUALS(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=208;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:379
SELECT MBREQUALS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=108 and fid2=208;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:384
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:386
SELECT MBREQUALS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=212;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:391
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:393
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:395
SELECT MBREQUALS(g,ST_GEOMFROMTEXT(@star_lines_near_horizontal)) FROM gis_geometrycollection WHERE fid=209;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:400
SELECT MBREQUALS(ST_GEOMFROMTEXT('MULTIPOINT(5 0,7 10,0 15,10 15,15 25,20 15,30 15,22 10,25 0,15 5)'),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:402
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:404
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:406
SELECT MBREQUALS(g,ST_GEOMFROMTEXT(@star_elem_horizontal)) FROM gis_geometrycollection WHERE fid=209;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:411
SELECT MBREQUALS(ST_GEOMFROMTEXT('MULTIPOINT(5 0,7 10,0 15,10 15,15 25,20 15,30 15,22 10,25 0,15 5)'),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:413
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:415
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_of_elems_2));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:417
SELECT MBREQUALS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=209;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:422
SELECT MBREQUALS(ST_GEOMFROMTEXT('MULTIPOINT(5 0,7 10,0 15,10 15,15 25,20 15,30 15,22 10,25 0,15 5)'),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:424
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:426
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_collection_elems_2));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:428
SELECT MBREQUALS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=209;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:430
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:435
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_bottom_left));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:437
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:439
SELECT MBREQUALS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=110 and fid2=105;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:444
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_all_points_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:446
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:448
SELECT MBREQUALS(g,ST_GEOMFROMTEXT(@star_all_points_1)) FROM gis_geometrycollection WHERE fid=111;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:453
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:455
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_line_vertical_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:457
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:459
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:461
SELECT MBREQUALS(g,ST_GEOMFROMTEXT(@star_top_to_center_3)) FROM gis_geometrycollection WHERE fid=111;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:463
SELECT MBREQUALS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=110 and fid2=210;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:468
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:470
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_line_horizontal_1),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:472
SELECT MBREQUALS(g,ST_GEOMFROMTEXT(@star_lines_near_horizontal_3)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:477
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:479
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:481
SELECT MBREQUALS(g,ST_GEOMFROMTEXT(@star_elem_vertical_1)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:486
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_of_elems_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:488
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:490
SELECT MBREQUALS(g,ST_GEOMFROMTEXT(@star_of_elems_1)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:495
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:497
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:499
SELECT MBREQUALS(g,ST_GEOMFROMTEXT(@star_collection_elems_1)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:501
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:506
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:508
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:510
SELECT MBREQUALS(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:515
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_bottom_points_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:517
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:519
SELECT MBREQUALS(g,ST_GEOMFROMTEXT(@star_bottom_points_1)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:521
SELECT MBREQUALS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=114 and fid2=108;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:526
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:528
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:530
SELECT MBREQUALS(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:535
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_near_vertical_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:537
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:539
SELECT MBREQUALS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:541
SELECT MBREQUALS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=114 and fid2=214;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:546
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_verticali_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:548
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:550
SELECT MBREQUALS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:555
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_elems_vertical_1),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:557
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:559
SELECT MBREQUALS(g,ST_GEOMFROMTEXT(@star_of_elems_1)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:564
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_elems_vertical_1),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:566
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:568
SELECT MBREQUALS(g,ST_GEOMFROMTEXT(@star_collection_elems_1)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:570
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_elems_vertical_1),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:575
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:577
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:579
SELECT MBREQUALS(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:584
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT('MULTIPOINT(5 0,7 10,0 15,10 15,15 25,20 15,30 15,22 10,25 0,15 5)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:586
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_all_points_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:588
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT('MULTIPOINT(0 0,30 25)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:590
SELECT MBREQUALS(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:595
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_line_vertical_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:597
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:599
SELECT MBREQUALS(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=200;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:601
SELECT MBREQUALS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=100 and fid2=111;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:606
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_elem_hporizontal),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:608
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:610
SELECT MBREQUALS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=200;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:615
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:617
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:619
SELECT MBREQUALS(ST_GEOMFROMTEXT('POLYGON((0 0, 1 0, 0 1, 0 0))'),ST_GEOMFROMTEXT('POLYGON((0 0, 1 0, 0 0,0 1, 0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:621
SELECT MBREQUALS(g,ST_GEOMFROMTEXT(@star_1)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:623
SELECT MBREQUALS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=100 and fid2=200;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:628
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_of_elems_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:630
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:632
SELECT MBREQUALS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:637
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_collection_elems_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:639
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:641
SELECT MBREQUALS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:643
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:648
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:650
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_top_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:652
SELECT MBREQUALS(g,ST_GEOMFROMTEXT(@star_top_1)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:657
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTIPOINT(5 0,7 10,0 15,10 15,15 25,20 15,30 15,22 10,25 0,15 5)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:659
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_all_points_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:661
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:663
SELECT MBREQUALS(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:668
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_top_to_center_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:670
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:672
SELECT MBREQUALS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:677
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_lines_near_vertical_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:679
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTILINESTRING((0 30,30 30,0 35))'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:681
SELECT MBREQUALS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:686
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:688
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:690
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('POLYGON((0 0,15 25,35 0,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:692
SELECT MBREQUALS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=203;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:697
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_of_elems_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:699
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:701
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_of_elems_2));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:703
SELECT MBREQUALS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=203;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:705
SELECT MBREQUALS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=203;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:710
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_collection_elems_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:712
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:714
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_collection_elems_2));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:716
SELECT MBREQUALS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=203;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:718
SELECT MBREQUALS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=215;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:720
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:725
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:727
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_top_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:729
SELECT MBREQUALS(g,ST_GEOMFROMTEXT(@star_top_1)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:734
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTIPOINT(5 0,7 10,0 15,10 15,15 25,20 15,30 15,22 10,25 0,15 5)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:736
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_all_points_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:738
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:740
SELECT MBREQUALS(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:745
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_top_to_center_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:747
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:749
SELECT MBREQUALS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:754
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_lines_near_vertical_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:756
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTILINESTRING((0 30,30 30,0 35))'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:758
SELECT MBREQUALS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:763
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:765
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:767
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('POLYGON((0 0,15 25,35 0,0 0,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:769
SELECT MBREQUALS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=215;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:774
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_of_elems_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:776
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:778
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_of_elems_2));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:780
SELECT MBREQUALS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=215;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:787
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_collection_elems_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:789
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:791
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_collection_elems_2));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:795
SELECT MBREQUALS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=115 and fid2=215;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:797
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:806
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_top_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:808
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:810
SELECT ST_EQUALS(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=105;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:814
SELECT ST_EQUALS(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=204;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:816
SELECT ST_EQUALS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=104 and fid2=204;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:818
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:820
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POINT(10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:825
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_center),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:827
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_bottom_left),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:829
SELECT ST_EQUALS(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=108;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:831
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:833
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:835
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:837
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POINT(10 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:839
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:844
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_bottom_left),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:846
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:848
SELECT ST_EQUALS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:851
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:853
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:855
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0,20 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:857
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:862
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_center),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:864
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:866
SELECT ST_EQUALS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:869
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:871
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POINT(10 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0),(5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:873
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:875
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0),(5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:880
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_top_3),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:882
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:884
SELECT ST_EQUALS(g,ST_GEOMFROMTEXT(@star)) FROM gis_geometrycollection WHERE fid=404;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:887
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POLYGON((0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:889
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:891
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4))'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:893
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:898
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:900
SELECT ST_EQUALS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:903
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:905
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0)),((10 10,10 20,20 20,20 10,10 10)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:907
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:909
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:914
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:916
SELECT ST_EQUALS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:918
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:920
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:922
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(5 5))'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:924
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOINT(0 0,5 5,10 10),GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:926
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POLYGON((0 0,10 0,10 10,0 10,0 0))))'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:928
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POLYGON((0 0,10 0,10 10,0 10,0 0))))'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:933
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:935
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:937
SELECT ST_EQUALS(g,ST_GEOMFROMTEXT(@star_bottom_left)) FROM gis_geometrycollection WHERE fid=108;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:942
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_all_points_1),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:944
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:946
SELECT ST_EQUALS(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=208;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:948
SELECT ST_EQUALS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=108 and fid2=208;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:953
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:955
SELECT ST_EQUALS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=209;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:960
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:962
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:964
SELECT ST_EQUALS(g,ST_GEOMFROMTEXT(@star_lines_near_horizontal)) FROM gis_geometrycollection WHERE fid=209;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:969
SELECT ST_EQUALS(ST_GEOMFROMTEXT('MULTIPOINT(5 0,7 10,0 15,10 15,15 25,20 15,30 15,22 10,25 0,15 5)'),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:971
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:973
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:975
SELECT ST_EQUALS(g,ST_GEOMFROMTEXT(@star_elem_horizontal)) FROM gis_geometrycollection WHERE fid=209;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:980
SELECT ST_EQUALS(ST_GEOMFROMTEXT('MULTIPOINT(5 0,7 10,0 15,10 15,15 25,20 15,30 15,22 10,25 0,15 5)'),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:982
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:984
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_of_elems_2));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:986
SELECT ST_EQUALS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=209;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:991
SELECT ST_EQUALS(ST_GEOMFROMTEXT('MULTIPOINT(5 0,7 10,0 15,10 15,15 25,20 15,30 15,22 10,25 0,15 5)'),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:993
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:995
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_collection_elems_2));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:997
SELECT ST_EQUALS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=209;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:999
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1004
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_bottom_left));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1006
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1008
SELECT ST_EQUALS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=110 and fid2=105;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1013
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_all_points_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1015
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1017
SELECT ST_EQUALS(g,ST_GEOMFROMTEXT(@star_all_points_1)) FROM gis_geometrycollection WHERE fid=111;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1022
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1024
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_line_vertical_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1026
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1028
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1030
SELECT ST_EQUALS(g,ST_GEOMFROMTEXT(@star_top_to_center_3)) FROM gis_geometrycollection WHERE fid=111;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1032
SELECT ST_EQUALS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=110 and fid2=210;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1037
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1039
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_line_horizontal_1),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1041
SELECT ST_EQUALS(g,ST_GEOMFROMTEXT(@star_lines_near_horizontal_3)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1046
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1048
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1050
SELECT ST_EQUALS(g,ST_GEOMFROMTEXT(@star_elem_vertical_1)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1055
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_of_elems_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1057
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1059
SELECT ST_EQUALS(g,ST_GEOMFROMTEXT(@star_of_elems_1)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1064
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1066
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1068
SELECT ST_EQUALS(g,ST_GEOMFROMTEXT(@star_collection_elems_1)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1070
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1075
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1077
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1079
SELECT ST_EQUALS(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1084
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_bottom_points_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1086
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1088
SELECT ST_EQUALS(g,ST_GEOMFROMTEXT(@star_bottom_points_1)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1090
SELECT ST_EQUALS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=114 and fid2=108;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1095
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1097
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1099
SELECT ST_EQUALS(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1104
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_near_vertical_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1106
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1108
SELECT ST_EQUALS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1110
SELECT ST_EQUALS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=114 and fid2=214;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1115
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_verticali_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1117
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1119
SELECT ST_EQUALS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1124
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_elems_vertical_1),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1126
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1128
SELECT ST_EQUALS(g,ST_GEOMFROMTEXT(@star_of_elems_1)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1133
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_elems_vertical_1),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1135
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1137
SELECT ST_EQUALS(g,ST_GEOMFROMTEXT(@star_collection_elems_1)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1139
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1144
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1146
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1148
SELECT ST_EQUALS(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1153
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT('MULTIPOINT(5 0,7 10,0 15,10 15,15 25,20 15,30 15,22 10,25 0,15 5)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1155
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_all_points_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1157
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT('MULTIPOINT(0 0,30 25)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1159
SELECT ST_EQUALS(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1164
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_line_vertical_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1166
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1168
SELECT ST_EQUALS(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=200;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1170
SELECT ST_EQUALS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=100 and fid2=111;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1175
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_elem_hporizontal),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1177
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1179
SELECT ST_EQUALS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=200;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1184
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1186
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1188
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POLYGON((0 0, 1 0, 0 1, 0 0))'),ST_GEOMFROMTEXT('POLYGON((0 0, 1 0, 0 0,0 1, 0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1190
SELECT ST_EQUALS(g,ST_GEOMFROMTEXT(@star_1)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1192
SELECT ST_EQUALS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=100 and fid2=200;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1197
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_of_elems_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1199
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1201
SELECT ST_EQUALS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1206
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_collection_elems_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1208
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1210
SELECT ST_EQUALS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1212
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1217
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1219
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_top_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1221
SELECT ST_EQUALS(g,ST_GEOMFROMTEXT(@star_top_1)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1226
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTIPOINT(5 0,7 10,0 15,10 15,15 25,20 15,30 15,22 10,25 0,15 5)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1228
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_all_points_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1230
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1232
SELECT ST_EQUALS(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1237
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_top_to_center_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1239
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1241
SELECT ST_EQUALS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1246
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_lines_near_vertical_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1248
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTILINESTRING((0 30,30 30,0 35))'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1250
SELECT ST_EQUALS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1255
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1257
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1259
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('POLYGON((0 0,15 25,35 0,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1261
SELECT ST_EQUALS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=203;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1266
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_of_elems_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1268
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1270
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_of_elems_2));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1272
SELECT ST_EQUALS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=203;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1274
SELECT ST_EQUALS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=203;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1279
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_collection_elems_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1281
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1283
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_collection_elems_2));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1285
SELECT ST_EQUALS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=203;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1287
SELECT ST_EQUALS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=215;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1289
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1294
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1296
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_top_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1298
SELECT ST_EQUALS(g,ST_GEOMFROMTEXT(@star_top_1)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1303
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTIPOINT(5 0,7 10,0 15,10 15,15 25,20 15,30 15,22 10,25 0,15 5)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1305
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_all_points_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1307
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1309
SELECT ST_EQUALS(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1314
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_top_to_center_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1316
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1318
SELECT ST_EQUALS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1323
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_lines_near_vertical_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1325
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTILINESTRING((0 30,30 30,0 35))'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1327
SELECT ST_EQUALS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1332
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1334
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1336
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('POLYGON((0 0,15 25,35 0,0 0,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1338
SELECT ST_EQUALS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=215;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1343
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_of_elems_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1345
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1347
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_of_elems_2));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1349
SELECT ST_EQUALS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=215;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1356
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_collection_elems_1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1358
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1360
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_collection_elems_2));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1364
SELECT ST_EQUALS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=115 and fid2=215;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1366
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1375
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_top,0),ST_GEOMFROMTEXT(@star_center,0));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1377
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_top,4145),ST_GEOMFROMTEXT(@star_center,4145));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1379
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_top,4326),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1381
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_top,4135),ST_GEOMFROMTEXT(@star_center,4135));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1390
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_top,-1),ST_GEOMFROMTEXT(@star_center,-1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1393
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_top,-1024),ST_GEOMFROMTEXT(@star_center,-1024));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1396
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_top,4294967295000),ST_GEOMFROMTEXT(@star_center,4294967295000));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1401
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_top,0),ST_GEOMFROMTEXT(@star_center,0));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1404
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_top,100),ST_GEOMFROMTEXT(@star_center,100));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1407
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_top,20000),ST_GEOMFROMTEXT(@star_center,20000));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1410
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_top,123456),ST_GEOMFROMTEXT(@star_center,123456));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1413
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_top,1048575),ST_GEOMFROMTEXT(@star_center,1048575));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1416
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_top,4294967295),ST_GEOMFROMTEXT(@star_center,4294967295));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1418
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_top,4145),ST_GEOMFROMTEXT(@star_center,4145));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1420
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_top,4326),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1422
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_top,4135),ST_GEOMFROMTEXT(@star_center,4135));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1431
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_top,-1),ST_GEOMFROMTEXT(@star_center,-1));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1434
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_top,-1024),ST_GEOMFROMTEXT(@star_center,-1024));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1437
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_top,4294967295000),ST_GEOMFROMTEXT(@star_center,4294967295000));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1447
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1450
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_top,4145),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1455
SELECT ST_EQUALS(NULL,ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1457
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_of_elems),NULL);
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1459
SELECT ST_EQUALS(g,NULL) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1461
SELECT ST_EQUALS(NULL,NULL);
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1463
SELECT ST_EQUALS(fid,NULL) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1466
SELECT ST_EQUALS(fid,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1469
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_of_elems),fid) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1472
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POINT(a 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1475
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POINT(! 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1478
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POINT('!' 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1481
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POINT(12,34 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1484
SELECT ST_EQUALS(ST_GEOMFROMTEXT('LINESTRING(a 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1487
SELECT ST_EQUALS(ST_GEOMFROMTEXT('LINESTRING(0 0,! 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1490
SELECT ST_EQUALS(ST_GEOMFROMTEXT('LINESTRING('!' 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1493
SELECT ST_EQUALS(ST_GEOMFROMTEXT('LINESTRING(12,34 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1496
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POLYGON((a 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1499
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POLYGON((0 0,! 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1502
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POLYGON(('!' 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1505
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1508
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1511
SELECT ST_EQUALS(,);
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1514
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star_of_elems),);
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1517
SELECT ST_EQUALS(,ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1523
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1526
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_top,4145),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1531
SELECT MBREQUALS(NULL,ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1533
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_of_elems),NULL);
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1535
SELECT MBREQUALS(g,NULL) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1537
SELECT MBREQUALS(NULL,NULL);
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1539
SELECT MBREQUALS(fid,NULL) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1542
SELECT MBREQUALS(fid,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1545
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_of_elems),fid) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1548
SELECT MBREQUALS(ST_GEOMFROMTEXT('POINT(a 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1551
SELECT MBREQUALS(ST_GEOMFROMTEXT('POINT(! 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1554
SELECT MBREQUALS(ST_GEOMFROMTEXT('POINT('!' 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1557
SELECT MBREQUALS(ST_GEOMFROMTEXT('POINT(12,34 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1560
SELECT MBREQUALS(ST_GEOMFROMTEXT('LINESTRING(a 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1563
SELECT MBREQUALS(ST_GEOMFROMTEXT('LINESTRING(0 0,! 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1566
SELECT MBREQUALS(ST_GEOMFROMTEXT('LINESTRING('!' 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1569
SELECT MBREQUALS(ST_GEOMFROMTEXT('LINESTRING(12,34 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1572
SELECT MBREQUALS(ST_GEOMFROMTEXT('POLYGON((a 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1575
SELECT MBREQUALS(ST_GEOMFROMTEXT('POLYGON((0 0,! 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1578
SELECT MBREQUALS(ST_GEOMFROMTEXT('POLYGON(('!' 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1581
SELECT MBREQUALS(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1584
SELECT MBREQUALS(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1587
SELECT MBREQUALS(,);
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1590
SELECT MBREQUALS(ST_GEOMFROMTEXT(@star_of_elems),);
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1593
SELECT MBREQUALS(,ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1684
SELECT ST_EQUALS(a.g, b.g) FROM t1 AS a JOIN t1 AS b;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1685
SELECT MBREQUALS(a.g, b.g) FROM t1 AS a JOIN t1 AS b;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1687
SELECT ST_EQUALS(ST_SRID(a.g, 4326), ST_SRID(b.g, 4326))
FROM t1 AS a JOIN t1 AS b;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1689
SELECT MBREQUALS(ST_SRID(a.g, 4326), ST_SRID(b.g, 4326))
FROM t1 AS a JOIN t1 AS b;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1703
SELECT ST_EQUALS(
  ST_GEOMFROMTEXT('POINT(0 0)', 0),
  ST_GEOMFROMTEXT('POINT(0 0)', 0)
);
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1707
SELECT MBREQUALS(
  ST_GEOMFROMTEXT('POINT(0 0)', 0),
  ST_GEOMFROMTEXT('POINT(0 0)', 0)
);
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1713
SELECT ST_EQUALS(
  ST_GEOMFROMTEXT('POINT(0 0)', 2000),
  ST_GEOMFROMTEXT('POINT(0 0)', 2000)
);
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1717
SELECT MBREQUALS(
  ST_GEOMFROMTEXT('POINT(0 0)', 2000),
  ST_GEOMFROMTEXT('POINT(0 0)', 2000)
);
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1723
SELECT ST_EQUALS(
  ST_GEOMFROMTEXT('POINT(0 0)', 4326),
  ST_GEOMFROMTEXT('POINT(0 0)', 4326)
);
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1727
SELECT MBREQUALS(
  ST_GEOMFROMTEXT('POINT(0 0)', 4326),
  ST_GEOMFROMTEXT('POINT(0 0)', 4326)
);
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1751
SELECT ST_Equals(@pt_lat_minus_91, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1753
SELECT ST_Equals(@pt_lat_plus_91, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1755
SELECT ST_Equals(@pt_long_minus_181, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1757
SELECT ST_Equals(@pt_long_plus_181, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1759
SELECT MBREquals(@pt_lat_minus_91, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1761
SELECT MBREquals(@pt_lat_plus_91, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1763
SELECT MBREquals(@pt_long_minus_181, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1765
SELECT MBREquals(@pt_long_plus_181, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1775
INSERT INTO t1 (id, c) VALUES
  (0, ST_GeomFromText('POLYGON((0 0, 10 0, 10 5, 0 5, 0 0))')),
  (1, ST_GeomFromText('POLYGON((1 1, 2 1, 2 2, 1 2, 1 1))')),
  (2, ST_GeomFromText('POINT(3 3)')),
  (3, ST_GeomFromText('MULTIPOINT((0 0), (10 0), (10 5), (0 5), (0 0))')),
  (4, ST_GeomFromText('MULTIPOINT((0 0), (10 5))')),
  (5, ST_GeomFromText('POINT(5 5.00001)')),
  (6, ST_GeomFromText('MULTIPOLYGON(((0 0, 10 0, 10 5, 0 5, 0 0)))')),
  (7, ST_GeomFromText('GEOMETRYCOLLECTION(POINT(0 0), POINT(10 5))'));
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1794
SELECT id, ST_AsText(c)
  FROM t1 IGNORE INDEX(c_idx)
  WHERE ST_Equals(c, @cart_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1798
SELECT id, ST_AsText(c)
  FROM t1 FORCE INDEX(c_idx)
  WHERE ST_Equals(c, @cart_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1804
SELECT id, ST_AsText(g)
  FROM t1 IGNORE INDEX(g_idx)
  WHERE ST_Equals(g, @geo_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1808
SELECT id, ST_AsText(g)
  FROM t1 FORCE INDEX(g_idx)
  WHERE ST_Equals(g, @geo_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1814
SELECT id, ST_AsText(c)
  FROM t1 IGNORE INDEX(c_idx)
  WHERE MBREquals(c, @cart_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1818
SELECT id, ST_AsText(c)
  FROM t1 FORCE INDEX(c_idx)
  WHERE MBREquals(c, @cart_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1822
SELECT id, ST_AsText(c)
  FROM t1 IGNORE INDEX(c_idx)
  WHERE MBREquals(c, @cart_mpt)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1826
SELECT id, ST_AsText(c)
  FROM t1 FORCE INDEX(c_idx)
  WHERE MBREquals(c, @cart_mpt)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1832
SELECT id, ST_AsText(g)
  FROM t1 IGNORE INDEX(g_idx)
  WHERE MBREquals(g, @geo_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1836
SELECT id, ST_AsText(g)
  FROM t1 FORCE INDEX(g_idx)
  WHERE MBREquals(g, @geo_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1840
SELECT id, ST_AsText(g)
  FROM t1 IGNORE INDEX(g_idx)
  WHERE MBREquals(g, @geo_mpt)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_equals.test:1844
SELECT id, ST_AsText(g)
  FROM t1 FORCE INDEX(g_idx)
  WHERE MBREquals(g, @geo_mpt)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:213
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_center),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:215
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:217
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=105;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:219
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:221
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POINT(10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:226
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_bottom_left),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:228
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:230
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=106;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:232
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:234
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:236
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:238
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT('POINT(10 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:240
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:245
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:247
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:249
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:251
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:253
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:255
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0,20 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:257
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:262
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:264
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:266
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:268
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:270
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT('POINT(10 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0),(5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:272
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:274
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0),(5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:279
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:281
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:283
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:285
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:287
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:289
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:291
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4))'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:293
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:298
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:300
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT('POINT(-0.01 0)'),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:302
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:304
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:306
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0)),((10 10,10 20,20 20,20 10,10 10)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:308
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:310
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4)))'));
