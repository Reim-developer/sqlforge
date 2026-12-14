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
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2298
SELECT ST_DISTANCE(@A_SRID0, @B_SRID0, "metre");
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2303
SELECT ST_DISTANCE( @EMPTY_COLLECTION_SRID0_A, @A_SRID0);
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2304
SELECT ST_DISTANCE( @A_SRID0, @EMPTY_COLLECTION_SRID0_A);
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2305
SELECT ST_DISTANCE( @EMPTY_COLLECTION_SRID4326_A, @A_WGS84);
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:2306
SELECT ST_DISTANCE( @A_WGS84, @EMPTY_COLLECTION_SRID4326_A);
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:79
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT(@star_center)));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:81
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT(@star_top)));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:85
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('POINT(2.34 -2.34)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:87
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('POINT(1e308 -1e308)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:89
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('POINT(-0.0000 0.000001)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:91
SELECT ST_ASTEXT(ST_ENVELOPE(g)) FROM gis_geometrycollection WHERE fid=105;
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:97
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT(@star_all_points)));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:99
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT(@star_bottom_points)));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:101
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 0,0 0,0 0)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:103
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 5,5 5,5 0,0 0)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:105
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('MULTIPOINT(1 -1,1e308 -1e308,0.0001 0.000)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:107
SELECT ST_ASTEXT(ST_ENVELOPE(g)) FROM gis_geometrycollection WHERE fid=108;
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:113
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT(@star_top_to_center)));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:115
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT(@star_line_horizontal)));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:117
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('LINESTRING(0 0,-0.00 0,0.0 0)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:119
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('LINESTRING(0 0,0 5,5 5,5 0,0 0)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:121
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('LINESTRING(1 -1,1e308 -1e308,0.0001 0.000)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:123
SELECT ST_ASTEXT(ST_ENVELOPE(g)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:129
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT(@star_lines_near_vertical)));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:131
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT(@star_lines_near_horizontal)));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:134
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,-0.00 0),(0.0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:136
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,0 5,5 5,5 0,0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:138
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('MULTILINESTRING((0 10,10 0),(10 0,0 0),(0 0,10 10))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:140
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('MULTILINESTRING((1 -1,1e308 -1e308,0.0001 0.000),(2 2,4 -9.002))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:142
SELECT ST_ASTEXT(ST_ENVELOPE(g)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:148
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT(@star)));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:150
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:152
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('POLYGON((0 0,0 5,5 5, 0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:154
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:156
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('POLYGON((10 10,10 0,0 20,0 10,10 10))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:158
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,-10 0,-10 -10,0 -10,0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:160
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:162
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(0 0,0 10,10 10,10 0,0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:164
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('POLYGON((4 4,4 6,6 6,6 4,4 4),(0 0,0 10,10 10,10 0,0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:166
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('POLYGON((4 4,4 6,6 6,6 4,4 4),(8 8,8 10,10 10,10 8,8 8))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:168
SELECT ST_ASTEXT(ST_ENVELOPE(g)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:176
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5, 0 0)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:178
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 10,10 0,0 0,0 10)),((0 0,10 10,10 0,0 0)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:180
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,0 0)),((10 10,10 15,15 15,10 10)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:182
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)),((4 4,4 6,6 6,6 4,4 4)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:184
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:186
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(0 0,0 10,10 10,10 0,0 0)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:188
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('MULTIPOLYGON(((4 4,4 6,6 6,6 4,4 4),(0 0,0 10,10 10,10 0,0 0)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:190
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('MULTIPOLYGON(((4 4,4 6,6 6,6 4,4 4),(8 8,8 10,10 10,10 8,8 8)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:192
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('MULTIPOLYGON(((10 10,10 0,5 10,10 10)),((0 10,0 20,5 10,0 10)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:194
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(0 0,0 10,10 10,10 0,0 0)),((0 0,0 10,10 10,10 0,0 0)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:196
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(0 0,0 10,10 10,10 0,0 0)),'
                                                          '((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,4 4)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:199
SELECT ST_ASTEXT(ST_ENVELOPE(g)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:205
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT(@star_collection_elems)));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:207
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT(@star_collection_multilinestr)));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:211
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:213
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION()))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:215
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(10 10),MULTIPOINT(0 0,10 10))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:217
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(10 10),MULTIPOINT(0 0,10 10)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:219
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3),'
                                                                'MULTILINESTRING((0 0,0 10,10 10,10 0,0 0),(10 10,10 15,15 15,10 10)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:226
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(10 10),'
                                                                'MULTIPOINT(0 0,10 10),'
                                                                'LINESTRING(1 1,2 2,3 3),'
                                                                'MULTILINESTRING((0 0,0 10,10 10,10 0,0 0),(10 10,10 15,15 15,10 10)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:231
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0, 0 0)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:233
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0, 0 0)))))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:235
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)),'
                                                                'MULTIPOLYGON(((0 0,0 10,10 10,10 0, 0 0)),((10 10,10 15,15 15,15 10,10 10))))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:238
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(10 10),'
                                                                                   'MULTIPOINT(0 0,10 10)),'
                                                                'GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3),'
                                                                                   'MULTILINESTRING((0 0,0 10,10 10,10 0,0 0),(10 10,10 15,15 15,10 10))))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:243
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(10 10),'
                                                                                   'MULTIPOINT(0 0,10 10)),'
                                                                'GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3),'
                                                                                   'MULTILINESTRING((0 0,0 10,10 10,10 0,0 0),(10 10,10 15,15 15,10 10))),'
                                                                'GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)),'
                                                                                   'MULTIPOLYGON(((0 0,0 10,10 10,10 0, 0 0)),'
                                                                                                '((10 10,10 15,15 15,15 10,10 10)))))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:251
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(10 10),'
                                                                                   'MULTIPOINT(0 0,10 10)),'
                                                                'GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3),'
                                                                                   'MULTILINESTRING((0 0,0 10,10 10,10 0,0 0),(10 10,10 15,15 15,10 10))),'
                                                                'GEOMETRYCOLLECTION(GEOMETRYCOLLECTION()))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:257
SELECT ST_ASTEXT(ST_ENVELOPE(g)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:264
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT(@star_center,-1024)));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:267
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT(@star_all_points,-1)));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:269
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT(@star_top_to_center,0)));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:271
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT(@star_lines_near_vertical,2000)));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:274
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT(@star,4326)));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:277
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT(@star_elem_vertical,4145)));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:280
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT(@star_of_elems,4294967296)));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:283
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT(@star_collection_elems,4294967295000)));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:290
SELECT ST_ASTEXT(ST_ENVELOPE());
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:292
SELECT ST_ASTEXT(ST_ENVELOPE(NULL));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:295
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('POINT()')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:298
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('LINESTRING()')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:301
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('POLYGON(())')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:304
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('MULTIPOINT()')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:307
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('MULTILINESTRING(())')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:310
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('MULTIPOLYGON((()))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:313
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('POINT(a 0)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:316
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('POINT(! 0)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:319
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('POINT('!' 0)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:322
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('POINT(12,34 0)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:325
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('LINESTRING(a 0,10 10)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:328
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('LINESTRING(0 0,! 10)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:331
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('LINESTRING('!' 0,10 10)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:334
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('LINESTRING(12,34 0,10 10)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:337
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('POLYGON((a 0,10 10,10 0,0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:340
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('POLYGON((0 0,! 10,10 0,0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:343
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('POLYGON(('!' 0,10 10,10 0,0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:346
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:357
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('POLYGON((0 0,0 5,10 10,0 0),(0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:360
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,5 5)),((10 10)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:366
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,5 5,10 10)),((10 10))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:369
SELECT ST_ASTEXT(ST_ENVELOPE(0x000000000200000000000000000000000000000000));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:372
SELECT ST_ASTEXT(ST_ENVELOPE(0x010100000001000000010100000000000000000000));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:375
SELECT ST_ASTEXT(ST_ENVELOPE(0x010100000002000000000000000000000000000000));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:378
SELECT ST_ASTEXT(ST_ENVELOPE(0x000000000600000001000000000200000002000000));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:381
SELECT ST_ASTEXT(ST_ENVELOPE(0x000000000200000001000000050000000000000000));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:384
SELECT ST_ASTEXT(ST_ENVELOPE(0x010300000002000000010300000002000000050000));
--#
-- source: suite/gis/t/spatial_analysis_functions_envelope.test:387
SELECT ST_ASTEXT(ST_ENVELOPE(0x010400000002000000010100000000000000000000));
--#
-- source: suite/gis/t/spatial_indexing.test:15
CREATE TABLE gis_point_with_spatial_index  (fid INTEGER NOT NULL PRIMARY KEY, g POINT 
NOT NULL SRID 0,spatial index (g) ) engine=myisam;
--#
-- source: suite/gis/t/spatial_indexing.test:25
select count(g) from gis_point_with_spatial_index where ST_AsText(g) like "%100 10%";
--#
-- source: suite/gis/t/spatial_indexing.test:26
select ST_AsText(g) from gis_point_with_spatial_index where ST_AsText(g) like "%100 10%";
--#
-- source: suite/gis/t/spatial_indexing.test:28
DROP TABLE gis_point_with_spatial_index;
--#
-- source: suite/gis/t/spatial_indexing.test:34
CREATE TABLE gis_line_with_spatial_index  (fid INTEGER NOT NULL PRIMARY KEY, g LINESTRING 
NOT NULL SRID 0, spatial index (g) ) engine=myisam;
--#
-- source: suite/gis/t/spatial_indexing.test:44
select count(g) from gis_line_with_spatial_index where ST_AsText(g) like "%100 10%";
--#
-- source: suite/gis/t/spatial_indexing.test:45
select ST_AsText(g) from gis_line_with_spatial_index where ST_AsText(g) like "%100 10%";
--#
-- source: suite/gis/t/spatial_indexing.test:47
DROP TABLE gis_line_with_spatial_index;
--#
-- source: suite/gis/t/spatial_indexing.test:53
CREATE TABLE gis_polygon_with_spatial_index  (fid INTEGER NOT NULL PRIMARY KEY, g POLYGON 
NOT NULL SRID 0, spatial index (g) ) engine=myisam;
--#
-- source: suite/gis/t/spatial_indexing.test:63
select count(g) from gis_polygon_with_spatial_index where ST_AsText(g) like "%10 10%";
--#
-- source: suite/gis/t/spatial_indexing.test:64
select ST_AsText(g) from gis_polygon_with_spatial_index where ST_AsText(g) like "%10 10%";
--#
-- source: suite/gis/t/spatial_indexing.test:66
DROP TABLE gis_polygon_with_spatial_index;
--#
-- source: suite/gis/t/spatial_indexing.test:72
CREATE TABLE gis_multipoint_with_spatial_index  (fid INTEGER NOT NULL PRIMARY KEY, g MULTIPOINT
NOT NULL SRID 0, spatial index (g) ) engine=myisam;
--#
-- source: suite/gis/t/spatial_indexing.test:82
select count(g) from gis_multipoint_with_spatial_index where ST_AsText(g) like "%10 10%";
--#
-- source: suite/gis/t/spatial_indexing.test:83
select ST_AsText(g) from gis_multipoint_with_spatial_index where ST_AsText(g) like "%10 10%";
--#
-- source: suite/gis/t/spatial_indexing.test:85
DROP TABLE gis_multipoint_with_spatial_index;
--#
-- source: suite/gis/t/spatial_indexing.test:91
CREATE TABLE gis_multiline_with_spatial_index  (fid INTEGER NOT NULL PRIMARY KEY, g MULTILINESTRING
NOT NULL SRID 0, spatial index (g) ) engine=myisam;
--#
-- source: suite/gis/t/spatial_indexing.test:101
select count(g) from gis_multiline_with_spatial_index where ST_AsText(g) like "%10 0%";
--#
-- source: suite/gis/t/spatial_indexing.test:102
select ST_AsText(g) from gis_multiline_with_spatial_index where ST_AsText(g) like "%10 0%";
--#
-- source: suite/gis/t/spatial_indexing.test:104
DROP TABLE gis_multiline_with_spatial_index;
--#
-- source: suite/gis/t/spatial_indexing.test:110
CREATE TABLE gis_multipolygon_with_spatial_index  (fid INTEGER NOT NULL PRIMARY KEY, g MULTIPOLYGON
NOT NULL SRID 0, spatial index (g) ) engine=myisam;
--#
-- source: suite/gis/t/spatial_indexing.test:120
select count(g) from gis_multipolygon_with_spatial_index where ST_AsText(g) like "%10 10%";
--#
-- source: suite/gis/t/spatial_indexing.test:121
select ST_AsText(g) from gis_multipolygon_with_spatial_index where ST_AsText(g) like "%10 10%";
--#
-- source: suite/gis/t/spatial_indexing.test:122
select count(g) from gis_multipolygon_with_spatial_index where ST_AsText(g) like "%84 0%";
--#
-- source: suite/gis/t/spatial_indexing.test:123
select ST_AsText(g) from gis_multipolygon_with_spatial_index where ST_AsText(g) like "%84 0%";
--#
-- source: suite/gis/t/spatial_indexing.test:125
DROP TABLE gis_multipolygon_with_spatial_index;
--#
-- source: suite/gis/t/spatial_indexing.test:131
CREATE TABLE gis_geometrycollection_with_spatial_index  (fid INTEGER NOT NULL PRIMARY KEY, g GEOMETRYCOLLECTION 
NOT NULL SRID 0, spatial index (g) ) engine=myisam;
--#
-- source: suite/gis/t/spatial_indexing.test:141
select count(g) from gis_geometrycollection_with_spatial_index where ST_AsText(g) like "%10 10%";
--#
-- source: suite/gis/t/spatial_indexing.test:142
select ST_AsText(g) from gis_geometrycollection_with_spatial_index where ST_AsText(g) like "%10 10%";
--#
-- source: suite/gis/t/spatial_indexing.test:144
DROP TABLE gis_geometrycollection_with_spatial_index;
--#
-- source: suite/gis/t/spatial_indexing.test:150
CREATE TABLE gis_geometry_with_spatial_index  (fid INTEGER NOT NULL PRIMARY KEY, g GEOMETRY 
NOT NULL SRID 0, spatial index (g) ) engine=myisam;
--#
-- source: suite/gis/t/spatial_indexing.test:160
select count(g) from gis_geometry_with_spatial_index where ST_AsText(g) like "%10 10%";
--#
-- source: suite/gis/t/spatial_indexing.test:161
select ST_AsText(g) from gis_geometry_with_spatial_index where ST_AsText(g) like "%10 10%";
--#
-- source: suite/gis/t/spatial_indexing.test:163
DROP TABLE gis_geometry_with_spatial_index;
--#
-- source: suite/gis/t/spatial_indexing.test:170
CREATE TABLE gis_point_and_int_with_spatial_index  (fid INTEGER NOT NULL PRIMARY KEY, g LINESTRING 
NOT NULL SRID 0,spatial index (g) ) engine=myisam;
--#
-- source: suite/gis/t/spatial_indexing.test:180
select count(g) from gis_point_and_int_with_spatial_index where ST_AsText(g) like "%100 10%";
--#
-- source: suite/gis/t/spatial_indexing.test:181
select ST_AsText(g) from gis_point_and_int_with_spatial_index where ST_AsText(g) like "%100 10%";
--#
-- source: suite/gis/t/spatial_indexing.test:183
DROP TABLE gis_point_and_int_with_spatial_index;
--#
-- source: suite/gis/t/spatial_indexing.test:188
CREATE TABLE gis_point_and_int_with_spatial_index  (fid INTEGER NOT NULL PRIMARY KEY, g POINT 
NOT NULL SRID 0, a int,  spatial index (g) ) engine=myisam;
--#
-- source: suite/gis/t/spatial_indexing.test:192
INSERT INTO gis_point_and_int_with_spatial_index VALUES
(101, ST_PointFromText('POINT(10 10)'),1),
(102, ST_PointFromWKB(ST_AsWKB(ST_PointFromText('POINT(10 20)'))),21),
(103, ST_PointFromWKB(ST_AsWKB(ST_PointFromText('POINT(100 20)'))),3),
(104, ST_GeomFromWKB(ST_AsWKB(ST_PointFromText('POINT(100 20)'))),3);
--#
-- source: suite/gis/t/spatial_indexing.test:199
SELECT COUNT(g) FROM gis_point_and_int_with_spatial_index  WHERE ST_AsText(g) LIKE "%point%";
--#
-- source: suite/gis/t/spatial_indexing.test:204
CREATE SPATIAL INDEX g ON gis_point_and_int_with_spatial_index (g);
--#
-- source: suite/gis/t/spatial_indexing.test:212
CREATE INDEX a ON gis_point_and_int_with_spatial_index (a) ;
--#
-- source: suite/gis/t/spatial_indexing.test:214
select count(g) from gis_point_and_int_with_spatial_index  where a like "%3%";
--#
-- source: suite/gis/t/spatial_indexing.test:215
select ST_AsText(g) from gis_point_and_int_with_spatial_index  where a like "%3%";
--#
-- source: suite/gis/t/spatial_indexing.test:222
CREATE TABLE gis_point_and_int_with_spatial_index  (fid INTEGER NOT NULL PRIMARY KEY, g POINT 
NOT NULL SRID 0, a int,  index (a) ) engine=myisam;
--#
-- source: suite/gis/t/spatial_indexing.test:226
INSERT INTO gis_point_and_int_with_spatial_index VALUES
(101, ST_PointFromText('POINT(10 10)'),1),
(102, ST_PointFromWKB(ST_AsWKB(ST_PointFromText('POINT(10 20)'))),21),
(103, ST_PointFromWKB(ST_AsWKB(ST_PointFromText('POINT(100 20)'))),3),
(104, ST_GeomFromWKB(ST_AsWKB(ST_PointFromText('POINT(101 20)'))),3);
--#
-- source: suite/gis/t/spatial_indexing.test:235
SELECT COUNT(a) FROM gis_point_and_int_with_spatial_index  WHERE a LIKE "%3%";
--#
-- source: suite/gis/t/spatial_indexing.test:245
SELECT COUNT(a) FROM gis_point_and_int_with_spatial_index  WHERE ST_AsText(g) LIKE "%point%";
--#
-- source: suite/gis/t/spatial_indexing.test:251
DROP TABLE gis_point_and_int_with_spatial_index ;
--#
-- source: suite/gis/t/spatial_indexing.test:256
CREATE TABLE gis_linestring_and_int_with_spatial_index  (fid INTEGER NOT NULL PRIMARY KEY, g LINESTRING 
NOT NULL SRID 0, a int,  spatial index (g) ) engine=myisam;
--#
-- source: suite/gis/t/spatial_indexing.test:260
INSERT INTO gis_linestring_and_int_with_spatial_index VALUES
(201,ST_LineFromText('LINESTRING(0 0,0 10,10 0)'),1),
(202,ST_LineFromText('LINESTRING(1 1,1 10,10 20)'),2),
(203,ST_LineFromText('LINESTRING(1 1,1 10,10 20)'),2);
--#
-- source: suite/gis/t/spatial_indexing.test:266
select count(g) from gis_linestring_and_int_with_spatial_index  where ST_AsText(g) like "%0%";
--#
-- source: suite/gis/t/spatial_indexing.test:267
select count(a) from gis_linestring_and_int_with_spatial_index  where ST_AsText(g) like "%0%";
--#
-- source: suite/gis/t/spatial_indexing.test:268
select count(a) from gis_linestring_and_int_with_spatial_index  where ST_AsText(g) like "%10 10%";
--#
-- source: suite/gis/t/spatial_indexing.test:273
CREATE INDEX a ON gis_linestring_and_int_with_spatial_index (a) ;
--#
-- source: suite/gis/t/spatial_indexing.test:276
SELECT COUNT(g) FROM gis_linestring_and_int_with_spatial_index  WHERE a LIKE "%2%";
--#
-- source: suite/gis/t/spatial_indexing.test:281
CREATE SPATIAL INDEX g ON gis_linestring_and_int_with_spatial_index (g) ;
--#
-- source: suite/gis/t/spatial_indexing.test:283
SELECT COUNT(g) FROM gis_linestring_and_int_with_spatial_index  WHERE ST_AsText(g) LIKE "%2%";
--#
-- source: suite/gis/t/spatial_indexing.test:285
DROP TABLE gis_linestring_and_int_with_spatial_index ;
--#
-- source: suite/gis/t/spatial_indexing.test:290
CREATE TABLE gis_multilinestring_and_int_with_spatial_index  (fid INTEGER PRIMARY KEY, g MULTILINESTRING 
NOT NULL SRID 0, a int,  spatial index (g) ) engine=myisam;
--#
-- source: suite/gis/t/spatial_indexing.test:294
INSERT INTO gis_multilinestring_and_int_with_spatial_index VALUES
(300,ST_MultiLineStringFromText('MULTILINESTRING((10 48,10 21,10 0),(16 0,16 23,16 48))'),1),
(301,ST_MultiLineStringFromText('MULTILINESTRING((130 48,180 21,10 90),(916 0,516 2373223,816 48))'),1),
(302,ST_MultiLineStringFromText('MULTILINESTRING((180 48,10 25891,160 0),(5416 0,19096 29093,19096 498))'),1);
--#
-- source: suite/gis/t/spatial_indexing.test:300
select count(g) from gis_multilinestring_and_int_with_spatial_index  where ST_AsText(g) like "%48%";
--#
-- source: suite/gis/t/spatial_indexing.test:301
select count(a) from gis_multilinestring_and_int_with_spatial_index  where ST_AsText(g) like "%48%";
--#
-- source: suite/gis/t/spatial_indexing.test:307
CREATE INDEX a ON gis_multilinestring_and_int_with_spatial_index (a) ;
--#
-- source: suite/gis/t/spatial_indexing.test:310
SELECT COUNT(g) FROM gis_multilinestring_and_int_with_spatial_index  WHERE a LIKE "%2%";
--#
-- source: suite/gis/t/spatial_indexing.test:315
CREATE SPATIAL INDEX g ON gis_multilinestring_and_int_with_spatial_index (g) ;
--#
-- source: suite/gis/t/spatial_indexing.test:317
SELECT COUNT(g) FROM gis_multilinestring_and_int_with_spatial_index  WHERE ST_AsText(g) LIKE "%48%";
--#
-- source: suite/gis/t/spatial_indexing.test:319
DROP TABLE gis_multilinestring_and_int_with_spatial_index ;
--#
-- source: suite/gis/t/spatial_indexing.test:324
CREATE TABLE gis_polygon_and_int_with_spatial_index  (fid INTEGER PRIMARY KEY, g POLYGON
NOT NULL SRID 0, a int,  spatial index (g) ) engine=myisam;
--#
-- source: suite/gis/t/spatial_indexing.test:328
INSERT INTO gis_polygon_and_int_with_spatial_index VALUES
(300,ST_PolygonFromText('POLYGON((183670 10,2470 10,20 249380,10 254760,183670 10))'),12),
(301,ST_PolygonFromText('POLYGON((10 10,20 10,20 20,10 20,10 10))'),2),
(302,ST_PolygonFromText('POLYGON((110 10,320 310,2550 8520,1059 2590,110 10))'),2),
(303,ST_PolygonFromText('POLYGON((180 160,55620 5610,240 206560,10 285960,180 160))'),2);
--#
-- source: suite/gis/t/spatial_indexing.test:335
select count(g) from gis_polygon_and_int_with_spatial_index  where ST_AsText(g) like "%10 10%";
--#
-- source: suite/gis/t/spatial_indexing.test:336
select count(a) from gis_polygon_and_int_with_spatial_index  where ST_AsText(g) like "%10 10%";
--#
-- source: suite/gis/t/spatial_indexing.test:342
CREATE INDEX a ON gis_polygon_and_int_with_spatial_index (a) ;
--#
-- source: suite/gis/t/spatial_indexing.test:345
SELECT COUNT(g) FROM gis_polygon_and_int_with_spatial_index  WHERE a LIKE "%2%";
--#
-- source: suite/gis/t/spatial_indexing.test:350
CREATE SPATIAL INDEX g ON gis_polygon_and_int_with_spatial_index (g) ;
--#
-- source: suite/gis/t/spatial_indexing.test:352
SELECT COUNT(g) FROM gis_polygon_and_int_with_spatial_index  WHERE ST_AsText(g) LIKE "%48%";
--#
-- source: suite/gis/t/spatial_indexing.test:354
DROP TABLE gis_polygon_and_int_with_spatial_index ;
--#
-- source: suite/gis/t/spatial_indexing.test:359
CREATE TABLE gis_multipolygon_and_int_with_spatial_index  (fid INTEGER PRIMARY KEY, g multiPOLYGON
NOT NULL SRID 0, a int,  spatial index (g) ) engine=myisam;
--#
-- source: suite/gis/t/spatial_indexing.test:363
INSERT INTO gis_multipolygon_and_int_with_spatial_index VALUES
(1,ST_MultiPolygonFromText('MULTIPOLYGON(((28 26,28 0,84 0,84 42,28 26),(52 18,66 23,73 9,48 6,52 18)),((59 18,67 18,67 13,59 13,59 18)))'),1),
(2,ST_MultiPolygonFromText('MULTIPOLYGON(((28 26,28 0,864 0,8984 42,28 26),(2 18,66 348345723,73 9,48 6,2 18)),((519 18,67 18,348345767 13,59 13,519 18)))'),1),
(5,ST_MultiPolygonFromText('MULTIPOLYGON(((254397348 26,28 0,84 0,84 42,254397348 26),(52 18,634834576 23,73 9,48 34834576,52 18)),((59 18,67 18,67 13,59 13,59 18)))'),1),
(9,ST_MultiPolygonFromText('MULTIPOLYGON(((28 26,28 0,84 0,834834574 42,28 26),(52 18,348345766 23,73 9,434834578 6,52 18)),((59 18,67 18,67 13,59 13,59 18)))'),1);
--#
-- source: suite/gis/t/spatial_indexing.test:370
select count(g) from gis_multipolygon_and_int_with_spatial_index  where ST_AsText(g) like "%59 18%";
--#
-- source: suite/gis/t/spatial_indexing.test:371
select count(a) from gis_multipolygon_and_int_with_spatial_index  where ST_AsText(g) like "%59 18%";
--#
-- source: suite/gis/t/spatial_indexing.test:377
CREATE INDEX a ON gis_multipolygon_and_int_with_spatial_index (a) ;
--#
-- source: suite/gis/t/spatial_indexing.test:380
SELECT COUNT(g) FROM gis_multipolygon_and_int_with_spatial_index  WHERE a LIKE "%1%";
--#
-- source: suite/gis/t/spatial_indexing.test:385
CREATE SPATIAL INDEX g ON gis_multipolygon_and_int_with_spatial_index (g) ;
--#
-- source: suite/gis/t/spatial_indexing.test:387
SELECT COUNT(g) FROM gis_multipolygon_and_int_with_spatial_index  WHERE ST_AsText(g) LIKE "%18%";
--#
-- source: suite/gis/t/spatial_indexing.test:392
DROP TABLE gis_multipolygon_and_int_with_spatial_index ;
--#
-- source: suite/gis/t/spatial_indexing.test:394
CREATE TABLE gis_multipolygon_and_int_with_spatial_index  (fid INTEGER NOT NULL, g MULTIPOLYGON PRIMARY KEY, a int) engine=myisam;
--#
-- source: suite/gis/t/spatial_indexing.test:397
CREATE TABLE gis_multipolygon_and_int_with_spatial_index  (fid INTEGER NOT NULL, g MULTIPOLYGON, a int,  unique index (g) ) engine=myisam;
--#
-- source: suite/gis/t/spatial_indexing.test:400
CREATE TABLE gis_multipolygon_and_int_with_spatial_index  (fid INTEGER NOT NULL, g MULTIPOLYGON, a int,  spatial index (g) ) engine=myisam;
--#
-- source: suite/gis/t/spatial_indexing.test:403
CREATE TABLE gis_multipolygon_and_int_with_spatial_index  (fid INTEGER NOT NULL, g MULTIPOLYGON, a int,  spatial index (fid) ) engine=myisam;
--#
-- source: suite/gis/t/spatial_indexing.test:405
CREATE TABLE gis_multipolygon_and_int_with_spatial_index  (fid INTEGER PRIMARY KEY, g MULTIPOLYGON
NOT NULL SRID 0, a int,  spatial index (g) ) engine=myisam;
--#
-- source: suite/gis/t/spatial_indexing.test:430
CREATE INDEX g ON gis_multipolygon_and_int_with_spatial_index (g) ;
--#
-- source: suite/gis/t/spatial_indexing.test:431
DROP INDEX g ON gis_multipolygon_and_int_with_spatial_index;
--#
-- source: suite/gis/t/spatial_indexing.test:434
CREATE SPATIAL INDEX a ON gis_multipolygon_and_int_with_spatial_index (a) ;
--#
-- source: suite/gis/t/spatial_indexing.test:448
CREATE TABLE t1 (g GEOMETRY SRID 0 PRIMARY KEY);
--#
-- source: suite/gis/t/spatial_indexing.test:450
CREATE TABLE t1 (g GEOMETRY SRID 0 NOT NULL PRIMARY KEY);
--#
-- source: suite/gis/t/spatial_indexing.test:451
CREATE TABLE t1 (g GEOMETRY SRID 0);
--#
-- source: suite/gis/t/spatial_indexing.test:458
CREATE TABLE t1 (g GEOMETRY SRID 0 UNIQUE);
--#
-- source: suite/gis/t/spatial_indexing.test:460
CREATE TABLE t1 (g GEOMETRY SRID 0 NOT NULL UNIQUE);
--#
-- source: suite/gis/t/spatial_indexing.test:463
CREATE UNIQUE INDEX g_idx ON t1(g);
--#
-- source: suite/gis/t/spatial_indexing.test:467
CREATE TABLE t1 (g GEOMETRY SRID 0 NOT NULL);
--#
-- source: suite/gis/t/spatial_indexing.test:476
CREATE TABLE t1 (g GEOMETRY SRID 0, INDEX (g(10)));
--#
-- source: suite/gis/t/spatial_indexing.test:478
CREATE TABLE t1 (g GEOMETRY SRID 0 NOT NULL, INDEX (g(10)));
--#
-- source: suite/gis/t/spatial_indexing.test:481
CREATE INDEX g_idx ON t1(g(10));
--#
-- source: suite/gis/t/spatial_indexing.test:494
CREATE TABLE t1 (
  g1 GEOMETRY SRID 0 NOT NULL,
  g2 GEOMETRY SRID 0 NOT NULL,
  INDEX (g1, g2)
);
--#
-- source: suite/gis/t/spatial_indexing.test:500
CREATE TABLE t1 (
  g1 GEOMETRY SRID 0,
  g2 GEOMETRY SRID 0,
  INDEX (g1, g2)
);
--#
-- source: suite/gis/t/spatial_indexing.test:506
CREATE TABLE t1 (g GEOMETRY SRID 0, a INT, INDEX (g, a));
--#
-- source: suite/gis/t/spatial_indexing.test:508
CREATE TABLE t1 (g GEOMETRY SRID 0 NOT NULL, a INT, INDEX (g, a));
--#
-- source: suite/gis/t/spatial_indexing.test:509
CREATE TABLE t1 (g1 GEOMETRY SRID 0, g2 GEOMETRY SRID 0, a INT);
--#
-- source: suite/gis/t/spatial_indexing.test:511
CREATE INDEX g_idx ON t1(g1, g2);
--#
-- source: suite/gis/t/spatial_indexing.test:513
CREATE INDEX g_idx ON t1(g1, a);
--#
-- source: suite/gis/t/spatial_indexing.test:519
CREATE TABLE t1 (
  g1 GEOMETRY SRID 0 NOT NULL,
  g2 GEOMETRY SRID 0 NOT NULL,
  a INT
);
--#
-- source: suite/gis/t/spatial_indexing.test:536
CREATE TABLE t1 (g GEOMETRY SRID 0, INDEX (g) USING BTREE);
--#
-- source: suite/gis/t/spatial_indexing.test:538
CREATE TABLE t1 (g GEOMETRY SRID 0 NOT NULL, INDEX (g) USING BTREE);
--#
-- source: suite/gis/t/spatial_indexing.test:541
CREATE INDEX g_idx ON t1(g) USING BTREE;
--#
-- source: suite/gis/t/spatial_indexing.test:554
CREATE TABLE t1 (g GEOMETRY SRID 0, INDEX (g) USING HASH);
--#
-- source: suite/gis/t/spatial_indexing.test:556
CREATE TABLE t1 (g GEOMETRY SRID 0 NOT NULL, INDEX (g) USING HASH);
--#
-- source: suite/gis/t/spatial_indexing.test:559
CREATE INDEX g_idx ON t1(g) USING HASH;
--#
-- source: suite/gis/t/spatial_indexing.test:573
CREATE TABLE t1 (g GEOMETRY SRID 0, INDEX (g ASC));
--#
-- source: suite/gis/t/spatial_indexing.test:575
CREATE TABLE t1 (g GEOMETRY SRID 0 NOT NULL, INDEX (g ASC));
--#
-- source: suite/gis/t/spatial_indexing.test:578
CREATE INDEX g_idx ON t1(g ASC);
--#
-- source: suite/gis/t/spatial_indexing.test:597
ALTER TABLE t1 ADD SPATIAL INDEX (g ASC);
--#
-- source: suite/gis/t/spatial_indexing.test:609
CREATE TABLE t1 (g GEOMETRY SRID 0, INDEX (g DESC));
--#
-- source: suite/gis/t/spatial_indexing.test:611
CREATE TABLE t1 (g GEOMETRY SRID 0 NOT NULL, INDEX (g DESC));
--#
-- source: suite/gis/t/spatial_indexing.test:614
CREATE INDEX g_idx ON t1(g DESC);
--#
-- source: suite/gis/t/spatial_indexing.test:633
ALTER TABLE t1 ADD SPATIAL INDEX (g DESC);
--#
-- source: suite/gis/t/spatial_indexing.test:644
CREATE TABLE t1 (g GEOMETRY SRID 0, FULLTEXT INDEX (g));
--#
-- source: suite/gis/t/spatial_indexing.test:646
CREATE TABLE t1 (g GEOMETRY SRID 0 NOT NULL, FULLTEXT INDEX (g));
--#
-- source: suite/gis/t/spatial_indexing.test:649
CREATE FULLTEXT INDEX g_idx ON t1(g);
--#
-- source: suite/gis/t/spatial_indexing.test:662
CREATE TABLE t1 (g GEOMETRY SRID 0, INDEX (g));
--#
-- source: suite/gis/t/spatial_indexing.test:665
CREATE INDEX g_idx ON t1(g);
--#
-- source: suite/gis/t/spatial_indexing.test:670
CREATE TABLE t1 (g GEOMETRY SRID 0, SPATIAL INDEX (g));
--#
-- source: suite/gis/t/spatial_indexing.test:673
CREATE SPATIAL INDEX g_idx ON t1(g);
--#
-- source: suite/gis/t/spatial_indexing.test:679
CREATE TABLE t1 (g GEOMETRY SRID 0 NOT NULL, INDEX (g));
--#
-- source: suite/gis/t/spatial_indexing.test:689
DROP INDEX g ON t1;
--#
-- source: suite/gis/t/spatial_indexing.test:693
CREATE TABLE t1 (g GEOMETRY SRID 0 NOT NULL, SPATIAL INDEX (g));
--#
-- source: suite/gis/t/spatial_indexing.test:709
CREATE TABLE t1 (x INTEGER,
                 y INTEGER,
                 g POINT AS (POINT(x, y)) VIRTUAL SRID 0 NOT NULL);
--#
-- source: suite/gis/t/spatial_indexing.test:717
CREATE INDEX g_idx ON t1(g(25));
--#
-- source: suite/gis/t/spatial_indexing.test:724
CREATE TABLE t1 (x INTEGER,
                 y INTEGER,
                 g POINT AS (POINT(x, y)) STORED SRID 0 NOT NULL);
--#
-- source: suite/gis/t/spatial_indexing.test:730
DROP INDEX g_idx ON t1;
--#
-- source: suite/gis/t/spatial_indexing.test:743
CREATE TABLE t1 (g GEOMETRY SRID 0 NOT NULL, INDEX (g) USING RTREE);
--#
-- source: suite/gis/t/spatial_indexing.test:746
CREATE INDEX g_idx ON t1(g) USING RTREE;
--#
-- source: suite/gis/t/spatial_indexing.test:753
CREATE TABLE t1 (a INT NOT NULL, INDEX (a) USING RTREE);
--#
-- source: suite/gis/t/spatial_indexing.test:754
CREATE TABLE t1 (a INT NOT NULL);
--#
-- source: suite/gis/t/spatial_indexing.test:756
CREATE INDEX a_idx ON t1(a) USING RTREE;
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:102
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
 (114,ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:122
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
 (214,ST_GEOMFROMTEXT(@star_lines_near_vertical_1));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:142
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
 (314,ST_GEOMFROMTEXT(@star_lines_near_vertical_2));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:162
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
 (414,ST_GEOMFROMTEXT(@star_lines_near_vertical_3));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:187
SELECT count(ST_ASTEXT(g2) != 'NULL') FROM gis_geometrycollection_2;
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:193
SELECT ST_ASTEXT(ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:195
SELECT ST_ASTEXT(ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:197
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:199
SELECT ST_ASTEXT(ST_UNION(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT(@star)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:201
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star),ST_UNION(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT(@star)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:203
SELECT ST_EQUALS(g,ST_UNION(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT(@star)))
       FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:206
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(@star),ST_UNION(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT(@star)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:208
SELECT ST_DISJOINT(g,ST_UNION(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT(@star)))
       FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:211
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:213
SELECT ST_ASTEXT(ST_UNION(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT(@star)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:215
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star),ST_UNION(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT(@star)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:217
SELECT ST_EQUALS(g,ST_UNION(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT(@star)))
       FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:220
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star),ST_UNION(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT(@star)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:222
SELECT ST_INTERSECTS(g,ST_UNION(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT(@star)))
       FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:225
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:227
SELECT ST_ASTEXT(ST_UNION(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT(@star)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:229
SELECT ST_EQUALS(ST_GEOMFROMTEXT(@star),ST_UNION(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT(@star)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:231
SELECT ST_EQUALS(g,ST_UNION(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT(@star)))
       FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:234
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star),ST_UNION(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT(@star)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:236
SELECT ST_CONTAINS(g,ST_UNION(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT(@star)))
       FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:243
SELECT ST_ASTEXT(ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:245
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:247
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_UNION(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT(@star_2)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:249
SELECT ST_WITHIN(ST_SYMDIFFERENCE(ST_UNION(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT(@star_2)),
       ST_GEOMFROMTEXT(@star_1));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:252
SELECT ST_OVERLAPS(ST_SYMDIFFERENCE(ST_UNION(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT(@star_2)),
       ST_GEOMFROMTEXT(@star_1));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:255
SELECT ST_CROSSES(ST_SYMDIFFERENCE(ST_UNION(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT(@star_2)),
       ST_GEOMFROMTEXT(@star_1));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:258
SELECT ST_CROSSES(ST_SYMDIFFERENCE(ST_UNION(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT(@star_2)),
       ST_GEOMFROMTEXT(@star_top_to_center_1));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:261
SELECT ST_CROSSES(ST_SYMDIFFERENCE(ST_UNION(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT(@star_2)),
       ST_GEOMFROMTEXT(@star_top_to_center_2));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:264
SELECT ST_TOUCHES(ST_SYMDIFFERENCE(ST_UNION(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT(@star_2)),
       ST_GEOMFROMTEXT(@star_top_1));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:269
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_UNION(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT(@star_2)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:271
SELECT ST_WITHIN(ST_DIFFERENCE(ST_UNION(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT(@star_2)),
       ST_GEOMFROMTEXT(@star_1));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:274
SELECT ST_OVERLAPS(ST_DIFFERENCE(ST_UNION(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT(@star_2)),
       ST_GEOMFROMTEXT(@star_1));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:277
SELECT ST_CROSSES(ST_DIFFERENCE(ST_UNION(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT(@star_2)),
       ST_GEOMFROMTEXT(@star_1));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:280
SELECT ST_CROSSES(ST_DIFFERENCE(ST_UNION(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT(@star_2)),
       ST_GEOMFROMTEXT(@star_top_to_center_1));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:283
SELECT ST_CROSSES(ST_DIFFERENCE(ST_UNION(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT(@star_2)),
       ST_GEOMFROMTEXT(@star_top_to_center_2));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:286
SELECT ST_TOUCHES(ST_DIFFERENCE(ST_UNION(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT(@star_2)),
       ST_GEOMFROMTEXT(@star_top_1));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:298
SELECT ST_CONTAINS(ST_UNION(ST_UNION(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_GEOMFROMTEXT(@star_2)),ST_UNION(ST_GEOMFROMTEXT(@star_1),ST_GEOMFROMTEXT(@star_2)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:301
SELECT ST_EQUALS(ST_UNION(ST_UNION(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_GEOMFROMTEXT(@star_2)),ST_UNION(ST_GEOMFROMTEXT(@star_1),ST_GEOMFROMTEXT(@star_2)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:304
SELECT ST_DISJOINT(ST_UNION(ST_UNION(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_GEOMFROMTEXT(@star_2)),ST_UNION(ST_GEOMFROMTEXT(@star_1),ST_GEOMFROMTEXT(@star_2)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:307
SELECT ST_INTERSECTS(ST_UNION(ST_UNION(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_GEOMFROMTEXT(@star_2)),ST_UNION(ST_GEOMFROMTEXT(@star_1),ST_GEOMFROMTEXT(@star_2)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:310
SELECT ST_CROSSES(ST_UNION(ST_UNION(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_GEOMFROMTEXT(@star_2)),ST_UNION(ST_GEOMFROMTEXT(@star_1),ST_GEOMFROMTEXT(@star_2)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:313
SELECT ST_TOUCHES(ST_UNION(ST_UNION(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_GEOMFROMTEXT(@star_2)),ST_UNION(ST_GEOMFROMTEXT(@star_1),ST_GEOMFROMTEXT(@star_2)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:316
SELECT ST_WITHIN(ST_UNION(ST_UNION(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_GEOMFROMTEXT(@star_2)),ST_UNION(ST_GEOMFROMTEXT(@star_1),ST_GEOMFROMTEXT(@star_2)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:319
SELECT ST_OVERLAPS(ST_UNION(ST_UNION(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_GEOMFROMTEXT(@star_2)),ST_UNION(ST_GEOMFROMTEXT(@star_1),ST_GEOMFROMTEXT(@star_2)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:325
SELECT ST_CONTAINS(ST_DIFFERENCE(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_GEOMFROMTEXT(@star_2)),ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_1),ST_GEOMFROMTEXT(@star_2)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:328
SELECT ST_EQUALS(ST_DIFFERENCE(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_GEOMFROMTEXT(@star_2)),ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_1),ST_GEOMFROMTEXT(@star_2)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:331
SELECT ST_DISJOINT(ST_DIFFERENCE(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_GEOMFROMTEXT(@star_2)),ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_1),ST_GEOMFROMTEXT(@star_2)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:334
SELECT ST_INTERSECTS(ST_DIFFERENCE(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_GEOMFROMTEXT(@star_2)),ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_1),ST_GEOMFROMTEXT(@star_2)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:337
SELECT ST_CROSSES(ST_DIFFERENCE(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_GEOMFROMTEXT(@star_2)),ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_1),ST_GEOMFROMTEXT(@star_2)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:340
SELECT ST_TOUCHES(ST_DIFFERENCE(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_GEOMFROMTEXT(@star_2)),ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_1),ST_GEOMFROMTEXT(@star_2)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:349
SELECT ST_WITHIN(ST_DIFFERENCE(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_GEOMFROMTEXT(@star_2)),ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_1),ST_GEOMFROMTEXT(@star_2)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:352
SELECT ST_OVERLAPS(ST_DIFFERENCE(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_GEOMFROMTEXT(@star_2)),ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_1),ST_GEOMFROMTEXT(@star_2)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:358
SELECT ST_CONTAINS(ST_SYMDIFFERENCE(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_GEOMFROMTEXT(@star_2)),ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_1),ST_GEOMFROMTEXT(@star_2)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:361
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_GEOMFROMTEXT(@star_2)),ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_1),ST_GEOMFROMTEXT(@star_2)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:364
SELECT ST_DISJOINT(ST_SYMDIFFERENCE(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_GEOMFROMTEXT(@star_2)),ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_1),ST_GEOMFROMTEXT(@star_2)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:367
SELECT ST_INTERSECTS(ST_SYMDIFFERENCE(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_GEOMFROMTEXT(@star_2)),ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_1),ST_GEOMFROMTEXT(@star_2)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:370
SELECT ST_CROSSES(ST_SYMDIFFERENCE(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_GEOMFROMTEXT(@star_2)),ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_1),ST_GEOMFROMTEXT(@star_2)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:373
SELECT ST_TOUCHES(ST_SYMDIFFERENCE(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_GEOMFROMTEXT(@star_2)),ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_1),ST_GEOMFROMTEXT(@star_2)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:376
SELECT ST_WITHIN(ST_SYMDIFFERENCE(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_GEOMFROMTEXT(@star_2)),ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_1),ST_GEOMFROMTEXT(@star_2)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:379
SELECT ST_OVERLAPS(ST_SYMDIFFERENCE(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_GEOMFROMTEXT(@star_2)),ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_1),ST_GEOMFROMTEXT(@star_2)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:385
SELECT ST_CONTAINS(ST_INTERSECTION(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_GEOMFROMTEXT(@star_2)),ST_INTERSECTION(ST_GEOMFROMTEXT(@star_1),ST_GEOMFROMTEXT(@star_2)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:388
SELECT ST_EQUALS(ST_INTERSECTION(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_GEOMFROMTEXT(@star_2)),ST_INTERSECTION(ST_GEOMFROMTEXT(@star_1),ST_GEOMFROMTEXT(@star_2)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:391
SELECT ST_DISJOINT(ST_INTERSECTION(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_GEOMFROMTEXT(@star_2)),ST_INTERSECTION(ST_GEOMFROMTEXT(@star_1),ST_GEOMFROMTEXT(@star_2)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:394
SELECT ST_INTERSECTS(ST_INTERSECTION(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_GEOMFROMTEXT(@star_2)),ST_INTERSECTION(ST_GEOMFROMTEXT(@star_1),ST_GEOMFROMTEXT(@star_2)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:397
SELECT ST_CROSSES(ST_INTERSECTION(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_GEOMFROMTEXT(@star_2)),ST_INTERSECTION(ST_GEOMFROMTEXT(@star_1),ST_GEOMFROMTEXT(@star_2)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:400
SELECT ST_TOUCHES(ST_INTERSECTION(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_GEOMFROMTEXT(@star_2)),ST_INTERSECTION(ST_GEOMFROMTEXT(@star_1),ST_GEOMFROMTEXT(@star_2)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:403
SELECT ST_WITHIN(ST_INTERSECTION(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_GEOMFROMTEXT(@star_2)),ST_INTERSECTION(ST_GEOMFROMTEXT(@star_1),ST_GEOMFROMTEXT(@star_2)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:406
SELECT ST_OVERLAPS(ST_INTERSECTION(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_GEOMFROMTEXT(@star_2)),ST_INTERSECTION(ST_GEOMFROMTEXT(@star_1),ST_GEOMFROMTEXT(@star_2)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:412
SELECT ST_ASTEXT(ST_UNION(ST_UNION(ST_UNION(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_GEOMFROMTEXT(@star_2)),ST_UNION(ST_GEOMFROMTEXT(@star_1),ST_GEOMFROMTEXT(@star_2))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:415
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_UNION(ST_UNION(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_GEOMFROMTEXT(@star_2)),ST_UNION(ST_GEOMFROMTEXT(@star_1),ST_GEOMFROMTEXT(@star_2))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:418
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_UNION(ST_UNION(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_GEOMFROMTEXT(@star_2)),ST_UNION(ST_GEOMFROMTEXT(@star_1),ST_GEOMFROMTEXT(@star_2))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:421
SELECT ST_ASTEXT(ST_INTERSECTION(ST_UNION(ST_UNION(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_GEOMFROMTEXT(@star_2)),ST_UNION(ST_GEOMFROMTEXT(@star_1),ST_GEOMFROMTEXT(@star_2))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:427
SELECT ST_ASTEXT(ST_UNION(ST_DIFFERENCE(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_GEOMFROMTEXT(@star_2)),ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_1),ST_GEOMFROMTEXT(@star_2))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:430
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_DIFFERENCE(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_GEOMFROMTEXT(@star_2)),ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_1),ST_GEOMFROMTEXT(@star_2))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:435
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_DIFFERENCE(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_GEOMFROMTEXT(@star_2)),ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_1),ST_GEOMFROMTEXT(@star_2))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:438
SELECT ST_ASTEXT(ST_INTERSECTION(ST_DIFFERENCE(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_GEOMFROMTEXT(@star_2)),ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_1),ST_GEOMFROMTEXT(@star_2))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:444
SELECT ST_EQUALS(ST_UNION(ST_SYMDIFFERENCE(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),
ST_GEOMFROMTEXT(@star_2)),ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_1),ST_GEOMFROMTEXT(@star_2))),ST_GEOMFROMTEXT('MULTIPOLYGON(((15 0,20 2.5,15.909090909090908 4.545454545454546,15 0)),((20 2.5,25 0,23.695652173913043 4.3478260869565215,20.454545454545453 2.7272727272727275,20 2.5)),((19 15,20 15,15 25,10 15,0 15,7 10,5 0,15 5,15.909090909090908 4.545454545454546,16.071428571428573 5.357142857142858,20.454545454545453 2.7272727272727275,23.333333333333332 4.166666666666667,19 15),(11 15,10.777777777777779 14.444444444444443,10 15,11 15)),((20 15,30 15,25 25,20 15)),((23.695652173913043 4.3478260869565215,25 5,35 0,32 10,40 15,30 15,22 10,23.695652173913043 4.3478260869565215)))'));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:459
SELECT ST_EQUALS(ST_INTERSECTION(ST_SYMDIFFERENCE(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),
ST_GEOMFROMTEXT(@star_2)),ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_1),ST_GEOMFROMTEXT(@star_2))),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(17 10),MULTIPOLYGON(((15 0,20 2.5,15.909090909090908 4.545454545454546,15 0)),((20 2.5,25 0,20.454545454545453 2.727272727272727,20 2.5)),((19 15,15 25,11 15,19 15)),((20 15,30 15,25 25,20 15)),((23.695652173913043 4.3478260869565215,23.333333333333332 4.166666666666666,25 0,23.695652173913043 4.3478260869565215)),((15.909090909090908 4.545454545454546,16.07142857142857 5.357142857142859,8.870967741935484 9.67741935483871,5 0,15 5,15.909090909090908 4.545454545454546)),((0 15,8.870967741935484 9.67741935483871,10.777777777777779 14.444444444444443,10 15,0 15)),((22 10,23.695652173913043 4.3478260869565215,25 5,35 0,32 10,40 15,30 15,22 10))))'));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:465
SELECT ST_ASTEXT(ST_UNION(ST_INTERSECTION(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_GEOMFROMTEXT(@star_2)),ST_INTERSECTION(ST_GEOMFROMTEXT(@star_1),ST_GEOMFROMTEXT(@star_2))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:468
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_INTERSECTION(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_GEOMFROMTEXT(@star_2)),ST_INTERSECTION(ST_GEOMFROMTEXT(@star_1),ST_GEOMFROMTEXT(@star_2))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:471
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_INTERSECTION(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_GEOMFROMTEXT(@star_2)),ST_INTERSECTION(ST_GEOMFROMTEXT(@star_1),ST_GEOMFROMTEXT(@star_2))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:474
SELECT ST_ASTEXT(ST_INTERSECTION(ST_INTERSECTION(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_elem_horizontal),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_GEOMFROMTEXT(@star_2)),ST_INTERSECTION(ST_GEOMFROMTEXT(@star_1),ST_GEOMFROMTEXT(@star_2))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:483
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:492
SELECT ST_CONTAINS(ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:495
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:498
SELECT ST_DISJOINT(ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:501
SELECT ST_INTERSECTS(ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:504
SELECT ST_CROSSES(ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:507
SELECT ST_OVERLAPS(ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:510
SELECT ST_TOUCHES(ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:513
SELECT ST_WITHIN(ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:519
SELECT ST_CONTAINS(ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:522
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:525
SELECT ST_DISJOINT(ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:528
SELECT ST_INTERSECTS(ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:531
SELECT ST_CROSSES(ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:534
SELECT ST_OVERLAPS(ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:537
SELECT ST_TOUCHES(ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:540
SELECT ST_WITHIN(ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:546
SELECT ST_CONTAINS(ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:549
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:552
SELECT ST_DISJOINT(ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:555
SELECT ST_INTERSECTS(ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:558
SELECT ST_CROSSES(ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:561
SELECT ST_OVERLAPS(ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:564
SELECT ST_TOUCHES(ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:567
SELECT ST_WITHIN(ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:573
SELECT ST_CONTAINS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:576
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:579
SELECT ST_DISJOINT(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:582
SELECT ST_INTERSECTS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:585
SELECT ST_CROSSES(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:588
SELECT ST_OVERLAPS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:591
SELECT ST_TOUCHES(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:594
SELECT ST_WITHIN(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:600
SELECT ST_CONTAINS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:603
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:606
SELECT ST_DISJOINT(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:609
SELECT ST_INTERSECTS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:612
SELECT ST_CROSSES(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:615
SELECT ST_OVERLAPS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:618
SELECT ST_TOUCHES(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:621
SELECT ST_WITHIN(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:627
SELECT ST_CONTAINS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:630
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:633
SELECT ST_DISJOINT(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:636
SELECT ST_INTERSECTS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:639
SELECT ST_CROSSES(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:642
SELECT ST_OVERLAPS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:645
SELECT ST_TOUCHES(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:648
SELECT ST_WITHIN(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:654
SELECT ST_CONTAINS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:657
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:660
SELECT ST_DISJOINT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:663
SELECT ST_INTERSECTS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:666
SELECT ST_CROSSES(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:669
SELECT ST_OVERLAPS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:672
SELECT ST_TOUCHES(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:675
SELECT ST_WITHIN(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:681
SELECT ST_CONTAINS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:684
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:687
SELECT ST_DISJOINT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:690
SELECT ST_INTERSECTS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:693
SELECT ST_CROSSES(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:696
SELECT ST_OVERLAPS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:699
SELECT ST_TOUCHES(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:702
SELECT ST_WITHIN(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:708
SELECT ST_CONTAINS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:711
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:714
SELECT ST_DISJOINT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:717
SELECT ST_INTERSECTS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:720
SELECT ST_CROSSES(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:723
SELECT ST_OVERLAPS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:726
SELECT ST_TOUCHES(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:729
SELECT ST_WITHIN(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:735
SELECT ST_CONTAINS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:738
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:741
SELECT ST_DISJOINT(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:744
SELECT ST_INTERSECTS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:747
SELECT ST_CROSSES(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:750
SELECT ST_OVERLAPS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:753
SELECT ST_TOUCHES(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:756
SELECT ST_WITHIN(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:762
SELECT ST_CONTAINS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:765
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:768
SELECT ST_DISJOINT(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:771
SELECT ST_INTERSECTS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:774
SELECT ST_CROSSES(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:777
SELECT ST_OVERLAPS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:780
SELECT ST_TOUCHES(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:783
SELECT ST_WITHIN(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:789
SELECT ST_CONTAINS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:792
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:795
SELECT ST_DISJOINT(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:798
SELECT ST_INTERSECTS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:801
SELECT ST_CROSSES(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:804
SELECT ST_OVERLAPS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:807
SELECT ST_TOUCHES(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:810
SELECT ST_WITHIN(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:816
SELECT ST_ASTEXT(ST_UNION(ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:819
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:822
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:825
SELECT ST_ASTEXT(ST_INTERSECTION(ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:831
SELECT ST_ASTEXT(ST_UNION(ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:834
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:837
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:840
SELECT ST_ASTEXT(ST_INTERSECTION(ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:846
SELECT ST_ASTEXT(ST_UNION(ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:849
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:852
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:855
SELECT ST_ASTEXT(ST_INTERSECTION(ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:861
SELECT ST_ASTEXT(ST_UNION(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:864
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:867
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:870
SELECT ST_ASTEXT(ST_INTERSECTION(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:876
SELECT ST_ASTEXT(ST_UNION(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:879
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:882
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:885
SELECT ST_ASTEXT(ST_INTERSECTION(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:891
SELECT ST_ASTEXT(ST_UNION(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:894
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:897
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:900
SELECT ST_ASTEXT(ST_INTERSECTION(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:906
SELECT ST_ASTEXT(ST_UNION(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:909
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:912
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:915
SELECT ST_ASTEXT(ST_INTERSECTION(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:921
SELECT ST_ASTEXT(ST_UNION(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:924
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:927
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:930
SELECT ST_ASTEXT(ST_INTERSECTION(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:936
SELECT ST_ASTEXT(ST_UNION(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:939
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:942
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:945
SELECT ST_ASTEXT(ST_INTERSECTION(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:951
SELECT ST_ASTEXT(ST_UNION(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:954
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:957
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:960
SELECT ST_ASTEXT(ST_INTERSECTION(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:966
SELECT ST_ASTEXT(ST_UNION(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:969
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:972
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:975
SELECT ST_ASTEXT(ST_INTERSECTION(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:981
SELECT ST_ASTEXT(ST_UNION(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:984
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:987
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:990
SELECT ST_ASTEXT(ST_INTERSECTION(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),
       ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:1000
SELECT ST_ASTEXT(ST_UNION(ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(1 1)'),ST_GEOMFROMTEXT('MULTIPOINT(2 2, 3 3)')),
       ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(1 1)'))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:1003
SELECT ST_ASTEXT(ST_INTERSECTION(ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(1 1)'),ST_GEOMFROMTEXT('MULTIPOINT(2 2, 3 3)')),
       ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(1 1)'))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:1006
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(1 1)'),ST_GEOMFROMTEXT('MULTIPOINT(2 2, 3 3)')),
       ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(1 1)'))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:1009
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(1 1)'),ST_GEOMFROMTEXT('MULTIPOINT(2 2, 3 3)')),
       ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(1 1)'))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:1015
SELECT ST_ASTEXT(ST_UNION(ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(1 1)'),ST_GEOMFROMTEXT('MULTIPOINT(2 2, 3 3)')),
       ST_DIFFERENCE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(1 1)'))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:1018
SELECT ST_ASTEXT(ST_INTERSECTION(ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(1 1)'),ST_GEOMFROMTEXT('MULTIPOINT(2 2, 3 3)')),
       ST_DIFFERENCE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(1 1)'))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:1021
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(1 1)'),ST_GEOMFROMTEXT('MULTIPOINT(2 2, 3 3)')),
       ST_DIFFERENCE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(1 1)'))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:1024
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(1 1)'),ST_GEOMFROMTEXT('MULTIPOINT(2 2, 3 3)')),
       ST_DIFFERENCE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(1 1)'))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:1030
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('MULTIPOINT(2 2, 3 3)'),ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(1 1)'))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:1032
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT('MULTIPOINT(2 2, 3 3)'),ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(1 1)'))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:1034
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('MULTIPOINT(2 2, 3 3)'),ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(1 1)'))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:1036
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT('MULTIPOINT(2 2, 3 3)'),ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(1 1)'))));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:1041
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT('MULTIPOINT(2 2, 3 3)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0, 4 4)')));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:1043
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT('MULTIPOINT(2 2, 3 3)'),ST_GEOMFROMTEXT('MULTIPOINT(2 2, 3 3)')));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:1045
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('MULTIPOINT(2 2, 3 3)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0, 4 4)')));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:1047
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('MULTIPOINT(2 2, 3 3)'),ST_GEOMFROMTEXT('MULTIPOINT(2 2, 3 3)')));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:1056
SELECT ST_INTERSECTS(ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(1 1)'),ST_GEOMFROMTEXT('MULTIPOINT(2 2, 3 3)')),
       ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(1 1)')));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:1059
SELECT ST_DISJOINT(ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(1 1)'),ST_GEOMFROMTEXT('MULTIPOINT(2 2, 3 3)')),
       ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(1 1)')));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:1062
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(1 1)'),ST_GEOMFROMTEXT('MULTIPOINT(2 2, 3 3)')),
       ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(1 1)')));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:1065
SELECT ST_CONTAINS(ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(1 1)'),ST_GEOMFROMTEXT('MULTIPOINT(2 2, 3 3)')),
       ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(1 1)')));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:1068
SELECT ST_WITHIN(ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(1 1)'),ST_GEOMFROMTEXT('MULTIPOINT(2 2, 3 3)')),
       ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(1 1)')));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:1071
SELECT ST_TOUCHES(ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(1 1)'),ST_GEOMFROMTEXT('MULTIPOINT(2 2, 3 3)')),
       ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(1 1)')));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:1074
SELECT ST_OVERLAPS(ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(1 1)'),ST_GEOMFROMTEXT('MULTIPOINT(2 2, 3 3)')),
       ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(1 1)')));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:1077
SELECT ST_CROSSES(ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(1 1)'),ST_GEOMFROMTEXT('MULTIPOINT(2 2, 3 3)')),
       ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(1 1)')));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:1083
SELECT ST_INTERSECTS(ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(1 1)'),ST_GEOMFROMTEXT('MULTIPOINT(2 2, 3 3)')),
       ST_UNION(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(1 1)')));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:1086
SELECT ST_DISJOINT(ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(1 1)'),ST_GEOMFROMTEXT('MULTIPOINT(2 2, 3 3)')),
       ST_UNION(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(1 1)')));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:1089
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(1 1)'),ST_GEOMFROMTEXT('MULTIPOINT(2 2, 3 3)')),
       ST_UNION(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(1 1)')));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:1092
SELECT ST_CONTAINS(ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(1 1)'),ST_GEOMFROMTEXT('MULTIPOINT(2 2, 3 3)')),
       ST_UNION(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(1 1)')));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:1095
SELECT ST_WITHIN(ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(1 1)'),ST_GEOMFROMTEXT('MULTIPOINT(2 2, 3 3)')),
       ST_UNION(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(1 1)')));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:1098
SELECT ST_TOUCHES(ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(1 1)'),ST_GEOMFROMTEXT('MULTIPOINT(2 2, 3 3)')),
       ST_UNION(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(1 1)')));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:1101
SELECT ST_OVERLAPS(ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(1 1)'),ST_GEOMFROMTEXT('MULTIPOINT(2 2, 3 3)')),
       ST_UNION(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(1 1)')));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:1104
SELECT ST_CROSSES(ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(1 1)'),ST_GEOMFROMTEXT('MULTIPOINT(2 2, 3 3)')),
       ST_UNION(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(1 1)')));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:1110
SELECT ST_INTERSECTS(ST_UNION(ST_GEOMFROMTEXT('POINT(1 1)'),ST_GEOMFROMTEXT('MULTIPOINT(2 2, 3 3)')),
       ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(1 1)')));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:1113
SELECT ST_DISJOINT(ST_UNION(ST_GEOMFROMTEXT('POINT(1 1)'),ST_GEOMFROMTEXT('MULTIPOINT(2 2, 3 3)')),
       ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(1 1)')));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:1116
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT('POINT(1 1)'),ST_GEOMFROMTEXT('MULTIPOINT(2 2, 3 3)')),
       ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(1 1)')));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:1119
SELECT ST_CONTAINS(ST_UNION(ST_GEOMFROMTEXT('POINT(1 1)'),ST_GEOMFROMTEXT('MULTIPOINT(2 2, 3 3)')),
       ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(1 1)')));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:1122
SELECT ST_WITHIN(ST_UNION(ST_GEOMFROMTEXT('POINT(1 1)'),ST_GEOMFROMTEXT('MULTIPOINT(2 2, 3 3)')),
       ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(1 1)')));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:1125
SELECT ST_TOUCHES(ST_UNION(ST_GEOMFROMTEXT('POINT(1 1)'),ST_GEOMFROMTEXT('MULTIPOINT(2 2, 3 3)')),
       ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(1 1)')));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:1128
SELECT ST_OVERLAPS(ST_UNION(ST_GEOMFROMTEXT('POINT(1 1)'),ST_GEOMFROMTEXT('MULTIPOINT(2 2, 3 3)')),
       ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(1 1)')));
--#
-- source: suite/gis/t/spatial_op_testingfunc_mix.test:1131
SELECT ST_CROSSES(ST_UNION(ST_GEOMFROMTEXT('POINT(1 1)'),ST_GEOMFROMTEXT('MULTIPOINT(2 2, 3 3)')),
       ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(1 1)')));
--#
-- source: suite/gis/t/spatial_operators_difference.test:212
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_center),ST_GEOMFROMTEXT(@star_center)));
--#
-- source: suite/gis/t/spatial_operators_difference.test:214
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_center)));
--#
-- source: suite/gis/t/spatial_operators_difference.test:216
SELECT ST_ASTEXT(ST_DIFFERENCE(g,ST_GEOMFROMTEXT(@star_center))) FROM gis_geometrycollection WHERE fid=105;
--#
-- source: suite/gis/t/spatial_operators_difference.test:221
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_bottom_left),ST_GEOMFROMTEXT(@star_bottom_points)));
--#
-- source: suite/gis/t/spatial_operators_difference.test:223
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_center),ST_GEOMFROMTEXT(@star_bottom_points)));
--#
-- source: suite/gis/t/spatial_operators_difference.test:225
SELECT ST_ASTEXT(ST_DIFFERENCE(g,ST_GEOMFROMTEXT(@star_bottom_points))) FROM gis_geometrycollection WHERE fid=106;
--#
-- source: suite/gis/t/spatial_operators_difference.test:230
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_top_to_center)));
--#
-- source: suite/gis/t/spatial_operators_difference.test:232
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_bottom_left),ST_GEOMFROMTEXT(@star_top_to_center)));
--#
-- source: suite/gis/t/spatial_operators_difference.test:234
SELECT ST_ASTEXT(ST_DIFFERENCE(g,ST_GEOMFROMTEXT(@star_top_to_center))) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_operators_difference.test:239
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_lines_near_vertical)));
--#
-- source: suite/gis/t/spatial_operators_difference.test:241
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_center),ST_GEOMFROMTEXT(@star_lines_near_vertical)));
--#
-- source: suite/gis/t/spatial_operators_difference.test:243
SELECT ST_ASTEXT(ST_DIFFERENCE(g,ST_GEOMFROMTEXT(@star_lines_near_vertical))) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_operators_difference.test:248
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star)));
--#
-- source: suite/gis/t/spatial_operators_difference.test:250
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_top_3),ST_GEOMFROMTEXT(@star)));
--#
-- source: suite/gis/t/spatial_operators_difference.test:252
SELECT ST_ASTEXT(ST_DIFFERENCE(g,ST_GEOMFROMTEXT(@star))) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_operators_difference.test:260
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()')));
--#
-- source: suite/gis/t/spatial_operators_difference.test:262
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION()))')));
--#
-- source: suite/gis/t/spatial_operators_difference.test:264
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT('POINT(4 4)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(3 3),LINESTRING(0 0,1 1))')));
--#
-- source: suite/gis/t/spatial_operators_difference.test:266
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT('POINT(4 4)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(3 3),POLYGON((0 0,0 5,5 5,5 0,0 0)))')));
--#
-- source: suite/gis/t/spatial_operators_difference.test:271
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_top)),ST_GEOMFROMTEXT('MULTIPOINT((5 0),(15 10),(25 0))'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:272
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_center)),ST_GEOMFROMTEXT('MULTIPOINT((5 0),(25 0))'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:273
SELECT ST_EQUALS(ST_DIFFERENCE(g,ST_GEOMFROMTEXT(@star_bottom_left)),ST_GEOMFROMTEXT('POINT(25 0)')) FROM gis_geometrycollection WHERE fid=108;
--#
-- source: suite/gis/t/spatial_operators_difference.test:277
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_bottom_points)),ST_GEOMFROMTEXT('MULTIPOINT((15 10),(15 25))'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:278
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_all_points)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:279
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_all_points_1)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:280
SELECT ST_EQUALS(ST_DIFFERENCE(g,ST_GEOMFROMTEXT(@star_all_points)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY')) FROM gis_geometrycollection WHERE fid=108;
--#
-- source: suite/gis/t/spatial_operators_difference.test:284
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_top_to_center)),ST_GEOMFROMTEXT('MULTIPOINT((5 0),(25 0))'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:286
SELECT ST_EQUALS(ST_DIFFERENCE(g,ST_GEOMFROMTEXT(@star_top_to_center)),ST_GEOMFROMTEXT('MULTIPOINT((5 0),(25 0))')) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_operators_difference.test:290
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_lines_near_vertical)),ST_GEOMFROMTEXT('MULTIPOINT((5 0),(15 10),(25 0))'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:291
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_lines_near_horizontal)),ST_GEOMFROMTEXT('MULTIPOINT((5 0),(15 10),(15 25))'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:292
SELECT ST_EQUALS(ST_DIFFERENCE(g,ST_GEOMFROMTEXT(@star_lines_near_horizontal)),ST_GEOMFROMTEXT('MULTIPOINT((5 0),(15 10),(15 25))')) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_operators_difference.test:296
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:297
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_elem_horizontal)),ST_GEOMFROMTEXT('MULTIPOINT((5 0),(15 25))'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:298
SELECT ST_EQUALS(ST_DIFFERENCE(g,ST_GEOMFROMTEXT(@star_elem_horizontal)),ST_GEOMFROMTEXT('MULTIPOINT((5 0),(15 25))')) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_operators_difference.test:305
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT('MULTIPOINT(0 0,10 10)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()')),ST_GEOMFROMTEXT('MULTIPOINT((0 0),(10 10))'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:306
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT('MULTIPOINT(0 0,1 1,2 2)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION()))')),ST_GEOMFROMTEXT('MULTIPOINT((0 0),(1 1),(2 2))'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:310
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_center)),ST_GEOMFROMTEXT('LINESTRING(15 25,15 10)'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:311
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT('LINESTRING(15 25,15 10)'),ST_GEOMFROMTEXT('POINT(15 10)')),ST_GEOMFROMTEXT('LINESTRING(15 25,15 10)'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:312
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_bottom_left)),ST_GEOMFROMTEXT('LINESTRING(15 25,15 10)'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:313
SELECT ST_EQUALS(ST_DIFFERENCE(g,g2),ST_GEOMFROMTEXT('LINESTRING(10 15,20 15)')) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=110 and fid2=105;
--#
-- source: suite/gis/t/spatial_operators_difference.test:317
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)')),ST_GEOMFROMTEXT('LINESTRING(15 5,15 25)'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:318
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_all_points)),ST_GEOMFROMTEXT('LINESTRING(15 5,15 25)'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:319
SELECT ST_EQUALS(ST_DIFFERENCE(g,ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)')),ST_GEOMFROMTEXT('LINESTRING(15 5,15 25)')) FROM gis_geometrycollection WHERE fid=111;
--#
-- source: suite/gis/t/spatial_operators_difference.test:323
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_top_to_center)),ST_GEOMFROMTEXT('LINESTRING(15 5,15 10)'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:324
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_line_vertical)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:325
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_top_to_center_1)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:326
SELECT ST_EQUALS(ST_DIFFERENCE(g,ST_GEOMFROMTEXT(@star_top_to_center)),ST_GEOMFROMTEXT('LINESTRING(15 5,15 10)')) FROM gis_geometrycollection WHERE fid=111;
--#
-- source: suite/gis/t/spatial_operators_difference.test:327
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(3 3,4 4,5 5)')),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,3 3),(5 5,10 10))'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:331
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_lines_near_horizontal)),ST_GEOMFROMTEXT('LINESTRING(10 15,20 15)'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:332
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_lines_near_vertical)),ST_GEOMFROMTEXT('LINESTRING(10 15,20 15)'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:333
SELECT ST_EQUALS(ST_DIFFERENCE(g,ST_GEOMFROMTEXT(@star_lines_near_horizontal)),ST_GEOMFROMTEXT('LINESTRING(10 15,20 15)')) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_operators_difference.test:337
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT('POLYGON((11 15,19 15,19 10,11 15))')),ST_GEOMFROMTEXT('MULTILINESTRING((10 15,11 15),(19 15,20 15))'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:338
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_elem_horizontal)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:339
SELECT ST_EQUALS(ST_DIFFERENCE(g,ST_GEOMFROMTEXT('POLYGON((11 15,19 15,19 10,11 15))')),ST_GEOMFROMTEXT('MULTILINESTRING((10 15,11 15),(19 15,20 15))')) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_operators_difference.test:343
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT('MULTIPOLYGON(((11 15,19 15,19 25,11 15)))')),ST_GEOMFROMTEXT('MULTILINESTRING((10 15,11 15),(19 15,20 15))'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:344
SELECT ST_EQUALS(ST_DIFFERENCE(g,ST_GEOMFROMTEXT('MULTIPOLYGON(((11 15,19 15,19 25,11 15)),((25 0,0 15,25 10,25 0)))')),ST_GEOMFROMTEXT('MULTILINESTRING((10 15,11 15),(19 15,20 15))')) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_operators_difference.test:348
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems_3)),ST_GEOMFROMTEXT('LINESTRING(10 15,20 15)'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:349
SELECT ST_EQUALS(ST_DIFFERENCE(g,ST_GEOMFROMTEXT(@star_collection_elems_3)),ST_GEOMFROMTEXT('LINESTRING(10 15,20 15)')) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_operators_difference.test:350
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()')),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:351
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT('LINESTRING(0 0,1 1,2 2)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION()))')),ST_GEOMFROMTEXT('LINESTRING(0 0,1 1,2 2)'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:355
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_top)),ST_GEOMFROMTEXT('LINESTRING(0 5,15 25,0 25)'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:356
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_center)),ST_GEOMFROMTEXT('LINESTRING(0 5,15 25,0 25)'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:357
SELECT ST_EQUALS(ST_DIFFERENCE(g,ST_GEOMFROMTEXT(@star_top)),ST_GEOMFROMTEXT('LINESTRING(0 5,15 25,0 25)')) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_operators_difference.test:361
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_bottom_points)),ST_GEOMFROMTEXT('LINESTRING(0 5,15 25,0 25)'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:362
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_all_points)),ST_GEOMFROMTEXT('LINESTRING(0 5,15 25,0 25)'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:363
SELECT ST_EQUALS(ST_DIFFERENCE(g,ST_GEOMFROMTEXT(@star_bottom_points)),ST_GEOMFROMTEXT('LINESTRING(0 5,15 25,0 25)')) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_operators_difference.test:364
SELECT ST_EQUALS(ST_DIFFERENCE(g,g2),ST_GEOMFROMTEXT('LINESTRING(0 5,15 25,0 25)')) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=114 and fid2=108;
--#
-- source: suite/gis/t/spatial_operators_difference.test:368
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_vertical)),ST_GEOMFROMTEXT('LINESTRING(0 5,15 25,0 25)'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:369
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_horizontal)),ST_GEOMFROMTEXT('LINESTRING(0 5,15 25,0 25)'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:370
SELECT ST_EQUALS(ST_DIFFERENCE(g,ST_GEOMFROMTEXT(@star_line_vertical)),ST_GEOMFROMTEXT('LINESTRING(0 5,15 25,0 25)')) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_operators_difference.test:371
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0, 1 1))'),ST_GEOMFROMTEXT('LINESTRING(0 0, 1 1)')),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:372
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 10))'),ST_GEOMFROMTEXT('LINESTRING(3 3,4 4,5 5)')),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,3 3),(5 5,10 10))'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:376
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT('MULTILINESTRING((0 5,15 25,0 15))')),ST_GEOMFROMTEXT('LINESTRING(15 25,0 25)'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:377
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal)),ST_GEOMFROMTEXT('LINESTRING(0 5,15 25,0 25)'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:378
SELECT ST_EQUALS(ST_DIFFERENCE(g,ST_GEOMFROMTEXT('MULTILINESTRING((0 5,15 25,0 15))')),ST_GEOMFROMTEXT('LINESTRING(15 25,0 25)')) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_operators_difference.test:383
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT('LINESTRING(0 5,15 25,0 25)'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:384
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_horizontal)),ST_GEOMFROMTEXT('MULTILINESTRING((0 5,5.172413793103448 11.89655172413793),(7.5 15,15 25,0 25))'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:385
SELECT ST_EQUALS(ST_DIFFERENCE(g,ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT('LINESTRING(0 5,15 25,0 25)')) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_operators_difference.test:389
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT('MULTILINESTRING((0 25,25 0,25 30))'),ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT('MULTILINESTRING((0 25,10.714285714285715 14.285714285714286),(25 0,25 30))'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:393
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 10),(2 2,7 7))'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()')),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 10),(2 2,7 7))'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:394
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,1 1,2 2))'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                                                                     'GEOMETRYCOLLECTION(GEOMETRYCOLLECTION()))')),ST_GEOMFROMTEXT('LINESTRING(0 0,1 1,2 2)'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:399
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_center)),ST_GEOMFROMTEXT('POLYGON((5 0,7 10,0 15,10 15,15 25,20 15,30 15,22 10,25 0,15 5,5 0))'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:400
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT('POINT(0 0)')),ST_GEOMFROMTEXT('POLYGON((5 0,15 25,25 0,15 5,5 0))'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:401
SELECT ST_EQUALS(ST_DIFFERENCE(g,ST_GEOMFROMTEXT(@star_center)),ST_GEOMFROMTEXT('POLYGON((5 0,7 10,0 15,10 15,15 25,20 15,30 15,22 10,25 0,15 5,5 0))')) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_operators_difference.test:405
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_all_points)),ST_GEOMFROMTEXT('POLYGON((5 0,7 10,0 15,10 15,15 25,20 15,30 15,22 10,25 0,15 5,5 0))'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:406
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT('MULTIPOINT(0 0,30 25)')),ST_GEOMFROMTEXT('POLYGON((5 0,15 25,25 0,15 5,5 0))'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:407
SELECT ST_EQUALS(ST_DIFFERENCE(g,ST_GEOMFROMTEXT(@star_all_points)),ST_GEOMFROMTEXT('POLYGON((5 0,7 10,0 15,10 15,15 25,20 15,30 15,22 10,25 0,15 5,5 0))')) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_operators_difference.test:412
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_line_vertical)),ST_GEOMFROMTEXT('POLYGON((5 0,7 10,0 15,10 15,15 25,20 15,30 15,22 10,25 0,15 5,5 0))'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:413
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_line_horizontal)),ST_GEOMFROMTEXT('POLYGON((5 0,15 25,25 0,15 5,5 0))'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:414
SELECT ST_EQUALS(ST_DIFFERENCE(g,ST_GEOMFROMTEXT(@star_line_vertical)),ST_GEOMFROMTEXT('POLYGON((5 0,7 10,0 15,10 15,15 25,20 15,30 15,22 10,25 0,15 5,5 0))')) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_operators_difference.test:415
SELECT ST_EQUALS(ST_DIFFERENCE(g,g2),ST_GEOMFROMTEXT('POLYGON((5 0,7 10,0 15,10 15,15 25,20 15,30 15,22 10,25 0,15 5,5 0))')) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=100 and fid2=111;
--#
-- source: suite/gis/t/spatial_operators_difference.test:419
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_lines_near_vertical)),ST_GEOMFROMTEXT('POLYGON((5 0,7 10,0 15,10 15,15 25,20 15,30 15,22 10,25 0,15 5,5 0))'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:420
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal)),ST_GEOMFROMTEXT('POLYGON((5 0,15 25,25 0,15 5,5 0))'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:421
SELECT ST_EQUALS(ST_DIFFERENCE(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)),ST_GEOMFROMTEXT('POLYGON((5 0,7 10,0 15,10 15,15 25,20 15,30 15,22 10,25 0,15 5,5 0))')) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_operators_difference.test:425
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT('MULTIPOLYGON(((15 25,25 0,22 10,30 15,20 15,15 25)),((15 25,10 15,0 15,7 10,5 0,15 25)))'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:426
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:427
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT('POLYGON((0 0, 1 0, 0 1, 0 0))'),ST_GEOMFROMTEXT('POLYGON((0 0, 0 1, 1 1, 1 0, 0 0))')),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:428
SELECT ST_EQUALS(ST_DIFFERENCE(g,ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT('MULTIPOLYGON(((15 25,25 0,22 10,30 15,20 15,15 25)),((15 25,10 15,0 15,7 10,5 0,15 25)))')) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_operators_difference.test:435
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_collection_elems_3)),ST_GEOMFROMTEXT('POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0))'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:436
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()')),ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:437
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4))'),
ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION()))')),ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4))'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:439
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT('POLYGON((4 4,4 6,6 6,6 4,4 4),(0 0,0 10,10 10,10 0,0 0))'),
ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION()))')),ST_GEOMFROMTEXT('POLYGON((4 4,4 6,6 6,6 4,4 4),(0 0,0 10,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:459
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)))'),
ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)),((5 5,5 10,10 10,10 5,5 5)))')),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:461
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)))'),
ST_GEOMFROMTEXT('MULTIPOLYGOn(((5 5,5 10,10 10,10 5,5 5)))')),ST_GEOMFROMTEXT('POLYGON((5 5,0 5,0 0,5 0,5 5))'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:466
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)))'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()')),ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:467
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)))'),
ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION()))')),
ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4))'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:470
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT('MULTIPOLYGON(((4 4,4 6,6 6,6 4,4 4)),((0 0,0 10,10 10,10 0,0 0)))'),
ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION()))')),ST_GEOMFROMTEXT('MULTIPOLYGON(((4 4,4 6,6 6,6 4,4 4)),((0 0,0 10,10 10,10 0,0 0)))'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:475
SELECT ST_EQUALS(ST_DIFFERENCE(g,ST_GEOMFROMTEXT(@star_top)),ST_GEOMFROMTEXT('POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0))')) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_operators_difference.test:476
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(3 3),LINESTRING(0 0,1 1))'),ST_GEOMFROMTEXT('POINT(4 4)')),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(3 3),LINESTRING(0 0,1 1))'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:477
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(3 3),POLYGON((0 0,0 5,5 5,5 0,0 0)))'),ST_GEOMFROMTEXT('POINT(4 4)')),ST_GEOMFROMTEXT('POLYGON((0 0,5 0,5 5,0 5,0 0))'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:481
SELECT ST_EQUALS(ST_DIFFERENCE(g,ST_GEOMFROMTEXT(@star_bottom_points)),ST_GEOMFROMTEXT('POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0))')) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_operators_difference.test:485
SELECT ST_EQUALS(ST_DIFFERENCE(g,ST_GEOMFROMTEXT(@star_top_to_center)),ST_GEOMFROMTEXT('POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0))')) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_operators_difference.test:489
SELECT ST_EQUALS(ST_DIFFERENCE(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)),ST_GEOMFROMTEXT('POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0))')) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_operators_difference.test:493
SELECT ST_EQUALS(ST_DIFFERENCE(g,ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT('MULTIPOLYGON(((15 25,25 0,22 10,30 15,20 15,15 25)),((15 25,10 15,0 15,7 10,5 0,15 25)))')) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_operators_difference.test:497
SELECT ST_EQUALS(ST_DIFFERENCE(g,g2),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY')) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=115 and fid2=215;
--#
-- source: suite/gis/t/spatial_operators_difference.test:498
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0),POINT(1 1),POINT(2 2))'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)))')),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:499
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,2 2),LINESTRING(4 4,6 6))'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)),((5 5,5 10,10 10,10 5,5 5)))')),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:504
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0),LINESTRING(1 1,2 2))'),
ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0),POINT(5 5))')),ST_GEOMFROMTEXT('LINESTRING(1 1,2 2)'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:506
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(2 2),POLYGON((0 0,0 5,5 5,5 0,0 0)))'),
ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0),POINT(5 5))')),ST_GEOMFROMTEXT('POLYGON((0 0,5 0,5 5,0 5,0 0))'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:508
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'),
ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())))')),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:510
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'),
ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(1 1), GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())))')),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:512
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(1 1)))'),
ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())))')),ST_GEOMFROMTEXT('POINT(1 1)'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:514
SELECT ST_EQUALS(ST_DIFFERENCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(1 1)))'),
ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(1 1), GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())))')),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_difference.test:520
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_top,0),ST_GEOMFROMTEXT(@star_center,0)));
--#
-- source: suite/gis/t/spatial_operators_difference.test:529
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_top,-1),ST_GEOMFROMTEXT(@star_center,-1)));
--#
-- source: suite/gis/t/spatial_operators_difference.test:532
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_top,-1024),ST_GEOMFROMTEXT(@star_center,-1024)));
--#
-- source: suite/gis/t/spatial_operators_difference.test:535
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_top,4294967295000),ST_GEOMFROMTEXT(@star_center,4294967295000)));
--#
-- source: suite/gis/t/spatial_operators_difference.test:541
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_center,4326)));
--#
-- source: suite/gis/t/spatial_operators_difference.test:544
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_top,4145),ST_GEOMFROMTEXT(@star_center,4326)));
--#
-- source: suite/gis/t/spatial_operators_difference.test:547
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_top,1048576),ST_GEOMFROMTEXT(@star_center,1048576)));
--#
-- source: suite/gis/t/spatial_operators_difference.test:550
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_top,1048575),ST_GEOMFROMTEXT(@star_center,1048575)));
--#
-- source: suite/gis/t/spatial_operators_difference.test:557
SELECT ST_ASTEXT(ST_DIFFERENCE(NULL,ST_GEOMFROMTEXT(@star_top)));
--#
-- source: suite/gis/t/spatial_operators_difference.test:560
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_of_elems),NULL));
--#
-- source: suite/gis/t/spatial_operators_difference.test:563
SELECT ST_ASTEXT(ST_DIFFERENCE(g,NULL)) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_operators_difference.test:565
SELECT ST_ASTEXT(ST_DIFFERENCE(NULL,NULL));
--#
-- source: suite/gis/t/spatial_operators_difference.test:568
SELECT ST_ASTEXT(ST_DIFFERENCE(fid,NULL)) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_operators_difference.test:572
SELECT ST_ASTEXT(ST_DIFFERENCE(fid,ST_GEOMFROMTEXT(@star_top))) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_operators_difference.test:576
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_of_elems),fid)) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_operators_difference.test:579
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT('POINT(a 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_difference.test:582
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT('POINT(! 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_difference.test:585
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT('POINT('!' 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_difference.test:588
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT('POINT(12,34 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_difference.test:591
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT('LINESTRING(a 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_difference.test:594
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT('LINESTRING(0 0,! 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_difference.test:597
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT('LINESTRING('!' 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_difference.test:600
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT('LINESTRING(12,34 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_difference.test:603
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT('POLYGON((a 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_difference.test:606
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT('POLYGON((0 0,! 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_difference.test:609
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT('POLYGON(('!' 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_difference.test:612
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_difference.test:615
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_difference.test:618
SELECT ST_ASTEXT(ST_DIFFERENCE(,));
--#
-- source: suite/gis/t/spatial_operators_difference.test:622
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_of_elems),));
--#
-- source: suite/gis/t/spatial_operators_difference.test:625
SELECT ST_ASTEXT(ST_DIFFERENCE(,ST_GEOMFROMTEXT(@star_top)));
--#
-- source: suite/gis/t/spatial_operators_difference.test:627
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_collection_elems)));
--#
-- source: suite/gis/t/spatial_operators_difference.test:630
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_of_elems)));
--#
-- source: suite/gis/t/spatial_operators_difference.test:633
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_of_elems),
                               ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,15 25,35 0,0 0)),((5 0,15 25,25 0,15 5,5 0)))')));
--#
-- source: suite/gis/t/spatial_operators_difference.test:637
SELECT ST_ASTEXT(ST_DIFFERENCE(g,ST_GEOMFROMTEXT(@star_of_elems))) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_operators_difference.test:640
SELECT ST_ASTEXT(ST_DIFFERENCE(g,g2)) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_operators_difference.test:649
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT('POLYGON((8 6,5 7,-1
4,-8 -7,0 -17,8 6),(3 6,5 5,0 -2,3 6))'), ST_GEOMFROMTEXT('POLYGON((3 5,-17
11,-8 -3,3 5))'))) AS result;
--#
-- source: suite/gis/t/spatial_operators_difference.test:658
SELECT ST_ASTEXT(ST_DIFFERENCE(
  ST_GEOMFROMTEXT('POINT(0 0)', 0),
  ST_GEOMFROMTEXT('POINT(0 0)', 0)
));
--#
-- source: suite/gis/t/spatial_operators_difference.test:664
SELECT ST_ASTEXT(ST_DIFFERENCE(
  ST_GEOMFROMTEXT('POINT(0 0)', 2000),
  ST_GEOMFROMTEXT('POINT(0 0)', 2000)
));
--#
-- source: suite/gis/t/spatial_operators_difference.test:669
SELECT ST_ASTEXT(ST_DIFFERENCE(
  ST_GEOMFROMTEXT('POINT(0 0)', 4326),
  ST_GEOMFROMTEXT('POINT(0 0)', 4326)
));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:213
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_center),ST_GEOMFROMTEXT(@star_center)),ST_GEOMFROMTEXT('POINT(15 10)'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:215
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_center)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:217
SELECT ST_EQUALS(ST_INTERSECTION(g,ST_GEOMFROMTEXT(@star_center)),ST_GEOMFROMTEXT('POINT(15 10)')) FROM gis_geometrycollection WHERE fid=105;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:222
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_bottom_left),ST_GEOMFROMTEXT(@star_bottom_points)),ST_GEOMFROMTEXT('POINT(5 0)'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:224
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_center),ST_GEOMFROMTEXT(@star_bottom_points)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:226
SELECT ST_EQUALS(ST_INTERSECTION(g,ST_GEOMFROMTEXT(@star_bottom_points)),ST_GEOMFROMTEXT('POINT(5 0)')) FROM gis_geometrycollection WHERE fid=106;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:231
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_top_to_center)),ST_GEOMFROMTEXT('POINT(15 25)'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:233
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_bottom_left),ST_GEOMFROMTEXT(@star_top_to_center)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:235
SELECT ST_EQUALS(ST_INTERSECTION(g,ST_GEOMFROMTEXT(@star_top_to_center)),ST_GEOMFROMTEXT('POINT(15 25)')) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:240
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_lines_near_vertical)),ST_GEOMFROMTEXT('POINT(15 25)'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:242
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_center),ST_GEOMFROMTEXT(@star_lines_near_vertical)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:244
SELECT ST_EQUALS(ST_INTERSECTION(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)),ST_GEOMFROMTEXT('POINT(15 25)')) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:249
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star)),ST_GEOMFROMTEXT('POINT(15 25)'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:251
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_top_3),ST_GEOMFROMTEXT(@star)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:253
SELECT ST_EQUALS(ST_INTERSECTION(g,ST_GEOMFROMTEXT(@star)),ST_GEOMFROMTEXT('POINT(15 25)')) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:261
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_collection_elems)),ST_GEOMFROMTEXT('POINT(15 25)'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:263
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_top_3),ST_GEOMFROMTEXT(@star_collection_elems)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:265
SELECT ST_EQUALS(ST_INTERSECTION(g,ST_GEOMFROMTEXT(@star_collection_elems)),ST_GEOMFROMTEXT('POINT(15 25)')) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:267
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_collection_multilinestr)),ST_GEOMFROMTEXT('POINT(15 25)'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:269
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()')),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:271
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(0 0)),GEOMETRYCOLLECTION())')),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:276
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_top)),ST_GEOMFROMTEXT('POINT(15 25)'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:278
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_center)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:280
SELECT ST_EQUALS(ST_INTERSECTION(g,ST_GEOMFROMTEXT(@star_bottom_left)),ST_GEOMFROMTEXT('POINT(5 0)')) FROM gis_geometrycollection WHERE fid=108;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:285
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_bottom_points)),ST_GEOMFROMTEXT('MULTIPOINT((5 0),(25 0))'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:287
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_all_points)),ST_GEOMFROMTEXT('MULTIPOINT((5 0),(25 0))'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:289
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_all_points_1)),ST_GEOMFROMTEXT('MULTIPOINT((5 0),(15 10),(15 25),(25 0))'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:291
SELECT ST_EQUALS(ST_INTERSECTION(g,ST_GEOMFROMTEXT(@star_all_points)),ST_GEOMFROMTEXT('MULTIPOINT((5 0),(25 0))')) FROM gis_geometrycollection WHERE fid=108;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:296
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_top_to_center)),ST_GEOMFROMTEXT('MULTIPOINT((15 10),(15 25))'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:300
SELECT ST_EQUALS(ST_INTERSECTION(g,ST_GEOMFROMTEXT(@star_top_to_center)),ST_GEOMFROMTEXT('MULTIPOINT((15 10),(15 25))')) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:305
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_lines_near_vertical)),ST_GEOMFROMTEXT('POINT(15 25)'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:307
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_lines_near_horizontal)),ST_GEOMFROMTEXT('POINT(25 0)'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:309
SELECT ST_EQUALS(ST_INTERSECTION(g,ST_GEOMFROMTEXT(@star_lines_near_horizontal)),ST_GEOMFROMTEXT('POINT(25 0)')) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:314
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT('MULTIPOINT((5 0),(15 10),(15 25),(25 0))'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:316
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_elem_horizontal)),ST_GEOMFROMTEXT('MULTIPOINT((15 10),(25 0))'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:318
SELECT ST_EQUALS(ST_INTERSECTION(g,ST_GEOMFROMTEXT(@star_elem_horizontal)),ST_GEOMFROMTEXT('MULTIPOINT((15 10),(25 0))')) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:326
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 30,30 25)'),ST_GEOMFROMTEXT(@star_collection_elems)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:328
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_collection_elems)),ST_GEOMFROMTEXT('MULTIPOINT((5 0),(15 10),(15 25),(25 0))'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:330
SELECT ST_EQUALS(ST_INTERSECTION(g,ST_GEOMFROMTEXT(@star_collection_elems)),ST_GEOMFROMTEXT('MULTIPOINT((5 0),(15 10),(15 25),(25 0))')) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:332
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_collection_multilinestr)),ST_GEOMFROMTEXT('MULTIPOINT((5 0),(15 10),(15 25),(25 0))'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:334
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT('MULTIPOINT(0 0,10 10)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()')),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:336
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT('MULTIPOINT(0 0,10 10)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(0 0)),'
                                                                                              'GEOMETRYCOLLECTION())')),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:342
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_center)),ST_GEOMFROMTEXT('POINT(15 10)'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:344
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT('LINESTRING(15 25,15 10)'),ST_GEOMFROMTEXT('POINT(15 10)')),ST_GEOMFROMTEXT('POINT(15 10)'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:346
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_bottom_left)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:348
SELECT ST_EQUALS(ST_INTERSECTION(g,g2),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY')) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=110 and fid2=105;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:353
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)')),ST_GEOMFROMTEXT('MULTIPOINT((15 10),(15 25))'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:355
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_all_points)),ST_GEOMFROMTEXT('MULTIPOINT((15 10),(15 25))'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:357
SELECT ST_EQUALS(ST_INTERSECTION(g,ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)')),ST_GEOMFROMTEXT('MULTIPOINT((15 10),(15 25))')) FROM gis_geometrycollection WHERE fid=111;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:362
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_top_to_center)),ST_GEOMFROMTEXT('LINESTRING(15 10,15 25)'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:364
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_line_vertical)),ST_GEOMFROMTEXT('LINESTRING(15 25,15 10)'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:366
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_top_to_center_1)),ST_GEOMFROMTEXT('LINESTRING(15 25,15 10)'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:368
SELECT ST_EQUALS(ST_INTERSECTION(g,ST_GEOMFROMTEXT(@star_top_to_center)),ST_GEOMFROMTEXT('LINESTRING(15 10,15 25)')) FROM gis_geometrycollection WHERE fid=111;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:373
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_lines_near_horizontal)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:375
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_lines_near_vertical)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:377
SELECT ST_EQUALS(ST_INTERSECTION(g,ST_GEOMFROMTEXT(@star_lines_near_horizontal)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY')) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:382
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT('POLYGON((11 15,19 15,19 10,11 15))')),ST_GEOMFROMTEXT('LINESTRING(11 15,19 15)'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:384
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_elem_horizontal)),ST_GEOMFROMTEXT('LINESTRING(10 15,20 15)'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:386
SELECT ST_EQUALS(ST_INTERSECTION(g,ST_GEOMFROMTEXT('POLYGON((11 15,19 15,19 10,11 15))')),ST_GEOMFROMTEXT('LINESTRING(11 15,19 15)')) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:391
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT('MULTIPOLYGON(((11 15,19 15,19 25,11 15)))')),ST_GEOMFROMTEXT('LINESTRING(11 15,19 15)'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:393
SELECT ST_EQUALS(ST_INTERSECTION(g,ST_GEOMFROMTEXT('MULTIPOLYGON(((11 15,19 15,19 25,11 15)),((25 0,0 15,25 10,25 0)))')),ST_GEOMFROMTEXT('LINESTRING(11 15,19 15)')) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:398
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems_3)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:400
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()')),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:402
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                                                              'GEOMETRYCOLLECTION(POLYGON((5 5,15 5,15 15,5 5))))')),ST_GEOMFROMTEXT('LINESTRING(5 5,10 10)'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:408
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_top)),ST_GEOMFROMTEXT('POINT(15 25)'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:410
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_center)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:412
SELECT ST_EQUALS(ST_INTERSECTION(g,ST_GEOMFROMTEXT(@star_top)),ST_GEOMFROMTEXT('POINT(15 25)')) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:417
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_bottom_points)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:419
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_all_points)),ST_GEOMFROMTEXT('POINT(15 25)'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:421
SELECT ST_EQUALS(ST_INTERSECTION(g,ST_GEOMFROMTEXT(@star_bottom_points)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY')) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:423
SELECT ST_EQUALS(ST_INTERSECTION(g,g2),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY')) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=114 and fid2=108;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:428
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_vertical)),ST_GEOMFROMTEXT('POINT(15 25)'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:430
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_horizontal)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:432
SELECT ST_EQUALS(ST_INTERSECTION(g,ST_GEOMFROMTEXT(@star_line_vertical)),ST_GEOMFROMTEXT('POINT(15 25)')) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:437
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT('MULTILINESTRING((0 5,15 25,0 15))')),ST_GEOMFROMTEXT('LINESTRING(0 5,15 25)'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:439
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal)),ST_GEOMFROMTEXT('MULTIPOINT((0 5),(5.172413793103448 11.89655172413793),(10 25),(12 25))'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:441
SELECT ST_EQUALS(ST_INTERSECTION(g,ST_GEOMFROMTEXT('MULTILINESTRING((0 5,15 25,0 15))')),ST_GEOMFROMTEXT('LINESTRING(0 5,15 25)')) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:445
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT('MULTILINESTRING((0 0, 1 1), (10 10, 11 11), (20 20, 21 21))'),
ST_GEOMFROMTEXT('MULTILINESTRING((0 0, 1 1), (10 10, 11 11), (20 20, 19 19))')),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(20 20),MULTILINESTRING((0 0,1 1),(10 10,11 11)))'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:451
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT('POINT(15 25)'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:453
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_horizontal)),ST_GEOMFROMTEXT('LINESTRING(5.172413793103448 11.89655172413793,7.5 15)'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:455
SELECT ST_EQUALS(ST_INTERSECTION(g,ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT('POINT(15 25)')) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:460
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT('MULTILINESTRING((0 25,25 0,25 30))'),ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT('LINESTRING(10.714285714285715 14.285714285714286,25 0)'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:465
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT('MULTILINESTRING((0 25,25 0,25 30))'),ST_GEOMFROMTEXT(@star_collection_elems)),ST_GEOMFROMTEXT('MULTILINESTRING((10 15,25 0),(25 11.875,25 15))'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:467
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_collection_elems)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTILINESTRING((4.883720930232558 11.511627906976745,7.5 15)),POINT(15 25))'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:469
SELECT ST_EQUALS(ST_INTERSECTION(g,ST_GEOMFROMTEXT(@star_collection_elems)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTILINESTRING((4.883720930232558 11.511627906976745,7.5 15)),POINT(15 25))')) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:474
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 10),(5 5,15 15))'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()')),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:476
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 10))'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                                                                     'GEOMETRYCOLLECTION(POLYGON((5 5,15 5,15 15,5 5))))')),ST_GEOMFROMTEXT('LINESTRING(5 5,10 10)'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:482
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_center)),ST_GEOMFROMTEXT('POINT(15 10)'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:484
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT('POINT(0 0)')),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:486
SELECT ST_EQUALS(ST_INTERSECTION(g,ST_GEOMFROMTEXT(@star_center)),ST_GEOMFROMTEXT('POINT(15 10)')) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:491
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_all_points)),ST_GEOMFROMTEXT('MULTIPOINT((5 0),(15 10),(15 25),(25 0))'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:493
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT('MULTIPOINT(0 0,30 25)')),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:495
SELECT ST_EQUALS(ST_INTERSECTION(g,ST_GEOMFROMTEXT(@star_all_points)),ST_GEOMFROMTEXT('MULTIPOINT((5 0),(15 10),(15 25),(25 0))')) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:502
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_line_vertical)),ST_GEOMFROMTEXT('LINESTRING(15 5,15 25)'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:504
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_line_horizontal)),ST_GEOMFROMTEXT('LINESTRING(11 15,19 15)'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:506
SELECT ST_EQUALS(ST_INTERSECTION(g,ST_GEOMFROMTEXT(@star_line_vertical)),ST_GEOMFROMTEXT('LINESTRING(15 5,15 25)')) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:508
SELECT ST_EQUALS(ST_INTERSECTION(g,g2),ST_GEOMFROMTEXT('LINESTRING(15 5,15 25)')) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=100 and fid2=111;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:513
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_lines_near_vertical)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTILINESTRING((4.883720930232558 11.511627906976745,7.5 15)),POINT(15 25))'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:515
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal)),ST_GEOMFROMTEXT('LINESTRING(25 0,8.870967741935484 9.67741935483871)'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:517
SELECT ST_EQUALS(ST_INTERSECTION(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTILINESTRING((4.883720930232558 11.511627906976745,7.5 15)),POINT(15 25))')) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:522
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT('POLYGON((15 25,5 0,15 5,25 0,15 25))'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:524
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star)),ST_GEOMFROMTEXT('POLYGON((15 25,5 0,15 5,25 0,15 25))'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:526
SELECT ST_EQUALS(ST_INTERSECTION(g,ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT('POLYGON((15 25,5 0,15 5,25 0,15 25))')) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:534
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_collection_elems)),ST_GEOMFROMTEXT('POLYGON((7 10,5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10))'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:536
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_collection_elems_3)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:538
SELECT ST_EQUALS(ST_INTERSECTION(g,ST_GEOMFROMTEXT(@star_collection_elems)),ST_GEOMFROMTEXT('POLYGON((7 10,5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10))')) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:540
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_collection_multilinestr)),ST_GEOMFROMTEXT('POLYGON((7 10,5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10))'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:542
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT('POLYGON((0 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())')),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:544
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((5 5,15 5,15 15,5 5)))')),ST_GEOMFROMTEXT('POLYGON((10 10,5 5,10 5,10 10))'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:546
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4))'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                                                                                         'POLYGON((4 4,4 6,6 6,6 4,4 4)))')),ST_GEOMFROMTEXT('LINESTRING(4 4,4 6,6 6,6 4,4 4)'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:567
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)),((5 5,5 10,10 10,10 5,5 5)))'),
ST_GEOMFROMTEXT('MULTIPOLYGON(((3 3,3 7,7 7,7 3,3 3)),((9 9,9 15,15 15,15 9,9 9)))')),ST_GEOMFROMTEXT('MULTIPOLYGON(((3 5,3 3,5 3,5 5,3 5)),((5 7,5 5,7 5,7 7,5 7)),((9 10,9 9,10 9,10 10,9 10)))'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:573
SELECT ST_EQUALS(ST_INTERSECTION(g,g2),ST_GEOMFROMTEXT('POLYGON((7 10,5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10))')) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=115 and fid2=115;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:575
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 10,10 0,0 0)))'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())')),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:577
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)))'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((5 5,15 5,15 15,5 5)))')),ST_GEOMFROMTEXT('POLYGON((10 10,5 5,10 5,10 10))'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:579
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)),((4 4,4 6,6 6,6 4,4 4)))'),
ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((4 4,4 6,6 6,6 4,4 4)))')),ST_GEOMFROMTEXT('POLYGON((4 6,4 4,6 4,6 6,4 6))'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:585
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_top)),ST_GEOMFROMTEXT('POINT(15 25)'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:587
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('POINT(30 30)')),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:589
SELECT ST_EQUALS(ST_INTERSECTION(g,ST_GEOMFROMTEXT(@star_top)),ST_GEOMFROMTEXT('POINT(15 25)')) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:594
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_bottom_points)),ST_GEOMFROMTEXT('MULTIPOINT((5 0),(25 0))'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:596
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTIPOINT(30 30,0 35)')),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:598
SELECT ST_EQUALS(ST_INTERSECTION(g,ST_GEOMFROMTEXT(@star_bottom_points)),ST_GEOMFROMTEXT('MULTIPOINT((5 0),(25 0))')) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:603
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_top_to_center)),ST_GEOMFROMTEXT('LINESTRING(15 25,15 10)'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:605
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('LINESTRING(30 30,0 35)')),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:607
SELECT ST_EQUALS(ST_INTERSECTION(g,ST_GEOMFROMTEXT(@star_top_to_center)),ST_GEOMFROMTEXT('LINESTRING(15 25,15 10)')) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:612
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_lines_near_vertical)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTILINESTRING((4.883720930232558 11.511627906976745,7.5 15)),POINT(15 25))'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:614
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTILINESTRING((0 30,30 30,0 35))')),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:616
SELECT ST_EQUALS(ST_INTERSECTION(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTILINESTRING((4.883720930232558 11.511627906976745,7.5 15)),POINT(15 25))')) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:621
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star)),ST_GEOMFROMTEXT('POLYGON((7 10,5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10))'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:623
SELECT ST_EQUALS(ST_INTERSECTION(g,ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT('POLYGON((15 25,5 0,15 5,25 0,15 25))')) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:625
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT('POLYGON((15 25,5 0,15 5,25 0,15 25))'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:627
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('POLYGON((0 0,15 25,35 0,0 0))')),ST_GEOMFROMTEXT('POLYGON((6.3 10.5,7 10,5 0,15 5,25 0,22 10,25.333333333333332 12.083333333333334,23 15,20 15,15 25,10 15,9 15,6.3 10.5))'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:632
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5,0 0)))')),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:634
SELECT ST_EQUALS(ST_INTERSECTION(g,ST_GEOMFROMTEXT(@star_collection_elems)),ST_GEOMFROMTEXT('POLYGON((7 10,5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10))')) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:636
SELECT ST_EQUALS(ST_INTERSECTION(g,g2),ST_GEOMFROMTEXT('POLYGON((7 10,5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10))')) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=115 and fid2=215;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:638
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0),LINESTRING(3 3,6 6))'),
ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)),((5 5,5 10,10 10,10 5,5 5)))')),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0),MULTILINESTRING((3 3,5 5),(5 5,6 6)))'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:644
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_collection_elems_3)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:646
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_collection_multilinestr),ST_GEOMFROMTEXT(@star_collection_elems)),ST_GEOMFROMTEXT('POLYGON((7 10,5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10))'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:648
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_collection_elems)),ST_GEOMFROMTEXT('POLYGON((7 10,5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10))'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:650
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0),LINESTRING(1 1,2 2))'),
ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0),POINT(5 5))')),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:653
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(2 2),POLYGON((0 0,0 5,5 5,5 0,0 0)))'),
ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOINT(0 0,5 5))')),ST_GEOMFROMTEXT('MULTIPOINT((0 0),(5 5))'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:656
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'),
ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())))')),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:659
SELECT ST_EQUALS(ST_INTERSECTION(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'),
ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(1 1), GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())))')),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:665
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_top,0),ST_GEOMFROMTEXT(@star_center,0)));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:667
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_top,4145),ST_GEOMFROMTEXT(@star_center,4145)));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:669
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_top,2000),ST_GEOMFROMTEXT(@star_center,2000)));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:671
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_top,4135),ST_GEOMFROMTEXT(@star_center,4135)));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:674
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_top,-1),ST_GEOMFROMTEXT(@star_center,-1)));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:677
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_top,-1024),ST_GEOMFROMTEXT(@star_center,-1024)));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:680
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_top,4294967295000),ST_GEOMFROMTEXT(@star_center,4294967295000)));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:686
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_center,4326)));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:689
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_top,4145),ST_GEOMFROMTEXT(@star_center,4326)));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:696
SELECT ST_ASTEXT(ST_INTERSECTION(NULL,ST_GEOMFROMTEXT(@star_top)));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:699
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_of_elems),NULL));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:702
SELECT ST_ASTEXT(ST_INTERSECTION(g,NULL)) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:704
SELECT ST_ASTEXT(ST_INTERSECTION(NULL,NULL));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:707
SELECT ST_ASTEXT(ST_INTERSECTION(fid,NULL)) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:711
SELECT ST_ASTEXT(ST_INTERSECTION(fid,ST_GEOMFROMTEXT(@star_top))) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:715
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_of_elems),fid)) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:718
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(a 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:721
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(! 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:724
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT('POINT('!' 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:727
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(12,34 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:730
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT('LINESTRING(a 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:733
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT('LINESTRING(0 0,! 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:736
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT('LINESTRING('!' 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:739
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT('LINESTRING(12,34 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:742
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT('POLYGON((a 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:745
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT('POLYGON((0 0,! 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:748
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT('POLYGON(('!' 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:751
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:754
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:757
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT('POLYGON((0 0,10 10,0 0))'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,0 10,10 10,0 0))')));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:760
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT('MULTILINESTRING((34 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 10,0 0)))')));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:763
SELECT ST_ASTEXT(ST_INTERSECTION(,));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:767
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_of_elems),));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:770
SELECT ST_ASTEXT(ST_INTERSECTION(,ST_GEOMFROMTEXT(@star_top)));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:772
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_collection_elems)));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:778
CREATE TABLE t1 (pk INT PRIMARY KEY, g GEOMETRY NOT NULL);
--#
-- source: suite/gis/t/spatial_operators_intersection.test:780
INSERT INTO t1 VALUES (1, ST_GEOMFROMTEXT('POINT(1 1)'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:781
INSERT INTO t1 VALUES (2, ST_GEOMFROMTEXT('LINESTRING(1 1, 2 2)'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:782
INSERT INTO t1 VALUES (3, ST_GEOMFROMTEXT(
  'POLYGON((0 0, 1 0, 1 1, 0 1, 0 0))'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:784
INSERT INTO t1 VALUES (4, ST_GEOMFROMTEXT(
  'POLYGON((0 0, 10 0, 10 10, 0 10, 0 0), (4 4, 4 6, 6 6, 6 4, 4 4))'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:786
INSERT INTO t1 VALUES (5, ST_GEOMFROMTEXT('MULTIPOINT(1 1, 2 2)'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:787
INSERT INTO t1 VALUES (6, ST_GEOMFROMTEXT('MULTILINESTRING((1 1, 2 2),'
  '(3 3, 4 4))'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:789
INSERT INTO t1 VALUES (7, ST_GEOMFROMTEXT(
  'MULTIPOLYGON(((0 0, 1 0, 1 1, 0 1, 0 0)),((5 5, 10 5, 10 10, 5 10, 5 5)))'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:791
INSERT INTO t1 VALUES (8, ST_GEOMFROMTEXT(
  'MULTIPOLYGON(((0 0, 1 0, 1 1, 0 1, 0 0)), ((5 5, 10 5, 10 10, 5 10, 5 5), '
  '(6 6, 6 7, 7 7, 7 6, 6 6)))'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:794
INSERT INTO t1 VALUES (9, ST_GEOMFROMTEXT(
  'MULTIPOLYGON(((0 0, 1 0, 1 1, 0 1, 0 0)), ((1 1, 10 1, 10 10, 1 10, 1 1), '
  '(4 4, 4 6, 6 6, 6 4, 4 4)))'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:797
INSERT INTO t1 VALUES (10, ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(1 1))'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:798
INSERT INTO t1 VALUES (11, ST_GEOMFROMTEXT(
  'GEOMETRYCOLLECTION(LINESTRING(1 1, 2 2))'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:800
INSERT INTO t1 VALUES (12, ST_GEOMFROMTEXT(
  'GEOMETRYCOLLECTION(POLYGON((0 0, 1 0, 1 1, 0 1, 0 0)))'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:802
INSERT INTO t1 VALUES (13, ST_GEOMFROMTEXT(
  'GEOMETRYCOLLECTION(POLYGON((0 0, 10 0, 10 10, 0 10, 0 0), '
  '(4 4, 4 6, 6 6, 6 4, 4 4)))'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:805
INSERT INTO t1 VALUES (14, ST_GEOMFROMTEXT(
  'GEOMETRYCOLLECTION(MULTIPOINT(1 1, 2 2))'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:807
INSERT INTO t1 VALUES (15, ST_GEOMFROMTEXT(
  'GEOMETRYCOLLECTION(MULTILINESTRING((1 1, 2 2), (3 3, 4 4)))'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:809
INSERT INTO t1 VALUES (16, ST_GEOMFROMTEXT(
  'GEOMETRYCOLLECTION(MULTIPOLYGON(((0 0, 1 0, 1 1, 0 1, 0 0)), '
  '((5 5, 10 5, 10 10, 5 10, 5 5))))'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:812
INSERT INTO t1 VALUES (17, ST_GEOMFROMTEXT(
  'GEOMETRYCOLLECTION(MULTIPOLYGON(((0 0, 1 0, 1 1, 0 1, 0 0)), '
  '((5 5, 10 5, 10 10, 5 10, 5 5), (6 6, 6 7, 7 7, 7 6, 6 6))))'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:815
INSERT INTO t1 VALUES (18, ST_GEOMFROMTEXT(
  'GEOMETRYCOLLECTION(MULTIPOLYGON(((0 0, 1 0, 1 1, 0 1, 0 0)), '
  '((1 1, 10 1, 10 10, 1 10, 1 1), (4 4, 4 6, 6 6, 6 4, 4 4))))'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:818
INSERT INTO t1 VALUES (19, ST_GEOMFROMTEXT(
  'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(1 1, 2 2),'
  'POLYGON((0 0, 1 0, 1 1, 0 1, 0 0)),'
  'POLYGON((0 0, 10 0, 10 10, 0 10, 0 0), (4 4, 4 6, 6 6, 6 4, 4 4)),'
  'MULTIPOINT(1 1, 2 2),MULTILINESTRING((1 1, 2 2), (3 3, 4 4)),'
  'MULTIPOLYGON(((0 0, 1 0, 1 1, 0 1, 0 0)), ((5 5, 10 5, 10 10, 5 10, 5 5))),'
  'MULTIPOLYGON(((0 0, 1 0, 1 1, 0 1, 0 0)), ((5 5, 10 5, 10 10, 5 10, 5 5), '
  '(6 6, 7 6, 7 7, 6 7, 6 6))))'));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:826
INSERT INTO t1 VALUES(20,
  GEOMETRYCOLLECTION(POINT(1,1),LINESTRING(POINT(1,1),POINT(2,2)),
  POLYGON(LINESTRING(POINT(0,0),POINT(1,0),POINT(1,1),POINT(0,1),POINT(0,0))),
  POLYGON(LINESTRING(POINT(0,0),POINT(10,0),POINT(10,10),POINT(0,10),
  POINT(0,0)),LINESTRING(POINT(4,4),POINT(6,4),POINT(6,6),POINT(4,6),
  POINT(4,4))),MULTIPOINT(POINT(1,1),POINT(2,2)),
  MULTILINESTRING(LINESTRING(POINT(1,1),POINT(2,2)),LINESTRING(POINT(3,3),
  POINT(4,4))),MULTIPOLYGON(POLYGON(LINESTRING(POINT(0,0),POINT(1,0),POINT(1,1),
  POINT(0,1),POINT(0,0))),POLYGON(LINESTRING(POINT(5,5),POINT(10,5),
  POINT(10,10),POINT(5,10),POINT(5,5)))),
  MULTIPOLYGON(POLYGON(LINESTRING(POINT(0,0),POINT(1,0),POINT(1,1),POINT(0,1),
  POINT(0,0))),POLYGON(LINESTRING(POINT(5,5),POINT(10,5),POINT(10,10),
  POINT(5,10),POINT(5,5)),LINESTRING(POINT(6,6),POINT(6,7),POINT(7,7),
  POINT(7,6),POINT(6,6)))),GEOMETRYCOLLECTION(POINT(1,1)),
  GEOMETRYCOLLECTION(LINESTRING(POINT(1,1),POINT(2,2))),
  GEOMETRYCOLLECTION(POLYGON(LINESTRING(POINT(0,0),POINT(1,0),POINT(1,1),
  POINT(0,1),POINT(0,0)))),GEOMETRYCOLLECTION(POLYGON(LINESTRING(POINT(0,0),
  POINT(10,0),POINT(10,10),POINT(0,10),POINT(0,0)),LINESTRING(POINT(4,4),
  POINT(4,6),POINT(6,6),POINT(6,6),POINT(4,4)))),
  GEOMETRYCOLLECTION(MULTIPOINT(POINT(1,1),POINT(2,2))),
  GEOMETRYCOLLECTION(MULTILINESTRING(LINESTRING(POINT(1,1),POINT(2,2)),
  LINESTRING(POINT(3,3),POINT(4,4)))),
  GEOMETRYCOLLECTION(MULTIPOLYGON(POLYGON(LINESTRING(POINT(0,0),POINT(1,0),
  POINT(1,1),POINT(0,1),POINT(0,0))),POLYGON(LINESTRING(POINT(5,5),POINT(10,5),
  POINT(10,10),POINT(5,10),POINT(5,5))))),
  GEOMETRYCOLLECTION(MULTIPOLYGON(POLYGON(LINESTRING(POINT(0,0),POINT(1,0),
  POINT(1,1),POINT(0,1),POINT(0,0))),POLYGON(LINESTRING(POINT(5,5),POINT(10,5),
  POINT(10,10),POINT(5,10),POINT(5,5)),LINESTRING(POINT(6,6),POINT(6,7),
  POINT(7,7),POINT(7,6),POINT(6,6)))))));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:855
INSERT INTO t1 VALUES (21,
  GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(1,1)),
  GEOMETRYCOLLECTION(LINESTRING(POINT(1,1),POINT(2,2))),
  GEOMETRYCOLLECTION(POLYGON(LINESTRING(POINT(1,1), POINT(10,1), POINT(10,10),
  POINT(1,10), POINT(1,1)), LINESTRING(POINT(4,4),POINT(4,6),POINT(6,6),
  POINT(6,4),POINT(4,4))))));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:862
CREATE TABLE intersection_results (pk INT PRIMARY KEY AUTO_INCREMENT, g GEOMETRY NOT NULL);
--#
-- source: suite/gis/t/spatial_operators_intersection.test:1308
CREATE TABLE intersection (pk INT PRIMARY KEY AUTO_INCREMENT, g GEOMETRY NOT NULL);
--#
-- source: suite/gis/t/spatial_operators_intersection.test:1310
INSERT INTO intersection SELECT 0, ST_INTERSECTION(a.g, b.g) FROM t1 AS a JOIN t1 AS b ORDER BY a.pk, b.pk;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:1312
SELECT SUM(ST_EQUALS(a.g, b.g)) FROM intersection AS a, intersection_results AS b WHERE a.pk = b.pk;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:1318
DROP TABLE intersection;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:1319
DROP TABLE intersection_results;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:1327
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT('POLYGON((6 7,18
14,-8 1,0 0,18 -8,6 7),(6 0,-4 3,5 3,6 0))'),
ST_GEOMFROMTEXT('MULTIPOLYGON(((2 3,-3 5,-10 -1,2 3)))')));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:1336
SELECT ST_ASTEXT(ST_INTERSECTION(
  ST_GEOMFROMTEXT('POINT(0 0)', 0),
  ST_GEOMFROMTEXT('POINT(0 0)', 0)
));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:1342
SELECT ST_ASTEXT(ST_INTERSECTION(
  ST_GEOMFROMTEXT('POINT(0 0)', 2000),
  ST_GEOMFROMTEXT('POINT(0 0)', 2000)
));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:1348
SELECT ST_ASTEXT(ST_INTERSECTION(
  ST_GEOMFROMTEXT('POINT(0 0)', 4326),
  ST_GEOMFROMTEXT('POINT(0 0)', 4326)
));
--#
-- source: suite/gis/t/spatial_operators_intersection.test:1358
SELECT ST_SRID(ST_Intersection(
  ST_GeomFromText('LINESTRING(0 0, 10 10)', 2000),
  ST_GeomFromText('POINT(5 5)', 2000)
)) AS result;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:1363
SELECT ST_SRID(ST_Intersection(
  ST_GeomFromText('LINESTRING(0 0, 10 10)', 2000),
  ST_GeomFromText('LINESTRING(5 5, 15 15)', 2000)
)) AS result;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:1368
SELECT ST_SRID(ST_Intersection(
  ST_GeomFromText('LINESTRING(0 0,10 10)', 2000),
  ST_GeomFromText('POLYGON((20 20,20 25,25 25,25 20,20 20))', 2000)
)) AS result;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:1373
SELECT ST_SRID(ST_Intersection(
  ST_GeomFromText('LINESTRING(0 0, 10 10)', 2000),
  ST_GeomFromText('MULTIPOINT(5 5, 15 15)', 2000)
)) AS result;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:1378
SELECT ST_SRID(ST_Intersection(
  ST_GeomFromText('LINESTRING(0 0,10 10)', 2000),
  ST_GeomFromText('MULTILINESTRING((-5 -5,0 0),(0 0,10 10))', 2000)
)) AS result;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:1383
SELECT ST_SRID(ST_Intersection(
  ST_GeomFromText('LINESTRING(0 0,10 10)', 2000),
  ST_GeomFromText('MULTIPOLYGON(((20 20,20 25,25 25,25 20,20 20)))', 2000)
)) AS result;
--#
-- source: suite/gis/t/spatial_operators_intersection.test:1388
SELECT ST_SRID(ST_Intersection(
  ST_GeomFromText('LINESTRING(0 0, 10 10)', 2000),
  ST_GeomFromText('GEOMETRYCOLLECTION(POLYGON((0 0,0 1,1 1,0 0)))', 2000)
)) AS result;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:213
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_center),ST_GEOMFROMTEXT(@star_center)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:214
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_center)),ST_GEOMFROMTEXT('MULTIPOINT((15 10),(15 25))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:215
SELECT ST_EQUALS(ST_SYMDIFFERENCE(g,ST_GEOMFROMTEXT(@star_center)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY')) FROM gis_geometrycollection WHERE fid=105;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:219
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_bottom_left),ST_GEOMFROMTEXT(@star_bottom_points)),ST_GEOMFROMTEXT('POINT(25 0)'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:220
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_center),ST_GEOMFROMTEXT(@star_bottom_points)),ST_GEOMFROMTEXT('MULTIPOINT((5 0),(15 10),(25 0))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:221
SELECT ST_EQUALS(ST_SYMDIFFERENCE(g,ST_GEOMFROMTEXT(@star_bottom_points)),ST_GEOMFROMTEXT('POINT(25 0)')) FROM gis_geometrycollection WHERE fid=106;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:225
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_top_to_center)),ST_GEOMFROMTEXT('LINESTRING(15 25,15 10)'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:226
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_bottom_left),ST_GEOMFROMTEXT(@star_top_to_center)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(15 25,15 10),POINT(5 0))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:227
SELECT ST_EQUALS(ST_SYMDIFFERENCE(g,ST_GEOMFROMTEXT(@star_top_to_center)),ST_GEOMFROMTEXT('LINESTRING(15 25,15 10)')) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:231
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_lines_near_vertical)),ST_GEOMFROMTEXT('LINESTRING(0 5,15 25,0 25)'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:232
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_center),ST_GEOMFROMTEXT(@star_lines_near_vertical)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTILINESTRING((0 5,15 25,0 25)),POINT(15 10))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:233
SELECT ST_EQUALS(ST_SYMDIFFERENCE(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)),ST_GEOMFROMTEXT('LINESTRING(0 5,15 25,0 25)')) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:237
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star)),ST_GEOMFROMTEXT('POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:238
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_top_3),ST_GEOMFROMTEXT(@star)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0)),POINT(75 25))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:239
SELECT ST_EQUALS(ST_SYMDIFFERENCE(g,ST_GEOMFROMTEXT(@star)),ST_GEOMFROMTEXT('POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0))')) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:246
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_collection_elems)),ST_GEOMFROMTEXT('POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:247
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_top_3),ST_GEOMFROMTEXT(@star_collection_elems)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0)),POINT(75 25))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:248
SELECT ST_EQUALS(ST_SYMDIFFERENCE(g,ST_GEOMFROMTEXT(@star_collection_elems)),ST_GEOMFROMTEXT('POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0))')) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:249
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_collection_multilinestr)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0)),MULTILINESTRING((0 15,15 30,6 15),(4.2 12,0 5)))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:250
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()')),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:251
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(),GEOMETRYCOLLECTION())')),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:255
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_top)),ST_GEOMFROMTEXT('MULTIPOINT((5 0),(15 10),(25 0))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:256
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_center)),ST_GEOMFROMTEXT('MULTIPOINT((5 0),(15 10),(25 0))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:257
SELECT ST_EQUALS(ST_SYMDIFFERENCE(g,ST_GEOMFROMTEXT(@star_bottom_left)),ST_GEOMFROMTEXT('POINT(25 0)')) FROM gis_geometrycollection WHERE fid=108;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:261
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_bottom_points)),ST_GEOMFROMTEXT('MULTIPOINT((15 10),(15 25))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:262
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_all_points)),ST_GEOMFROMTEXT('MULTIPOINT((15 10),(15 25))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:263
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_all_points_1)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:264
SELECT ST_EQUALS(ST_SYMDIFFERENCE(g,ST_GEOMFROMTEXT(@star_all_points)),ST_GEOMFROMTEXT('MULTIPOINT((15 10),(15 25))')) FROM gis_geometrycollection WHERE fid=108;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:268
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_top_to_center)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(15 25,15 10),POINT(5 0),POINT(25 0))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:270
SELECT ST_EQUALS(ST_SYMDIFFERENCE(g,ST_GEOMFROMTEXT(@star_top_to_center)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(15 25,15 10),POINT(5 0),POINT(25 0))')) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:274
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_lines_near_vertical)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTILINESTRING((0 5,15 25,0 25)),POINT(5 0),POINT(15 10),POINT(25 0))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:275
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_lines_near_horizontal)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTILINESTRING((25 0,0 15,15 30,0 5)),POINT(5 0),POINT(15 10),POINT(15 25))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:276
SELECT ST_EQUALS(ST_SYMDIFFERENCE(g,ST_GEOMFROMTEXT(@star_lines_near_horizontal)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTILINESTRING((25 0,0 15,15 30,0 5)),POINT(5 0),POINT(15 10),POINT(15 25))')) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:280
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT('POLYGON((5 0,15 5,25 0,15 25,5 0))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:281
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_elem_horizontal)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((25 0,22 10,30 15,0 15,25 0)),POINT(5 0),POINT(15 25))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:282
SELECT ST_EQUALS(ST_SYMDIFFERENCE(g,ST_GEOMFROMTEXT(@star_elem_horizontal)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((25 0,22 10,30 15,0 15,25 0)),POINT(5 0),POINT(15 25))')) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:289
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 30,30 25)'),ST_GEOMFROMTEXT(@star_collection_elems)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0)),POINT(0 0),POINT(0 30),POINT(30 25))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:290
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_collection_elems)),ST_GEOMFROMTEXT('POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:291
SELECT ST_EQUALS(ST_SYMDIFFERENCE(g,ST_GEOMFROMTEXT(@star_collection_elems)),ST_GEOMFROMTEXT('POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0))')) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:292
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_collection_multilinestr)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0)),MULTILINESTRING((0 15,15 30,6 15),(4.2 12,0 5)))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:293
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('MULTIPOINT(0 0)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()')),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:294
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('MULTIPOINT(0 0,1 1)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()')),ST_GEOMFROMTEXT('MULTIPOINT((0 0),(1 1))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:295
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('MULTIPOINT(0 0,1 1)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(),GEOMETRYCOLLECTION())')),ST_GEOMFROMTEXT('MULTIPOINT((0 0),(1 1))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:299
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_center)),ST_GEOMFROMTEXT('LINESTRING(15 25,15 10)'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:300
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('LINESTRING(15 25,15 10)'),ST_GEOMFROMTEXT('POINT(15 10)')),ST_GEOMFROMTEXT('LINESTRING(15 25,15 10)'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:301
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_bottom_left)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(15 25,15 10),POINT(5 0))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:302
SELECT ST_EQUALS(ST_SYMDIFFERENCE(g,g2),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(10 15,20 15),POINT(15 10))')) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=110 and fid2=105;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:306
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)')),ST_GEOMFROMTEXT('LINESTRING(15 5,15 25)'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:307
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_all_points)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(15 5,15 25),POINT(5 0),POINT(25 0))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:308
SELECT ST_EQUALS(ST_SYMDIFFERENCE(g,ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)')),ST_GEOMFROMTEXT('LINESTRING(15 5,15 25)')) FROM gis_geometrycollection WHERE fid=111;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:312
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_top_to_center)),ST_GEOMFROMTEXT('LINESTRING(15 5,15 10)'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:313
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_line_vertical)),ST_GEOMFROMTEXT('LINESTRING(15 5,15 10)'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:314
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_top_to_center_1)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:315
SELECT ST_EQUALS(ST_SYMDIFFERENCE(g,ST_GEOMFROMTEXT(@star_top_to_center)),ST_GEOMFROMTEXT('LINESTRING(15 5,15 10)')) FROM gis_geometrycollection WHERE fid=111;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:319
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_lines_near_horizontal)),ST_GEOMFROMTEXT('MULTILINESTRING((10 15,20 15),(25 0,0 15,15 30,0 5))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:320
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_lines_near_vertical)),ST_GEOMFROMTEXT('MULTILINESTRING((10 15,20 15),(0 5,15 25,0 25))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:321
SELECT ST_EQUALS(ST_SYMDIFFERENCE(g,ST_GEOMFROMTEXT(@star_lines_near_horizontal)),ST_GEOMFROMTEXT('MULTILINESTRING((10 15,20 15),(25 0,0 15,15 30,0 5))')) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:322
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('LINESTRING(0 0, 1 1)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0, 1 1))')),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:326
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT('POLYGON((11 15,19 15,19 10,11 15))')),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((11 15,19 10,19 15,11 15)),MULTILINESTRING((10 15,11 15),(19 15,20 15)))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:327
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_elem_horizontal)),ST_GEOMFROMTEXT('POLYGON((25 0,22 10,30 15,0 15,25 0))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:328
SELECT ST_EQUALS(ST_SYMDIFFERENCE(g,ST_GEOMFROMTEXT('POLYGON((11 15,19 15,19 25,11 15))')),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((11 15,19 15,19 25,11 15)),MULTILINESTRING((10 15,11 15),(19 15,20 15)))')) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:332
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT('MULTIPOLYGON(((11 15,19 15,19 25,11 15)))')),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((11 15,19 15,19 25,11 15)),MULTILINESTRING((10 15,11 15),(19 15,20 15)))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:333
SELECT ST_EQUALS(ST_SYMDIFFERENCE(g,ST_GEOMFROMTEXT('MULTIPOLYGON(((11 15,19 15,19 25,11 15)),((25 0,0 15,25 10,25 0)))')),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOLYGON(((11 15,19 15,19 25,11 15)),((25 0,25 10,0 15,25 0))),MULTILINESTRING((10 15,11 15),(19 15,20 15)))')) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:337
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems)),ST_GEOMFROMTEXT('POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:338
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems_3)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((65 0,75 5,85 0,82 10,90 15,80 15,75 25,70 15,60 15,67 10,65 0)),LINESTRING(10 15,20 15))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:339
SELECT ST_EQUALS(ST_SYMDIFFERENCE(g,ST_GEOMFROMTEXT(@star_collection_elems)),ST_GEOMFROMTEXT('POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0))')) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:340
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_multilinestr)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0)),MULTILINESTRING((0 15,15 30,6 15),(4.2 12,0 5)))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:341
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('LINESTRING(0 0,1 1)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()')),ST_GEOMFROMTEXT('LINESTRING(0 0,1 1)'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:342
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('LINESTRING(0 0,1 1)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(),GEOMETRYCOLLECTION())')),ST_GEOMFROMTEXT('LINESTRING(0 0,1 1)'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:346
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_top)),ST_GEOMFROMTEXT('LINESTRING(0 5,15 25,0 25)'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:347
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_center)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTILINESTRING((0 5,15 25,0 25)),POINT(15 10))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:348
SELECT ST_EQUALS(ST_SYMDIFFERENCE(g,ST_GEOMFROMTEXT(@star_top)),ST_GEOMFROMTEXT('LINESTRING(0 5,15 25,0 25)')) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:352
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_bottom_points)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTILINESTRING((0 5,15 25,0 25)),POINT(5 0),POINT(25 0))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:353
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_all_points)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTILINESTRING((0 5,15 25,0 25)),POINT(5 0),POINT(15 10),POINT(25 0))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:354
SELECT ST_EQUALS(ST_SYMDIFFERENCE(g,ST_GEOMFROMTEXT(@star_bottom_points)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTILINESTRING((0 5,15 25,0 25)),POINT(5 0),POINT(25 0))')) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:355
SELECT ST_EQUALS(ST_SYMDIFFERENCE(g,g2),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTILINESTRING((0 5,15 25,0 25)),POINT(5 0),POINT(25 0))')) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=114 and fid2=108;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:359
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_vertical)),ST_GEOMFROMTEXT('MULTILINESTRING((15 5,15 25),(0 5,15 25,0 25))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:360
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_horizontal)),ST_GEOMFROMTEXT('MULTILINESTRING((10 15,20 15),(0 5,15 25,0 25))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:361
SELECT ST_EQUALS(ST_SYMDIFFERENCE(g,ST_GEOMFROMTEXT(@star_line_vertical)),ST_GEOMFROMTEXT('MULTILINESTRING((15 5,15 25),(0 5,15 25,0 25))')) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:365
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT('MULTILINESTRING((0 5,15 25,0 15))')),ST_GEOMFROMTEXT('MULTILINESTRING((15 25,0 25),(15 25,0 15))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:366
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal)),ST_GEOMFROMTEXT('MULTILINESTRING((0 5,15 25,0 25),(25 0,0 15,15 30,0 5))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:367
SELECT ST_EQUALS(ST_SYMDIFFERENCE(g,ST_GEOMFROMTEXT('MULTILINESTRING((0 5,15 25,0 15))')),ST_GEOMFROMTEXT('MULTILINESTRING((15 25,0 25),(15 25,0 15))')) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:372
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((5 0,15 5,25 0,15 25,5 0)),LINESTRING(0 5,15 25,0 25))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:373
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_horizontal)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((25 0,22 10,30 15,0 15,25 0)),MULTILINESTRING((0 5,5.172413793103448 11.89655172413793),(7.5 15,15 25,0 25)))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:374
SELECT ST_EQUALS(ST_SYMDIFFERENCE(g,ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((5 0,15 5,25 0,15 25,5 0)),LINESTRING(0 5,15 25,0 25))')) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:378
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('MULTILINESTRING((0 25,25 0,25 30))'),ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((5 0,15 5,25 0,15 25,5 0)),MULTILINESTRING((0 25,10.714285714285715 14.285714285714286),(25 0,25 30)))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:382
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_lines_near_horizontal),ST_GEOMFROMTEXT(@star_collection_multilinestr)),ST_GEOMFROMTEXT('POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:383
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,1 1),(2 2,3 3))'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()')),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,1 1),(2 2,3 3))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:384
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,1 1,2 2))'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                                                                        'GEOMETRYCOLLECTION(),GEOMETRYCOLLECTION())')),ST_GEOMFROMTEXT('LINESTRING(0 0,1 1,2 2)'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:389
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_center)),ST_GEOMFROMTEXT('POLYGON((5 0,7 10,0 15,10 15,15 25,20 15,30 15,22 10,25 0,15 5,5 0))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:390
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT('POINT(0 0)')),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((5 0,15 5,25 0,15 25,5 0)),POINT(0 0))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:391
SELECT ST_EQUALS(ST_SYMDIFFERENCE(g,ST_GEOMFROMTEXT(@star_center)),ST_GEOMFROMTEXT('POLYGON((5 0,7 10,0 15,10 15,15 25,20 15,30 15,22 10,25 0,15 5,5 0))')) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:395
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_all_points)),ST_GEOMFROMTEXT('POLYGON((5 0,7 10,0 15,10 15,15 25,20 15,30 15,22 10,25 0,15 5,5 0))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:396
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT('MULTIPOINT(0 0,30 25)')),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((5 0,15 25,25 0,15 5,5 0)),POINT(0 0),POINT(30 25))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:397
SELECT ST_EQUALS(ST_SYMDIFFERENCE(g,ST_GEOMFROMTEXT(@star_all_points)),ST_GEOMFROMTEXT('POLYGON((5 0,7 10,0 15,10 15,15 25,20 15,30 15,22 10,25 0,15 5,5 0))')) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:402
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_line_vertical)),ST_GEOMFROMTEXT('POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:403
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_line_horizontal)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((5 0,15 5,25 0,15 25,5 0)),MULTILINESTRING((10 15,11 15),(19 15,20 15)))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:404
SELECT ST_EQUALS(ST_SYMDIFFERENCE(g,ST_GEOMFROMTEXT(@star_line_vertical)),ST_GEOMFROMTEXT('POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0))')) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:405
SELECT ST_EQUALS(ST_SYMDIFFERENCE(g,g2),ST_GEOMFROMTEXT('POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0))')) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=100 and fid2=111;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:409
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_lines_near_vertical)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0)),MULTILINESTRING((0 5,4.883720930232558 11.511627906976745),(7.5 15,15 25,0 25)))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:410
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((5 0,15 5,25 0,15 25,5 0)),LINESTRING(8.870967741935484 9.67741935483871,0 15,15 30,0 5))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:411
SELECT ST_EQUALS(ST_SYMDIFFERENCE(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0)),MULTILINESTRING((0 5,4.883720930232558 11.511627906976745),(7.5 15,15 25,0 25)))')) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:415
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT('MULTIPOLYGON(((15 25,25 0,22 10,30 15,20 15,15 25)),((15 25,10 15,0 15,7 10,5 0,15 25)))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:416
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_3),ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT('MULTIPOLYGON(((65 0,75 5,85 0,82 10,90 15,80 15,75 25,70 15,60 15,67 10,65 0)),((5 0,15 5,25 0,15 25,5 0)))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:417
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star)),ST_GEOMFROMTEXT('MULTIPOLYGON(((15 25,25 0,22 10,30 15,20 15,15 25)),((15 25,10 15,0 15,7 10,5 0,15 25)))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:418
SELECT ST_EQUALS(ST_SYMDIFFERENCE(g,ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT('MULTIPOLYGON(((15 25,25 0,22 10,30 15,20 15,15 25)),((15 25,10 15,0 15,7 10,5 0,15 25)))')) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:425
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_collection_elems_3)),ST_GEOMFROMTEXT('MULTIPOLYGON(((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0)),((65 0,75 5,85 0,82 10,90 15,80 15,75 25,70 15,60 15,67 10,65 0)))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:426
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('POLYGON((0 0,2 2,3 0,0 0))'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()')),ST_GEOMFROMTEXT('POLYGON((0 0,2 2,3 0,0 0))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:427
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('POLYGON((0 0,0 5,5 5,5 0,0 0),(2 2,2 3,3 3,3 2,2 2))'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                                                                                      'GEOMETRYCOLLECTION())')),ST_GEOMFROMTEXT('POLYGON((0 0,0 5,5 5,5 0,0 0),(2 2,2 3,3 3,3 2,2 2))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:447
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)),((5 5,5 10,10 10,10 0,5 5)))'),
ST_GEOMFROMTEXT('MULTIPOLYGON(((3 3,3 7,7 7,7 3,3 3)),((9 9,9 15,15 15,15 9,9 9)))')),ST_GEOMFROMTEXT('MULTIPOLYGON(((5 3,3 3,3 5,0 5,0 0,5 0,5 3)),((5 3,7 3,5 5,5 3)),((3 5,5 5,5 7,3 7,3 5)),((9 10,5 10,5 7,7 7,7 3,10 0,10 9,9 9,9 10)),((9 10,10 10,10 9,15 9,15 15,9 15,9 10)))
'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:453
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,2 2,3 0,0 0)))'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()')),ST_GEOMFROMTEXT('POLYGON((0 0,2 2,3 0,0 0))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:454
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0),(2 2,2 3,3 3,3 2,2 2)),((5 5,5 7,7 7,7 5,5 5)))'),
ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())')),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0),(2 2,2 3,3 3,3 2,2 2)),((5 5,5 7,7 7,7 5,5 5)))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:459
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_top)),ST_GEOMFROMTEXT('POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:460
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('POINT(30 30)')),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0)),POINT(30 30))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:461
SELECT ST_EQUALS(ST_SYMDIFFERENCE(g,ST_GEOMFROMTEXT(@star_top)),ST_GEOMFROMTEXT('POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0))')) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:465
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_bottom_points)),ST_GEOMFROMTEXT('POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:466
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTIPOINT(30 30,0 35)')),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0)),POINT(0 35),POINT(30 30))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:467
SELECT ST_EQUALS(ST_SYMDIFFERENCE(g,ST_GEOMFROMTEXT(@star_bottom_points)),ST_GEOMFROMTEXT('POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0))')) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:471
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_top_to_center)),ST_GEOMFROMTEXT('POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:472
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('LINESTRING(30 30,0 35)')),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0)),LINESTRING(30 30,0 35))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:473
SELECT ST_EQUALS(ST_SYMDIFFERENCE(g,ST_GEOMFROMTEXT(@star_top_to_center)),ST_GEOMFROMTEXT('POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0))')) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:480
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('POLYGON((0 0,0 5,5 5,5 0,0 0))')),ST_GEOMFROMTEXT('MULTIPOLYGON(((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0)),((5 0,5 5,0 5,0 0,5 0)))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:481
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT('MULTIPOLYGON(((15 25,25 0,22 10,30 15,20 15,15 25)),((15 25,10 15,0 15,7 10,5 0,15 25)))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:482
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:483
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('POLYGON((0 0,15 25,35 0,0 0))')),ST_GEOMFROMTEXT('MULTIPOLYGON(((6.3 10.5,0 0,5 0,7 10,6.3 10.5)),((6.3 10.5,9 15,0 15,6.3 10.5)),((23 15,15 25,20 15,23 15)),((23 15,25.333333333333332 12.083333333333334,30 15,23 15)),((9 15,10 15,15 25,9 15)),((25.333333333333332 12.083333333333334,22 10,25 0,35 0,25.333333333333332 12.083333333333334)),((5 0,25 0,15 5,5 0)))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:484
SELECT ST_EQUALS(ST_SYMDIFFERENCE(g,ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT('MULTIPOLYGON(((15 25,25 0,22 10,30 15,20 15,15 25)),((15 25,10 15,0 15,7 10,5 0,15 25)))')) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:485
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0),LINESTRING(2 2,5 5))'),
ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4))')),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4)),LINESTRING(4 4,5 5))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:490
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)))')),ST_GEOMFROMTEXT('MULTIPOLYGON(((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0)),((5 0,5 5,0 5,0 0,5 0)))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:491
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0),LINESTRING(2 2,4 4))'),
ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)),((5 5,5 10,10 10,10 5,5 5)))')),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,5 0,5 5,0 5,0 0)),((5 5,10 5,10 10,5 10,5 5)))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:496
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_collection_elems_3)),ST_GEOMFROMTEXT('MULTIPOLYGON(((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0)),((65 0,75 5,85 0,82 10,90 15,80 15,75 25,70 15,60 15,67 10,65 0)))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:497
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_collection_elems)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:498
SELECT ST_EQUALS(ST_SYMDIFFERENCE(g,ST_GEOMFROMTEXT(@star_collection_elems)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY')) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:499
SELECT ST_EQUALS(ST_SYMDIFFERENCE(g,g2),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY')) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=115 and fid2=215;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:500
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_collection_multilinestr),ST_GEOMFROMTEXT(@star_collection_elems)),ST_GEOMFROMTEXT('MULTILINESTRING((0 15,15 30,6 15),(4.2 12,0 5))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:501
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,2 2),POINT(4 4),POINT(6 6))'),
ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(4 4),POINT(6 6))')),ST_GEOMFROMTEXT('LINESTRING(0 0,2 2)'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:503
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOINT(0 0,2 2),POINT(4 4),POINT(6 6))'),
ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(4 4),POINT(6 6))')),ST_GEOMFROMTEXT('MULTIPOINT((0 0),(2 2))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:505
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTILINESTRING((0 0,1 1),(2 2,3 3)),POINT(4 4),POINT(6 6))'),
ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(4 4),POINT(6 6))')),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,1 1),(2 2,3 3))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:507
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)),((6 6,6 10,10 10,10 6,6 6))),'
                                                                     'POINT(14 14),POINT(16 16))'),
ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(14 14),POINT(16 16))')),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)),((6 6,6 10,10 10,10 6,6 6)))'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:510
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'),
ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())))')),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:512
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'),
ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(1 1), GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())))')),ST_GEOMFROMTEXT('POINT(1 1)'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:514
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(1 1)))'),
ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())))')),ST_GEOMFROMTEXT('POINT(1 1)'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:516
SELECT ST_EQUALS(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(1 1)))'),
ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(1 1), GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())))')),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:521
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_top,0),ST_GEOMFROMTEXT(@star_center,0)));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:523
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_top,4145),ST_GEOMFROMTEXT(@star_center,4145)));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:525
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_top,2000),ST_GEOMFROMTEXT(@star_center,2000)));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:527
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_top,4326),ST_GEOMFROMTEXT(@star_center,4326)));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:529
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_top,4135),ST_GEOMFROMTEXT(@star_center,4135)));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:532
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_top,-1),ST_GEOMFROMTEXT(@star_center,-1)));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:535
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_top,-1024),ST_GEOMFROMTEXT(@star_center,-1024)));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:538
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_top,4294967295000),ST_GEOMFROMTEXT(@star_center,4294967295000)));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:544
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_center,4326)));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:547
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_top,4145),ST_GEOMFROMTEXT(@star_center,4326)));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:554
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(NULL,ST_GEOMFROMTEXT(@star_top)));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:557
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_of_elems),NULL));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:560
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(g,NULL)) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:562
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(NULL,NULL));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:565
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(fid,NULL)) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:569
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(fid,ST_GEOMFROMTEXT(@star_top))) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:573
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_of_elems),fid)) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:576
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('POINT(a 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:579
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('POINT(! 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:582
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('POINT('!' 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:585
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('POINT(12,34 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:588
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('LINESTRING(a 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:591
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('LINESTRING(0 0,! 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:594
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('LINESTRING('!' 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:597
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('LINESTRING(12,34 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:600
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('POLYGON((a 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:603
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('POLYGON((0 0,! 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:606
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('POLYGON(('!' 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:609
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:612
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:615
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(,));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:619
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_of_elems),));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:622
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(,ST_GEOMFROMTEXT(@star_top)));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:624
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_collection_elems)));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:626
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(g,ST_GEOMFROMTEXT(@star_collection_elems))) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:628
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_collection_multilinestr)));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:630
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_collection_elems)));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:720
CREATE TABLE symdifference_results (pk INT PRIMARY KEY AUTO_INCREMENT, g GEOMETRY NOT NULL);
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:1165
CREATE TABLE symdifference (pk INT PRIMARY KEY AUTO_INCREMENT, g GEOMETRY NOT NULL);
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:1166
INSERT INTO symdifference SELECT 0, ST_SYMDIFFERENCE(a.g, b.g) FROM t1 AS a JOIN t1 AS b ORDER BY a.pk, b.pk;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:1167
SELECT SUM(ST_EQUALS(a.g, b.g)) FROM symdifference AS a, symdifference_results AS b WHERE a.pk = b.pk;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:1173
DROP TABLE symdifference;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:1174
DROP TABLE symdifference_results;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:1181
SELECT ST_ISVALID(
  ST_SYMDIFFERENCE(
    ST_GEOMFROMTEXT('POLYGON((0 0, 0 1, 1 1, 1 0, 0 0))'),
    ST_GEOMFROMTEXT('POLYGON((1 0, 1 1, 2 1, 2 0, 1 0))')
  )
) AS valid;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:1188
SELECT ST_ISVALID(
  ST_SYMDIFFERENCE(
    ST_GEOMFROMTEXT('POLYGON((0 0, 0 1, 1 1, 1 0, 0 0))'),
    ST_GeomFromText('POLYGON((1 0, 1 1, 0 1, 0 2, 2 2, 2 0, 1 0))')
  )
) AS valid;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:1195
SELECT ST_ASTEXT(
  ST_SYMDIFFERENCE(
    ST_GEOMFROMTEXT('POLYGON((52 18, 66 23, 73 9, 48 6, 52 18),
                             (59 18, 67 18, 67 13, 59 13, 59 18))'),
    ST_GEOMFROMTEXT('POLYGON((62 48, 84 48, 84 30, 56 30, 56 34, 62 48))')
  )
) AS r;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:1207
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('POLYGON((6 7,18
14,-8 1,0 0,18 -8,6 7),(6 0,-4 3,5 3,6 0))'), ST_GEOMFROMTEXT('POLYGON((0
7,-5 6,11 -13,0 7))')));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:1216
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(
  ST_GEOMFROMTEXT('POINT(0 0)', 0),
  ST_GEOMFROMTEXT('POINT(0 0)', 0)
));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:1222
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(
  ST_GEOMFROMTEXT('POINT(0 0)', 2000),
  ST_GEOMFROMTEXT('POINT(0 0)', 2000)
));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:1228
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(
  ST_GEOMFROMTEXT('POINT(0 0)', 4326),
  ST_GEOMFROMTEXT('POINT(0 0)', 4326)
));
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:1238
SELECT ST_SRID(ST_SymDifference(
  ST_GeomFromText("LINESTRING(1 1, 2 2)", 2000),
  ST_GeomFromText("MULTIPOLYGON(((0 0, 0 1, 1 1, 0 0)))", 2000)
)) AS result;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:1243
SELECT ST_SRID(ST_SymDifference(
  ST_GeomFromText("MULTIPOLYGON(((0 0, 0 1, 1 1, 0 0)))", 2000),
  ST_GeomFromText("MULTILINESTRING((1 1, 2 2))", 2000)
)) AS result;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:1248
SELECT ST_SRID(ST_SymDifference(
  ST_GeomFromText("MULTIPOLYGON(((0 0, 0 1, 1 1, 0 0)))", 2000),
  ST_GeomFromText("LINESTRING(1 1, 2 2)", 2000)
)) AS result;
--#
-- source: suite/gis/t/spatial_operators_symdifference.test:1253
SELECT ST_SRID(ST_SymDifference(
  ST_GeomFromText("MULTILINESTRING((1 1, 2 2))", 2000),
  ST_GeomFromText("MULTIPOLYGON(((0 0, 0 1, 1 1, 0 0)))", 2000)
)) AS result;
--#
-- source: suite/gis/t/spatial_operators_union.test:214
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star_center),ST_GEOMFROMTEXT(@star_center)),ST_GEOMFROMTEXT('POINT(15 10)'));
--#
-- source: suite/gis/t/spatial_operators_union.test:216
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_center)),ST_GEOMFROMTEXT('MULTIPOINT((15 10),(15 25))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:218
SELECT ST_EQUALS(ST_UNION(g,ST_GEOMFROMTEXT(@star_center)),ST_GEOMFROMTEXT('POINT(15 10)')) FROM gis_geometrycollection WHERE fid=105;
--#
-- source: suite/gis/t/spatial_operators_union.test:223
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star_bottom_left),ST_GEOMFROMTEXT(@star_bottom_points)),ST_GEOMFROMTEXT('MULTIPOINT((5 0),(25 0))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:225
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star_center),ST_GEOMFROMTEXT(@star_bottom_points)),ST_GEOMFROMTEXT('MULTIPOINT((5 0),(15 10),(25 0))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:227
SELECT ST_EQUALS(ST_UNION(g,ST_GEOMFROMTEXT(@star_bottom_points)),ST_GEOMFROMTEXT('MULTIPOINT((5 0),(25 0))')) FROM gis_geometrycollection WHERE fid=106;
--#
-- source: suite/gis/t/spatial_operators_union.test:232
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_top_to_center)),ST_GEOMFROMTEXT('LINESTRING(15 25,15 10)'));
--#
-- source: suite/gis/t/spatial_operators_union.test:234
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star_bottom_left),ST_GEOMFROMTEXT(@star_top_to_center)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(15 25,15 10),POINT(5 0))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:236
SELECT ST_EQUALS(ST_UNION(g,ST_GEOMFROMTEXT(@star_top_to_center)),ST_GEOMFROMTEXT('LINESTRING(15 25,15 10)')) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_operators_union.test:241
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_lines_near_vertical)),ST_GEOMFROMTEXT('LINESTRING(0 5,15 25,0 25)'));
--#
-- source: suite/gis/t/spatial_operators_union.test:243
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star_center),ST_GEOMFROMTEXT(@star_lines_near_vertical)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTILINESTRING((0 5,15 25,0 25)),POINT(15 10))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:245
SELECT ST_EQUALS(ST_UNION(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)),ST_GEOMFROMTEXT('LINESTRING(0 5,15 25,0 25)')) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_operators_union.test:250
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star)),ST_GEOMFROMTEXT('POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:252
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star_top_3),ST_GEOMFROMTEXT(@star)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0)),POINT(75 25))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:254
SELECT ST_EQUALS(ST_UNION(g,ST_GEOMFROMTEXT(@star)),ST_GEOMFROMTEXT('POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0))')) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_operators_union.test:263
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()')),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_operators_union.test:265
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(),GEOMETRYCOLLECTION())')),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_operators_union.test:270
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_top)),ST_GEOMFROMTEXT('MULTIPOINT((5 0),(15 10),(15 25),(25 0))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:272
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_center)),ST_GEOMFROMTEXT('MULTIPOINT((5 0),(15 10),(25 0))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:274
SELECT ST_EQUALS(ST_UNION(g,ST_GEOMFROMTEXT(@star_bottom_left)),ST_GEOMFROMTEXT('MULTIPOINT((5 0),(25 0))')) FROM gis_geometrycollection WHERE fid=108;
--#
-- source: suite/gis/t/spatial_operators_union.test:279
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_bottom_points)),ST_GEOMFROMTEXT('MULTIPOINT((5 0),(15 10),(15 25),(25 0))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:281
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_all_points)),ST_GEOMFROMTEXT('MULTIPOINT((5 0),(15 10),(15 25),(25 0))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:283
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_all_points_1)),ST_GEOMFROMTEXT('MULTIPOINT((5 0),(15 10),(15 25),(25 0))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:285
SELECT ST_EQUALS(ST_UNION(g,ST_GEOMFROMTEXT(@star_all_points)),ST_GEOMFROMTEXT('MULTIPOINT((5 0),(15 10),(15 25),(25 0))')) FROM gis_geometrycollection WHERE fid=108;
--#
-- source: suite/gis/t/spatial_operators_union.test:290
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_top_to_center)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(15 25,15 10),POINT(5 0),POINT(25 0))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:294
SELECT ST_EQUALS(ST_UNION(g,ST_GEOMFROMTEXT(@star_top_to_center)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(15 25,15 10),POINT(5 0),POINT(25 0))')) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_operators_union.test:299
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_lines_near_vertical)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTILINESTRING((0 5,15 25,0 25)),POINT(5 0),POINT(15 10),POINT(25 0))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:301
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_lines_near_horizontal)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTILINESTRING((25 0,0 15,15 30,0 5)),POINT(5 0),POINT(15 10),POINT(15 25))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:303
SELECT ST_EQUALS(ST_UNION(g,ST_GEOMFROMTEXT(@star_lines_near_horizontal)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTILINESTRING((25 0,0 15,15 30,0 5)),POINT(5 0),POINT(15 10),POINT(15 25))')) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_operators_union.test:308
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT('POLYGON((5 0,15 5,25 0,15 25,5 0))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:310
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_elem_horizontal)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((25 0,0 15,30 15,22 10,25 0)),POINT(5 0),POINT(15 25))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:312
SELECT ST_EQUALS(ST_UNION(g,ST_GEOMFROMTEXT(@star_elem_horizontal)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((25 0,0 15,30 15,22 10,25 0)),POINT(5 0),POINT(15 25))')) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_operators_union.test:321
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT('MULTIPOINT(0 0)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()')),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_operators_union.test:323
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT('MULTIPOINT(0 0,10 10)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()')),ST_GEOMFROMTEXT('MULTIPOINT((0 0),(10 10))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:325
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT('MULTIPOINT(0 0,10 10)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(),GEOMETRYCOLLECTION())')),ST_GEOMFROMTEXT('MULTIPOINT((0 0),(10 10))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:330
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_center)),ST_GEOMFROMTEXT('LINESTRING(15 25,15 10)'));
--#
-- source: suite/gis/t/spatial_operators_union.test:332
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT('LINESTRING(15 25,15 10)'),ST_GEOMFROMTEXT('POINT(15 10)')),ST_GEOMFROMTEXT('LINESTRING(15 25,15 10)'));
--#
-- source: suite/gis/t/spatial_operators_union.test:334
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_bottom_left)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(15 25,15 10),POINT(5 0))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:336
SELECT ST_EQUALS(ST_UNION(g,g2),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(10 15,20 15),POINT(15 10))')) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=110 and fid2=105;
--#
-- source: suite/gis/t/spatial_operators_union.test:341
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)')),ST_GEOMFROMTEXT('LINESTRING(15 5,15 25)'));
--#
-- source: suite/gis/t/spatial_operators_union.test:343
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_all_points)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(15 5,15 25),POINT(5 0),POINT(25 0))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:345
SELECT ST_EQUALS(ST_UNION(g,ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)')),ST_GEOMFROMTEXT('LINESTRING(15 5,15 25)')) FROM gis_geometrycollection WHERE fid=111;
--#
-- source: suite/gis/t/spatial_operators_union.test:350
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_top_to_center)),ST_GEOMFROMTEXT('LINESTRING(15 5,15 25)'));
--#
-- source: suite/gis/t/spatial_operators_union.test:352
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_line_vertical)),ST_GEOMFROMTEXT('MULTILINESTRING((15 25,15 10),(15 5,15 10))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:354
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_top_to_center_1)),ST_GEOMFROMTEXT('LINESTRING(15 25,15 10)'));
--#
-- source: suite/gis/t/spatial_operators_union.test:356
SELECT ST_EQUALS(ST_UNION(g,ST_GEOMFROMTEXT(@star_top_to_center)),ST_GEOMFROMTEXT('LINESTRING(15 5,15 25)')) FROM gis_geometrycollection WHERE fid=111;
--#
-- source: suite/gis/t/spatial_operators_union.test:361
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_lines_near_horizontal)),ST_GEOMFROMTEXT('MULTILINESTRING((10 15,20 15),(25 0,0 15,15 30,0 5))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:363
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_lines_near_vertical)),ST_GEOMFROMTEXT('MULTILINESTRING((10 15,20 15),(0 5,15 25,0 25))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:365
SELECT ST_EQUALS(ST_UNION(g,ST_GEOMFROMTEXT(@star_lines_near_horizontal)),ST_GEOMFROMTEXT('MULTILINESTRING((10 15,20 15),(25 0,0 15,15 30,0 5))')) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_operators_union.test:370
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT('POLYGON((11 15,19 15,19 10,11 15))')),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((11 15,19 10,19 15,11 15)),MULTILINESTRING((10 15,11 15),(19 15,20 15)))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:372
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_elem_horizontal)),ST_GEOMFROMTEXT('POLYGON((25 0,22 10,30 15,0 15,25 0))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:374
SELECT ST_EQUALS(ST_UNION(g,ST_GEOMFROMTEXT('POLYGON((11 15,19 15,11 25,11 15))')),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((11 15,19 15,11 25,11 15)),MULTILINESTRING((10 15,11 15),(19 15,20 15)))')) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_operators_union.test:379
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT('MULTIPOLYGON(((11 15,19 15,11 25,11 15)))')),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((11 15,19 15,11 25,11 15)),MULTILINESTRING((10 15,11 15),(19 15,20 15)))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:381
SELECT ST_EQUALS(ST_UNION(g,ST_GEOMFROMTEXT('MULTIPOLYGON(((11 15,19 15,11 25,11 15)),((25 0,0 15,25 10,25 0)))')),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOLYGON(((11 15,19 15,11 25,11 15)),((25 0,25 10,0 15,25 0))),MULTILINESTRING((10 15,11 15),(19 15,20 15)))')) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_operators_union.test:386
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems_3)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(10 15,20 15),POLYGON((65 0,75 5,85 0,82 10,90 15,80 15,75 25,70 15,60 15,67 10,65 0)))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:388
SELECT ST_EQUALS(ST_UNION(g,ST_GEOMFROMTEXT(@star_collection_elems_3)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(10 15,20 15),POLYGON((65 0,75 5,85 0,82 10,90 15,80 15,75 25,70 15,60 15,67 10,65 0)))')) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_operators_union.test:390
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()')),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_operators_union.test:392
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(),GEOMETRYCOLLECTION())')),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_operators_union.test:397
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_top)),ST_GEOMFROMTEXT('LINESTRING(0 5,15 25,0 25)'));
--#
-- source: suite/gis/t/spatial_operators_union.test:399
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_center)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTILINESTRING((0 5,15 25,0 25)),POINT(15 10))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:401
SELECT ST_EQUALS(ST_UNION(g,ST_GEOMFROMTEXT(@star_top)),ST_GEOMFROMTEXT('LINESTRING(0 5,15 25,0 25)')) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_operators_union.test:406
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_bottom_points)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTILINESTRING((0 5,15 25,0 25)),POINT(5 0),POINT(25 0))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:408
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_all_points)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTILINESTRING((0 5,15 25,0 25)),POINT(5 0),POINT(15 10),POINT(25 0))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:410
SELECT ST_EQUALS(ST_UNION(g,ST_GEOMFROMTEXT(@star_bottom_points)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTILINESTRING((0 5,15 25,0 25)),POINT(5 0),POINT(25 0))')) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_operators_union.test:412
SELECT ST_EQUALS(ST_UNION(g,g2),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTILINESTRING((0 5,15 25,0 25)),POINT(5 0),POINT(25 0))')) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=114 and fid2=108;
--#
-- source: suite/gis/t/spatial_operators_union.test:417
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_vertical)),ST_GEOMFROMTEXT('MULTILINESTRING((15 5,15 25),(0 5,15 25,0 25))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:419
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_horizontal)),ST_GEOMFROMTEXT('MULTILINESTRING((10 15,20 15),(0 5,15 25,0 25))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:421
SELECT ST_EQUALS(ST_UNION(g,ST_GEOMFROMTEXT(@star_line_vertical)),ST_GEOMFROMTEXT('MULTILINESTRING((15 5,15 25),(0 5,15 25,0 25))')) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_operators_union.test:426
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT('MULTILINESTRING((0 5,15 25,0 15))')),ST_GEOMFROMTEXT('MULTILINESTRING((0 5,15 25,0 25),(15 25,0 15))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:428
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal)),ST_GEOMFROMTEXT('MULTILINESTRING((0 5,15 25,0 25),(25 0,0 15,15 30,0 5))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:430
SELECT ST_EQUALS(ST_UNION(g,ST_GEOMFROMTEXT('MULTILINESTRING((0 5,15 25,0 15))')),ST_GEOMFROMTEXT('MULTILINESTRING((0 5,15 25,0 25),(15 25,0 15))')) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_operators_union.test:437
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((5 0,15 5,25 0,15 25,5 0)),LINESTRING(0 5,15 25,0 25))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:439
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_horizontal)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((25 0,22 10,30 15,0 15,25 0)),MULTILINESTRING((0 5,5.172413793103448 11.89655172413793),(7.5 15,15 25,0 25)))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:441
SELECT ST_EQUALS(ST_UNION(g,ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((5 0,15 5,25 0,15 25,5 0)),LINESTRING(0 5,15 25,0 25))')) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_operators_union.test:446
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT('MULTILINESTRING((0 25,25 0,25 30))'),ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((5 0,15 5,25 0,15 25,5 0)),MULTILINESTRING((0 25,10.714285714285715 14.285714285714286),(25 0,25 30)))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:448
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT('MULTILINESTRING((100 100, 200 200))'),
ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0, 10 0, 10 10, 0 10, 0 0)))')),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,10 0,10 10,0 10,0 0)),LINESTRING(100 100,200 200))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:454
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 10))'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()')),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_operators_union.test:456
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 10),(5 5,15 15))'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
    'GEOMETRYCOLLECTION(),GEOMETRYCOLLECTION())')),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 10),(5 5,15 15))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:462
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_center)),ST_GEOMFROMTEXT('POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:464
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT('POINT(0 0)')),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((5 0,15 5,25 0,15 25,5 0)),POINT(0 0))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:466
SELECT ST_EQUALS(ST_UNION(g,ST_GEOMFROMTEXT(@star_center)),ST_GEOMFROMTEXT('POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0))')) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_operators_union.test:471
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_all_points)),ST_GEOMFROMTEXT('POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:473
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT('MULTIPOINT(0 0,30 25)')),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((5 0,15 25,25 0,15 5,5 0)),POINT(0 0),POINT(30 25))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:475
SELECT ST_EQUALS(ST_UNION(g,ST_GEOMFROMTEXT(@star_all_points)),ST_GEOMFROMTEXT('POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0))')) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_operators_union.test:482
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_line_vertical)),ST_GEOMFROMTEXT('POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:484
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_line_horizontal)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((5 0,15 5,25 0,15 25,5 0)),MULTILINESTRING((10 15,11 15),(19 15,20 15)))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:486
SELECT ST_EQUALS(ST_UNION(g,ST_GEOMFROMTEXT(@star_line_vertical)),ST_GEOMFROMTEXT('POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0))')) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_operators_union.test:488
SELECT ST_EQUALS(ST_UNION(g,g2),ST_GEOMFROMTEXT('POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0))')) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=100 and fid2=111;
--#
-- source: suite/gis/t/spatial_operators_union.test:493
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_lines_near_vertical)),ST_GEOMFROMTEXT(@gc_result2));
--#
-- source: suite/gis/t/spatial_operators_union.test:495
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal)),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((5 0,15 5,25 0,15 25,5 0)),LINESTRING(8.870967741935484 9.67741935483871,0 15,15 30,0 5))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:497
SELECT ST_EQUALS(ST_UNION(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)),ST_GEOMFROMTEXT(@gc_result2)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_operators_union.test:502
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT('POLYGON((15 25,10 15,0 15,7 10,5 0,15 5,25 0,22 10,30 15,20 15,15 25))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:504
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star)),ST_GEOMFROMTEXT('POLYGON((15 25,10 15,0 15,7 10,5 0,15 5,25 0,22 10,30 15,20 15,15 25))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:506
SELECT ST_EQUALS(ST_UNION(g,ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT('POLYGON((15 25,10 15,0 15,7 10,5 0,15 5,25 0,22 10,30 15,20 15,15 25))')) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_operators_union.test:515
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_collection_elems_3)),ST_GEOMFROMTEXT(@gc_result3));
--#
-- source: suite/gis/t/spatial_operators_union.test:517
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 0))'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()')),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 0))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:519
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10, 0 0),(4 4,4 6,6 6,4 4))'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())')),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 0),(4 4,4 6,6 6,4 4))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:545
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)),((5 5,5 10,10 10,10 5,5 5)))'),
ST_GEOMFROMTEXT('MULTIPOLYGON(((3 3,3 7,7 7,7 3,3 3)),((9 9,9 15,15 15,15 9,9 9)))')),ST_GEOMFROMTEXT(@poly_result));
--#
-- source: suite/gis/t/spatial_operators_union.test:552
SELECT ST_EQUALS(ST_UNION(g,g2),ST_GEOMFROMTEXT('POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0))')) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=115 and fid2=115;
--#
-- source: suite/gis/t/spatial_operators_union.test:554
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10, 0 0)))'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()')),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 0))'));
--#
-- source: suite/gis/t/spatial_operators_union.test:559
SELECT ST_EQUALS(ST_UNION(g,ST_GEOMFROMTEXT(@star_top)),ST_GEOMFROMTEXT('POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0))')) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_operators_union.test:564
SELECT ST_EQUALS(ST_UNION(g,ST_GEOMFROMTEXT(@star_bottom_points)),ST_GEOMFROMTEXT('POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0))')) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_operators_union.test:569
SELECT ST_EQUALS(ST_UNION(g,ST_GEOMFROMTEXT(@star_top_to_center)),ST_GEOMFROMTEXT('POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0))')) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_operators_union.test:578
SELECT ST_EQUALS(ST_UNION(g,ST_GEOMFROMTEXT(@star_elem_vertical)),ST_GEOMFROMTEXT('POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0))')) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_operators_union.test:584
SELECT ST_EQUALS(ST_UNION(g,g2),ST_GEOMFROMTEXT('POLYGON((5 0,15 5,25 0,22 10,30 15,20 15,15 25,10 15,0 15,7 10,5 0))')) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=115 and fid2=215;
--#
-- source: suite/gis/t/spatial_operators_union.test:591
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'),
ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())))')));
--#
-- source: suite/gis/t/spatial_operators_union.test:594
SELECT ST_EQUALS(ST_UNION(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'),
ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(1 1), GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())))')),ST_GEOMFROMTEXT('POINT(1 1)'));
--#
-- source: suite/gis/t/spatial_operators_union.test:600
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT(@star_top,0),ST_GEOMFROMTEXT(@star_center,0)));
--#
-- source: suite/gis/t/spatial_operators_union.test:602
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT(@star_top,4326),ST_GEOMFROMTEXT(@star_center,4326)));
--#
-- source: suite/gis/t/spatial_operators_union.test:604
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT(@star_top,4145),ST_GEOMFROMTEXT(@star_center,4145)));
--#
-- source: suite/gis/t/spatial_operators_union.test:606
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT(@star_top,4135),ST_GEOMFROMTEXT(@star_center,4135)));
--#
-- source: suite/gis/t/spatial_operators_union.test:609
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT(@star_top,-1),ST_GEOMFROMTEXT(@star_center,-1)));
--#
-- source: suite/gis/t/spatial_operators_union.test:612
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT(@star_top,-1024),ST_GEOMFROMTEXT(@star_center,-1024)));
--#
-- source: suite/gis/t/spatial_operators_union.test:615
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT(@star_top,4294967295000),ST_GEOMFROMTEXT(@star_center,4294967295000)));
--#
-- source: suite/gis/t/spatial_operators_union.test:621
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_center,4326)));
--#
-- source: suite/gis/t/spatial_operators_union.test:624
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT(@star_top,4145),ST_GEOMFROMTEXT(@star_center,4326)));
--#
-- source: suite/gis/t/spatial_operators_union.test:629
SELECT ST_ASTEXT(ST_UNION(NULL,ST_GEOMFROMTEXT(@star_top)));
--#
-- source: suite/gis/t/spatial_operators_union.test:632
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT(@star_of_elems),NULL));
--#
-- source: suite/gis/t/spatial_operators_union.test:635
SELECT ST_ASTEXT(ST_UNION(g,NULL)) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_operators_union.test:637
SELECT ST_ASTEXT(ST_UNION(NULL,NULL));
--#
-- source: suite/gis/t/spatial_operators_union.test:640
SELECT ST_ASTEXT(ST_UNION(fid,NULL)) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_operators_union.test:644
SELECT ST_ASTEXT(ST_UNION(fid,ST_GEOMFROMTEXT(@star_top))) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_operators_union.test:648
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT(@star_of_elems),fid)) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_operators_union.test:651
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('POINT(a 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_union.test:654
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('POINT(! 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_union.test:657
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('POINT('!' 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_union.test:660
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('POINT(12,34 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_union.test:663
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('LINESTRING(a 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_union.test:666
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('LINESTRING(0 0,! 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_union.test:669
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('LINESTRING('!' 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_union.test:672
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('LINESTRING(12,34 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_union.test:675
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('POLYGON((a 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_union.test:678
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('POLYGON((0 0,! 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_union.test:681
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('POLYGON(('!' 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_union.test:684
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_union.test:687
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_operators_union.test:690
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('POLYGON((0 0,10 10,0 0))'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 10))')));
--#
-- source: suite/gis/t/spatial_operators_union.test:693
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 10,0 0))'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 10,0 0)))')));
--#
-- source: suite/gis/t/spatial_operators_union.test:696
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('POLYGON((0 0,10 10,0 0))'),ST_GEOMFROMTEXT('POLYGON((0 0,10 10,0 0))')));
--#
-- source: suite/gis/t/spatial_operators_union.test:699
SELECT ST_ASTEXT(ST_UNION(,));
--#
-- source: suite/gis/t/spatial_operators_union.test:703
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT(@star_of_elems),));
--#
-- source: suite/gis/t/spatial_operators_union.test:706
SELECT ST_ASTEXT(ST_UNION(,ST_GEOMFROMTEXT(@star_top)));
--#
-- source: suite/gis/t/spatial_operators_union.test:709
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_of_elems)));
--#
-- source: suite/gis/t/spatial_operators_union.test:712
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,15 25,35 0,0 0)),((5 0,15 25,25 0,15 5,5 0)))')));
--#
-- source: suite/gis/t/spatial_operators_union.test:715
SELECT ST_ASTEXT(ST_UNION(g,ST_GEOMFROMTEXT(@star_of_elems))) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_operators_union.test:718
SELECT ST_ASTEXT(ST_UNION(g,g2)) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_operators_union.test:728
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('POLYGON((4 5,12 11,-12
-3,4 5))'), ST_GEOMFROMTEXT('MULTIPOLYGON(((5 4,-14 0,1 0,5 4)),((1 6,13 0,10
12,1 6)))')));
--#
-- source: suite/gis/t/spatial_operators_union.test:737
SELECT ST_ASTEXT(ST_UNION(
  ST_GEOMFROMTEXT('POINT(0 0)', 0),
  ST_GEOMFROMTEXT('POINT(0 0)', 0)
));
--#
-- source: suite/gis/t/spatial_operators_union.test:743
SELECT ST_ASTEXT(ST_UNION(
  ST_GEOMFROMTEXT('POINT(0 0)', 2000),
  ST_GEOMFROMTEXT('POINT(0 0)', 2000)
));
--#
-- source: suite/gis/t/spatial_operators_union.test:749
SELECT ST_ASTEXT(ST_UNION(
  ST_GEOMFROMTEXT('POINT(0 0)', 4326),
  ST_GEOMFROMTEXT('POINT(0 0)', 4326)
));
--#
-- source: suite/gis/t/spatial_operators_union.test:759
SELECT ST_SRID(ST_Union(
  ST_GeomFromText("MULTIPOLYGON(((0 0, 0 1, 1 1, 0 0)))", 2000),
  ST_GeomFromText("MULTILINESTRING((1 1, 2 2))", 2000)
)) AS result;
--#
-- source: suite/gis/t/spatial_operators_union.test:764
SELECT ST_SRID(ST_Union(
  ST_GeomFromText("LINESTRING(1 1, 2 2)", 2000),
  ST_GeomFromText("MULTIPOLYGON(((0 0, 0 1, 1 1, 0 0)))", 2000)
)) AS result;
--#
-- source: suite/gis/t/spatial_operators_union.test:769
SELECT ST_SRID(ST_Union(
  ST_GeomFromText("MULTIPOLYGON(((0 0, 0 1, 1 1, 0 0)))", 2000),
  ST_GeomFromText("LINESTRING(1 1, 2 2)", 2000)
)) AS result;
--#
-- source: suite/gis/t/spatial_operators_union.test:774
SELECT ST_SRID(ST_Union(
  ST_GeomFromText("MULTILINESTRING((1 1, 2 2))", 2000),
  ST_GeomFromText("MULTIPOLYGON(((0 0, 0 1, 1 1, 0 0)))", 2000)
)) AS result;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:213
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_center),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:215
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:217
SELECT MBRCONTAINS(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=105;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:219
SELECT MBRCONTAINS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:221
SELECT MBRCONTAINS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POINT(10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:226
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_bottom_left),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:228
SELECT MBRCONTAINS(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=106;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:230
SELECT MBRCONTAINS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:232
SELECT MBRCONTAINS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:234
SELECT MBRCONTAINS(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:239
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:241
SELECT MBRCONTAINS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:244
SELECT MBRCONTAINS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:246
SELECT MBRCONTAINS(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:248
SELECT MBRCONTAINS(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0,20 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:250
SELECT MBRCONTAINS(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:255
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:257
SELECT MBRCONTAINS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:260
SELECT MBRCONTAINS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:262
SELECT MBRCONTAINS(ST_GEOMFROMTEXT('POINT(10 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0),(5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:264
SELECT MBRCONTAINS(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:266
SELECT MBRCONTAINS(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0),(5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:271
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:273
SELECT MBRCONTAINS(g,ST_GEOMFROMTEXT(@star)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:275
SELECT MBRCONTAINS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:277
SELECT MBRCONTAINS(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:279
SELECT MBRCONTAINS(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:281
SELECT MBRCONTAINS(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:286
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:288
SELECT MBRCONTAINS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:290
SELECT MBRCONTAINS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:292
SELECT MBRCONTAINS(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0)),((10 10,10 20,20 20,20 10,10 10)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:294
SELECT MBRCONTAINS(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:299
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:301
SELECT MBRCONTAINS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:303
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:305
SELECT MBRCONTAINS(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:307
SELECT MBRCONTAINS(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(5 5))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:309
SELECT MBRCONTAINS(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOINT(0 0,5 5,10 10),GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:311
SELECT MBRCONTAINS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POLYGON((0 0,10 0,10 10,0 10,0 0))))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:316
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:318
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:320
SELECT MBRCONTAINS(g,ST_GEOMFROMTEXT(@star_bottom_left)) FROM gis_geometrycollection WHERE fid=108;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:325
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:327
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:329
SELECT MBRCONTAINS(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=108;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:334
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:336
SELECT MBRCONTAINS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:341
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:343
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:345
SELECT MBRCONTAINS(g,ST_GEOMFROMTEXT(@star_lines_near_horizontal)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:350
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:352
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:354
SELECT MBRCONTAINS(g,ST_GEOMFROMTEXT(@star_elem_horizontal)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:359
SELECT MBRCONTAINS(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 30,30 25)'),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:361
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:363
SELECT MBRCONTAINS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:368
SELECT MBRCONTAINS(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 30,30 25)'),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:370
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:372
SELECT MBRCONTAINS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:374
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:376
SELECT MBRCONTAINS(ST_GEOMFROMTEXT('MULTIPOINT(5 5,10 10)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:381
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:383
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_bottom_left));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:385
SELECT MBRCONTAINS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=110 and fid2=105;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:392
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:394
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:396
SELECT MBRCONTAINS(g,ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)')) FROM gis_geometrycollection WHERE fid=111;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:403
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:405
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:407
SELECT MBRCONTAINS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=111;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:412
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:414
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:416
SELECT MBRCONTAINS(g,ST_GEOMFROMTEXT(@star_lines_near_horizontal)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:421
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT('POLYGON((11 15,19 15,19 10,11 15))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:423
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:426
SELECT MBRCONTAINS(g,ST_GEOMFROMTEXT('POLYGON((11 15,19 15,11 15))')) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:434
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT('MULTIPOLYGON(((11 15,19 15,11 15)),((25 0,0 15,25 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:436
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:439
SELECT MBRCONTAINS(g,ST_GEOMFROMTEXT('MULTIPOLYGON(((11 15,19 15,11 15)),((25 0,0 15,25 0)))')) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:444
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems_3));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:446
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:448
SELECT MBRCONTAINS(g,ST_GEOMFROMTEXT(@star_collection_elems_3)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:450
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:452
SELECT MBRCONTAINS(ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:457
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:459
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:461
SELECT MBRCONTAINS(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:466
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:468
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:470
SELECT MBRCONTAINS(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:472
SELECT MBRCONTAINS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=114 and fid2=108;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:477
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:479
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:481
SELECT MBRCONTAINS(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:486
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT('MULTILINESTRING((0 5,15 25,0 15))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:488
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:490
SELECT MBRCONTAINS(g,ST_GEOMFROMTEXT('MULTILINESTRING((0 5,15 25,0 15))')) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:497
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:499
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:501
SELECT MBRCONTAINS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:506
SELECT MBRCONTAINS(ST_GEOMFROMTEXT('MULTILINESTRING((0 25,25 0,25 30))'),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:508
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:510
SELECT MBRCONTAINS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:515
SELECT MBRCONTAINS(ST_GEOMFROMTEXT('MULTILINESTRING((0 25,25 0,25 30))'),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:517
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:519
SELECT MBRCONTAINS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:521
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:523
SELECT MBRCONTAINS(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 10))'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:528
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:530
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:532
SELECT MBRCONTAINS(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:537
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:539
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT('MULTIPOINT(0 0,30 25)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:541
SELECT MBRCONTAINS(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:546
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:548
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:550
SELECT MBRCONTAINS(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:552
SELECT MBRCONTAINS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=100 and fid2=111;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:557
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:559
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:561
SELECT MBRCONTAINS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:566
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:568
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:570
SELECT MBRCONTAINS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:575
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:577
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:579
SELECT MBRCONTAINS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:584
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:586
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:588
SELECT MBRCONTAINS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:590
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:592
SELECT MBRCONTAINS(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0))'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:597
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:599
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('POINT(30 30)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:601
SELECT MBRCONTAINS(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:606
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:608
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTIPOINT(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:610
SELECT MBRCONTAINS(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:615
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:617
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('LINESTRING(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:619
SELECT MBRCONTAINS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:624
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:626
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTILINESTRING((0 30,30 30,0 35))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:628
SELECT MBRCONTAINS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:633
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:635
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:637
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('POLYGON((0 0,15 25,35 0,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:639
SELECT MBRCONTAINS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:644
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:646
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,15 25,35 0,0 0),(5 0,15 25,25 0,15 5,5 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:648
SELECT MBRCONTAINS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:650
SELECT MBRCONTAINS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:657
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:659
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_collection_elems_3));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:661
SELECT MBRCONTAINS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:663
SELECT MBRCONTAINS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=215;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:665
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:667
SELECT MBRCONTAINS(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 4,4 4,0 0)),((0 5,0 10,10 5,0 5)))'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:672
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:674
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('POINT(30 30)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:676
SELECT MBRCONTAINS(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:678
Select MBRCONTAINS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(),POLYGON((0 0,0 10,10 10,10 0,0 0,0 0)))'),ST_GEOMFROMTEXT('POINT(100 100)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:680
Select MBRCONTAINS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0,0 0)),GEOMETRYCOLLECTION())'),ST_GEOMFROMTEXT('POINT(100 100)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:685
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:687
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTIPOINT(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:689
SELECT MBRCONTAINS(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:691
SELECT MBRCONTAINS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,10 10,20 20),GEOMETRYCOLLECTION())'),ST_GEOMFROMTEXT('MULTIPOINT(5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:696
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:698
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('LINESTRING(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:700
SELECT MBRCONTAINS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:702
SELECT MBRCONTAINS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,10 10,20 20),GEOMETRYCOLLECTION())'),ST_GEOMFROMTEXT('LINESTRING(5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:707
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:709
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTILINESTRING((0 30,30 30,0 35))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:711
SELECT MBRCONTAINS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:716
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:718
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:720
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('POLYGON((0 0,15 25,35 0,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:722
SELECT MBRCONTAINS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:727
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:729
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,15 25,35 0,0 0),(5 0,15 25,25 0,15 5,5 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:731
SELECT MBRCONTAINS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:733
SELECT MBRCONTAINS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=115 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:738
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:740
SELECT MBRCONTAINS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_collection_elems_3));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:744
SELECT MBRCONTAINS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=115 and fid2=215;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:753
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_center),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:755
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:757
SELECT ST_CONTAINS(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=105;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:759
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:761
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POINT(10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:766
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_bottom_left),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:768
SELECT ST_CONTAINS(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=106;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:770
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:772
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:774
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:779
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:781
SELECT ST_CONTAINS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:784
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:786
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:788
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0,20 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:790
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:795
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:797
SELECT ST_CONTAINS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:800
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:802
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('POINT(10 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0),(5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:804
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:806
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0),(5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:811
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:813
SELECT ST_CONTAINS(g,ST_GEOMFROMTEXT(@star)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:815
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:817
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:819
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:821
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:826
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:828
SELECT ST_CONTAINS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:830
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:832
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0)),((10 10,10 20,20 20,20 10,10 10)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:834
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:839
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:841
SELECT ST_CONTAINS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:843
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_collection_multilinest));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:845
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:847
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(5 5))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:849
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOINT(0 0,5 5,10 10),GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:851
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POLYGON((0 0,10 0,10 10,0 10,0 0))))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:856
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:858
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:860
SELECT ST_CONTAINS(g,ST_GEOMFROMTEXT(@star_bottom_left)) FROM gis_geometrycollection WHERE fid=108;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:865
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:867
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:869
SELECT ST_CONTAINS(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=108;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:874
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:876
SELECT ST_CONTAINS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:881
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:883
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:885
SELECT ST_CONTAINS(g,ST_GEOMFROMTEXT(@star_lines_near_horizontal)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:890
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:892
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:894
SELECT ST_CONTAINS(g,ST_GEOMFROMTEXT(@star_elem_horizontal)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:899
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 30,30 25)'),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:901
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:903
SELECT ST_CONTAINS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:908
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 30,30 25)'),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:910
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:912
SELECT ST_CONTAINS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:914
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:919
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:921
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('LINESTRING(15 25,15 10)'),ST_GEOMFROMTEXT('POINT(15 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:923
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_bottom_left));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:925
SELECT ST_CONTAINS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=110 and fid2=105;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:930
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:932
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:934
SELECT ST_CONTAINS(g,ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)')) FROM gis_geometrycollection WHERE fid=111;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:941
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:943
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:945
SELECT ST_CONTAINS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=111;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:950
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:952
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:954
SELECT ST_CONTAINS(g,ST_GEOMFROMTEXT(@star_lines_near_horizontal)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:959
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT('POLYGON((11 15,19 15,19 10,11 15))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:961
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:964
SELECT ST_CONTAINS(g,ST_GEOMFROMTEXT('POLYGON((11 15,19 15,11 15))')) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:972
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT('MULTIPOLYGON(((11 15,19 15,11 15)),((25 0,0 15,25 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:974
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:977
SELECT ST_CONTAINS(g,ST_GEOMFROMTEXT('MULTIPOLYGON(((11 15,19 15,11 15)),((25 0,0 15,25 0)))')) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:982
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems_3));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:984
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:986
SELECT ST_CONTAINS(g,ST_GEOMFROMTEXT(@star_collection_elems_3)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:988
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:993
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:995
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:997
SELECT ST_CONTAINS(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1002
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1004
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1006
SELECT ST_CONTAINS(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1008
SELECT ST_CONTAINS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=114 and fid2=108;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1013
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1015
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1017
SELECT ST_CONTAINS(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1022
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT('MULTILINESTRING((0 5,15 25,0 15))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1024
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1031
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1033
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1035
SELECT ST_CONTAINS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1040
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('MULTILINESTRING((0 25,25 0,25 30))'),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1042
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1044
SELECT ST_CONTAINS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1049
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('MULTILINESTRING((0 25,25 0,25 30))'),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1051
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1053
SELECT ST_CONTAINS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1055
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1060
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1062
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1064
SELECT ST_CONTAINS(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1069
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1071
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT('MULTIPOINT(0 0,30 25)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1073
SELECT ST_CONTAINS(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1078
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1080
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1082
SELECT ST_CONTAINS(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1084
SELECT ST_CONTAINS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=100 and fid2=111;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1086
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,5 5,0 0))'), ST_GEOMFROMTEXT('LINESTRING(3 7, 9 1)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1091
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1093
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1095
SELECT ST_CONTAINS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1100
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1102
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1104
SELECT ST_CONTAINS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1109
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1111
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1113
SELECT ST_CONTAINS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1118
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1120
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1122
SELECT ST_CONTAINS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1124
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1129
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1131
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('POINT(30 30)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1133
SELECT ST_CONTAINS(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1138
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1140
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTIPOINT(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1142
SELECT ST_CONTAINS(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1147
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1149
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('LINESTRING(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1151
SELECT ST_CONTAINS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1159
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0)),((0 0,0 -10,-10 -10,-10 0,0 0)))'), ST_GEOMFROMTEXT('LINESTRING(5 5,0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1161
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0)),((0 0,0 -10,-10 -10,-10 0,0 0)))'), ST_GEOMFROMTEXT('LINESTRING(5 5,0 0,0 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1166
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1168
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTILINESTRING((0 30,30 30,0 35))'));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1170
SELECT ST_CONTAINS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1175
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1177
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_contains.test:1179
SELECT ST_CONTAINS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('POLYGON((0 0,15 25,35 0,0 0))'));
