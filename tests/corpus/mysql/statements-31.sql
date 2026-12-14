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
-- source: suite/gis/t/geometry_property_functions.test:1147
SELECT ST_NUMINTERIORRINGS(ST_POLYGONFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(a,0), POINT(b,1), POINT(1,1), POINT(0,0))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:1150
SELECT ST_NUMINTERIORRINGS(ST_POLYFROMTEXT());
--#
-- source: suite/gis/t/geometry_property_functions.test:1153
SELECT ST_NUMINTERIORRINGS(ST_POLYFROMTEXT('NULL'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1156
SELECT ST_NUMINTERIORRINGS(ST_POLYFROMTEXT('POLYGON(())'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1159
SELECT ST_NUMINTERIORRINGS(ST_POLYFROMTEXT('POLYGON((0))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1162
SELECT ST_NUMINTERIORRINGS(ST_POLYGONFROMTEXT('POLYGON((0 0,0 4,4 4,0 0)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1165
SELECT ST_NUMINTERIORRINGS(ST_POLYGONFROMTEXT('POLYGON((0 0,2 0,2))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1168
SELECT ST_NUMINTERIORRINGS(ST_POLYGONFROMTEXT('POLYGON((0 0,0 5,5 a,0 0))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1171
SELECT ST_NUMINTERIORRINGS(ST_POLYGONFROMTEXT('POLYGON(('!' 0,2 0,2 4,0 0))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1178
SELECT ST_EXTERIORRING();
--#
-- source: suite/gis/t/geometry_property_functions.test:1180
SELECT ST_EXTERIORRING(NULL);
--#
-- source: suite/gis/t/geometry_property_functions.test:1183
SELECT ST_EXTERIORRING(ST_POLYFROMWKB());
--#
-- source: suite/gis/t/geometry_property_functions.test:1186
SELECT ST_EXTERIORRING(ST_POLYFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(0,0), POINT(0,1), POINT(1,1), POINT(0,0))))), 1);
--#
-- source: suite/gis/t/geometry_property_functions.test:1189
SELECT ST_EXTERIORRING(ST_POLYGONFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(a,0), POINT(0,1), POINT(1,1), POINT(0,0))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:1192
SELECT ST_EXTERIORRING(ST_POLYGONFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(a,0), POINT(b,1), POINT(1,1), POINT(0,0))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:1195
SELECT ST_EXTERIORRING(ST_POLYFROMTEXT());
--#
-- source: suite/gis/t/geometry_property_functions.test:1198
SELECT ST_EXTERIORRING(ST_POLYFROMTEXT('NULL'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1201
SELECT ST_EXTERIORRING(ST_POLYFROMTEXT('POLYGON(())'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1204
SELECT ST_EXTERIORRING(ST_POLYFROMTEXT('POLYGON((0))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1207
SELECT ST_EXTERIORRING(ST_POLYGONFROMTEXT('POLYGON((0 0,0 4,4 4,0 0)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1210
SELECT ST_EXTERIORRING(ST_POLYGONFROMTEXT('POLYGON((0 0,2 0,2))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1213
SELECT ST_EXTERIORRING(ST_POLYGONFROMTEXT('POLYGON((0 0,0 5,5 a,0 0))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1216
SELECT ST_EXTERIORRING(ST_POLYGONFROMTEXT('POLYGON(('!' 0,2 0,2 4,0 0))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1223
SELECT ST_INTERIORRINGN();
--#
-- source: suite/gis/t/geometry_property_functions.test:1226
SELECT ST_INTERIORRINGN(NULL);
--#
-- source: suite/gis/t/geometry_property_functions.test:1228
SELECT ST_INTERIORRINGN(NULL, 1);
--#
-- source: suite/gis/t/geometry_property_functions.test:1231
SELECT ST_INTERIORRINGN(ST_POLYFROMWKB());
--#
-- source: suite/gis/t/geometry_property_functions.test:1234
SELECT ST_INTERIORRINGN(ST_POLYFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(0,0), POINT(0,1), POINT(1,1), POINT(0,0))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:1237
SELECT ST_INTERIORRINGN(ST_POLYGONFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(a,0), POINT(0,1), POINT(1,1), POINT(0,0))))), 1);
--#
-- source: suite/gis/t/geometry_property_functions.test:1240
SELECT ST_INTERIORRINGN(ST_POLYGONFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(a,0), POINT(b,1), POINT(1,1), POINT(0,0))))), 1);
--#
-- source: suite/gis/t/geometry_property_functions.test:1243
SELECT ST_INTERIORRINGN(ST_POLYGONFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(0,0), POINT(0,1), POINT(1,1), POINT(0,0))))), a);
--#
-- source: suite/gis/t/geometry_property_functions.test:1246
SELECT ST_INTERIORRINGN(ST_POLYFROMTEXT());
--#
-- source: suite/gis/t/geometry_property_functions.test:1249
SELECT ST_INTERIORRINGN(ST_POLYFROMTEXT('NULL'), 1);
--#
-- source: suite/gis/t/geometry_property_functions.test:1252
SELECT ST_INTERIORRINGN(ST_POLYFROMTEXT('POLYGON(())'), 2);
--#
-- source: suite/gis/t/geometry_property_functions.test:1255
SELECT ST_INTERIORRINGN(ST_POLYFROMTEXT('POLYGON((0))'), 3);
--#
-- source: suite/gis/t/geometry_property_functions.test:1258
SELECT ST_INTERIORRINGN(ST_POLYGONFROMTEXT('POLYGON((0 0,0 4,4 4,0 0)'), 4);
--#
-- source: suite/gis/t/geometry_property_functions.test:1261
SELECT ST_INTERIORRINGN(ST_POLYGONFROMTEXT('POLYGON((0 0,2 0,2))'), 5);
--#
-- source: suite/gis/t/geometry_property_functions.test:1264
SELECT ST_INTERIORRINGN(ST_POLYGONFROMTEXT('POLYGON((0 0,0 5,5 a,0 0))'), 6);
--#
-- source: suite/gis/t/geometry_property_functions.test:1267
SELECT ST_INTERIORRINGN(ST_POLYGONFROMTEXT('POLYGON(('!' 0,2 0,2 4,0 0))'), 7);
--#
-- source: suite/gis/t/geometry_property_functions.test:1269
SELECT ST_INTERIORRINGN(ST_POLYGONFROMTEXT('POLYGON((0 0,0 2,2 2,0 0))'), 0);
--#
-- source: suite/gis/t/geometry_property_functions.test:1271
SELECT ST_INTERIORRINGN(ST_POLYGONFROMTEXT('POLYGON((0 0,0 2,2 2,0 0))'), -1);
--#
-- source: suite/gis/t/geometry_property_functions.test:1273
SELECT ST_INTERIORRINGN(ST_POLYGONFROMTEXT('POLYGON((0 0,0 2,2 2,0 0))'), -1024);
--#
-- source: suite/gis/t/geometry_property_functions.test:1275
SELECT ST_INTERIORRINGN(ST_POLYGONFROMTEXT('POLYGON((0 0,0 2,2 2,0 0))'), 10000);
--#
-- source: suite/gis/t/geometry_property_functions.test:1277
SELECT ST_INTERIORRINGN(ST_POLYGONFROMTEXT('POLYGON((0 0,0 2,2 2,0 0))'), 123456789);
--#
-- source: suite/gis/t/geometry_property_functions.test:1289
SELECT ST_ISCLOSED(ST_MLINEFROMWKB());
--#
-- source: suite/gis/t/geometry_property_functions.test:1292
SELECT ST_ISCLOSED(ST_MLINEFROMWKB(ST_ASWKB(MULTILINESTRING(LINESTRING(POINT(1,1), POINT(2,2))))), 1);
--#
-- source: suite/gis/t/geometry_property_functions.test:1295
SELECT ST_ISCLOSED(ST_MULTILINESTRINGFROMWKB(ST_ASWKB(MULTILINESTRING(LINESTRING(POINT(1,1), POINT(2,2), POINT(3,3), POINT(a,4))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:1298
SELECT ST_ISCLOSED(ST_MULTILINESTRINGFROMWKB(ST_ASWKB(MULTILINESTRING(LINESTRING(POINT(1,1), POINT(2,2)), LINESTRING(POINT(3,3), POINT(a,4))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:1301
SELECT ST_ISCLOSED(ST_POLYFROMTEXT());
--#
-- source: suite/gis/t/geometry_property_functions.test:1304
SELECT ST_ISCLOSED(ST_MLINEFROMTEXT('NULL'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1307
SELECT ST_ISCLOSED(ST_MLINEFROMTEXT('MULTILINESTRING(())'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1310
SELECT ST_ISCLOSED(ST_MLINEFROMTEXT('MULTILINESTRING((1 1,2 2),()'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1313
SELECT ST_ISCLOSED(ST_MLINEFROMTEXT('MULTILINESTRING((1 1,2 2,3 3)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1316
SELECT ST_ISCLOSED(ST_MULTILINESTRINGFROMTEXT('MULTILINESTRING((1 1,2 3,3 3,4))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1319
SELECT ST_ISCLOSED(ST_MULTILINESTRINGFROMTEXT('MULTILINESTRING((1 1,2 2,3 3,4 a))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1322
SELECT ST_ISCLOSED(ST_MULTILINESTRINGFROMTEXT('MULTILINESTRING(('!' 1,2 2,3 3,4 4'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1329
SELECT ST_LENGTH();
--#
-- source: suite/gis/t/geometry_property_functions.test:1331
SELECT ST_LENGTH(NULL);
--#
-- source: suite/gis/t/geometry_property_functions.test:1338
SELECT ST_NUMGEOMETRIES();
--#
-- source: suite/gis/t/geometry_property_functions.test:1340
SELECT ST_NUMGEOMETRIES(NULL);
--#
-- source: suite/gis/t/geometry_property_functions.test:1343
SELECT ST_NUMGEOMETRIES(ST_GEOMCOLLFROMWKB());
--#
-- source: suite/gis/t/geometry_property_functions.test:1346
SELECT ST_NUMGEOMETRIES(ST_GEOMCOLLFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(POINT(0,0), LINESTRING(POINT(1,1), POINT(2,2))))), 1);
--#
-- source: suite/gis/t/geometry_property_functions.test:1349
SELECT ST_NUMGEOMETRIES(ST_GEOMETRYCOLLECTIONFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(POINT(0,0), LINESTRING(POINT(a,1), POINT(2,2))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:1352
SELECT ST_NUMGEOMETRIES(ST_GEOMETRYCOLLECTIONFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(POINT(0,b), LINESTRING(POINT(a,1), POINT(2,2))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:1355
SELECT ST_NUMGEOMETRIES(ST_GEOMCOLLFROMTEXT());
--#
-- source: suite/gis/t/geometry_property_functions.test:1358
SELECT ST_NUMGEOMETRIES(ST_GEOMCOLLFROMTEXT('NULL'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1361
SELECT ST_NUMGEOMETRIES(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(1)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1364
SELECT ST_NUMGEOMETRIES(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(0))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1367
SELECT ST_NUMGEOMETRIES(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(1 1,2 2)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1370
SELECT ST_NUMGEOMETRIES(ST_GEOMETRYCOLLECTIONFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(1 1,2))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1373
SELECT ST_NUMGEOMETRIES(ST_GEOMETRYCOLLECTIONFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(1 1,2 a))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1376
SELECT ST_NUMGEOMETRIES(ST_GEOMETRYCOLLECTIONFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(1 1,2 '!'))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1383
SELECT ST_GEOMETRYN();
--#
-- source: suite/gis/t/geometry_property_functions.test:1386
SELECT ST_GEOMETRYN(NULL);
--#
-- source: suite/gis/t/geometry_property_functions.test:1388
SELECT ST_GEOMETRYN(NULL, 1);
--#
-- source: suite/gis/t/geometry_property_functions.test:1391
SELECT ST_GEOMETRYN(ST_GEOMCOLLFROMWKB());
--#
-- source: suite/gis/t/geometry_property_functions.test:1394
SELECT ST_GEOMETRYN(ST_GEOMCOLLFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(POINT(0,0), LINESTRING(POINT(1,1), POINT(2,2))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:1397
SELECT ST_GEOMETRYN(ST_GEOMETRYCOLLECTIONFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(POINT(0,0), LINESTRING(POINT(a,1), POINT(2,2))))), 1);
--#
-- source: suite/gis/t/geometry_property_functions.test:1400
SELECT ST_GEOMETRYN(ST_GEOMETRYCOLLECTIONFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(POINT(0,b), LINESTRING(POINT(a,1), POINT(2,2))))), 1);
--#
-- source: suite/gis/t/geometry_property_functions.test:1403
SELECT ST_GEOMETRYN(ST_GEOMETRYCOLLECTIONFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(POINT(0,0), LINESTRING(POINT(1,1), POINT(2,2))))), A);
--#
-- source: suite/gis/t/geometry_property_functions.test:1406
SELECT ST_GEOMETRYN(ST_GEOMCOLLFROMTEXT());
--#
-- source: suite/gis/t/geometry_property_functions.test:1409
SELECT ST_GEOMETRYN(ST_GEOMCOLLFROMTEXT('NULL'), 1);
--#
-- source: suite/gis/t/geometry_property_functions.test:1412
SELECT ST_GEOMETRYN(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(1)'), 2);
--#
-- source: suite/gis/t/geometry_property_functions.test:1415
SELECT ST_GEOMETRYN(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(0))'), 3);
--#
-- source: suite/gis/t/geometry_property_functions.test:1418
SELECT ST_GEOMETRYN(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(1 1,2 2)'), 4);
--#
-- source: suite/gis/t/geometry_property_functions.test:1421
SELECT ST_GEOMETRYN(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(1 1,2))'), 5);
--#
-- source: suite/gis/t/geometry_property_functions.test:1424
SELECT ST_GEOMETRYN(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(1 1,2 a))'), 6);
--#
-- source: suite/gis/t/geometry_property_functions.test:1427
SELECT ST_GEOMETRYN(ST_GEOMETRYCOLLECTIONFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(1 1,2 '!'))'), 7);
--#
-- source: suite/gis/t/geometry_property_functions.test:1429
SELECT ST_GEOMETRYN(ST_GEOMETRYCOLLECTIONFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(1 1,2 2))'), 0);
--#
-- source: suite/gis/t/geometry_property_functions.test:1431
SELECT ST_GEOMETRYN(ST_GEOMETRYCOLLECTIONFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(1 1,2 2))'), -1);
--#
-- source: suite/gis/t/geometry_property_functions.test:1433
SELECT ST_GEOMETRYN(ST_GEOMETRYCOLLECTIONFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(1 1,2 2))'), -1024);
--#
-- source: suite/gis/t/geometry_property_functions.test:1435
SELECT ST_GEOMETRYN(ST_GEOMETRYCOLLECTIONFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(1 1,2 2))'), 10000);
--#
-- source: suite/gis/t/geometry_property_functions.test:1437
SELECT ST_GEOMETRYN(ST_GEOMETRYCOLLECTIONFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(1 1,2 2))'), 123456789);
--#
-- source: suite/gis/t/geometry_property_functions.test:1446
CREATE PROCEDURE point_attri()
BEGIN
    SELECT ST_X(ST_POINTFROMTEXT('POINT(0 0)'));
    SELECT ST_X(ST_POINTFROMTEXT('POINT(1.1111 -1.1111)'));
    SELECT ST_X(ST_POINTFROMTEXT('POINT(1e308 1e308)'));
    SELECT ST_Y(ST_POINTFROMTEXT('POINT(0 0)'));
    SELECT ST_Y(ST_POINTFROMTEXT('POINT(1.1111 -1.1111)'));
    SELECT ST_Y(ST_POINTFROMTEXT('POINT(1e308 1e308)'));
END |
DELIMITER ;|

--echo 
CALL point_attri;

--echo 
DROP PROCEDURE point_attri;





--echo 

DELIMITER;
--#
-- source: suite/gis/t/geometry_property_functions.test:1470
CREATE PROCEDURE line_attri()
BEGIN
    SELECT ST_ISCLOSED(ST_LINEFROMTEXT('LINESTRING(0 0,1 1,2 2,0 0)'));
    SELECT ST_NUMPOINTS(ST_LINEFROMTEXT('LINESTRING(0 0,1 1,2 2,0 0)'));
    SELECT ST_LENGTH(ST_LINEFROMTEXT('LINESTRING(0 0,10 0,0 0,-10 0,0 0,0 10,0 0,0 -10,0 0)'));
    SELECT ST_ASTEXT(ST_STARTPOINT(ST_LINEFROMTEXT('LINESTRING(0 0,1 1,2 2,0 0)')));
    SELECT ST_ASTEXT(ST_ENDPOINT(ST_LINEFROMTEXT('LINESTRING(0 0,1 1,2 2,3 3,0 0)')));
    SELECT ST_ASTEXT(ST_POINTN(ST_LINEFROMTEXT('LINESTRING(0 0,1 1,2 2,3 3,4 4,5 5,6 6,7 7,8 8,9 9)'), 8));
    SELECT ST_ISCLOSED(ST_MLINEFROMTEXT('MULTILINESTRING((0 0,1 1,2 2,0 0),(0 0,-1 -1,-2 -2,0 0))'));
    SELECT ST_LENGTH(ST_MLINEFROMTEXT('MULTILINESTRING((0 0,10 0),(0 0,0 10),(0 0,-10 0),(0 0,0 -10))'));
END |
DELIMITER ;|

--echo 
CALL line_attri;

--echo 
DROP PROCEDURE line_attri;





DELIMITER;
--#
-- source: suite/gis/t/geometry_property_functions.test:1494
CREATE PROCEDURE poly_attri()
BEGIN
    SELECT ST_NUMINTERIORRINGS(ST_POLYFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'));
    SELECT ST_NUMINTERIORRINGS(ST_POLYFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(2 2,2 4,4 4,4 2,2 2),(6 6,6 8,8 8,8 6,6 6))'));
    SELECT ST_ASTEXT(ST_EXTERIORRING(ST_POLYFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))')));
    SELECT ST_ASTEXT(ST_EXTERIORRING(ST_POLYFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(2 2,2 4,4 4,4 2,2 2),(6 6,6 8,8 8,8 6,6 6))')));
    SELECT ST_ASTEXT(ST_INTERIORRINGN(ST_POLYFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'), 1));
    SELECT ST_ASTEXT(ST_INTERIORRINGN(ST_POLYFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(2 2,2 4,4 4,4 2,2 2),(6 6,6 8,8 8,8 6,6 6))'), 2));
END |
DELIMITER ;|

--echo 
CALL poly_attri;

--echo 
DROP PROCEDURE poly_attri;





DELIMITER;
--#
-- source: suite/gis/t/geometry_property_functions.test:1516
CREATE PROCEDURE geom_coll_attri()
BEGIN
    SELECT ST_NUMGEOMETRIES(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION('
                                                      'POINT(0 0),'
                                                      'LINESTRING(0 0,2 2,4 4,6 6,8 8,10 10),'
                                                      'POLYGON((0 0,0 5,5 5,5 0,0 0)))'));
    SELECT ST_NUMGEOMETRIES(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION('
                                                      'POINT(0 0),'
                                                      'LINESTRING(0 0,2 2,4 4,6 6,8 8,10 10),'
                                                      'GEOMETRYCOLLECTION('
                                                            'GEOMETRYCOLLECTION()),'
                                                      'POLYGON((0 0,0 5,5 5,5 0,0 0)))'));
    SELECT ST_ASTEXT(ST_GEOMETRYN(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION('
                                                            'POINT(0 0),'
                                                            'LINESTRING(0 0,2 2,4 4,6 6,8 8,10 10),'
                                                            'POLYGON((0 0,0 5,5 5,5 0,0 0)))'), 3));
    SELECT ST_ASTEXT(ST_GEOMETRYN(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION('
                                                            'POINT(0 0),'
                                                            'LINESTRING(0 0,2 2,4 4,6 6,8 8,10 10),'
                                                            'GEOMETRYCOLLECTION('
                                                                  'GEOMETRYCOLLECTION()),'
                                                            'POLYGON((0 0,0 5,5 5,5 0,0 0)))'), 3));
END |
DELIMITER ;|

--echo 
CALL geom_coll_attri;

--echo 
DROP PROCEDURE geom_coll_attri;

--echo 
DROP TABLE gis_point;
DROP TABLE gis_linestring;
DROP TABLE gis_polygon;
DROP TABLE gis_multi_point;
DROP TABLE gis_multi_linestring;
DROP TABLE gis_multi_polygon;
DROP TABLE gis_geometrycollection;

--echo 
--echo 
--echo 

--echo 
SELECT ST_LENGTH(ST_GEOMFROMTEXT('POINT(0 0)', 0));

--echo 
SELECT ST_LENGTH(ST_GEOMFROMTEXT('POINT(0 0)', 2000));

--echo 
SELECT ST_LENGTH(ST_GEOMFROMTEXT('POINT(0 0)', 4326));

--echo 
--echo 
--echo 
--echo 

DELIMITER;
--#
-- source: suite/gis/t/geometry_property_functions.test:1575
CREATE PROCEDURE geom_prop_func(IN srid INT)
BEGIN
    SET @pt_geom = ST_GEOMFROMTEXT('POINT(10 20)', srid);
    SET @ln_geom = ST_GEOMFROMTEXT('LINESTRING(0 0,2 2,4 4,6 6,8 8, 10 10)', srid);
    SET @py_geom = ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4))', srid);
    SET @gc_geom = ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                       'POINT(0 0),'
                                       'LINESTRING(0 0,10 10),'
                                       'POLYGON((0 0,0 10,10 10,10 0, 0 0)),'
                                       'MULTIPOINT(0 0,2 2,4 4,6 6,8 8,10 10),'
                                       'MULTILINESTRING((0 0,10 10),(0 10,10 0)),'
                                       'MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)),((5 5,5 10,10 10,10 5,5 5))))', srid);

    
    DO ST_SRID(@pt_geom);
    DO ST_ISEMPTY(@pt_geom);
    DO ST_DIMENSION(@pt_geom);
    DO ST_GEOMETRYTYPE(@pt_geom);

    DO ST_X(@pt_geom);
    DO ST_Y(@pt_geom);

    DO ST_ISCLOSED(@ln_geom);
    DO ST_NUMPOINTS(@ln_geom);
    DO ST_ENDPOINT(@ln_geom);
    DO ST_POINTN(@ln_geom, 2);
    DO ST_STARTPOINT(@ln_geom);

    DO ST_NUMINTERIORRING(@py_geom);
    DO ST_NUMINTERIORRINGS(@py_geom);
    DO ST_EXTERIORRING(@py_geom);
    DO ST_INTERIORRINGN(@py_geom, 1);

    DO ST_NUMGEOMETRIES(@gc_geom);
    DO ST_GEOMETRYN(@gc_geom, 1);
END |
DELIMITER ;|

--echo 
CALL geom_prop_func(0);

--echo 
CALL geom_prop_func(2000);

--echo 
--error ER_NOT_IMPLEMENTED_FOR_GEOGRAPHIC_SRS
CALL geom_prop_func(4326);



DROP PROCEDURE geom_prop_func;

--echo 
--echo 
--echo 

--echo 
--error ER_SRS_NOT_FOUND
DO ST_ISCLOSED(x'0A0000000102000000020000000000000000000000000000000000000000000000000000000000000000000000');
--error ER_SRS_NOT_FOUND
DO ST_LENGTH(x'0A0000000102000000020000000000000000000000000000000000000000000000000000000000000000000000');
--error ER_SRS_NOT_FOUND
DO ST_SRID(ST_GEOMFROMTEXT('LINESTRING(0 0, 10 10)'), 10);
--error ER_SRS_NOT_FOUND
DO ST_DIMENSION(x'0A000000010100000000000000000000000000000000000000');
--error ER_SRS_NOT_FOUND
DO ST_ENDPOINT(x'0A0000000102000000020000000000000000000000000000000000000000000000000000000000000000000000');
--error ER_SRS_NOT_FOUND
DO ST_EXTERIORRING(x'0A0000000103000000010000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000');
--error ER_SRS_NOT_FOUND
DO ST_GEOMETRYN(x'0A000000010700000001000000010100000000000000000000000000000000000000', 1);
--error ER_SRS_NOT_FOUND
DO ST_INTERIORRINGN(x'0A0000000103000000010000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000', 1);
--error ER_SRS_NOT_FOUND
DO ST_ISEMPTY(x'0A000000010100000000000000000000000000000000000000');
--error ER_SRS_NOT_FOUND
DO ST_NUMGEOMETRIES(x'0A000000010700000001000000010100000000000000000000000000000000000000');
--error ER_SRS_NOT_FOUND
DO ST_NUMINTERIORRING(x'0A0000000103000000010000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000');
--error ER_SRS_NOT_FOUND
DO ST_NUMINTERIORRINGS(x'0A0000000103000000010000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000');
--error ER_SRS_NOT_FOUND
DO ST_NUMPOINTS(x'0A000000010400000001000000010100000000000000000000000000000000000000');
--error ER_SRS_NOT_FOUND
DO ST_NUMPOINTS(x'0A000000010400000001000000010100000000000000000000000000000000000000');
--error ER_SRS_NOT_FOUND
DO ST_POINTN(x'0A000000010400000001000000010100000000000000000000000000000000000000', 1);
--error ER_SRS_NOT_FOUND
DO ST_STARTPOINT(x'0A0000000102000000020000000000000000000000000000000000000000000000000000000000000000000000');
--error ER_SRS_NOT_FOUND
DO ST_X(x'0A000000010100000000000000000000000000000000000000');
--error ER_SRS_NOT_FOUND
DO ST_Y(x'0A000000010100000000000000000000000000000000000000');


SET @LINE = ST_GEOMFROMTEXT( 'LINESTRING(0 0 , 1 1 )', 4326);
SET @MLINE = ST_GEOMFROMTEXT( 'MULTILINESTRING((0 0 , 1 1 ))', 4326);
--replace_numeric_round 5
SELECT ST_LENGTH( @LINE, 'METRE');
--replace_numeric_round 5
SELECT ST_LENGTH( @MLINE, 'METRE');
--error ER_UNIT_NOT_FOUND
SELECT ST_LENGTH( @LINE, 'METER');
SELECT ST_LENGTH( @LINE, NULL);
SELECT ST_LENGTH( NULL, 'FOOT');
SET @LINE = ST_GEOMFROMTEXT( 'LINESTRING(0 0 , 1 1 )', 32167);
SELECT ST_LENGTH( @LINE);
--replace_numeric_round 5
SELECT ST_LENGTH( @LINE, 'METRE');
--#
-- source: suite/gis/t/gis_bugs_crashes.test:19
SELECT ST_AREA(ST_GEOMFROMTEXT('POLYGON((0 0,5 5, 0 0))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:25
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('MULTIPOINT(0 0,10 10)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:27
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:29
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOINT(0 0,10 10))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:31
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0)))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:37
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOINT(5 0,25 0,15 10,15 25)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:39
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POLYGON((5 0,15 25,25 0,15 5,5 0))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:41
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0,0 0)),((4 4,4 6,6 6,6 4,4 4,4 4)))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:47
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:49
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:51
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:53
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:55
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'),ST_GEOMFROMTEXT('POINT(10 10)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:57
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(10 10)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:63
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOINT(5 -3,0 2,5 7,10 2,10 0,10 -2)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:65
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOINT(5 0,0 5,5 10,10 5,10 -5)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:67
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOINT(2 -5,2 5,8 5,8 2,8 0)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:73
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,0 10,10 10,10 0),LINESTRING(0 0,10 0,10 -10,0 -10))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:75
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,10 0,10 10,0 10),LINESTRING(0 0,10 0,10 -10,0 -10))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:77
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0)),POLYGON((0 0,10 0,10 -10,0 -10,0 0)))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:79
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,0 10,10 10,10 0,0 0),LINESTRING(0 0,10 0,10 -10,0 -10,0 0))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:92
SELECT ST_LONGFROMGEOHASH(1);
--#
-- source: suite/gis/t/gis_bugs_crashes.test:98
SELECT ST_LONGFROMGEOHASH("GZZZZZZZZZZZZZZZZZZZ");
--#
-- source: suite/gis/t/gis_bugs_crashes.test:100
SELECT ST_LONGFROMGEOHASH("7ZZZZZZZZZZZZZZZZZZZ");
--#
-- source: suite/gis/t/gis_bugs_crashes.test:102
SELECT ST_LATFROMGEOHASH("7ZZZZZZZZZZZZZZZZZZZ");
--#
-- source: suite/gis/t/gis_bugs_crashes.test:104
SELECT ST_LATFROMGEOHASH("RZZZZZZZZZZZZZZZZZZZ");
--#
-- source: suite/gis/t/gis_bugs_crashes.test:111
SELECT ST_GEOHASH(180,90,10.1);
--#
-- source: suite/gis/t/gis_bugs_crashes.test:123
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('POINT(-0 0)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:125
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('POINT(0 -0)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:127
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POINT(0 -0)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:129
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POINT(-0 0)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:136
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('POLYGON((0 0))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:139
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('POLYGON((0 0,5 5))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:141
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('POLYGON((0 0,5 5,10 10, 0 0))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:144
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,5 5)),((1 1,1 1,1 1,1 1)))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:160
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,10 10,20 20))'),ST_GEOMFROMTEXT('LINESTRING(5 0,10 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:162
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,10 10,20 20),GEOMETRYCOLLECTION())'),ST_GEOMFROMTEXT('LINESTRING(5 0,10 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:164
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,0 10,10 10))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:166
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,0 10,10 10),GEOMETRYCOLLECTION())')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:173
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT('POINT(10.12345678901234567890 10)'),-1);
--#
-- source: suite/gis/t/gis_bugs_crashes.test:176
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT('POINT(10.12345678901234567890 10)'),-1000);
--#
-- source: suite/gis/t/gis_bugs_crashes.test:179
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT('POINT(10.12345678901234567890 10)'),2147483648);
--#
-- source: suite/gis/t/gis_bugs_crashes.test:182
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT('POINT(10.12345678901234567890 10)'),1000000000000000000000000);
--#
-- source: suite/gis/t/gis_bugs_crashes.test:190
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(),POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0)))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:192
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0)))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:194
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(),POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0)))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:200
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
     "{ \"type\": \"Point\", \"coordinates\": [10, 15] }"));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:203
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
     "{ \"type\": \"LineString\", \"coordinates\": [ [102.0, 0.0], [103.0, 1.0], [104.0, 0.0], [105.0, 1.0] ]}"));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:206
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
     "{ \"type\": \"MultiPoint\", \"coordinates\": [ [-105.01, 39.57],[-80.66, 35.0] ] }"));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:209
SELECT CHARSET(ST_GEOMFROMGEOJSON(
     "{ \"type\": \"MultiPoint\", \"coordinates\": [ [-105.01, 39.57],[-80.66, 35.0] ] }"));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:212
SELECT CHARSET(ST_GEOMFROMGEOJSON(
     "{ \"type\": \"LineString\", \"coordinates\": [ [102.0, 0.0], [103.0, 1.0], [104.0, 0.0], [105.0, 1.0] ]}"));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:220
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
     "{ \"type\": \"Polygon\", \"coordinates\": [[1, 1], [1, 10], [10, 10], [1, 1]] }"));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:228
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
     "{ \"type\": \"GeometryCollection\", \"geometries\": [[]] }"));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:236
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0)))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:239
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,5 5,10 10)))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:246
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
     "{ \"type1234567890\": \"Point\", \"coordinates\": [102, 11]}"));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:250
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
     "{ \"typeabcdefghijkl\": \"Point\", \"coordinates\": [102, 11]}"));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:257
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
     "{ \"type\": \"Point\", \"coordinates\": [102.0000, 11]}"));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:260
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
     "{ \"type\": \"Point\", \"coordinates\": [102.00000, 11]}"));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:263
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
     "{ \"type\": \"Point\", \"coordinates\": [102.000000, 11]}"));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:271
SELECT MBRCOVERS(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(1 1)',4326));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:280
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(5 0,5 10),GEOMETRYCOLLECTION())'), ST_GEOMFROMTEXT('LINESTRING(5 0,5 10)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:282
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOINT(5 0,5 10),GEOMETRYCOLLECTION())'), ST_GEOMFROMTEXT('MULTIPOINT(5 0,5 10)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:290
DO MBRWITHIN(
    ST_CENTROID(
        ST_UNION(
            ST_UNION(
                ST_GEOMFROMTEXT(
                    'MULTILINESTRING((-556 966,-721 -210),'
                                    '(-202 390,-954 804,682 504,-394 -254,832 371,907 -369,827 126,-567 -337,-304 -555,-957 -483,-660 792),(-965 -940,814 -804,-477 -909,-128 57,-819 880,761 497,-559 40,-431 427,179 -291,-707 315,137 -781,-416 -371,-5 -156),'
                                    '(-600 -570,-481 -191,991 -361,768 888,-647 566,795 -861,-82 -575,-593 539))'),
                ST_GEOMFROMTEXT(
                    'MULTIPOLYGON(((805 69,249 708,147 455,546 -672,-218 843,458 24,-630 -420,-83 -69, 805 69)),'
                                 '((196 -219,-201 663,-867 521,-910 -315,-749 801,-402 820,-167 -817,-526 -163,744 -988,-588 -370,573 695,-597 513,-246 439, 196 -219)),'
                                 '((32 -903,189 -871,-778 -741,784 340,403 -555,607 -540,-513 -982,700 -124,344 732,714 151,-812 -252,-440 -895,-426 231,-819 -357, 32 -903)),'
                                 '((-395 830,454 -143,788 -279,618 -843,-490 -507,-224 17, -395 830)))')),
            ST_INTERSECTION(
                ST_UNION(
                    ST_GEOMFROMTEXT(
                        'GEOMETRYCOLLECTION('
                            'POINT(-169 -570),'
                            'MULTIPOINT(384 290,-601 123,408 86,-616 -300,160 -474,-979 -4,-63 -824,-689 -765,-219 802,-54 -93,191 -982,-723 -449),'
                            'MULTILINESTRING((683 4,864 -634,548 -891,727 -691,-570 32,-334 -438,127 -317,241 -12,-807 947,-987 693,-345 -867,854 -106)),'
                            'MULTIPOINT(384 290,-601 123,408 86,-616 -300,160 -474,-979 -4,-63 -824,-689 -765,-219 802,-54 -93,191 -982,-723 -449),'
                            'MULTIPOLYGON(((266 51,851 523,-781 366,-607 -581, 266 51)),'
                                         '((416 -450,-973 880,103 226,-896 -857,-369 761, 416 -450)),'
                                         '((168 171,26 -99,-606 -490,-174 -138,-325 -218,-833 -652,-255 -445,-882 -762,-202 -560, 168 171)),'
                                         '((-423 -216,-531 -190,-147 821,362 441,645 -128,-997 708,134 -426,714 -9,147 842,-887 -870,688 -330,689 17,-314 -262,401 -112,-606 761, -423 -216)),'
                                         '((-582 -373,-360 -84,-727 -171,412 -660,750 -846,-464 718,163 -11,489 -659,586 -324,-741 -198,144 -165,644 -80,930 -487,-504 -205, -582 -373))),'
                            'MULTIPOLYGON(((266 51,851 523,-781 366,-607 -581, 266 51)),'
                                         '((416 -450,-973 880,103 226,-896 -857,-369 761, 416 -450)),'
                                         '((168 171,26 -99,-606 -490,-174 -138,-325 -218,-833 -652,-255 -445,-882 -762,-202 -560, 168 171)),'
                                         '((-423 -216,-531 -190,-147 821,362 441,645 -128,-997 708,134 -426,714 -9,147 842,-887 -870,688 -330,689 17,-314 -262,401 -112,-606 761, -423 -216)),'
                                         '((-582 -373,-360 -84,-727 -171,412 -660,750 -846,-464 718,163 -11,489 -659,586 -324,-741 -198,144 -165,644 -80,930 -487,-504 -205, -582 -373))),'
                            'GEOMETRYCOLLECTION(),'
                            'MULTIPOINT(384 290,-601 123,408 86,-616 -300,160 -474,-979 -4,-63 -824,-689 -765,-219 802,-54 -93,191 -982,-723 -449),'
                            'MULTILINESTRING((683 4,864 -634,548 -891,727 -691,-570 32,-334 -438,127 -317,241 -12,-807 947,-987 693,-345 -867,854 -106)))'),
                    ST_GEOMFROMTEXT(
                        'MULTIPOINT(157 69,-725 -189,-176 -41,676 375,33 -672,-76 47)')),
                ST_UNION(
                    ST_ENVELOPE(
                        ST_GEOMFROMTEXT(
                            'GEOMETRYCOLLECTION('
                                'LINESTRING(-896 100,-793 810,243 -525,650 -373,599 170,-554 -890),'
                                'POINT(945 -828),'
                                'POINT(945 -828),'
                                'LINESTRING(-896 100,-793 810,243 -525,650 -373,599 170,-554 -890),'
                                'POINT(945 -828),'
                                'MULTIPOINT(-47 307,-768 -425,-3 167,-170 30,-784 721,951 146,407 790,37 850,-466 738),'
                                'GEOMETRYCOLLECTION(),'
                                'MULTIPOINT(-47 307,-768 -425,-3 167,-170 30,-784 721,951 146,407 790,37 850,-466 738),'
                                'MULTIPOLYGON(((104 113,688 423,-859 602,272 978, 104 113)),'
                                             '((981 -394,189 -400,649 -325,-977 371,30 859,590 318,329 -894,-51 262,197 952,-846 -139,-920 399, 981 -394)),'
                                             '((-236 -759,834 757,857 747,437 -146,194 913,316 862,976 -491,-745 933,610 687,-149 -164,-803 -565,451 -275, -236 -759)),'
                                             '((572 96,-160 -607,529 930,-544 -132,458 294, 572 96))))')),
                    ST_CENTROID(ST_GEOMFROMTEXT('POINT(-939 -921)')))))),
    ST_INTERSECTION(
        ST_GEOMFROMTEXT(
            'MULTILINESTRING((541 -927,-414 316,-429 -444,212 260,-125 104,445 563,-713 -975,-976 514),'
                            '(-830 882,-377 914,-915 919,-535 -23,-508 979),'
                            '(806 347,-87 220,226 -22,-12 468,707 598,83 951,-592 701,833 964,270 -932,743 -514,231 469,-575 -122,-99 -245,416 465,801 -587))'),
        ST_GEOMFROMTEXT(
            'LINESTRING(-96 -182,-373 75,697 687,-881 -463,-557 -959,-493 810)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:355
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'), 
                                 ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:362
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('MULTIPOINT(0 0,100 100)'),
                          ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(),GEOMETRYCOLLECTION())')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:366
DO ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT('MULTIPOLYGON(((4 4,4 6,6 6,6 4,4 4, 4 4)),((0 0,0 10,10 10,10 0,0 0,0 0, 0 0)))'),
                           ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION()))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:374
DO ST_EQUALS(ST_CONVEXHULL(
                     ST_UNION(
                         ST_GEOMFROMTEXT(
                             'GEOMETRYCOLLECTION('
                                 'MULTIPOLYGON(((3 -7,9 8,7 7,-10 -8,0 7,10 1,1 -2,3 -8, 3 -7)),'
                                              '((-3 -4,-1 -4,-10 -3,-2 -8,0 3,9 -5,-7 6,-3 -9,-3 -7,6 -1,-3 4,0 -1,-5 0, -3 -4)),'
                                              '((-5 -7,8 -7,-6 -4,-10 10,3 -1, -5 -7))),'
                                  'MULTIPOINT(10 -3,-9 -6,-8 -4,3 -9,-6 10,-6 -10,-1 -5,9 -7,5 0,5 0),'
                                  'GEOMETRYCOLLECTION(),'
                                  'LINESTRING(-4 5,7 10,2 3,7 5,6 -8,1 9,4 -3,-3 0,-10 4,7 -3,-5 3,8 -9,-5 8,-2 2),'
                                  'POINT(4 9),MULTIPOINT(1 8,-8 5,-5 -3,1 -5,6 2,-1 -10))'),
                         ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'))),ST_GEOMFROMTEXT('POLYGON((-10 -8,-6 -10,-1 -10,8 -9,9 -7,10 -3,10 1,9 8,7 10,-10 10,-10 -8))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:388
DO ST_ASTEXT(ST_UNION(
                     ST_GEOMFROMTEXT(
                         'GEOMETRYCOLLECTION()'),
                     ST_GEOMFROMTEXT(
                         'GEOMETRYCOLLECTION('
                             'LINESTRING(-10 -1,-2 -9,0 6,2 2,-1 -10,9 -4,6 3),'
                             'MULTIPOINT(10 8,-7 -1,-9 6),'
                             'GEOMETRYCOLLECTION('
                                 'MULTILINESTRING((3 0,8 -5,-6 5,-8 -2,5 1,-1 3),'
                                                 '(4 -1,7 -9,2 -10,10 0,-4 -6,-2 0,9 -5),'
                                                 '(-10 7,5 -5,2 8)),'
                                 'POINT(6 6),'
                                 'MULTIPOLYGON(((-7 -8,6 1,-10 -2,9 10,-6 4,-5 -7,8 2,-8 -9,-6 5,9 -2,9 -7,0 10,-8 -5,3 6,-2 7, -7 -8)),'
                                              '((-2 -5,3 -2,8 -9, -2 -5)),'
                                              '((10 -8,6 -4,0 -10,-10 -7,-5 0,-1 -1,5 -3,-5 9,5 -1,-3 -5, 10 -8)),'
                                              '((-1 10,2 7,-4 -1, -1 10))),'
                                 'GEOMETRYCOLLECTION(),'
                                 'MULTILINESTRING((3 0,8 -5,-6 5,-8 -2,5 1,-1 3),'
                                                 '(4 -1,7 -9,2 -10,10 0,-4 -6,-2 0,9 -5),'
                                                 '(-10 7,5 -5,2 8)),'
                                 'MULTILINESTRING((3 0,8 -5,-6 5,-8 -2,5 1,-1 3),'
                                                 '(4 -1,7 -9,2 -10,10 0,-4 -6,-2 0,9 -5),'
                                                 '(-10 7,5 -5,2 8))),'
                             'GEOMETRYCOLLECTION('
                                 'MULTIPOINT(4 -10,-3 -8,9 10,-2 5,0 -7,-8 -4,-2 8,-8 1,5 -2,6 3,4 -9,5 -8,5 3,-7 -7),'
                                 'POINT(-7 1),'
                                 'LINESTRING(4 1,4 -2,2 0)),POINT(-5 -4))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:420
SELECT ST_ASTEXT(ST_UNION(
                       ST_ENVELOPE(
                             ST_GEOMFROMTEXT(
                                   'LINESTRING(5 9,-1 10,-2 -6,2 9,2 0,3 6,-3 3,9 -2,-3 -10,-7 -4,1 4)')),
                       ST_UNION(
                             ST_GEOMFROMTEXT(
                                   'MULTILINESTRING((6 -8,10 -8,3 0,-6 1,0 8,-1 8,-3 -3,6 -6,0 6,1 -6,-1 7,8 3),'
                                                   '(-9 -10,-4 0,0 1,-9 1,6 9,-8 7,-2 -6,2 10,-1 -5,3 -5,-1 -10))'),
                             ST_GEOMFROMTEXT(
                                    'MULTILINESTRING((8 7,2 6,-6 -8,-2 10,4 1,9 7,5 9,4 1,8 2,-2 10,8 -5))'))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:432
DO ST_ASTEXT(ST_UNION(
                       ST_INTERSECTION(
                             ST_GEOMFROMTEXT(
                                   'MULTIPOINT(7 2,-4 -5,6 -9,-7 3,-10 5,8 -6,0 -10,10 -4,8 -10,2 6,8 -4,-8 2,-4 2)'),
                             ST_GEOMFROMTEXT(
                                   'MULTIPOLYGON(((6 2,1 1,-4 5,1 4,-3 -4,-7 9,-10 2,-6 1,10 -7,0 1,9 4, 6 2)))')),
                       ST_UNION(
                             ST_GEOMFROMTEXT(
                                   'LINESTRING(-1 -5,0 -6,4 6,3 3,2 8,-2 6,-4 5,6 -7,-1 -1,-8 6,4 -2)'),
                             ST_GEOMFROMTEXT(
                                   'MULTIPOLYGON(((5 -4,-5 -9,-1 -6,-3 0,5 -2, 5 -4)),'
                                                '((-5 -10,-8 -2,-3 7,1 5,5 -10,1 -5,0 10,3 2,1 1, -5 -10)),'
                                                '((4 -2,6 3,7 5,1 2,8 -9,-10 -5,7 -10,-2 -9,-2 0,2 -8,-8 3,5 0, 4 -2)),'
                                                '((6 -4,0 4,-8 -2,10 -10,-6 5, 6 -4)))'))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:447
SELECT ST_CONTAINS(ST_UNION(
                         ST_INTERSECTION(
                               ST_GEOMFROMTEXT(
                                     'POINT(-3 3)'),
                               ST_GEOMFROMTEXT(
                                      'POLYGON((8 3,-2 9,-10 2,-10 -9,7 -1,4 1,7 6,5 -10,5 3,2 1,-10 0, 8 3))')),
                         ST_CONVEXHULL(
                               ST_GEOMFROMTEXT(
                                      'MULTIPOINT(8 -8,-7 5)'))),
                   ST_UNION(
                         ST_GEOMFROMTEXT('POINT(4 1)'),
                         ST_GEOMFROMTEXT('MULTIPOINT(-10 -10,5 -2,-6 -7,1 5,-3 0)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:465
DO ST_ISEMPTY(ST_INTERSECTION(
                      ST_UNION(
                          ST_GEOMFROMTEXT('MULTIPOINT(-9 4,10 -4,3 -10,-6 5,2 -4,-4 -8,1 10,4 10,6 6,9 2,9 4,-10 5,-6 7)'),
                          ST_GEOMFROMTEXT('MULTIPOLYGON(((3 5,-7 -2,-5 -1,1 -4,2 9,-9 -6,-6 10,-7 2,9 -2,-2 1,-1 4,-3 10, 3 5)),'
                                                       '((-8 4,-8 -1,0 8, -8 4)),'
                                                       '((0 7,-6 -1,6 -10,5 -2,7 2,9 4,-9 -4,2 10,-3 -7,2 -9,-7 -1,-8 9, 0 7)),'
                                                       '((-5 -5,-1 -9,1 3,5 -5,9 8,2 9,9 -1,6 -2,-2 6,1 -5,9 -8,-4 2,-6 0, -5 -5)))')),
                      ST_INTERSECTION(
                          ST_INTERSECTION(
                              ST_GEOMFROMTEXT('MULTIPOINT(0 -8,-5 1,8 5,9 -4,0 5,8 4,-6 7,6 9,10 0)'),
                              ST_GEOMFROMTEXT('MULTIPOLYGON(((2 0,-3 5,1 -4,0 10,3 9,-2 -9,9 -9,3 6,-9 -5,8 7,-3 1, 2 0)))')),
                      ST_UNION(
                          ST_GEOMFROMTEXT('MULTIPOLYGON(((-1 -9,7 -7,-6 6,9 6,5 -8,9 -9,5 -8,5 3,-8 9,10 8,10 -8, -1 -9)),'
                                                       '((8 -3,-5 0,2 -4,-8 -5,4 10,10 -8,5 3,-8 -9,-7 -2,8 9,-3 -3,-10 7,-10 -8,-7 -10,-5 -9, 8 -3)),'
                                                       '((4 9,8 -7,1 -10,9 6,-4 8,-7 1,3 -3,8 2,-10 3,-8 8,-3 1,2 0, 4 9)))'),
                          ST_GEOMFROMTEXT('LINESTRING(0 -3,8 9,10 -3,-8 7,4 4,8 -8,10 6,5 7)')))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:483
DO ST_ISEMPTY(ST_INTERSECTION(
                      ST_CONVEXHULL(
                          ST_GEOMFROMTEXT('POLYGON((0 10,-4 7,10 5,-8 -6,9 1,4 7,5 0,-3 -1,9 10,-7 -5, 0 10))')),
                  ST_UNION(
                          ST_GEOMFROMTEXT('MULTILINESTRING((1 3,10 -8,-5 -8,-10 8,-9 -10,-5 8,8 6,6 -6,5 -3,-3 -8,-6 1,7 8,-2 -2),'
                                                          '(5 -6,-6 -5,7 -5,8 6,0 7,-1 7,0 2,10 -7),'
                                                          '(-5 1,-10 -6,5 -3,1 -3,-3 -1,7 -1,-8 8,-4 -9,2 -3,4 -8,-3 5,-9 7,-10 9,-9 -9,5 -4))'),
                          ST_GEOMFROMTEXT('MULTIPOLYGON(((-10 0,-9 -8,4 -6,-8 6,0 -1,1 0,5 2,8 -5, -10 0)),'
                                                       '((-9 10,4 -8,-9 5,7 -9,-5 9,3 7,-5 -7,-4 -7,1 -7,10 2, -9 10)),'
                                                       '((-2 6,-2 -6,-7 -5,1 4,7 -4,5 10,7 4,-6 -4,0 4,-3 0,0 2, -2 6)))'))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:494
SELECT ST_ISEMPTY(ST_UNION(
                      ST_INTERSECTION(
                          ST_UNION(
                              ST_GEOMFROMTEXT('LINESTRING(7 -3,-1 6,1 3,4 2,-1 7,3 -4,1 10,-2 3,4 9,6 -2)'),
                              ST_GEOMFROMTEXT('MULTIPOLYGON(((-4 3,1 -6,5 -4,-3 1,-7 -6,4 4,4 -2,0 4,-7 -1,1 -2, -4 3)))')),
                          ST_UNION(
                              ST_GEOMFROMTEXT('MULTIPOINT(8 9,9 -1,0 3,10 6,-3 0,9 7,-10 -10,-8 -8,1 -3,-2 3,0 3,7 9,-4 7,-6 -6,6 6)'),
                              ST_GEOMFROMTEXT('MULTILINESTRING((-8 6,-4 0,-3 -8,-9 -4,-4 -10,-2 6,-4 6,4 10,0 1,2 3,-8 6,7 5,-1 7),'
                                                              '(2 7,4 7,6 -1,7 4,-9 3,3 7,-9 -7))'))),
                      ST_UNION(
                          ST_GEOMFROMTEXT('LINESTRING(-6 -6,-7 1,5 5,-1 0,5 5,-8 -6,10 -9,7 9,-2 -7,10 -1,-3 10)'),
                          ST_GEOMFROMTEXT('MULTILINESTRING((10 10,2 -9,-8 2,9 -2,-10 -4,10 7,-10 8,-4 7,-9 3,8 8))'))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:508
DO ST_SRID(
    ST_INTERSECTION(
        ST_UNION(
            ST_UNION(
                ST_GEOMFROMTEXT(
                    'MULTILINESTRING((3 7,-8 8,5 10,-7 0,-6 -2,7 4,-9 9,-10 -6,9 -8),'
                                    '(9 7,-6 1,-8 8,-8 -1,10 -7,-7 -6,-1 -8,0 8,-8 10,5 -2,-3 7,-5 -5))'),
                ST_GEOMFROMTEXT(
                    'MULTIPOLYGON(((-5 2,-1 -4,7 -1,-4 1,-7 4,-8 2,-4 -5,5 -3,-10 -6,-3 6,-2 8,5 -7,-10 -9,8 -1,2 -5, -5 2)),'
                                 '((-3 -8,-3 -3,-8 -1,-5 -8,-5 -9,8 -3,-1 -2,8 -4, -3 -8)),'
                                 '((3 -4,7 -1,-6 -8,4 -5,4 8,9 -6, 3 -4)))')),
            ST_CONVEXHULL(
                ST_GEOMFROMTEXT(
                    'GEOMETRYCOLLECTION('
                        'POLYGON((0 -1,10 5,-1 2,6 -1, 0 -1)),'
                        'POINT(-2 10),'
                        'POINT(-6 -1),'
                        'GEOMETRYCOLLECTION('
                            'MULTIPOLYGON(((3 -3,5 2,5 -1,-8 4,3 1,-9 0,9 -3,6 4,-3 1,-10 2,-10 -2,-2 5,0 -2, 3 -3)),'
                                         '((-6 8,2 4,-10 4,9 -10,4 5,-5 7,0 -5,8 -2,-8 -3,-7 1, -6 8)),'
                                         '((5 10,3 2,-2 7,-3 6,7 0,-1 9,-5 6,8 -2, 5 10))),'
                            'MULTILINESTRING((4 5,9 -10,10 10,2 -3,2 4,7 -8,6 6,-8 1,-6 -7,-7 -6,8 -4,-5 -5,0 9,10 -8)),'
                            'LINESTRING(7 9,8 3,-4 -2,-7 6,-9 -7,8 9,3 9,-4 -10,-10 9)))'))),
        ST_UNION(
            ST_CONVEXHULL(
                ST_GEOMFROMTEXT(
                    'MULTIPOLYGON(((6 -4,4 9,10 -4,3 -3,7 6,0 -10,-7 1,-2 -2,9 9,9 -8,6 -3,-3 3,-1 10,-3 4, 6 -4)),'
                    '((-6 2,2 1,-2 1,3 -7,0 -1,7 1,-4 -1,8 2,-9 8,-10 -10,-4 -8,9 6,1 -10,9 -8, -6 2)),'
                    '((-4 3,7 1,10 6,7 -5,-3 2,-2 6,-3 9,-7 -7,1 7,-3 10,9 5,-2 4,8 -3,-7 -9, -4 3)))')),
            ST_ENVELOPE(
                ST_UNION(
                    ST_CONVEXHULL(
                        ST_ENVELOPE(
                            ST_UNION(
                                ST_ENVELOPE(
                                    ST_GEOMFROMTEXT(
                                        'MULTIPOINT(-9 -10,2 -1,1 -2,-8 -1,-1 -2,-9 4,-6 -10,-6 9,4 0,-7 -8,8 -9,-2 -10)')),
                                ST_INTERSECTION(
                                    ST_UNION(
                                        ST_GEOMFROMTEXT(
                                            'POINT(-10 3)'),
                                        ST_GEOMFROMTEXT(
                                            'POLYGON((-1 -2,7 -1,3 0,-7 9,0 10,4 -1,-5 1,4 9,-9 -2,-3 -5,4 -6,7 5,9 4,3 0, -1 -2))')),
                                    ST_ENVELOPE(
                                        ST_CONVEXHULL(
                                            ST_GEOMFROMTEXT(
                                                'MULTILINESTRING((-3 2,1 10,1 9,-10 -2,2 7,-6 -8,-5 -1,10 0,6 -3),'
                                                '(-2 8,-4 6,-2 9,-4 8,-6 -7,8 9,6 6,5 -3,5 0,-8 2,-7 8,-10 -9),'
                                                '(-7 -9,0 3,10 1,7 3,-6 -5,-5 -3,6 -5,5 -4,-2 3,7 9,0 -1,-3 -1,-4 0))'))))))),
                    ST_UNION(
                        ST_INTERSECTION(
                            ST_GEOMFROMTEXT(
                                'POLYGON((0 3,9 9,-2 1,-9 -8,7 8,3 -2,-2 4,2 1,3 -9,6 -6, 0 3))'),
                            ST_GEOMFROMTEXT(
                                'GEOMETRYCOLLECTION('
                                    'MULTIPOLYGON(((-7 -8,-5 -10,-10 4,2 8,-7 -6,-4 -4,1 -10,-9 3,5 -9, -7 -8)),'
                                                 '((2 10,2 4,-7 -4,-5 1,-10 10,9 6,-4 -5, 2 10)),'
                                                 '((2 6,-5 4,-5 -2,-2 -8,-1 -3,10 4,-2 5,3 -5,-9 -7, 2 6)),'
                                                 '((-10 9,3 10,-5 -9, -10 9)),'
                                                 '((7 -2,3 -10,-3 2,5 3, 7 -2))),'
                                    'POLYGON((9 3,5 2,-8 1,1 -10,-1 -6,-8 3,-4 5,-4 10,6 3,4 -4,9 -5,-5 -4,1 -6, 9 3)),'
                                    'LINESTRING(-9 -8,2 10,-3 6,-10 5,6 -10,2 -10),'
                                    'MULTIPOLYGON(((-9 5,8 0,3 -6,3 0,8 -4,1 -2,-4 7,-2 -1,5 -1,-2 -8, -9 5))),'
                                    'GEOMETRYCOLLECTION('
                                        'MULTIPOLYGON(((10 -8,-8 -5,8 -7,9 9, 10 -8)),'
                                                     '((-10 -6,-3 0,8 -9,5 -8,-9 -3,3 3,-4 -1, -10 -6)),'
                                                     '((4 7,8 0,7 0,-2 -3,8 -8,-3 -6,9 -10,-8 -8,-10 -10,-4 0,2 2,3 4,1 -4, 4 7)))),'
                                    'POINT(-6 3),'
                                    'GEOMETRYCOLLECTION('
                                        'POINT(5 -8),'
                                        'GEOMETRYCOLLECTION(),'
                                        'MULTILINESTRING((4 10,1 5,-6 -6,3 -9,1 0,4 -9),'
                                                        '(10 1,-4 -1,-3 -7,-1 -10,-6 -8,5 -9,2 4,0 -3,2 -1,9 -6,-3 5),'
                                                        '(-8 0,5 -3,0 4,-2 -1,-4 2,-7 1,-5 -10,0 5,-3 -9,3 0)),'
                                        'POINT(5 -8)),'
                                    'MULTIPOINT(-2 -9,10 -2,-5 2,8 -10,3 -1,-8 9,-6 8,5 -7,-4 1,10 -4,6 -1,-9 4,-6 -5),'
                                    'GEOMETRYCOLLECTION())')),
                    ST_INTERSECTION(
                        ST_GEOMFROMTEXT(
                            'LINESTRING(4 -3,2 -10,5 -5,8 5,8 -3,-4 -9,2 -2,-3 4,-7 5,-9 -10)'),
                        ST_GEOMFROMTEXT('MULTIPOINT(-7 10,-9 8,3 3,5 5,10 -8,10 -9)'))))))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:593
SELECT ST_CONTAINS(
    ST_GEOMFROMTEXT(
        'GEOMETRYCOLLECTION('
            'GEOMETRYCOLLECTION('
                'GEOMETRYCOLLECTION('
                    'MULTILINESTRING((8 1,5 6)),'
                    'GEOMETRYCOLLECTION('
                        'LINESTRING(6 0,5 5,0 7,2 9,2 1,8 7,5 0,4 0,4 0),'
                        'POLYGON((1 4,2 9,7 1,1 4)),'
                        'GEOMETRYCOLLECTION('
                            'GEOMETRYCOLLECTION('
                                'MULTILINESTRING((6 2,2 6),(7 1,4 6)),'
                                'MULTIPOLYGON(((0 0,5 8,6 1,6 3,8 1,5 4,9 6,2 5,7 4,1 7,0 0))),'
                                'LINESTRING(6 2,3 1,0 4,4 6,5 2,0 5,9 0,1 7,4 2)))),'
                    'POLYGON((2 5,6 6,5 1,2 2,4 0,3 3,1 4,9 1,4 5,0 7,2 5))),'
                'MULTIPOLYGON(((9 0,5 2,5 6,9 3,1 8,7 6,8 2,4 8,3 3,9 7,9 0))),'
                'POLYGON((8 7,5 3,9 4,0 9,8 1,5 3,7 5,1 0,1 4,3 2,8 7)),'
                'POLYGON((6 4,3 9,8 0,6 4)),'
                'MULTIPOINT(6 0,9 1,4 1,2 2,6 9,4 8,9 6,9 1,5 0),'
                'LINESTRING(2 9,3 7,2 2,0 1,0 7,9 8,6 8,9 5,7 6),'
                'MULTIPOINT(9 9,1 6,6 8,5 0,6 7,3 7,8 4,6 7,9 9),'
                'MULTIPOINT(5 0,2 7,1 1,5 0,4 5,9 9,8 9,8 9,1 4),'
                'POINT(2 1)))'),
    ST_GEOMFROMTEXT(
        'GEOMETRYCOLLECTION('
            'GEOMETRYCOLLECTION('
                'GEOMETRYCOLLECTION('
                    'GEOMETRYCOLLECTION('
                        'GEOMETRYCOLLECTION('
                            'LINESTRING(6 3,9 0),'
                            'MULTILINESTRING((5 8,2 1),(2 6,9 7)),'
                            'LINESTRING(1 2,1 7,1 3,0 5,9 0,6 3,4 2,0 5,7 2)))),'
                'GEOMETRYCOLLECTION('
                    'GEOMETRYCOLLECTION('
                        'POINT(3 0),'
                        'MULTIPOINT(3 6,9 3),'
                        'MULTIPOINT(7 0,3 7,6 6,9 8,1 6,9 6,2 5,0 0,3 4))),'
                'LINESTRING(7 0,3 6,5 0,3 3,1 6,5 6,8 0,9 3,2 9),'
                'POINT(8 2),'
                'LINESTRING(8 1,1 1),'
                'LINESTRING(5 7,3 9),'
                'POINT(1 6),'
                'MULTIPOINT(0 1,0 1),'
                'MULTILINESTRING((3 8,5 3,1 0,8 4,2 7,8 2,2 6,9 1,9 1))))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:642
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0))'), ST_GEOMFROMTEXT('POLYGON((0 0,0 -10,10 -10,10 0,0 0))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:644
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0))'), ST_GEOMFROMTEXT('POLYGON((0 0,0 -10,10 -10,10 0,0 0))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:650
SELECT ST_CROSSES(ST_GEOMFROMTEXT('MULTIPOINT(0 0,3 3)'), ST_GEOMFROMTEXT('LINESTRING(1 1,10 10)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:652
SELECT ST_CROSSES(ST_GEOMFROMTEXT('MULTIPOINT(1 0,15 0,10 10)'), ST_GEOMFROMTEXT('MULTILINESTRING((15 0,20 0,20 20),(10 10,20 20,15 0))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:654
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('LINESTRING(15 10,10 0)'), ST_GEOMFROMTEXT('POINT(15 10)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:656
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('LINESTRING(15 5,15 25)'), ST_GEOMFROMTEXT('LINESTRING(15 5,15 25)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:658
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POLYGON((0 0,5 0,5 5,0 5,0 0),(1 1,3 1,3 3,1 3,1 1))'), ST_GEOMFROMTEXT('LINESTRING(3 3,10 10)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:660
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('POLYGON((0 0,5 0,5 5,0 5,0 0))'), ST_GEOMFROMTEXT('LINESTRING(1 2,5 5)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:662
SELECT ST_CROSSES(ST_GEOMFROMTEXT('MULTIPOINT(1 0,15 0,10 10)'), ST_GEOMFROMTEXT('LINESTRING(15 0,20 0,10 10,20 20)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:666
SELECT ST_CROSSES(ST_GEOMFROMTEXT('MULTIPOINT(1 0,15 0,10 10)'), ST_GEOMFROMTEXT('MULTILINESTRING((15 0,20 0,20 20,15 0))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:672
SELECT ST_CROSSES(ST_GEOMFROMTEXT('MULTIPOINT(5 0,10 10)'), ST_GEOMFROMTEXT('POLYGON((0 0,5 0,5 5,0 5, 0 0))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:674
SELECT ST_CROSSES(ST_GEOMFROMTEXT('MULTIPOINT(5 0,10 10,20 20)'), ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:690
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0))'),
                                 ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((4 4,4 6,6 6,6 4,4 4,4 4)),POLYGON((5 5,5 7,7 7,7 5,5 5)))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:697
SELECT ST_WITHIN(ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 5,10 10)'), ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:699
SELECT ST_WITHIN(ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,3 3)'), ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:705
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0))'), ST_GEOMFROMTEXT('MULTIPOINT(3 3,13 13)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:715
SELECT ST_EQUALS(ST_GEOMFROMTEXT('MULTIPOINT(2 2,3 3)'), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(2 2),POINT(3 3))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:721
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0))'), ST_GEOMFROMTEXT('MULTIPOINT(0 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:723
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0))'), ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 10)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:725
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0))'), ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 10,10 10)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:731
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0))'), ST_GEOMFROMTEXT('POLYGON((0 0,0 -10,10 10,0 0))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:733
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0)))'), ST_GEOMFROMTEXT('POLYGON((0 0,0 -10,10 10,0 0))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:735
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0))'), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 -10,10 10,0 0)))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:737
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0)))'),
                   ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 -10,10 10,0 0)))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:744
SELECT ST_CROSSES(ST_GEOMFROMTEXT('MULTIPOINT(2 2,14 14)'), ST_GEOMFROMTEXT('LINESTRING(0 0,4 4)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:746
SELECT ST_CROSSES(ST_GEOMFROMTEXT('MULTIPOINT(2 2,14 14)'), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,4 4))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:748
SELECT ST_CROSSES(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOINT(2 2,14 14))'), ST_GEOMFROMTEXT('LINESTRING(0 0,4 4)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:750
SELECT ST_CROSSES(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOINT(2 2,14 14))'), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,4 4))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:756
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('LINESTRING(0 0,2 2)'), ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:758
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,2 2))'), ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:760
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('LINESTRING(0 0,2 2)'), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:762
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,2 2))'), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:768
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'), ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:770
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'), ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:772
SELECT ST_DISJOINT(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'), ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:774
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'), ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:776
SELECT ST_EQUALS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'), ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:778
SELECT ST_WITHIN(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'), ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:780
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'), ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:782
SELECT ST_CROSSES(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'), ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:784
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'), ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:786
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(),GEOMETRYCOLLECTION())'), ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:788
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION()))'), ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:794
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('MULTIPOLYGON(((5 0,0 10,10 10,5 0,5 0,5 0,5 0)),((5 0,0 -10,10 -10,5 0,5 0,5 0,5 0)))'), ST_GEOMFROMTEXT('MULTIPOINT(5 2,5 -2)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:796
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)),((0 0,0 -5,-5 -5,-5 0,0 0)))'), ST_GEOMFROMTEXT('MULTIPOINT(4 2,-4 -2)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:798
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 5,5 5,5 0,0 0)),POLYGON((0 0,0 -5,-5 -5,-5 0,0 0)))'),
                   ST_GEOMFROMTEXT('MULTIPOINT(4 2,-4 -2)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:801
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((5 0,0 10,10 10,5 0,5 0,5 0,5 0)),POLYGON((5 0,0 -10,10 -10,5 0,5 0,5 0,5 0)))'),
                   ST_GEOMFROMTEXT('MULTIPOINT(5 2,5 -2)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:808
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('LINESTRING(0 0,5 0,10 0)'), ST_GEOMFROMTEXT('MULTIPOINT(10 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:810
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('LINESTRING(0 0,5 0,10 0)'), ST_GEOMFROMTEXT('MULTIPOINT(0 0,10 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:816
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0),(2 2,2 4,4 4,4 2,2 2))'),
                   ST_GEOMFROMTEXT('POLYGON((0 0,0 5,5 5,5 0,0 0))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:819
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0),(2 2,2 4,4 4,4 2,2 2),(6 6,6 8,8 8,8 6,6 6))'),
                   ST_GEOMFROMTEXT('POLYGON((0 0,0 5,5 5,5 0,0 0))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:826
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'),
                 ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0),(4 4,4 6,6 6,6 4,4 4)),POLYGON((4 4,4 6,6 6,4 4)))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:829
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0))'),
                 ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0),(4 4,4 6,6 6,6 4,4 4)),POLYGON((4 4,6 4,6 6,4 4)))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:836
SELECT ST_WITHIN(ST_GEOMFROMTEXT('MULTIPOINT(4 4,5 5)'),
                 ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0),(4 4,4 6,6 6,6 4,4 4)),POLYGON((4 4,4 6,6 6,6 4,4 4,4 4)))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:839
SELECT ST_WITHIN(ST_GEOMFROMTEXT('MULTIPOINT(4 4,3 3)'),
                 ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0),(4 4,4 6,6 6,6 4,4 4)),POLYGON((4 4,4 6,6 6,6 4,4 4,4 4)))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:846
SELECT ST_WITHIN(ST_GEOMFROMTEXT('POLYGON((0 0,0 5,5 5,5 0,0 0))'),
                 ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0),(2 2,2 4,4 4,4 2,2 2),(6 6,6 8,8 8,8 6,6 6))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:849
SELECT ST_WITHIN(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0))'),
                 ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0),(2 2,2 4,4 4,4 2,2 2))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:856
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('MULTIPOLYGON(((5 0,0 5,10 5,5 0)),((5 0,0 -5,10 -5,5 0)))'), ST_GEOMFROMTEXT('LINESTRING(5 -2,5 2)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:858
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('MULTIPOLYGON(((5 0,0 5,10 5,5 0)),((5 0,0 -5,10 -5,5 0)))'), ST_GEOMFROMTEXT('LINESTRING(5 -2,5 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:860
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('MULTIPOLYGON(((5 0,0 5,10 5,5 0)),((5 0,0 -5,10 -5,5 0)))'), ST_GEOMFROMTEXT('LINESTRING(5 -2,5 5)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:866
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0,0 0)),((0 0,0 -10,-10 -10,-10 0,0 0)))'),
                   ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:869
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0,0 0)),((0 0,0 -10,-10 -10,-10 0,0 0)))'),
                   ST_GEOMFROMTEXT('POLYGON((0 0,0 5,5 5,5 0,0 0))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:876
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0,0 0)),((0 0,0 -10,-10 -10,-10 0,0 0)))'),
                   ST_GEOMFROMTEXT('POLYGON((0 0,0 5,5 5,5 0,0 0))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:879
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0,0 0)),((0 0,0 -10,-10 -10,-10 0,0 0)))'),
                   ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:886
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0),(2 2,2 4,4 4,4 2,2 2))'), ST_GEOMFROMTEXT('MULTILINESTRING((11 11,20 20),(5 7, 4 1))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:888
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('POLYGON((5 0,0 5,-5 0,0 -5,5 0))'), ST_GEOMFROMTEXT('MULTILINESTRING((10 0, 18 12),(2 2, 2 1))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:894
SELECT ST_CROSSES(ST_GEOMFROMTEXT('MULTILINESTRING((6 6,15 15),(0 0,7 7))'), ST_GEOMFROMTEXT('POLYGON((5 5,5 15,15 15,15 5,5 5))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:896
SELECT ST_CROSSES(ST_GEOMFROMTEXT('MULTILINESTRING((15 15,6 6),(0 0,7 7))'), ST_GEOMFROMTEXT('POLYGON((5 5,5 15,15 15,15 5,5 5))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:902
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,5 5,0 0))'), ST_GEOMFROMTEXT('LINESTRING(3 7, 9 1)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:908
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0,5 5,0 0)))'), ST_GEOMFROMTEXT('MULTIPOINT(2 9, 1 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:910
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0,5 5,0 0)))'), ST_GEOMFROMTEXT('MULTIPOINT(7 4, 8 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:916
SELECT ST_DISJOINT(ST_GEOMFROMTEXT('LINESTRING(5 5,10 10)'), ST_GEOMFROMTEXT('LINESTRING(6 6,3 3)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:918
SELECT ST_DISJOINT(ST_GEOMFROMTEXT('LINESTRING(5 5,2 8)'), ST_GEOMFROMTEXT('LINESTRING(4 6,7 3)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:924
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0,0 0)),((0 0,0 -10,-10 -10,-10 0,0 0)))'),
                  ST_GEOMFROMTEXT('LINESTRING(5 5,0 0,10 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:927
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0,0 0)),((0 0,0 -10,-10 -10,-10 0,0 0)))'),
                  ST_GEOMFROMTEXT('LINESTRING(5 5,0 0,0 10)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:934
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0,0 0)),((0 0,0 -10,-10 -10,-10 0,0 0)))'),
                   ST_GEOMFROMTEXT('LINESTRING(5 5,0 0,10 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:937
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0,0 0)),((0 0,0 -10,-10 -10,-10 0,0 0)))'),
                   ST_GEOMFROMTEXT('LINESTRING(5 5,0 0,0 10)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:944
SELECT ST_WITHIN(ST_GEOMFROMTEXT('MULTILINESTRING((4 10, 3 10, 10 6),(5 0, 7 5, 9 10))'), ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,5 5,0 0))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:950
SELECT ST_CROSSES(ST_GEOMFROMTEXT('LINESTRING(3 10, 1 5, 1 10, 3 4, 7 8, 6 10, 10 2)'), ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:956
SELECT ST_WITHIN(ST_GEOMFROMTEXT('LINESTRING(2 9, 1 1, 10 1, 10 10, 1 10, 0 6, 5 6)'), ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0),(4 4,4 6,6 6,6 4,4 4))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:957
SELECT ST_WITHIN(ST_GEOMFROMTEXT('LINESTRING(2 3, 4 5, 0 6, 5 6)'), ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0),(4 4,4 6,6 6,6 4,4 4))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:963
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('MULTILINESTRING((2 5, 7 5, 8 3, 6 3, 4 0),(0 0,10 10))'), ST_GEOMFROMTEXT('LINESTRING(1 1, 5 5, 4 4)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:964
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('MULTILINESTRING((2 5, 7 5, 8 3, 6 3, 4 0),(4 0, 4 8, 0 4))'), ST_GEOMFROMTEXT('LINESTRING(4 1, 4 5, 4 4)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:965
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('MULTILINESTRING((5 0,5 5,5 10),(0 0,10 10))'), ST_GEOMFROMTEXT('LINESTRING(1 1,5 5,4 4)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:972
SELECT ST_INTERSECTS(ST_SYMDIFFERENCE(
                         ST_GEOMFROMTEXT(
                             'MULTIPOINT(1 0,8.5 0,5 1,8.3 4,7 -5.0)'),
                         ST_GEOMFROMTEXT(
                             'MULTIPOLYGON(((3 8,6 1,9.5 4,5 2,9 2,-1032.34324 -1032.34324,4 -4.6,4 2,3 8),'
                                           '(5 9,2 4,6 -.8,4 +.0,-0 1,8 9.6,5 9),'
                                           '(8 5,3 4,3 1,0 1,6 -.5,8 -7.0,8 5),'
                                           '(8 6,0 1,9 5,7 5,5 3,2.232432 0,8 6)),'
                                          '((5 1,7 7,-1032.34324 7,8 -1,5 0,5 1),'
                                           '(2 9,2.232432 +.6,2 8,4 -4.4,-1032.34324 9,9 +.6,8 1,-.0 1,1 2,7 2,6 -5,2 1,-2 9,2 9),'
                                           '(7 8,0 4,7 8)),'
                                          '((5 0,7 1,5 0)),'
                                          '((3 9,8 5,0 -1032.34324,7 +.9,3 9),'
                                           '(9 9,7 2,0.4 7,9 9),'
                                           '(1 4,4 0,0 2,6.9 6,2.232432 -.8,7 3,1 4)))')),
                     ST_UNION(ST_GEOMFROMTEXT('MULTILINESTRING((-.5 9,1 1,1 6,6 6),(6 -.5,6 -.2,6 9,2 4),(4 7),(8 7,5 5,9 3,8 -.3))'),
                              ST_GEOMFROMTEXT('POINT()')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:991
SELECT ST_TOUCHES(ST_INTERSECTION(
                      ST_GEOMFROMTEXT(
                          'POLYGON((6 9,0 0,10.0002 -6,6 9),'
                                  '(5 7,2 7,9 6,9 9,2 0,3 7,+.7 1,2.232432 9,8 +.3,5 7),'
                                  '(0 6,5 9,-.0 0,7 4,2 -3,2 7,9 2,0 6))'),
                      ST_GEOMFROMTEXT('POINT(7 8)',0)),
                  ST_DIFFERENCE(
                      ST_GEOMFROMWKB(
                          ST_ASWKB(MULTIPOINT(POINT(-3.4,2),POINT(9,5),POINT(8,9),POINT(-.0,-.7),POINT(8,1.8),POINT(-5.0,9),POINT(4,3),
                                     POINT(8,-9.9),POINT(1,9),POINT(+.7,3),POINT(1,1),POINT(1,0),POINT(+.3,.7),POINT(4,7),POINT(2,-.0)))),
                      ST_GEOMFROMWKB(ST_ASWKB(POINT(0,2)))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1004
SELECT ST_CONTAINS(ST_UNION(
                       ST_GEOMFROMWKB(ST_ASWKB(
                           GEOMETRYCOLLECTION(
                               POINT(1,6),
                               MULTIPOLYGON(
                                   POLYGON(LINESTRING(POINT(6,3),POINT(3,0),POINT(2.7,2),POINT(2,8),POINT(1,5.8),POINT(6,3))),
                                   POLYGON(LINESTRING(POINT(2,4),POINT(0,9),POINT(2,4)),
                                           LINESTRING(POINT(5,4),POINT(5,1),POINT(5,4)))),
                               MULTIPOLYGON(
                                   POLYGON(LINESTRING(POINT(1,9),POINT(-.9,.3),POINT(1,9)),
                                           LINESTRING(POINT(1,9),POINT(1,1.6),POINT(8,5),POINT(7,2),POINT(6,9.9),POINT(1,2),
                                                      POINT(0,0),POINT(7,3),POINT(2,6),POINT(8,3),POINT(4,-.8),POINT(1,9)),
                                           LINESTRING(POINT(1,8),POINT(3,3),POINT(+.5,9),POINT(-9.3,0),POINT(8,5),POINT(+.4,+.2),
                                                      POINT(7,+.6),POINT(7,7),POINT(2,4),POINT(2,2),POINT(6,0),POINT(1,8)),
                                           LINESTRING(POINT(6,0),POINT(8,2),POINT(0,1),POINT(-.9,.9),POINT(6,0)),
                                           LINESTRING(POINT(0,8),POINT(1,9),POINT(2,3),POINT(3,2),POINT(4,-3.2),POINT(7,6),POINT(4,9),
                                                      POINT(3,5),POINT(7,-.0),POINT(1,2),POINT(4,-.8),POINT(-2.3,7),POINT(9,4),POINT(0,8)),
                                           LINESTRING(POINT(3,6),POINT(5,7),POINT(2,2),POINT(3,2),POINT(7,1),POINT(2,2),
                                                      POINT(3,9),POINT(5,7),POINT(8,2),POINT(5,6),POINT(3,6))),
                                   POLYGON(LINESTRING(POINT(0,3),POINT(3,-.4),POINT(-.2,3),POINT(5,4.6),POINT(-2.7,8),POINT(0,3))))))),
                       ST_GEOMFROMTEXT('POINT(-1032.34324 -.9)')),
                   ST_UNION(
                       ST_GEOMFROMWKB(
                           ST_ASWKB(
                               ST_GEOMFROMTEXT(
                                   'GEOMETRYCOLLECTION('
                                       'MULTILINESTRING((5 5,6 3,+.8 -8,8 3),(2 2,1 3,8 4)),'
                                       'MULTIPOINT(2 3,9 3,9 7,+.2 0,1 2),'
                                       'MULTIPOLYGON(((2 1,2.232432 7.2,-0.7654 2,3 9,9 9,1 0,-0.7654 5,2 1),'
                                                     '(8 2,2 1,8 2),'
                                                     '(3 2,8.5 3,+.7 2,7 5,2 1,1 6,1 7,-9.4 6,3 2),'
                                                     '(5 9,7 +.5,5 9),'
                                                     '(6 8,-0.7654 1,6 8),'
                                                     '(0 9,9 0,5 4,6 -0.7654,-5 1,0 9))))'))),
                       ST_GEOMFROMTEXT('MULTIPOLYGON(((5 2,1 -0.7654,-6.3 9,6 3,2 6,7 6,4 -0.7654,2 +.2,-0.7654 9,5 2)))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1042
SELECT MBROVERLAPS(ST_INTERSECTION(
                       ST_GEOMFROMWKB(ST_ASWKB(
                           GEOMETRYCOLLECTION(
                               MULTILINESTRING(
                                   LINESTRING(POINT(3,3)),
                                   LINESTRING(POINT(3,5)),
                                   LINESTRING(POINT(8,0),POINT(6,0),POINT(9,7),POINT(5,6),POINT(7,5),POINT(-5.6,4)),
                                   LINESTRING(POINT(7,1),POINT(5,9),POINT(5,0),POINT(2,1),POINT(1,5),POINT(5,+.8),POINT(-.8,9),POINT(0,3),POINT(2.0,3)),
                                   LINESTRING(POINT(2,8),POINT(0,2),POINT(.5,-.2),POINT(2,1)),
                                   LINESTRING(POINT(9,8.8),POINT(-.3,.1),POINT(2,2),POINT(2,8))),
                               POLYGON(
                                   LINESTRING(POINT(6,8),POINT(4,1),POINT(6,8),POINT(-.2,2),POINT(6,6.3),POINT(3,7),POINT(4,7.1),POINT(6,8))),
                               MULTILINESTRING(
                                   LINESTRING(POINT(9,9)))))),
                       ST_GEOMFROMWKB(
                           ST_ASWKB(
                               ST_GEOMFROMTEXT(
                                   'MULTIPOLYGON(((6 4,3 3,-8.4 6,-.0 4,6 4)))')))),
                   ST_DIFFERENCE(
                       ST_GEOMFROMTEXT('LINESTRING(3.2 2)'),
                       ST_GEOMFROMTEXT('LINESTRING(7 3,-2 10.0002,1 6,3 7)',0)));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1066
DO ST_ASTEXT(ST_INTERSECTION(
                     ST_GEOMFROMTEXT('POLYGON((6 8, 4 1, 6 8, -0.2 2,6 6.3, 3 7, 4 7.1, 6 8))'),
                     ST_GEOMFROMTEXT('MULTIPOLYGON(((6 4,3 3,-8.4 6,-.0 4,6 4)))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1071
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(
                       'MULTIPOINT(189.7654 2)'),
                   ST_GEOMFROMWKB(ST_ASWKB(
                       GEOMETRYCOLLECTION(
                           MULTIPOINT(POINT(7,5),POINT(5,-.5),POINT(0,2),POINT(6.9,0)),
                           POLYGON(
                               LINESTRING(POINT(4,0),POINT(5,8),POINT(6.3,7),POINT(5,-.4),POINT(4,0))),
                           POLYGON(
                               LINESTRING(POINT(7,6),POINT(2,8),POINT(7,3),POINT(1,3),POINT(0,4),POINT(7,+.0),POINT(4,5),POINT(3,6),POINT(7,6)),
                               LINESTRING(POINT(2,5),POINT(4,7),POINT(6,5),POINT(4,-1.0),POINT(9,0),POINT(-1.9,-.6),POINT(9,0),POINT(2,5))),
                           MULTIPOINT(POINT(9,5),POINT(2,-0.7),POINT(6,1),POINT(1,1)),
                           LINESTRING(POINT(-.3,4),POINT(4,9),POINT(0,+.9),POINT(6.8,3),POINT(4,3),POINT(1,0.3)),
                           MULTIPOLYGON(
                               POLYGON(
                                   LINESTRING(POINT(7,2),POINT(0,5),POINT(7,2))),
                               POLYGON(
                                   LINESTRING(POINT(9,5),POINT(2,0),POINT(9,5)),
                                   LINESTRING(POINT(8,9),POINT(0,-6.9),POINT(5,3),POINT(0,1),POINT(7,0.9),POINT(3,0),POINT(+.4,0),POINT(3,6),POINT(8,9))),
                               POLYGON(
                                   LINESTRING(POINT(0,2),POINT(7,3),POINT(5,0),POINT(0,1),POINT(1,0),POINT(7,3),POINT(6,3),POINT(2,5),POINT(0,2))),
                               POLYGON(
                                   LINESTRING(POINT(8,9),POINT(8,1),POINT(-.9,-.8),POINT(4,6),POINT(8,9)),
                                   LINESTRING(POINT(2,8),POINT(6,7),POINT(8,+.2),POINT(5,-6.1),POINT(4,5),POINT(4,-.2),
                                              POINT(1,5),POINT(-3.6,5),POINT(6,3),POINT(2,8),POINT(7,1.2),POINT(2,8))))))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1099
DO ST_ASTEXT(ST_INTERSECTION(
                     ST_GEOMFROMWKB(ST_ASWKB(
                         GEOMETRYCOLLECTION(
                             POINT(7,7),
                             POLYGON(
                                 LINESTRING(POINT(4,9),POINT(5,6),POINT(9,-.9),POINT(8,8),POINT(1,1),POINT(5,5),
                                            POINT(8,-0.8),POINT(7,4),POINT(0,+.8),POINT(0,8),POINT(5,8),POINT(4,9))),
                             POLYGON(
                                 LINESTRING(POINT(2,2),POINT(3,9.5),POINT(2.2,1),POINT(-6.1,0),POINT(1,9),POINT(2,2)),
                                 LINESTRING(POINT(0,8),POINT(0,0),POINT(3,-8.6),POINT(0,7),POINT(2,-.9),POINT(0,9),POINT(8,0),POINT(7,0),POINT(0,8))),
                             POLYGON(
                                 LINESTRING(POINT(3,2),POINT(8,8),POINT(0,9),POINT(4,7.9),POINT(3,4),POINT(2,0),POINT(0,0),POINT(4,6.0),POINT(3,2))),
                             LINESTRING(POINT(5,2),POINT(9,2),POINT(7,5),POINT(5,1)),
                             MULTIPOINT(POINT(1,8),POINT(.6,8),POINT(.8,3))))),
                     ST_GEOMFROMTEXT(
                         'POLYGON((3 6,2 3,2 8,3 -1.6,4 -0.7654,3 6))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1118
SELECT MBREQUALS(ST_SYMDIFFERENCE(
                     ST_GEOMFROMTEXT(
                         'POINT(5 0)'),
                     ST_GEOMFROMTEXT(
                          'MULTIPOLYGON(((8 1,5 8,5 -5.7,9 8,5 9,8 1),'
                                        '(7 5,5 7.6,0 2,3 7,0 5,2 9,7 5)),'
                                       '((2 4,6 0,+.8 7,3 2,-4 8,2 -0,+.2 1,2 4)))')),
                 ST_UNION(ST_GEOMFROMWKB(
                              ST_ASWKB(
                                  ST_GEOMFROMTEXT(
                                      'POLYGON((7 3,2 7,7 3),'
                                              '(2 4,6 2,1 7,-2.7 5,0 4,-3.4 3,3 8,2 4),'
                                              '(8 0,189.7654 10.0002,9 1.1,1 0,6 -2.6,4 10.0002,1 8,8 0))'))),
                          ST_GEOMFROMTEXT('LINESTRING(6 1)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1135
SELECT ST_INTERSECTS(ST_SYMDIFFERENCE(
                         ST_GEOMFROMTEXT(
                             'MULTIPOINT(1 0,8.5 0,5 1,8.3 4,7 -5.0)'),
                         ST_GEOMFROMTEXT('MULTIPOLYGON(((3 8,6 1,9.5 4,5 2,9 2,-1032.34324 -1032.34324,4 -4.6,4 2,3 8),'
                                                       '(5 9,2 4,6 -.8,4 +.0,-0 1,8 9.6,5 9),'
                                                       '(8 5,3 4,3 1,0 1,6 -.5,8 -7.0,8 5),'
                                                       '(8 6,0 1,9 5,7 5,5 3,2.232432 0,8 6)),'
                                                      '((5 1,7 7,-1032.34324 7,8 -1,5 0,5 1),'
                                                       '(2 9,2.232432 +.6,2 8,4 -4.4,-1032.34324 9,9 +.6,8 1,-.0 1,1 2,7 2,6 -5,2 1,-2 9,2 9),'
                                                       '(7 8,0 4,7 8)),'
                                                      '((5 0,7 1,5 0)),'
                                                      '((3 9,8 5,0 -1032.34324,7 +.9,3 9),(9 9,7 2,0.4 7,9 9),(1 4,4 0,0 2,6.9 6,2.232432 -.8,7 3,1 4)))')),
                     ST_UNION(
                         ST_GEOMFROMTEXT(
                             'MULTILINESTRING((-.5 9,1 1,1 6,6 6),(6 -.5,6 -.2,6 9,2 4),(4 7),(8 7,5 5,9 3,8 -.3))'),
                         ST_GEOMFROMTEXT('POINT()')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1154
SELECT ST_INTERSECTS(ST_GEOMFROMWKB(ST_ASWKB(ST_GEOMFROMTEXT('MULTIPOLYGON(((4 4,9 10.0002,4 4),(5 0,2 6,5 0)))'))),
                     ST_GEOMFROMWKB(ST_ASWKB(MULTIPOINT(POINT(8,9)))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1158
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POINT(10 10)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1164
SELECT ST_ASTEXT(ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1165
SELECT ST_AREA(ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1166
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT(@star_of_elems)));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1167
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT(@star_of_elems)));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1168
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT(@star_of_elems)));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1171
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT(@star_of_elems), 1));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1173
SET @buf = ST_BUFFER(ST_GEOMFROMTEXT(@star_of_elems), 1);
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1176
SELECT st_area(@buf);
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1179
SELECT ST_ASTEXT(ST_BUFFER(@buf, 1));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1182
SELECT ST_ASTEXT(ST_CENTROID(@buf));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1185
SELECT ST_ASTEXT(ST_CONVEXHULL(@buf));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1187
SELECT ST_ASTEXT(ST_ENVELOPE(@buf));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1189
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_top)) as result;
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1191
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_of_elems)) as result;
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1198
DO ST_SYMDIFFERENCE(
      MULTIPOLYGON(
            POLYGON(
                  LINESTRING(POINT(61, 58), POINT(53, -3), POINT(-91, -19), POINT(61, 58)),
                  LINESTRING(POINT(-70, -6), POINT(-70, -6)))),
      LINESTRING(POINT(27, 6), POINT(19, 15), POINT(78, -36)));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1206
SELECT ST_SYMDIFFERENCE(
      MULTIPOLYGON(
            POLYGON(
                  LINESTRING(POINT(61, 58), POINT(53, -3), POINT(-91, -19), POINT(61, 58)),
                  LINESTRING(POINT(-70, -6), POINT(-70, -6)))),
      LINESTRING(POINT(27, 6), POINT(19, 15), POINT(78, -36)));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1218
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(
      LINESTRING(POINT(0,0), POINT(POW(2,32),POW(2,32)), POINT(POW(2,32),70)),
      ST_ENVELOPE(
            LINESTRING(POINT(POW(2,64),POWER(2,64)), POINT(4294967211,0)))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1228
DO ST_ISSIMPLE(ST_POLYGONFROMTEXT('POLYGON((1 1, 1 1, 1 1, 1 1, 1 1, 1 1, 1 1, 1 1))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1231
DO ST_ISSIMPLE(ST_POLYGONFROMTEXT('POLYGON((1 1, 1 1, 1 1, 1 1, 1 1, 1 1, 1 1, 1 1, 1 1))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1237
SELECT ST_ISSIMPLE(ST_LINESTRINGFROMTEXT('LINESTRING(0 0,1 0,2 0,2 0, 2 1, 1.5 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1239
SELECT ST_ISSIMPLE(ST_LINESTRINGFROMTEXT('LINESTRING(0 0,1 0,2 0,2 0,2 0, 2 1, 1.5 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1245
SELECT ST_ISSIMPLE(ST_MPOINTFROMWKB(ST_ASWKB(ST_MULTIPOINTFROMTEXT('MULTIPOINT(0 0, 0 0, 1 1, 2 2, 1 1)'))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1253
SELECT ST_EQUALS(ST_SYMDIFFERENCE(
ST_GEOMFROMTEXT('LINESTRING(-10 -9,-4 -4)'),
ST_GEOMFROMTEXT('MULTIPOINT(2 6,2 6,8 0,6 4,5 9,0 -9,0 -10,9 1,10 8,5 -9)')),
ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(-10 -9,-4 -4),POINT(0 -10),POINT(0 -9),POINT(2 6),POINT(5 -9),POINT(5 9),POINT(6 4),POINT(8 0),POINT(9 1),POINT(10 8))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1258
SELECT ST_EQUALS(ST_SYMDIFFERENCE(
ST_GEOMFROMTEXT('MULTIPOINT(2 6,2 6,8 0,6 4,5 9,0 -9,0 -10,9 1,10 8,5 -9)'),
ST_GEOMFROMTEXT('LINESTRING(-10 -9,-4 -4)')),
ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(-10 -9,-4 -4),POINT(0 -10),POINT(0 -9),POINT(2 6),POINT(5 -9),POINT(5 9),POINT(6 4),POINT(8 0),POINT(9 1),POINT(10 8))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1279
DO ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('POLYGON((0 0,0 4,0 8,0 0))'), ST_GEOMFROMTEXT('POINT(0 0)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1281
DO ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POLYGON((0 0,0 4,0 8,0 0))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1283
DO ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('POLYGON((0 0,0 4,0 8,0 0))'), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1285
DO ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))'), ST_GEOMFROMTEXT('POLYGON((0 0,0 4,0 8,0 0))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1288
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('POLYGON((0 0))'), ST_GEOMFROMTEXT('POINT(0 0)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1291
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POLYGON((0 0))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1294
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('POLYGON((0 0))'), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1297
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))'), ST_GEOMFROMTEXT('POLYGON((0 0))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1300
DO ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 4,0 8,0 0)))'), ST_GEOMFROMTEXT('POINT(0 0)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1302
DO ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 4,0 8,0 0)))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1304
DO ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 4,0 8,0 0)))'), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1306
DO ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))'), ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 4,0 8,0 0)))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1313
DO ST_ASTEXT(ST_SYMDIFFERENCE(
      ST_GEOMFROMTEXT('LINESTRING(6 -6,4 -2,5 -1,1 1,-10 10,-1 -10,-8 8,-4 -9,-4 -3,1 -9,5 -2,-4 0,3 5,0 -5)'),
      ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                            'MULTIPOLYGON(((0 2,-5 -9,7 1,-10 2,-7 1,6 0,0 -4, 0 2)),'
                                         '((-6 1,-5 8,-1 -3,-7 -6,-2 -8, -6 1))),'
                            'GEOMETRYCOLLECTION('
                                  'MULTIPOLYGON(((3 8,-6 -2,-9 8,2 4,-10 -9,1 -1,8 7,-8 3,1 -1,-8 10,-2 -7,-1 -10,-8 -8,-7 3, 3 8)),'
                                               '((-3 -2,3 -1,-8 -7,-3 5,-10 5,-6 3,8 3,4 -5,-5 10,0 9,-3 2,9 -1,-1 -6,7 -2, -3 -2)),'
                                               '((3 -9,4 1,-5 5,-9 6,-8 4, 3 -9)),((-10 10,-10 1,-3 -2, -10 10)),'
                                               '((3 -7,-1 2,-8 -2,9 -6,0 5,-1 -2,-4 -8,2 -6,-5 -10,-1 4, 3 -7))),'
                                  'MULTILINESTRING((4 -7,10 -4,3 4,-9 -9,3 -2,-6 -4,4 10,-3 -3,-1 6,-5 -2,1 0,-1 -9,-8 9,-4 9,-3 -2),'
                                                  '(-5 -7,-3 9,-6 -8,-3 0,-4 0,8 7,-4 9,-4 -6,-7 -9,9 6,10 -1)),'
                                  'GEOMETRYCOLLECTION(),'
                                  'POLYGON((2 -7,-2 -7,-2 2,-5 -6, 2 -7)),'
                                  'LINESTRING(-3 -7,-8 -3),'
                                  'GEOMETRYCOLLECTION(),'
                                  'LINESTRING(-3 -7,-8 -3)),'
                            'GEOMETRYCOLLECTION('
                                  'MULTIPOLYGON(((-10 8,10 -3,-3 5,-5 -10,10 -9,-8 4,5 -10,1 -8,3 -1,-10 10,-4 -6,-9 -8,-9 -5,2 2, -10 8)),'
                                               '((8 10,4 8,1 5,0 -7,6 8,-3 -1,-2 7, 8 10)),'
                                               '((-1 -8,10 -10,4 4,7 0,2 7,-2 0,6 -6,-8 5,-1 -5,2 6,10 -8,5 -2,8 5,-4 4,0 -2, -1 -8)),'
                                               '((6 -4,7 10,-8 0,-6 -2,7 -3,7 -5,8 -9,-9 9, 6 -4)),'
                                               '((-4 -2,1 -8,-5 -2,1 7,-10 -5,-8 4,-2 8,-8 1, -4 -2))),'
                                  'MULTILINESTRING((0 -8,-5 4,-3 -6),'
                                                  '(-1 6,7 -10,8 4,10 9),'
                                                  '(-4 9,0 8,-5 6,7 7,-2 0),'
                                                  '(-10 4,-7 -8,-4 9,-6 5,-9 7,10 -2,7 10,0 3,2 -10,-3 9,-6 4)),'
                                  'POINT(10 -10),'
                                  'POINT(10 -10),'
                                  'MULTIPOINT(3 9,1 -3,-7 -1,8 -3),'
                                  'MULTILINESTRING((0 -8,-5 4,-3 -6),'
                                                  '(-1 6,7 -10,8 4,10 9),'
                                                  '(-4 9,0 8,-5 6,7 7,-2 0),'
                                                  '(-10 4,-7 -8,-4 9,-6 5,-9 7,10 -2,7 10,0 3,2 -10,-3 9,-6 4))),'
                            'MULTILINESTRING((-3 -1,-8 -5,4 10),'
                                            '(-5 10,-5 -9,4 0,8 3,5 9)),'
                            'MULTIPOINT(0 -2,9 2,-6 0,8 -5,1 -2,8 0,9 6,-9 1,-5 -6,1 9,-6 -5,4 3,-2 -6))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1357
DO ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT('MULTIPOLYGON(((2 -6,10 -4,1 8, 2 -6)),'
                                                              '((-3 1,-7 2,3 -6,-1 2,3 8,-5 9,-10 9,9 9,4 4,-2 2,-5 8, -3 1)))'),
                                 ST_GEOMFROMTEXT('LINESTRING(-9 -6,7 -3,0 -5,-4 -9,-5 7,-7 7,8 -4,0 0,-5 2,2 8,1 -8,-5 3,-3 -9,-8 -2)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1363
DO ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT('LINESTRING(-9 -6,7 -3,0 -5,-4 -9,-5 7,-7 7,8 -4,0 0,-5 2,2 8,1 -8,-5 3,-3 -9,-8 -2)'),
                                 ST_GEOMFROMTEXT('MULTIPOLYGON(((2 -6,10 -4,1 8, 2 -6)),'
                                                 '((-3 1,-7 2,3 -6,-1 2,3 8,-5 9,-10 9,9 9,4 4,-2 2,-5 8, -3 1)))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1369
DO ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT('MULTIPOLYGON(((2 -6,10 -4,1 8, 2 -6)),'
                                                              '((-3 1,-7 2,3 -6,-1 2,3 8,-5 9,-10 9,9 9,4 4,-2 2,-5 8, -3 1)))'),
                                 ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                       'LINESTRING(-9 -6,7 -3,0 -5,-4 -9,-5 7,-7 7,8 -4,0 0,-5 2,2 8,1 -8,-5 3,-3 -9,-8 -2))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1376
DO ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                       'LINESTRING(-9 -6,7 -3,0 -5,-4 -9,-5 7,-7 7,8 -4,0 0,-5 2,2 8,1 -8,-5 3,-3 -9,-8 -2))'),
                                 ST_GEOMFROMTEXT('MULTIPOLYGON(((2 -6,10 -4,1 8, 2 -6)),'
                                                              '((-3 1,-7 2,3 -6,-1 2,3 8,-5 9,-10 9,9 9,4 4,-2 2,-5 8, -3 1)))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1382
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMWKB(ST_ASWKB(ST_GEOMFROMTEXT('MULTIPOLYGON(((7 0,-0.7654 0,-.3 -0.7654,-3 -2,0 7,8 3,7 0)))'))),
                                 ST_GEOMFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(4,9), POINT(0,2), POINT(-9.9,5), POINT(2.3,6), POINT(5,4), POINT(4,9)),
                                                        LINESTRING(POINT(3,2), POINT(5,-.3), POINT(3,2)),
                                                        LINESTRING(POINT(9,2), POINT(2.0,6), POINT(9,2)))))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1388
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(4,9), POINT(0,2), POINT(-9.9,5), POINT(2.3,6), POINT(5,4), POINT(4,9)),
                                                        LINESTRING(POINT(3,2), POINT(5,-.3), POINT(3,2)),
                                                        LINESTRING(POINT(9,2), POINT(2.0,6), POINT(9,2))))),
                                 ST_GEOMFROMWKB(ST_ASWKB(ST_GEOMFROMTEXT('MULTIPOLYGON(((7 0,-0.7654 0,-.3 -0.7654,-3 -2,0 7,8 3,7 0)))')))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1394
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMWKB(ST_ASWKB(ST_GEOMFROMTEXT('MULTIPOLYGON(((7 0,-0.7654 0,-.3 -0.7654,-3 -2,0 7,8 3,7 0)))'))),
                                 ST_GEOMFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(
                                                      POLYGON(LINESTRING(POINT(4,9), POINT(0,2), POINT(-9.9,5), POINT(2.3,6), POINT(5,4), POINT(4,9)),
                                                              LINESTRING(POINT(3,2), POINT(5,-.3), POINT(3,2)),
                                                              LINESTRING(POINT(9,2), POINT(2.0,6), POINT(9,2))))))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1401
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(
                                                      POLYGON(LINESTRING(POINT(4,9), POINT(0,2), POINT(-9.9,5), POINT(2.3,6), POINT(5,4), POINT(4,9)),
                                                              LINESTRING(POINT(3,2), POINT(5,-.3), POINT(3,2)),
                                                              LINESTRING(POINT(9,2), POINT(2.0,6), POINT(9,2)))))),
                                 ST_GEOMFROMWKB(ST_ASWKB(ST_GEOMFROMTEXT('MULTIPOLYGON(((7 0,-0.7654 0,-.3 -0.7654,-3 -2,0 7,8 3,7 0))))')))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1408
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMWKB(ST_ASWKB(MULTIPOLYGON(
                                                      POLYGON(LINESTRING(POINT(5,3), POINT(+.5,7), POINT(5,3))),
                                                      POLYGON(LINESTRING(POINT(2,4), POINT(-.0,0), POINT(1,2), POINT(2,+.2),POINT(1,4),POINT(2,4)))),0)),
                                 ST_GEOMFROMWKB(ST_ASWKB(POINT(5,8),0))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1414
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMWKB(ST_ASWKB(POINT(5,8)),0),
                                 ST_GEOMFROMWKB(ST_ASWKB(MULTIPOLYGON(
                                                      POLYGON(LINESTRING(POINT(5,3), POINT(+.5,7), POINT(5,3))),
                                                      POLYGON(LINESTRING(POINT(2,4),POINT(-.0,0), POINT(1,2), POINT(2,+.2), POINT(1,4), POINT(2,4)))),0))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1420
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMWKB(ST_ASWKB(MULTIPOLYGON(
                                                      POLYGON(LINESTRING(POINT(5,3), POINT(+.5,7), POINT(5,3))),
                                                      POLYGON(LINESTRING(POINT(2,4), POINT(-.0,0), POINT(1,2), POINT(2,+.2),POINT(1,4),POINT(2,4)))),0)),
                                 ST_GEOMFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(POINT(5,8),0)))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1426
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(POINT(5,8),0))),
                                 ST_GEOMFROMWKB(ST_ASWKB(MULTIPOLYGON(
                                                      POLYGON(LINESTRING(POINT(5,3), POINT(+.5,7), POINT(5,3))),
                                                      POLYGON(LINESTRING(POINT(2,4), POINT(-.0,0), POINT(1,2), POINT(2,+.2),POINT(1,4),POINT(2,4)))),0))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1431
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('MULTILINESTRING((9 2,8 -7,1 -7))'), ST_GEOMFROMTEXT('POINT(-6 8)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1433
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('POINT(-6 8)'), ST_GEOMFROMTEXT('MULTILINESTRING((9 2,8 -7,1 -7))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1435
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('POINT(7 10)'), ST_GEOMFROMTEXT('MULTILINESTRING((7 6,3 -4))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1437
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('MULTILINESTRING((7 6,3 -4))'), ST_GEOMFROMTEXT('POINT(7 10)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1440
DO ST_ASTEXT(ST_UNION(
      ST_GEOMFROMTEXT(
            'MULTIPOLYGON(((-8 -1,-6 -4,-5 10,-7 2,-4 -9,10 4,-2 -7,-4 -10, -8 -1, -8 -1)),'
                        '((-9 -8,3 -4,3 -3,-4 10,7 1,2 -10,-1 -1,-2 -9,-1 8,2 -7,-10 10,-10 4,-10 8,-6 -3,-3 4,-9 -8, -9 -8)))'),
      ST_GEOMFROMTEXT(
            'MULTIPOINT(1 -3,7 0,-2 0,-3 -6,-6 0,3 -7,-9 0)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1448
DO ST_ASTEXT(ST_UNION(
      ST_GEOMFROMTEXT(
            'MULTIPOINT(1 -3,7 0,-2 0,-3 -6,-6 0,3 -7,-9 0)'),
      ST_GEOMFROMTEXT(
            'MULTIPOLYGON(((-8 -1,-6 -4,-5 10,-7 2,-4 -9,10 4,-2 -7,-4 -10, -8 -1, -8 -1)),'
                         '((-9 -8,3 -4,3 -3,-4 10,7 1,2 -10,-1 -1,-2 -9,-1 8,2 -7,-10 10,-10 4,-10 8,-6 -3,-3 4,-9 -8, -9 -8)))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1456
DO ST_ASTEXT(ST_UNION(
      ST_GEOMFROMTEXT(
            'MULTIPOLYGON(((-8 -1,-6 -4,-5 10,-7 2,-4 -9,10 4,-2 -7,-4 -10, -8 -1, -8 -1)),'
                         '((-9 -8,3 -4,3 -3,-4 10,7 1,2 -10,-1 -1,-2 -9,-1 8,2 -7,-10 10,-10 4,-10 8,-6 -3,-3 4,-9 -8, -9 -8)))'),
      ST_GEOMFROMTEXT(
            'GEOMETRYCOLLECTION(MULTIPOINT(1 -3,7 0,-2 0,-3 -6,-6 0,3 -7,-9 0))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1464
DO ST_ASTEXT(ST_UNION(
      ST_GEOMFROMTEXT(
            'GEOMETRYCOLLECTION(MULTIPOINT(1 -3,7 0,-2 0,-3 -6,-6 0,3 -7,-9 0))'),
      ST_GEOMFROMTEXT(
            'MULTIPOLYGON(((-8 -1,-6 -4,-5 10,-7 2,-4 -9,10 4,-2 -7,-4 -10, -8 -1)),'
                         '((-9 -8,3 -4,3 -3,-4 10,7 1,2 -10,-1 -1,-2 -9,-1 8,2 -7,-10 10,-10 4,-10 8,-6 -3,-3 4,-9 -8,-9 -8)))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1472
DO ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('MULTIPOLYGON(((1 5,-2 2,0 4,-9 10,5 2,-3 3,1 5,1 5)))'), ST_GEOMFROMTEXT('POLYGON((-6 -4,4 4,5 -5,-7 5,-8 2,6 -5, -6 -4))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1475
DO ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('POLYGON((-6 -4,4 4,5 -5,-7 5,-8 2,6 -5, -6 -4))'), ST_GEOMFROMTEXT('MULTIPOLYGON(((1 5,-2 2,0 4,-9 10,5 2,-3 3,1 5,1 5)))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1478
DO ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('MULTIPOLYGON(((1 5,-2 2,0 4,-9 10,5 2,-3 3,1 5,1 5)))'),
                          ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((-6 -4,4 4,5 -5,-7 5,-8 2,6 -5, -6 -4)))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1482
DO ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((-6 -4,4 4,5 -5,-7 5,-8 2,6 -5, -6 -4)))'),
                          ST_GEOMFROMTEXT('MULTIPOLYGON(((1 5,-2 2,0 4,-9 10,5 2,-3 3,1 5,1 5)))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1490
SELECT ST_ASTEXT(
      ST_INTERSECTION(
            ST_GEOMFROMWKB(ST_ASWKB(
                  POLYGON(LINESTRING(POINT(3,4),POINT(1,9),POINT(3,4)),
                          LINESTRING(POINT(5,1),POINT(1,6),POINT(2,3),POINT(2,3),POINT(2,9),POINT(0,1),POINT(4,4),POINT(5,1)),
                          LINESTRING(POINT(7,3),POINT(8,3),POINT(4,4),POINT(3,8),POINT(4.2,9),POINT(6,4),POINT(8,8),POINT(-.7,1),POINT(7,3))))),
            ST_GEOMFROMWKB(ST_ASWKB(POINT(5,+.1)))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1499
DO ST_ASTEXT(
      ST_SYMDIFFERENCE(
            ST_GEOMFROMTEXT(
                  'GEOMETRYCOLLECTION('
                        'LINESTRING(8 -2,-2 -10,8 5),'
                        'MULTIPOINT(7 -6,9 1,-4 2,1 -8,-7 -4,1 0,5 0,-3 -8,-6 0,-6 2,5 -6,1 2,4 8,-5 -7),'
                        'POINT(5 2))'),
            ST_GEOMFROMTEXT('MULTIPOLYGON(((5 -1,-2 7,-9 6,-4 2,4 -7,-2 1,9 2,-7 9,6 0,8 0,-5 -9,-8 2,-6 4,10 2,5 -1)))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1509
SELECT ST_ASTEXT(
      ST_INTERSECTION(
            ST_GEOMFROMWKB(ST_ASWKB(
                  MULTIPOLYGON(
                        POLYGON(LINESTRING(POINT(2,2),POINT(6,0),POINT(2,2)),
                                LINESTRING(POINT(4,8),POINT(9,4),POINT(7,-.7),POINT(4,7),POINT(4,8)))))),
            ST_GEOMFROMWKB(
                  ST_ASWKB(
                        ST_GEOMFROMTEXT('MULTIPOINT(1 189.7654,41,-1032.34324 9,6.4 1,4 9)')))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1520
DO ST_ASTEXT(
      ST_SYMDIFFERENCE(
            ST_GEOMFROMTEXT(
                  'GEOMETRYCOLLECTION('
                        'GEOMETRYCOLLECTION(),'
                        'MULTIPOINT(-5 -2,7 -4,5 -10,4 1,6 -3,-2 4,6 9),'
                        'LINESTRING(8 4,0 -10,-10 10,-2 -9),'
                        'MULTILINESTRING((-3 1,-8 -7,-6 1,-7 0,-9 10,-3 -9,4 6,8 5),'
                                        '(7 -10,-10 10,-9 7,-8 9,-5 -8,-3 3,10 -1,8 1,-3 -7),'
                                        '(10 10,10 -2,-1 -10,-2 -2,-1 -1,-4 8,-9 9,-6 -9,10 -7,-4 5,8 9)))'),
            ST_GEOMFROMTEXT(
                  'MULTIPOLYGON(((8 2,8 10,1 10, 8 2)),'
                               '((-10 9,1 -5,7 10,8 -6,7 -9,5 5,-8 -3,10 -6,6 -2, -10 9)))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1535
SELECT ST_ASTEXT(
      ST_INTERSECTION(
            ST_GEOMFROMTEXT('MULTIPOLYGON(((2 9,-2 9,-3 -5)),((-10 6,1 6,3 -4,-1 6)))'),
            ST_GEOMFROMTEXT('MULTIPOINT(8 -2,-2 -5,9 -9,-4 -10,-9 -4,10 -3,9 10,-1 -5,-3 3)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1544
DO ST_ASTEXT(
      ST_SYMDIFFERENCE(
            ST_GEOMFROMTEXT('MULTIPOLYGON(((-2 3,3 2,-7 4,-8 -4,-8 8,4 3,-10 -4,0 6,-4 7,-9 3,-6 0,-1 -8,-5 -3,2 -6,-7 -7, -2 3)),'
                                         '((-8 -9,-4 7,-5 5,6 -9,-6 -4,-1 6,-7 8,-2 0,1 -4,-9 -5,2 -3,0 6,8 -6, -8 -9)),'
                                         '((-4 -5,-10 8,-1 -1,-5 -7,-5 5,0 6,10 1,6 -9,8 -4,6 7,-10 2,10 -8,0 -7,-4 -5)),'
                                         '((4 -9,7 -5,3 -6, 4 -9)),'
                                         '((-8 -4,5 4,-3 8,-10 -2,-3 -3,5 -8,9 -8,3 7,8 -1,8 4,-8 -4)))'),
            ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                  'LINESTRING(0 1,8 -9,-1 0,-9 -3,-9 10,-9 2,1 -4,-6 1,1 9,-9 -6,5 -7,3 10,2 -1,8 -4),'
                                  'POINT(4 8))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1556
SELECT ST_ASTEXT(
      ST_INTERSECTION(
            ST_GEOMFROMTEXT('MULTILINESTRING((3 -.7),(4 -1032.34324),(2 1,8 7),(7 5,-4 8,2.2 8,2 8,6 7))'),
            ST_GEOMFROMTEXT('POLYGON((5 2,+.1 0,5 2))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1562
SELECT ST_ASTEXT(
      ST_INTERSECTION(
            ST_GEOMFROMTEXT('POLYGON((5 3,6 7,-2.0 4,0 1,7 -0,5 3),(5 6,9 5,5 6))',0),ST_GEOMFROMTEXT('POINT(8 9)',0)));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1567
SELECT ST_ASTEXT(
      ST_UNION(
            ST_GEOMFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(9,0),POINT(7,1),POINT(9,0))))),
            ST_GEOMFROMWKB(ST_ASWKB(ST_GEOMFROMTEXT('MULTIPOINT(8 9,-9.9 6,7 8,7 5,1 -4)')))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1572
DO (SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                            'POINT(-6 -5),'
                                                            'LINESTRING(-6 -5,-6 -3,4 0,2 -7,-10 -3,0 -5,-10 -3,0 8,-6 -2,6 -9))'),
                                      ST_GEOMFROMTEXT('MULTIPOLYGON(((9 -3,-7 9,5 -7,9 -3)),((-7 9,8 -5,3 7,-3 -9,-4 -10,-1 9,-3 4,-4 10,1 5,0 3,-7 9)))'))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1578
SELECT ST_ASTEXT(ST_INTERSECTION(
    ST_GEOMFROMWKB(ST_ASWKB(
        MULTIPOLYGON(
            POLYGON(
                LINESTRING(POINT(1,5),POINT(-.1,6),POINT(6.9,2),POINT(1,5),POINT(9,-8.8),POINT(4,9),POINT(7,8),POINT(1,5)),
                LINESTRING(POINT(2,2),POINT(0,-.3),POINT(2,2)),
                LINESTRING(POINT(6,1),POINT(4,0.4),POINT(4,9),POINT(2,8),POINT(8,4),POINT(-9.8,-2.4),POINT(9.9,6),
                           POINT(1,7),POINT(7,6),POINT(6,0),POINT(6,1))))),0),
    ST_GEOMFROMWKB(ST_ASWKB(
        MULTILINESTRING(
            LINESTRING(POINT(1,2),POINT(3,8),POINT(2,9),POINT(7,+.5)),
            LINESTRING(POINT(2,0),POINT(9,6),POINT(7,4),POINT(.1,7),POINT(3,2),POINT(2.4,2),POINT(-1.1,5)),
            LINESTRING(POINT(8,5.1),POINT(-7.2,5),POINT(-.6,-.7),POINT(5,8),POINT(-4.0,4),POINT(9,4),POINT(2,7),POINT(7,7),POINT(3,8),POINT(2,3),
                       POINT(8.8,7),POINT(.9,8),POINT(3,1),POINT(1,9),POINT(5,4),POINT(4,0),POINT(4,9),POINT(2,0),POINT(6,6)),
            LINESTRING(POINT(8,8),POINT(+.8,+.1),POINT(+.6,-3.1),POINT(8,0),POINT(5,8),POINT(4,9),POINT(9,6)),
            LINESTRING(POINT(1,7),POINT(7,7),POINT(0,4),POINT(5,8)),
            LINESTRING(POINT(-.6,6)),
            LINESTRING(POINT(7,3),POINT(3,0),POINT(2,8),POINT(7,3),POINT(7,2),POINT(0,5),POINT(9,0)))),0)));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1598
SELECT ST_ASTEXT(ST_INTERSECTION(
    ST_GEOMFROMWKB(ST_ASWKB(
        POLYGON(
            LINESTRING(POINT(6,3),POINT(6,8),POINT(6,3)),
            LINESTRING(POINT(9,3),POINT(0,-.1),POINT(8,2),POINT(2.4,1),POINT(9,2),POINT(8,1.9),POINT(1,0),
                       POINT(5,9),POINT(8.1,-.5),POINT(0,-4.3),POINT(8,3),POINT(9,3))))),
    ST_GEOMFROMTEXT('POINT(0 +.3)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1607
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(2,8),POINT(2,5),POINT(2,8))),0)),
                                 ST_GEOMFROMTEXT('LINESTRING(6 6,-8 9,-4 4,1 2)',0)));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1611
SELECT ST_ASTEXT(ST_INTERSECTION(
    ST_GEOMFROMWKB(ST_ASWKB(
        POLYGON(
            LINESTRING(POINT(6,7),POINT(+.3,1),POINT(6,7))))),
    ST_GEOMFROMWKB(ST_ASWKB(
        LINESTRING(POINT(3,5),POINT(3,9),POINT(-2.5,-3.9),POINT(9,8),POINT(5,0),POINT(3,1),POINT(+.3,1.9),POINT(-.3,9),POINT(0,-3.3))))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1619
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMWKB(ST_ASWKB(ST_GEOMFROMTEXT('MULTILINESTRING((5 7,0.8 2,9 3,5 7),(5 3,-3 1))'))),
                                 ST_GEOMFROMWKB(ST_ASWKB(ST_GEOMFROMTEXT('POLYGON((1 5,+.8 -0.7654,1 5))')))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1623
DO ST_ASTEXT(
    ST_SYMDIFFERENCE(
        ST_GEOMFROMTEXT('POLYGON((0 4,-8 -1,1 9,0 4))'),
        ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                            'GEOMETRYCOLLECTION(),'
                            'GEOMETRYCOLLECTION(),'
                            'MULTIPOINT(-7 -6,-6 -3,5 -1,-8 7,-5 -4,-3 7,7 -7,7 -8,5 -1),'
                            'MULTIPOLYGON(((10 -1,-10 -8,-5 9,10 -1))),'
                            'MULTILINESTRING((1 -8,1 -4,-10 -8,-4 5,-4 0,-10 5,6 0,6 3,5 7,10 -8,-4 -3,-8 4,-7 6,-5 -7),'
                                            '(10 9,4 4,-2 6,8 4,-4 1,2 3,-7 8,-6 -3,3 8,-7 -10,-10 -1,-5 -7,2 1,-10 5)),'
                            'POLYGON((0 7,-3 4,-7 6,-6 9,2 -10,0 7)),'
                            'GEOMETRYCOLLECTION('
                                'MULTILINESTRING((3 10,-1 -2,8 4,-1 5,-6 0,9 0,-6 -2,8 9),'
                                                '(-4 -8,-4 -7,-2 7,8 -6,-2 -9,-6 -8,-7 -2,-7 6),'
                                                '(-4 0,1 10,4 3,-4 0,7 -1,-1 5,5 -8,5 1,5 -6),'
                                                '(-9 10,-4 1,-5 3,-6 6,-5 9,4 9,10 5,5 0),'
                                                '(4 10,3 -5,-1 5,-8 -3,0 -5,-7 5,3 0,3 -10,-7 0,5 1,1 5,3 -4,-10 7,-1 10,-8 0))),'
                            'MULTILINESTRING((-6 2,5 4,9 1,9 9)),'
                            'MULTILINESTRING((6 -5,-3 3,-6 8,9 -7,3 10,-9 -9,1 2,8 -9),'
                                            '(5 -10,6 -10,9 10,-1 -5,-8 4,-7 1,8 1,-2 9,3 5,-10 3,6 5,-9 7,-7 -7,-2 2,1 5),'
                                            '(-6 0,10 -1,2 4,9 3,1 -5),(6 8,-10 1,-3 3,10 6)),POINT(-3 0))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1646
SELECT ST_ASTEXT(
      ST_INTERSECTION(
            ST_GEOMFROMWKB(ST_ASWKB(ST_GEOMFROMTEXT('POLYGON((1 3,+.5 -1032.34324,1 3))')),0),
            ST_GEOMFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(POINT(2,.1),
                                              LINESTRING(POINT(4,7),POINT(3,5),POINT(-5.1,7),POINT(5,-3.6)),
                                              LINESTRING(POINT(6,3),POINT(5,3),POINT(0,1),POINT(8,7))),0))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1654
SELECT ST_ASTEXT(
      ST_INTERSECTION(
            ST_GEOMFROMWKB(
                  POLYGON(
                        LINESTRING(POINT(4,6),POINT(9,9),POINT(2,0),POINT(4,4),POINT(4,6)),
                        LINESTRING(POINT(7,5),POINT(4,2),POINT(4,5),POINT(-.8,5),POINT(7,5)),
                        LINESTRING(POINT(4,1),POINT(6,0),POINT(3,3),POINT(-1.8,4),POINT(4,1)),
                        LINESTRING(POINT(6,7),POINT(2,7),POINT(2,-.0),POINT(.1,-.4),POINT(4,5),POINT(6,7)),
                        LINESTRING(POINT(2,5),POINT(2,.6),POINT(4,3),POINT(3,8),POINT(2,5))),0),
            ST_GEOMFROMTEXT('LINESTRING(-.7 -.3,0 5,8 0,9 7)',0)));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1666
SELECT ST_ASTEXT(
      ST_INTERSECTION(
            ST_GEOMFROMTEXT(
                  'GEOMETRYCOLLECTION('
                        'POLYGON((3 1,5 2,3 1),(8 5,4 9,-4.6 6,2.0 0,4 -1032.34324,8 5)),'
                        'LINESTRING(0 +.6),'
                        'LINESTRING(4 189.7654,9 5,0 +.8,3 9))',0),
            ST_GEOMFROMWKB(
                  MULTIPOLYGON(
                        POLYGON(
                              LINESTRING(POINT(6,3),POINT(4,-.3),POINT(9,2),POINT(5,9),POINT(0,8),POINT(6,3))),
                        POLYGON(
                              LINESTRING(POINT(1,6),POINT(3,8),POINT(9,1),POINT(7,6),POINT(6,1),POINT(0,-.4),POINT(6,2),
                                         POINT(0,4),POINT(0,9),POINT(3,4),POINT(4,+.0),POINT(4,2),POINT(4,7),POINT(1,6))),
                        POLYGON(
                              LINESTRING(POINT(3,1),POINT(2,3),POINT(3,1)),
                              LINESTRING(POINT(6,7),POINT(2,4),POINT(6,7))),
                        POLYGON(
                              LINESTRING(POINT(1,0),POINT(8,3),POINT(3,7),POINT(4,3),POINT(9,5),POINT(1,0))),
                        POLYGON(
                              LINESTRING(POINT(6,4),POINT(-3.0,1),POINT(5,8),POINT(8,4),POINT(3,7),POINT(8,9),POINT(5,6),POINT(6,4)),
                               LINESTRING(POINT(5,5),POINT(2,0),POINT(1.3,9),POINT(+.2,9),POINT(6,6),POINT(.5,9),POINT(7,0),
                                          POINT(9,-.9),POINT(9,4),POINT(3,1),POINT(4,7),POINT(9,0),POINT(-.5,4),POINT(3,1),POINT(5,5)))),0)));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1695
SELECT ST_ASTEXT(
      ST_UNION(
            ST_GEOMFROMWKB(
                  ST_ASWKB(
                        ST_GEOMFROMTEXT('MULTILINESTRING((3 189.7654, 0 0, 10.0002 1, -1.2 0),'
                                                        '(3 4, 10.0002 6,2.7 2.232432, 8 6, 0 3),'
                                                        '(7.1 9, -4 -.8, -0.7654 7, 1 5, -0.7654 5,-6.7 -0.7654, 6 2.232432, 0 2.232432),'
                                                        '(8 3.9, 2 3, 3 8, 0 7, 1 6),'
                                                        '(8 3, 5 3, 9 4.4, 4 2.4),'
                                                        '(9 2.232432, -1032.34324 2.232432, -1.9 9),'
                                                        '(2.232432 6, 9 189.7654, 8 7, 5 6, 10.0002 8),'
                                                        '(2.232432 -6.3, 189.7654 9,3 3, 10.0002 -8.7, 3 -0.7654),'
                                                        '(5 -.3, 5 1, 6 2, 2.232432 5, 1 1, 9 10.0002,9 3, -1032.34324 1),'
                                                        '(1 7, 4 -0.7654, 3 7, -0.7654 8))'))),
                        ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                              'MULTIPOINT(0.8 2.232432, 6 -2, 2 -5, -9.06),'
                                              'MULTIPOINT(5 8, 9.3 7),'
                                              'POLYGON((4 1, -3.9 2, 1 0.6, 1 1, 4 1)),'
                                              'POINT(9 +.7),'
                                              'LINESTRING(189.7654 2, 4 -1032.34324, 9 0, 9 8),'
                                              'POLYGON((1 1, 0 +.0, 2 4, 7 9,9 -3, 3 -0.7654, 10.0002 7, 8 -1032.34324, 1 1)))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1721
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT(
                                       'GEOMETRYCOLLECTION(LINESTRING(9 -0.7654,3 -1032.34324,6 0))'),
                                 ST_GEOMFROMTEXT(
                                        'LINESTRING(0 1,-.7 6,9 6,-8.0 -.0,4 7)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1731
DO ST_ASTEXT(ST_UNION(
    ST_GEOMFROMTEXT('POINT(8 0.8)'),
    ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                        'POLYGON((7 2, 1 4, 5 6, +.3 -1032.34324, 7 2),'
                                '(7 4, 2 0, +.6 -1.4, -9 9, 8 7, 7 4),'
                                '(2 0, -.9 5, 2.232432 9, 2 4, 2.232432 1, 0 -1032.34324, 2 0)),'
                        'MULTIPOINT(-0.7654 2.232432,+.9 +.1, 8 3, 189.7654 -6, 4 -.5),'
                        'MULTIPOLYGON(((7 0, 7 1, 6 -9, 7 0))),'
                        'POLYGON((2 9, 9 2.232432, 1 189.7654, 2.232432 6, +.4 9, 189.7654 3, 6 2, 2 9),'
                                '(1 9, 3 -1, 189.7654 -0.7654, 1 9)),'
                        'MULTIPOINT(1 10.0002, 0 6, 8 3, 5 -0.7654),'
                        'POLYGON((6 3, -6.5 189.7654, -8 -1032.34324, +.4 3,-.2 1, -0.7654 -.0, 6 3)))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1749
DO ST_ASTEXT(ST_UNION(
    ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                        'MULTIPOINT(8 1, 5 9, 2.232432 2.232432, -1032.34324 7, 10.0002 6, 2 0.6))'),
    ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                        'MULTIPOINT(2.232432 -1032.34324, 2.232432 2.232432, 0.6 1, -0.7654 -.5),'
                        'POLYGON((6 5, 4 -1032.34324, 189.7654 -.5, 6 5)),'
                        'POLYGON((4 6, 7 1, -0.7654 10.0002, 0 10.0002, -3.5 -7, 5 6, 3 -7.7,2.232432 9, 4 6)))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1762
DO ST_ASTEXT(ST_SYMDIFFERENCE(
    ST_GEOMFROMTEXT('POLYGON((-4 0,7 -8,-5 1,1 9,-9 -7,9 6,-6 -9,-4 0))'),
    ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                        'MULTILINESTRING((5 8,-5 -8,3 -7,-2 -7,6 2,6 3,6 10,7 7,1 0,-6 -1,8 -4,-2 1,9 -10,4 -2)),'
                        'LINESTRING(-1 -2,10 -7,8 -5))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1769
DO ST_ASTEXT(ST_SYMDIFFERENCE(
    ST_GEOMFROMTEXT('POLYGON((-4 0,7 -8,-5 1,1 9,-9 -7,9 6,-6 -9,-4 0))'),
    ST_GEOMFROMTEXT('MULTILINESTRING((5 8,-5 -8,3 -7,-2 -7,6 2,6 3,6 10,7 7,1 0,-6 -1,8 -4,-2 1,9 -10,4 -2),(-1 -2,10 -7,8 -5))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1774
DO ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('POLYGON((-4 0,7 -8,-5 1,1 9,-9 -7,9 6,-6 -9,-4 0))'), ST_GEOMFROMTEXT('LINESTRING(-1 -2,10 -7,8 -5)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1780
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1789
DO ST_ASTEXT(ST_SYMDIFFERENCE(
    ST_GEOMFROMTEXT('MULTIPOLYGON(((7 -6,-2 8,-5 -4,2 7,4 9,0 -9,8 2,5 -2,9 0,-6 1,10 -10,7 -6)),'
                                 '((-7 -4,9 3,-9 8,0 -4,5 -9,-7 -4)),'
                                 '((-10 1,-5 -3,1 -1,-9 -5,10 -9,9 -7,-4 9,8 0,2 0,-10 1)))'),
    ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                        'POINT(-4 -1),'
                        'MULTIPOINT(3 1,-5 10,-5 -6,7 -10,5 -5,-10 -7,-8 7,9 0,6 -4,5 7),'
                        'LINESTRING(5 -8,-7 -6,-3 6,-3 1,-5 4,-1 0,8 5,5 1,-2 3,1 10,8 5,6 2,7 4),'
                        'MULTIPOINT(0 1,-7 -7,-3 -2,6 -1,-9 -9,2 6,-9 -6,-4 0,0 10))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1802
SELECT ST_ASTEXT(ST_DIFFERENCE(
    ST_GEOMFROMTEXT('LINESTRING(5 -8,-7 -6,-3 6,-3 1,-5 4,-1 0,8 5,5 1,-2 3, 1 10,8 5,6 2,7 4)'),
    ST_GEOMFROMTEXT('MULTILINESTRING((1.9375 1.875,1.7441860465116283 1.9302325581395348,-0.7692307692307692 2.6483516483516487,'
                                     '-2 3,-1.0071942446043165 5.316546762589928))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1811
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTILINESTRING((4 1,10 8,4 6,4 1,10 5,10 3))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1817
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(
    ST_GEOMFROMTEXT('MULTILINESTRING((2 5,-0.7654 2),'
                                    '(-1032.34324 4,1 5,9 7,3 9,0.2 5,1 -0.3),'
                                    '(1 0.9,1 6,1 -0.6,2.232432 -0.7654,0.9 3,1 5,-0.7654 9,3 0.1,9 0,-6 8,-0.7 8,0 1,-1032.34324 0))'),
    ST_GEOMFROMTEXT('LINESTRING(1 5,4 2,1 -1.1,1 6,1 189.7654,2 5,-0.7654 3)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1823
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(
    ST_GEOMFROMTEXT('LINESTRING(0 -3,5 4,6 6,-3 2,-3 0,-3 -10,9 -2,9 5,5 -5,-4 -8,9 0)'),
    ST_GEOMFROMTEXT('LINESTRING(-3 6,-3 0,-3 5,2 -3,-6 10,5 0,2 8,-6 1,10 -6)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1831
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(
    ST_GEOMFROMTEXT('LINESTRING(-2 -2,-4 0,1 -8,-2 6,8 5,-7 -8,3 0,4 -1,-7 10,-4 10)'),
    ST_GEOMFROMTEXT('LINESTRING(-5 -4,3 0,4 -1,7 -4,2 -1,-4 -1,-2 6)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1836
DO ST_ASTEXT(ST_INTERSECTION(
    ST_GEOMFROMWKB(
        ST_ASWKB(
            ST_GEOMFROMTEXT('MULTILINESTRING((1 5, -4.3 -.1),'
                                            '(0 6,8.6 6,189.7654 5,1 3,6 3,3 5,6 2.232432,0 4),'
                                            '(-6 5,1 2.232432),'
                                            '(3 -1032.34324,9 0,189.7654 1,-1.4 3,3 189.7654,+.3 10.0002,1 5,6 3,5 1,9 1,10.0002 -1032.34324,-0.7654 0,5 3, 3 4),'
                                            '(2.232432 2.232432,8.6 +.4,0.0 2.232432,4 0,-8.8 10.0002),'
                                            '(1 0,6 6,7 2,-0 8.4),'
                                            '(-0.7654 3,+.6 8,4 -1032.34324,1 6,0 4),'
                                            '(0 7,2 1,8 -7,7 -.7, -1032.34324 9), (5 0, 10.0002 4, 8 7, 3 3, -8.1 5))'))),
    ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                        'MULTIPOLYGON(((9 6,189.7654 10.0002,5.1 7,7 -0.7654,8 -.7,9 6),'
                                      '(3 7,10.0002 -1032.34324,5 5,2.232432 1,-.8 +.0,3 8,0 2.232432,3 7)),'
                                     '((7 5,1 3,1 0.8,2 -.5,3 6,6.6 3.7,2.232432 -1032.34324,+.2 10.0002,7 5),'
                                      '(0 8,10.0002 9,5 2,6 5,8 8,0 8)),'
                                     '((2 0,9 2.232432,9 -3,2 8,7 9,3 0,-1 -8.2,0 8,2 0),'
                                      '(5 2,2 3,9 5,6 1,10.0002 2.232432,-6.2 9,8 10.0002,9 3.0,5 -8.7,5 2))),'
                        'MULTILINESTRING((5 10.0002,2 7,-0.7654 0,5 3),'
                                        '(0 -0.7654,4 10.0002,4 +.1,-.8 3,-.1 8,10.0002 2,+.9 -1032.34324)))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1859
DO ST_ASTEXT(ST_INTERSECTION(
    ST_GEOMFROMWKB(
        ST_ASWKB(
            ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                'MULTILINESTRING((1 4, 6 5, 2 -1032.34324, 6.9 6),'
                                                '(6 3, 4 2, 7 0.8, 2 5),'
                                                '(0 9, 9 4, -0.1 10.0002, 0 +.5, 4 8, -3 7),'
                                                '(2 7, 5 -6),'
                                               '(9 -1032.34324, 2 0, 6 3, 2 2, 4 -1032.34324, 6 2.232432)),'
                                'MULTILINESTRING((-0.7 2.232432, +.3 -.5),'
                                                '(0 2, 7 -.3, 2.4 5, +.8 2)),'
                                'POLYGON((8 9, 9 0, 189.7654 8, 8 9),'
                                        '(9 5, 5 2, 2.232432 -.3, 4 3, 2 2, 10.0002 1.6, 1 6, 8 8, 3 3, 9 5),'
                                        '(4 5, 7 4, 2.232432 2.232432, 0 -.9, 0 189.7654, 2 2, 4 5),'
                                        '(7 9, 1 -3.6, 2.232432 2.232432, 6 1, 2.232432 6, 0 2.232432, 7 9)))'))),
    ST_GEOMFROMWKB(
        ST_ASWKB(
            ST_GEOMFROMTEXT('LINESTRING(0 -5, 5 10.0002)')))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1879
DO ST_ASTEXT(ST_UNION(
    ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                        'MULTIPOINT(1 1, 5 -3, 10.0002 1, -1032.34324 5, 9 1.1, 4.5 4, 5 0, -5.1 3),'
                        'MULTIPOINT(-1032.34324 5, 8 -1032.34324, -0.7654 3, -1032.34324 4, 1 1, 8 2),'
                        'POLYGON((7 2, 6.9 +.6, -0.7654 -.5, 2.4 7, 7 3, 7 2)))'),
    ST_GEOMFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(7,9), POINT(7,3), POINT(7,6), POINT(0,6), POINT(7,9)))))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1887
DO
ST_ASTEXT(ST_INTERSECTION(
    ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                        'MULTIPOINT(4 2, 2 4, 4 1, 5 -3.9, 10.0002 3, 2.232432 2, 189.7654 -.9, 7 7),'
                        'POLYGON((8 3, -0.7654 -.0, 10.0002 8, 1 6, 189.7654 4, -1032.34324 4, 8 3),'
                                '(2 7, 2.232432 0.5, 9 2, 2.232432 1, 9 5, 6 8, 8 -1032.34324, -9.7 -.1, 9.9 2, 1 5, 1 -.6, 10.0002 -.7, 1 4, 7.0 9, 2 7)),'
                        'MULTILINESTRING((1 8, 9 -0.7654, 5 7, +.0 -0.7654, 8 7),'
                                        '(8 1.1, 6 4, -.4 10.0002, -.3 -1, +.3 8)))'),
    ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                        'POINT(9 6.7),'
                        'MULTILINESTRING((5 0, 2.232432 -0.7654, 0 0, 10.0002 1),'
                                        '(9 0.6, -2.8 0, 2.232432 2.4),'
                                        '(1 -1032.34324, -1032.34324 -7.0, 1 0, 0 9, +.2 189.7654, 5 1),'
                                        '(-9.3 189.7654, 7 0, 10.0002 -1032.34324, 3 9.6, 9 10.0002),'
                                        '(1 8, 9 -0.7654, -0.7654 3, 8 5, 3 3)),'
                                        'POINT(-1032.34324 1))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1904
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(
    ST_GEOMFROMTEXT('MULTILINESTRING((-.4 2, 2.232432 3, 6 9, 8 189.7654, -1032.34324 5.4, 2.232432 9),'
                                    '(-1032.34324 3, 8 -1.6),'
                                    '(0 -.2, 8 1, -.5 7, 6 +.2))'),
    ST_GEOMFROMWKB(ST_ASWKB(MULTILINESTRING(
                       LINESTRING(POINT(-8,1), POINT(4.8,6), POINT(2,+.5)),
                       LINESTRING(POINT(10.0002,2), POINT(9,-1032.34324), POINT(.3,8), POINT(0,5), POINT(8,1), POINT(4,.4), POINT(2,8)),
                       LINESTRING(POINT(6,7), POINT(+.1,7), POINT(0,-.5)))))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1914
DO ST_ASTEXT(ST_INTERSECTION(
    ST_GEOMFROMWKB(
        ST_ASWKB(
            ST_GEOMFROMTEXT(
                'GEOMETRYCOLLECTION('
                    'MULTILINESTRING((4 -0.7654, -1032.34324 -1032.34324, 8 8, 1 0, 6 7, -1032.34324 -.0, -1032.34324 189.7654, 9 2, -9.6 -1032.34324, 5 6, 0 9.0)),'
                    'POINT(7 4),'
                    'LINESTRING(1 -.0, 6 2, 0 1, -2 -8.4, 0 7, -1032.34324 2.3, 6 3, -1032.34324 -1032.34324),'
                    'MULTILINESTRING((1 4, 6 5, 2 -1032.34324, 6.9 6),'
                                    '(6 3, 4 2, 7 0.8, 2 5),'
                                    '(0 9, 9 4, -0.1 10.0002, 0 +.5, 4 8, -3 7),'
                                    '(2 7, 5 -6),'
                                    '(9 -1032.34324, 2 0, 6 3, 2 2, 4 -1032.34324, 6 2.232432)),'
                    'MULTILINESTRING((-9.0 2, -5 0.8),'
                                    '(9 189.7654, 9 4, 3 -9, 9 2),'
                                    '(189.7654 9, 7 3, 5 189.7654, -1032.34324 4, -5.9 9)),'
                                    'POINT(1 -.2),'
                                    'LINESTRING(7 8, 6 1),'
                                    'POINT(2 2),'
                                    'LINESTRING(1 8, 0 189.7654, 1 -1032.34324, 8 2),'
                                    'MULTIPOLYGON(((2 8, 4 0, 3 9, 5 -3, 0 6, 6 1, 2 8))),'
                                    'LINESTRING(-0.7654 -.8, 8 1),'
                                    'POINT(7 9),'
                                    'MULTILINESTRING((-0.7 2.232432, +.3 -.5),'
                                                    '(0 2, 7 -.3, 2.4 5, +.8 2)),'
                                    'LINESTRING(10.0002 6.4, 189.7654 4, 189.7654 8, 3 5, 9 -2, 2 -1032.34324),'
                                    'POLYGON((8 9, 9 0, 189.7654 8, 8 9),'
                                            '(9 5, 5 2, 2.232432 -.3, 4 3, 2 2, 10.0002 1.6, 1 6, 8 8, 3 3, 9 5),'
                                            '(4 5, 7 4, 2.232432 2.232432, 0 -.9, 0 189.7654, 2 2, 4 5),'
                                            '(7 9, 1 -3.6, 2.232432 2.232432, 6 1, 2.232432 6, 0 2.232432, 7 9)),'
                                    'LINESTRING(3 1.2, -9 +.2),'
                                    'POINT(-.0 0),'
                                    'MULTIPOINT(-0.7654 -1032.34324, 3 189.7654, 4 6, -2.7 +.2, -1032.34324 6.5, 10.0002 -0.7654, 7 9))'))),
    ST_GEOMFROMWKB(
        ST_ASWKB(
            ST_GEOMFROMTEXT(
                'GEOMETRYCOLLECTION('
                    'POINT(5 -3),'
                    'POINT(189.7654 7),'
                    'LINESTRING(0 -5, 5 10.0002))')))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1956
DO ST_ASTEXT(ST_SYMDIFFERENCE(
    ST_UNION(
        ST_GEOMFROMTEXT('MULTIPOLYGON(((10 0,-10 -3,-10 6,-10 7,4 6,6 1,-9 -8,10 0)))'),
        ST_GEOMFROMTEXT('MULTILINESTRING((7 6,7 3,1 5,6 1,1 9,-6 -8,-7 -3,0 -3,7 -5,7 -2,-1 -9,-1 -6,7 7,-7 -10),'
                                        '(10 4,8 10,-3 8,2 3,9 2,9 7,-7 -4,-10 -7),'
                                        '(5 -3,-1 -3),'
                                        '(9 -9,-3 2,-1 -2,7 -1,9 9,-5 3,-8 5,-10 8,-2 -8,9 1))')),
    ST_UNION(
        ST_GEOMFROMTEXT('LINESTRING(-1 -6,-2 9,-9 -5,0 -6,10 -1,-2 3,4 -10)'),
        ST_GEOMFROMTEXT('POINT(2 -1)'))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1968
DO ST_ASTEXT(ST_SYMDIFFERENCE(
    ST_UNION(ST_GEOMFROMTEXT('POINT(7 -8)'),
             ST_GEOMFROMTEXT('MULTILINESTRING((-7 2,3 7,-5 9,-8 -10,-3 10,-8 6,-5 -10,3 -1),(5 6,3 2,9 -1,-7 -7,-10 -7,7 9,-9 2,7 10,-6 6))')),
    ST_UNION(ST_GEOMFROMTEXT('POINT(-9 5)'),
             ST_GEOMFROMTEXT('POLYGON((-7 -4,6 7,10 2,8 6,-2 8,-3 -7,-5 4,-1 10,7 -8,8 9,1 -8,-7 -4))'))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1974
DO ST_ASTEXT(ST_SYMDIFFERENCE(
    ST_SYMDIFFERENCE(
        ST_GEOMFROMTEXT('LINESTRING(3 8,-10 -5,3 5,-2 -9,6 2,-1 6,4 5,-3 3,-1 8,-2 -7,6 10,-1 -2,-1 10)'),
        ST_GEOMFROMTEXT('MULTIPOLYGON(((-5 3,-10 -4,-6 9,7 1,8 -7,-4 -8,-10 3,-5 3)),'
                                     '((8 -3,-5 -6,-9 9,9 10,-7 -7,6 -10,-1 -3,3 -5,6 2,-8 10,7 -9, 8 -3)),'
                                     '((6 10,-1 0,6 -8,-7 -1,6 -4,-2 7,8 -5,-6 10,9 -3,-1 -5,4 7,8 -3,6 10)))')),
    ST_UNION(
        ST_GEOMFROMTEXT('LINESTRING(5 -6,-6 -4,2 -2,4 -10,10 4,-7 4,7 3,1 -6,1 -2,5 -2,-5 8,-7 -2,2 8,3 -3,-7 -4)'),
        ST_GEOMFROMTEXT('MULTIPOINT(4 9,-7 -1,-9 1,-5 -3,8 -6,8 -7,10 5,9 8,-2 -8,3 -2,1 9)'))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1985
DO ST_ASTEXT(ST_SYMDIFFERENCE(
    ST_GEOMFROMTEXT('MULTILINESTRING((-3 9,3 -4,7 9,4 5,2 -6,-2 -1,-6 2))'),
    ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((-3 -8,0 -8,4 -8,0 -3,3 6,6 9,2 1,9 6,1 6,-8 -2,2 5,-1 5,-6 9,-3 -8)))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1990
DO ST_ASTEXT(ST_SYMDIFFERENCE(
    ST_SYMDIFFERENCE(
        ST_GEOMFROMTEXT('MULTIPOINT(10 -8,-2 6,-6 3,-3 7,7 -3,-8 -9,-3 9,-1 -7)'),
        ST_GEOMFROMTEXT('LINESTRING(-10 0,-4 4,9 5,-7 -8,3 -5,-9 5,0 -6,-9 -4,9 -1,0 -2,-9 4,-7 -8,4 0)')),
    ST_SYMDIFFERENCE(
        ST_GEOMFROMTEXT('MULTILINESTRING((6 -2,4 -9,3 3,0 -10,-10 -1,-4 0,0 1,-2 8,-3 -9),'
                                        '(7 0,10 -7,10 2,-2 9,-2 10,-7 -10,6 5,-3 10,7 6,2 -6,8 9,9 -4,3 -2,3 1))'),
        ST_GEOMFROMTEXT('MULTIPOLYGON(((-1 -1,7 4,1 10,-1 -1)),'
                                     '((-3 -9,2 8,5 6,3 -5,-5 4,-5 -7,-1 -7,3 5,-4 6,9 -4,-5 2,-5 9,-3 -9)))'))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2005
SELECT ST_ISVALID(
    ST_GEOMFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(
                       MULTIPOINT(POINT(8,-6.0), POINT(9,2), POINT(9,1), POINT(-0,6), POINT(8,6), POINT(4,3), POINT(.7,6)),
                       MULTIPOINT(POINT(8,-0.7654), POINT(2,7), POINT(8,-0.7654), POINT(-.0,7), POINT(.0,6), POINT(.9,+.4), POINT(6,2.232432)),
                       POLYGON(
                           LINESTRING(POINT(8,6), POINT(-.4,3), POINT(-9.8,2.232432), POINT(-1032.34324,8), POINT(2.232432,.8), POINT(8,6))),
                       POLYGON(
                           LINESTRING(POINT(0,9), POINT(3,1), POINT(3,0), POINT(3,2), POINT(0,9)))))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2018
SELECT ST_ASTEXT(ST_DIFFERENCE(
    ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                        'MULTIPOINT(-8 1,-8 1,-10 -3,-10 -1,-9 3),'
                        'POLYGON((8 -7,1 -7,-9 0,9 8,-9 7,-10 -2,5 3,8 -8,-10 0,-3 -8,2 9,-7 4,-2 -8,8 -7)))'),
    ST_GEOMFROMTEXT('LINESTRING(-7 4,-7 4,9 3,1 -2,-10 2)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2025
DO ST_ASTEXT(ST_SYMDIFFERENCE(
    ST_GEOMFROMTEXT('POLYGON((-10 -4,7 -3,7 4,-5 8,1 -7,-10 -4))'),
    ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                        'MULTIPOINT(6 6,3 -7,6 -10,2 8),'
                        'LINESTRING(0 -4,-2 2,-3 6,2 -3,-10 -4,5 -7,10 -1,-6 -1,7 4,-1 -4,6 0),'
                        'GEOMETRYCOLLECTION('
                            'MULTILINESTRING((8 8,4 8,2 -2,4 0,7 -7,-5 10,-6 -2,-7 -1,-1 5,-3 -1),'
                                            '(-7 10,1 0,-1 7,9 2,-2 6,-1 -1,-1 -1))))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2038
DO ST_ASTEXT(ST_DIFFERENCE(
    ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                        'POINT(-5 -4),'
                        'POLYGON((-5 1,7 -7,10 0,-10 8,-7 9,-5 1)))'),
    ST_GEOMFROMTEXT('LINESTRING(5 3,7 -3,5 0,-6 -9,-4 9,-3 -8,10 1,10 -9,5 -3,4 -2,1 -3,-8 -5,4 -7,-2 -8)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2045
DO ST_ASTEXT(ST_DIFFERENCE(
    ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                        'POINT(1 6),'
                        'GEOMETRYCOLLECTION('
                            'LINESTRING(-9 5,1 -4,-5 4,2 2,-3 7)),'
                        'LINESTRING(9 -4,-4 -10,-8 7,-6 8,-4 4,7 -5,-3 7,5 4,2 -1,8 6,9 5),'
                        'MULTIPOLYGON(((-3 -5,0 -10,6 8,-3 -5)),'
                                     '((1 -2,-6 1,-8 8,9 6,-10 9,7 9,1 -2))))'),
    ST_GEOMFROMTEXT('MULTILINESTRING((5 -6,0 1,5 -6,5 -8,1 -1,4 -2),'
                                    '(-7 8,1 2,-8 8,10 -9,-2 4,-8 7,-8 -2,7 2,10 4,9 0,0 -2,8 2))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2060
SELECT ST_ISVALID(
      ST_GEOMFROMTEXT(
            'GEOMETRYCOLLECTION('
                  'MULTILINESTRING((-7 -2,-9 3,-2 -8),(3 7,5 6,-7 -9,7 -1,-2 -8,2 9,4 6,-5 -5)),'
                  'MULTILINESTRING((2 -2,2 -3,2 -1,-10 7,1 -2,-2 0,-9 -2,10 5,-7 -8,-9 -1,1 -1,-2 3,5 -9,-8 -9,-10 -9)),'
                  'MULTIPOINT(-7 -5,6 9,7 4))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2071
SELECT ST_ISVALID(
      ST_CONVEXHULL(
            ST_UNION(
                  ST_GEOMFROMTEXT('MULTILINESTRING((1 -4,-4 9,-8 1,2 2,5 1,8 4,-8 3,3 10,-3 -2,0 9),'
                                                  '(-9 10,-10 -8,4 2,-3 -3,-2 3,10 4,2 -7,-1 0,5 6,-9 -10,-7 -6,8 -8,-10 1,8 5,-7 -6),'
                                                  '(2 -4,-5 10,3 -1,6 0))'),
                  ST_GEOMFROMTEXT('POINT(-8 -10)'))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2079
SELECT ST_ASTEXT(
      ST_UNION(
            ST_GEOMFROMTEXT('MULTILINESTRING((1 -4,-4 9,-8 1,2 2,5 1,8 4,-8 3,3 10,-3 -2,0 9),'
                                            '(-9 10,-10 -8,4 2,-3 -3,-2 3,10 4,2 -7,-1 0,5 6,-9 -10,-7 -6,8 -8,-10 1,8 5,-7 -6),'
                                            '(2 -4,-5 10,3 -1,6 0))'),
            ST_GEOMFROMTEXT('POINT(-8 -10)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2090
SELECT ST_ASTEXT(ST_VALIDATE(ST_GEOMFROMTEXT('POINT(0 0)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2092
SELECT ST_ASTEXT(ST_VALIDATE(ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2100
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0),(4 4,4 6,6 6,6 4,4 4))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2104
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0,0 0)),((14 14,14 16,16 16,16 14,14 14)))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2110
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0, 0 0))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2112
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0,0 0, 0 0)))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2170
SELECT ST_ASTEXT(ST_SIMPLIFY(0x000000000200000000000000000000000000000000, 1));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2177
SELECT ST_ASTEXT(
      ST_VALIDATE(
            ST_UNION(
                  ST_GEOMFROMTEXT('MULTIPOLYGON(((-7 -9,-3 7,0 -10,-6 5,10 10,-3 -4,7 9,2 -9,-7 -9)),((1 -10,-3 10,-2 5,1 -10)))'),
                  ST_GEOMFROMTEXT('POLYGON((6 10,-7 10,-1 -6,0 5,5 4,1 -9,1 3,-10 -7,-10 8,6 10))'))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2187
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOINT(19 -4,-2 -6,-8 2)'), 1));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2195
SELECT ST_ASTEXT(
      ST_BUFFER(
            ST_GEOMFROMTEXT('MULTILINESTRING((15 0,1 -18,-17 -13),(-10 -1,-5 -4,-15 4,1 -9,-5 1))'),
            61958,
            ST_BUFFER_STRATEGY('join_miter', 199)));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2201
SELECT ST_ISVALID(
      ST_BUFFER(
            ST_GEOMFROMTEXT('MULTILINESTRING((15 0,1 -18,-17 -13),(-10 -1,-5 -4,-15 4,1 -9,-5 1))'),
            61958,
            ST_BUFFER_STRATEGY('join_miter', 199)));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2207
SELECT ST_ISVALID(
	ST_BUFFER(
		ST_SYMDIFFERENCE(
			ST_GEOMFROMTEXT('LINESTRING(-2 0,-17 -11,12 1,-19 -12,-1 0)'),
			ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,-7 -6,11 0,18 13,-14 11,0 0),(6 9,4 -2,-1 3,6 9)))')),
		41751));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2241
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,0 1)'), 1));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2248
SELECT ST_AREA(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,0 1)'), 1)) > 0;
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2254
SELECT ST_AREA(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(1 1,1 1)'), 1)) > 0;
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2257
SELECT ST_AREA(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON(1 1,1 1,1 1,1 1)'), 1)) > 0;
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2260
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(1 1,1 1)'), 1));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2263
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON(1 1,1 1,1 1,1 1)'), 1));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2266
SELECT ST_AREA(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0, 0 8, 8 8, 8 10, -10 10, -10 0, 0 0))'), 1)) > 0;
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2269
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0, 0 8, 8 8, 8 10, -10 10, -10 0, 0 0))'), 1));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2272
SELECT ST_AREA(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,10 10,0 8,0 0))'), 1)) > 0;
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2274
SELECT ST_AREA(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((1 1,10 10,0 8,1 1))'), 1)) > 0;
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2277
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,10 10,0 8,0 0))'), 1));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2280
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((1 1,10 10,0 8,1 1))'), 1));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2283
SELECT ST_AREA(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((2 2,2 8,8 8,8 2,2 2))'), 1)) > 0;
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2285
SELECT ST_AREA(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((2 2,8 2,8 8,2 8,2 2))'), 1)) > 0;
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2288
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((2 2,2 8,8 8,8 2,2 2))'), 1));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2291
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((2 2,8 2,8 8,2 8,2 2))'), 1));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2298
SELECT ST_ASTEXT(
    ST_BUFFER(
        ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                            'MULTILINESTRING((12 -12,-15 19),(2 -9,-4 -8,18 3,-9 -8),(13 11,-15 9,-16 6,-17 5)),'
                            'LINESTRING(14 -16,-3 18,-13 -7,-10 1))'), 6561));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2319
SELECT ST_ASTEXT(ST_BUFFER(0x000000000200000000000000000000000000000000, 1));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2326
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,10 10,10 0,0 10)'), 20, ST_BUFFER_STRATEGY('end_flat')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2329
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 10),(10 0,0 10))'), 50, ST_BUFFER_STRATEGY('end_flat')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2335
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0),(4 4,4 6,6 6,6 4,4 4))'), -5));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2337
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0),(4 4,4 6,6 6,6 4,4 4))'), -10));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2339
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0))'), -10));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2358
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0)), POLYGON((10 10,10 20,20 20,20 10,10 10)))'), -1));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2360
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 5,5 5,5 0,0 0)), POLYGON((10 10,10 20,20 20,20 10,10 10)))'), -1));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2367
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOINT(5 13,9 -10,12 -7,-1 -16,-18 15,-13 -10,-1 5,12 -7)'), 1, ST_BUFFER_STRATEGY('point_circle',1)));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2374
SELECT ST_DISJOINT(
	ST_GEOMFROMTEXT('LINESTRING(-2305843009213693956 4611686018427387906, -33 -92, 78 83)'),
	ST_GEOMFROMTEXT('MULTILINESTRING((20 100, 31 -97, -46 57, -20 -4),(-71,-4))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2378
SELECT ST_DISJOINT(
	ST_GEOMFROMTEXT('LINESTRING(-2305843009213693956 4611686018427387906, -33 -92, 78 83)'),
	ST_GEOMFROMTEXT('LINESTRING(20 100, 31 -97, -46 57, -20 -4)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2386
DO(SELECT ST_BUFFER(
    ST_GEOMFROMTEXT("MULTILINESTRING((-58 19, 61 88),(1.922421e+307 1.520384e+308, 15 42, 89 -93, -89 -22),(-63 -5, -262141 -536870908, -3 87, 77 -69))")
    , 0x98));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2396
set @geom2 = 'LINESTRING(13115313.13 3600370.58,13115298.74 3600352.19,13115286.56 3600333.86)';
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6189
select st_intersects(st_geomfromtext(@geom2), st_buffer(st_geomfromtext(@geom1),50)) as a;
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6190
DROP TABLE IF EXISTS `t`;
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6191
CREATE TABLE `t` (
  `geo` geometry DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6194
insert into t values (st_geomfromtext(@geom1));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6197
CREATE TABLE `t1` (
  `geo` geometry DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6200
insert into t1 values (st_geomfromtext(@geom2));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6202
select t1.geo from t,t1 where st_intersects(t1.geo, st_buffer(t.geo,50));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6210
SELECT ST_IsValid(
	ST_Buffer(
		ST_GeomFromText('LINESTRING(-155.9300341531310000 4.1672727531600900, -14.0079144546799000 -12.2485554508160000, '
                                   '176.9503531590800000 -3.0930641354495000, 32.6863251871831000 -17.9691125862157000, '
                                   '-17.7739746299451000 41.3177973084700000, -36.0310834162082000 59.9486214620753000, '
                                   '153.1574937017440000 46.3007892930418000, 172.7795126069240000 19.5367061763707000, '
                                   '-85.6306040220105000 35.0128339347489000, -61.1404987988716000 0.3278080608359490, '
                                   '-127.5034592987520000 18.6202802642343000, 114.5567005754250000 -83.7227732658958000, '
                                   '-66.1134822881378000 -75.2141906159065000, -93.7363999307791000 49.3124773443269000, '
                                   '-8.7182702071584100 56.2071174970861000, 7.7959787229988800 60.8845281744769000, '
                                   '13.0420633931840000 58.8150539662759000, -89.9754374613871000 26.4546501154335000, '
                                   '-44.5746548960799000 -88.8122262334508000, -178.4807616092640000 10.7770331393820000, '
                                   '161.8238702890570000 -42.3894892597522000, 136.2382890452810000 28.6261570633511000, '
                                   '49.6788041059295000 61.7724885566963000, 52.7876201424690000 -61.9246644395984000, '
                                   '-162.7456296900030000 11.7183989853218000, 115.6208648232840000 51.0941612539320000, '
                                   '-48.7772321835054000 50.4339743128205000)'),
        5.9518403867035365));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6232
SELECT ST_IsValid(
    ST_GeomFromText('MULTIPOLYGON(((-40.314872143936725 -85.6567579487603,-53.1473643859603 -98.48925019078388, '
                                   '-41.29168745244485 -90.56754012573627,-40.314872143936725 -85.6567579487603)), '
                                   '((-186.91433298215597 -88.80210078879976,-192.54783347494038 -75.53420159905284, '
                                     '-192.7944062150986 -78.03769664281869,-186.91433298215597 -88.80210078879976)), '
                                   '((170.89089207158912 -44.35600339378721,191.8949969913326 -31.3460752560506, '
                                     '169.32805525181837 -43.07341636227523,170.89089207158912 -44.35600339378721)), '
                                   '((-2.6035109435630504 -13.058121512403435,26.839412016794036 43.97610638055074, '
                                     '26.974733141577826 43.72289807427111,26.97470368529088 43.722907009738066, '
                                     '-2.6035109435630504 -13.058121512403435)))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6248
do st_buffer( polygon(linestring(point(9192,27876), point(3,9), point(-1,5), point(128,4503599627370500)), linestring(point(-11,3), point(15,-14), point(4.992937e+306,1.784325e+307)))  , "6[8"     );
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6250
do st_buffer( polygon(linestring(point(-15,-15), point(1.311283e+308,2.479644e+307), point(-20,-9), point(-15,-15)), linestring(point(11,-4), point(10284,-21812), point(-12,17), point(70368744177660,-1152921504606846974), point(1048578,536870909)), linestring(point(-28066,-10001), point(2199023255555,33554436), point(8.807841e+306,1.047731e+308), point(1.421765e+308,1.614104e+308)))  , 549755813889   );
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6252
do st_buffer( polygon(linestring(point(-268435458,-12), point(27090,-14130), point(576460752303423492,549755813891)), linestring(point(268435453,65539), point(-4,10), point(-1,-8), point(1.428455e+308,1.631641e+308)), linestring(point(13,17), point(5,-4), point(17868,780), point(1.021010e+308,3.132483e+306), point(8796093022209,-2251799813685244)), linestring(point(-1,14), point(1.359055e+308,2.093312e+307), point(137438953475,-2047), point(-1,14)))  , 49316   );
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6254
do st_buffer( geometrycollection(point(5,4), multipolygon(polygon(linestring(point(44,25), point(268435458,17592186044420), point(-68719476739,-68719476735), point(44,25)), linestring(point(-9704,8028), point(1.017763e+308,4.420275e+307), point(134217729,72057594037927939)), linestring(point(27945,15972), point(18,34), point(13,24)), linestring(point(3.344397e+307,1.474666e+308), point(-28578,24802), point(10,-88), point(122535660419016670000000000000000000000.000000,142546802935424300000000000000000000000.000000)))), multilinestring(linestring(point(6.328801e+307,4.657308e+307), point(79,-1)), linestring(point(-67,74), point(1.584157e+308,4.498260e+306), point(-86,0)), linestring(point(-65,-70), point(21410,14883), point(-12,57)), linestring(point(1.438847e+308,3.780434e+307), point(-37,71), point(-26,15))))   , '5526-01-22'    );
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6256
do st_buffer( geometrycollection(polygon(linestring(point(2199023255551,524287), point(1.136487e+308,1.364636e+308), point(-10,-19)), linestring(point(144115188075855874,-1099511627775), point(-14,0), point(-4347,16243))))   , 0x169532   );
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6258
do st_buffer( multipolygon(polygon(linestring(point(19777,-21893), point(3.225945e+307,6.868234e+307), point(-40,-13))), polygon(linestring(point(-1322,4851), point(-1152921504606846977,72057594037927937), point(8.646364e+307,3.949086e+307), point(75,-69), point(8.499982e+307,3.944814e+307))))   , 948189399   );
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6260
do st_buffer( polygon(linestring(point(9,3), point(-2,-4), point(-8193,8388609)), linestring(point(-10,-2), point(32268,-2557), point(1.720358e+308,5.678670e+307), point(4.916335e+307,1.410315e+308), point(-268435455,-19)), linestring(point(-5,4), point(9.501669e+307,1.058829e+308), point(-422,-25737)))   , 0x94fd   );
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6262
do st_buffer( polygon(linestring(point(-14,14), point(1.336292e+308,3.975546e+307), point(-262148,2251799813685245), point(-14,14)), linestring(point(19,-8), point(-4398046511106,-1027), point(-13,7), point(19,-8)))    , 0x56   );
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6264
do st_buffer( polygon(linestring(point(1.050935e+308,1.405574e+308), point(12,-6), point(16270426021941148000000000000000000000.000000,220354304351410460000000000000000000000.000000), point(16,-1)), linestring(point(1073741825,7), point(4.395298e+307,1.391001e+308), point(2251799813685245,70368744177662)), linestring(point(6688,-12784), point(1.642959e+308,9.081471e+307), point(9,3), point(-1,15)), linestring(point(-20444,13227), point(1.421855e+308,6.359931e+307), point(-36028797018963966,144115188075855872), point(7.696665e+307,7.162705e+307), point(4.616100e+307,1.962868e+307)))  , 3147467309   );
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6266
do st_buffer( polygon(linestring(point(6,-2), point(6.675936e+307,6.698695e+307), point(9,17), point(17,-8), point(-13267,10214)), linestring(point(-15,3), point(12,-14), point(1.595635e+308,9.405896e+307), point(-6,-5), point(23989412930405084000000000000000000000.000000,320342831451636520000000000000000000000.000000)))   , 21604   );
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6268
do st_buffer( geometrycollection(multipoint(point(4094,262141), point(288230376151711744,65540)), polygon(linestring(point(21651,-296), point(7.682691e+307,5.782088e+307), point(131,-4099)), linestring(point(-34359738369,4094), point(-35184372088834,-576460752303423489), point(5,15), point(-11,-65532)), linestring(point(1,-6), point(2.077015e+307,9.133062e+307), point(-131069,-70368744177668))), polygon(linestring(point(-16380,-2097152), point(-16,6), point(64646494283694236000000000000000000000.000000,214181636942273530000000000000000000000.000000)), linestring(point(-1,17), point(91564461519059780000000000000000000000.000000,63319776236097772000000000000000000000.000000), point(-19,-18), point(12174,-1163)), linestring(point(4294967292,2305843009213693954), point(536870908,2251799813685248), point(-10,8), point(18,-15), point(-10,-5))))   , 0xd533   );
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6270
do st_buffer( geometrycollection(multipolygon(polygon(linestring(point(-47,-32), point(33554434,34359738368), point(5.363618e+306,4.915149e+307), point(221186288793352260000000000000000000000.000000,318888116187633820000000000000000000000.000000)), linestring(point(3.373147e+307,1.097849e+307), point(-2,58), point(-43,-18), point(268435452,2))), polygon(linestring(point(94,-46), point(536870908,137438953468), point(-70,-79), point(1022,-17592186044419)))), linestring(point(1.428889e+308,6.363539e+307), point(-85,-39), point(4294967300,510), point(-144115188075855868,2147483644)), multipoint(point(1.216065e+308,1.498275e+308), point(524285,65538)))  , '2328-04-12'    );
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6272
do st_buffer( polygon(linestring(point(-20,-10), point(-2051,137438953470), point(9007199254740995,536870914), point(5,-8), point(-20,-10)), linestring(point(0,-17), point(-3,-17), point(-6120,31704), point(-13,15), point(2199023255556,33554436)), linestring(point(0,-11), point(1.240916e+307,1.230029e+308), point(-8589934590,-536870916)))   , "4"     );
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6274
do st_buffer( multipolygon(polygon(linestring(point(71,9), point(9.673785e+307,6.840020e+307), point(49,28), point(71,9)), linestring(point(8247,-23317), point(1.518888e+308,1.307053e+308), point(13002,-32416)), linestring(point(-1,32), point(576460752303423487,1), point(-48,-98), point(-59,-95), point(-1,32))))   , 0x63   );
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6276
do st_buffer( polygon(linestring(point(9223372036854775810,4503599627370496), point(2,-14), point(1.057813e+308,6.695568e+307), point(-17795,-9201)), linestring(point(8589934595,65540), point(8,19), point(5.042026e+307,1.713291e+308), point(1073741826,9007199254740996)), linestring(point(-14,-7), point(2,-20), point(1.191471e+308,5.789499e+307), point(-14,-7)))  , 0xf9   );
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6278
do st_buffer( geometrycollection(multilinestring(linestring(point(-100,-1), point(1.689397e+307,1.481746e+308)), linestring(point(9.569350e+307,6.040646e+307), point(2,52), point(20719,-20779))), multipolygon(polygon(linestring(point(20681,1270), point(3.045367e+307,1.280043e+308), point(58,-75)), linestring(point(92,-73), point(1.323951e+308,1.648866e+308), point(14,-61), point(-8763,21584), point(8.536381e+306,2.841766e+307)), linestring(point(-99,-34), point(-18,40), point(34359738366,2147483646), point(-30617,-24434)))))   , 3613057409   );
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6280
do st_buffer( polygon(linestring(point(-18966,21965), point(1.797388e+308,1.945328e+307), point(-16,-11), point(-2199023255549,4611686018427387901), point(-18,-13)), linestring(point(31486,-9392), point(2,18), point(12,14), point(12,8), point(9,-15)), linestring(point(-13,2), point(36028797018963972,70368744177665), point(1.761152e+308,9.475919e+307), point(1.585099e+308,9.356514e+307), point(257321105224664410000000000000000000000.000000,313294288466175500000000000000000000000.000000)))   , 0xb79439   );
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6282
do st_buffer( polygon(linestring(point(-9,14), point(9,12), point(65532,1073741826)), linestring(point(-3537,16635), point(-8,8), point(4.544898e+307,1.276958e+308), point(28858,-28514)))   , '1987-09-29 11:12:09.425076'    );
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6284
do st_buffer( polygon(linestring(point(70368744177662,4503599627370498), point(12,-3), point(7.561703e+307,1.021736e+308)), linestring(point(11,16), point(28824,15779), point(14,-12), point(-15,13), point(11,16)), linestring(point(-13,-18), point(-3,-3), point(1.760789e+308,1.455799e+308), point(0,-17), point(-13,-18)))   , '480:22:53.391613'    );
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6286
do st_buffer( multipolygon(polygon(linestring(point(-94,-64), point(26,-72), point(1.128438e+308,1.056662e+308)), linestring(point(85,-58), point(144115188075855870,32770), point(17179869186,1152921504606846978))))   , -17535   );
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6288
do st_buffer( polygon(linestring(point(2,-8), point(1,17), point(-3,-15), point(1.149664e+307,1.717062e+307), point(1.410669e+308,5.228436e+307)), linestring(point(13,-11), point(6,9), point(536870910,72057594037927933)))   , -65534   );
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6290
do st_buffer( polygon(linestring(point(13,-20), point(9.017452e+307,9.232528e+307), point(-15,-11), point(13,-20)), linestring(point(28170,-17887), point(-6,-20), point(-20301,3465), point(2.878956e+307,1.851687e+307), point(-18,8)))  , 0x2409be882ee34e7b   );
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6292
do st_buffer( polygon(linestring(point(6,-1), point(1.703788e+308,1.736249e+308), point(8,-4), point(1.418474e+308,8.924021e+307)), linestring(point(-20,9), point(576460752303423487,288230376151711745), point(6,20), point(-14,-10), point(-23934,22390)), linestring(point(4194301,126), point(202376625515840940000000000000000000000.000000,115944597323370810000000000000000000000.000000), point(-16,7), point(4.096558e+307,8.103820e+307), point(16384,1099511627779)))   , 626278220   );
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6294
do st_buffer( polygon(linestring(point(1.234361e+308,1.118625e+308), point(-13,1), point(11,-12)), linestring(point(29137,-3438), point(1.137847e+308,1.340074e+308), point(-437,2275), point(-15,4), point(-27269,23198)), linestring(point(-2,18), point(131069,30), point(125,7), point(-2,18)), linestring(point(11,-7), point(-6,9), point(4.698483e+307,2.207992e+306)))    , -1152921504606846972   );
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6296
do st_buffer( polygon(linestring(point(262140,65537), point(11,-11), point(194743989698613950000000000000000000000.000000,289407735240774130000000000000000000000.000000), point(22933,26342)), linestring(point(2305843009213693956,34359738367), point(-30519,2568), point(7.523904e+307,1.274018e+307), point(5,12)))  , -2918556785199106584   );
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6298
do st_buffer( multipolygon(polygon(linestring(point(-3,-32), point(5.983690e+307,5.252259e+307), point(24883,27429)), linestring(point(100,25), point(-90,-37), point(524286,268435456), point(71,-67), point(64,72057594037927932))))   , 1152921504606846977   );
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6300
do st_buffer( multipolygon(polygon(linestring(point(-16,20), point(0,-43), point(-70,45), point(274877906948,288230376151711745), point(-16,20)), linestring(point(-48,81), point(5,92), point(76,-43), point(1.100472e+307,1.199671e+308), point(262146,17179869186)), linestring(point(-66,99), point(9,-46), point(1.519109e+308,1.506793e+308))))   , 0xf3   );
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6307
do st_difference(
  st_union(
    multilinestring(
          linestring(
            point(3.1e+307,1),
                point(5.1e+307,6.e+307),
                point(-1,-4),
                point(1,4294967295),
                point(3,-2),
                point(1,32732243452685474000000000),
                point(-1,7),
                point(1,1)
          ),
          linestring(
            point(9,5),
                point(1,4503599627370492),
                point(1,68719476734),
                point(4,-5),
                point(1.1e+308,2.1e+307),
                point(-1,-8)
          ),
          linestring(
            point(3.5e+307,9.e+307),
                point(1.1e+304,1.e+308),
                point(-9,-4)
          )
        ),
        polygon(
          linestring(
            point(1.1e+308,1.2e+308),
                point(-1,-9),
                point(1,1000000000000),
                point(1.1e+308,7.8e+307)
          ),
          linestring(
            point(3,2),
                point(8.e+307,1.e+308),
                point(1,1)
          ),
          linestring(
            point(258,2049),
                point(1,-3),
                point(1,1),
                point(-6,9)
          )
        )
  ),
  point(1,1)
);
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6373
SELECT ST_MakeEnvelope(POINT(1, 1), CONCAT((POINT(1, 1)), '1'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6375
SELECT ST_MakeEnvelope(POINT(2, -2), CAST(POINT(-7, -7) AS BINARY(48)));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6377
SELECT ST_MakeEnvelope(Export_Set(1, POINT(1, 1), 1), POINT(1, 1));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6379
SELECT ST_MakeEnvelope(Make_Set("38", 1, POINT(1, 1), 1, 1, 1), POINT(1,1));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6385
CREATE TABLE t(col_a INTEGER) ENGINE=InnoDB;
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6386
INSERT INTO t VALUES (0), (0), (0);
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6387
SELECT ST_IsValid(NULL) NOT IN (SELECT col_a FROM t) FROM t;
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6393
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT('POLYGON((1 8,-17 -13,19
-9,1 8))'), ST_GEOMFROMTEXT('POLYGON((8 6,5 7,-1 4,-8 -7,0 -17,8 6),(3 6,5
5,0 -2,3 6))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6402
do st_symdifference(
  st_linefromtext( multilinestring( linestring(point(1,1),point(1,1)), linestring(point(1,1),point(1,1)) ) ),
  st_distance(
     multipoint( point(1,1),point(1,1),point(1,1),point(1,1), point(1,1),point(1,1),point(1,1),point(1,1), point(1,1) ) ,
    st_intersection(
      multilinestring( linestring(point(2,4),point(10,1)) ),
      linestring(point(1,1),point(1e+308,1) ) )));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6414
SELECT ST_OVERLAPS(
  ST_GEOMFROMTEXT('POLYGON((2 2,2 8,8 8,8 2,2 2))'),
  ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(8 8,4 4,4 6,8 8))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6418
SELECT ST_OVERLAPS(
  ST_GEOMFROMTEXT('POLYGON((2 2,2 8,8 8,8 2,2 2))'),
  ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(2 2,4 4,4 6,2 2))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6426
SELECT ST_TOUCHES(
  ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(0 8,8 8,8 5,0 8))'),
  ST_GEOMFROMTEXT('POLYGON((0 8,-8 8,-8 5,0 8))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6430
SELECT ST_TOUCHES(
  ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(0 6,6 6,6 3,0 6))'),
  ST_GEOMFROMTEXT('POLYGON((0 6,-6 6,-6 3,0 6))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6439
do st_buffer(linestring(point(1,1),point(2,-1), point(1.765258e+308,4),point(-1,1),point(10,4)),'1');
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6442
do st_buffer( linestring( point(2199023255556,16777218), point(32770,8194), point(1.417733e+308,7.823620e+307), point(-8,-9), point(2147483649,20)),( 1099511627778 ) );
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6445
do st_buffer( linestring( point(-5,-8), point(2,8), point(2.160023e+307,1.937208e+307), point(-4,-3), point(-5,-4), point(8796093022208,281474976710653)), 0xbe );
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6447
do st_buffer( multilinestring( linestring( point(7,-4), point(-3,-5)), linestring( point(72057594037927936,15), point(72057594037927940,70368744177660), point(32771,36028797018963964), point(8589934589,2305843009213693953), point(7,2), point(9.300367e+307,9.649737e+307), point(-4092,-274877906946), point(5,10), point(-3,4))) , ( 4051744443 ) );
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6449
do st_buffer(
  multilinestring(
    linestring( point(-9,-10), point(0,-1), point(5,-10), point(-6,7), point(-7,7), point(5.041061e+307,9.926906e+307), point(6.870356e+307,1.064454e+307), point(35184372088830,288230376151711743), point(183673728842483250000000000000000000000.000000, 244323751784861950000000000000000000000.000000) ),
    linestring( point(-23530,-7131), point(-6,1), point(1,1), point(2,-6), point(32766,-4194302), point(-4,-6)),
    linestring( point(134217725,0), point(50336782742294697000000000000000000000.000000, 36696596077212901000000000000000000000.000000 ), point(7434,16486), point(3.025467e+307,8.926790e+307) ),
    linestring( point(2147483646,67108868), point(71328904281592545000000000000000000000.000000, 225041650340452780000000000000000000000.000000 ), point(-7,4), point(1.667154e+307,3.990414e+307 ) ) ) , ( 2061380362 ) );
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6460
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT('POLYGON((7 3,0 10,0
-6,9 -5,7 7,7 3),(0 8,2 3,2 -2,0 8))'), ST_GEOMFROMTEXT('POLYGON((0 6,0 8,-14
13,0 6))'))) AS result;
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6473
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('POLYGON((7 3,0 10,0 -6,9
-5,7 7,7 3),(0 8,2 3,2 -2,0 8))'), ST_GEOMFROMTEXT('POLYGON((0 8,-8 14,-11
18,-19 11,-3 1,0 8))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6477
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10
0,0 0),(0 8,4 4,4 6,0 8))'), ST_GEOMFROMTEXT('POLYGON((0 8,-8 8,-10 4,0
8))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6481
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('POLYGON((5 0,15 18,-14 11,5
0),(0 3,-1 4,5 0,0 3))'), ST_GEOMFROMTEXT('POLYGON((6 0,-5 0,-1 -12,6 0))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6488
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('POLYGON((7 0,10 -3,7 1,7
0))'), ST_GEOMFROMTEXT('POLYGON((7 4,-14 10,7 -17,7 4),(7 1,0 3,-2 4,7
1))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6492
SELECT ST_ISVALID(ST_UNION(ST_GEOMFROMTEXT('POLYGON((7 0,10 -3,7 1,7
0))'), ST_GEOMFROMTEXT('POLYGON((7 4,-14 10,7 -17,7 4),(7 1,0 3,-2 4,7
1))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6500
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10
10,10 0,0 0 ),(0 8,4 4,4 6,0 8))'), ST_GEOMFROMTEXT('POLYGON((0 8,-8 8,-2 2,0
8))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6510
do st_astext( ( _utf32', ,*') regexp 13946);
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6513
do st_aswkb( ( _utf32', ,*') regexp 13946);
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6516
do st_centroid( ( _utf32', ,*') regexp 13946);
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6519
do st_contains( ( _utf32', ,*') regexp 13946, ( _utf32', ,*') regexp 13946);
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6522
do st_convexhull( ( _utf32', ,*') regexp 13946);
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6525
do st_distance_sphere( ( ( _utf32', ,*') regexp 13946), 1, 42);
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6528
do st_envelope( ( _utf32', ,*') regexp 13946);
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6531
do st_geometrytype( ( _utf32', ,*') regexp 13946);
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6534
do st_geomfromtext( ( _utf32', ,*') regexp 13946);
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6537
do st_issimple( ( _utf32', ,*') regexp 13946);
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6540
do st_isvalid( ( _utf32', ,*') regexp 13946);
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6543
do st_latitude( ( _utf32', ,*') regexp 13946);
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6546
do st_makeenvelope( ( _utf32', ,*') regexp 13946, 'POINT(0 0)');
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6549
do st_simplify( ( _utf32', ,*') regexp 13946, 'POINT(0 0)');
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6552
do st_srid( st_pointfromtext(( _utf32', ,*') regexp 13946));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6555
do st_validate( ( _utf32', ,*') regexp 13946);
--#
-- source: suite/gis/t/gis_not_ubsan.test:17
do st_symdifference(
  st_makeenvelope(point(1,2398046010000),point(30000,1)),
  st_convexhull(
    st_makeenvelope(point(120115188075850000,12000),point(8000,10000))
  )
);
--#
-- source: suite/gis/t/gis_not_ubsan.test:24
do st_symdifference(
 st_envelope(
  multipoint(
   point(-28011,4652.2100),
   point(2667,-32449)
  )
 ),
 st_makeenvelope(
  point(-8560,2305843009213693948),
  point(-2087,68)
 )
);
--#
-- source: suite/gis/t/gis_not_ubsan.test:37
do st_symdifference(
  st_makeenvelope(point(2,28951),point(17237,5514.6191)),
  st_makeenvelope(point(11192,-20054) , point(8128,144115188075855874))
);
--#
-- source: suite/gis/t/gis_not_ubsan.test:42
do st_symdifference(
  st_makeenvelope(point(16781,8388611),point(-15032,-2251799813685244)),
  st_makeenvelope(point(-21087,31851),point(18514,20243))
);
--#
-- source: suite/gis/t/gis_ubsan.test:5
DO ST_Validate(ST_MakeEnvelope(POINT(29509,1152921504606846980),
                               POINT(-19262,1413)));
--#
-- source: suite/gis/t/gis_ubsan.test:7
DO ST_Validate(ST_MakeEnvelope(POINT(-26747,2199023255549),
                               POINT(536870909,-6461)));
--#
-- source: suite/gis/t/gis_ubsan.test:9
DO ST_Validate(ST_MakeEnvelope(POINT(-18674,1152921504606846978),
                               POINT(-26333,-5942)));
--#
-- source: suite/gis/t/gis_ubsan.test:11
DO ST_Validate(ST_MakeEnvelope(POINT(-7090,731),
                               POINT(12542,-576460752303423485)));
--#
-- source: suite/gis/t/gis_ubsan.test:13
DO ST_Validate(ST_MakeEnvelope(POINT(-5418,1152921504606846977),
                               POINT(-1971,1207)));
--#
-- source: suite/gis/t/gis_ubsan.test:19
DO ST_Buffer(
    GEOMETRYCOLLECTION(LINESTRING(
        POINT(-9624.1787,-7723.4956),
    	POINT(-4136,28786),
    	POINT(-23523,-16411),
    	POINT(7911,-12922),
    	POINT(4044,-18833),
    	POINT(262145,-15049),
    	POINT(-389,10137),
    	POINT(21307,70368744177664))),
    1);
--#
-- source: suite/gis/t/gis_ubsan.test:35
DO ST_Difference(
    POLYGON(
        LINESTRING(POINT(3793,28348),POINT(30372,3916.5381),
                   POINT(-16364,21544),POINT(3793,28348)),
        LINESTRING(POINT(31092,140737488355326),POINT(16660,-549),
                   POINT(27262,-16175),POINT(31092,140737488355326)),
        LINESTRING(POINT(10658,19046),POINT(-6355,-14389),
                   POINT(-4649.9106,30816),POINT(10658,19046)),
        LINESTRING(POINT(-9950,9885),POINT(16126,26198),
                   POINT(9223372036854775807,9007199254740989),POINT(-9950,9885))),
    GEOMETRYCOLLECTION(POLYGON(
        LINESTRING(POINT(22318,67108865),POINT(-4350,-20457),
                   POINT(-4222.3896,9223372036854775804),POINT(22318,67108865)),
        LINESTRING(POINT(-26082,23435),POINT(-11510,-10399),
                   POINT(15884,-29573),POINT(-26082,23435))))
    );
--#
-- source: suite/gis/t/gis_ubsan.test:56
DO ST_Union(
    ST_MakeEnvelope(
        POINT(23985,-22826),
        POINT(-30354,23323)),
    ST_MakeEnvelope(
        POINT(288230376151711748,26347),
        POINT(20071,-576460752303423484))
    );
--#
-- source: suite/gis/t/gis_ubsan.test:70
do mbrwithin(
 st_symdifference(
  polygon(
   linestring(
    point(-4611686018427387902,29908),point(-32281,-12206),
    point(-29238,-30926),point(-4611686018427387902,29908)
   ),
   linestring(
    point(18379,6207),point(-28264,2556),
    point(-30155,-7306),point(18379,6207)
   ),
   linestring(
    point(-8706,-8010),point(17028,-1861),
    point(-30395,11606),point(-8706,-8010)
   ),
   linestring(
    point(-11199,-12148),point(-24342,1125899906842627),
    point(13554,1655),point(-11199,-12148)
   )
  ),
   geometrycollection(
    polygon(
     linestring(
      point(9223,7629),point(-9133,-13165),
      point(-26086,1023),point(9223,7629)
     ),
     linestring(
      point(-1023,-20334),point(-1202.2031,288230376151711747),
      point(-17956,-3236),point(-1023,-20334)
     ),
     linestring(
      point(23895,24711),point(-18121,7372),
      point(22355,-5850),point(23895,24711)
     ),
     linestring(
      point(-6571.8857,-1100),point(-29690,65538),
      point(-21814,-32528),point(-6571.8857,-1100)
     ),
     linestring(
      point(30478,8848),point(27415,8781),
      point(-16438,-29228),point(30478,8848)
     ),
     linestring(
     point(5155,21344),point(-590,-14640),
     point(72057594037927937,2300),point(5155,21344)
     ),
    linestring(
     point(-6583,24967),point(16007,-21003),
     point(28742,-8796093022207),point(-6583,24967)
    ),
    linestring(
     point(-31092,13390),point(-28813,4194302),
     point(5677,28999),point(-31092,13390)
    )
   )
  )
 )
,'3536-12-23 04:13:33.501612'
);
--#
-- source: suite/gis/t/gis_ubsan.test:131
do st_symdifference(
  polygon(
   linestring(
    point(-4611686018427387902,29908),point(-32281,-12206),
    point(-29238,-30926),point(-4611686018427387902,29908)
   ),
   linestring(
    point(18379,6207),point(-28264,2556),
    point(-30155,-7306),point(18379,6207)
   ),
   linestring(
    point(-8706,-8010),point(17028,-1861),
    point(-30395,11606),point(-8706,-8010)
   ),
   linestring(
    point(-11199,-12148),point(-24342,1125899906842627),
    point(13554,1655),point(-11199,-12148)
   )
  ),
   geometrycollection(
    polygon(
     linestring(
      point(9223,7629),point(-9133,-13165),
      point(-26086,1023),point(9223,7629)
     ),
     linestring(
      point(-1023,-20334),point(-1202.2031,288230376151711747),
      point(-17956,-3236),point(-1023,-20334)
     ),
     linestring(
      point(23895,24711),point(-18121,7372),
      point(22355,-5850),point(23895,24711)
     ),
     linestring(
      point(-6571.8857,-1100),point(-29690,65538),
      point(-21814,-32528),point(-6571.8857,-1100)
     ),
     linestring(
      point(30478,8848),point(27415,8781),
      point(-16438,-29228),point(30478,8848)
     ),
     linestring(
     point(5155,21344),point(-590,-14640),
     point(72057594037927937,2300),point(5155,21344)
     ),
    linestring(
     point(-6583,24967),point(16007,-21003),
     point(28742,-8796093022207),point(-6583,24967)
    ),
    linestring(
     point(-31092,13390),point(-28813,4194302),
     point(5677,28999),point(-31092,13390)
    )
   )
  )
 );
--#
-- source: suite/gis/t/gis_ubsan.test:195
do st_buffer(
  multilinestring(
   linestring(
    point(11393,-19530),
    point(-5728,30983),
    point(-9223372036854775807,15322),
    point(27608,14504)
   ),
   linestring(
    point(-32468,-20811),
    point(-27782,-14559),
    point(-30822,11140),
    point(-12550,27458)
   ),
   linestring(
    point(24176,-9103),
    point(4178,-868),
    point(7332,11648),
    point(21439,30360),
    point(-121,11529),
    point(8803,-10835),
    point(5660,20213)
   )
 ),1);
--#
-- source: suite/gis/t/knn_neighbors.test:9
CREATE TABLE cafe(
     location point NOT NULL srid 0, SPATIAL INDEX(location),
     id int PRIMARY KEY AUTO_INCREMENT
     );
--#
-- source: suite/gis/t/knn_neighbors.test:14
insert into cafe (location) values (point(50,35));
--#
-- source: suite/gis/t/knn_neighbors.test:15
insert into cafe (location) values (point(50,34));
--#
-- source: suite/gis/t/knn_neighbors.test:16
insert into cafe (location) values (point(50,33));
--#
-- source: suite/gis/t/knn_neighbors.test:17
insert into cafe (location) values (point(50,32));
--#
-- source: suite/gis/t/knn_neighbors.test:18
insert into cafe (location) values (point(50,31));
--#
-- source: suite/gis/t/knn_neighbors.test:19
insert into cafe (location) values (point(50,30));
--#
-- source: suite/gis/t/knn_neighbors.test:20
insert into cafe (location) values (point(50,29));
--#
-- source: suite/gis/t/knn_neighbors.test:21
insert into cafe (location) values (point(50,28));
--#
-- source: suite/gis/t/knn_neighbors.test:22
insert into cafe (location) values (point(50,27));
--#
-- source: suite/gis/t/knn_neighbors.test:23
insert into cafe (location) values (point(49,27));
--#
-- source: suite/gis/t/knn_neighbors.test:24
insert into cafe (location) values (point(48,27));
--#
-- source: suite/gis/t/knn_neighbors.test:25
insert into cafe (location) values (point(47,27));
--#
-- source: suite/gis/t/knn_neighbors.test:26
insert into cafe (location) values (point(46,27));
--#
-- source: suite/gis/t/knn_neighbors.test:27
insert into cafe (location) values (point(45,27));
--#
-- source: suite/gis/t/knn_neighbors.test:30
SET debug = '+d,handlerton_supports_distance_scan';
--#
-- source: suite/gis/t/knn_neighbors.test:31
ANALYZE TABLE cafe;
--#
-- source: suite/gis/t/knn_neighbors.test:33
EXPLAIN FORMAT=TREE SELECT ST_Distance(location, POINT(0,0)) as d FROM cafe ORDER BY d ASC;
--#
-- source: suite/gis/t/knn_neighbors.test:35
SELECT ST_Distance(location, POINT(0,0)) as d FROM cafe ORDER BY d ASC;
--#
-- source: suite/gis/t/knn_neighbors.test:36
SELECT ST_Distance(POINT(0,0), location) as d FROM cafe ORDER BY d ASC;
--#
-- source: suite/gis/t/knn_neighbors.test:39
SET debug = '-d,handlerton_supports_distance_scan';
--#
-- source: suite/gis/t/knn_neighbors.test:48
SELECT ST_Distance(location, ST_GEOMFROMTEXT('Point(0 0)', 4326)) as d FROM cafe ORDER BY d ASC;
--#
-- source: suite/gis/t/knn_neighbors.test:50
SELECT ST_Distance(location, ST_GEOMFROMTEXT('Point(0,0)')) as d FROM cafe ORDER BY d ASC;
--#
-- source: suite/gis/t/knn_neighbors.test:52
SELECT ST_Distance(location, ST_GEOMFROMTEXT('POINT(0 0)',1)) as d FROM cafe ORDER BY d ASC;
--#
-- source: suite/gis/t/knn_neighbors.test:54
SELECT ST_Distance(ST_GEOMFROMTEXT('POINT(0 0)',1), location) as d FROM cafe ORDER BY d ASC;
--#
-- source: suite/gis/t/knn_neighbors.test:57
SELECT RANK() OVER (ORDER BY ST_DISTANCE(location, POINT(0, 0)))
          AS nearness_to_home,
       RANK() OVER (ORDER BY ST_DISTANCE(location, POINT(5, 5)))
          AS nearness_to_work,
       ROW_NUMBER() OVER (ORDER BY ST_DISTANCE(location, POINT(5, 5)))
          AS num_in_sequence
FROM cafe;
--#
-- source: suite/gis/t/knn_neighbors.test:67
CREATE TABLE cafe2(
     location1 point NOT NULL srid 0, SPATIAL INDEX(location1),
     location2 point NOT NULL srid 0, SPATIAL INDEX(location2),
     id int PRIMARY KEY AUTO_INCREMENT
     );
--#
-- source: suite/gis/t/knn_neighbors.test:73
insert into cafe2 (location1, location2) values (point(50,35), point(50,0));
--#
-- source: suite/gis/t/knn_neighbors.test:74
insert into cafe2 (location1, location2) values (point(50,34), point(50,1));
--#
-- source: suite/gis/t/knn_neighbors.test:75
insert into cafe2 (location1, location2) values (point(50,33), point(50,2));
--#
-- source: suite/gis/t/knn_neighbors.test:76
insert into cafe2 (location1, location2) values (point(50,32), point(50,3));
--#
-- source: suite/gis/t/knn_neighbors.test:77
insert into cafe2 (location1, location2) values (point(50,31), point(50,4));
--#
-- source: suite/gis/t/knn_neighbors.test:78
insert into cafe2 (location1, location2) values (point(50,30), point(50,5));
--#
-- source: suite/gis/t/knn_neighbors.test:79
insert into cafe2 (location1, location2) values (point(50,29), point(50,6));
--#
-- source: suite/gis/t/knn_neighbors.test:80
insert into cafe2 (location1, location2) values (point(50,28), point(50,7));
--#
-- source: suite/gis/t/knn_neighbors.test:81
insert into cafe2 (location1, location2) values (point(50,27), point(50,8));
--#
-- source: suite/gis/t/knn_neighbors.test:82
insert into cafe2 (location1, location2) values (point(49,27), point(50,9));
--#
-- source: suite/gis/t/knn_neighbors.test:83
insert into cafe2 (location1, location2) values (point(48,27), point(50,10));
--#
-- source: suite/gis/t/knn_neighbors.test:84
insert into cafe2 (location1, location2) values (point(47,27), point(50,11));
--#
-- source: suite/gis/t/knn_neighbors.test:85
insert into cafe2 (location1, location2) values (point(46,27), point(50,12));
--#
-- source: suite/gis/t/knn_neighbors.test:86
insert into cafe2 (location1, location2) values (point(45,27), point(50,13));
--#
-- source: suite/gis/t/knn_neighbors.test:89
ANALYZE TABLE cafe2;
--#
-- source: suite/gis/t/knn_neighbors.test:92
EXPLAIN FORMAT=TREE SELECT ST_AsText(location1), ST_AsText(location2), ST_Distance(location1, location2) as d FROM cafe2 ORDER BY d ASC LIMIT 5;
--#
-- source: suite/gis/t/knn_neighbors.test:94
EXPLAIN FORMAT=TREE SELECT ST_AsText(location1), ST_AsText(location2), ST_Distance(location1, POINT(0,0)) as d1,
ST_Distance(location2, POINT(0,0)) as d2 FROM cafe2 ORDER BY d1, d2 ASC;
--#
-- source: suite/gis/t/knn_neighbors.test:101
EXPLAIN FORMAT=TREE SELECT cafe.id, ST_Distance(location, POINT(0,0)) as d FROM cafe JOIN cafe2 ON cafe2.id=cafe.id ORDER BY d;
--#
-- source: suite/gis/t/knn_neighbors.test:104
DROP TABLE cafe;
--#
-- source: suite/gis/t/knn_neighbors.test:105
DROP TABLE cafe2;
--#
-- source: suite/gis/t/knn_neighbors.test:108
CREATE TABLE cafe(
     location point NOT NULL srid 4326, SPATIAL INDEX(location),
     id int PRIMARY KEY AUTO_INCREMENT
     );
--#
-- source: suite/gis/t/knn_neighbors.test:113
insert into cafe (location) values (ST_GeomFromText('POINT(50 35)',4326));
--#
-- source: suite/gis/t/knn_neighbors.test:114
insert into cafe (location) values (ST_GeomFromText('POINT(50 34)',4326));
--#
-- source: suite/gis/t/knn_neighbors.test:115
insert into cafe (location) values (ST_GeomFromText('POINT(50 33)',4326));
--#
-- source: suite/gis/t/knn_neighbors.test:116
insert into cafe (location) values (ST_GeomFromText('POINT(50 32)',4326));
--#
-- source: suite/gis/t/knn_neighbors.test:117
insert into cafe (location) values (ST_GeomFromText('POINT(50 31)',4326));
--#
-- source: suite/gis/t/knn_neighbors.test:118
insert into cafe (location) values (ST_GeomFromText('POINT(50 30)',4326));
--#
-- source: suite/gis/t/knn_neighbors.test:119
insert into cafe (location) values (ST_GeomFromText('POINT(50 29)',4326));
--#
-- source: suite/gis/t/knn_neighbors.test:120
insert into cafe (location) values (ST_GeomFromText('POINT(50 28)',4326));
--#
-- source: suite/gis/t/knn_neighbors.test:121
insert into cafe (location) values (ST_GeomFromText('POINT(50 27)',4326));
--#
-- source: suite/gis/t/knn_neighbors.test:122
insert into cafe (location) values (ST_GeomFromText('POINT(49 27)',4326));
--#
-- source: suite/gis/t/knn_neighbors.test:123
insert into cafe (location) values (ST_GeomFromText('POINT(48 27)',4326));
--#
-- source: suite/gis/t/knn_neighbors.test:124
insert into cafe (location) values (ST_GeomFromText('POINT(47 27)',4326));
--#
-- source: suite/gis/t/knn_neighbors.test:125
insert into cafe (location) values (ST_GeomFromText('POINT(46 27)',4326));
--#
-- source: suite/gis/t/knn_neighbors.test:126
insert into cafe (location) values (ST_GeomFromText('POINT(45 27)',4326));
--#
-- source: suite/gis/t/knn_neighbors.test:132
EXPLAIN FORMAT=TREE SELECT ST_Distance(location, ST_GEOMFROMTEXT('POINT(0 0)', 4326)) as d FROM cafe ORDER BY d ASC;
--#
-- source: suite/gis/t/knn_neighbors.test:138
CREATE TABLE cafe(
     location linestring NOT NULL srid 0, SPATIAL INDEX(location),
     id int PRIMARY KEY AUTO_INCREMENT
     );
--#
-- source: suite/gis/t/knn_neighbors.test:143
insert into cafe (location) values (ST_GeomFromText('LINESTRING(50 35,40 12)'));
--#
-- source: suite/gis/t/knn_neighbors.test:144
insert into cafe (location) values (ST_GeomFromText('LINESTRING(50 34,40 12)'));
--#
-- source: suite/gis/t/knn_neighbors.test:145
insert into cafe (location) values (ST_GeomFromText('LINESTRING(50 33,40 12)'));
--#
-- source: suite/gis/t/knn_neighbors.test:146
insert into cafe (location) values (ST_GeomFromText('LINESTRING(50 32,40 12)'));
--#
-- source: suite/gis/t/knn_neighbors.test:147
insert into cafe (location) values (ST_GeomFromText('LINESTRING(50 31,40 12)'));
--#
-- source: suite/gis/t/knn_neighbors.test:148
insert into cafe (location) values (ST_GeomFromText('LINESTRING(50 30,40 12)'));
--#
-- source: suite/gis/t/knn_neighbors.test:149
insert into cafe (location) values (ST_GeomFromText('LINESTRING(50 29,40 12)'));
--#
-- source: suite/gis/t/knn_neighbors.test:150
insert into cafe (location) values (ST_GeomFromText('LINESTRING(50 28,40 12)'));
--#
-- source: suite/gis/t/knn_neighbors.test:151
insert into cafe (location) values (ST_GeomFromText('LINESTRING(50 27,40 12)'));
--#
-- source: suite/gis/t/knn_neighbors.test:152
insert into cafe (location) values (ST_GeomFromText('LINESTRING(49 27,40 12)'));
--#
-- source: suite/gis/t/knn_neighbors.test:153
insert into cafe (location) values (ST_GeomFromText('LINESTRING(48 27,40 12)'));
--#
-- source: suite/gis/t/knn_neighbors.test:154
insert into cafe (location) values (ST_GeomFromText('LINESTRING(47 27,40 12)'));
--#
-- source: suite/gis/t/knn_neighbors.test:155
insert into cafe (location) values (ST_GeomFromText('LINESTRING(46 27,40 12)'));
--#
-- source: suite/gis/t/knn_neighbors.test:156
insert into cafe (location) values (ST_GeomFromText('LINESTRING(45 27,40 12)'));
--#
-- source: suite/gis/t/knn_neighbors.test:161
EXPLAIN FORMAT=TREE SELECT ST_Distance(location, ST_GEOMFROMTEXT('LINESTRING(0 0,40 15)')) as d FROM cafe ORDER BY d ASC;
--#
-- source: suite/gis/t/knn_neighbors.test:166
CREATE TABLE cafe(
     location polygon NOT NULL srid 0, SPATIAL INDEX(location),
     id int PRIMARY KEY AUTO_INCREMENT
     );
--#
-- source: suite/gis/t/knn_neighbors.test:171
insert into cafe (location) values (ST_GeomFromText('POLYGON((0 10,50 35,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:172
insert into cafe (location) values (ST_GeomFromText('POLYGON((0 10,50 34,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:173
insert into cafe (location) values (ST_GeomFromText('POLYGON((0 10,50 33,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:174
insert into cafe (location) values (ST_GeomFromText('POLYGON((0 10,50 32,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:175
insert into cafe (location) values (ST_GeomFromText('POLYGON((0 10,50 31,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:176
insert into cafe (location) values (ST_GeomFromText('POLYGON((0 10,50 30,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:177
insert into cafe (location) values (ST_GeomFromText('POLYGON((0 10,50 29,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:178
insert into cafe (location) values (ST_GeomFromText('POLYGON((0 10,50 28,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:179
insert into cafe (location) values (ST_GeomFromText('POLYGON((0 10,50 27,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:180
insert into cafe (location) values (ST_GeomFromText('POLYGON((0 10,49 27,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:181
insert into cafe (location) values (ST_GeomFromText('POLYGON((0 10,48 27,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:182
insert into cafe (location) values (ST_GeomFromText('POLYGON((0 10,47 27,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:183
insert into cafe (location) values (ST_GeomFromText('POLYGON((0 10,46 27,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:184
insert into cafe (location) values (ST_GeomFromText('POLYGON((0 10,45 27,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:189
EXPLAIN FORMAT=TREE SELECT ST_Distance(location, ST_GEOMFROMTEXT('POLYGON((0 10,50 27,40 12,0 10))')) as d FROM cafe ORDER BY d ASC;
--#
-- source: suite/gis/t/knn_neighbors.test:194
CREATE TABLE cafe(
     location multipoint NOT NULL srid 0, SPATIAL INDEX(location),
     id int PRIMARY KEY AUTO_INCREMENT
     );
--#
-- source: suite/gis/t/knn_neighbors.test:199
insert into cafe (location) values (ST_GeomFromText('MULTIPOINT(0 10,50 35,40 12,0 10)'));
--#
-- source: suite/gis/t/knn_neighbors.test:200
insert into cafe (location) values (ST_GeomFromText('MULTIPOINT(0 10,50 34,40 12,0 10)'));
--#
-- source: suite/gis/t/knn_neighbors.test:201
insert into cafe (location) values (ST_GeomFromText('MULTIPOINT(0 10,50 33,40 12,0 10)'));
--#
-- source: suite/gis/t/knn_neighbors.test:202
insert into cafe (location) values (ST_GeomFromText('MULTIPOINT(0 10,50 32,40 12,0 10)'));
--#
-- source: suite/gis/t/knn_neighbors.test:203
insert into cafe (location) values (ST_GeomFromText('MULTIPOINT(0 10,50 31,40 12,0 10)'));
--#
-- source: suite/gis/t/knn_neighbors.test:204
insert into cafe (location) values (ST_GeomFromText('MULTIPOINT(0 10,50 30,40 12,0 10)'));
--#
-- source: suite/gis/t/knn_neighbors.test:205
insert into cafe (location) values (ST_GeomFromText('MULTIPOINT(0 10,50 29,40 12,0 10)'));
--#
-- source: suite/gis/t/knn_neighbors.test:206
insert into cafe (location) values (ST_GeomFromText('MULTIPOINT(0 10,50 28,40 12,0 10)'));
--#
-- source: suite/gis/t/knn_neighbors.test:207
insert into cafe (location) values (ST_GeomFromText('MULTIPOINT(0 10,50 27,40 12,0 10)'));
--#
-- source: suite/gis/t/knn_neighbors.test:208
insert into cafe (location) values (ST_GeomFromText('MULTIPOINT(0 10,49 27,40 12,0 10)'));
--#
-- source: suite/gis/t/knn_neighbors.test:209
insert into cafe (location) values (ST_GeomFromText('MULTIPOINT(0 10,48 27,40 12,0 10)'));
--#
-- source: suite/gis/t/knn_neighbors.test:210
insert into cafe (location) values (ST_GeomFromText('MULTIPOINT(0 10,47 27,40 12,0 10)'));
--#
-- source: suite/gis/t/knn_neighbors.test:211
insert into cafe (location) values (ST_GeomFromText('MULTIPOINT(0 10,46 27,40 12,0 10)'));
--#
-- source: suite/gis/t/knn_neighbors.test:212
insert into cafe (location) values (ST_GeomFromText('MULTIPOINT(0 10,45 27,40 12,0 10)'));
--#
-- source: suite/gis/t/knn_neighbors.test:217
EXPLAIN FORMAT=TREE SELECT ST_Distance(location, ST_GEOMFROMTEXT('MULTIPOINT(0 10,50 27,40 12,0 10)')) as d FROM cafe ORDER BY d ASC;
--#
-- source: suite/gis/t/knn_neighbors.test:222
CREATE TABLE cafe(
     location multilinestring NOT NULL srid 0, SPATIAL INDEX(location),
     id int PRIMARY KEY AUTO_INCREMENT
     );
--#
-- source: suite/gis/t/knn_neighbors.test:227
insert into cafe (location) values (ST_GeomFromText('MULTILINESTRING((0 10,50 35,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:228
insert into cafe (location) values (ST_GeomFromText('MULTILINESTRING((0 10,50 34,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:229
insert into cafe (location) values (ST_GeomFromText('MULTILINESTRING((0 10,50 33,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:230
insert into cafe (location) values (ST_GeomFromText('MULTILINESTRING((0 10,50 32,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:231
insert into cafe (location) values (ST_GeomFromText('MULTILINESTRING((0 10,50 31,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:232
insert into cafe (location) values (ST_GeomFromText('MULTILINESTRING((0 10,50 30,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:233
insert into cafe (location) values (ST_GeomFromText('MULTILINESTRING((0 10,50 29,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:234
insert into cafe (location) values (ST_GeomFromText('MULTILINESTRING((0 10,50 28,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:235
insert into cafe (location) values (ST_GeomFromText('MULTILINESTRING((0 10,50 27,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:236
insert into cafe (location) values (ST_GeomFromText('MULTILINESTRING((0 10,49 27,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:237
insert into cafe (location) values (ST_GeomFromText('MULTILINESTRING((0 10,48 27,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:238
insert into cafe (location) values (ST_GeomFromText('MULTILINESTRING((0 10,47 27,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:239
insert into cafe (location) values (ST_GeomFromText('MULTILINESTRING((0 10,46 27,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:240
insert into cafe (location) values (ST_GeomFromText('MULTILINESTRING((0 10,45 27,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:245
EXPLAIN FORMAT=TREE SELECT ST_Distance(location, ST_GEOMFROMTEXT('MULTILINESTRING((0 10,50 27,40 12,0 10))')) as d FROM cafe ORDER BY d ASC;
--#
-- source: suite/gis/t/knn_neighbors.test:250
CREATE TABLE cafe(
     location multipolygon NOT NULL srid 0, SPATIAL INDEX(location),
     id int PRIMARY KEY AUTO_INCREMENT
     );
--#
-- source: suite/gis/t/knn_neighbors.test:255
insert into cafe (location) values (ST_GeomFromText('MULTIPOLYGON(((0 10,50 35,40 12,0 10)))'));
--#
-- source: suite/gis/t/knn_neighbors.test:256
insert into cafe (location) values (ST_GeomFromText('MULTIPOLYGON(((0 10,50 34,40 12,0 10)))'));
--#
-- source: suite/gis/t/knn_neighbors.test:257
insert into cafe (location) values (ST_GeomFromText('MULTIPOLYGON(((0 10,50 33,40 12,0 10)))'));
--#
-- source: suite/gis/t/knn_neighbors.test:258
insert into cafe (location) values (ST_GeomFromText('MULTIPOLYGON(((0 10,50 32,40 12,0 10)))'));
--#
-- source: suite/gis/t/knn_neighbors.test:259
insert into cafe (location) values (ST_GeomFromText('MULTIPOLYGON(((0 10,50 31,40 12,0 10)))'));
--#
-- source: suite/gis/t/knn_neighbors.test:260
insert into cafe (location) values (ST_GeomFromText('MULTIPOLYGON(((0 10,50 30,40 12,0 10)))'));
--#
-- source: suite/gis/t/knn_neighbors.test:261
insert into cafe (location) values (ST_GeomFromText('MULTIPOLYGON(((0 10,50 29,40 12,0 10)))'));
--#
-- source: suite/gis/t/knn_neighbors.test:262
insert into cafe (location) values (ST_GeomFromText('MULTIPOLYGON(((0 10,50 28,40 12,0 10)))'));
--#
-- source: suite/gis/t/knn_neighbors.test:263
insert into cafe (location) values (ST_GeomFromText('MULTIPOLYGON(((0 10,50 27,40 12,0 10)))'));
--#
-- source: suite/gis/t/knn_neighbors.test:264
insert into cafe (location) values (ST_GeomFromText('MULTIPOLYGON(((0 10,49 27,40 12,0 10)))'));
--#
-- source: suite/gis/t/knn_neighbors.test:265
insert into cafe (location) values (ST_GeomFromText('MULTIPOLYGON(((0 10,48 27,40 12,0 10)))'));
--#
-- source: suite/gis/t/knn_neighbors.test:266
insert into cafe (location) values (ST_GeomFromText('MULTIPOLYGON(((0 10,47 27,40 12,0 10)))'));
--#
-- source: suite/gis/t/knn_neighbors.test:267
insert into cafe (location) values (ST_GeomFromText('MULTIPOLYGON(((0 10,46 27,40 12,0 10)))'));
--#
-- source: suite/gis/t/knn_neighbors.test:268
insert into cafe (location) values (ST_GeomFromText('MULTIPOLYGON(((0 10,45 27,40 12,0 10)))'));
--#
-- source: suite/gis/t/knn_neighbors.test:273
EXPLAIN FORMAT=TREE SELECT ST_Distance(location, ST_GEOMFROMTEXT('MULTIPOLYGON(((0 10,50 27,40 12,0 10)))')) as d FROM cafe ORDER BY d ASC;
--#
-- source: suite/gis/t/knn_neighbors.test:278
CREATE TABLE cafe(
     location geometrycollection NOT NULL srid 0, SPATIAL INDEX(location),
     id int PRIMARY KEY AUTO_INCREMENT
     );
--#
-- source: suite/gis/t/knn_neighbors.test:283
insert into cafe (location) values (ST_GeomFromText('GEOMETRYCOLLECTION(POINT(40 10),MULTIPOLYGON(((0 10,50 35,40 12,0 10))))'));
--#
-- source: suite/gis/t/knn_neighbors.test:284
insert into cafe (location) values (ST_GeomFromText('GEOMETRYCOLLECTION(POINT(40 10),MULTIPOLYGON(((0 10,50 34,40 12,0 10))))'));
--#
-- source: suite/gis/t/knn_neighbors.test:285
insert into cafe (location) values (ST_GeomFromText('GEOMETRYCOLLECTION(POINT(40 10),MULTIPOLYGON(((0 10,50 33,40 12,0 10))))'));
--#
-- source: suite/gis/t/knn_neighbors.test:286
insert into cafe (location) values (ST_GeomFromText('GEOMETRYCOLLECTION(POINT(40 10),MULTIPOLYGON(((0 10,50 32,40 12,0 10))))'));
--#
-- source: suite/gis/t/knn_neighbors.test:287
insert into cafe (location) values (ST_GeomFromText('GEOMETRYCOLLECTION(POINT(40 10),MULTIPOLYGON(((0 10,50 31,40 12,0 10))))'));
--#
-- source: suite/gis/t/knn_neighbors.test:288
insert into cafe (location) values (ST_GeomFromText('GEOMETRYCOLLECTION(POINT(40 10),MULTIPOLYGON(((0 10,50 30,40 12,0 10))))'));
--#
-- source: suite/gis/t/knn_neighbors.test:289
insert into cafe (location) values (ST_GeomFromText('GEOMETRYCOLLECTION(POINT(40 10),MULTIPOLYGON(((0 10,50 29,40 12,0 10))))'));
--#
-- source: suite/gis/t/knn_neighbors.test:290
insert into cafe (location) values (ST_GeomFromText('GEOMETRYCOLLECTION(POINT(40 10),MULTIPOLYGON(((0 10,50 28,40 12,0 10))))'));
--#
-- source: suite/gis/t/knn_neighbors.test:291
insert into cafe (location) values (ST_GeomFromText('GEOMETRYCOLLECTION(POINT(40 10),MULTIPOLYGON(((0 10,50 27,40 12,0 10))))'));
--#
-- source: suite/gis/t/knn_neighbors.test:292
insert into cafe (location) values (ST_GeomFromText('GEOMETRYCOLLECTION(POINT(40 10),MULTIPOLYGON(((0 10,49 27,40 12,0 10))))'));
--#
-- source: suite/gis/t/knn_neighbors.test:293
insert into cafe (location) values (ST_GeomFromText('GEOMETRYCOLLECTION(POINT(40 10),MULTIPOLYGON(((0 10,48 27,40 12,0 10))))'));
--#
-- source: suite/gis/t/knn_neighbors.test:294
insert into cafe (location) values (ST_GeomFromText('GEOMETRYCOLLECTION(POINT(40 10),MULTIPOLYGON(((0 10,47 27,40 12,0 10))))'));
--#
-- source: suite/gis/t/knn_neighbors.test:295
insert into cafe (location) values (ST_GeomFromText('GEOMETRYCOLLECTION(POINT(40 10),MULTIPOLYGON(((0 10,46 27,40 12,0 10))))'));
--#
-- source: suite/gis/t/knn_neighbors.test:296
insert into cafe (location) values (ST_GeomFromText('GEOMETRYCOLLECTION(POINT(40 10),MULTIPOLYGON(((0 10,45 27,40 12,0 10))))'));
--#
-- source: suite/gis/t/knn_neighbors.test:301
EXPLAIN FORMAT=TREE SELECT ST_Distance(location, ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(40 10))')) as d FROM cafe ORDER BY d ASC;
--#
-- source: suite/gis/t/knn_neighbors.test:304
EXPLAIN FORMAT=TREE SELECT ST_Distance(location, ST_GEOMFROMTEXT('POINT(40 10)')) as d FROM cafe ORDER BY d ASC;
--#
-- source: suite/gis/t/knn_neighbors.test:310
SELECT HOST FROM performance_schema.setup_actors WHERE HOST = '%' AND USER = '%';
--#
-- source: suite/gis/t/knn_procedure_partition.test:13
CREATE TABLE cafe(
     location point NOT NULL srid 4326, SPATIAL INDEX(location),
     id int PRIMARY KEY AUTO_INCREMENT
     ) ENGINE=InnoDB;
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:4
SELECT ST_AREA(NULL);
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:8
DO ST_AREA('');
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:12
DO ST_AREA(ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:14
DO ST_AREA(ST_GEOMFROMTEXT('MULTIPOINT(0 0)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:16
DO ST_AREA(ST_GEOMFROMTEXT('LINESTRING(0 0, 1 0)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:18
DO ST_AREA(ST_GEOMFROMTEXT('MULTILINESTRING((0 0, 1 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:20
DO ST_AREA(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:25
DO ST_AREA(ST_GEOMFROMTEXT('POLYGON((0 0, 0 1e308, 1e308 1e308, 0 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:29
SELECT
  ROUND(
    ST_AREA(ST_GEOMFROMTEXT('POLYGON((0 0, 1 0, 1 1, 0 0))', 0)),
    2
  ) AS area;
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:34
SELECT
  ROUND(
    ST_AREA(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0, 1 0, 1 1, 0 0)))', 0)),
    2
  ) AS area;
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:40
SELECT
  ROUND(
    ST_AREA(ST_GEOMFROMTEXT('POLYGON((0 0, 0 1, 1 1, 0 0))', 4326)),
    2
  ) AS area;
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:45
SELECT
  ROUND(
    ST_AREA(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0, 0 1, 1 1, 0 0)))', 4326)),
    2
  ) AS area;
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:94
SET @star_elem_vertical_val= '((5 0,15 25,25 0,15 5,5 0))';
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:95
SET @star_elem_horizontal_val= '((25 0,0 15,30 15,22 10,25 0))';
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:131
SELECT ST_AREA(ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:133
SELECT ST_AREA(ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:135
SELECT ST_AREA(ST_GEOMFROMTEXT('POLYGON((0 0,0 5,5 5, 0 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:137
SELECT ST_AREA(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:139
SELECT ST_AREA(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,-10 0,-10 -10,0 -10, 0 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:141
SELECT ST_AREA(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:143
SELECT ST_AREA(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(0 0,0 10,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:145
SELECT ST_AREA(ST_GEOMFROMTEXT('POLYGON((4 4,4 6,6 6,6 4,4 4),(0 0,0 10,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:147
SELECT ST_AREA(ST_GEOMFROMTEXT('POLYGON((4 4,4 6,6 6,6 4,4 4),(8 8,8 10,10 10,10 8,8 8))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:149
SELECT ST_AREA(g) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:157
SELECT ST_AREA(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5, 0 0)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:159
SELECT ST_AREA(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 10,10 0,0 0, 0 10)),((0 0,10 10,10 0, 0 0)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:161
SELECT ST_AREA(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10, 0 0)),((10 10,10 15,15 15,10 10)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:163
SELECT ST_AREA(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)),((4 4,4 6,6 6,6 4, 4 4)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:165
SELECT ST_AREA(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0, 0 0),(4 4,4 6,6 6,6 4, 4 4)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:167
SELECT ST_AREA(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(0 0,0 10,10 10,10 0,0 0)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:169
SELECT ST_AREA(ST_GEOMFROMTEXT('MULTIPOLYGON(((4 4,4 6,6 6,6 4,4 4),(0 0,0 10,10 10,10 0,0 0)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:171
SELECT ST_AREA(ST_GEOMFROMTEXT('MULTIPOLYGON(((4 4,4 6,6 6,6 4,4 4),(8 8,8 10,10 10,10 8,8 8)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:173
SELECT ST_AREA(ST_GEOMFROMTEXT('MULTIPOLYGON(((10 10,10 0,5 10,10 10)),((0 10,0 20,5 10,0 10)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:175
SELECT ST_AREA(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(0 0,0 10,10 10,10 0,0 0)),((0 0,0 10,10 10,10 0,0 0)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:177
SELECT ST_AREA(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(0 0,0 10,10 10,10 0,0 0)),((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6, 4 4)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:179
SELECT ST_AREA(g) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:186
SELECT ST_AREA(ST_GEOMFROMTEXT(@star_center,-1024));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:189
SELECT ST_AREA(ST_GEOMFROMTEXT(@star_all_points,-1));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:192
SELECT ST_AREA(ST_GEOMFROMTEXT(@star_of_elems,4294967296));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:195
SELECT ST_AREA(ST_GEOMFROMTEXT(@star_collection_elems,4294967295000));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:202
SELECT ST_AREA();
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:207
SELECT ST_AREA(ST_GEOMFROMTEXT('POINT()'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:210
SELECT ST_AREA(ST_GEOMFROMTEXT('LINESTRING()'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:213
SELECT ST_AREA(ST_GEOMFROMTEXT('POLYGON(())'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:216
SELECT ST_AREA(ST_GEOMFROMTEXT('MULTIPOINT()'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:219
SELECT ST_AREA(ST_GEOMFROMTEXT('MULTILINESTRING(())'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:222
SELECT ST_AREA(ST_GEOMFROMTEXT('MULTIPOLYGON((()))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:225
SELECT ST_AREA(ST_GEOMFROMTEXT('POINT(a 0)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:228
SELECT ST_AREA(ST_GEOMFROMTEXT('POINT(! 0)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:231
SELECT ST_AREA(ST_GEOMFROMTEXT('POINT('!' 0)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:234
SELECT ST_AREA(ST_GEOMFROMTEXT('POINT(12,34 0)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:237
SELECT ST_AREA(ST_GEOMFROMTEXT('LINESTRING(a 0,10 10)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:240
SELECT ST_AREA(ST_GEOMFROMTEXT('LINESTRING(0 0,! 10)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:243
SELECT ST_AREA(ST_GEOMFROMTEXT('LINESTRING('!' 0,10 10)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:246
SELECT ST_AREA(ST_GEOMFROMTEXT('LINESTRING(12,34 0,10 10)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:249
SELECT ST_AREA(ST_GEOMFROMTEXT('POLYGON((a 0,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:252
SELECT ST_AREA(ST_GEOMFROMTEXT('POLYGON((0 0,! 10,10 0,0 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:255
SELECT ST_AREA(ST_GEOMFROMTEXT('POLYGON(('!' 0,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:258
SELECT ST_AREA(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:261
SELECT ST_AREA(ST_GEOMFROMTEXT('POLYGON((0 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:264
SELECT ST_AREA(ST_GEOMFROMTEXT('POLYGON((0 0,5 5))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:267
SELECT ST_AREA(ST_GEOMFROMTEXT('POLYGON((0 0,5 5,10 10))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:270
SELECT ST_AREA(ST_GEOMFROMTEXT('POLYGON((0 0,0 5,10 10),(0 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:273
SELECT ST_AREA(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,5 5,10 10)),((10 10)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:276
SELECT ST_AREA(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,5 5,10 10)),((10 10))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:287
DO ST_AREA(x'0A000000010100000000000000000000000000000000000000');
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:293
DO ST_Area(
  POLYGON(
   LINESTRING(
    POINT(4.271317e+307,-18656),
    POINT(-29177,-15475),
    POINT(8554,3430),
    POINT(4.271317e+307,-18656)
   )
  )
);
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:305
DO ST_Area(POLYGON(
  LINESTRING(
   POINT(3006,-15963),
   POINT(-17919,-15105),
   POINT(9.466488e+307,1.280303e+308),
   POINT(3006,-15963)
  )
 )
);
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:79
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT(@star_center), 0));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:81
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT(@star_top), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:84
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(-0 0)'), 2));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:87
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(2.34 -2.34)'), 3));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:89
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(1000 -1000)'), 5));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:92
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(-0.0000 0.000001)'), 10));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:95
SELECT ST_ASTEXT(ST_BUFFER(g, 100)) FROM gis_geometrycollection WHERE fid=105;
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:101
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT(@star_all_points), 0));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:104
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT(@star_bottom_points), 2));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:107
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 0,0 0,0 0)'), 5));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:110
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 5,5 5,5 0,0 0)'), 5));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:113
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOINT(1 -1,1000 -1000,0.0001 0.000)'), 100));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:116
SELECT ST_ASTEXT(ST_BUFFER(g, 20)) FROM gis_geometrycollection WHERE fid=108;
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:122
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT(@star_top_to_center), 0));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:124
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT(@star_line_horizontal), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:127
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,-0.00 0,0.0 0)'), 5));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:130
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(10 10,10 15,15 15,15 10,10 10)'), 10));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:133
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(1 -1,1000 -1000,0.0001 0.000)'), 1000));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:136
SELECT ST_ASTEXT(ST_BUFFER(g, 20)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:142
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT(@star_lines_near_vertical), 0));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:145
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT(@star_lines_near_horizontal), 2));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:148
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,-0.00 0),(0.0 0,0 -0))'), 10));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:151
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,0 5,5 5,5 0,0 0))'), 50));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:154
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((0 10,10 0),(10 0,0 0),(0 0,10 10))'), 100));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:157
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((1 -1,1000 -1000,0.0001 0.000),(2 2,4 -9.002))'), 1000));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:160
SELECT ST_ASTEXT(ST_BUFFER(g, 20)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:166
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT(@star), 0));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:169
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT(@star_elem_vertical), 0.5));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:172
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((3 3,5 5,7 3,3 3))'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:175
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'), 5));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:178
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((10 10,10 20,20 20,20 10,10 10))'), 10));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:181
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((10 0,0 10,-10 0,0 -10,10 0 ))'), 10));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:184
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4))'), 100));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:187
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(0 0,0 10,10 10,10 0,0 0))'), 5));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:190
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((4 4,4 6,6 6,6 4,4 4),(0 0,0 10,10 10,10 0,0 0))'), 10));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:193
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((4 4,4 6,6 6,6 4,4 4),(8 8,8 10,10 10,10 8,8 8))'), 2));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:196
SELECT ST_ASTEXT(ST_BUFFER(g, 20)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:199
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'), -2));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:201
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'), -5));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:203
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'), -10));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:206
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4))'), -2));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:208
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4))'), -3));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:210
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4))'), -5));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:213
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(2 2,2 4,4 4,4 2,2 2),(6 6,6 8,8 8,8 6,6 6))'), -1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:215
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(2 2,2 4,4 4,4 2,2 2),(6 6,6 8,8 8,8 6,6 6))'), -2));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:217
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(2 2,2 4,4 4,4 2,2 2),(6 6,6 8,8 8,8 6,6 6))'), -3));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:219
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(2 2,2 4,4 4,4 2,2 2),(6 6,6 8,8 8,8 6,6 6))'), -5));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:225
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT(@star_of_elems), 0));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:228
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((3 3,5 5,7 3,3 3)))'), 0.5));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:231
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 10,10 0,0 0,0 10)),((0 0,10 10,10 0,0 0)))'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:234
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,0 0)),((10 10,10 15,15 15,10 10)))'), 20));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:237
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)),((4 4,4 6,6 6,6 4, 4 4)))'), 4));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:240
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)))'), 4));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:243
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(0 0,0 10,10 10,10 0,0 0)))'), 5));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:246
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((4 4,4 6,6 6,6 4,4 4),(8 8,8 10,10 10,10 8,8 8)))'), 2));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:249
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((10 10,10 0,5 10,10 10)),((0 10,0 20,5 10,0 10)))'), 20));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:252
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(0 0,0 10,10 10,10 0,0 0)),((0 0,0 10,10 10,10 0,0 0)))'), 100));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:255
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(0 0,0 10,10 10,10 0,0 0)),'
                                                        '((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6, 4 4)))'), 1000));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:259
SELECT ST_ASTEXT(ST_BUFFER(g, 20)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:262
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)))'), -2));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:264
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)))'), -5));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:267
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)))'), -2));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:269
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)))'), -3));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:271
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)),((14 14,14 16,16 16,16 14,14 14)))'), -1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:273
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)),((14 14,14 16,16 16,16 14,14 14)))'), -2));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:275
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)),((14 14,14 16,16 16,16 14,14 14)))'), -4));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:277
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)),((14 14,14 16,16 16,16 14,14 14)))'), -5));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:279
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)),((14 14,14 16,16 16,16 14,14 14)))'), -10));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:281
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)),((10 10,10 20,20 20,20 10,10 10)))'), -1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:283
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)),((10 10,10 20,20 20,20 10,10 10)))'), -3));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:285
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)),((10 10,10 20,20 20,20 10,10 10)))'), -5));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:287
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)),((10 10,10 20,20 20,20 10,10 10)))'), -10));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:293
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT(@star_collection_elems), 0));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:296
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT(@star_collection_multilinestr), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:298
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'), 0));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:300
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'), 10));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:302
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION()))'), 100));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:307
SELECT ST_AREA(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(10 10),MULTIPOINT(0 0,10 10))'), 10)) BETWEEN 568.21 AND 568.22;
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:310
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(10 10),MULTIPOINT(0 0,10 10)))'), 5));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:313
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3),'
                                                              'MULTILINESTRING((0 0,0 10,10 10,10 0),(10 10,10 15,15 15,10 10)))'), 50));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:317
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,0 10,10 10))'), 20));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:320
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,0 10,10 10),GEOMETRYCOLLECTION())'), 10));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:322
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(10 10),'
                                                              'MULTIPOINT(0 0,10 10),'
                                                              'LINESTRING(1 1,2 2,3 3),'
                                                              'MULTILINESTRING((0 0,0 10,10 10,10 0),(10 10,10 15,15 15,10 10)))'), 0));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:328
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0, 0 0)))'), 5));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:331
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0, 0 0)))))'), 5));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:334
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4, 4 4)),'
                                                              'MULTIPOLYGON(((0 0,0 10,10 10,10 0, 0 0)),((10 10,10 15,15 15,15 10,10 10))))'), 10));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:343
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(10 10),'
                                                                                 'MULTIPOINT(0 0,10 10)),'
                                                              'GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3),'
                                                                                 'MULTILINESTRING((0 0,0 10,10 10,10 0),(10 10,10 15,15 15,10 10))))'), 10)) as result;
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:349
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(10 10),'
                                                                                 'MULTIPOINT(0 0,10 10)),'
                                                              'GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3),'
                                                                                 'MULTILINESTRING((0 0,0 10,10 10,10 0),(10 10,10 15,15 15,10 10))),'
                                                              'GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4, 4 4)),'
                                                                                 'MULTIPOLYGON(((0 0,0 10,10 10,10 0, 0 0)),'
                                                                                              '((10 10,10 15,15 15,15 10,10 10)))))'),1000));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:358
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(10 10),'
                                                                                 'MULTIPOINT(0 0,10 10)),'
                                                              'GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3),'
                                                                                 'MULTILINESTRING((0 0,0 10,10 10,10 0),(10 10,10 15,15 15,10 10))),'
                                                              'GEOMETRYCOLLECTION(GEOMETRYCOLLECTION()))'), 1000));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:365
SELECT ST_ASTEXT(ST_BUFFER(g, 20)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:368
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0)))'), -2));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:370
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0)))'), -5));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:372
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)),((10 10,10 20,20 20,20 10,10 10))))'), -2));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:374
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)),((10 10,10 20,20 20,20 10,10 10))))'), -10));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:376
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0)), POLYGON((10 10,10 20,20 20,20 10,10 10)))'), -2));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:378
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0)), POLYGON((10 10,10 20,20 20,20 10,10 10)))'), -5));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:380
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0)), MULTIPOLYGON(((10 10,10 20,20 20,20 10,10 10))))'), -2));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:382
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0)), MULTIPOLYGON(((10 10,10 20,20 20,20 10,10 10))))'), -10));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:393
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 2, ST_BUFFER_STRATEGY('point_circle', 1)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:396
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 2, ST_BUFFER_STRATEGY('point_circle', 2)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:399
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(2.34 -2.34)'), 3, ST_BUFFER_STRATEGY('point_circle', 3)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:401
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(1000 -1000)'), 5, ST_BUFFER_STRATEGY('point_circle', 5)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:404
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0.000001)'), 10, ST_BUFFER_STRATEGY('point_circle', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:407
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 0,0 0,0 0)'), 5, ST_BUFFER_STRATEGY('point_circle', 20)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:410
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOINT(10 10,20 20,30 30)'), 5, ST_BUFFER_STRATEGY('point_circle', 4)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:413
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOINT(10 15,15 15,15 10)'), 5, ST_BUFFER_STRATEGY('point_circle', 25)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:416
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOINT(1 -1,1000 -1000,0.0001 0.000)'), 100, ST_BUFFER_STRATEGY('point_circle', 50)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:418
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(5 5))'), 5, ST_BUFFER_STRATEGY('point_circle', 4)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:420
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOINT(5 5,10 10))'), 5, ST_BUFFER_STRATEGY('point_circle', 4)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:422
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(5 5),MULTIPOINT(5 5))'), 5, ST_BUFFER_STRATEGY('point_circle', 4)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:425
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(5 5),MULTIPOINT(10 10,15 15))'), 5, ST_BUFFER_STRATEGY('point_circle', 20)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:431
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 2, ST_BUFFER_STRATEGY('point_square')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:433
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(2.34 -2.34)'), 3, ST_BUFFER_STRATEGY('point_square')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:435
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(1000 -1000)'), 5, ST_BUFFER_STRATEGY('point_square')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:437
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0.000001)'), 10, ST_BUFFER_STRATEGY('point_square')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:440
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 0,0 0,0 0)'), 5, ST_BUFFER_STRATEGY('point_square')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:442
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOINT(10 10,20 20,30 30)'), 5, ST_BUFFER_STRATEGY('point_square')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:444
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOINT(10 15,15 15,15 10)'), 5, ST_BUFFER_STRATEGY('point_square')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:446
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOINT(1 -1,1000 -1000,0.0001 0.000)'), 100, ST_BUFFER_STRATEGY('point_square')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:448
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(5 5))'), 5, ST_BUFFER_STRATEGY('point_square')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:450
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOINT(5 5,10 10))'), 5, ST_BUFFER_STRATEGY('point_square')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:452
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(5 5),MULTIPOINT(5 5))'), 5, ST_BUFFER_STRATEGY('point_square')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:454
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(5 5),MULTIPOINT(10 10,15 15))'), 5, ST_BUFFER_STRATEGY('point_square')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:461
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(1 1,1 1)'), 5, ST_BUFFER_STRATEGY('end_round', 1)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:464
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,-0.00 0,0.0 0)'), 5, ST_BUFFER_STRATEGY('end_round', 3)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:467
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,0 5,5 5,5 0,0 0)'), 10, ST_BUFFER_STRATEGY('end_round', 4)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:470
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(1 -1,1000 -1000,0.0001 0.000)'), 1000, ST_BUFFER_STRATEGY('end_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:473
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,-0.00 0),(0.0 0,0 -0))'), 10, ST_BUFFER_STRATEGY('end_round', 1)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:476
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,0 5,5 5,5 0,0 0))'), 50, ST_BUFFER_STRATEGY('end_round', 5)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:479
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((0 10,10 0),(10 0,0 0),(0 0,10 10))'), 100, ST_BUFFER_STRATEGY('end_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:482
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((1 -1,1000 -1000,0.0001 0.000),(2 2,4 -9.002))'), 1000, ST_BUFFER_STRATEGY('end_round', 50)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:485
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,5 5,10 10))'), 10, ST_BUFFER_STRATEGY('end_round', 4)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:488
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTILINESTRING((0 0,5 0),(0 0,0 5)))'), 10, ST_BUFFER_STRATEGY('end_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:491
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,5 5,10 10),'
                                                              'MULTILINESTRING((0 0,10 10)))'), 10, ST_BUFFER_STRATEGY('end_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:495
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,5 5,10 10),'
                                                              'LINESTRING(0 0,-5 -5,-10 -10),'
                                                              'MULTILINESTRING((0 0,5 5,10 10)),'
                                                              'MULTILINESTRING((0 0,10 0),(0 0,-10 0)))'), 10, ST_BUFFER_STRATEGY('end_round', 50)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:501
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,0 5,5 5,5 0,0 0)'), 1, ST_BUFFER_STRATEGY('end_round', 5)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:504
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,0 5,5 5,5 0,0 0)'), 2, ST_BUFFER_STRATEGY('end_round', 5)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:511
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(1 1,1 1)'), 5, ST_BUFFER_STRATEGY('end_flat')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:514
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,-0.00 0,0.0 0)'), 5, ST_BUFFER_STRATEGY('end_flat')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:517
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,0 5,5 5,5 0,0 0)'), 10, ST_BUFFER_STRATEGY('end_flat')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:520
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(1 -1,1000 -1000,0.0001 0.000)'), 1000, ST_BUFFER_STRATEGY('end_flat')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:523
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,-0.00 0),(0.0 0,0 -0))'), 10, ST_BUFFER_STRATEGY('end_flat')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:526
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,0 5,5 5,5 0,0 0))'), 50, ST_BUFFER_STRATEGY('end_flat')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:529
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((0 10,10 0),(10 0,0 0),(0 0,10 10))'), 100, ST_BUFFER_STRATEGY('end_flat')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:532
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((1 -1,1000 -1000,0.0001 0.000),(2 2,4 -9.002))'), 1000, ST_BUFFER_STRATEGY('end_flat')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:535
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,5 5,10 10))'), 10, ST_BUFFER_STRATEGY('end_flat')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:537
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTILINESTRING((0 0,5 0),(0 0,0 5)))'), 10, ST_BUFFER_STRATEGY('end_flat')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:540
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,5 5,10 10),'
                                                              'MULTILINESTRING((0 0,10 10)))'), 10, ST_BUFFER_STRATEGY('end_flat')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:544
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,5 5,10 10),'
                                                              'LINESTRING(0 0,-5 -5,-10 -10),'
                                                              'MULTILINESTRING((0 0,5 5,10 10)),'
                                                              'MULTILINESTRING((0 0,10 0),(0 0,-10 0)))'), 10, ST_BUFFER_STRATEGY('end_flat')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:554
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(1 1,1 1)'), 5, ST_BUFFER_STRATEGY('join_round', 1)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:557
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,-0.00 0,0.0 0)'), 5, ST_BUFFER_STRATEGY('join_round', 3)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:560
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(10 10,10 15,15 15,15 10,10 10)'), 10, ST_BUFFER_STRATEGY('join_round', 4)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:563
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(1 -1,1000 -1000,0.0001 0.000)'), 1000, ST_BUFFER_STRATEGY('join_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:566
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,-0.00 0),(0.0 0,0 -0))'), 10, ST_BUFFER_STRATEGY('join_round', 1)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:569
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,0 5,5 5,5 0,0 0))'), 50, ST_BUFFER_STRATEGY('join_round', 5)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:572
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((0 10,10 0),(10 0,0 0),(0 0,10 10))'), 100, ST_BUFFER_STRATEGY('join_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:575
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((1 -1,1000 -1000,0.0001 0.000),(2 2,4 -9.002))'), 1000, ST_BUFFER_STRATEGY('join_round', 50)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:578
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 5,5 5,0 0))'), 1, ST_BUFFER_STRATEGY('join_round', 1)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:581
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'), 5, ST_BUFFER_STRATEGY('join_round', 5)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:584
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((10 10,10 20,20 20,20 10,10 10))'), 10, ST_BUFFER_STRATEGY('join_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:587
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((10 0,0 10,-10 0,0 -10,10 0 ))'), 10, ST_BUFFER_STRATEGY('join_round', 50)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:590
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 8,8 8,8 0,0 0),(2 2,6 2,6 6,2 6,2 2))'), 1, ST_BUFFER_STRATEGY('join_round',60)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:593
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4))'), 100, ST_BUFFER_STRATEGY('join_round', 60)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:596
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5,0 0)))'), 0.5, ST_BUFFER_STRATEGY('join_round', 1)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:599
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 10,10 0,0 0,0 10)),((0 0,10 10,10 0,0 0)))'), 1, ST_BUFFER_STRATEGY('join_round', 5)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:603
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,0 0)),((10 10,10 15,15 15,10 10)))'), 20, ST_BUFFER_STRATEGY('join_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:606
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)),((4 4,4 6,6 6,6 4, 4 4)))'), 4, ST_BUFFER_STRATEGY('join_round', 50)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:609
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)))'), 4, ST_BUFFER_STRATEGY('join_round', 60)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:612
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,5 5,10 10))'), 10, ST_BUFFER_STRATEGY('join_round', 4)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:615
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTILINESTRING((0 0,5 0),(0 0,0 5)))'), 10, ST_BUFFER_STRATEGY('join_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:617
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 5,5 5,5 0,0 0)))'), 10, ST_BUFFER_STRATEGY('join_round', 4)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:620
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOLYGON(((0 0,2 2,4 0,0 0)),((3 3,3 5,5 5,5 3,3 3))))'), 10, ST_BUFFER_STRATEGY('join_round', 4)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:623
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,5 5,10 10),'
                                                              'MULTILINESTRING((0 0,10 10)))'), 10, ST_BUFFER_STRATEGY('join_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:627
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,5 5,10 10),'
                                                              'LINESTRING(0 0,-5 -5,-10 -10),'
                                                              'MULTILINESTRING((0 0,5 5,10 10)),'
                                                              'MULTILINESTRING((0 0,10 0),(0 0,-10 0)))'), 10, ST_BUFFER_STRATEGY('join_round', 50)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:633
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 5,5 5,5 0,0 0)),'
                                                              'MULTIPOLYGON(((0 0,2 2,4 0,0 0)),((3 3,3 5,5 5,5 3,3 3))))'), 10, ST_BUFFER_STRATEGY('join_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:637
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,5 5,10 10),'
                                                              'POLYGON((0 0,0 5,5 5,5 0,0 0)),'
                                                              'MULTILINESTRING((0 0,5 5,10 10)),'
                                                              'MULTIPOLYGON(((0 0,1 1,1 0,0 0)),((2 2,3 3,3 2,2 2))))'), 10, ST_BUFFER_STRATEGY('join_round', 50)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:647
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(1 1,1 1)'), 5, ST_BUFFER_STRATEGY('join_miter', 1)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:650
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,-0.00 0,0.0 0)'), 5, ST_BUFFER_STRATEGY('join_miter', 3)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:653
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,0 5,5 5,5 0,0 0)'), 10, ST_BUFFER_STRATEGY('join_miter', 4)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:656
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(1 -1,1000 -1000,0.0001 0.000)'), 1000, ST_BUFFER_STRATEGY('join_miter', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:659
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,-0.00 0),(0.0 0,0 -0))'), 10, ST_BUFFER_STRATEGY('join_miter', 1)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:662
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,0 5,5 5,5 0,0 0))'), 50, ST_BUFFER_STRATEGY('join_miter', 5)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:665
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((0 10,10 0),(10 0,0 0),(0 0,10 10))'), 100, ST_BUFFER_STRATEGY('join_miter', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:668
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((1 -1,1000 -1000,0.0001 0.000),(2 2,4 -9.002))'), 1000, ST_BUFFER_STRATEGY('join_miter', 50)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:671
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 5,5 5,0 0))'), 1, ST_BUFFER_STRATEGY('join_miter', 1)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:674
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'), 5, ST_BUFFER_STRATEGY('join_miter', 5)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:677
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((10 10,10 20,20 20,20 10,10 10))'), 10, ST_BUFFER_STRATEGY('join_miter', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:680
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((10 0,0 10,-10 0,0 -10,10 0 ))'), 10, ST_BUFFER_STRATEGY('join_miter', 50)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:683
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 8,8 8,8 0,0 0),(2 2,6 2,6 6,2 6,2 2))'), 1, ST_BUFFER_STRATEGY('join_miter',60)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:686
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4))'), 100, ST_BUFFER_STRATEGY('join_miter', 60)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:689
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5,0 0)))'), 0.5, ST_BUFFER_STRATEGY('join_miter', 1)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:692
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 10,10 0,0 0,0 10)),((0 0,10 10,10 0,0 0)))'), 1, ST_BUFFER_STRATEGY('join_miter', 5)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:695
SELECT ST_AREA(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,0 0)),((10 10,10 15,15 15,10 10)))'), 20, ST_BUFFER_STRATEGY('join_miter', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:698
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)),((4 4,4 6,6 6,6 4, 4 4)))'), 4, ST_BUFFER_STRATEGY('join_miter', 50)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:700
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)))'), 4, ST_BUFFER_STRATEGY('join_miter', 60)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:703
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,5 5,10 10))'), 10, ST_BUFFER_STRATEGY('join_miter', 4)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:706
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTILINESTRING((0 0,5 0),(0 0,0 5)))'), 10, ST_BUFFER_STRATEGY('join_miter', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:708
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 5,5 5,5 0,0 0)))'), 10, ST_BUFFER_STRATEGY('join_miter', 4)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:711
SELECT ST_AREA(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOLYGON(((0 0,2 2,4 0,0 0)),((3 3,3 5,5 5,5 3,3 3))))'), 10, ST_BUFFER_STRATEGY('join_miter', 4)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:714
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,5 5,10 10),'
                                                              'MULTILINESTRING((0 0,10 10)))'), 10, ST_BUFFER_STRATEGY('join_miter', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:718
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,5 5,10 10),'
                                                              'LINESTRING(0 0,-5 -5,-10 -10),'
                                                              'MULTILINESTRING((0 0,5 5,10 10)),'
                                                              'MULTILINESTRING((0 0,10 0),(0 0,-10 0)))'), 10, ST_BUFFER_STRATEGY('join_miter', 50)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:723
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 5,5 5,5 0,0 0)),'
                                                              'MULTIPOLYGON(((0 0,2 2,4 0,0 0)),((3 3,3 5,5 5,5 3,3 3))))'), 10, ST_BUFFER_STRATEGY('join_miter', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:727
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,5 5,10 10),'
                                                              'POLYGON((0 0,0 5,5 5,5 0,0 0)),'
                                                              'MULTILINESTRING((0 0,5 5,10 10)),'
                                                              'MULTIPOLYGON(((0 0,1 1,1 0,0 0)),((2 2,3 3,3 2,2 2))))'), 10, ST_BUFFER_STRATEGY('join_miter', 50)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:737
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(5 5,10 10)'), 5,
                           ST_BUFFER_STRATEGY('end_flat'), ST_BUFFER_STRATEGY('join_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:741
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(5 5,10 10)'), 5, 
                           ST_BUFFER_STRATEGY('end_flat'), ST_BUFFER_STRATEGY('join_miter', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:745
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(5 5,10 10)'), 5, 
                           ST_BUFFER_STRATEGY('end_round', 10), ST_BUFFER_STRATEGY('join_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:749
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(5 5,10 10)'), 5, 
                           ST_BUFFER_STRATEGY('end_round', 10), ST_BUFFER_STRATEGY('join_miter', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:753
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(5 5,10 10)'), 5, 
                           ST_BUFFER_STRATEGY('join_round', 10), ST_BUFFER_STRATEGY('end_flat')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:757
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(5 5,10 10)'), 5,
                           ST_BUFFER_STRATEGY('join_round', 10), ST_BUFFER_STRATEGY('end_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:761
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(5 5,10 10)'), 5,
                           ST_BUFFER_STRATEGY('join_miter', 10), ST_BUFFER_STRATEGY('end_flat')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:765
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(5 5,10 10)'), 5,
                           ST_BUFFER_STRATEGY('join_miter', 10), ST_BUFFER_STRATEGY('end_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:774
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(1 1, 3 9, 4 6)'), 1,
                           ST_BUFFER_STRATEGY('End_Round', 18), ST_BUFFER_STRATEGY('JOIN_MITER', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:778
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(1 1, 3 9, 4 6)'), 1,
                           ST_BUFFER_STRATEGY('END_flat'), ST_BUFFER_STRATEGY('Join_Round', 30)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:782
SET @buf_strat = ST_BUFFER_STRATEGY('point_circle', 10);
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:784
CREATE TABLE t0(geom GEOMETRY);
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:785
INSERT INTO t0 VALUES
    (ST_GEOMFROMTEXT('POINT(0 0)')),
    (ST_GEOMFROMTEXT('point(1 1)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:790
SELECT ST_ASTEXT(ST_BUFFER(geom, 1, @buf_strat)) FROM t0;
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:794
CREATE TABLE t1(geom GEOMETRY, strategy binary(12));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:796
INSERT INTO t1 VALUES
    (ST_GEOMFROMTEXT('POINT(0 0)'), ST_BUFFER_STRATEGY('point_circle', 10)),
    (ST_GEOMFROMTEXT('POINT(1 1)'), ST_BUFFER_STRATEGY('point_square'));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:801
SELECT ST_ASTEXT(ST_BUFFER(geom, 1, strategy)) FROM t1;
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:804
SELECT HEX(ST_BUFFER_STRATEGY('join_miter', 10));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:807
SET names gb18030;
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:810
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(1 1, 3 9, 4 6)'), 1,
                           ST_BUFFER_STRATEGY('end_flat'), ST_BUFFER_STRATEGY('join_miter', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:813
SET names default;
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:818
SELECT ST_ASTEXT(ST_BUFFER(NULL, 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:820
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), NULL));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:822
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 1, NULL));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:825
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT()'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:828
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING()'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:831
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON(())'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:834
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOINT()'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:837
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING(())'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:840
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON((()))'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:843
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(a 0)'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:846
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(! 0)'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:849
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT('!' 0)'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:852
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(12,34 0)'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:855
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(a 0,10 10)'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:858
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,! 10)'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:861
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING('!' 0,10 10)'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:864
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(12,34 0,10 10)'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:867
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((a 0,10 10,10 0,0 0))'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:870
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,! 10,10 0,0 0))'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:873
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON(('!' 0,10 10,10 0,0 0))'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:876
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0))'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:879
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0))'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:882
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,5 5))'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:885
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,5 5,10 10))'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:888
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 5,10 10),(0 0))'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:891
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,5 5)),((10 10)))'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:894
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,5 5)),((1 1,1 1,1 1,1 1)))'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:897
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,5 5,10 10)),((10 10))'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:901
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), -1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:904
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), -100));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:907
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOINT(0 0)'), -10));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:910
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOINT(0 0,1 1,2 2,3 3)'), -20));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:913
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,1 1,2 2,3 3)'), -20));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:916
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,1 1,2 0,3 1,4 0)'), -1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:919
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,1 1),(2 2,3 3))'), -5));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:922
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 10),(10 0,0 10))'), -2));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:925
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))'), -2));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:928
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,10 10))'), -2));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:931
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), MULTIPOINT(0 0,2 2,4 4))'), -2));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:934
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,2 2), MULTILINESTRING((4 4,5 5),(6 6,7 7)))'), -2));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:937
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                               'POINT(0 0),'
                                               'LINESTRING(0 0,2 2,4 4,6 6,8 8,10 10),'
                                               'MULTIPOINT(0 0,10 10,20 20,30 30,40 40),'
                                               'MULTILINESTRING((0 0,10 0),(0 0,0 10),(0 0,-10 0),(0 0,0 -10)))'), -2));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:945
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'), 1, ST_BUFFER_STRATEGY('point_circle', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:948
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((0 10,10 0),(10 0,0 0))'), 100, ST_BUFFER_STRATEGY('point_circle', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:951
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'), 1, ST_BUFFER_STRATEGY('point_circle', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:954
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,1 1,2 0,0 0)),((3 3,4 4,5 3,3 3)))'), 1, ST_BUFFER_STRATEGY('point_circle', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:957
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'), 1, ST_BUFFER_STRATEGY('point_square')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:960
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 0),(0 0,-10 0))'), 1, ST_BUFFER_STRATEGY('point_square')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:963
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((5 5,5 10,10 10,10 5,5 5))'), 5, ST_BUFFER_STRATEGY('point_square')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:966
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,1 1,2 0,0 0)),((3 3,4 4,5 3,3 3)))'), 1, ST_BUFFER_STRATEGY('point_square')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:970
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 1, ST_BUFFER_STRATEGY('end_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:973
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOINT(0 0,10 0,-10 0)'), 1, ST_BUFFER_STRATEGY('end_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:976
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'), 1, ST_BUFFER_STRATEGY('end_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:979
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,1 1,2 0,0 0)),((3 3,4 4,5 3,3 3)))'), 1, ST_BUFFER_STRATEGY('end_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:982
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 1, ST_BUFFER_STRATEGY('end_flat')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:985
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOINT(0 0,10 0,-10 0)'), 1, ST_BUFFER_STRATEGY('end_flat')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:988
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'), 1, ST_BUFFER_STRATEGY('end_flat')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:991
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,1 1,2 0,0 0)),((3 3,4 4,5 3,3 3)))'), 1, ST_BUFFER_STRATEGY('end_flat')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:995
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 1, ST_BUFFER_STRATEGY('join_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:998
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOINT(0 0,10 0,-10 0)'), 1, ST_BUFFER_STRATEGY('join_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1001
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 1, ST_BUFFER_STRATEGY('join_miter', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1004
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOINT(0 0,10 0,-10 0)'), 1, ST_BUFFER_STRATEGY('join_miter', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1008
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(1 1)'), 1,
                           ST_BUFFER_STRATEGY('point_square'), ST_BUFFER_STRATEGY('end_round', 30)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1012
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(1 1)'), 1,
                           ST_BUFFER_STRATEGY('point_square'), ST_BUFFER_STRATEGY('end_flat')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1016
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(1 1)'), 1,
                           ST_BUFFER_STRATEGY('point_square'), ST_BUFFER_STRATEGY('join_round', 30)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1020
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(1 1)'), 1,
                           ST_BUFFER_STRATEGY('point_square'), ST_BUFFER_STRATEGY('join_miter', 30)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1024
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(1 1)'), 1,
                           ST_BUFFER_STRATEGY('end_round', 10), ST_BUFFER_STRATEGY('join_round', 30)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1028
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(1 1)'), 1,
                           ST_BUFFER_STRATEGY('end_round', 10), ST_BUFFER_STRATEGY('join_miter', 30)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1032
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(1 1)'), 1,
                           ST_BUFFER_STRATEGY('end_flat'), ST_BUFFER_STRATEGY('join_round', 30)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1036
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(1 1)'), 1,
                           ST_BUFFER_STRATEGY('end_flat'), ST_BUFFER_STRATEGY('join_miter', 30)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1040
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(1 1)'), 1,
                           ST_BUFFER_STRATEGY('point_square'), ST_BUFFER_STRATEGY('end_flat'), ST_BUFFER_STRATEGY('join_miter', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1044
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(1 1)'), 1,
                           ST_BUFFER_STRATEGY('point_square'), ST_BUFFER_STRATEGY('end_round', 20), ST_BUFFER_STRATEGY('join_miter', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1049
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 8,8 8,8 0,0 0),(2 2,6 2,6 6,2 6,2 2))'), 1,
                           ST_BUFFER_STRATEGY('end_round', 30), ST_BUFFER_STRATEGY('join_round',60)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1053
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 8,8 8,8 0,0 0),(2 2,6 2,6 6,2 6,2 2))'), 1,
                           ST_BUFFER_STRATEGY('end_flat'), ST_BUFFER_STRATEGY('join_round',60)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1057
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 8,8 8,8 0,0 0),(2 2,6 2,6 6,2 6,2 2))'), 1,
                           ST_BUFFER_STRATEGY('point_circle', 30), ST_BUFFER_STRATEGY('join_round',60)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1061
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 8,8 8,8 0,0 0),(2 2,6 2,6 6,2 6,2 2))'), 1,
                           ST_BUFFER_STRATEGY('point_square'), ST_BUFFER_STRATEGY('join_round',60)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1065
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 8,8 8,8 0,0 0),(2 2,6 2,6 6,2 6,2 2))'), 1,
                           ST_BUFFER_STRATEGY('end_round', 30), ST_BUFFER_STRATEGY('point_circle',60)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1069
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 8,8 8,8 0,0 0),(2 2,6 2,6 6,2 6,2 2))'), 1,
                           ST_BUFFER_STRATEGY('end_round', 30), ST_BUFFER_STRATEGY('point_square')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1073
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 8,8 8,8 0,0 0),(2 2,6 2,6 6,2 6,2 2))'), 1,
                           ST_BUFFER_STRATEGY('end_flat'), ST_BUFFER_STRATEGY('point_circle',60)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1077
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 8,8 8,8 0,0 0),(2 2,6 2,6 6,2 6,2 2))'), 1,
                           ST_BUFFER_STRATEGY('end_flat'), ST_BUFFER_STRATEGY('point_square')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1081
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 8,8 8,8 0,0 0),(2 2,6 2,6 6,2 6,2 2))'), 1,
                           ST_BUFFER_STRATEGY('join_round', 20), ST_BUFFER_STRATEGY('end_flat'), ST_BUFFER_STRATEGY('point_circle',60)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1085
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 8,8 8,8 0,0 0),(2 2,6 2,6 6,2 6,2 2))'), 1,
                           ST_BUFFER_STRATEGY('join_round', 20), ST_BUFFER_STRATEGY('end_round', 30), ST_BUFFER_STRATEGY('point_square')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1090
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(1 1, 3 9, 4 6)'), 1,
                           ST_BUFFER_STRATEGY('end_flat'), ST_BUFFER_STRATEGY('point_circle', 20)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1094
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(1 1, 3 9, 4 6)'), 1,
                           ST_BUFFER_STRATEGY('end_flat'), ST_BUFFER_STRATEGY('point_square')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1098
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(1 1, 3 9, 4 6)'), 1,
                           ST_BUFFER_STRATEGY('join_miter',10), ST_BUFFER_STRATEGY('point_circle', 20)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1102
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(1 1, 3 9, 4 6)'), 1,
                           ST_BUFFER_STRATEGY('join_miter',10), ST_BUFFER_STRATEGY('point_square')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1106
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(1 1, 3 9, 4 6)'), 1,
                           ST_BUFFER_STRATEGY('end_flat'), ST_BUFFER_STRATEGY('join_miter',10), ST_BUFFER_STRATEGY('point_circle', 20)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1110
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(1 1, 3 9, 4 6)'), 1,
                           ST_BUFFER_STRATEGY('end_flat'), ST_BUFFER_STRATEGY('join_miter',10), ST_BUFFER_STRATEGY('point_square')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1115
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(1 1)'), 1,
                           ST_BUFFER_STRATEGY('point_square', 20)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1119
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(1 1,2 2)'), 1,
                           ST_BUFFER_STRATEGY('end_flat', 20)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1124
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 1,
                           ST_BUFFER_STRATEGY('point_circle')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1128
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,1 1)'), 1,
                           ST_BUFFER_STRATEGY('end_round')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1132
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 8,8 8,8 0,0 0),(2 2,6 2,6 6,2 6,2 2))'), 1,
                           ST_BUFFER_STRATEGY('join_round')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1136
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 8,8 8,8 0,0 0),(2 2,6 2,6 6,2 6,2 2))'), 1,
                           ST_BUFFER_STRATEGY('join_miter')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1141
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 1, 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1144
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 1, ST_GEOMFROMTEXT('POINT(1 1)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1147
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 1, ST_BUFFER_STRATEGY('point_square'), ST_GEOMFROMTEXT('POINT(1 1)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1151
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 1, ST_BUFFER_STRATEGY('point_round')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1154
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 1, ST_BUFFER_STRATEGY('point_flat')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1157
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 1, ST_BUFFER_STRATEGY('end_circle')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1160
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 1, ST_BUFFER_STRATEGY('end_miter')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1163
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 1, ST_BUFFER_STRATEGY('join_square')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1166
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 1, ST_BUFFER_STRATEGY('join_flat')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1169
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 1, ST_BUFFER_STRATEGY('joint_round')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1171
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 1, ST_BUFFER_STRATEGY('join_round2', 16)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1173
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 1, ST_BUFFER_STRATEGY('join_rou', 32)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1177
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 1, ST_BUFFER_STRATEGY('point_circle', 0)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1180
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 1, ST_BUFFER_STRATEGY('point_circle', -1)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1183
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 1, ST_BUFFER_STRATEGY('point_circle', -1000)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1186
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,5 5,10 10)'), 1, ST_BUFFER_STRATEGY('end_round', 0)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1189
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,5 5,10 10)'), 1, ST_BUFFER_STRATEGY('end_round', -1)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1192
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,5 5,10 10)'), 1, ST_BUFFER_STRATEGY('end_round', -1000)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1195
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,5 5,10 10)'), 1, ST_BUFFER_STRATEGY('join_round', 0)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1198
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,5 5,10 10)'), 1, ST_BUFFER_STRATEGY('join_round', -1)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1201
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,5 5,10 10)'), 1, ST_BUFFER_STRATEGY('join_round', -1000)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1204
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,5 5,10 10)'), 1, ST_BUFFER_STRATEGY('join_miter', 0)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1207
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,5 5,10 10)'), 1, ST_BUFFER_STRATEGY('join_miter', -1)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1210
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,5 5,10 10)'), 1, ST_BUFFER_STRATEGY('join_miter', -1000)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1214
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 5,
                           ST_BUFFER_STRATEGY('point_square'), ST_BUFFER_STRATEGY('point_circle', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1218
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 5,
                           ST_BUFFER_STRATEGY('point_cicle', 10), ST_BUFFER_STRATEGY('point_square')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1222
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(5 5,10 10)'), 5,
                           ST_BUFFER_STRATEGY('end_flat'), ST_BUFFER_STRATEGY('end_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1226
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(5 5,10 10)'), 5,
                           ST_BUFFER_STRATEGY('join_miter', 10), ST_BUFFER_STRATEGY('join_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1230
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((5 5,5 10,10 10,10 5,5 5))'), 5,
                           ST_BUFFER_STRATEGY('join_miter', 10), ST_BUFFER_STRATEGY('join_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1234
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,1 1))'), 5,
                           ST_BUFFER_STRATEGY('end_flat'), ST_BUFFER_STRATEGY('end_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1239
SELECT ST_BUFFER_STRATEGY('end_round', 10, 100);
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1241
SELECT ST_BUFFER_STRATEGY();
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1243
SELECT ST_BUFFER();
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1245
SELECT ST_BUFFER(ST_GEOMFROMTEXT('point(0 0)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1248
do
st_buffer(point(-5,0),8772,st_buffer_strategy('point_circle',8*1024));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1259
CREATE TABLE t1 (id INT, a VARCHAR(20));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1260
INSERT INTO t1 VALUES (2, 'point_square');
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1264
PREPARE stmt FROM 'SELECT COUNT(*) FROM (SELECT ST_Buffer_Strategy(a) AS a1
FROM t1 RIGHT OUTER JOIN t2 ON (t1.id > t2.id) GROUP BY a1) AS a2';
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1278
DO ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)', 0), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1281
DO ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)', 2000), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1287
SELECT ST_ISVALID(
  ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 0,0 0,0 0)'), 5)
) AS result;
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1291
SELECT ST_ISVALID(
  ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 0,0 0,0 0)'),
  5,
  ST_BUFFER_STRATEGY('point_circle', 20))
) AS result;
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1297
SELECT ST_ISVALID(
  ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 0,0 0,0 0)'),
  5,
  ST_BUFFER_STRATEGY('point_square'))
) AS result;
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1308
DO ST_BUFFER(
  ST_GEOMFROMTEXT(
    'LINESTRING(170 4756,168 4756,168 4759,168 4764,171 4764,171 3764)'
  ),
  10
);
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1321
DO ST_BUFFER(x'0A000000010100000000000000000000000000000000000000', 10);
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:79
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT(@star_center)));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:81
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT(@star_top)));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:83
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POINT(2.34 -2.34)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:85
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POINT(1e308 -1e308)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:87
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POINT(-0.0000 0.000001)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:89
SELECT ST_ASTEXT(ST_CENTROID(g)) FROM gis_geometrycollection WHERE fid=105;
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:95
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT(@star_all_points)));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:97
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT(@star_bottom_points)));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:99
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 0,0 0,0 0)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:101
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 5,5 5,5 0,0 0)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:103
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('MULTIPOINT(1 -1,1e308 -1e308,0.0001 0.000)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:105
SELECT ST_ASTEXT(ST_CENTROID(g)) FROM gis_geometrycollection WHERE fid=108;
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:111
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT(@star_top_to_center)));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:113
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT(@star_line_horizontal)));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:115
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('LINESTRING(0 0,-0.00 0,0.0 0)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:117
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('LINESTRING(0 0,0 5,5 5,5 0,0 0)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:119
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('LINESTRING(1 -1,1e308 -1e308,0.0001 0.000)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:121
SELECT ST_ASTEXT(ST_CENTROID(g)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:127
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT(@star_lines_near_vertical)));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:129
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT(@star_lines_near_horizontal)));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:132
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,-0.00 0),(0.0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:134
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,0 5,5 5,5 0,0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:136
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('MULTILINESTRING((0 10,10 0),(10 0,0 0),(0 0,10 10))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:138
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('MULTILINESTRING((1 -1,1e308 -1e308,0.0001 0.000),(2 2,4 -9.002))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:140
SELECT ST_ASTEXT(ST_CENTROID(g)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:146
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT(@star)));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:148
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:150
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POLYGON((0 0,0 5,5 5, 0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:152
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:154
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,-10 0,-10 -10,0 -10, 0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:156
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:158
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(0 0,0 10,10 10,10 0,0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:160
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POLYGON((4 4,4 6,6 6,6 4,4 4),(0 0,0 10,10 10,10 0,0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:162
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POLYGON((4 4,4 6,6 6,6 4,4 4),(8 8,8 10,10 10,10 8,8 8))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:164
SELECT ST_ASTEXT(ST_CENTROID(g)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:172
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5, 0 0)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:174
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 10,10 0,0 0, 0 10)),((0 0,10 10,10 0, 0 0)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:176
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10, 0 0)),((10 10,10 15,15 15,10 10)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:178
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)),((4 4,4 6,6 6,6 4,4 4)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:180
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0, 0 0),(4 4,4 6,6 6,6 4,4 4)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:182
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(0 0,0 10,10 10,10 0,0 0)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:184
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('MULTIPOLYGON(((4 4,4 6,6 6,6 4,4 4),(0 0,0 10,10 10,10 0,0 0)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:186
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('MULTIPOLYGON(((4 4,4 6,6 6,6 4,4 4),(8 8,8 10,10 10,10 8,8 8)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:188
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('MULTIPOLYGON(((10 10,10 0,5 10,10 10)),((0 10,0 20,5 10,0 10)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:190
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(0 0,0 10,10 10,10 0,0 0)),'
                                                          '((0 0,0 10,10 10,10 0,0 0)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:193
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(0 0,0 10,10 10,10 0,0 0)),'
                                                          '((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6, 4 4)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:196
SELECT ST_ASTEXT(ST_CENTROID(g)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:202
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT(@star_collection_elems)));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:204
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT(@star_collection_multilinestr)));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:208
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:210
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION()))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:212
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(10 10),MULTIPOINT(0 0,10 10))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:214
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(10 10),MULTIPOINT(0 0,10 10)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:216
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3),'
                                                                'MULTILINESTRING((0 0,0 10,10 10,10 0, 0 0),(10 10,10 15,15 15,10 10)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:219
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(10 10),'
                                                                'MULTIPOINT(0 0,10 10),'
                                                                'LINESTRING(1 1,2 2,3 3),'
                                                                'MULTILINESTRING((0 0,0 10,10 10,10 0, 0 0),(10 10,10 15,15 15,10 10)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:224
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0, 0 0)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:226
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0, 0 0)))))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:232
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0)),POLYGON((0 0,10 0,10 -10,0 -10,0 0)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:234
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,-10 10,-10 0,0 0)),POLYGON((0 0,0 10,10 10,10 0,0 0)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:238
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)),'
                                                                'MULTIPOLYGON(((0 0,0 10,10 10,10 0, 0 0)),((10 10,10 15,15 15,15 10,10 10))))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:241
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(),POLYGON((0 0,0 10,10 10,10 0,0 0)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:243
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0)),GEOMETRYCOLLECTION())')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:245
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(10 10),'
                                                                                   'MULTIPOINT(0 0,10 10)),'
                                                                'GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3),'
                                                                                   'MULTILINESTRING((0 0,0 10,10 10,10 0, 0 0),(10 10,10 15,15 15,10 10))))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:250
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(10 10),'
                                                                                   'MULTIPOINT(0 0,10 10)),'
                                                                'GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3),'
                                                                                   'MULTILINESTRING((0 0,0 10,10 10,10 0, 0 0),(10 10,10 15,15 15,10 10))),'
                                                                'GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)),'
                                                                                   'MULTIPOLYGON(((0 0,0 10,10 10,10 0, 0 0)),'
                                                                                                '((10 10,10 15,15 15,15 10,10 10)))))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:258
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(10 10),'
                                                                                   'MULTIPOINT(0 0,10 10)),'
                                                                'GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3),'
                                                                                   'MULTILINESTRING((0 0,0 10,10 10,10 0, 0 0),(10 10,10 15,15 15,10 10))),'
                                             'GEOMETRYCOLLECTION(GEOMETRYCOLLECTION()))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:264
SELECT ST_ASTEXT(ST_CENTROID(g)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:271
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT(@star_center,-1024)));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:274
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT(@star_all_points,-1)));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:276
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT(@star_top_to_center,0)));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:278
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT(@star_lines_near_vertical,2000)));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:280
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT(@star,0)));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:282
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT(@star_elem_vertical,0)));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:285
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT(@star_of_elems,4294967296)));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:288
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT(@star_collection_elems,4294967295000)));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:295
SELECT ST_ASTEXT(ST_CENTROID());
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:297
SELECT ST_ASTEXT(ST_CENTROID(NULL));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:300
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POINT()')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:303
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('LINESTRING()')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:306
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POLYGON(())')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:309
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('MULTIPOINT()')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:312
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('MULTILINESTRING(())')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:315
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('MULTIPOLYGON((()))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:318
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POINT(a 0)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:321
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POINT(! 0)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:324
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POINT('!' 0)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:327
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POINT(12,34 0)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:330
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('LINESTRING(a 0,10 10)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:333
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('LINESTRING(0 0,! 10)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:336
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('LINESTRING('!' 0,10 10)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:339
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('LINESTRING(12,34 0,10 10)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:342
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POLYGON((a 0,10 10,10 0,0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:345
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POLYGON((0 0,! 10,10 0,0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:348
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POLYGON(('!' 0,10 10,10 0,0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:351
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:354
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POLYGON((0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:357
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POLYGON((0 0,5 5))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:360
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POLYGON((0 0,5 5,10 10))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:363
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POLYGON((0 0,0 5,10 10),(0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:366
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,5 5,10 10)),((10 10)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:369
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,5 5,10 10)),((10 10))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:372
SELECT ST_ASTEXT(ST_CENTROID(0x000000000200000000000000000000000000000000));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:375
SELECT ST_ASTEXT(ST_CENTROID(0x010100000001000000010100000000000000000000));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:378
SELECT ST_ASTEXT(ST_CENTROID(0x010100000002000000000000000000000000000000));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:381
SELECT ST_ASTEXT(ST_CENTROID(0x000000000600000001000000000200000002000000));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:384
SELECT ST_ASTEXT(ST_CENTROID(0x000000000200000001000000050000000000000000));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:387
SELECT ST_ASTEXT(ST_CENTROID(0x010300000002000000010300000002000000050000));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:390
SELECT ST_ASTEXT(ST_CENTROID(0x010400000002000000010100000000000000000000));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:400
DO ST_Centroid(
  GeometryCollection(
    Polygon(
      LineString(Point(1, 1), Point(2, 2), Point(14, 7)),
      LineString(Point(1, 1), Point(2, 2), Point(3, 3))
    )
  )
);
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:414
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POINT(0 0)', 0)));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:417
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POINT(0 0)', 2000)));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:421
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POINT(0 0)', 4326)));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:429
DO ST_CENTROID(x'0A000000010100000000000000000000000000000000000000');
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:79
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT(@star_center)));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:81
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT(@star_top)));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:85
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POINT(2.34 -2.34)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:87
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POINT(1e308 -1e308)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:89
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POINT(-0.0000 0.000001)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:91
SELECT ST_ASTEXT(ST_CONVEXHULL(g)) FROM gis_geometrycollection WHERE fid=105;
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:97
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT(@star_all_points)));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:99
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT(@star_bottom_points)));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:101
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 0,0 0,0 0)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:103
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 5,5 5,5 0,0 0)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:105
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOINT(1 -1,1000 -1000,0.0001 0.000)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:113
Select ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOINT(5 0,25 0,15 10,15 25)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:115
SELECT ST_ASTEXT(ST_CONVEXHULL(g)) FROM gis_geometrycollection WHERE fid=108;
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:121
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT(@star_top_to_center)));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:123
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT(@star_line_horizontal)));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:125
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('LINESTRING(0 0,-0.00 0,0.0 0)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:127
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('LINESTRING(0 0,0 5,5 5,5 0,0 0)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:129
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('LINESTRING(1 -1,1000 -1000,0.0001 0.000)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:131
SELECT ST_ASTEXT(ST_CONVEXHULL(g)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:137
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT(@star_lines_near_vertical)));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:139
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT(@star_lines_near_horizontal)));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:142
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,-0.00 0),(0.0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:144
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,0 5,5 5,5 0,0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:146
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTILINESTRING((0 10,10 0),(10 0,0 0),(0 0,10 10))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:148
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTILINESTRING((1 -1,1000 -1000,0.0001 0.000))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:150
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTILINESTRING((4 7,1 0,1 7),(4 9,8 6,9 4))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:152
SELECT ST_ASTEXT(ST_CONVEXHULL(g)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:158
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT(@star)));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:160
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:162
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POLYGON((0 0,0 5,5 5, 0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:164
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POLYGON((5 2,5 5,2 8,5 2))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:166
Select ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POLYGON((5 0,15 25,25 0,15 5,5 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:168
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:170
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POLYGON((10 10,10 0,0 20,0 10,10 10))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:172
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,-10 0,-10 -10,0 -10, 0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:174
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:176
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(0 0,0 10,10 10,10 0,0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:178
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POLYGON((4 4,4 6,6 6,6 4,4 4),(0 0,0 10,10 10,10 0,0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:180
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POLYGON((4 4,4 6,6 6,6 4,4 4),(8 8,8 10,10 10,10 8,8 8))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:182
SELECT ST_ASTEXT(ST_CONVEXHULL(g)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:190
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5, 0 0)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:192
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 10,10 0,0 0, 0 10)),((0 0,10 10,10 0, 0 0)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:194
Select ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)),((4 4,4 6,6 6,6 4,4 4)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:196
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10, 0 0)),((10 10,10 15,15 15,10 10)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:198
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)),((4 4,4 6,6 6,6 4,4 4)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:200
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0, 0 0),(4 4,4 6,6 6,6 4,4 4)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:202
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(0 0,0 10,10 10,10 0,0 0)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:204
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOLYGON(((4 4,4 6,6 6,6 4,4 4),(0 0,0 10,10 10,10 0,0 0)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:206
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOLYGON(((4 4,4 6,6 6,6 4,4 4),(8 8,8 10,10 10,10 8,8 8)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:208
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOLYGON(((10 10,10 0,5 10,10 10)),((0 10,0 20,5 10,0 10)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:210
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(0 0,0 10,10 10,10 0,0 0)),'
                                                            '((0 0,0 10,10 10,10 0,0 0)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:213
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(0 0,0 10,10 10,10 0,0 0)),'
                                                            '((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6, 4 4)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:220
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT(@star_collection_elems)));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:222
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT(@star_collection_multilinestr)));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:226
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:228
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION()))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:230
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(10 10),MULTIPOINT(0 0,10 10))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:232
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(10 10),MULTIPOINT(0 0,10 10)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:234
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3),'
                                                                  'MULTILINESTRING((0 0,0 10,10 10,10 0, 0 0),(10 10,10 15,15 15,10 10)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:237
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(10 10),'
                                                                  'MULTIPOINT(0 0,10 10),'
                                                                  'LINESTRING(1 1,2 2,3 3),'
                                                                  'MULTILINESTRING((0 0,0 10,10 10,10 0, 0 0),(10 10,10 15,15 15,10 10)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:242
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0, 0 0)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:244
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0, 0 0)))))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:246
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0)),POLYGON((0 0,10 0,10 -10,0 -10,0 0)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:248
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,0 10,10 10,10 0,0 0),LINESTRING(0 0,10 0,10 -10,0 -10,0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:250
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)),'
                                                                  'MULTIPOLYGON(((0 0,0 10,10 10,10 0, 0 0)),((10 10,10 15,15 15,15 10,10 10))))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:253
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(),POLYGON((0 0,0 10,10 10,10 0,0 0)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:255
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0)),GEOMETRYCOLLECTION())')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:257
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(10 10),'
                                                                                     'MULTIPOINT(0 0,10 10)),'
                                                                  'GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3),'
                                                                                     'MULTILINESTRING((0 0,0 10,10 10,10 0, 0 0),(10 10,10 15,15 15,10 10))))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:262
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(10 10),'
                                                                                     'MULTIPOINT(0 0,10 10)),'
                                                                  'GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3),'
                                                                                     'MULTILINESTRING((0 0,0 10,10 10,10 0, 0 0),(10 10,10 15,15 15,10 10))),'
                                                                  'GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)),'
                                                                                     'MULTIPOLYGON(((0 0,0 10,10 10,10 0, 0 0)),'
                                                                                                  '((10 10,10 15,15 15,15 10,10 10)))))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:270
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(10 10),'
                                                                                     'MULTIPOINT(0 0,10 10)),'
                                                                  'GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3),'
                                                                                     'MULTILINESTRING((0 0,0 10,10 10,10 0, 0 0),(10 10,10 15,15 15,10 10))),'
                                                                  'GEOMETRYCOLLECTION(GEOMETRYCOLLECTION()))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:276
SELECT ST_ASTEXT(ST_CONVEXHULL(g)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:283
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT(@star_center,-1024)));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:286
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT(@star_all_points,-1)));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:288
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT(@star_top_to_center,0)));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:290
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT(@star_lines_near_vertical,2000)));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:292
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT(@star,0)));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:295
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT(@star_elem_vertical,4145)));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:298
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT(@star_of_elems,4294967296)));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:301
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT(@star_collection_elems,4294967295000)));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:308
SELECT ST_ASTEXT(ST_CONVEXHULL());
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:310
SELECT ST_ASTEXT(ST_CONVEXHULL(NULL));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:313
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POINT()')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:316
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('LINESTRING()')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:319
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POLYGON(())')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:322
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOINT()')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:325
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTILINESTRING(())')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:328
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOLYGON((()))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:331
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POINT(a 0)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:334
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POINT(! 0)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:337
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POINT('!' 0)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:340
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POINT(12,34 0)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:343
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('LINESTRING(a 0,10 10)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:346
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('LINESTRING(0 0,! 10)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:349
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('LINESTRING('!' 0,10 10)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:352
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('LINESTRING(12,34 0,10 10)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:355
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POLYGON((a 0,10 10,10 0,0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:358
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POLYGON((0 0,! 10,10 0,0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:361
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POLYGON(('!' 0,10 10,10 0,0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:364
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:367
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POLYGON((0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:370
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POLYGON((0 0,5 5))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:373
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POLYGON((0 0,5 5,10 10))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:376
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POLYGON((0 0,0 5,10 10),(0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:379
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,5 5,10 10)),((10 10)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:382
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,5 5,10 10)),((10 10))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:385
SELECT ST_ASTEXT(ST_CONVEXHULL(0x000000000200000000000000000000000000000000));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:388
SELECT ST_ASTEXT(ST_CONVEXHULL(0x010100000001000000010100000000000000000000));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:391
SELECT ST_ASTEXT(ST_CONVEXHULL(0x010100000002000000000000000000000000000000));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:394
SELECT ST_ASTEXT(ST_CONVEXHULL(0x000000000600000001000000000200000002000000));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:397
SELECT ST_ASTEXT(ST_CONVEXHULL(0x000000000200000001000000050000000000000000));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:400
SELECT ST_ASTEXT(ST_CONVEXHULL(0x010300000002000000010300000002000000050000));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:403
SELECT ST_ASTEXT(ST_CONVEXHULL(0x010400000002000000010100000000000000000000));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:413
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POINT(0 0)', 0)));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:416
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POINT(0 0)', 2000)));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:420
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POINT(0 0)', 4326)));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:428
DO ST_CONVEXHULL(x'0A000000010100000000000000000000000000000000000000');
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:52
SET @star_elem_vertical_1= 'POLYGON((5 0,15 25,25 0,15 5,5 0))';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:53
SET @star_elem_horizontal_1= 'POLYGON((25 0,0 15,30 15,22 10,25 0))';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:54
SET @star_center_1= 'POINT(15 10)';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:55
SET @star_top_1= 'POINT(15 25)';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:56
SET @star_bottom_left_1= 'POINT(5 0)';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:57
SET @star_bottom_right_1= 'POINT(25 0)';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:58
SET @star_bottom_points_1= 'MULTIPOINT(5 0,25 0)';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:59
SET @star_all_points_1= 'MULTIPOINT(5 0,25 0,15 10,15 25)';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:60
SET @star_line_horizontal_1= 'LINESTRING(10 15,20 15)';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:61
SET @star_line_vertical_1= 'LINESTRING(15 5,15 25)';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:62
SET @star_top_to_center_1= 'LINESTRING(15 25,15 10)';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:63
SET @star_lines_near_horizontal_1= 'MULTILINESTRING((25 0,0 15,15 30,0 5))';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:64
SET @star_lines_near_vertical_1= 'MULTILINESTRING((0 5,15 25,0 25))';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:65
SET @star_1= 'POLYGON((5 0,7 10,0 15,10 15,15 25,20 15,30 15,22 10,25 0,15 5,5 0))';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:66
SET @star_elem_vertical_val_1= '((5 0,15 25,25 0,15 5,5 0))';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:67
SET @star_elem_horizontal_val_1= '((25 0,0 15,30 15,22 10,25 0))';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:68
SET @star_of_elems_1='MULTIPOLYGON(((5 0,15 25,25 0,15 5,5 0)),((25 0,0 15,30 15,22 10,25 0)))';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:69
SET @star_collection_elems_1='GEOMETRYCOLLECTION(MULTIPOLYGON(((5 0,15 25,25 0,15 5,5 0)),((25 0,0 15,30 15,22 10,25 0))),POLYGON((5 0,7 10,0 15,10 15,15 25,20 15,30 15,22 10,25 0,15 5,5 0)),LINESTRING(15 25,15 10),MULTIPOINT(5 0,25 0),POINT(15 25))';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:72
SET @star_elem_vertical_2= 'POLYGON((15 0,25 25,35 0,25 5,15 0))';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:73
SET @star_elem_horizontal_2= 'POLYGON((35 0,10 15,40 15,32 10,35 0))';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:74
SET @star_center_2= 'POINT(25 10)';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:75
SET @star_top_2= 'POINT(25 25)';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:76
SET @star_bottom_left_2= 'POINT(15 0)';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:77
SET @star_bottom_right_2= 'POINT(35 0)';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:78
SET @star_bottom_points_2= 'MULTIPOINT(15 0,35 0)';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:79
SET @star_all_points_2= 'MULTIPOINT(15 0,35 0,35 10,25 25)';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:80
SET @star_line_horizontal_2= 'LINESTRING(20 15,30 15)';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:81
SET @star_line_vertical_2= 'LINESTRING(25 5,25 25)';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:82
SET @star_top_to_center_2= 'LINESTRING(25 25,25 10)';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:83
SET @star_lines_near_horizontal_2= 'MULTILINESTRING((35 0,10 15,25 30,10 5))';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:84
SET @star_lines_near_vertical_2= 'MULTILINESTRING((10 5,25 25,10 25))';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:85
SET @star_2= 'POLYGON((15 0,17 10,10 15,20 15,25 25,30 15,40 15,32 10,35 0,25 5,15 0))';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:86
SET @star_elem_vertical_val_2= '((15 0,25 25,35 0,25 5,15 0))';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:87
SET @star_elem_horizontal_val_2= '((35 0,10 15,40 15,32 10,35 0))';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:88
SET @star_of_elems_2='MULTIPOLYGON(((15 0,25 25,35 0,25 5,15 0)),((35 0,10 15,40 15,32 10,35 0)))';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:89
SET @star_collection_elems_2='GEOMETRYCOLLECTION(MULTIPOLYGON(((15 0,25 25,35 0,25 5,15 0)),((35 0,10 15,40 15,32 10,35 0))),POLYGON((15 0,17 10,10 15,20 15,25 25,30 15,40 15,32 10,35 0,25 5,15 0)),LINESTRING(25 25,25 10),MULTIPOINT(15 0,35 0),POINT(25 25))';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:92
SET @star_elem_vertical_3= 'POLYGON((65 0,75 25,85 0,75 5,65 0))';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:93
SET @star_elem_horizontal_3= 'POLYGON((85 0,60 15,90 15,82 10,85 0))';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:94
SET @star_center_3= 'POINT(75 10)';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:95
SET @star_top_3= 'POINT(75 25)';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:96
SET @star_bottom_left_3= 'POINT(65 0)';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:97
SET @star_bottom_right_3= 'POINT(85 0)';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:98
SET @star_bottom_points_3= 'MULTIPOINT(65 0,85 0)';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:99
SET @star_all_points_3= 'MULTIPOINT(65 0,85 0,75 10,75 25)';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:100
SET @star_line_horizontal_3= 'LINESTRING(70 15,80 15)';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:101
SET @star_line_vertical_3= 'LINESTRING(75 5,75 25)';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:102
SET @star_top_to_center_3= 'LINESTRING(75 25,75 10)';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:103
SET @star_lines_near_horizontal_3= 'MULTILINESTRING((85 0,60 15,85 30,60 5))';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:104
SET @star_lines_near_vertical_3= 'MULTILINESTRING((60 5,75 25,60 25))';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:105
SET @star_3= 'POLYGON((65 0,67 10,60 15,70 15,75 25,80 15,90 15,82 10,85 0,75 5,65 0))';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:106
SET @star_elem_vertical_val_3= '((65 0,75 25,85 0,75 5,65 0))';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:107
SET @star_elem_horizontal_val_3= '((85 0,60 15,90 15,82 10,85 0))';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:108
SET @star_of_elems_3='MULTIPOLYGON(((65 0,75 25,85 0,75 5,65 0)),((85 0,60 15,90 15,82 10,85 0)))';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:109
SET @star_collection_elems_3='GEOMETRYCOLLECTION(MULTIPOLYGON(((65 0,75 25,85 0,75 5,65 0)),((85 0,60 15,90 15,82 10,85 0))),POLYGON((65 0,67 10,60 15,70 15,75 25,80 15,90 15,82 10,85 0,75 5,65 0)),LINESTRING(75 25,75 10),MULTIPOINT(65 0,85 0),POINT(75 25))';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:113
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
 (115,ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:134
INSERT INTO gis_geometrycollection VALUES
 (200,ST_GEOMFROMTEXT(@star_1)),
 (201,ST_GEOMFROMTEXT(@star_elem_vertical_1)),
 (202,ST_GEOMFROMTEXT(@star_elem_horizontal_1)),
 (203,ST_GEOMFROMTEXT(@star_of_elems_1)),
 (204,ST_GEOMFROMTEXT(@star_top_1)),
 (205,ST_GEOMFROMTEXT(@star_center_1)),
 (206,ST_GEOMFROMTEXT(@star_bottom_left_1)),
 (207,ST_GEOMFROMTEXT(@star_bottom_right_1)),
 (208,ST_GEOMFROMTEXT(@star_bottom_points_1)),
 (209,ST_GEOMFROMTEXT(@star_all_points_1)),
 (210,ST_GEOMFROMTEXT(@star_line_horizontal_1)),
 (211,ST_GEOMFROMTEXT(@star_line_vertical_1)),
 (212,ST_GEOMFROMTEXT(@star_top_to_center_1)),
 (213,ST_GEOMFROMTEXT(@star_lines_near_horizontal_1)),
 (214,ST_GEOMFROMTEXT(@star_lines_near_vertical_1)),
 (215,ST_GEOMFROMTEXT(@star_collection_elems_1));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:155
INSERT INTO gis_geometrycollection VALUES
 (300,ST_GEOMFROMTEXT(@star_2)),
 (301,ST_GEOMFROMTEXT(@star_elem_vertical_2)),
 (302,ST_GEOMFROMTEXT(@star_elem_horizontal_2)),
 (303,ST_GEOMFROMTEXT(@star_of_elems_2)),
 (304,ST_GEOMFROMTEXT(@star_top_2)),
 (305,ST_GEOMFROMTEXT(@star_center_2)),
 (306,ST_GEOMFROMTEXT(@star_bottom_left_2)),
 (307,ST_GEOMFROMTEXT(@star_bottom_right_2)),
 (308,ST_GEOMFROMTEXT(@star_bottom_points_2)),
 (309,ST_GEOMFROMTEXT(@star_all_points_2)),
 (310,ST_GEOMFROMTEXT(@star_line_horizontal_2)),
 (311,ST_GEOMFROMTEXT(@star_line_vertical_2)),
 (312,ST_GEOMFROMTEXT(@star_top_to_center_2)),
 (313,ST_GEOMFROMTEXT(@star_lines_near_horizontal_2)),
 (314,ST_GEOMFROMTEXT(@star_lines_near_vertical_2)),
 (315,ST_GEOMFROMTEXT(@star_collection_elems_2));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:176
INSERT INTO gis_geometrycollection VALUES
 (400,ST_GEOMFROMTEXT(@star_3)),
 (401,ST_GEOMFROMTEXT(@star_elem_vertical_3)),
 (402,ST_GEOMFROMTEXT(@star_elem_horizontal_3)),
 (403,ST_GEOMFROMTEXT(@star_of_elems_3)),
 (404,ST_GEOMFROMTEXT(@star_top_3)),
 (405,ST_GEOMFROMTEXT(@star_center_3)),
 (406,ST_GEOMFROMTEXT(@star_bottom_left_3)),
 (407,ST_GEOMFROMTEXT(@star_bottom_right_3)),
 (408,ST_GEOMFROMTEXT(@star_bottom_points_3)),
 (409,ST_GEOMFROMTEXT(@star_all_points_3)),
 (410,ST_GEOMFROMTEXT(@star_line_horizontal_3)),
 (411,ST_GEOMFROMTEXT(@star_line_vertical_3)),
 (412,ST_GEOMFROMTEXT(@star_top_to_center_3)),
 (413,ST_GEOMFROMTEXT(@star_lines_near_horizontal_3)),
 (414,ST_GEOMFROMTEXT(@star_lines_near_vertical_3)),
 (415,ST_GEOMFROMTEXT(@star_collection_elems_3));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:195
CREATE TABLE gis_geometrycollection_2 SELECT fid as fid2,g as g2 FROM gis_geometrycollection;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:200
SELECT count(ST_AsText(g) != 'NULL') FROM gis_geometrycollection;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:202
SELECT count(ST_AsText(g2) != 'NULL') FROM gis_geometrycollection_2;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:211
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_center),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:213
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:215
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POINT(-0 0.00)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:217
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POINT(1e154 0)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:219
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POINT(-1e154 0)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:221
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=105;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:226
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_bottom_left),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:228
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOINT(10 10)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:230
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(1e154 0)'),ST_GEOMFROMTEXT('MULTIPOINT(1e154 10)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:232
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOINT(-0 0.000,-0.000 0)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:234
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=106;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:239
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:241
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('LINESTRING(10 10,10 0)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:243
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('LINESTRING(10 10,10 0,0.0000 -0.0000)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:245
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:250
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:252
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((10 10,1 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:255
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((10 10,10 0),(0.0000 -0.0000))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:257
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(1e77 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,0 1e154),(0 1e154,1e154 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:259
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:264
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:266
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:268
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0, 0 0),(4 4,4 6,6 6,6 4,4 4))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:270
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:272
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:277
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:279
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(1 1)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:281
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(15 15)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:283
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(4 4)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0, 0 0),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:285
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0, 0 0)),'
                                                                              '((3 3,3 7,7 7,7 3, 3 3),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:288
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)),'
                                                                              '((3 3,3 7,7 7,7 3,3 3),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:291
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:296
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:298
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(5 5)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:300
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                                     'LINESTRING(1 1,2 2,3 3,4 4,5 5),'
                                                                     'POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:304
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                                     'POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)),'
                                                                     'POLYGON((3 3,3 7,7 7,7 3,3 3),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:308
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:313
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:315
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:317
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOINT(0 0,10 0)'),ST_GEOMFROMTEXT('POINT(5 0)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:319
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOINT(0 0,10 0)'),ST_GEOMFROMTEXT('POINT(5 5)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:321
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOINT(0 0,10 0)'),ST_GEOMFROMTEXT('POINT(10 5)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:323
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOINT(1e154 0)'),ST_GEOMFROMTEXT('POINT(1e154 0)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:325
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star_bottom_left)) FROM gis_geometrycollection WHERE fid=108;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:330
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:332
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:334
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,10 0)'),ST_GEOMFROMTEXT('MULTIPOINT(10 0.0001)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:336
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,10 0)'),ST_GEOMFROMTEXT('MULTIPOINT(2.5 0.0001)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:338
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,10 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 -1e154)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:340
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=108;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:345
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:347
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0)'),ST_GEOMFROMTEXT('LINESTRING(2 2,5 0,8 2)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:349
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,10 0)'),ST_GEOMFROMTEXT('LINESTRING(2 2,8 2)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:351
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOINT(1 1,1 4,4 4,4 0.00009)'),ST_GEOMFROMTEXT('LINESTRING(0 0,0 5,5 5,5 0,0 0)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:353
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:358
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:360
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:362
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((2 2,5 0),(1 1,10 10))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:364
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((2 2,2 10,10 10),(10 10,10 2,2 2))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:366
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOINT(4 4,6 6)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,0 10,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:368
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star_lines_near_horizontal)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:373
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:375
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:377
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOINT(4 4,11 11)'),ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:379
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOINT(0 -2,11 11)'),ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:381
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOINT(5.5 5.5)'),ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0, 0 0),(4 4,4 6,6 6,6 4,4 4))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:383
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOINT(4 4,6 6)'),ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0, 0 0),(4 4,4 6,6 6,6 4,4 4))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:385
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star_elem_horizontal)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:390
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:392
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 30,30 25)'),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:394
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 5)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 4,4 4,0 0)),((0 5,0 10,10 5,0 5)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:396
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOINT(4.5 4.5,5.5 5.5)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)),'
                                                                                               '((4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:399
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOINT(5 5,15 15.1)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0, 0 0),(4 4,4 6,6 6,6 4,4 4)),'
                                                                                           '((10 10,10 20,20 20,20 10,10 10),(14 14,14 16,16 16,16 14,14 14)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:402
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:407
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:409
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:411
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 30,30 25)'),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:413
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOINT(5 5,10 10)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(5 5)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:415
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOINT(5 5,20 20)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                                                'LINESTRING(1 1,2 2,3 3,4 4,5 5),'
                                                                                'POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:419
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOINT(5 5,20 20)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                                                'POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)),'
                                                                                'POLYGON((3 3,3 7,7 7,7 3,3 3),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:423
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:428
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:430
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_bottom_left));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:432
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('LINESTRING(0 0,10 0)'),ST_GEOMFROMTEXT('POINT(5 0)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:434
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('LINESTRING(0 0,10 0)'),ST_GEOMFROMTEXT('POINT(10 0.00000001)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:436
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('LINESTRING(0 0,10 0)'),ST_GEOMFROMTEXT('POINT(5 1000000)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:438
SELECT ST_DISTANCE(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=110 and fid2=105;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:443
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:445
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:447
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('LINESTRING(0 0,10 0,10 10,0 10)'),ST_GEOMFROMTEXT('MULTIPOINT(5 0,10 5,5 10)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:449
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('LINESTRING(0 0,10 0,10 10,0 10)'),ST_GEOMFROMTEXT('MULTIPOINT(10.2 0,10 10.4)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:451
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('LINESTRING(0 0,10 0,10 10,0 10)'),ST_GEOMFROMTEXT('MULTIPOINT(4 4,5 5,7 7)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:453
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)')) FROM gis_geometrycollection WHERE fid=111;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:458
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:460
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:462
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 10,10 0)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:465
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 10,10 19)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:467
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=111;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:472
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:474
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:476
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 10,5 5.5),(5 4.6,10 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:478
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 10,10 19),(10 0,10 10))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:480
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star_lines_near_horizontal)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:485
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:487
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT('POLYGON((11 15,19 15,19 10, 11 15))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:489
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('LINESTRING(4 4,6 6)'),ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:491
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('LINESTRING(4 4,6 6)'),ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0, 0 0),(4 4,4 6,6 6,6 4,4 4))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:493
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('LINESTRING(-11 -11,-11 11)'),ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:495
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('LINESTRING(4.5 4.5,5.5 5.4)'),ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0, 0 0),(4 4,4 6,6 6,6 4,4 4))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:500
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:502
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT('MULTIPOLYGON(((11 15,19 15,19 10,11 15)),((25 0,0 15,25 10,25 0)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:504
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('LINESTRING(0 0,20 20,30 30)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 4,4 4,0 0)),((0 5,0 10,10 5,0 5)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:507
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('LINESTRING(-1 5)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 4,4 4,0 0)),((0 5,0 10,10 5,0 5)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:509
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('LINESTRING(4.5 4.5,5.5 5.5)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)),'
                                                                                               '((4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:512
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('LINESTRING(5 5,15 15)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0, 0 0),(4 4,4 6,6 6,6 4,4 4)),'
                                                                                         '((10 10,10 20,20 20,20 10,10 10),(14 14,14 16,16 16,16 14,14 14)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:518
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems_3));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:520
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:522
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:524
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(0 5)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:526
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('LINESTRING(4.5 4.5,5.5 5.5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                                                      'LINESTRING(1 1,2 2,3 3,4 4),'
                                                                                      'POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:530
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('LINESTRING(5 5,15 15,25 24)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                                                      'POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)),'
                                                                                      'POLYGON((3 3,3 7,7 7,7 3,3 3),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:534
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star_collection_elems_3)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:539
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:541
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:543
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 0),(0 10,10 10))'),ST_GEOMFROMTEXT('POINT(5 0)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:545
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 0),(0 10,10 10))'),ST_GEOMFROMTEXT('POINT(5 5)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:547
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 0),(0 10,10 10))'),ST_GEOMFROMTEXT('POINT(5 1000000)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:549
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:554
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:556
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:558
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 0),(10 10,0 10))'),ST_GEOMFROMTEXT('MULTIPOINT(5 0,10 5,5 10)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:560
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 0),(10 10,0 10))'),ST_GEOMFROMTEXT('MULTIPOINT(10.41 0,10 10.4)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:562
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 0),(10 10,0 10))'),ST_GEOMFROMTEXT('MULTIPOINT(4 4,5 5,6.5 6.5)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:564
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:566
SELECT ST_DISTANCE(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=114 and fid2=108;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:571
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:573
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:575
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 0),(10 10,0 10))'),ST_GEOMFROMTEXT('LINESTRING(0 5,10 5)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:577
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 0),(10 10,0 10))'),ST_GEOMFROMTEXT('LINESTRING(0 10,10 19)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:579
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:584
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:586
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT('MULTILINESTRING((0 5,15 25,0 15))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:588
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 0),(0 10,10 10))'),ST_GEOMFROMTEXT('MULTILINESTRING((0 5,14.5 5,14 15,0 15))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:590
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 0),(0 10,10 10))'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,0 10,10 0,10 10))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:592
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT('MULTILINESTRING((0 5,15 25,0 15))')) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:599
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:601
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:603
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTILINESTRING((4 4,6 6))'),ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:605
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTILINESTRING((4 4,6 6))'),ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0, 0 0),(4 4,4 6,6 6,6 4,4 4))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:607
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTILINESTRING((-11 -11,-11 11))'),ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:609
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTILINESTRING((4.5 4.5,5.5 5.4))'),ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0, 0 0),(4 4,4 6,6 6,6 4,4 4))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:611
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTILINESTRING((14 14,14 16),(10 15,10 20,20 20))'),ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),'
                                                                                                                 '(14 14,14 16,16 16,16 14,14 14))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:614
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:619
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:621
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTILINESTRING((0 25,25 0,25 30))'),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:623
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,20 20,30 30))'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 4,4 4,0 0)),((0 5,0 10,10 5,0 5)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:626
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTILINESTRING((10 10,20 20),(30 30))'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 4,4 4,0 0)),((0 5,0 10,10 5,0 5)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:628
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTILINESTRING((4.5 4.5,5.5 5.5))'),
                   ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)),((4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:631
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTILINESTRING((4.5 4.5,5.5 5.5),(14.5 14.5,15.4 15.6))'),
                   ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0, 0 0),(4 4,4 6,6 6,6 4,4 4)),((10 10,10 20,20 20,20 10,10 10),(14 14,14 16,16 16,16 14,14 14)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:634
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:639
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:641
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:643
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTILINESTRING((0 25,25 0,25 30))'),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:645
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 10))'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(0 5)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:647
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTILINESTRING((4.5 4.5,5.5 5.5))'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                                                             'LINESTRING(1 1,2 2,3 3,4 4),'
                                                                                             'POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:651
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTILINESTRING((5 5,15 15,25 25))'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                                                             'POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)),'
                                                                                             'POLYGON((3 3,3 7,7 7,7 3,3 3),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:655
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:660
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:662
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:664
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('POINT(5 0)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:666
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('POINT(20 20)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:668
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0, 0 0),(4 4,4 6,6 6,6 4,4 4))'),ST_GEOMFROMTEXT('POINT(5 5)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:670
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0, 0 0),(4 4,4 6,6 6,6 4,4 4))'),ST_GEOMFROMTEXT('POINT(6 6)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:672
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(14 14,14 16,16 16,16 14,14 14))'),ST_GEOMFROMTEXT('POINT(15 15)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:674
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:679
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:681
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT('MULTIPOINT(0 0,30 25)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:683
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('MULTIPOINT(5 0,20 20)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:685
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('MULTIPOINT(20 20,-9 -9)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:687
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0, 0 0),(4 4,4 6,6 6,6 4,4 4))'),ST_GEOMFROMTEXT('MULTIPOINT(4.5 4.5,5.5 5.5)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:689
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0, 0 0),(4 4,4 6,6 6,6 4,4 4))'),ST_GEOMFROMTEXT('MULTIPOINT(4 4,6 6,8 8,15 15)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:691
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(14 14,14 16,16 16,16 14,14 14))'),ST_GEOMFROMTEXT('MULTIPOINT(15 15)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:693
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:698
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:700
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:702
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(5 0,20 20,100 100)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:705
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(110 110,-100 50)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:707
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0, 0 0),(4 4,4 6,6 6,6 4,4 4))'),ST_GEOMFROMTEXT('LINESTRING(4.3 4.3,5.5 5.5)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:709
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0, 0 0),(4 4,4 6,6 6,6 4,4 4))'),ST_GEOMFROMTEXT('LINESTRING(4 4,6 6,8 8,15 15)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:711
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(14 14,14 16,16 16,16 14,14 14))'),
                   ST_GEOMFROMTEXT('LINESTRING(11 11,14 14,15 15,16 16,20 20)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:714
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:716
SELECT ST_DISTANCE(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=100 and fid2=111;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:721
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:723
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:726
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('MULTILINESTRING((5 0,20 20),(100 100))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:729
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('MULTILINESTRING((110 110,-100 100),(-50 50))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:731
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0, 0 0),(4 4,4 6,6 6,6 4,4 4))'),ST_GEOMFROMTEXT('MULTILINESTRING((4.3 4.3,5.5 5.5))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:733
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0, 0 0),(4 4,4 6,6 6,6 4,4 4))'),
                   ST_GEOMFROMTEXT('MULTILINESTRING((0 0,2 2,4 4,6 6),(8 8,10 10,15 15))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:736
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(14 14,14 16,16 16,16 14,14 14))'),
                   ST_GEOMFROMTEXT('MULTILINESTRING((11 11,14 14),(15 15,16 16,20 20))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:739
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:744
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:746
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:748
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('POLYGON((5 0,20 20,100 100,5 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:750
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('POLYGON((110 110,-100 100,-50 50,110 110))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:752
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0, 0 0),(4 4,4 6,6 6,6 4,4 4))'),ST_GEOMFROMTEXT('POLYGON((4.3 4.3,4.5 4.8,5 5.5,4.3 4.3))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:754
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0, 0 0),(4 4,4 6,6 6,6 4,4 4))'),ST_GEOMFROMTEXT('POLYGON((4 4,6 6,8 8,10 15,4 4))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:756
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:761
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:763
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:765
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('MULTIPOLYGON(((110 110,-100 100,-50 50,110 110)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:767
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('MULTIPOLYGON(((5 0,20 20,100 100,5 0)),((0 0,-10 -10,10 100,0 0)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:769
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0, 0 0),(4 4,4 6,6 6,6 4,4 4))'),ST_GEOMFROMTEXT('MULTIPOLYGON(((4.3 4.3,4.7 5,5 5.6,4.3 4.3)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:771
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0, 0 0),(4 4,4 6,6 6,6 4,4 4))'),ST_GEOMFROMTEXT('MULTIPOLYGON(((4 4,6 6,8 8,10 15,4 4)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:773
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:778
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:780
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:782
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:784
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(10 15)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:786
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'),
                   ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((20 20,20 30,30 30,30 20,20 20),(0 0,0 10,10 10,10 0,0 0)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:789
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0, 0 0),(4 4,4 6,6 6,6 4,4 4))'),
                   ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3,4 4),POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:792
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(14 14,14 16,16 16,16 14,14 14))'),
                   ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)),'
                                                      'POLYGON((3 3,3 7,7 7,7 3,3 3),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:796
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:801
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:803
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('POINT(30 30)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:805
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 4,4 4,0 0)),((0 5,0 10,10 5,0 5)))'),ST_GEOMFROMTEXT('POINT(0 8)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:807
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 4,4 4,0 0)),((0 5,0 10,10 5,0 5)))'),ST_GEOMFROMTEXT('POINT(20 20)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:809
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)),((4 4,4 6,6 6,6 4,4 4)))'),
                   ST_GEOMFROMTEXT('POINT(5 5)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:812
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0, 0 0),(4 4,4 6,6 6,6 4,4 4)),((10 10,10 20,20 20,20 10,10 10),(14 14,14 16,16 16,16 14,14 14)))'),
                   ST_GEOMFROMTEXT('POINT(15 15)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:815
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0, 0 0),(4 4,4 6,6 6,6 4,4 4)),((10 10,10 20,20 20,20 10,10 10),(14 14,14 16,16 16,16 14,14 14)))'),
                   ST_GEOMFROMTEXT('POINT(16.1 16.1)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:818
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:823
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:825
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTIPOINT(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:827
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 4,4 4,0 0)),((0 5,0 10,10 5,0 5)))'),ST_GEOMFROMTEXT('MULTIPOINT(0 8,100 100)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:829
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 4,4 4,0 0)),((0 5,0 10,10 5,0 5)))'),ST_GEOMFROMTEXT('MULTIPOINT(50 50,-30 50)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:831
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)),((4 4,4 6,6 6,6 4,4 4)))'),
                   ST_GEOMFROMTEXT('MULTIPOINT(4.5 4.5,5.5 5.5)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:834
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0, 0 0),(4 4,4 6,6 6,6 4,4 4)),((10 10,10 20,20 20,20 10,10 10),(14 14,14 16,16 16,16 14,14 14)))'),
                   ST_GEOMFROMTEXT('MULTIPOINT(15.9 15.9)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:837
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0, 0 0),(4 4,4 6,6 6,6 4,4 4)),((10 10,10 20,20 20,20 10,10 10),(14 14,14 16,16 16,16 14,14 14)))'),
                   ST_GEOMFROMTEXT('MULTIPOINT(19 19,100 100)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:840
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:845
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:848
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('LINESTRING(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:850
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 4,4 4,0 0)),((0 5,0 10,10 5,0 5)))'),ST_GEOMFROMTEXT('LINESTRING(0 8,100 100)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:852
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 4,4 4,0 0)),((0 5,0 10,10 5,0 5)))'),ST_GEOMFROMTEXT('LINESTRING(50 50,-30 50)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:854
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)),((4 4,4 6,6 6,6 4,4 4)))'),
                   ST_GEOMFROMTEXT('LINESTRING(4.5 4.5,5.5 5.5)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:857
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0, 0 0),(4 4,4 6,6 6,6 4,4 4)),((10 10,10 20,20 20,20 10,10 10),(14 14,14 16,16 16,16 14,14 14)))'),
                   ST_GEOMFROMTEXT('LINESTRING(14.5 14.5,15.5 15.5)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:860
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0, 0 0),(4 4,4 6,6 6,6 4,4 4)),((10 10,10 20,20 20,20 10,10 10),(14 14,14 16,16 16,16 14,14 14)))'),
                   ST_GEOMFROMTEXT('LINESTRING(19 19,100 100)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:863
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:868
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:870
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTILINESTRING((0 30,30 30,0 35))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:872
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 4,4 4,0 0)),((0 5,0 10,10 5,0 5)))'),
                   ST_GEOMFROMTEXT('MULTILINESTRING((0 8,10 10,20 20),(50 50,75 75,100 100))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:875
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 4,4 4,0 0)),((0 5,0 10,10 5,0 5)))'),
                   ST_GEOMFROMTEXT('MULTILINESTRING((50 50,100 50),(-50 50,-40 50))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:878
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)),((4 4,4 6,6 6,6 4,4 4)))'),
                   ST_GEOMFROMTEXT('MULTILINESTRING((4.5 4.5,5.5 5.5))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:881
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0, 0 0),(4 4,4 6,6 6,6 4,4 4)),((10 10,10 20,20 20,20 10,10 10),(14 14,14 16,16 16,16 14,14 14)))'),
                   ST_GEOMFROMTEXT('MULTILINESTRING((14.5 14.5,15.5 15.5))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:884
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0, 0 0),(4 4,4 6,6 6,6 4,4 4)),((10 10,10 20,20 20,20 10,10 10),(14 14,14 16,16 16,16 14,14 14)))'),
                   ST_GEOMFROMTEXT('MULTILINESTRING((-10 -10,50 50,100 100))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:887
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:892
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:894
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:896
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('POLYGON((0 0,15 25,35 0,0 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:898
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 4,4 4,0 0)),((0 5,0 10,10 5,0 5)))'),ST_GEOMFROMTEXT('POLYGON((10 10,10 -10,-10 -10,-10 10,10 10))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:900
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 4,4 4,0 0)),((0 5,0 10,10 5,0 5)))'),ST_GEOMFROMTEXT('POLYGON((20 20,20 30,30 30,30 20,20 20))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:902
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)),((4 4,4 6,6 6,6 4,4 4)))'),
                   ST_GEOMFROMTEXT('POLYGON((4 4,4 6,6 6,6 4,4 4))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:905
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0, 0 0),(4 4,4 6,6 6,6 4,4 4)),((10 10,10 20,20 20,20 10,10 10),(14 14,14 16,16 16,16 14,14 14)))'),
                   ST_GEOMFROMTEXT('POLYGON((14.5 14.5,14.5 15.5,15.5 15.5,14.5 14.5))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:908
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:913
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:915
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,15 25,35 0,0 0),(5 0,15 25,25 0,15 5,5 0)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:917
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 4,4 4,0 0)),((0 5,0 10,10 5,0 5)))'),
                   ST_GEOMFROMTEXT('MULTIPOLYGON(((10 10,10 -10,-10 -10,-10 10,10 10)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:920
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 4,4 4,0 0)),((0 5,0 10,10 5,0 5)))'),
                   ST_GEOMFROMTEXT('MULTIPOLYGON(((20 20,20 30,30 30,30 20,20 20)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:923
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)),((4 4,4 6,6 6,6 4,4 4)))'),
                   ST_GEOMFROMTEXT('MULTIPOLYGON(((4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:926
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0, 0 0),(4 4,4 6,6 6,6 4,4 4)),((10 10,10 20,20 20,20 10,10 10),(14 14,14 16,16 16,16 14,14 14)))'),
                   ST_GEOMFROMTEXT('MULTIPOLYGON(((14.5 14.5,14.5 15.5,15.5 15.5,14.5 14.5)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:929
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:931
SELECT ST_DISTANCE(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:938
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:940
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_collection_elems_3));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:942
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:944
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 4,4 4,0 0)),((0 5,0 10,10 5,0 5)))'),
                   ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(50 55)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:947
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 4,4 4,0 0)),((0 5,0 10,10 5,0 5)))'),
                   ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((20 20,20 30,30 30,30 20,20 20),(0 0,0 10,10 10,10 0,0 0)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:950
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)),((4 4,4 6,6 6,6 4,4 4)))'),
                   ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3,4 4),POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:953
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0, 0 0),(4 4,4 6,6 6,6 4,4 4)),((10 10,10 20,20 20,20 10,10 10),(14 14,14 16,16 16,16 14,14 14)))'),
                   ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)),'
                                                      'POLYGON((3 3,3 7,7 7,7 3,3 3),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:957
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:959
SELECT ST_DISTANCE(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=215;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:964
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:966
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('POINT(30 30)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:968
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_collection_multilinestr),ST_GEOMFROMTEXT('POINT(30 30)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:970
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(50 50)))'),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:972
Select ST_DISTANCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0)))'),ST_GEOMFROMTEXT('POINT(100 100)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:974
Select ST_DISTANCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(),POLYGON((0 0,0 10,10 10,10 0,0 0)))'),ST_GEOMFROMTEXT('POINT(100 100)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:976
Select ST_DISTANCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0)),GEOMETRYCOLLECTION())'),ST_GEOMFROMTEXT('POINT(100 100)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:978
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((20 20,20 30,30 30,30 20,20 20),(0 0,0 10,10 10,10 0,0 0)))'),
                   ST_GEOMFROMTEXT('POINT(20 20)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:981
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3,4 4))),'
                                                      'POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)))'),
                   ST_GEOMFROMTEXT('POINT(5 5)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:985
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4))),'
                                                      'GEOMETRYCOLLECTION(MULTIPOLYGON(((3 3,3 7,7 7,7 3,3 3),(4 4,4 6,6 6,6 4,4 4)))))'),
                   ST_GEOMFROMTEXT('POINT(15 15)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:989
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:994
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:996
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTIPOINT(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:998
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_collection_multilinestr),ST_GEOMFROMTEXT('MULTIPOINT(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1000
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(50 50)))'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,100 100)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1002
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,10 10,20 20),GEOMETRYCOLLECTION())'),ST_GEOMFROMTEXT('MULTIPOINT(5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1004
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((20 20,20 30,30 30,30 20,20 20),(0 0,0 10,10 10,10 0,0 0)))'),
                   ST_GEOMFROMTEXT('MULTIPOINT(20 20,40 40,60 60)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1007
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3,4 4))),'
                                                      'POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)))'),
                   ST_GEOMFROMTEXT('MULTIPOINT(4.5 4.5,5.5 5.5)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1011
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4))),'
                                                      'GEOMETRYCOLLECTION(MULTIPOLYGON(((3 3,3 7,7 7,7 3,3 3),(4 4,4 6,6 6,6 4,4 4)))))'),
                   ST_GEOMFROMTEXT('MULTIPOINT(4 4,6 6,8 8)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1015
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1020
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1023
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('LINESTRING(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1025
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_collection_multilinestr),ST_GEOMFROMTEXT('LINESTRING(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1027
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(50 50)))'),ST_GEOMFROMTEXT('LINESTRING(0 0,100 100)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1029
Select ST_DISTANCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0)))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1031
Select ST_DISTANCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(),POLYGON((0 0,0 10,10 10,10 0,0 0)))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1033
Select ST_DISTANCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0)),GEOMETRYCOLLECTION())'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1035
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((20 20,20 30,30 30,30 20,20 20),(0 0,0 10,10 10,10 0,0 0)))'),
                   ST_GEOMFROMTEXT('LINESTRING(20 20,40 40,60 60)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1042
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3,4 4))),'
                                                      'POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)))'),
                   ST_GEOMFROMTEXT('LINESTRING(4.5 4.5,5.5 5.5)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1046
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4))),'
                                                      'GEOMETRYCOLLECTION(MULTIPOLYGON(((3 3,3 7,7 7,7 3,3 3),(4 4,4 6,6 6,6 4,4 4)))))'),
                   ST_GEOMFROMTEXT('LINESTRING(4 4,6 6,8 8)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1050
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1055
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1057
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTILINESTRING((0 30,30 30,0 35))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1059
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_collection_multilinestr),ST_GEOMFROMTEXT('MULTILINESTRING((0 30,30 30,0 35))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1061
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(50 50)))'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,100 100))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1064
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((20 20,20 30,30 30,30 20,20 20),(0 0,0 10,10 10,10 0,0 0)))'),
                   ST_GEOMFROMTEXT('MULTILINESTRING((20 20,40 40),(60 60))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1067
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3,4 4))),'
                                                      'POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)))'),
                   ST_GEOMFROMTEXT('MULTILINESTRING((4.5 4.5,5.5 5.5))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1071
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4))),'
                                                      'GEOMETRYCOLLECTION(MULTIPOLYGON(((3 3,3 7,7 7,7 3,3 3),(4 4,4 6,6 6,6 4,4 4)))))'),
                   ST_GEOMFROMTEXT('MULTILINESTRING((4 4,6 6),(8 8,10 10))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1075
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1080
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1082
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1084
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('POLYGON((0 0,15 25,35 0,0 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1086
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_collection_multilinestr),ST_GEOMFROMTEXT('POLYGON((0 0,15 25,35 0,0 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1088
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(50 50)))'),ST_GEOMFROMTEXT('POLYGON((0 0,30 40,90 100, 0 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1090
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((20 20,20 30,30 30,30 20,20 20),(0 0,0 10,10 10,10 0,0 0)))'),
                   ST_GEOMFROMTEXT('POLYGON((20 20,40 40,50 60,20 20))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1093
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3,4 4))),'
                                                      'POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)))'),
                   ST_GEOMFROMTEXT('POLYGON((4.2 4.2,5 5,5.7 5.8,4.2 4.2))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1097
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4))),'
                                                      'GEOMETRYCOLLECTION(MULTIPOLYGON(((3 3,3 7,7 7,7 3,3 3),(4 4,4 6,6 6,6 4,4 4)))))'),
                   ST_GEOMFROMTEXT('POLYGON((4 4,6 6,8 8,10 20,4 4))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1101
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1106
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1108
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,15 25,35 0,0 0),(5 0,15 25,25 0,15 5,5 0)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1110
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_collection_multilinestr),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,15 25,35 0,0 0),(5 0,15 25,25 0,15 5,5 0)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1112
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(50 50)))'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,30 40,90 100,0 0)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1114
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((20 20,20 30,30 30,30 20,20 20),(0 0,0 10,10 10,10 0,0 0)))'),
                   ST_GEOMFROMTEXT('MULTIPOLYGON(((20 20,40 40,50 60,20 20)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1117
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3,4 4))),'
                                                      'POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)))'),
                   ST_GEOMFROMTEXT('MULTIPOLYGON(((4.2 4.2,5 5,5.7 5.8,4.2 4.2)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1121
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4))),'
                                                      'GEOMETRYCOLLECTION(MULTIPOLYGON(((3 3,3 7,7 7,7 3,3 3),(4 4,4 6,6 6,6 4,4 4)))))'),
                   ST_GEOMFROMTEXT('MULTIPOLYGON(((4 4,6 6,8 8,10 20,4 4)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1125
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1127
SELECT ST_DISTANCE(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=115 and fid2=103;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1132
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1134
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_collection_elems_3));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1136
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_collection_multilinestr),ST_GEOMFROMTEXT(@star_collection_elems_3));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1138
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(50 50)))'),
                   ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0),LINESTRING(0 0,50 0,100 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1141
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((20 20,20 30,30 30,30 20,20 20),(0 0,0 10,10 10,10 0,0 0)))'),
                   ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1144
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3,4 4))),'
                                                      'POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)))'),
                   ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOINT(4.5 4.5,5.5 5.5))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1149
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4))),'
                                                      'GEOMETRYCOLLECTION(MULTIPOLYGON(((3 3,3 7,7 7,7 3,3 3),(4 4,4 6,6 6,6 4,4 4)))))'),
                   ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTILINESTRING((40 40,50 50),(5 5)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1155
SELECT ST_DISTANCE(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=115 and fid2=215;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1161
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_top,0),ST_GEOMFROMTEXT(@star_center,0));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1164
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_top,100),ST_GEOMFROMTEXT(@star_center,100));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1167
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_top,20000),ST_GEOMFROMTEXT(@star_center,20000));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1170
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_top,123456),ST_GEOMFROMTEXT(@star_center,123456));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1173
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_top,1048575),ST_GEOMFROMTEXT(@star_center,1048575));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1176
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_top,4294967295),ST_GEOMFROMTEXT(@star_center,4294967295));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1179
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_top,-1),ST_GEOMFROMTEXT(@star_center,-1));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1182
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_top,-1024),ST_GEOMFROMTEXT(@star_center,-1024));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1185
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_top,4294967295000),ST_GEOMFROMTEXT(@star_center,4294967295000));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1192
SELECT ST_DISTANCE();
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1195
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(10 10)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1197
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(10 10)'),NULL);
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1199
SELECT ST_DISTANCE(NULL,ST_GEOMFROMTEXT('POINT(10 10)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1202
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1205
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_top,1048576),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1207
SELECT ST_DISTANCE(NULL,ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1209
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_of_elems),NULL);
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1211
SELECT ST_DISTANCE(NULL,NULL);
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1213
SELECT ST_DISTANCE(g,NULL) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1215
SELECT ST_DISTANCE(fid,NULL) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1218
SELECT ST_DISTANCE(fid,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1221
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_of_elems),fid) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1224
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(a 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1227
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(! 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1230
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT('!' 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1233
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(12,34 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1236
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('LINESTRING(a 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1239
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('LINESTRING(0 0,! 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1242
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('LINESTRING('!' 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1245
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('LINESTRING(12,34 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1248
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POLYGON((a 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1251
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POLYGON((0 0,! 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1254
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POLYGON(('!' 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1257
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1260
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1263
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT('POLYGON((11 15,19 15,11 15))')) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1266
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT('MULTIPOLYGON(((11 15,19 15,11 15)),((25 0,0 15,25 0)))')) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1269
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(14 14,14 16,16 16,16 14,14 14))'),
                   ST_GEOMFROMTEXT('POLYGON((11 11,14 14,15 15,16 16,20 20,11 11))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1273
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(14 14,14 16,16 16,16 14,14 14))'),
                   ST_GEOMFROMTEXT('MULTIPOLYGON(((11 11,14 14,15 15,11 11)),((16 16,20 20,30 30,16 16)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1276
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1278
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(10 10)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1283
SELECT ST_DISTANCE(,);
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1286
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_of_elems),);
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1289
SELECT ST_DISTANCE(,ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1292
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(1 1)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1295
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(1 1)'), ST_GEOMFROMTEXT('POINT(0 0)'), 200, 300);
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1299
DROP TABLE gis_geometrycollection_2;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1306
SELECT ST_DISTANCE(
  ST_GEOMFROMTEXT('POINT(0 0)', 0),
  ST_GEOMFROMTEXT('POINT(0 0)', 0)
);
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1312
SELECT ST_DISTANCE(
  ST_GEOMFROMTEXT('POINT(0 0)', 2000),
  ST_GEOMFROMTEXT('POINT(0 0)', 2000)
);
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1318
SELECT ST_DISTANCE(
  ST_GEOMFROMTEXT('POINT(0 0)', 4326),
  ST_GEOMFROMTEXT('POINT(0 0)', 4326)
);
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1326
SELECT ST_DISTANCE(
  ST_GEOMFROMTEXT('POINT(0 0)', 13000000),
  ST_GEOMFROMTEXT('POINT(0 0)', 13000000)
);
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1337
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('POINT(0 0)'),
  ST_GEOMFROMTEXT('POINT(1 0)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1340
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('POINT(0 0)'),
  ST_GEOMFROMTEXT('LINESTRING(1 0, 1 1)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1343
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('POINT(0 0)'),
  ST_GEOMFROMTEXT('POLYGON((1 0, 2 0, 2 1, 1 1, 1 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1346
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('POINT(0 0)'),
  ST_GEOMFROMTEXT('MULTIPOINT((1 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1349
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('POINT(0 0)'),
  ST_GEOMFROMTEXT('MULTILINESTRING((1 0, 1 1))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1352
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('POINT(0 0)'),
  ST_GEOMFROMTEXT('MULTIPOLYGON(((1 0, 2 0, 2 1, 1 1, 1 0)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1355
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('POINT(0 0)'),
  ST_GEOMFROMTEXT(
    'GEOMETRYCOLLECTION(MULTIPOLYGON(((1 0, 2 0, 2 1, 1 1, 1 0))))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1360
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('LINESTRING(1 0, 1 1)'),
  ST_GEOMFROMTEXT('POINT(1 0)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1363
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('LINESTRING(1 0, 1 1)'),
  ST_GEOMFROMTEXT('LINESTRING(1 0, 1 1)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1366
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('LINESTRING(1 0, 1 1)'),
  ST_GEOMFROMTEXT('POLYGON((1 0, 2 0, 2 1, 1 1, 1 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1369
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('LINESTRING(1 0, 1 1)'),
  ST_GEOMFROMTEXT('MULTIPOINT((1 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1372
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('LINESTRING(1 0, 1 1)'),
  ST_GEOMFROMTEXT('MULTILINESTRING((1 0, 1 1))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1375
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('LINESTRING(1 0, 1 1)'),
  ST_GEOMFROMTEXT('MULTIPOLYGON(((1 0, 2 0, 2 1, 1 1, 1 0)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1378
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('LINESTRING(1 0, 1 1)'),
  ST_GEOMFROMTEXT(
    'GEOMETRYCOLLECTION(MULTIPOLYGON(((1 0, 2 0, 2 1, 1 1, 1 0))))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1383
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('POLYGON((1 0, 2 0, 2 1, 1 1, 1 0))'),
  ST_GEOMFROMTEXT('POINT(1 0)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1386
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('POLYGON((1 0, 2 0, 2 1, 1 1, 1 0))'),
  ST_GEOMFROMTEXT('LINESTRING(1 0, 1 1)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1389
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('POLYGON((1 0, 2 0, 2 1, 1 1, 1 0))'),
  ST_GEOMFROMTEXT('POLYGON((1 0, 2 0, 2 1, 1 1, 1 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1392
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('POLYGON((1 0, 2 0, 2 1, 1 1, 1 0))'),
  ST_GEOMFROMTEXT('MULTIPOINT((1 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1395
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('POLYGON((1 0, 2 0, 2 1, 1 1, 1 0))'),
  ST_GEOMFROMTEXT('MULTILINESTRING((1 0, 1 1))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1398
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('POLYGON((1 0, 2 0, 2 1, 1 1, 1 0))'),
  ST_GEOMFROMTEXT('MULTIPOLYGON(((1 0, 2 0, 2 1, 1 1, 1 0)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1401
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('POLYGON((1 0, 2 0, 2 1, 1 1, 1 0))'),
  ST_GEOMFROMTEXT(
    'GEOMETRYCOLLECTION(MULTIPOLYGON(((1 0, 2 0, 2 1, 1 1, 1 0))))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1406
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('MULTIPOINT((0 0))'),
  ST_GEOMFROMTEXT('POINT(1 0)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1409
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('MULTIPOINT((0 0))'),
  ST_GEOMFROMTEXT('LINESTRING(1 0, 1 1)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1412
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('MULTIPOINT((0 0))'),
  ST_GEOMFROMTEXT('POLYGON((1 0, 2 0, 2 1, 1 1, 1 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1415
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('MULTIPOINT((0 0))'),
  ST_GEOMFROMTEXT('MULTIPOINT((1 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1418
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('MULTIPOINT((0 0))'),
  ST_GEOMFROMTEXT('MULTILINESTRING((1 0, 1 1))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1421
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('MULTIPOINT((0 0))'),
  ST_GEOMFROMTEXT('MULTIPOLYGON(((1 0, 2 0, 2 1, 1 1, 1 0)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1424
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('MULTIPOINT((0 0))'),
  ST_GEOMFROMTEXT(
    'GEOMETRYCOLLECTION(MULTIPOLYGON(((1 0, 2 0, 2 1, 1 1, 1 0))))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1429
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('MULTILINESTRING((1 0, 1 1))'),
  ST_GEOMFROMTEXT('POINT(1 0)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1432
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('MULTILINESTRING((1 0, 1 1))'),
  ST_GEOMFROMTEXT('LINESTRING(1 0, 1 1)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1435
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('MULTILINESTRING((1 0, 1 1))'),
  ST_GEOMFROMTEXT('POLYGON((1 0, 2 0, 2 1, 1 1, 1 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1438
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('MULTILINESTRING((1 0, 1 1))'),
  ST_GEOMFROMTEXT('MULTIPOINT((1 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1441
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('MULTILINESTRING((1 0, 1 1))'),
  ST_GEOMFROMTEXT('MULTILINESTRING((1 0, 1 1))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1444
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('MULTILINESTRING((1 0, 1 1))'),
  ST_GEOMFROMTEXT('MULTIPOLYGON(((1 0, 2 0, 2 1, 1 1, 1 0)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1447
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('MULTILINESTRING((1 0, 1 1))'),
  ST_GEOMFROMTEXT(
    'GEOMETRYCOLLECTION(MULTIPOLYGON(((1 0, 2 0, 2 1, 1 1, 1 0))))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1452
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('MULTIPOLYGON(((1 0, 2 0, 2 1, 1 1, 1 0)))'),
  ST_GEOMFROMTEXT('POINT(1 0)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1455
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('MULTIPOLYGON(((1 0, 2 0, 2 1, 1 1, 1 0)))'),
  ST_GEOMFROMTEXT('LINESTRING(1 0, 1 1)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1458
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('MULTIPOLYGON(((1 0, 2 0, 2 1, 1 1, 1 0)))'),
  ST_GEOMFROMTEXT('POLYGON((1 0, 2 0, 2 1, 1 1, 1 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1461
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('MULTIPOLYGON(((1 0, 2 0, 2 1, 1 1, 1 0)))'),
  ST_GEOMFROMTEXT('MULTIPOINT((1 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1464
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('MULTIPOLYGON(((1 0, 2 0, 2 1, 1 1, 1 0)))'),
  ST_GEOMFROMTEXT('MULTILINESTRING((1 0, 1 1))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1467
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('MULTIPOLYGON(((1 0, 2 0, 2 1, 1 1, 1 0)))'),
  ST_GEOMFROMTEXT('MULTIPOLYGON(((1 0, 2 0, 2 1, 1 1, 1 0)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1470
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('MULTIPOLYGON(((1 0, 2 0, 2 1, 1 1, 1 0)))'),
  ST_GEOMFROMTEXT(
    'GEOMETRYCOLLECTION(MULTIPOLYGON(((1 0, 2 0, 2 1, 1 1, 1 0))))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1475
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(-1 -1, -2 -2))'),
  ST_GEOMFROMTEXT('POINT(1 0)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1478
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(-1 -1, -2 -2))'),
  ST_GEOMFROMTEXT('LINESTRING(1 0, 1 1)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1481
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(-1 -1, -2 -2))'),
  ST_GEOMFROMTEXT('POLYGON((1 0, 2 0, 2 1, 1 1, 1 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1484
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(-1 -1, -2 -2))'),
  ST_GEOMFROMTEXT('MULTIPOINT((1 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1487
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(-1 -1, -2 -2))'),
  ST_GEOMFROMTEXT('MULTILINESTRING((1 0, 1 1))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1490
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(-1 -1, -2 -2))'),
  ST_GEOMFROMTEXT('MULTIPOLYGON(((1 0, 2 0, 2 1, 1 1, 1 0)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1493
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(-1 -1, -2 -2))'),
  ST_GEOMFROMTEXT(
    'GEOMETRYCOLLECTION(MULTIPOLYGON(((1 0, 2 0, 2 1, 1 1, 1 0))))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1500
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('POINT(0 0)', 4326),
  ST_GEOMFROMTEXT('POINT(1 0)', 4326));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1504
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('POINT(0 0)', 4326),
  ST_GEOMFROMTEXT('LINESTRING(1 0, 1 1)', 4326));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1508
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('POINT(0 0)', 4326),
  ST_GEOMFROMTEXT('POLYGON((1 0, 2 0, 2 1, 1 1, 1 0))', 4326));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1511
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('POINT(0 0)', 4326),
  ST_GEOMFROMTEXT('MULTIPOINT((1 0))', 4326));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1515
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('POINT(0 0)', 4326),
  ST_GEOMFROMTEXT('MULTILINESTRING((1 0, 1 1))', 4326));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1519
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('POINT(0 0)', 4326),
  ST_GEOMFROMTEXT('MULTIPOLYGON(((1 0, 2 0, 2 1, 1 1, 1 0)))', 4326));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1523
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('POINT(0 0)', 4326),
  ST_GEOMFROMTEXT(
    'GEOMETRYCOLLECTION(MULTIPOLYGON(((1 0, 2 0, 2 1, 1 1, 1 0))))', 4326)
);
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1530
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('LINESTRING(1 0, 1 1)', 4326),
  ST_GEOMFROMTEXT('POINT(1 0)', 4326));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1534
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('LINESTRING(1 0, 1 1)', 4326),
  ST_GEOMFROMTEXT('LINESTRING(1 0, 1 1)', 4326));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1538
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('LINESTRING(1 0, 1 1)', 4326),
  ST_GEOMFROMTEXT('POLYGON((1 0, 2 0, 2 1, 1 1, 1 0))', 4326));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1542
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('LINESTRING(1 0, 1 1)', 4326),
  ST_GEOMFROMTEXT('MULTIPOINT((1 0))', 4326));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1546
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('LINESTRING(1 0, 1 1)', 4326),
  ST_GEOMFROMTEXT('MULTILINESTRING((1 0, 1 1))', 4326));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1550
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('LINESTRING(1 0, 1 1)', 4326),
  ST_GEOMFROMTEXT('MULTIPOLYGON(((1 0, 2 0, 2 1, 1 1, 1 0)))', 4326));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1554
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('LINESTRING(1 0, 1 1)', 4326),
  ST_GEOMFROMTEXT(
    'GEOMETRYCOLLECTION(MULTIPOLYGON(((1 0, 2 0, 2 1, 1 1, 1 0))))', 4326)
);
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1561
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('POLYGON((1 0, 2 0, 2 1, 1 1, 1 0))', 4326),
  ST_GEOMFROMTEXT('POINT(1 0)', 4326));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1565
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('POLYGON((1 0, 2 0, 2 1, 1 1, 1 0))', 4326),
  ST_GEOMFROMTEXT('LINESTRING(1 0, 1 1)', 4326));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1569
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('POLYGON((1 0, 2 0, 2 1, 1 1, 1 0))', 4326),
  ST_GEOMFROMTEXT('POLYGON((1 0, 2 0, 2 1, 1 1, 1 0))', 4326));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1573
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('POLYGON((1 0, 2 0, 2 1, 1 1, 1 0))', 4326),
  ST_GEOMFROMTEXT('MULTIPOINT((1 0))', 4326));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1577
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('POLYGON((1 0, 2 0, 2 1, 1 1, 1 0))', 4326),
  ST_GEOMFROMTEXT('MULTILINESTRING((1 0, 1 1))', 4326));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1581
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('POLYGON((1 0, 2 0, 2 1, 1 1, 1 0))', 4326),
  ST_GEOMFROMTEXT('MULTIPOLYGON(((1 0, 2 0, 2 1, 1 1, 1 0)))', 4326));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1585
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('POLYGON((1 0, 2 0, 2 1, 1 1, 1 0))', 4326),
  ST_GEOMFROMTEXT(
    'GEOMETRYCOLLECTION(MULTIPOLYGON(((1 0, 2 0, 2 1, 1 1, 1 0))))', 4326)
);
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1591
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('MULTIPOINT((0 0))', 4326),
  ST_GEOMFROMTEXT('POINT(1 0)', 4326));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1595
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('MULTIPOINT((0 0))', 4326),
  ST_GEOMFROMTEXT('LINESTRING(1 0, 1 1)', 4326));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1599
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('MULTIPOINT((0 0))', 4326),
  ST_GEOMFROMTEXT('POLYGON((1 0, 2 0, 2 1, 1 1, 1 0))', 4326));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1603
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('MULTIPOINT((0 0))', 4326),
  ST_GEOMFROMTEXT('MULTIPOINT((1 0))', 4326));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1607
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('MULTIPOINT((0 0))', 4326),
  ST_GEOMFROMTEXT('MULTILINESTRING((1 0, 1 1))', 4326));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1611
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('MULTIPOINT((0 0))', 4326),
  ST_GEOMFROMTEXT('MULTIPOLYGON(((1 0, 2 0, 2 1, 1 1, 1 0)))', 4326));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1615
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('MULTIPOINT((0 0))', 4326),
  ST_GEOMFROMTEXT(
    'GEOMETRYCOLLECTION(MULTIPOLYGON(((1 0, 2 0, 2 1, 1 1, 1 0))))', 4326)
);
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1622
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('MULTILINESTRING((1 0, 1 1))', 4326),
  ST_GEOMFROMTEXT('POINT(1 0)', 4326));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1626
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('MULTILINESTRING((1 0, 1 1))', 4326),
  ST_GEOMFROMTEXT('LINESTRING(1 0, 1 1)', 4326));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1630
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('MULTILINESTRING((1 0, 1 1))', 4326),
  ST_GEOMFROMTEXT('POLYGON((1 0, 2 0, 2 1, 1 1, 1 0))', 4326));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1634
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('MULTILINESTRING((1 0, 1 1))', 4326),
  ST_GEOMFROMTEXT('MULTIPOINT((1 0))', 4326));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1638
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('MULTILINESTRING((1 0, 1 1))', 4326),
  ST_GEOMFROMTEXT('MULTILINESTRING((1 0, 1 1))', 4326));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1642
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('MULTILINESTRING((1 0, 1 1))', 4326),
  ST_GEOMFROMTEXT('MULTIPOLYGON(((1 0, 2 0, 2 1, 1 1, 1 0)))', 4326));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1646
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('MULTILINESTRING((1 0, 1 1))', 4326),
  ST_GEOMFROMTEXT(
    'GEOMETRYCOLLECTION(MULTIPOLYGON(((1 0, 2 0, 2 1, 1 1, 1 0))))', 4326)
);
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1653
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('MULTIPOLYGON(((1 0, 2 0, 2 1, 1 1, 1 0)))', 4326),
  ST_GEOMFROMTEXT('POINT(1 0)', 4326));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1657
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('MULTIPOLYGON(((1 0, 2 0, 2 1, 1 1, 1 0)))', 4326),
  ST_GEOMFROMTEXT('LINESTRING(1 0, 1 1)', 4326));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1661
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('MULTIPOLYGON(((1 0, 2 0, 2 1, 1 1, 1 0)))', 4326),
  ST_GEOMFROMTEXT('POLYGON((1 0, 2 0, 2 1, 1 1, 1 0))', 4326));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1665
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('MULTIPOLYGON(((1 0, 2 0, 2 1, 1 1, 1 0)))', 4326),
  ST_GEOMFROMTEXT('MULTIPOINT((1 0))', 4326));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1669
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('MULTIPOLYGON(((1 0, 2 0, 2 1, 1 1, 1 0)))', 4326),
  ST_GEOMFROMTEXT('MULTILINESTRING((1 0, 1 1))', 4326));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1673
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('MULTIPOLYGON(((1 0, 2 0, 2 1, 1 1, 1 0)))', 4326),
  ST_GEOMFROMTEXT('MULTIPOLYGON(((1 0, 2 0, 2 1, 1 1, 1 0)))', 4326));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1677
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('MULTIPOLYGON(((1 0, 2 0, 2 1, 1 1, 1 0)))', 4326),
  ST_GEOMFROMTEXT(
    'GEOMETRYCOLLECTION(MULTIPOLYGON(((1 0, 2 0, 2 1, 1 1, 1 0))))', 4326)
);
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1684
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(-1 -1, -2 -2))',
                  4326),
  ST_GEOMFROMTEXT('POINT(1 0)', 4326));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1689
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(-1 -1, -2 -2))',
                   4326),
  ST_GEOMFROMTEXT('LINESTRING(1 0, 1 1)', 4326));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1694
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(-1 -1, -2 -2))',
                  4326),
  ST_GEOMFROMTEXT('POLYGON((1 0, 2 0, 2 1, 1 1, 1 0))', 4326));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1699
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(-1 -1, -2 -2))',
                   4326),
  ST_GEOMFROMTEXT('MULTIPOINT((1 0))', 4326));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1704
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(-1 -1, -2 -2))',
                  4326),
  ST_GEOMFROMTEXT('MULTILINESTRING((1 0, 1 1))', 4326));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1709
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(-1 -1, -2 -2))',
                  4326),
  ST_GEOMFROMTEXT('MULTIPOLYGON(((1 0, 2 0, 2 1, 1 1, 1 0)))', 4326));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1714
DO ST_DISTANCE(
  ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(-1 -1, -2 -2))',
                  4326),
  ST_GEOMFROMTEXT(
    'GEOMETRYCOLLECTION(MULTIPOLYGON(((1 0, 2 0, 2 1, 1 1, 1 0))))', 4326));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1721
SET @pt = ST_GEOMFROMTEXT('POINT(0 0)');
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1722
SET @ls = ST_GEOMFROMTEXT('LINESTRING(0 0, 10 0, 10 10, 0 10, 0 0)');
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1723
SET @py = ST_GEOMFROMTEXT(
  'POLYGON((0 0, 10 0, 10 10, 0 10, 0 0),(2 2, 8 2, 8 8, 2 8, 2 2))');
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1725
SET @mpt = ST_GEOMFROMTEXT('MULTIPOINT((0 0),(1 1))');
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1726
SET @mls = ST_GEOMFROMTEXT('MULTILINESTRING((0 0, 1 1),(2 2, 3 3))');
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1727
SET @mpy = ST_GEOMFROMTEXT(
  'MULTIPOLYGON(((0 0, 10 0, 10 10, 0 10, 0 0),(2 2, 8 2, 8 8, 2 8, 2 2)))');
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1729
SET @gc = ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(
  POINT(0 0),
  LINESTRING(0 0, 10 0, 10 10, 0 10, 0 0),
  POLYGON((0 0, 10 0, 10 10, 0 10, 0 0),(2 2, 8 2, 8 8, 2 8, 2 2)),
  MULTIPOINT((0 0),(1 1)),
  MULTILINESTRING((0 0, 1 1),(2 2, 3 3)),
  MULTIPOLYGON(((0 0, 10 0, 10 10, 0 10, 0 0),(2 2, 8 2, 8 8, 2 8, 2 2))),
  GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(0 0))),
  GEOMETRYCOLLECTION())'
);
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1739
DO ST_DISTANCE(ST_SRID(@pt, 0), ST_SRID(@gc, 0));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1741
DO ST_DISTANCE(ST_SRID(@pt, 4326), ST_SRID(@gc, 4326));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1746
DO ST_DISTANCE(POINT(0, 0), ST_GEOMFROMTEXT(
  'POLYGON((0 0, 10 0, 10 10, 0 10, 0 0))'
));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1751
DO ST_DISTANCE(POINT(0, 0), ST_GEOMFROMTEXT(
  'POLYGON((0 0, 0 10, 10 10, 10 0, 0 0))'
));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1756
DO ST_DISTANCE(POINT(0, 0), ST_GEOMFROMTEXT(
  'POLYGON((0 0, 10 0, 10 10, 0 10, 0 0),(2 2, 8 2, 8 8, 2 2))'
));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1761
DO ST_DISTANCE(POINT(0, 0), ST_GEOMFROMTEXT(
  'POLYGON((0 0, 10 0, 10 10, 0 10, 0 0),(2 2, 8 8, 8 2, 2 2))'
));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1767
DO ST_DISTANCE(POINT(0, 0), ST_GEOMFROMTEXT(
  'POLYGON((0 0, 0 0, 0 0, 0 0, 0 0))'
));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1773
DO ST_DISTANCE(POINT(0, 0), ST_GEOMFROMTEXT(
  'POLYGON((0 0, 10 0, 10 10, 0 10, 0 0),(2 2, 2 2, 2 2, 2 2, 2 2))'
));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1791
SELECT ROUND(ST_DISTANCE(ST_GEOMFROMTEXT('POINT(0 0)', 4326),
                   ST_GEOMFROMTEXT('POINT(90 0)', 4326)), 3) AS d;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1793
SELECT ROUND(ST_DISTANCE(ST_GEOMFROMTEXT('POINT(0 0)', 4326),
                   ST_GEOMFROMTEXT('MULTIPOINT((90 0))', 4326)), 3) AS d;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1795
SELECT ROUND(ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOINT((0 0))', 4326),
                   ST_GEOMFROMTEXT('POINT(90 0)', 4326)), 3) AS d;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1799
SELECT ROUND(ST_DISTANCE(ST_GEOMFROMTEXT('POINT(0 0)', 13001000),
                   ST_GEOMFROMTEXT('POINT(0 90)', 13001000)), 3) AS d;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1801
SELECT ROUND(ST_DISTANCE(ST_GEOMFROMTEXT('POINT(0 0)', 13001000),
                   ST_GEOMFROMTEXT('MULTIPOINT((0 90))', 13001000)), 3) AS d;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1803
SELECT ROUND(ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOINT((0 0))', 13001000),
                   ST_GEOMFROMTEXT('POINT(0 90)', 13001000)), 3) AS d;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1807
SELECT ROUND(ST_DISTANCE(ST_GEOMFROMTEXT('POINT(0 0)', 13001001),
                   ST_GEOMFROMTEXT('POINT(100 0)', 13001001)), 3) AS d;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1809
SELECT ROUND(ST_DISTANCE(ST_GEOMFROMTEXT('POINT(0 0)', 13001001),
                   ST_GEOMFROMTEXT('MULTIPOINT((100 0))', 13001001)), 3) AS d;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1811
SELECT ROUND(ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOINT((0 0))', 13001001),
                   ST_GEOMFROMTEXT('POINT(100 0)', 13001001)), 3) AS d;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1815
SELECT ROUND(ST_DISTANCE(ST_GEOMFROMTEXT('POINT(0 10)', 13001002),
                   ST_GEOMFROMTEXT('POINT(-100 10)', 13001002)), 3) AS d;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1817
SELECT ROUND(ST_DISTANCE(ST_GEOMFROMTEXT('POINT(0 10)', 13001002),
                   ST_GEOMFROMTEXT('MULTIPOINT((-100 10))', 13001002)), 3) AS d;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1819
SELECT ROUND(ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOINT((0 10))', 13001002),
                   ST_GEOMFROMTEXT('POINT(-100 10)', 13001002)), 3) AS d;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1825
SELECT ROUND(ST_DISTANCE(ST_GEOMFROMTEXT('POINT(0 0)', 4326),
                   ST_GEOMFROMTEXT('POINT(0 45)', 4326)), 3) AS d;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1827
SELECT ROUND(ST_DISTANCE(ST_GEOMFROMTEXT('POINT(0 0)', 4326),
                   ST_GEOMFROMTEXT('MULTIPOINT((0 45))', 4326)), 3) AS d;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1829
SELECT ROUND(ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOINT((0 0))', 4326),
                   ST_GEOMFROMTEXT('POINT(0 45)', 4326)), 3) AS d;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1833
SELECT ROUND(ST_DISTANCE(ST_GEOMFROMTEXT('POINT(0 0)', 13001000),
                   ST_GEOMFROMTEXT('POINT(45 0)', 13001000)), 3) AS d;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1835
SELECT ROUND(ST_DISTANCE(ST_GEOMFROMTEXT('POINT(0 0)', 13001000),
                   ST_GEOMFROMTEXT('MULTIPOINT((45 0))', 13001000)), 3) AS d;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1837
SELECT ROUND(ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOINT((0 0))', 13001000),
                   ST_GEOMFROMTEXT('POINT(45 0)', 13001000)), 3) AS d;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1841
SELECT ROUND(ST_DISTANCE(ST_GEOMFROMTEXT('POINT(0 0)', 13001001),
                   ST_GEOMFROMTEXT('POINT(0 50)', 13001001)), 3) AS d;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1843
SELECT ROUND(ST_DISTANCE(ST_GEOMFROMTEXT('POINT(0 0)', 13001001),
                   ST_GEOMFROMTEXT('MULTIPOINT((0 50))', 13001001)), 3) AS d;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1845
SELECT ROUND(ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOINT((0 0))', 13001001),
                   ST_GEOMFROMTEXT('POINT(0 50)', 13001001)), 3) AS d;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1849
SELECT ROUND(ST_DISTANCE(ST_GEOMFROMTEXT('POINT(0 10)', 13001002),
                   ST_GEOMFROMTEXT('POINT(0 -40)', 13001002)), 3) AS d;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1851
SELECT ROUND(ST_DISTANCE(ST_GEOMFROMTEXT('POINT(0 10)', 13001002),
                   ST_GEOMFROMTEXT('MULTIPOINT((0 -40))', 13001002)), 3) AS d;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1853
SELECT ROUND(ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOINT((0 10))', 13001002),
                   ST_GEOMFROMTEXT('POINT(0 -40)', 13001002)), 3) AS d;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1859
SELECT ROUND(ST_DISTANCE(
  ST_GEOMFROMTEXT('POINT(63.430492 10.395046)', 4326),
  ST_GEOMFROMTEXT('POINT(12.976679 77.593916)', 4326)
), 3) AS d;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1863
SELECT ROUND(ST_DISTANCE(
  ST_GEOMFROMTEXT('POINT(63.430492 10.395046)', 4326),
  ST_GEOMFROMTEXT('MULTIPOINT((12.976679 77.593916))', 4326)
), 3) AS d;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1867
SELECT ROUND(ST_DISTANCE(
  ST_GEOMFROMTEXT('MULTIPOINT((63.430492 10.395046))', 4326),
  ST_GEOMFROMTEXT('POINT(12.976679 77.593916)', 4326)
), 3) AS d;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1873
SELECT ROUND(ST_DISTANCE(
  ST_GEOMFROMTEXT('POINT(10.395046 63.430492)', 13001000),
  ST_GEOMFROMTEXT('POINT(77.593916 12.976679)', 13001000)
), 3) AS d;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1877
SELECT ROUND(ST_DISTANCE(
  ST_GEOMFROMTEXT('POINT(10.395046 63.430492)', 13001000),
  ST_GEOMFROMTEXT('MULTIPOINT((77.593916 12.976679))', 13001000)
), 3) AS d;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1881
SELECT ROUND(ST_DISTANCE(
  ST_GEOMFROMTEXT('MULTIPOINT((10.395046 63.430492))', 13001000),
  ST_GEOMFROMTEXT('POINT(77.593916 12.976679)', 13001000)
), 3) AS d;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1887
SELECT ROUND(ST_DISTANCE(
  ST_GEOMFROMTEXT('POINT(70.47832444444444 11.550051111111111)', 13001001),
  ST_GEOMFROMTEXT('POINT(14.418532222222222 86.21546222222221)', 13001001)
), 3) AS d;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1891
SELECT ROUND(ST_DISTANCE(
  ST_GEOMFROMTEXT('POINT(70.47832444444444 11.550051111111111)', 13001001),
  ST_GEOMFROMTEXT('MULTIPOINT((14.418532222222222 86.21546222222221))',
                  13001001)
), 3) AS d;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1896
SELECT ROUND(ST_DISTANCE(
  ST_GEOMFROMTEXT('MULTIPOINT((70.47832444444444 11.550051111111111))',
                   13001001),
  ST_GEOMFROMTEXT('POINT(14.418532222222222 86.21546222222221)', 13001001)
), 3) AS d;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1903
SELECT ROUND(ST_DISTANCE(
  ST_GEOMFROMTEXT('POINT(70.47832444444444 -1.550051111111111)', 13001002),
  ST_GEOMFROMTEXT('POINT(14.418532222222222 -76.21546222222221)', 13001002)
), 3) AS d;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1907
SELECT ROUND(ST_DISTANCE(
  ST_GEOMFROMTEXT('POINT(70.47832444444444 -1.550051111111111)', 13001002),
  ST_GEOMFROMTEXT('MULTIPOINT((14.418532222222222 -76.21546222222221))',
                  13001002)
), 3) AS d;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1912
SELECT ROUND(ST_DISTANCE(
  ST_GEOMFROMTEXT('MULTIPOINT((70.47832444444444 -1.550051111111111))',
                   13001002),
  ST_GEOMFROMTEXT('POINT(14.418532222222222 -76.21546222222221)', 13001002)
), 3) AS d;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1920
SELECT ROUND(ST_DISTANCE(
  ST_GEOMFROMTEXT('MULTIPOINT(0.2 0.2, 0.525 0.2)', 13001000),
  ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0, 1 0, 0 1, 0 0)),((0.05 0.05, 0.05 0.95, 0.95 0.05, 0.05 0.05)))', 13001000)
), 0) AS d;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1930
SET @pt_long_above = x'E6100000010100000023000000008066400000000000000000';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1942
SET @pt_long_below = x'E6100000010100000023000000008066C00000000000000000';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1957
SET @pt_long_above = x'2861C600010100000023000000008066400000000000000000';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1969
SET @pt_long_below = x'2861C600010100000023000000008066C00000000000000000';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1984
SET @pt_long_above = x'2961C600010100000023000000000069400000000000000000';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:1996
SET @pt_long_below = x'2961C600010100000023000000000069C00000000000000000';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2011
SET @pt_long_above = x'2A61C600010100000023000000000069400000000000000000';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2023
SET @pt_long_below = x'2A61C600010100000023000000000069C00000000000000000';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2038
SET @pt_long_above = x'2B61C60001010000001A2D4454FB2109400000000000000000';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2050
SET @pt_long_below = x'2B61C6000101000000182D4454FB2109C00000000000000000';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2067
SET @pt_lat_above = x'E6100000010100000000000000000000000700000000805640';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2079
SET @pt_lat_below = x'E61000000101000000000000000000000007000000008056C0';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2094
SET @pt_lat_above = x'2861C600010100000000000000000000000700000000805640';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2106
SET @pt_lat_below = x'2861C6000101000000000000000000000007000000008056C0';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2121
SET @pt_lat_above = x'2961C600010100000000000000000000004600000000005940';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2133
SET @pt_lat_below = x'2961C6000101000000000000000000000046000000000059C0';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2148
SET @pt_lat_above = x'2A61C600010100000000000000000000004600000000005940';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2160
SET @pt_lat_below = x'2A61C6000101000000000000000000000046000000000059C0';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2175
SET @pt_lat_above = x'2B61C60001010000000000000000000000192D4454FB21F93F';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2187
SET @pt_lat_below = x'2B61C60001010000000000000000000000192D4454FB21F9BF';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2201
SET @mpt_long_above = x'E6100000010400000002000000010100000000000000000000000000000000000000010100000000000000000069400000000000000000';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2209
SET @mpt_lat_above = x'E6100000010400000002000000010100000000000000000000000000000000000000010100000000000000000000000000000000005940';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2223
SELECT ROUND(ST_DISTANCE(
  ST_GEOMFROMTEXT('POINT(0 0)', 4053),
  ST_GEOMFROMTEXT('POINT(90 0)', 4053)), 3
) AS d;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2228
SELECT ROUND(ST_DISTANCE(
  ST_GEOMFROMTEXT('POINT(0 0)', 4053),
  ST_GEOMFROMTEXT('POINT(0 45)', 4053)), 3
) AS d;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2233
SELECT ROUND(ST_DISTANCE(
  ST_GEOMFROMTEXT('POINT(63.430492 10.395046)', 4053),
  ST_GEOMFROMTEXT('POINT(12.976679 77.593916)', 4053)), 3
) AS d;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2244
DO ST_DISTANCE(
  x'E610000001010000000000000000000000FFFFFFFFFFFFFFFF',
  x'E6100000010400000001000000010100000000000000000000000000000000000000'
);
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2251
DO ST_DISTANCE(
  x'000000000104000000010000000101000000FFFFFFFFFFFFFFFF0000000000000000',
  x'00000000010100000000000000000000000000000000000000'
);
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2258
DO ST_DISTANCE(POINT(1.7e+308, 1.7e308), POINT(-1.7e308, -1.7e308));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2261
SELECT UNIT_NAME, CONVERSION_FACTOR, UNIT_TYPE, DESCRIPTION FROM INFORMATION_SCHEMA.ST_UNITS_OF_MEASURE;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2264
SELECT ROUND(ST_DISTANCE( ST_GEOMFROMTEXT('POINT(63.430492 10.395046)', 4053), ST_GEOMFROMTEXT('POINT(12.976679 77.593916)', 4053),'metre'), 5) AS d;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2265
SELECT ST_DISTANCE( ST_GEOMFROMTEXT('POINT(63.430492 10.395046)', 2001), ST_GEOMFROMTEXT('POINT(12.976679 77.593916)', 2001),'metre') AS d;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2267
SELECT ST_DISTANCE( ST_GEOMFROMTEXT('POINT(63.430492 10.395046)', 4053), ST_GEOMFROMTEXT('POINT(12.976679 77.593916)', 4053),'meter') AS d;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2269
SELECT ST_DISTANCE( ST_GEOMFROMTEXT('POINT(63.430492 10.395046)'), ST_GEOMFROMTEXT('POINT(12.976679 77.593916)'),'metre') AS d;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2271
SET @A = 'POINT(0 0)';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2272
SET @B = 'POINT(0.1 0.1)';
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2273
SET @A_SRID0 = ST_GEOMFROMTEXT(@A);
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2274
SET @B_SRID0 = ST_GEOMFROMTEXT(@B);
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2275
SET @A_WGS84 = ST_GEOMFROMTEXT(@A,4326);
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2276
SET @B_WGS84 = ST_GEOMFROMTEXT(@B,4326);
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2277
SET @A_EPSG4053 = ST_GEOMFROMTEXT(@A,4053);
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2278
SET @B_EPSG4053 = ST_GEOMFROMTEXT(@B,4053);
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2279
SELECT ROUND(ST_DISTANCE(@A_WGS84,@B_WGS84), 5);
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2280
SELECT ROUND(ST_DISTANCE(@A_WGS84,@B_WGS84, "metre"), 5);
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2282
SELECT ST_DISTANCE(@A_WGS84,@B_WGS84, "meter");
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2283
SELECT ROUND(ST_DISTANCE(@A_EPSG4053, @B_EPSG4053), 5);
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2284
SELECT ROUND(ST_DISTANCE(@A_EPSG4053, @B_EPSG4053, "metre"), 5);
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2285
SELECT ROUND(ST_DISTANCE(@A_EPSG4053, @B_EPSG4053, "Clarke's link"), 5);
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2286
SELECT ST_DISTANCE(@A_EPSG4053, @B_EPSG4053, NULL);
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2287
SELECT ST_DISTANCE(@A_EPSG4053, NULL, "Clarke's link");
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2289
SELECT ST_DISTANCE(NULL, @B_EPSG4053, "Clarke's link");
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2290
SELECT ST_DISTANCE(@A_EPSG4053, NULL, NULL);
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2291
SELECT ST_DISTANCE(NULL, @B_EPSG4053, NULL);
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2292
SELECT ST_DISTANCE(NULL,NULL, "Clarke's link");
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2293
SELECT ST_DISTANCE(NULL, NULL, NULL);
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2294
SELECT ROUND(ST_DISTANCE(@A_WGS84, @B_WGS84, "British link (Sears 1922)"), 5);
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2295
SELECT ROUND(ST_DISTANCE(@A_EPSG4053, @B_EPSG4053, "Clarke's link") , 5);
