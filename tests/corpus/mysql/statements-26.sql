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
-- source: suite/gis/t/spatial_testing_functions_intersects.test:315
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:317
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT('POINT(-0.01 0)'),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:319
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:321
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:323
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:325
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(5 5))'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:327
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOINT(0 0,5 5,10 10),GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:329
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POLYGON((0 0,10 0,10 10,0 10,0 0))))'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:331
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POLYGON((0 0,10 0,10 10,0 10,0 0))))'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:336
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:338
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:340
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_bottom_left)) FROM gis_geometrycollection WHERE fid=108;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:345
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:347
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:349
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=208;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:351
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=308;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:356
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:358
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:360
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=209;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:362
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=309;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:367
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:369
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:371
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_lines_near_horizontal)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:376
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:378
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:380
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_elem_horizontal)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:382
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_elem_horizontal)) FROM gis_geometrycollection WHERE fid=209;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:384
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_elem_horizontal)) FROM gis_geometrycollection WHERE fid=309;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:389
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 30,30 25)'),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:391
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:393
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:395
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=209;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:397
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=309;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:402
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 30,30 25)'),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:404
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:406
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:408
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=209;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:410
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=309;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:412
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:417
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:419
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_bottom_left));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:421
SELECT MBRINTERSECTS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=110 and fid2=105;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:426
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:428
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:430
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)')) FROM gis_geometrycollection WHERE fid=111;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:432
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)')) FROM gis_geometrycollection WHERE fid=311;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:434
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)')) FROM gis_geometrycollection WHERE fid=411;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:439
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:441
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:443
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=111;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:445
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=311;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:447
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=411;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:452
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:454
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:456
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_lines_near_horizontal)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:461
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT('POLYGON((11 15,19 15,19 10,11 15))'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:463
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:465
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_elem_horizontal_2));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:467
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_elem_horizontal_3));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:470
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT('POLYGON((11 15,19 15,11 15))')) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:476
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT('MULTIPOLYGON(((11 15,19 15,11 15)),((25 0,0 15,25 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:478
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:480
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_of_elems_2));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:482
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_of_elems_3));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:485
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT('MULTIPOLYGON(((11 15,19 15,11 15)),((25 0,0 15,25 0)))')) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:490
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:492
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems_2));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:494
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems_3));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:496
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:498
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:503
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:505
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:507
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_center_2));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:509
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_center_3));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:511
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:516
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:518
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:520
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:522
SELECT MBRINTERSECTS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=114 and fid2=108;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:527
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:529
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:531
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_horizontal_2));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:533
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_horizontal_3));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:535
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:540
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT('MULTILINESTRING((0 5,15 25,0 15))'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:542
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:544
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal_3));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:546
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT('MULTILINESTRING((0 5,15 25,0 15))')) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:551
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:553
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:555
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_horizontal_2));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:557
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_horizontal_3));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:559
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:564
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT('MULTILINESTRING((0 25,25 0,25 30))'),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:566
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:568
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:573
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT('MULTILINESTRING((0 25,25 0,25 30))'),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:575
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:577
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:579
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:584
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:586
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:588
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:590
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=200;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:592
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:594
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:599
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:601
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT('MULTIPOINT(0 0,30 25)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:603
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:605
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:607
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:612
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:614
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:616
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:618
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:620
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:622
SELECT MBRINTERSECTS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=100 and fid2=111;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:627
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:629
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:631
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:633
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:635
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:640
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:642
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:644
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:646
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:648
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:653
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:655
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:657
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:659
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:661
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:666
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:668
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:670
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:672
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:674
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:676
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:681
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:683
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('POINT(30 30)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:685
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:687
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:692
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:694
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTIPOINT(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:696
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:698
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:703
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:705
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('LINESTRING(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:707
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:709
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:714
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:716
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTILINESTRING((0 30,30 30,0 35))'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:718
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:720
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:725
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:727
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:729
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('POLYGON((0 0,15 25,35 0,0 0,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:731
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:733
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=303;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:735
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:740
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:742
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,15 25,35 0,0 0,0 0),(5 0,15 25,25 0,15 5,5 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:744
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:746
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=303;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:748
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:750
SELECT MBRINTERSECTS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:755
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:757
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:759
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=303;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:761
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:763
SELECT MBRINTERSECTS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=115;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:765
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:770
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:772
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('POINT(30 30)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:774
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:776
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:781
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:783
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTIPOINT(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:785
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:787
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:792
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:794
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('LINESTRING(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:796
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:798
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:803
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:805
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTILINESTRING((0 30,30 30,0 35))'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:807
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:809
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:814
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:816
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:818
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('POLYGON((0 0,15 25,35 0,0 0,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:820
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:822
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=315;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:824
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:829
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:831
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,15 25,35 0,0 0,0 0),(5 0,15 25,25 0,15 5,5 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:833
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:835
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=315;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:837
SELECT MBRINTERSECTS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:844
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:852
SELECT MBRINTERSECTS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=115 and fid2=115;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:854
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:863
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_center),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:865
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:867
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=105;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:869
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:871
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POINT(10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:876
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_bottom_left),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:878
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:880
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=106;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:882
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:884
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:886
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:888
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('POINT(10 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:890
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:895
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:897
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:899
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:901
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:903
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:905
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0,20 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:907
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:912
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:914
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:916
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:918
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:920
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('POINT(10 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0),(5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:922
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:924
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0),(5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:929
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:931
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:933
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:935
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:937
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:939
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:941
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4))'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:943
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:948
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:950
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('POINT(-0.01 0)'),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:952
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:954
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:956
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0)),((10 10,10 20,20 20,20 10,10 10)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:958
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:960
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:965
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:967
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('POINT(-0.01 0)'),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:969
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:971
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:973
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:975
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(5 5))'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:977
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOINT(0 0,5 5,10 10),GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:979
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POLYGON((0 0,10 0,10 10,0 10,0 0))))'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:981
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POLYGON((0 0,10 0,10 10,0 10,0 0))))'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:986
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:988
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:990
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_bottom_left)) FROM gis_geometrycollection WHERE fid=108;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:995
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:997
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:999
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=208;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1001
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=308;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1006
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1008
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1010
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=209;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1012
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=309;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1017
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1019
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1021
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_lines_near_horizontal)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1026
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1028
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1030
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_elem_horizontal)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1032
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_elem_horizontal)) FROM gis_geometrycollection WHERE fid=209;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1034
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_elem_horizontal)) FROM gis_geometrycollection WHERE fid=309;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1039
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 30,30 25)'),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1041
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1043
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1045
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=209;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1047
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=309;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1052
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 30,30 25)'),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1054
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1056
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1058
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=209;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1060
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=309;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1062
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1067
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1069
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_bottom_left));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1071
SELECT ST_INTERSECTS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=110 and fid2=105;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1076
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1078
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1080
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)')) FROM gis_geometrycollection WHERE fid=111;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1082
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)')) FROM gis_geometrycollection WHERE fid=311;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1084
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)')) FROM gis_geometrycollection WHERE fid=411;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1089
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1091
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1093
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=111;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1095
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=311;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1097
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=411;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1102
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1104
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1106
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_lines_near_horizontal)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1111
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT('POLYGON((11 15,19 15,19 10,11 15))'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1113
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1115
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_elem_horizontal_2));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1117
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_elem_horizontal_3));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1119
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT('POLYGON((11 15,19 15,19 25,11 15,11 15))')) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1124
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT('MULTIPOLYGON(((11 15,19 15,19 25,11 15,11 15)),((25 0,0 15,25 10,25 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1126
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1128
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_of_elems_2));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1130
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_of_elems_3));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1132
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT('MULTIPOLYGON(((11 15,19 15,19 25,11 15,11 15)),((25 0,0 15,25 10,25 0)))')) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1137
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1139
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems_2));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1141
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems_3));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1143
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1145
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1150
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1152
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1154
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_center_2));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1156
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_center_3));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1158
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1163
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1165
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1167
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1169
SELECT ST_INTERSECTS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=114 and fid2=108;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1174
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1176
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1178
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_horizontal_2));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1180
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_horizontal_3));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1182
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1187
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT('MULTILINESTRING((0 5,15 25,0 15))'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1189
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1191
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal_3));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1193
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT('MULTILINESTRING((0 5,15 25,0 15))')) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1198
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1200
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1202
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_horizontal_2));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1204
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_horizontal_3));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1206
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1211
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('MULTILINESTRING((0 25,25 0,25 30))'),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1213
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1215
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1220
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('MULTILINESTRING((0 25,25 0,25 30))'),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1222
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1224
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1229
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1231
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1233
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1235
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=200;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1237
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1239
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1244
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1246
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT('MULTIPOINT(0 0,30 25)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1248
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1250
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1252
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1257
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1259
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1261
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1263
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1265
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1267
SELECT ST_INTERSECTS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=100 and fid2=111;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1272
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1274
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1276
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1278
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1280
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1282
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0),(2 2,2 4,4 4,4 2,2 2))'),
                     ST_GEOMFROMTEXT('MULTILINESTRING((11 11,20 20),(5 7, 4 1))'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1291
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1293
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1295
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1297
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1299
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1304
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1306
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1308
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1310
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1312
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1317
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1319
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1321
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1323
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1325
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1327
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1332
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1334
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('POINT(30 30)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1336
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1338
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1343
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1345
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTIPOINT(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1347
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1349
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1354
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1356
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('LINESTRING(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1358
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1360
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1365
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1367
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTILINESTRING((0 30,30 30,0 35))'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1369
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1371
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1376
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1378
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1380
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('POLYGON((0 0,15 25,35 0,0 0,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1382
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1384
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=303;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1386
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1391
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1393
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,15 25,35 0,0 0,0 0),(5 0,15 25,25 0,15 5,5 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1395
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1397
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=303;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1399
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1401
SELECT ST_INTERSECTS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1406
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1408
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1410
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=303;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1412
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1414
SELECT ST_INTERSECTS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=115;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1419
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1421
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('POINT(30 30)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1423
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1425
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1430
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1432
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTIPOINT(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1434
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1436
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1441
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1443
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('LINESTRING(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1445
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1447
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1452
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1454
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTILINESTRING((0 30,30 30,0 35))'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1456
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1458
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1463
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1465
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1467
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('POLYGON((0 0,15 25,35 0,0 0,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1469
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1471
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=315;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1473
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1478
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1480
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,15 25,35 0,0 0,0 0),(5 0,15 25,25 0,15 5,5 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1482
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1484
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=315;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1486
SELECT ST_INTERSECTS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1493
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1501
SELECT ST_INTERSECTS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=115 and fid2=115;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1503
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1512
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_top,0),ST_GEOMFROMTEXT(@star_center,0));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1514
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_top,4145),ST_GEOMFROMTEXT(@star_center,4145));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1516
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_top,2000),ST_GEOMFROMTEXT(@star_center,2000));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1523
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_top,-1),ST_GEOMFROMTEXT(@star_center,-1));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1526
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_top,-1024),ST_GEOMFROMTEXT(@star_center,-1024));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1529
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_top,4294967295000),ST_GEOMFROMTEXT(@star_center,4294967295000));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1534
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_top,0),ST_GEOMFROMTEXT(@star_center,0));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1536
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_top,4145),ST_GEOMFROMTEXT(@star_center,4145));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1538
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_top,4326),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1540
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_top,4135),ST_GEOMFROMTEXT(@star_center,4135));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1549
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_top,-1),ST_GEOMFROMTEXT(@star_center,-1));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1552
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_top,-1024),ST_GEOMFROMTEXT(@star_center,-1024));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1555
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_top,4294967295000),ST_GEOMFROMTEXT(@star_center,4294967295000));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1565
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1568
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_top,4145),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1573
SELECT ST_INTERSECTS(NULL,ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1575
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_of_elems),NULL);
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1577
SELECT ST_INTERSECTS(g,NULL) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1579
SELECT ST_INTERSECTS(NULL,NULL);
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1581
SELECT ST_INTERSECTS(fid,NULL) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1584
SELECT ST_INTERSECTS(fid,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1587
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_of_elems),fid) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1590
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('POINT(a 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1593
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('POINT(! 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1596
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('POINT('!' 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1599
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('POINT(12,34 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1602
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('LINESTRING(a 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1605
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('LINESTRING(0 0,! 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1608
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('LINESTRING('!' 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1611
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('LINESTRING(12,34 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1614
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('POLYGON((a 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1617
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('POLYGON((0 0,! 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1620
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('POLYGON(('!' 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1623
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1626
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1629
SELECT ST_INTERSECTS(,);
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1632
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT(@star_of_elems),);
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1635
SELECT ST_INTERSECTS(,ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1641
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1644
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_top,4145),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1649
SELECT MBRINTERSECTS(NULL,ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1651
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_of_elems),NULL);
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1653
SELECT MBRINTERSECTS(g,NULL) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1655
SELECT MBRINTERSECTS(NULL,NULL);
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1657
SELECT MBRINTERSECTS(fid,NULL) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1660
SELECT MBRINTERSECTS(fid,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1663
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_of_elems),fid) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1666
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT('POINT(a 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1669
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT('POINT(! 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1672
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT('POINT('!' 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1675
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT('POINT(12,34 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1678
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT('LINESTRING(a 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1681
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT('LINESTRING(0 0,! 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1684
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT('LINESTRING('!' 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1687
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT('LINESTRING(12,34 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1690
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT('POLYGON((a 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1693
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT('POLYGON((0 0,! 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1696
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT('POLYGON(('!' 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1699
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1702
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1705
SELECT MBRINTERSECTS(,);
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1708
SELECT MBRINTERSECTS(ST_GEOMFROMTEXT(@star_of_elems),);
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1711
SELECT MBRINTERSECTS(,ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1802
SELECT ST_INTERSECTS(a.g, b.g) FROM t1 AS a JOIN t1 AS b;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1803
SELECT MBRINTERSECTS(a.g, b.g) FROM t1 AS a JOIN t1 AS b;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1805
SELECT ST_INTERSECTS(ST_SRID(a.g, 4326), ST_SRID(b.g, 4326))
FROM t1 AS a JOIN t1 AS b;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1807
SELECT MBRINTERSECTS(ST_SRID(a.g, 4326), ST_SRID(b.g, 4326))
FROM t1 AS a JOIN t1 AS b;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1821
SELECT ST_INTERSECTS(
  ST_GEOMFROMTEXT('POINT(0 0)', 0),
  ST_GEOMFROMTEXT('POINT(0 0)', 0)
);
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1825
SELECT MBRINTERSECTS(
  ST_GEOMFROMTEXT('POINT(0 0)', 0),
  ST_GEOMFROMTEXT('POINT(0 0)', 0)
);
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1831
SELECT ST_INTERSECTS(
  ST_GEOMFROMTEXT('POINT(0 0)', 2000),
  ST_GEOMFROMTEXT('POINT(0 0)', 2000)
);
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1835
SELECT MBRINTERSECTS(
  ST_GEOMFROMTEXT('POINT(0 0)', 2000),
  ST_GEOMFROMTEXT('POINT(0 0)', 2000)
);
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1841
SELECT ST_INTERSECTS(
  ST_GEOMFROMTEXT('POINT(0 0)', 4326),
  ST_GEOMFROMTEXT('POINT(0 0)', 4326)
);
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1845
SELECT MBRINTERSECTS(
  ST_GEOMFROMTEXT('POINT(0 0)', 4326),
  ST_GEOMFROMTEXT('POINT(0 0)', 4326)
);
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1869
SELECT ST_Intersects(@pt_lat_minus_91, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1871
SELECT ST_Intersects(@pt_lat_plus_91, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1873
SELECT ST_Intersects(@pt_long_minus_181, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1875
SELECT ST_Intersects(@pt_long_plus_181, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1877
SELECT MBRIntersects(@pt_lat_minus_91, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1879
SELECT MBRIntersects(@pt_lat_plus_91, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1881
SELECT MBRIntersects(@pt_long_minus_181, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1883
SELECT MBRIntersects(@pt_long_plus_181, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1912
SELECT id, ST_AsText(c)
  FROM t1 IGNORE INDEX(c_idx)
  WHERE ST_Intersects(c, @cart_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1916
SELECT id, ST_AsText(c)
  FROM t1 FORCE INDEX(c_idx)
  WHERE ST_Intersects(c, @cart_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1922
SELECT id, ST_AsText(g)
  FROM t1 IGNORE INDEX(g_idx)
  WHERE ST_Intersects(g, @geo_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1926
SELECT id, ST_AsText(g)
  FROM t1 FORCE INDEX(g_idx)
  WHERE ST_Intersects(g, @geo_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1932
SELECT id, ST_AsText(c)
  FROM t1 IGNORE INDEX(c_idx)
  WHERE MBRIntersects(c, @cart_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1936
SELECT id, ST_AsText(c)
  FROM t1 FORCE INDEX(c_idx)
  WHERE MBRIntersects(c, @cart_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1940
SELECT id, ST_AsText(c)
  FROM t1 IGNORE INDEX(c_idx)
  WHERE MBRIntersects(c, @cart_mpt)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1944
SELECT id, ST_AsText(c)
  FROM t1 FORCE INDEX(c_idx)
  WHERE MBRIntersects(c, @cart_mpt)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1950
SELECT id, ST_AsText(g)
  FROM t1 IGNORE INDEX(g_idx)
  WHERE MBRIntersects(g, @geo_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1954
SELECT id, ST_AsText(g)
  FROM t1 FORCE INDEX(g_idx)
  WHERE MBRIntersects(g, @geo_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1958
SELECT id, ST_AsText(g)
  FROM t1 IGNORE INDEX(g_idx)
  WHERE MBRIntersects(g, @geo_mpt)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_intersects.test:1962
SELECT id, ST_AsText(g)
  FROM t1 FORCE INDEX(g_idx)
  WHERE MBRIntersects(g, @geo_mpt)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:213
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_center),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:215
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:217
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=105;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:219
SELECT MBROVERLAPS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:221
SELECT MBROVERLAPS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POINT(10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:226
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_bottom_left),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:228
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:230
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=106;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:232
SELECT MBROVERLAPS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:234
SELECT MBROVERLAPS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:236
SELECT MBROVERLAPS(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:238
SELECT MBROVERLAPS(ST_GEOMFROMTEXT('POINT(10 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:240
SELECT MBROVERLAPS(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:245
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:247
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:249
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:251
SELECT MBROVERLAPS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:253
SELECT MBROVERLAPS(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:255
SELECT MBROVERLAPS(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0,20 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:257
SELECT MBROVERLAPS(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:262
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:264
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:266
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:268
SELECT MBROVERLAPS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:270
SELECT MBROVERLAPS(ST_GEOMFROMTEXT('POINT(10 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0),(5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:272
SELECT MBROVERLAPS(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:274
SELECT MBROVERLAPS(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0),(5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:279
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:281
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:283
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:285
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:287
SELECT MBROVERLAPS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:289
SELECT MBROVERLAPS(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:291
SELECT MBROVERLAPS(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:293
SELECT MBROVERLAPS(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:298
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:300
SELECT MBROVERLAPS(ST_GEOMFROMTEXT('POINT(-0.01 0)'),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:302
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:304
SELECT MBROVERLAPS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:306
SELECT MBROVERLAPS(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0)),((10 10,10 20,20 20,20 10,10 10)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:308
SELECT MBROVERLAPS(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:310
SELECT MBROVERLAPS(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:315
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:317
SELECT MBROVERLAPS(ST_GEOMFROMTEXT('POINT(-0.01 0)'),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:319
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:321
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:323
SELECT MBROVERLAPS(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:325
SELECT MBROVERLAPS(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(5 5))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:327
SELECT MBROVERLAPS(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOINT(0 0,5 5,10 10),GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:329
SELECT MBROVERLAPS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POLYGON((0 0,10 0,10 10,0 10,0 0))))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:331
SELECT MBROVERLAPS(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POLYGON((0 0,10 0,10 10,0 10,0 0))))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:336
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:338
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:340
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_bottom_left)) FROM gis_geometrycollection WHERE fid=108;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:345
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:347
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:349
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=208;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:351
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=308;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:353
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=408;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:358
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:360
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:362
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=209;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:364
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=309;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:366
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=409;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:371
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:373
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:375
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_lines_near_horizontal)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:380
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:382
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:384
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_elem_horizontal)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:386
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_elem_horizontal)) FROM gis_geometrycollection WHERE fid=209;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:388
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_elem_horizontal)) FROM gis_geometrycollection WHERE fid=309;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:390
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_elem_horizontal)) FROM gis_geometrycollection WHERE fid=409;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:395
SELECT MBROVERLAPS(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 30,30 25)'),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:397
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:399
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:401
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=209;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:403
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=309;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:408
SELECT MBROVERLAPS(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 30,30 25)'),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:410
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:412
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:414
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=209;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:416
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=309;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:418
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:423
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:425
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_bottom_left));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:427
SELECT MBROVERLAPS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=110 and fid2=105;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:432
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:434
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:436
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)')) FROM gis_geometrycollection WHERE fid=111;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:438
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)')) FROM gis_geometrycollection WHERE fid=311;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:440
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)')) FROM gis_geometrycollection WHERE fid=411;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:445
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:447
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:449
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=111;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:451
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=311;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:453
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=411;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:458
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:460
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:462
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_lines_near_horizontal)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:467
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT('POLYGON((11 15,19 15,19 10,11 15))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:469
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:471
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_elem_horizontal_2));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:473
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_elem_horizontal_3));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:476
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT('POLYGON((11 15,19 15,11 15))')) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:482
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT('MULTIPOLYGON(((11 15,19 15,11 15)),((25 0,0 15,25 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:484
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:486
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_of_elems_2));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:488
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_of_elems_3));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:491
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT('MULTIPOLYGON(((11 15,19 15,11 15)),((25 0,0 15,25 0)))')) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:496
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:500
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems_2));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:502
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems_3));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:504
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:506
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:511
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:513
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:515
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_center_2));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:517
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_center_3));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:519
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:524
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:526
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:528
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:530
SELECT MBROVERLAPS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=114 and fid2=108;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:535
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:537
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:539
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_horizontal_2));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:541
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_horizontal_3));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:543
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:548
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT('MULTILINESTRING((0 5,15 25,0 15))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:550
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:552
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal_3));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:554
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT('MULTILINESTRING((0 5,15 25,0 15))')) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:559
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:561
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:563
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_horizontal_2));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:565
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_horizontal_3));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:567
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:572
SELECT MBROVERLAPS(ST_GEOMFROMTEXT('MULTILINESTRING((0 25,25 0,25 30))'),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:574
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:576
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:581
SELECT MBROVERLAPS(ST_GEOMFROMTEXT('MULTILINESTRING((0 25,25 0,25 30))'),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:583
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:585
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:587
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:592
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:594
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:596
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:598
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=200;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:600
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:602
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:607
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:609
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT('MULTIPOINT(0 0,30 25)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:611
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:613
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:615
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:620
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:622
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:624
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:626
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:628
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:630
SELECT MBROVERLAPS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=100 and fid2=111;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:635
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:637
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:639
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:641
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:643
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:648
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:650
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:652
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:654
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:656
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:661
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:663
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:665
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:667
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:669
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:674
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:676
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:678
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:680
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:682
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:684
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:689
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:691
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('POINT(30 30)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:693
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:695
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:700
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:702
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTIPOINT(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:704
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:706
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:711
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:713
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('LINESTRING(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:715
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:717
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:722
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:724
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTILINESTRING((0 30,30 30,0 35))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:726
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:728
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:733
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:735
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:737
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('POLYGON((0 0,15 25,35 0,0 0,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:739
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:741
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=303;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:743
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:748
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:750
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,15 25,35 0,0 0,0 0),(5 0,15 25,25 0,15 5,5 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:752
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:754
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=303;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:756
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:758
SELECT MBROVERLAPS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:763
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:765
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:767
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=303;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:769
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:771
SELECT MBROVERLAPS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=115;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:773
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:778
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:780
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('POINT(30 30)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:782
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:784
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:789
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:791
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTIPOINT(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:793
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:795
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:800
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:802
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('LINESTRING(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:804
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:806
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:811
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:813
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTILINESTRING((0 30,30 30,0 35))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:815
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:817
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:822
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:824
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:826
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('POLYGON((0 0,15 25,35 0,0 0,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:828
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:830
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=315;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:832
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:837
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:839
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,15 25,35 0,0 0,0 0),(5 0,15 25,25 0,15 5,5 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:841
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:843
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=315;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:845
SELECT MBROVERLAPS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:847
SELECT MBROVERLAPS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=115 and fid2=115;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:852
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:862
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:871
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_center),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:873
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:875
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=105;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:877
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:879
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POINT(10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:884
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_bottom_left),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:886
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:888
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=106;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:890
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:892
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:894
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:896
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POINT(10 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:898
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:903
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:905
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:907
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:909
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:911
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:913
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0,20 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:915
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:920
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:922
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:924
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:926
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:928
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POINT(10 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0),(5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:930
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:932
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0),(5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:937
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:939
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:941
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:943
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:945
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:947
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:949
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:951
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:956
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:958
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POINT(-0.01 0)'),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:960
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:962
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:964
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0)),((10 10,10 20,20 20,20 10,10 10)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:966
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:968
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:973
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:975
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POINT(-0.01 0)'),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:977
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:979
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:981
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:983
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(5 5))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:985
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOINT(0 0,5 5,10 10),GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:987
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POLYGON((0 0,10 0,10 10,0 10,0 0))))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:989
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POLYGON((0 0,10 0,10 10,0 10,0 0))))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:994
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:996
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:998
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_bottom_left)) FROM gis_geometrycollection WHERE fid=108;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1003
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1005
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1007
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=208;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1009
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=308;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1011
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=408;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1016
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1018
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1020
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=209;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1022
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=309;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1024
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=409;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1029
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1031
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1033
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_lines_near_horizontal)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1038
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1040
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1042
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_elem_horizontal)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1044
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_elem_horizontal)) FROM gis_geometrycollection WHERE fid=209;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1046
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_elem_horizontal)) FROM gis_geometrycollection WHERE fid=309;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1048
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_elem_horizontal)) FROM gis_geometrycollection WHERE fid=409;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1053
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 30,30 25)'),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1055
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1057
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1059
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=209;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1061
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=309;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1066
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 30,30 25)'),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1068
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1070
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1072
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=209;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1074
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=309;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1076
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1081
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1083
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_bottom_left));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1085
SELECT ST_OVERLAPS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=110 and fid2=105;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1090
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1092
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1094
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)')) FROM gis_geometrycollection WHERE fid=111;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1096
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)')) FROM gis_geometrycollection WHERE fid=311;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1098
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)')) FROM gis_geometrycollection WHERE fid=411;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1103
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1105
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1107
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=111;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1109
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=311;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1111
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=411;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1116
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1118
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1120
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_lines_near_horizontal)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1125
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT('POLYGON((11 15,19 15,19 10,11 15))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1127
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1129
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_elem_horizontal_2));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1131
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_elem_horizontal_3));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1134
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT('POLYGON((11 15,19 15,11 15))')) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1140
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT('MULTIPOLYGON(((11 15,19 15,11 15)),((25 0,0 15,25 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1142
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1144
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_of_elems_2));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1146
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_of_elems_3));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1149
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT('MULTIPOLYGON(((11 15,19 15,11 15)),((25 0,0 15,25 0)))')) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1154
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1158
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems_2));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1160
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems_3));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1162
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1164
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1169
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1171
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1173
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_center_2));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1175
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_center_3));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1177
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1182
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1184
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1186
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1188
SELECT ST_OVERLAPS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=114 and fid2=108;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1193
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1195
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1197
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_horizontal_2));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1199
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_horizontal_3));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1201
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1206
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT('MULTILINESTRING((0 5,15 25,0 15))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1208
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1210
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal_3));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1212
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT('MULTILINESTRING((0 5,15 25,0 15))')) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1217
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1219
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1221
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_horizontal_2));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1223
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_horizontal_3));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1225
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1230
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('MULTILINESTRING((0 25,25 0,25 30))'),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1232
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1234
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1239
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('MULTILINESTRING((0 25,25 0,25 30))'),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1241
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1243
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1245
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1250
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1252
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1254
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1256
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=200;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1258
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1260
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1265
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1267
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT('MULTIPOINT(0 0,30 25)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1269
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1271
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1273
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1278
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1280
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1282
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1284
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1286
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1288
SELECT ST_OVERLAPS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=100 and fid2=111;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1293
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1295
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1297
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1299
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1301
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1306
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1308
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1310
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1312
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1314
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1316
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0),(2 2,2 4,4 4,4 2,2 2))'), ST_GEOMFROMTEXT('POLYGON((0 0,0 5,5 5,5 0,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1318
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0),(2 2,2 4,4 4,4 2,2 2),(6 6,6 8,8 8,8 6,6 6))'),
                   ST_GEOMFROMTEXT('POLYGON((0 0,0 5,5 5,5 0,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1324
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1326
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1328
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1330
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1332
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1337
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1339
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1341
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1343
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1345
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1347
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1352
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1354
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('POINT(30 30)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1356
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1358
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1363
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1365
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTIPOINT(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1367
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1369
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1374
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1376
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('LINESTRING(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1378
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1380
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1385
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1387
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTILINESTRING((0 30,30 30,0 35))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1389
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1391
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1396
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1398
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1400
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('POLYGON((0 0,15 25,35 0,0 0,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1402
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1404
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=303;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1406
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1408
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0)),((0 0,0 -10,-10 -10,-10 0,0 0)))'),
                   ST_GEOMFROMTEXT('POLYGON((0 0,0 5,5 5,5 0,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1411
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0)),((0 0,0 -10,-10 -10,-10 0,0 0)))'),
                   ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1417
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1419
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,15 25,35 0,0 0,0 0),(5 0,15 25,25 0,15 5,5 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1421
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1423
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=303;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1425
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1427
SELECT ST_OVERLAPS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1432
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1434
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1436
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=303;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1438
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1440
SELECT ST_OVERLAPS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=115;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1442
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1447
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1449
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('POINT(30 30)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1451
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1453
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1458
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1460
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTIPOINT(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1462
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1464
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1469
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1471
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('LINESTRING(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1473
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1475
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1480
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1482
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTILINESTRING((0 30,30 30,0 35))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1484
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1486
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1491
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1493
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1495
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('POLYGON((0 0,15 25,35 0,0 0,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1497
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1499
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=315;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1501
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1506
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1508
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,15 25,35 0,0 0,0 0),(5 0,15 25,25 0,15 5,5 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1510
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1512
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=315;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1514
SELECT ST_OVERLAPS(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1516
SELECT ST_OVERLAPS(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=115 and fid2=115;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1521
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1531
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1540
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_top,0),ST_GEOMFROMTEXT(@star_center,0));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1542
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_top,4145),ST_GEOMFROMTEXT(@star_center,4145));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1544
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_top,2000),ST_GEOMFROMTEXT(@star_center,2000));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1546
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_top,4326),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1548
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_top,4135),ST_GEOMFROMTEXT(@star_center,4135));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1559
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_top,-1),ST_GEOMFROMTEXT(@star_center,-1));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1562
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_top,-1024),ST_GEOMFROMTEXT(@star_center,-1024));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1565
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_top,4294967295000),ST_GEOMFROMTEXT(@star_center,4294967295000));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1570
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_top,0),ST_GEOMFROMTEXT(@star_center,0));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1572
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_top,4145),ST_GEOMFROMTEXT(@star_center,4145));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1574
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_top,2000),ST_GEOMFROMTEXT(@star_center,2000));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1576
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_top,4326),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1578
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_top,4135),ST_GEOMFROMTEXT(@star_center,4135));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1589
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_top,-1),ST_GEOMFROMTEXT(@star_center,-1));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1592
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_top,-1024),ST_GEOMFROMTEXT(@star_center,-1024));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1595
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_top,4294967295000),ST_GEOMFROMTEXT(@star_center,4294967295000));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1605
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1608
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_top,4145),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1613
SELECT ST_OVERLAPS(NULL,ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1615
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_of_elems),NULL);
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1617
SELECT ST_OVERLAPS(g,NULL) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1619
SELECT ST_OVERLAPS(NULL,NULL);
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1621
SELECT ST_OVERLAPS(fid,NULL) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1624
SELECT ST_OVERLAPS(fid,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1627
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_of_elems),fid) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1630
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POINT(a 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1633
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POINT(! 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1636
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POINT('!' 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1639
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POINT(12,34 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1642
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('LINESTRING(a 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1645
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('LINESTRING(0 0,! 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1648
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('LINESTRING('!' 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1651
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('LINESTRING(12,34 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1654
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POLYGON((a 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1657
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POLYGON((0 0,! 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1660
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POLYGON(('!' 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1663
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1666
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1669
SELECT ST_OVERLAPS(,);
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1672
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT(@star_of_elems),);
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1675
SELECT ST_OVERLAPS(,ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1681
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1684
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_top,4145),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1689
SELECT MBROVERLAPS(NULL,ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1691
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_of_elems),NULL);
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1693
SELECT MBROVERLAPS(g,NULL) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1695
SELECT MBROVERLAPS(NULL,NULL);
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1697
SELECT MBROVERLAPS(fid,NULL) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1700
SELECT MBROVERLAPS(fid,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1703
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_of_elems),fid) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1706
SELECT MBROVERLAPS(ST_GEOMFROMTEXT('POINT(a 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1709
SELECT MBROVERLAPS(ST_GEOMFROMTEXT('POINT(! 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1712
SELECT MBROVERLAPS(ST_GEOMFROMTEXT('POINT('!' 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1715
SELECT MBROVERLAPS(ST_GEOMFROMTEXT('POINT(12,34 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1718
SELECT MBROVERLAPS(ST_GEOMFROMTEXT('LINESTRING(a 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1721
SELECT MBROVERLAPS(ST_GEOMFROMTEXT('LINESTRING(0 0,! 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1724
SELECT MBROVERLAPS(ST_GEOMFROMTEXT('LINESTRING('!' 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1727
SELECT MBROVERLAPS(ST_GEOMFROMTEXT('LINESTRING(12,34 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1730
SELECT MBROVERLAPS(ST_GEOMFROMTEXT('POLYGON((a 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1733
SELECT MBROVERLAPS(ST_GEOMFROMTEXT('POLYGON((0 0,! 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1736
SELECT MBROVERLAPS(ST_GEOMFROMTEXT('POLYGON(('!' 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1739
SELECT MBROVERLAPS(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1742
SELECT MBROVERLAPS(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1745
SELECT MBROVERLAPS(,);
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1748
SELECT MBROVERLAPS(ST_GEOMFROMTEXT(@star_of_elems),);
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1751
SELECT MBROVERLAPS(,ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1842
SELECT ST_OVERLAPS(a.g, b.g) FROM t1 AS a JOIN t1 AS b;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1843
SELECT MBROVERLAPS(a.g, b.g) FROM t1 AS a JOIN t1 AS b;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1845
SELECT ST_OVERLAPS(ST_SRID(a.g, 4326), ST_SRID(b.g, 4326))
FROM t1 AS a JOIN t1 AS b;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1847
SELECT MBROVERLAPS(ST_SRID(a.g, 4326), ST_SRID(b.g, 4326))
FROM t1 AS a JOIN t1 AS b;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1861
SELECT ST_OVERLAPS(
  ST_GEOMFROMTEXT('POINT(0 0)', 0),
  ST_GEOMFROMTEXT('POINT(0 0)', 0)
);
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1865
SELECT MBROVERLAPS(
  ST_GEOMFROMTEXT('POINT(0 0)', 0),
  ST_GEOMFROMTEXT('POINT(0 0)', 0)
);
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1871
SELECT ST_OVERLAPS(
  ST_GEOMFROMTEXT('POINT(0 0)', 2000),
  ST_GEOMFROMTEXT('POINT(0 0)', 2000)
);
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1875
SELECT MBROVERLAPS(
  ST_GEOMFROMTEXT('POINT(0 0)', 2000),
  ST_GEOMFROMTEXT('POINT(0 0)', 2000)
);
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1881
SELECT ST_OVERLAPS(
  ST_GEOMFROMTEXT('POINT(0 0)', 4326),
  ST_GEOMFROMTEXT('POINT(0 0)', 4326)
);
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1885
SELECT MBROVERLAPS(
  ST_GEOMFROMTEXT('POINT(0 0)', 4326),
  ST_GEOMFROMTEXT('POINT(0 0)', 4326)
);
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1909
SELECT ST_Overlaps(@pt_lat_minus_91, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1911
SELECT ST_Overlaps(@pt_lat_plus_91, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1913
SELECT ST_Overlaps(@pt_long_minus_181, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1915
SELECT ST_Overlaps(@pt_long_plus_181, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1917
SELECT MBROverlaps(@pt_lat_minus_91, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1919
SELECT MBROverlaps(@pt_lat_plus_91, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1921
SELECT MBROverlaps(@pt_long_minus_181, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1923
SELECT MBROverlaps(@pt_long_plus_181, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1933
INSERT INTO t1 (id, c) VALUES
  (0, ST_GeomFromText('POLYGON((0 0, 1 0, 1 1, 0 1, 0 0))')),
  (1, ST_GeomFromText('POLYGON((1 1, 2 1, 2 2, 1 2, 1 1))')),
  (2, ST_GeomFromText('POLYGON((2 2, 3 2, 3 3, 2 3, 2 2))')),
  (3, ST_GeomFromText('POLYGON((3 3, 4 3, 4 4, 3 4, 3 3))')),
  (4, ST_GeomFromText('POLYGON((4 4, 5 4, 5 5, 4 5, 4 4))')),
  (5, ST_GeomFromText('POLYGON((5 5.00001, 6 5.00001, 6 10, 5 10, 5 5.00001))')),
  (6, ST_GeomFromText('POLYGON((6 6, 7 6, 7 7, 6 7, 6 6))')),
  (7, ST_GeomFromText('POLYGON((7 7, 8 7, 8 8, 7 8, 7 7))'));
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1952
SELECT id, ST_AsText(c)
  FROM t1 IGNORE INDEX(c_idx)
  WHERE ST_Overlaps(c, @cart_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1956
SELECT id, ST_AsText(c)
  FROM t1 FORCE INDEX(c_idx)
  WHERE ST_Overlaps(c, @cart_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1962
SELECT id, ST_AsText(g)
  FROM t1 IGNORE INDEX(g_idx)
  WHERE ST_Overlaps(g, @geo_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1966
SELECT id, ST_AsText(g)
  FROM t1 FORCE INDEX(g_idx)
  WHERE ST_Overlaps(g, @geo_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1972
SELECT id, ST_AsText(c)
  FROM t1 IGNORE INDEX(c_idx)
  WHERE MBROverlaps(c, @cart_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1976
SELECT id, ST_AsText(c)
  FROM t1 FORCE INDEX(c_idx)
  WHERE MBROverlaps(c, @cart_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1980
SELECT id, ST_AsText(c)
  FROM t1 IGNORE INDEX(c_idx)
  WHERE MBROverlaps(c, @cart_mpt)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1984
SELECT id, ST_AsText(c)
  FROM t1 FORCE INDEX(c_idx)
  WHERE MBROverlaps(c, @cart_mpt)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1990
SELECT id, ST_AsText(g)
  FROM t1 IGNORE INDEX(g_idx)
  WHERE MBROverlaps(g, @geo_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1994
SELECT id, ST_AsText(g)
  FROM t1 FORCE INDEX(g_idx)
  WHERE MBROverlaps(g, @geo_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:1998
SELECT id, ST_AsText(g)
  FROM t1 IGNORE INDEX(g_idx)
  WHERE MBROverlaps(g, @geo_mpt)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:2002
SELECT id, ST_AsText(g)
  FROM t1 FORCE INDEX(g_idx)
  WHERE MBROverlaps(g, @geo_mpt)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:2013
SELECT MBROverlaps(
  ST_GeomFromText('LINESTRING(0 0, 0 2)'),
  ST_GeomFromText('LINESTRING(-1 1, 1 1)')
) AS should_be_true;
--#
-- source: suite/gis/t/spatial_testing_functions_overlaps.test:2018
SELECT MBROverlaps(
  ST_GeomFromText('LINESTRING(-1 0, 1 0)', 4326),
  ST_GeomFromText('LINESTRING(0 -1, 0 1)', 4326)
) AS should_be_true;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:216
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_center),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:218
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:220
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=105;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:222
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:224
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POINT(10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:229
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_bottom_left),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:231
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:233
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=106;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:235
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:237
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:239
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:241
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('POINT(10 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:243
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:248
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:250
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:252
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:254
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:256
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:258
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0,20 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:260
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:265
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:267
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:269
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:271
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:273
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('POINT(10 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0),(5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:275
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:277
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0),(5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:282
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:284
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_center),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:286
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:288
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:290
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:292
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:294
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:296
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:298
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:303
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:305
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('POINT(-0.01 0)'),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:307
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:309
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:311
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0)),((10 10,10 20,20 20,20 10,10 10)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:313
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:315
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:320
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:322
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('POINT(-0.01 0)'),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:324
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:326
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:328
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:330
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(5 5))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:332
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOINT(0 0,5 5,10 10),GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:334
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POLYGON((0 0,10 0,10 10,0 10,0 0))))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:336
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POLYGON((0 0,10 0,10 10,0 10,0 0))))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:341
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:343
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:345
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_bottom_left)) FROM gis_geometrycollection WHERE fid=108;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:350
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:352
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:354
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=208;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:356
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=308;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:361
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:363
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:365
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=209;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:367
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=309;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:372
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:374
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:376
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_lines_near_horizontal)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:381
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:383
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:385
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_elem_horizontal)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:387
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_elem_horizontal)) FROM gis_geometrycollection WHERE fid=209;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:389
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_elem_horizontal)) FROM gis_geometrycollection WHERE fid=309;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:394
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 30,30 25)'),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:396
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:398
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:400
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=209;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:402
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=309;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:407
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 30,30 25)'),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:409
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:411
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:413
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=209;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:415
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=309;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:417
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:422
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:424
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_bottom_left));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:426
SELECT MBRTOUCHES(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=110 and fid2=105;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:431
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:433
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:435
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)')) FROM gis_geometrycollection WHERE fid=111;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:437
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)')) FROM gis_geometrycollection WHERE fid=311;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:439
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)')) FROM gis_geometrycollection WHERE fid=411;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:444
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:446
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:448
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=111;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:450
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=311;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:452
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=411;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:457
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:459
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:461
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_lines_near_horizontal)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:466
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT('POLYGON((11 15,19 15,19 10,11 15))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:468
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:470
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_elem_horizontal_2));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:472
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_elem_horizontal_3));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:475
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT('POLYGON((11 15,19 15,11 15))')) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:481
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT('MULTIPOLYGON(((11 15,19 15,11 15)),((25 0,0 15,25 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:483
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:485
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_of_elems_2));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:487
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_of_elems_3));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:490
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT('MULTIPOLYGON(((11 15,19 15,11 15)),((25 0,0 15,25 0)))')) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:495
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_line_horizontal),
                  ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOLYGON(((5 0,15 25,25 0,15 5,5 0)),((25 0,0 15,30 15,22 10,25 0))),'
                                                  'POLYGON((5 0,7 10,0 15,10 15,15 25,20 15,30 15,22 10,25 0,15 5,5 0)),'
                                                  'LINESTRING(15 25,15 10),'
                                                  'MULTIPOINT(5 0,25 0),'
                                                  'POINT(15 25))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:502
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:504
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems_2));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:506
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems_3));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:508
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOLYGON(((5 0,15 25,25 0,15 5,5 0)),((25 0,0 15,30 15,22 10,25 0))),'
                                                    'POLYGON((5 0,7 10,0 15,10 15,15 25,20 15,30 15,22 10,25 0,15 5,5 0)),'
                                                    'LINESTRING(15 25,15 10),'
                                                    'MULTIPOINT(5 0,25 0),'
                                                    'POINT(15 25))')) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:514
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:519
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:521
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:523
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_center_2));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:525
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_center_3));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:527
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:532
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:534
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:536
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:538
SELECT MBRTOUCHES(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=114 and fid2=108;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:543
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:545
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:547
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_horizontal_2));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:549
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_horizontal_3));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:551
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:556
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT('MULTILINESTRING((0 5,15 25,0 15))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:558
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:560
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal_3));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:562
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT('MULTILINESTRING((0 5,15 25,0 15))')) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:567
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:569
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:571
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_horizontal_2));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:573
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_horizontal_3));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:575
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:580
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('MULTILINESTRING((0 25,25 0,25 30))'),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:582
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:584
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:589
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('MULTILINESTRING((0 25,25 0,25 30))'),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:591
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:593
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:595
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:600
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_bottom_left));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:602
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:604
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:606
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=200;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:608
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:610
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:615
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:617
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT('MULTIPOINT(0 0,30 25)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:619
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:621
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:623
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:628
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:630
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:632
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:634
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:636
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:638
SELECT MBRTOUCHES(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=100 and fid2=111;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:643
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:645
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:647
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:649
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:651
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:656
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:658
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:660
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT('POLYGON((25 0,25 5,30 0,25 0))')) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:662
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT('POLYGON((25 15,25 20,30 15,25 15))')) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:664
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:669
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:671
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:673
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT('MULTIPOLYGON(((25 0,25 5,30 0,25 0)),((25 15,25 20,30 15,25 15)))')) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:675
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:677
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:682
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:684
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:686
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:688
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:690
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:695
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:697
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('POINT(30 30)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:699
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:701
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:706
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:708
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTIPOINT(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:710
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:712
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:717
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:719
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('LINESTRING(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:721
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:723
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:728
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:730
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTILINESTRING((0 30,30 30,0 35))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:732
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:734
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:739
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:741
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('POLYGON((25 0,25 5,30 0,25 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:743
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('POLYGON((0 0,15 25,35 0,0 0,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:745
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:747
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=303;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:749
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:754
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTIPOLYGON(((25 0,25 5,30 0,25 0)),((25 15,25 20,30 15,25 15)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:756
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,15 25,35 0,0 0,0 0),(5 0,15 25,25 0,15 5,5 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:758
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:760
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=303;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:762
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:764
SELECT MBRTOUCHES(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:769
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:771
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=303;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:773
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:775
SELECT MBRTOUCHES(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=115;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:777
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:782
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:784
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('POINT(30 30)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:786
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:788
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:793
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:795
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTIPOINT(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:797
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:799
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:806
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:808
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('LINESTRING(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:810
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:812
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:819
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:821
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTILINESTRING((0 30,30 30,0 35))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:823
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:825
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:830
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:832
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('POLYGON((25 0,25 5,30 0,25 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:834
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('POLYGON((0 0,15 25,35 0,0 0,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:836
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:838
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=315;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:840
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:845
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTIPOLYGON(((25 0,25 5,30 0,25 0)),((25 15,25 20,30 15,25 15)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:847
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,15 25,35 0,0 0,0 0),(5 0,15 25,25 0,15 5,5 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:849
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:851
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=315;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:853
SELECT MBRTOUCHES(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:855
SELECT MBRTOUCHES(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=115 and fid2=115;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:868
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:877
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_center),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:879
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:881
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=105;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:883
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:885
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POINT(10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:890
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_bottom_left),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:892
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:894
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=106;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:896
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:898
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:900
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:902
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POINT(10 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:904
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:909
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:911
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:913
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:915
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:917
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:919
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0,20 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:921
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:926
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:928
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:930
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:932
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:934
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POINT(10 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0),(5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:936
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:938
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0),(5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:943
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:945
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_center),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:947
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:949
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:951
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:953
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:955
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:957
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:959
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:964
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:966
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POINT(-0.01 0)'),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:968
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:970
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:972
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0)),((10 10,10 20,20 20,20 10,10 10)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:974
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:976
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:981
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:983
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POINT(-0.01 0)'),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:985
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:987
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:989
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:991
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(5 5))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:993
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOINT(0 0,5 5,10 10),GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:995
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POLYGON((0 0,10 0,10 10,0 10,0 0))))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:997
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POLYGON((0 0,10 0,10 10,0 10,0 0))))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1002
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1004
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1006
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_bottom_left)) FROM gis_geometrycollection WHERE fid=108;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1011
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1013
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1015
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=208;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1017
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=308;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1022
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1024
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1026
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=209;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1028
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=309;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1033
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1035
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1037
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_lines_near_horizontal)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1042
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1044
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1046
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_elem_horizontal)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1048
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_elem_horizontal)) FROM gis_geometrycollection WHERE fid=209;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1050
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_elem_horizontal)) FROM gis_geometrycollection WHERE fid=309;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1055
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 30,30 25)'),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1057
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1059
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1061
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=209;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1063
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=309;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1068
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 30,30 25)'),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1070
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1072
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1074
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=209;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1076
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=309;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1078
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1083
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1085
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_bottom_left));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1087
SELECT ST_TOUCHES(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=110 and fid2=105;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1092
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1094
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1096
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)')) FROM gis_geometrycollection WHERE fid=111;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1098
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)')) FROM gis_geometrycollection WHERE fid=311;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1100
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)')) FROM gis_geometrycollection WHERE fid=411;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1105
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1107
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1109
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=111;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1111
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=311;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1113
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=411;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1118
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1120
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1122
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_lines_near_horizontal)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1127
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT('POLYGON((11 15,19 15,19 10,11 15))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1129
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1131
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_elem_horizontal_2));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1133
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_elem_horizontal_3));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1135
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT('POLYGON((11 15,19 15,19 25,11 15,11 15))')) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1140
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT('MULTIPOLYGON(((11 15,19 15,19 25,11 15,11 15)),((25 0,0 15,25 10,25 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1142
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1144
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_of_elems_2));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1146
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_of_elems_3));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1148
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT('MULTIPOLYGON(((11 15,19 15,19 25,11 15,11 15)),((25 0,0 15,25 10,25 0)))')) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1153
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1155
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems_2));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1157
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems_3));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1159
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1161
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1166
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1168
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1170
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_center_2));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1172
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_center_3));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1174
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1179
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1181
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1183
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1185
SELECT ST_TOUCHES(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=114 and fid2=108;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1190
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1192
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1194
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_horizontal_2));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1196
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_horizontal_3));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1198
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1203
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT('MULTILINESTRING((0 5,15 25,0 15))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1205
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1207
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal_3));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1209
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT('MULTILINESTRING((0 5,15 25,0 15))')) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1214
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1216
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1218
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_horizontal_2));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1220
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_horizontal_3));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1222
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1227
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('MULTILINESTRING((0 25,25 0,25 30))'),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1229
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1231
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1236
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('MULTILINESTRING((0 25,25 0,25 30))'),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1238
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1240
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1242
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1247
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_bottom_left));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1249
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1251
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1253
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=200;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1255
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1257
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1262
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1264
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT('MULTIPOINT(0 0,30 25)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1266
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1268
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1270
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1275
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1277
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1279
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1281
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1283
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1285
SELECT ST_TOUCHES(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=100 and fid2=111;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1290
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1292
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1294
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1296
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1298
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1303
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1305
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1307
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT('POLYGON((25 0,25 5,30 0,25 0))')) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1309
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT('POLYGON((25 15,25 20,30 15,25 15))')) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1311
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1316
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1318
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1320
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT('MULTIPOLYGON(((25 0,25 5,30 0,25 0)),((25 15,25 20,30 15,25 15)))')) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1322
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1324
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1329
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1331
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1333
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1335
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1337
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1342
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1344
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('POINT(30 30)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1346
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1348
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1353
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1355
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTIPOINT(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1357
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1359
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1364
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1366
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('LINESTRING(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1368
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1370
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1372
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0)),((0 0,0 -10,-10 -10,-10 0,0 0)))'), ST_GEOMFROMTEXT('LINESTRING(5 5,0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1374
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0)),((0 0,0 -10,-10 -10,-10 0,0 0)))'), ST_GEOMFROMTEXT('LINESTRING(5 5,0 0,0 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1379
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1381
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTILINESTRING((0 30,30 30,0 35))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1383
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1385
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1390
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1392
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('POLYGON((25 0,25 5,30 0,25 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1394
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('POLYGON((0 0,15 25,35 0,0 0,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1396
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1398
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=303;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1400
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1405
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTIPOLYGON(((25 0,25 5,30 0,25 0)),((25 15,25 20,30 15,25 15)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1407
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,15 25,35 0,0 0,0 0),(5 0,15 25,25 0,15 5,5 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1409
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1411
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=303;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1413
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1415
SELECT ST_TOUCHES(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1420
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1422
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=303;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1424
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1426
SELECT ST_TOUCHES(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=115;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1428
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1433
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1435
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('POINT(30 30)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1437
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1439
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1444
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1446
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTIPOINT(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1448
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1450
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1455
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1457
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('LINESTRING(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1459
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1461
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1466
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1468
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTILINESTRING((0 30,30 30,0 35))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1470
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1472
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1477
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1479
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('POLYGON((25 0,25 5,30 0,25 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1481
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('POLYGON((0 0,15 25,35 0,0 0,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1483
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1485
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=315;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1487
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1492
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTIPOLYGON(((25 0,25 5,30 0,25 0)),((25 15,25 20,30 15,25 15)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1494
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,15 25,35 0,0 0,0 0),(5 0,15 25,25 0,15 5,5 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1496
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1498
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=315;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1500
SELECT ST_TOUCHES(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1502
SELECT ST_TOUCHES(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=115 and fid2=115;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1515
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1524
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_top,0),ST_GEOMFROMTEXT(@star_center,0));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1527
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_top,-1024),ST_GEOMFROMTEXT(@star_center,-1024));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1533
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_top,4294967295000),ST_GEOMFROMTEXT(@star_center,4294967295000));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1538
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_top,0),ST_GEOMFROMTEXT(@star_center,0));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1541
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_top,-1024),ST_GEOMFROMTEXT(@star_center,-1024));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1547
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_top,4294967295000),ST_GEOMFROMTEXT(@star_center,4294967295000));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1557
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1560
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_top,4135),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1565
SELECT ST_TOUCHES(NULL,ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1567
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_of_elems),NULL);
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1569
SELECT ST_TOUCHES(g,NULL) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1571
SELECT ST_TOUCHES(NULL,NULL);
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1573
SELECT ST_TOUCHES(fid,NULL) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1576
SELECT ST_TOUCHES(fid,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1579
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_of_elems),fid) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1582
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POINT(a 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1585
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POINT(! 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1588
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POINT('!' 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1591
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POINT(12,34 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1594
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('LINESTRING(a 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1597
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('LINESTRING(0 0,! 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1600
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('LINESTRING('!' 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1603
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('LINESTRING(12,34 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1606
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POLYGON((a 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1609
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POLYGON((0 0,! 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1612
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POLYGON(('!' 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1615
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1618
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1621
SELECT ST_TOUCHES(,);
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1624
SELECT ST_TOUCHES(ST_GEOMFROMTEXT(@star_of_elems),);
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1627
SELECT ST_TOUCHES(,ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1633
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1636
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_top,4145),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1641
SELECT MBRTOUCHES(NULL,ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1643
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_of_elems),NULL);
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1645
SELECT MBRTOUCHES(g,NULL) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1647
SELECT MBRTOUCHES(NULL,NULL);
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1649
SELECT MBRTOUCHES(fid,NULL) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1652
SELECT MBRTOUCHES(fid,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1655
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_of_elems),fid) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1658
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('POINT(a 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1661
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('POINT(! 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1664
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('POINT('!' 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1667
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('POINT(12,34 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1670
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('LINESTRING(a 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1673
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('LINESTRING(0 0,! 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1676
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('LINESTRING('!' 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1679
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('LINESTRING(12,34 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1682
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('POLYGON((a 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1685
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('POLYGON((0 0,! 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1688
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('POLYGON(('!' 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1691
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1694
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1697
SELECT MBRTOUCHES(,);
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1700
SELECT MBRTOUCHES(ST_GEOMFROMTEXT(@star_of_elems),);
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1703
SELECT MBRTOUCHES(,ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1794
SELECT ST_TOUCHES(a.g, b.g) FROM t1 AS a JOIN t1 AS b;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1795
SELECT MBRTOUCHES(a.g, b.g) FROM t1 AS a JOIN t1 AS b;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1797
SELECT ST_TOUCHES(ST_SRID(a.g, 4326), ST_SRID(b.g, 4326))
FROM t1 AS a JOIN t1 AS b;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1799
SELECT MBRTOUCHES(ST_SRID(a.g, 4326), ST_SRID(b.g, 4326))
FROM t1 AS a JOIN t1 AS b;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1813
SELECT ST_TOUCHES(
  ST_GEOMFROMTEXT('POINT(0 0)', 0),
  ST_GEOMFROMTEXT('POINT(0 0)', 0)
);
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1817
SELECT MBRTOUCHES(
  ST_GEOMFROMTEXT('POINT(0 0)', 0),
  ST_GEOMFROMTEXT('POINT(0 0)', 0)
);
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1823
SELECT ST_TOUCHES(
  ST_GEOMFROMTEXT('POINT(0 0)', 2000),
  ST_GEOMFROMTEXT('POINT(0 0)', 2000)
);
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1827
SELECT MBRTOUCHES(
  ST_GEOMFROMTEXT('POINT(0 0)', 2000),
  ST_GEOMFROMTEXT('POINT(0 0)', 2000)
);
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1833
SELECT ST_TOUCHES(
  ST_GEOMFROMTEXT('POINT(0 0)', 4326),
  ST_GEOMFROMTEXT('POINT(0 0)', 4326)
);
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1837
SELECT MBRTOUCHES(
  ST_GEOMFROMTEXT('POINT(0 0)', 4326),
  ST_GEOMFROMTEXT('POINT(0 0)', 4326)
);
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1861
SELECT ST_Touches(@pt_lat_minus_91, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1863
SELECT ST_Touches(@pt_lat_plus_91, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1865
SELECT ST_Touches(@pt_long_minus_181, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1867
SELECT ST_Touches(@pt_long_plus_181, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1869
SELECT MBRTouches(@pt_lat_minus_91, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1871
SELECT MBRTouches(@pt_lat_plus_91, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1873
SELECT MBRTouches(@pt_long_minus_181, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1875
SELECT MBRTouches(@pt_long_plus_181, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1885
INSERT INTO t1 (id, c) VALUES
  (0, ST_GeomFromText('POINT(0 0)')),
  (1, ST_GeomFromText('POINT(1 1)')),
  (2, ST_GeomFromText('POINT(2 2)')),
  (3, ST_GeomFromText('POINT(3 3)')),
  (4, ST_GeomFromText('POINT(4 4)')),
  (5, ST_GeomFromText('POINT(5 5.00001)')),
  (6, ST_GeomFromText('POINT(6 6)')),
  (7, ST_GeomFromText('LINESTRING(0 5, 10 5)'));
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1904
SELECT id, ST_AsText(c)
  FROM t1 IGNORE INDEX(c_idx)
  WHERE ST_Touches(c, @cart_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1908
SELECT id, ST_AsText(c)
  FROM t1 FORCE INDEX(c_idx)
  WHERE ST_Touches(c, @cart_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1914
SELECT id, ST_AsText(g)
  FROM t1 IGNORE INDEX(g_idx)
  WHERE ST_Touches(g, @geo_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1918
SELECT id, ST_AsText(g)
  FROM t1 FORCE INDEX(g_idx)
  WHERE ST_Touches(g, @geo_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1924
SELECT id, ST_AsText(c)
  FROM t1 IGNORE INDEX(c_idx)
  WHERE MBRTouches(c, @cart_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1928
SELECT id, ST_AsText(c)
  FROM t1 FORCE INDEX(c_idx)
  WHERE MBRTouches(c, @cart_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1932
SELECT id, ST_AsText(c)
  FROM t1 IGNORE INDEX(c_idx)
  WHERE MBRTouches(c, @cart_mpt)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1936
SELECT id, ST_AsText(c)
  FROM t1 FORCE INDEX(c_idx)
  WHERE MBRTouches(c, @cart_mpt)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1942
SELECT id, ST_AsText(g)
  FROM t1 IGNORE INDEX(g_idx)
  WHERE MBRTouches(g, @geo_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1946
SELECT id, ST_AsText(g)
  FROM t1 FORCE INDEX(g_idx)
  WHERE MBRTouches(g, @geo_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1950
SELECT id, ST_AsText(g)
  FROM t1 IGNORE INDEX(g_idx)
  WHERE MBRTouches(g, @geo_mpt)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_touches.test:1954
SELECT id, ST_AsText(g)
  FROM t1 FORCE INDEX(g_idx)
  WHERE MBRTouches(g, @geo_mpt)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:213
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_center),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:215
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:217
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=105;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:219
SELECT MBRWITHIN(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:221
SELECT MBRWITHIN(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POINT(10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:226
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_bottom_left),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:228
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:230
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=106;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:232
SELECT MBRWITHIN(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:234
SELECT MBRWITHIN(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:236
SELECT MBRWITHIN(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:238
SELECT MBRWITHIN(ST_GEOMFROMTEXT('POINT(10 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:240
SELECT MBRWITHIN(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:245
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:247
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:249
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:251
SELECT MBRWITHIN(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:253
SELECT MBRWITHIN(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:255
SELECT MBRWITHIN(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0,20 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:257
SELECT MBRWITHIN(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:262
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:264
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:266
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:268
SELECT MBRWITHIN(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:270
SELECT MBRWITHIN(ST_GEOMFROMTEXT('POINT(10 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0),(5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:272
SELECT MBRWITHIN(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:274
SELECT MBRWITHIN(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0),(5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:279
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:281
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_center),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:283
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:285
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:287
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:289
SELECT MBRWITHIN(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:291
SELECT MBRWITHIN(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:293
SELECT MBRWITHIN(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:295
SELECT MBRWITHIN(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:300
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:302
SELECT MBRWITHIN(ST_GEOMFROMTEXT('POINT(-0.01 0)'),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:304
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:306
SELECT MBRWITHIN(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:308
SELECT MBRWITHIN(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0)),((10 10,10 20,20 20,20 10,10 10)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:310
SELECT MBRWITHIN(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:312
SELECT MBRWITHIN(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:317
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:319
SELECT MBRWITHIN(ST_GEOMFROMTEXT('POINT(-0.01 0)'),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:321
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:323
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:325
SELECT MBRWITHIN(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:327
SELECT MBRWITHIN(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(5 5))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:329
SELECT MBRWITHIN(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOINT(0 0,5 5,10 10),GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:331
SELECT MBRWITHIN(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POLYGON((0 0,10 0,10 10,0 10,0 0))))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:333
SELECT MBRWITHIN(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POLYGON((0 0,10 0,10 10,0 10,0 0))))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:338
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:340
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:342
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_bottom_left)) FROM gis_geometrycollection WHERE fid=108;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:347
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:349
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:351
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=208;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:353
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=308;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:358
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:360
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:362
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=209;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:364
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=309;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:369
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:371
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:373
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_lines_near_horizontal)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:378
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:380
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:382
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_elem_horizontal)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:384
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_elem_horizontal)) FROM gis_geometrycollection WHERE fid=209;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:386
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_elem_horizontal)) FROM gis_geometrycollection WHERE fid=309;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:391
SELECT MBRWITHIN(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 30,30 25)'),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:393
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:395
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:397
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=209;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:399
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=309;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:404
SELECT MBRWITHIN(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 30,30 25)'),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:406
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:408
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:410
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=209;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:412
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=309;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:414
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:419
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:421
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_bottom_left));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:423
SELECT MBRWITHIN(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=110 and fid2=105;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:428
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:430
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:432
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)')) FROM gis_geometrycollection WHERE fid=111;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:434
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)')) FROM gis_geometrycollection WHERE fid=311;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:436
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)')) FROM gis_geometrycollection WHERE fid=411;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:441
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:443
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:445
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=111;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:447
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=311;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:449
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=411;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:454
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:456
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:458
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_lines_near_horizontal)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:463
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT('POLYGON((11 15,19 15,19 10,11 15))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:465
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:467
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_elem_horizontal_2));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:469
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_elem_horizontal_3));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:472
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT('POLYGON((11 15,19 15,11 15))')) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:478
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT('MULTIPOLYGON(((11 15,19 15,11 15)),((25 0,0 15,25 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:480
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:482
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_of_elems_2));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:484
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_of_elems_3));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:487
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT('MULTIPOLYGON(((11 15,19 15,11 15)),((25 0,0 15,25 0)))')) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:492
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:494
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems_2));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:496
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems_3));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:498
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:500
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:505
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:507
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:509
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_center_2));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:511
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_center_3));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:513
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:518
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:520
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:522
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:524
SELECT MBRWITHIN(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=114 and fid2=108;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:529
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:531
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:533
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_horizontal_2));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:535
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_horizontal_3));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:537
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:542
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT('MULTILINESTRING((0 5,15 25,0 15))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:544
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:546
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal_3));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:548
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT('MULTILINESTRING((0 5,15 25,0 15))')) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:553
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:555
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:557
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_horizontal_2));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:559
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_horizontal_3));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:561
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:566
SELECT MBRWITHIN(ST_GEOMFROMTEXT('MULTILINESTRING((0 25,25 0,25 30))'),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:568
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:570
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:575
SELECT MBRWITHIN(ST_GEOMFROMTEXT('MULTILINESTRING((0 25,25 0,25 30))'),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:577
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:579
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:581
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:586
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_bottom_left));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:588
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:590
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:592
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=200;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:594
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:596
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:601
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:603
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT('MULTIPOINT(0 0,30 25)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:605
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:607
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:609
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:614
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:616
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:618
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:620
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:622
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:624
SELECT MBRWITHIN(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=100 and fid2=111;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:629
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:631
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:633
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:635
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:637
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:642
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:644
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:646
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT('POLYGON((25 0,25 5,30 0,25 0))')) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:648
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT('POLYGON((25 15,25 20,30 15,25 15))')) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:650
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:655
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:657
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:659
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT('MULTIPOLYGON(((25 0,25 5,30 0,25 0)),((25 15,25 20,30 15,25 15)))')) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:661
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:663
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:668
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:670
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:672
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:674
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:676
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:681
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:683
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('POINT(30 30)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:685
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:687
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:692
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:694
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTIPOINT(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:696
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:698
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:703
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:705
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('LINESTRING(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:707
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:709
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:714
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:716
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTILINESTRING((0 30,30 30,0 35))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:718
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:720
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:725
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:727
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('POLYGON((25 0,25 5,30 0,25 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:729
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('POLYGON((0 0,15 25,35 0,0 0,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:731
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:733
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=303;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:735
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:740
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTIPOLYGON(((25 0,25 5,30 0,25 0)),((25 15,25 20,30 15,25 15)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:742
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,15 25,35 0,0 0,0 0),(5 0,15 25,25 0,15 5,5 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:744
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:746
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=303;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:748
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:750
SELECT MBRWITHIN(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:755
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:757
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=303;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:759
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:761
SELECT MBRWITHIN(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=115;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:763
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:768
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:770
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('POINT(30 30)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:772
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:774
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:779
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:781
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTIPOINT(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:783
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:785
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:790
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:792
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('LINESTRING(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:794
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:796
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:801
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:803
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTILINESTRING((0 30,30 30,0 35))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:805
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:807
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:812
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:814
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('POLYGON((25 0,25 5,30 0,25 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:816
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('POLYGON((0 0,15 25,35 0,0 0,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:818
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:820
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=315;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:822
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:827
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTIPOLYGON(((25 0,25 5,30 0,25 0)),((25 15,25 20,30 15,25 15)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:829
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,15 25,35 0,0 0,0 0),(5 0,15 25,25 0,15 5,5 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:831
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:833
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=315;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:835
SELECT MBRWITHIN(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:837
SELECT MBRWITHIN(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=115 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:848
SELECT MBRWITHIN(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=115 and fid2=115;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:850
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:859
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_center),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:861
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:863
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=105;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:865
SELECT ST_WITHIN(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:867
SELECT ST_WITHIN(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POINT(10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:872
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_bottom_left),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:874
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:876
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=106;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:878
SELECT ST_WITHIN(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:880
SELECT ST_WITHIN(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:882
SELECT ST_WITHIN(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:884
SELECT ST_WITHIN(ST_GEOMFROMTEXT('POINT(10 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:886
SELECT ST_WITHIN(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:891
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:893
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:895
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:897
SELECT ST_WITHIN(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:899
SELECT ST_WITHIN(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:901
SELECT ST_WITHIN(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0,20 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:903
SELECT ST_WITHIN(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:908
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:910
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:912
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:914
SELECT ST_WITHIN(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:916
SELECT ST_WITHIN(ST_GEOMFROMTEXT('POINT(10 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0),(5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:918
SELECT ST_WITHIN(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:920
SELECT ST_WITHIN(ST_GEOMFROMTEXT('POINT(20 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0),(5 0,10 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:925
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:927
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_center),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:929
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:931
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:933
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:935
SELECT ST_WITHIN(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:937
SELECT ST_WITHIN(ST_GEOMFROMTEXT('POINT(5 0)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:939
SELECT ST_WITHIN(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:941
SELECT ST_WITHIN(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:943
SELECT ST_WITHIN(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:948
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:950
SELECT ST_WITHIN(ST_GEOMFROMTEXT('POINT(-0.01 0)'),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:952
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:954
SELECT ST_WITHIN(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:956
SELECT ST_WITHIN(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0)),((10 10,10 20,20 20,20 10,10 10)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:958
SELECT ST_WITHIN(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:960
SELECT ST_WITHIN(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:962
SELECT ST_WITHIN(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:968
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:971
SELECT ST_WITHIN(ST_GEOMFROMTEXT('POINT(-0.01 0)'),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:974
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=104;
