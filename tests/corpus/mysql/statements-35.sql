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
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:196
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('MULTIPOINT(0 0,180 90)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:198
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('MULTIPOINT(180 90,0 0,-179 -90)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:200
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('MULTIPOINT(0 1)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:202
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('MULTIPOINT(0 1,1 0,1 1)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:205
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(180 90)'), ST_GEOMFROMTEXT('MULTIPOINT(180 -90,-179 90,-179 -90)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:207
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(37 -42)'), ST_GEOMFROMTEXT('MULTIPOINT(57 32)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:210
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(-85 48)'), ST_GEOMFROMTEXT('MULTIPOINT(159 -49)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:213
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(168 -21)'), ST_GEOMFROMTEXT('MULTIPOINT(-22 -32)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:216
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(-64 67)'), ST_GEOMFROMTEXT('MULTIPOINT(-103 45,155 57,-166 85)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:218
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(-36 -41)'), ST_GEOMFROMTEXT('MULTIPOINT(-37 45,-49 23,97 -19)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:221
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(138 86)'), ST_GEOMFROMTEXT('MULTIPOINT(15 -79,-110 -76,49 31)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:224
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(164 -41)'), ST_GEOMFROMTEXT('MULTIPOINT(-11 2,-81 3,161 62,-119 31)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:227
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(-106 -23)'), ST_GEOMFROMTEXT('MULTIPOINT(-152 72,89 -3,-23 -42,126 59)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:230
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(168 -15)'), ST_GEOMFROMTEXT('MULTIPOINT(68 73,157 -55,-178 -29,46 78,-133 59,180 59)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:233
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(106 76)'), ST_GEOMFROMTEXT('MULTIPOINT(53 20,148 -40,-61 -90,170 -37,-64 -82,-167 85)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:236
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(-50 36)'), ST_GEOMFROMTEXT('MULTIPOINT(-32 -64,-116 -35,148 89,-75 16,-99 87,-51 -2,-113 24,93 46,168 53)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:239
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(-139 54)'), ST_GEOMFROMTEXT('MULTIPOINT(151 -57,-74 61,10 28,170 -47,97 -45,-5 -82,121 -21,-96 -44,81 -68)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:245
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(0 0)'), ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:247
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(0 0)'), ST_GEOMFROMTEXT('POINT(180 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:250
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(0 0)'), ST_GEOMFROMTEXT('POINT(0 90)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:253
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(0 0)'), ST_GEOMFROMTEXT('POINT(-179 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:255
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(0 0,1 1,2 2)'), ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:257
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(180 90,0 0,180 -90)'), ST_GEOMFROMTEXT('POINT(-0 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:260
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(-179 90,0 0,-179 -90)'), ST_GEOMFROMTEXT('POINT(-179 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:262
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(-179 90,0 0,-179 -90)'), ST_GEOMFROMTEXT('POINT(-179 -90)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:264
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(-172 -70)'), ST_GEOMFROMTEXT('POINT(45 90)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:267
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(-157 -67)'), ST_GEOMFROMTEXT('POINT(-92 -88)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:269
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(156 -64,-96 57,-15 -18)'), ST_GEOMFROMTEXT('POINT(-73 -1)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:272
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(-110 43,-79 -82,-32 24)'), ST_GEOMFROMTEXT('POINT(61 27)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:275
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(-85 87,-155 48,-163 -84)'), ST_GEOMFROMTEXT('POINT(-95 84)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:278
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(33 -49,174 -25,-4 -56)'), ST_GEOMFROMTEXT('POINT(48 46)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:281
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(-36 -87,-75 20,-157 78)'), ST_GEOMFROMTEXT('POINT(-165 18)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:284
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(151 17,-150 -43,-165 76,87 53)'), ST_GEOMFROMTEXT('POINT(152 27)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:286
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(-159 -88,-177 -82,17 76,79 1)'), ST_GEOMFROMTEXT('POINT(35 -74)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:289
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(-130 -20,-118 -63,-57 0)'), ST_GEOMFROMTEXT('POINT(-156 89)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:292
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(-84 25,-52 53,125 -50,-171 51,55 -13,-4 -69)'), ST_GEOMFROMTEXT('POINT(-127 52)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:295
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(56 -45,158 84,112 2,85 21,88 89,-151 33,-158 40)'), ST_GEOMFROMTEXT('POINT(-172 87)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:298
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(-6 -56,-73 54,20 -74,-160 72,-4 42,-120 -62,-54 -8,-85 48,159 -49,100 -75)'),
                          ST_GEOMFROMTEXT('POINT(167 -17)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:305
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(0 0)'), ST_GEOMFROMTEXT('MULTIPOINT(0 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:307
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(0 0)'), ST_GEOMFROMTEXT('MULTIPOINT(180 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:310
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(0 0)'), ST_GEOMFROMTEXT('MULTIPOINT(0 90)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:313
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(0 0)'), ST_GEOMFROMTEXT('MULTIPOINT(-179 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:315
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(0 0,1 1,2 2)'), ST_GEOMFROMTEXT('MULTIPOINT(1 1,0 0,2 2)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:317
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(180 90,0 0)'), ST_GEOMFROMTEXT('MULTIPOINT(180 90)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:319
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(180 0,0 0)'), ST_GEOMFROMTEXT('MULTIPOINT(180 0,0 90)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:322
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(-179 90,0 0)'), ST_GEOMFROMTEXT('MULTIPOINT(-179 0,0 -90)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:324
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(111 11,11 1)'), ST_GEOMFROMTEXT('MULTIPOINT(1 11,11 11)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:326
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(10 10,20 20,30 30)'), ST_GEOMFROMTEXT('MULTIPOINT(15 15,20 20,25 25)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:328
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(-10 -10,-20 -20,-30 -30)'), ST_GEOMFROMTEXT('MULTIPOINT(180 0,-30 -30,180 -90)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:330
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(-150 -79)'), ST_GEOMFROMTEXT('MULTIPOINT(145 -2)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:333
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(164 -37)'), ST_GEOMFROMTEXT('MULTIPOINT(67 59)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:335
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(135 62)'), ST_GEOMFROMTEXT('MULTIPOINT(-116 -22)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:338
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(-123 85)'), ST_GEOMFROMTEXT('MULTIPOINT(-54 -40)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:341
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(152 43)'), ST_GEOMFROMTEXT('MULTIPOINT(106 76,53 20,148 -40)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:344
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(-177 -88,-165 9,153 40,2 17)'), ST_GEOMFROMTEXT('MULTIPOINT(-150 -4)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:347
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(154 84,-124 37,17 50)'), ST_GEOMFROMTEXT('MULTIPOINT(42 34)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:350
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(88 -65,49 85,68 77)'), ST_GEOMFROMTEXT('MULTIPOINT(125 82,-83 -5,3 -40)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:353
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(174 59,91 24,26 28)'), ST_GEOMFROMTEXT('MULTIPOINT(-35 -33,-171 -37,-30 -43)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:356
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(-140 -63,103 -42,160 -53)'), ST_GEOMFROMTEXT('MULTIPOINT(-78 -80,-133 -24,73 -15)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:358
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(137 -65,-63 13,38 9)'), ST_GEOMFROMTEXT('MULTIPOINT(-166 -35,107 -18,-83 -18,91 -24)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:361
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(-128 90,90 -17,-176 -37,40 -78,156 -82,37 -42)'), ST_GEOMFROMTEXT('MULTIPOINT(57 32,-3 22,24 -88)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:363
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(87 -12,-25 31,-47 23,134 83,120 69,39 -41)'), ST_GEOMFROMTEXT('MULTIPOINT(-9 -4,-171 -82,140 -26)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:366
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(-119 50,28 22,-122 -74)'), ST_GEOMFROMTEXT('MULTIPOINT(134 14,-32 -84,96 74,44 59,-88 73,-136 12)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:368
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(-144 73,81 61,-78 4,50 -28)'),
                          ST_GEOMFROMTEXT('MULTIPOINT(-176 48,-154 -39,-140 -60,135 72,-97 28,-35 69)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:372
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(-14 49)'),
                          ST_GEOMFROMTEXT('MULTIPOINT(-160 -51,-141 72,50 -30,96 -64,-41 -59,-128 -28,0 -77,179 -78,-84 -67)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:375
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(-165 61,-43 -47,-89 40,-137 -64,11 26,-8 -31,28 -77,37 -44,124 51)'),
                          ST_GEOMFROMTEXT('MULTIPOINT(63 39,98 14,-123 79,-30 -27)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:378
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(11 -38,-17 54,-104 73)'),
                          ST_GEOMFROMTEXT('MULTIPOINT(167 -50,103 -21,-122 24,-122 80,-41 37,-175 -25,-155 48,-23 -34,-105 48)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:385
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(1 1)'), ST_GEOMFROMTEXT('POINT(0 0)'), 1);
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:387
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(1 1)'), ST_GEOMFROMTEXT('POINT(0 0)'), 10);
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:389
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(1 1)'), ST_GEOMFROMTEXT('POINT(0 0)'), 100);
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:391
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(1 1)'), ST_GEOMFROMTEXT('POINT(0 0)'), 2000);
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:393
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(1 1)'), ST_GEOMFROMTEXT('POINT(0 0)'), 1234567);
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:395
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(1 1)'), ST_GEOMFROMTEXT('POINT(0 0)'), 6370986);
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:397
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(1 1)'), ST_GEOMFROMTEXT('POINT(0 0)'), 6370987);
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:399
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(1 1)'), ST_GEOMFROMTEXT('POINT(0 0)'), 1234567890);
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:406
SELECT ST_DISTANCE_SPHERE();
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:409
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(10 10)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:411
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(10 10)'),NULL);
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:413
SELECT ST_DISTANCE_SPHERE(NULL,ST_GEOMFROMTEXT('POINT(10 10)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:415
SELECT ST_DISTANCE_SPHERE(NULL,ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:417
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT(@star_of_elems),NULL);
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:419
SELECT ST_DISTANCE_SPHERE(NULL,NULL);
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:422
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT()'),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:425
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(a 0)'),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:428
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(! 0)'),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:431
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT('!' 0)'),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:434
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(12,34 0)'),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:437
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT()'),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:440
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(1 12,34 a)'),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:443
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(1 12,34 0,1)'),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:446
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(1 1,2 2,'!' 0)'),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:449
SELECT ST_DISTANCE_SPHERE(,);
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:452
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT(@star_of_elems),);
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:455
SELECT ST_DISTANCE_SPHERE(,ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:458
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 1)'), ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:461
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 1)'), ST_GEOMFROMTEXT('POLYGON((0 0,0 5,5 5,5 0,0 0))'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:464
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 1)'), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:467
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(1 1))'), ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:470
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 1)'), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:473
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 1)'), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(0 0)))'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:476
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 1)'), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0),GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:479
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(0 1)'), ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:482
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(0 1)'), ST_GEOMFROMTEXT('POLYGON((0 0,0 5,5 5,5 0,0 0))'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:485
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(0 1)'), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:488
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOINT(1 1))'), ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:491
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(0 1)'), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:494
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(0 1)'), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(0 0)))'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:497
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(0 1)'), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0),GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:500
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:503
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(1 1)'), ST_GEOMFROMTEXT('POINT(0 0)'), -200);
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:506
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(1 1)'), ST_GEOMFROMTEXT('POINT(0 0)'), -1);
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:509
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(1 1)'), ST_GEOMFROMTEXT('POINT(0 0)'), 0);
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:512
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(200 1)'), ST_GEOMFROMTEXT('POINT(0 0)'), 200);
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:515
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(20 1)'), ST_GEOMFROMTEXT('POINT(0 100)'), 200);
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:518
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(1 1)'), ST_GEOMFROMTEXT('POINT(0 0)'), 200, 300);
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:529
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 0)', 0), ST_GEOMFROMTEXT('POINT(1 1)', 0));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:534
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 0)', 2000), ST_GEOMFROMTEXT('POINT(1 1)', 2000));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:545
DO ST_DISTANCE_SPHERE(
  x'0A000000010100000000000000000000000000000000000000',
  x'0A000000010100000000000000000000000000000000000000'
);
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:78
SELECT ST_ISVALID(ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:80
SELECT ST_ISVALID(ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:82
SELECT ST_ISVALID(g) FROM gis_geometrycollection WHERE fid=105;
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:84
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POINT(2.34 -2.34)'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:86
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POINT(1e308 -1e308)'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:91
SELECT ST_ISVALID(ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:93
SELECT ST_ISVALID(ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:95
SELECT ST_ISVALID(g) FROM gis_geometrycollection WHERE fid=108;
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:97
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 0,0 0,0 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:99
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 5,5 5,5 0,0 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:101
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTIPOINT(1 -1,1e308 -1e308,0.0001 0.000)'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:106
SELECT ST_ISVALID(ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:108
SELECT ST_ISVALID(ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:110
SELECT ST_ISVALID(g) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:113
SELECT ST_ISVALID(ST_GEOMFROMTEXT('LINESTRING(0 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:115
SELECT ST_ISVALID(ST_GEOMFROMTEXT('LINESTRING(0 0,-0.00 0,0.0 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:117
SELECT ST_ISVALID(ST_GEOMFROMTEXT('LINESTRING(0 0,0 5,5 5,5 0,0 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:119
SELECT ST_ISVALID(ST_GEOMFROMTEXT('LINESTRING(1 -1,1e308 -1e308,0.0001 0.000)'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:124
SELECT ST_ISVALID(ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:126
SELECT ST_ISVALID(ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:128
SELECT ST_ISVALID(g) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:131
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTILINESTRING((0 0))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:134
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,1 1,2 2),(3 3))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:137
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,-0.00 0),(0.0 0))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:139
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,0 5,5 5,5 0,0 0))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:141
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTILINESTRING((0 10,10 0),(10 0,0 0),(0 0,10 10))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:143
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTILINESTRING((1 -1,1e308 -1e308,0.0001 0.000),(2 2,4 -9.002))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:148
SELECT ST_ISVALID(ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:150
SELECT ST_ISVALID(ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:152
SELECT ST_ISVALID(g) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:155
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POLYGON((0 0))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:157
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POLYGON((0 0,0 5,5 5,0 0))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:159
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:161
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,-10 0,-10 -10,0 -10,0 0))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:163
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0),(4 4,4 6,6 6,6 4,4 4))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:165
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0),(0 0,0 10,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:167
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POLYGON((4 4,4 6,6 6,6 4,4 4,4 4),(0 0,0 10,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:169
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POLYGON((4 4,4 6,6 6,6 4,4 4,4 4),(8 8,8 10,10 10,10 8,8 8))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:171
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0),(4 4,6 4,6 6,4 6,4 4),(4 4,4 6,6 6,6 4,4 4))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:173
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0),(4 4,6 4,6 6,4 6,4 4),(6 6,6 8,8 8,8 6,6 6))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:178
SELECT ST_ISVALID(ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:180
SELECT ST_ISVALID(g) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:182
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5,0 0)))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:184
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTIPOLYGON(((1 1, 1 1, 1 1, 1 1, 1 1)))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:186
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 10,10 0,0 0,0 10)),((0 0,10 10,10 0,0 0)))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:188
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,0 0)),((10 10,10 15,15 15,10 10)))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:190
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0)),((4 4,4 6,6 6,6 4,4 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:192
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:194
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0),(0 0,0 10,10 10,10 0,0 0)))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:196
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTIPOLYGON(((4 4,4 6,6 6,6 4,4 4,4 4),(0 0,0 10,10 10,10 0,0 0)))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:198
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTIPOLYGON(((4 4,4 6,6 6,6 4,4 4,4 4),(8 8,8 10,10 10,10 8,8 8)))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:200
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTIPOLYGON(((10 10,10 0,5 10,10 10)),((0 10,0 20,5 10,0 10)))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:202
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0),(4 4,4 6,6 6,6 4,4 4)),((4 4,4 6,6 6,6 4,4 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:204
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0),(0 0,0 10,10 10,10 0,0 0)),((0 0,0 10,10 10,10 0,0 0,0 0)))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:206
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0),(0 0,0 10,10 10,10 0,0 0)),((0 0,0 10,10 10,10 0,0 0,0 0),(4 4,4 6,6 6,4 4)))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:211
SELECT ST_ISVALID(ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:213
SELECT ST_ISVALID(ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:215
SELECT ST_ISVALID(g) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:217
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:220
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:222
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION()))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:224
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(10 10),MULTIPOINT(0 0,10 10))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:226
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(10 10),MULTIPOINT(0 0,10 10)))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:229
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0),POINT(10 10))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:232
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0),GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:234
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,1 1,2 2,0 0)),GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:236
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,10 10,20 20),POLYGON((0 0,10 10,100 100,0 0)))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:239
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0),POLYGON((0 0,0 10,10 10,10 0,0 0,0 0),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:241
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3),'
                                                     'MULTILINESTRING((0 0,0 10,10 10,10 0),(10 10,10 15,15 15,10 10)))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:244
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(10 10),'
                                                     'MULTIPOINT(0 0,10 10),'
                                                     'LINESTRING(1 1,2 2,3 3),'
                                                     'MULTILINESTRING((0 0,0 10,10 10,10 0),(10 10,10 15,15 15,10 10)))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:249
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0,0 0)))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:251
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION('
                                                           'GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0,0 0)))))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:254
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0,0 0),(4 4,4 6,6 6,6 4,4 4)),'
                                                     'MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0)),((10 10,10 15,15 15,15 10,10 10))))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:257
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(10 10),'
                                                                        'MULTIPOINT(0 0,10 10)),'
                                                     'GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3),'
                                                                        'MULTILINESTRING((0 0,0 10,10 10,10 0),(10 10,10 15,15 15,10 10))))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:262
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(10 10),'
                                                                        'MULTIPOINT(0 0,10 10)),'
                                                     'GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3),'
                                                                        'MULTILINESTRING((0 0,0 10,10 10,10 0),(10 10,10 15,15 15,10 10))),'
                                                     'GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0,0 0),(4 4,4 6,6 6,6 4,4 4)),'
                                                                        'MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0)),((10 10,10 15,15 15,15 10,10 10)))))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:269
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(10 10),'
                                                                        'MULTIPOINT(0 0,10 10)),'
                                                     'GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3),'
                                                                        'MULTILINESTRING((0 0,0 10,10 10,10 0),(10 10,10 15,15 15,10 10))),'
                                                     'GEOMETRYCOLLECTION(GEOMETRYCOLLECTION()))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:275
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0),'
                                                     'LINESTRING(1 1,2 2,3 3),'
                                                     'POLYGON((0 0,0 10,10 10,10 0,0 0,0 0),(4 4,4 6,6 6,6 4,4 4)),'
                                                     'MULTIPOINT(0 0,10 10),'
                                                     'MULTILINESTRING((0 0,0 10,10 10,10 0),(10 10,10 15,15 15,10 10)),'
                                                     'MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0)),((10 10,10 15,15 15,15 10,10 10))))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:282
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTILINESTRING((-7 -2,-9 3,-2 -8),(3 7,5 6,-7 -9,7 -1,-2 -8,2 9,4 6,-5 -5)),'
                                                     'MULTILINESTRING((2 -2,2 -3,2 -1,-10 7,1 -2,-2 0,-9 -2,10 5,-7 -8,-9 -1,1 -1,-2 3,5 -9,-8 -9,-10 -9)),'
                                                     'MULTIPOINT(-7 -5,6 9,7 4))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:291
SELECT ST_ISVALID();
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:293
SELECT ST_ISVALID(NULL);
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:296
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POINT()'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:299
SELECT ST_ISVALID(ST_GEOMFROMTEXT('LINESTRING()'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:302
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POLYGON(())'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:305
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTIPOINT()'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:308
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTILINESTRING(())'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:311
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTIPOLYGON((()))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:314
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POINT(a 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:317
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POINT(! 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:320
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POINT('!' 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:323
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POINT(12,34 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:326
SELECT ST_ISVALID(ST_GEOMFROMTEXT('LINESTRING(a 0,10 10)'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:329
SELECT ST_ISVALID(ST_GEOMFROMTEXT('LINESTRING(0 0,! 10)'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:332
SELECT ST_ISVALID(ST_GEOMFROMTEXT('LINESTRING('!' 0,10 10)'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:335
SELECT ST_ISVALID(ST_GEOMFROMTEXT('LINESTRING(12,34 0,10 10)'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:338
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POLYGON((a 0,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:341
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POLYGON((0 0,! 10,10 0,0 0))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:344
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POLYGON(('!' 0,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:347
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:355
SELECT ST_ISVALID(ST_GEOMFROMTEXT(@star_lines_near_vertical,4236));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:358
SELECT ST_ISVALID(ST_GEOMFROMTEXT(@star_elem_vertical,4294967295));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:361
SELECT ST_ISVALID(ST_GEOMFROMTEXT(@star_of_elems,4294967297));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:364
SELECT ST_ISVALID(ST_GEOMFROMTEXT(@star_collection_elems,4294967295000));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:368
SELECT ST_ISVALID( x'e6100000010100000000000000000000000000000000000000');
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:371
SELECT ST_ISVALID( x'e6100000020000000100000000000000000000000000000000');
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:374
SELECT ST_ISVALID( x'00000000000001000001010000000000000000000000000000');
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:377
SELECT ST_ISVALID( x'e6100000060100000000000000000000000000000000000000');
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:380
SELECT ST_ISVALID(0x000000000600000001000000000200000002000000);
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:383
SELECT ST_ISVALID(0x000000000200000001000000050000000000000000);
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:386
SELECT ST_ISVALID(0x010300000002000000010300000002000000050000);
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:389
SELECT ST_ISVALID(0x010400000002000000010100000000000000000000);
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:397
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POLYGON((72.8714768817168
-167.0048853643874,9274.40641550926 3433.5957427942167,-58.09039811390054
187.50989457746405,-81.09039811390053 179.50989457746405,-207.99999999999997
135.36742435621204,-208 1,-208 0,-208 -276.9111154485375,49.8714768817168
-176.0048853643874,72.8714768817168 -167.0048853643874))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:403
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POLYGON((-200 0,-207.99999999999997
135.36742435621204,-208 1,-208 0,-208 -276.9111154485375,-200 0))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:411
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POINT(0 0)', 0));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:414
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POINT(0 0)', 2000));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:417
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POINT(0 0)', 4326));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:424
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POINT(0 0)',4053));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:428
DO ST_ISVALID(X'FF');
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:430
SELECT ST_ISVALID( ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY','4326'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:432
SELECT ST_ISVALID( ST_GEOMFROMTEXT('POINT(1 1)',4053));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:433
SELECT ST_ISVALID( ST_GEOMFROMTEXT('POINT(1 1)'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:434
SELECT ST_ISVALID( ST_GEOMFROMTEXT('POINT(1 1)',4326));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:435
SELECT ST_ISVALID( ST_GEOMFROMTEXT('POLYGON((0 0,0 1,1 1,1 0,0 0),(0.25 0.25,0.75 0.25, 0.25 0.75, 0.25 0.25))',4053));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:436
SELECT ST_ISVALID( ST_GEOMFROMTEXT('POLYGON((0 0,0 1,1 1,1 0,0 0),(0.25 0.25,0.75 0.25, 0.25 0.75, 0.25 0.25))',4326));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:438
SELECT ST_ISVALID( ST_GEOMFROMTEXT('POLYGON((0 0,0 1,1 1,1 0,0 0),(0.25 0.25,1.75 0.25, 0.25 0.75, 0.25 0.25))',4053));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:439
SELECT ST_ISVALID( ST_GEOMFROMTEXT('POLYGON((0 0,0 1,1 1,1 0,0 0),(0.25 0.25,1.75 0.25, 0.25 0.75, 0.25 0.25))',4326));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:444
DO ST_ISVALID(X'D50F0000010100000000000000000070400000000000000000');
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:449
DO ST_ISVALID(X'D50F0000010100000000000000000000000000000000008040');
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:451
SELECT ST_ISVALID(ST_GEOMFROMTEXT('multipoint((0 0),(1 1))',4053 )) AS RESULT;
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:452
SELECT ST_IsValid(ST_GeomFromText('MULTIPOLYGON(((9 11,14 84,43 54,9 11)),((-144
-58,-142 -6,-4 -70,-144 -58)))', '4326', 'axis-order=long-lat')) AS RESULT;
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:454
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 1,1 1,1 0,0 0),(0.25 0.25,0.75 0.25, 0.25 0.75, 0.25 0.25)),POINT(1 1))',4053)) as result;
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:455
SELECT ST_IsValid(ST_GeomFromText('GEOMETRYCOLLECTION(MULTIPOLYGON(((9 11,14 84,43 54,9 11)),((-144
-58,-142 -6,-4 -70,-144 -58))), point( 1 1))', '4326', 'axis-order=long-lat')) AS RESULT;
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:75
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(1 1)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:77
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(1 -1)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:79
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(-1 1)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:81
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(-1 -1)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:83
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(1 1)'), ST_GEOMFROMTEXT('POINT(0 0)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:85
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(1 -1)'), ST_GEOMFROMTEXT('POINT(0 0)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:87
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(-1 1)'), ST_GEOMFROMTEXT('POINT(0 0)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:89
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(-1 -1)'), ST_GEOMFROMTEXT('POINT(0 0)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:91
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(0 10)'), ST_GEOMFROMTEXT('POINT(10 0)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:93
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(10 0)'), ST_GEOMFROMTEXT('POINT(0 10)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:95
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(10 0)'), ST_GEOMFROMTEXT('POINT(10 0)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:97
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(100 -100)'), ST_GEOMFROMTEXT('POINT(100.00 -100.000)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:99
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(0 0)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:101
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(1 1)'), ST_GEOMFROMTEXT('POINT(0 1)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:103
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(1 0)'), ST_GEOMFROMTEXT('POINT(0 0)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:105
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(1 1)'), ST_GEOMFROMTEXT('POINT(-1 -1)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:107
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(0.0 -0.0)'), ST_GEOMFROMTEXT('POINT(0 0)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:109
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(1 1)'), ST_GEOMFROMTEXT('POINT(1 -100)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:111
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(1e100 -1e100)'), ST_GEOMFROMTEXT('POINT(0 0)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:113
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(1e100 -1e100)'), ST_GEOMFROMTEXT('POINT(1e100 -1e100)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:115
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(1e100 1e100)'), ST_GEOMFROMTEXT('POINT(-1e100 -1e100)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:117
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(-1e100 -1e100)'), ST_GEOMFROMTEXT('POINT(1e100 -1e100)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:124
SELECT ST_ASTEXT(ST_MAKEENVELOPE());
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:127
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(10 10)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:129
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(10 10)'),NULL));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:131
SELECT ST_ASTEXT(ST_MAKEENVELOPE(NULL,ST_GEOMFROMTEXT('POINT(10 10)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:133
SELECT ST_ASTEXT(ST_MAKEENVELOPE(NULL,ST_GEOMFROMTEXT(@star_top)));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:135
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT(@star_of_elems),NULL));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:137
SELECT ST_ASTEXT(ST_MAKEENVELOPE(NULL,NULL));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:140
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(a 0)'),ST_GEOMFROMTEXT('POINT(0 0)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:143
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(! 0)'),ST_GEOMFROMTEXT('POINT(0 0)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:146
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT('!' 0)'),ST_GEOMFROMTEXT('POINT(0 0)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:149
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(12,34 0)'),ST_GEOMFROMTEXT('POINT(0 0)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:152
SELECT ST_ASTEXT(ST_MAKEENVELOPE(,));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:155
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT(@star_of_elems),));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:158
SELECT ST_ASTEXT(ST_MAKEENVELOPE(,ST_GEOMFROMTEXT(@star_top)));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:161
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(0 0)', -1024), ST_GEOMFROMTEXT('POINT(-1 1)', -1024)));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:164
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(0 0)', -1), ST_GEOMFROMTEXT('POINT(-1 1)', -1)));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:167
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(0 0)', 0), ST_GEOMFROMTEXT('POINT(-1 1)', 4145)));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:170
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(0 1)', 0), ST_GEOMFROMTEXT('POINT(0 0)', 4236)));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:173
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(0 1)'), ST_GEOMFROMTEXT('MULTIPOINT(0 0)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:176
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('MULTIPOINT(0 1)'), ST_GEOMFROMTEXT('POINT(0 0)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:179
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('MULTIPOINT(0 1)'), ST_GEOMFROMTEXT('MULTIPOINT(0 0)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:182
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(0 1)'), ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:185
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(0 1)'), ST_GEOMFROMTEXT('POLYGON((0 0,0 5,5 5,5 0,0 0))')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:188
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(0 1)'), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:191
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(1 1))'), ST_GEOMFROMTEXT('POINT(0 0)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:194
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(0 1)'), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:197
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(0 1)'), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(0 0)))')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:200
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(0 1)'), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0),GEOMETRYCOLLECTION())')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:203
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:206
SELECT ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(0 0)', 4326), ST_GEOMFROMTEXT('POINT(1 1)'));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:209
SELECT ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(1 1e1000)'));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:212
SELECT ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:222
DO ST_MAKEENVELOPE(
  ST_GEOMFROMTEXT('POINT(0 0)', 0),
  ST_GEOMFROMTEXT('POINT(0 0)', 0)
);
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:228
DO ST_MAKEENVELOPE(
  ST_GEOMFROMTEXT('POINT(0 0)', 2000),
  ST_GEOMFROMTEXT('POINT(0 0)', 2000)
);
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:235
DO ST_MAKEENVELOPE(
  ST_GEOMFROMTEXT('POINT(0 0)', 4326),
  ST_GEOMFROMTEXT('POINT(0 0)', 4326)
);
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:246
DO ST_MAKEENVELOPE(
  x'0A000000010100000000000000000000000000000000000000',
  x'0A000000010100000000000000000000000000000000000000'
);
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:74
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POINT(17 14)'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:76
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POINT(-8 2)'), 2));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:78
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POINT(9 0)'), 3));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:80
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POINT(10 -8)'), 4));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:82
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POINT(20 -2)'), 5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:84
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POINT(7 13)'), 10));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:86
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POINT(-16 11)'), 1000));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:88
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POINT(-5 -2)'), 2000000));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:90
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POINT(-10 6)'), 1234567890));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:92
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POINT(-16 -8)'), 111111111111));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:98
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOINT(19 -4, -2 -6, -8 2)'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:100
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOINT(-3 14, 19 8, 10 -8)'), 2));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:102
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOINT(1 -8, -1 12, -11 16)'), 3));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:104
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOINT(-16 11, -2 -7, -11 11)'), 4));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:106
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOINT(19 12, 0 9, 5 10, 20 -16, 7 -17, 9 -18, 19 -7)'), 10));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:108
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOINT(-1 11, -17 -11, -15 16, 6 -6, 11 -13, -4 -12, -13 -5)'), 1000));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:110
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOINT(17 -11, -19 -6, 5 17, -14 13, 20 13, 20 2, 0 -12)'), 200000));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:112
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOINT(-15 12, 17 -12, -7 14, 1 6, 19 -10, 11 -9, 0 -17)'), 9999999));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:114
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOINT(3 -13, 18 -2, -5 -13, -12 1, 20 0, -6 14, 5 -4)'), 1234567890));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:120
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('LINESTRING(0 0,5 5,10 10)'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:122
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('LINESTRING(0 0,5 0,5 5)'), 3.5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:124
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('LINESTRING(0 0,5 0,5 5)'), 3.6));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:126
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('LINESTRING(0 0,4 4,6 -6,10 0)'), 5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:128
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('LINESTRING(0 0,5 0,5 5,0 5,0 0)'), 3.5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:130
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('LINESTRING(0 0,5 0,5 5,0 5,0 0)'), 3.6));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:132
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('LINESTRING(0 0,5 5,0 10,-5 5,0 0)'), 4.9));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:134
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('LINESTRING(0 0,5 5,0 10,-5 5,0 0)'), 5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:136
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('LINESTRING(0 0,1 1,3 -3,5 5,7 -7,9 9,10 10)'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:141
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('LINESTRING(0 0,0 1,1 1,1 2,2 2,2 3,3 3,3 4,4 4,4 5,5 5)'), 0.6));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:146
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('LINESTRING(0 0,0 1,1 1,1 2,2 2,2 3,3 3,3 4,4 4,4 5,5 5)'), 0.8));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:148
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('LINESTRING(0 0,1 1,2 0,3 -1,4 0,5 1,6 0,7 -1,8 0,9 1,10 0)'), 0.9));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:150
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('LINESTRING(0 0,1 1,2 0,3 -1,4 0,5 1,6 0,7 -1,8 0,9 1,10 0)'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:152
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('LINESTRING(0 0,1 1,2 0,3 1,4 0,5 1,6 0,5 -1,4 0,3 -1,2 0,1 -1,0 0)'), 0.6));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:157
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('LINESTRING(0 0,1 1,2 0,3 1,4 0,5 1,6 0,5 -1,4 0,3 -1,2 0,1 -1,0 0)'), 0.8));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:163
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 5,10 10))'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:165
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 5,10 10),(0 0,5 0,5 5))'), 3.5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:167
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 5,10 10),(0 0,5 0,5 5))'), 3.6));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:169
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0,5 5),(0 0,5 0,5 5,0 5,0 0))'), 3.5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:171
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0,5 5),(0 0,5 0,5 5,0 5,0 0))'), 3.6));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:173
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 5,0 10),(0 0,-5 5,0 10))'), 4.9));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:175
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 5,0 10),(0 0,-5 5,0 10))'), 5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:177
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,1 1,3 -3,5 5,7 -7,9 9,10 10,0 0))'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:183
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,0 1,1 1,1 2,2 2,2 3,3 3,3 4,4 4,4 5,5 5),'
                                                             '(0 0,1 0,1 1,2 1,2 2,3 2,3 3,4 3,4 4,5 4,4 4))'), 0.6));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:186
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,0 1,1 1,1 2,2 2,2 3,3 3,3 4,4 4,4 5,5 5),'
                                                             '(0 0,1 0,1 1,2 1,2 2,3 2,3 3,4 3,4 4,5 4,4 4))'), 0.7));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:189
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,1 1,2 0,3 1,4 0,5 1,6 0),(6 0,5 -1,4 0,3 -1,2 0,1 -1,0 0))'), 0.6));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:194
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,1 1,2 0,3 1,4 0,5 1,6 0),(6 0,5 -1,4 0,3 -1,2 0,1 -1,0 0))'), 0.8));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:201
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((0 0,4 4,6 -6,10 0,0 0,0 0,0 0))'), 5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:203
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((0 0,0 5,5 5,5 0,0 0))'), 3.5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:205
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((0 0,0 5,5 5,5 0,0 0))'), 3.6));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:207
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((0 0,10 10,-10 10,0 0))'), 14));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:209
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((0 0,10 10,-10 10,0 0))'), 15));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:211
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((0 0,5 5,0 10,-5 5,0 0))'), 4.9));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:213
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((0 0,5 5,0 10,-5 5,0 0))'), 5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:215
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((0 0,1 1,3 -3,5 5,7 -7,9 9,10 10,0 0))'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:217
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((5 0,10 10,-10 10,-5 0,-10 -10,10 -10,5 0))'), 4.9));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:219
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((5 0,10 10,-10 10,-5 0,-10 -10,10 -10,5 0))'), 5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:221
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((5 0,10 10,-10 10,-5 0,-10 -10,10 -10,5 0))'), 12));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:223
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((5 0,10 10,-10 10,-5 0,-10 -10,10 -10,5 0))'), 17));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:225
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0,0 0),(4 4,4 6,6 6,6 4,4 4))'), 1.4));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:227
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0,0 0),(4 4,4 6,6 6,6 4,4 4))'), 1.5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:229
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0,0 0),(4 4,4 6,6 6,6 4,4 4))'), 7));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:231
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0,0 0),(4 4,4 6,6 6,6 4,4 4))'), 7.1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:233
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((10 2,5 2,5 10,-5 10,-5 2,-10 2,-10 -2,-5 -2,-5 -10,5 -10,5 -2,10 -2,10 2))'), 3));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:235
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((10 2,5 2,5 10,-5 10,-5 2,-10 2,-10 -2,-5 -2,-5 -10,5 -10,5 -2,10 -2,10 2))'), 4));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:237
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((10 2,5 2,5 10,-5 10,-5 2,-10 2,-10 -2,-5 -2,-5 -10,5 -10,5 -2,10 -2,10 2))'), 5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:239
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((10 2,5 2,5 10,-5 10,-5 2,-10 2,-10 -2,-5 -2,-5 -10,5 -10,5 -2,10 -2,10 2))'), 11));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:245
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)))'), 3.5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:247
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)))'), 3.6));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:250
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,1 1,3 -3,5 5,7 -7,9 9,10 10,0 0)))'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:252
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0,0 0,0 0),(4 4,4 6,6 6,6 4,4 4)))'), 1.4));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:254
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0,0 0,0 0),(4 4,4 6,6 6,6 4,4 4)))'), 1.5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:256
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0,0 0,0 0),(4 4,4 6,6 6,6 4,4 4)))'), 7));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:258
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0,0 0,0 0),(4 4,4 6,6 6,6 4,4 4)))'), 7.1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:260
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0,0 0,0 0)),((4 4,4 6,6 6,6 4,4 4,4 4,4 4,4 4)))'), 1.4));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:262
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0,0 0,0 0)),((4 4,4 6,6 6,6 4,4 4,4 4,4 4,4 4)))'), 1.5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:264
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0,0 0,0 0)),((4 4,4 6,6 6,6 4,4 4,4 4,4 4,4 4)))'), 7));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:266
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0,0 0,0 0)),((4 4,4 6,6 6,6 4,4 4,4 4,4 4,4 4)))'), 7.1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:268
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)),((0 0,0 -5,-5 -5,-5 0,0 0)))'), 3.5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:270
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)),((0 0,0 -5,-5 -5,-5 0,0 0)))'), 3.6));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:272
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 10,-10 10,0 0)),((0 0,-10 -10,10 -10,0 0)))'), 14));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:274
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 10,-10 10,0 0)),((0 0,-10 -10,10 -10,0 0)))'), 15));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:276
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,5 5,0 10,-5 5,0 0)),((0 0,-5 -5,0 -10,5 -5,0 0)))'), 4.9));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:278
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,5 5,0 10,-5 5,0 0)),((0 0,-5 -5,0 -10,5 -5,0 0)))'), 5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:280
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,4 6,0 10,-4 6,0 0)),((0 0,-6 4,-10 0,-6 -4,0 0)),'
                                                          '((0 0,-4 -6,0 -10,4 -6,0 0)),((0 0,6 -4,10 0,6 4,0 0)))'), 3));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:283
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,4 6,0 10,-4 6,0 0)),((0 0,-6 4,-10 0,-6 -4,0 0)),'
                                                          '((0 0,-4 -6,0 -10,4 -6,0 0)),((0 0,6 -4,10 0,6 4,0 0)))'), 4));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:290
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:292
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOINT(0 0,1 0,1 1,2 0,2 2))'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:294
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,5 0,5 5,0 5,0 0))'), 3.5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:296
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,5 0,5 5,0 5,0 0))'), 3.6));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:298
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,4 4,6 -6,10 0))'), 5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:300
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTILINESTRING((0 0,0 4,4 4),(0 0,5 0,5 5,0 5,0 0)))'), 3.5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:302
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTILINESTRING((0 0,0 5,5 5),(0 0,5 0,5 5,0 5,0 0)))'), 3.6));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:304
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTILINESTRING((0 0,1 1,3 -3,5 5,7 -7,9 9,10 10,0 0)))'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:306
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0,0 0)))'), 7));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:308
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0,0 0)))'), 8));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:310
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0,0 0,0 0)),((0 0,0 -8,-8 -8,-8 0,0 0))))'), 7));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:312
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0,0 0,0 0)),((0 0,0 -8,-8 -8,-8 0,0 0))))'), 8));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:314
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:316
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:318
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(), LINESTRING(0 0,5 0,5 5))'), 3.5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:320
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(), LINESTRING(0 0,5 0,5 5))'), 3.6));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:322
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(), POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0,0 0)))'), 7));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:324
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(), POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0,0 0)))'), 8));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:326
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                   'POINT(0 0),'
                                                   'LINESTRING(0 0,0 5,5 5,5 0,0 0),'
                                                   'POLYGON((0 0,0 -5,-5 -5,-5 0,0 0)))'), 3.5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:331
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                   'POINT(0 0),'
                                                   'LINESTRING(0 0,0 5,5 5,5 0,0 0),'
                                                   'POLYGON((0 0,0 -5,-5 -5,-5 0,0 0)))'), 3.6));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:336
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                   'LINESTRING(0 0,5 5,0 10,-5 5,0 0),'
                                                   'POLYGON((0 0,-5 -5,0 -10,5 -5,0 0)))'), 4.9));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:340
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                   'LINESTRING(0 0,5 5,0 10,-5 5,0 0),'
                                                   'POLYGON((0 0,-5 -5,0 -10,5 -5,0 0)))'), 5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:344
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                   'MULTILINESTRING((0 0,5 5,0 10,-5 5,0 0),(0 0,-5 -5,0 -10,5 -5,0 0)),'
                                                   'MULTIPOLYGON(((0 0,5 -5,10 0,5 5,0 0)),((0 0,-5 5,-10 0,-5 -5,0 0))))'), 4.9));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:348
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                   'MULTILINESTRING((0 0,5 5,0 10,-5 5,0 0),(0 0,-5 -5,0 -10,5 -5,0 0)),'
                                                   'MULTIPOLYGON(((0 0,5 -5,10 0,5 5,0 0)),((0 0,-5 5,-10 0,-5 -5,0 0))))'), 5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:352
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                   'POINT(10 10),'
                                                   'MULTIPOINT(0 0,1 1,2 2,3 3,4 4,5 5),'
                                                   'LINESTRING(0 0,5 0,0 -1,5 -1,0 -2,5 -2,0 -3,5 -3,0 -4,5 -4,0 0))'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:357
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                   'POINT(10 10),'
                                                   'MULTIPOINT(0 0,1 1,2 2,3 3,4 4,5 5),'
                                                   'LINESTRING(0 0,5 0,0 -1,5 -1,0 -2,5 -2,0 -3,5 -3,0 -4,5 -4,0 0))'), 2));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:362
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                   'POINT(10 10),'
                                                   'MULTIPOINT(0 0,1 1,2 2,3 3,4 4,5 5),'
                                                   'LINESTRING(0 0,5 0,0 -1,5 -1,0 -2,5 -2,0 -3,5 -3,0 -4,5 -4,0 0))'), 3));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:367
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                   'POINT(10 10),'
                                                   'MULTIPOINT(0 0,1 1,2 2,3 3,4 4,5 5),'
                                                   'LINESTRING(0 0,5 0,0 -1,5 -1,0 -2,5 -2,0 -3,5 -3,0 -4,5 -4,0 0))'), 4));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:372
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                   'POINT(10 10),'
                                                   'MULTIPOINT(0 0,1 1,2 2,3 3,4 4,5 5),'
                                                   'LINESTRING(0 0,5 0,0 -1,5 -1,0 -2,5 -2,0 -3,5 -3,0 -4,5 -4,0 0))'), 7));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:378
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                   'POINT(0 0),'
                                                   'LINESTRING(0 0,2.5 2.5,0 5,-2.5 7.5,0 10),'
                                                   'POLYGON((0 0,5 0,0 -1,5 -1,0 -2,5 -2,0 -3,5 -3,0 -4,5 -4,0 0)),'
                                                   'MULTIPOINT(0 0,1 1,2 2,3 3,4 4,5 5),'
                                                   'MULTILINESTRING((0 0,1 1,-1 1,0 0),(0 0,2 2,-2 2,0 0),(0 0,3 3,-3 3,0 0),(0 0,4 4,-4 4,0 0)),'
                                                   'MULTIPOLYGON(((0 0,2.5 2.5,-2.5 2.5,0 0)),((0 0,-2.5 -2.5,2.5 -2.5,0 0))))'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:387
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                   'POINT(0 0),'
                                                   'LINESTRING(0 0,2.5 2.5,0 5,-2.5 7.5,0 10),'
                                                   'POLYGON((0 0,5 0,0 -1,5 -1,0 -2,5 -2,0 -3,5 -3,0 -4,5 -4,0 0)),'
                                                   'MULTIPOINT(0 0,1 1,2 2,3 3,4 4,5 5),'
                                                   'MULTILINESTRING((0 0,1 1,-1 1,0 0),(0 0,2 2,-2 2,0 0),(0 0,3 3,-3 3,0 0),(0 0,4 4,-4 4,0 0)),'
                                                   'MULTIPOLYGON(((0 0,2.5 2.5,-2.5 2.5,0 0)),((0 0,-2.5 -2.5,2.5 -2.5,0 0))))'), 2));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:396
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                   'POINT(0 0),'
                                                   'LINESTRING(0 0,2.5 2.5,0 5,-2.5 7.5,0 10),'
                                                   'POLYGON((0 0,5 0,0 -1,5 -1,0 -2,5 -2,0 -3,5 -3,0 -4,5 -4,0 0)),'
                                                   'MULTIPOINT(0 0,1 1,2 2,3 3,4 4,5 5),'
                                                   'MULTILINESTRING((0 0,1 1,-1 1,0 0),(0 0,2 2,-2 2,0 0),(0 0,3 3,-3 3,0 0),(0 0,4 4,-4 4,0 0)),'
                                                   'MULTIPOLYGON(((0 0,2.5 2.5,-2.5 2.5,0 0)),((0 0,-2.5 -2.5,2.5 -2.5,0 0))))'), 3));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:405
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                   'POINT(0 0),'
                                                   'LINESTRING(0 0,2.5 2.5,0 5,-2.5 7.5,0 10),'
                                                   'POLYGON((0 0,5 0,0 -1,5 -1,0 -2,5 -2,0 -3,5 -3,0 -4,5 -4,0 0)),'
                                                   'MULTIPOINT(0 0,1 1,2 2,3 3,4 4,5 5),'
                                                   'MULTILINESTRING((0 0,1 1,-1 1,0 0),(0 0,2 2,-2 2,0 0),(0 0,3 3,-3 3,0 0),(0 0,4 4,-4 4,0 0)),'
                                                   'MULTIPOLYGON(((0 0,2.5 2.5,-2.5 2.5,0 0)),((0 0,-2.5 -2.5,2.5 -2.5,0 0))))'), 4));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:418
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT(@star_center,-1024), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:421
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT(@star_all_points,-1), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:423
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT(@star_top_to_center,0), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:426
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT(@star_lines_near_vertical,4326), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:429
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT(@star_of_elems,4294967296), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:432
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT(@star_collection_elems,4294967295000), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:439
SELECT ST_ASTEXT(ST_SIMPLIFY());
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:442
SELECT ST_ASTEXT(ST_SIMPLIFY(NULL));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:444
SELECT ST_ASTEXT(ST_SIMPLIFY(NULL,1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:447
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POINT()'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:450
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('LINESTRING()'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:453
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON(())'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:456
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOINT()'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:459
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTILINESTRING(())'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:462
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOLYGON((()))'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:465
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POINT(a 0)'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:468
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POINT(! 0)'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:471
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POINT('!' 0)'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:474
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POINT(12,34 0)'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:477
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('LINESTRING(a 0,10 10)'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:480
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('LINESTRING(0 0,! 10)'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:483
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('LINESTRING('!' 0,10 10)'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:486
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('LINESTRING(12,34 0,10 10)'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:489
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((a 0,10 10,10 0,0 0))'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:492
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((0 0,! 10,10 0,0 0))'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:495
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON(('!' 0,10 10,10 0,0 0))'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:498
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0))'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:501
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0,0 0))'), 0));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:504
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0,0 0))'), -1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:507
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0,0 0))'), -1024));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:510
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0,0 0))'), 'a'));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:513
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0,0 0))'), a));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:519
SELECT ST_ASTEXT(ST_SIMPLIFY(0x010100000001000000010100000000000000000000, 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:522
SELECT ST_ASTEXT(ST_SIMPLIFY(0x010100000002000000000000000000000000000000, 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:525
SELECT ST_ASTEXT(ST_SIMPLIFY(0x000000000600000001000000000200000002000000, 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:528
SELECT ST_ASTEXT(ST_SIMPLIFY(0x000000000200000001000000050000000000000000, 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:531
SELECT ST_ASTEXT(ST_SIMPLIFY(0x010300000002000000010300000002000000050000, 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:534
SELECT ST_ASTEXT(ST_SIMPLIFY(0x010400000002000000010100000000000000000000, 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:544
DO ST_SIMPLIFY(ST_GEOMFROMTEXT('POINT(0 0)', 0), 1);
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:547
DO ST_SIMPLIFY(ST_GEOMFROMTEXT('POINT(0 0)', 2000), 1);
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:551
DO ST_SIMPLIFY(ST_GEOMFROMTEXT('POINT(0 0)', 4326), 1);
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:559
DO ST_SIMPLIFY(x'0A000000010100000000000000000000000000000000000000', 1);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:15
CREATE TABLE gis_point_srid (fid INTEGER NOT NULL PRIMARY KEY, g POINT);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:16
CREATE TABLE gis_linestring_srid (fid INTEGER NOT NULL PRIMARY KEY, g LINESTRING);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:17
CREATE TABLE gis_polygon_srid (fid INTEGER NOT NULL PRIMARY KEY, g POLYGON);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:18
CREATE TABLE gis_multi_point_srid (fid INTEGER NOT NULL PRIMARY KEY, g MULTIPOINT);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:19
CREATE TABLE gis_multi_linestring_srid (fid INTEGER NOT NULL PRIMARY KEY, g MULTILINESTRING);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:20
CREATE TABLE gis_multi_polygon_srid (fid INTEGER NOT NULL PRIMARY KEY, g MULTIPOLYGON);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:21
CREATE TABLE gis_geometrycollection_srid (fid INTEGER NOT NULL PRIMARY KEY, g GEOMETRYCOLLECTION);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:29
INSERT INTO gis_point_srid  VALUES
    (101, ST_POINTFROMTEXT('POINT(0 0)')),
    (102, ST_POINTFROMTEXT('POINT(1 0)')),
    (103, ST_POINTFROMTEXT('POINT(0 1)')),
    (104, ST_POINTFROMTEXT('POINT(1 1)')),
    (105, ST_POINTFROMTEXT('POINT(-1 1)'));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:36
INSERT INTO gis_point_srid VALUES
    (106, ST_POINTFROMWKB(ST_ASWKB(POINT(0,0)))),
    (107, ST_POINTFROMWKB(ST_ASWKB(POINT(10,0)))),
    (108, ST_POINTFROMWKB(ST_ASWKB(POINT(0,10)))),
    (109, ST_POINTFROMWKB(ST_ASWKB(POINT(-10,0)))),
    (110, ST_POINTFROMWKB(ST_ASWKB(POINT(0,-10))));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:43
INSERT INTO gis_point_srid  VALUES
    (111, ST_POINTFROMWKB(ST_ASWKB(ST_POINTFROMTEXT('POINT(1 1)'))));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:49
SELECT ST_ASTEXT(g), ST_SRID(g) FROM gis_point_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:51
UPDATE gis_point_srid SET g=ST_SRID(g, 4326);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:61
INSERT INTO gis_linestring_srid VALUES
    (201, ST_LINEFROMTEXT('LINESTRING(0 0,5 5)')),
    (202, ST_LINEFROMTEXT('LINESTRING(0 0,2 2,4 4)')),
    (203, ST_LINEFROMTEXT('LINESTRING(0 0,5 5,10 10)'));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:66
INSERT INTO gis_linestring_srid VALUES
    (204, ST_LINESTRINGFROMTEXT('LINESTRING(10 10,5 5)')),
    (205, ST_LINESTRINGFROMTEXT('LINESTRING(0 0,12 12,24 24)')),
    (206, ST_LINESTRINGFROMTEXT('LINESTRING(0 0,50 50,90 90)'));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:71
INSERT INTO gis_linestring_srid VALUES
    (207, ST_LINEFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(5,5))))),
    (208, ST_LINEFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(-5,-5), POINT(-10,10))))),
    (209, ST_LINEFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(2,2), POINT(4,4), POINT(6,6), POINT(8,8)))));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:76
INSERT INTO gis_linestring_srid VALUES
    (210, ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(5,5))))),
    (211, ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(-50,-50), POINT(10,-10)))));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:81
SELECT ST_ASTEXT(g), ST_SRID(g) FROM gis_linestring_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:83
UPDATE gis_linestring_srid SET g=ST_SRID(g, 4326);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:94
INSERT INTO gis_polygon_srid VALUES
    (301, ST_POLYFROMTEXT('POLYGON((0 0,5 5,0 5, 0 0))')),
    (302, ST_POLYFROMTEXT('POLYGON((0 0,5 0,5 5,0 5,0 0))')),
    (303, ST_POLYFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:99
INSERT INTO gis_polygon_srid  VALUES
    (304, ST_POLYGONFROMTEXT('POLYGON((0 0,50 0,50 50,0 50,0 0))')),
    (305, ST_POLYGONFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4))')),
    (306, ST_POLYGONFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0),(2 2,2 4,4 4,4 2,2 2),(6 6,6 8,8 8,8 6,6 6))'));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:104
INSERT INTO gis_polygon_srid  VALUES
    (307, ST_POLYFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(0,0), POINT(5,5), POINT(0,5), POINT(0,0)))))),
    (308, ST_POLYFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(0,0), POINT(15,0), POINT(15,15), POINT(0,15), POINT(0,0)))))),
    (309, ST_POLYFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(0,0), POINT(10,0), POINT(10,10), POINT(0,10), POINT(0,0)),
                                 LINESTRING(POINT(4,4), POINT(4,6), POINT(6,6), POINT(6,4), POINT(4,4))))));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:110
INSERT INTO gis_polygon_srid  VALUES
    (310, ST_POLYGONFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(0,0), POINT(5,5), POINT(0,5), POINT(0,0)))))),
    (311, ST_POLYGONFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(10,10), POINT(15,10), POINT(15,15), POINT(10,15), POINT(10,10)))))),
    (312, ST_POLYGONFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(10,10), POINT(20,10), POINT(20,20), POINT(10,20), POINT(10,10)),
                                    LINESTRING(POINT(14,14), POINT(14,16), POINT(16,16), POINT(16,14), POINT(14,14))))));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:116
INSERT INTO gis_polygon_srid  VALUES
    (313, ST_POLYFROMWKB(ST_ASWKB(ST_POLYFROMTEXT('POLYGON((10 0,10 10,0 10,-10 10,-10 0,-10 -10,0 9,10 -10,10 0))')))),
    (314, ST_POLYFROMWKB(ST_ASWKB(ST_POLYGONFROMTEXT('POLYGON((10 0,10 10,0 10,-10 10,-10 0,-10 -10,0 10,10 -10,10 0))')))),
    (315, ST_POLYGONFROMWKB(ST_ASWKB(ST_POLYGONFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0),(2 2,4 2,4 4,2 4,2 2),(6 6,8 6,8 8,6 8,6 6))'))));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:123
SELECT ST_ASTEXT(g), ST_SRID(g) FROM gis_polygon_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:125
UPDATE gis_polygon_srid SET g=ST_SRID(g, 4326);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:136
INSERT INTO gis_multi_point_srid VALUES
    (401, ST_MPOINTFROMTEXT('MULTIPOINT((0 0))')),
    (402, ST_MPOINTFROMTEXT('MULTIPOINT((0 0),(2 2),(4 4))')),
    (403, ST_MPOINTFROMTEXT('MULTIPOINT((0 0),(5 5),(10 10))'));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:141
INSERT INTO gis_multi_point_srid VALUES
    (407, ST_MPOINTFROMWKB(ST_ASWKB(MULTIPOINT(POINT(0,0))))),
    (408, ST_MPOINTFROMWKB(ST_ASWKB(MULTIPOINT(POINT(0,0), POINT(10,10))))),
    (409, ST_MPOINTFROMWKB(ST_ASWKB(MULTIPOINT(POINT(0,0), POINT(2,2), POINT(4,4), POINT(6,6)))));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:148
SELECT ST_ASTEXT(g), ST_SRID(g) FROM gis_multi_point_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:150
UPDATE gis_multi_point_srid SET g=ST_SRID(g, 4326);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:160
INSERT INTO gis_multi_linestring_srid VALUES
    (501, ST_MLINEFROMTEXT('MULTILINESTRING((0 0,2 2))')),
    (502, ST_MLINEFROMTEXT('MULTILINESTRING((0 0,2 2,4 4))')),
    (503, ST_MLINEFROMTEXT('MULTILINESTRING((0 0,2 2,4 4),(6 6,8 8,10 10))'));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:165
INSERT INTO gis_multi_linestring_srid VALUES
    (504, ST_MULTILINESTRINGFROMTEXT('MULTILINESTRING((0 0,90 90,-90 -90))'));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:168
INSERT INTO gis_multi_linestring_srid VALUES
    (507, ST_MLINEFROMWKB(ST_ASWKB(MULTILINESTRING(LINESTRING(POINT(0,0), POINT(2,2)))))),
    (508, ST_MLINEFROMWKB(ST_ASWKB(MULTILINESTRING(LINESTRING(POINT(0,0), POINT(12,12), POINT(24,24)))))),
    (509, ST_MLINEFROMWKB(ST_ASWKB(MULTILINESTRING(LINESTRING(POINT(0,0), POINT(2,2), POINT(4,4)),
                                          LINESTRING(POINT(6,6), POINT(8,8), POINT(10,10))))));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:174
INSERT INTO gis_multi_linestring_srid VALUES
    (510, ST_MULTILINESTRINGFROMWKB(ST_ASWKB(MULTILINESTRING(LINESTRING(POINT(0,0), POINT(2,2), POINT(4,4)))))),
    (511, ST_MULTILINESTRINGFROMWKB(ST_ASWKB(MULTILINESTRING(LINESTRING(POINT(0,0), POINT(1,1), POINT(2,2)))))),
    (512, ST_MULTILINESTRINGFROMWKB(ST_ASWKB(MULTILINESTRING(LINESTRING(POINT(0,0), POINT(12,12), POINT(24,24)),
                                                    LINESTRING(POINT(36,36), POINT(48,48), POINT(50,50))))));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:180
INSERT INTO gis_multi_linestring_srid VALUES
    (513, ST_MLINEFROMWKB(ST_ASWKB(ST_MLINEFROMTEXT('MULTILINESTRING((0 0,10 10),(0 10,10 0))')))),
    (514, ST_MLINEFROMWKB(ST_ASWKB(ST_MULTILINESTRINGFROMTEXT('MULTILINESTRING((0 0,10 10,-10 10,0 0),(0 0,-10 -10,10 -10,0 0))')))),
    (515, ST_MULTILINESTRINGFROMWKB(ST_ASWKB(ST_MULTILINESTRINGFROMTEXT('MULTILINESTRING((0 0,0 90),(0 0,90 0),(0 0,0 -90),(0 0,-90 0))'))));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:187
SELECT ST_ASTEXT(g), ST_SRID(g) FROM gis_multi_linestring_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:189
UPDATE gis_multi_linestring_srid SET g=ST_SRID(g, 4326);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:200
INSERT INTO gis_multi_polygon_srid VALUES
    (601, ST_MPOLYFROMTEXT('MULTIPOLYGON(((0 0,5 5,0 5,0 0)))')),
    (602, ST_MPOLYFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5,0 0)),((5 5,5 10,10 10,5 5)))')),
    (603, ST_MPOLYFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,6 4,6 6,4 6,4 4)))'));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:205
INSERT INTO gis_multi_polygon_srid  VALUES
    (604, ST_MULTIPOLYGONFROMTEXT('MULTIPOLYGON(((0 0,5 5,0 5, 0 0)))')),
    (605, ST_MULTIPOLYGONFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,6 4,6 6,4 6, 4 4)),((0 0,-2 -2,0 -2, 0 0)))')),
    (606, ST_MULTIPOLYGONFROMTEXT('MULTIPOLYGON(((0 0,5 5,-5 5,0 0)),((0 0,-5 -5,5 -5,0 0)))'));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:210
INSERT INTO gis_multi_polygon_srid  VALUES
    (607, ST_MPOLYFROMWKB(ST_ASWKB(MULTIPOLYGON(POLYGON(LINESTRING(POINT(0,0), POINT(0,5), POINT(5,5), POINT(5,0), POINT(0,0))))))),
    (608, ST_MPOLYFROMWKB(ST_ASWKB(MULTIPOLYGON(POLYGON(LINESTRING(POINT(0,0), POINT(10,0), POINT(10,10), POINT(0,10), POINT(0,0)),
                                               LINESTRING(POINT(4,4), POINT(4,6), POINT(6,6), POINT(6,4), POINT(4,4))))))),
    (609, ST_MPOLYFROMWKB(ST_ASWKB(MULTIPOLYGON(POLYGON(LINESTRING(POINT(0,0), POINT(5,0), POINT(5,5), POINT(0,5), POINT(0,0))),
                                       POLYGON(LINESTRING(POINT(0,0), POINT(-5,0), POINT(-5,-5), POINT(0,-5), POINT(0,0)))))));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:217
INSERT INTO gis_multi_polygon_srid  VALUES
    (610, ST_MULTIPOLYGONFROMWKB(ST_ASWKB(MULTIPOLYGON(POLYGON(LINESTRING(POINT(0,0), POINT(-5,0), POINT(-5,-5), POINT(0,-5), POINT(0,0))))))),
    (611, ST_MULTIPOLYGONFROMWKB(ST_ASWKB(MULTIPOLYGON(POLYGON(LINESTRING(POINT(10,10), POINT(10,20), POINT(20,20), POINT(20,10), POINT(10,10)),
                                                      LINESTRING(POINT(14,14), POINT(14,16), POINT(16,16), POINT(16,14), POINT(14,14))))))),
    (612, ST_MULTIPOLYGONFROMWKB(ST_ASWKB(MULTIPOLYGON(POLYGON(LINESTRING(POINT(0,0), POINT(10,0), POINT(10,10), POINT(0,10), POINT(0,0)),
                                                      LINESTRING(POINT(4,4), POINT(4,6), POINT(6,6), POINT(6,4), POINT(4,4))),
                                              POLYGON(LINESTRING(POINT(0,0), POINT(-5,0), POINT(-5,-5), POINT(0,-5), POINT(0,0)))))));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:225
INSERT INTO gis_multi_polygon_srid  VALUES
    (613, ST_MPOLYFROMWKB(ST_ASWKB(ST_MPOLYFROMTEXT('MULTIPOLYGON(((0 0,-5 5,5 5,0 0)),((0 0,-5 5,-5 -5,0 0)))')))),
    (614, ST_MPOLYFROMWKB(ST_ASWKB(ST_MULTIPOLYGONFROMTEXT('MULTIPOLYGON(((0 0,10 10,-10 10,0 0)),((0 0,-10 -10,10 -10,0 0)))')))),
    (615, ST_MULTIPOLYGONFROMWKB(ST_ASWKB(ST_MULTIPOLYGONFROMTEXT('MULTIPOLYGON(((0 0,5 -5,10 0,5 5,0 0)))'))));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:233
SELECT ST_ASTEXT(g), ST_SRID(g) FROM gis_multi_polygon_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:235
UPDATE gis_multi_polygon_srid SET g=ST_SRID(g, 4326);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:246
INSERT INTO gis_geometrycollection_srid VALUES
    (701, ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))')),
    (702, ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(0 0,10 10))')),
    (703, ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(5 5), POLYGON((0 0,10 0,10 10,0 10,0 0)))'));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:251
INSERT INTO gis_geometrycollection_srid  VALUES
    (704, ST_GEOMETRYCOLLECTIONFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(0 0,10 10))')),
    (705, ST_GEOMETRYCOLLECTIONFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0),'
                                                           'LINESTRING(0 0,10 10),'
                                                           'POLYGON((0 0,10 0,10 10,0 10, 0 0)))')),
    (706, ST_GEOMETRYCOLLECTIONFROMTEXT('GEOMETRYCOLLECTION(MULTIPOINT((0 0),(5 5),(10 10)),'
                                                           'MULTILINESTRING((0 0,10 10),(0 10,10 0)),'
                                                           'MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0)),'
                                                                        '((0 0,-10 0,-10 -10,0 -10,0 0))))'));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:261
INSERT INTO gis_geometrycollection_srid  VALUES
    (707, ST_GEOMCOLLFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(POINT(0,0))))),
    (708, ST_GEOMCOLLFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(POINT(0,0),
                                                LINESTRING(POINT(0,0), POINT(2,2), POINT(4,4), POINT(6,6), POINT(8,8)),
                                                POLYGON(LINESTRING(POINT(0,0), POINT(10,0), POINT(10,10), POINT(0,10), POINT(0,0)),
                                                        LINESTRING(POINT(4,4), POINT(4,6), POINT(6,6), POINT(6,4), POINT(4,4))))))),
    (709, ST_GEOMCOLLFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(MULTIPOINT(POINT(0,0), POINT(5,5), POINT(10,10)),
                                                MULTILINESTRING(LINESTRING(POINT(0,0), POINT(2,2), POINT(4,4), POINT(6,6), POINT(8,8)),
                                                                LINESTRING(POINT(10,10), POINT(5,5), POINT(0,10))),
                                                MULTIPOLYGON(POLYGON(LINESTRING(POINT(0,0), POINT(10,0), POINT(10,10), POINT(0,10), POINT(0,0)),
                                                                     LINESTRING(POINT(4,4), POINT(4,6), POINT(6,6), POINT(6,4), POINT(4,4))),
                                                             POLYGON(LINESTRING(POINT(0,0), POINT(-10,0), POINT(-10,-10), POINT(0,0))))))));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:274
INSERT INTO gis_geometrycollection_srid  VALUES
    (710, ST_GEOMETRYCOLLECTIONFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(POINT(0,0),
                                                          LINESTRING(POINT(0,0), POINT(90,90)))))),
    (711, ST_GEOMETRYCOLLECTIONFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(POINT(10,10),
                                                          LINESTRING(POINT(10,10), POINT(12,12), POINT(14,14), POINT(16,16), POINT(18,18)),
                                                          POLYGON(LINESTRING(POINT(0,0), POINT(10,0), POINT(10,10), POINT(0,10), POINT(0,0)),
                                                                  LINESTRING(POINT(4,4), POINT(4,6), POINT(6,6), POINT(6,4), POINT(4,4))))))),
    (712, ST_GEOMETRYCOLLECTIONFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(MULTIPOINT(POINT(10,10), POINT(15,15), POINT(20,20)),
                                                          MULTILINESTRING(LINESTRING(POINT(0,0), POINT(2,2), POINT(4,4), POINT(6,6), POINT(8,8)),
                                                                          LINESTRING(POINT(10,10), POINT(5,5), POINT(0,10))),
                                                          MULTIPOLYGON(POLYGON(LINESTRING(POINT(0,0), POINT(10,0), POINT(10,10), POINT(0,10), POINT(0,0)),
                                                                               LINESTRING(POINT(4,4), POINT(4,6), POINT(6,6), POINT(6,4), POINT(4,4))),
                                                                       POLYGON(LINESTRING(POINT(0,0), POINT(-10,0), POINT(-10,-10), POINT(0,0))))))));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:288
INSERT INTO gis_geometrycollection_srid  VALUES
    (713, ST_GEOMCOLLFROMWKB(ST_ASWKB(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION('
                                                                'POINT(0 0),'
                                                                'LINESTRING(0 0,10 10),'
                                                                'POLYGON((0 0,10 0,10 10,0 10, 0 0)),'
                                                                'MULTIPOINT((0 0),(2 2),(4 4),(6 6),(8 8),(10 10)),'
                                                                'MULTILINESTRING((0 0,10 10),(0 10,10 0)),'
                                                                'MULTIPOLYGON(((0 0,5 0,5 5,0 5,0 0)),((5 5,10 5,10 10,5 10,5 5))))')))),
    (714, ST_GEOMCOLLFROMWKB(ST_ASWKB(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION('
                                                                'GEOMETRYCOLLECTION('
                                                                      'POINT(0 0)),'
                                                                'GEOMETRYCOLLECTION('
                                                                      'LINESTRING(0 0,10 10)),'
                                                                'GEOMETRYCOLLECTION('
                                                                      'POLYGON((0 0,10 0,10 10,0 10, 0 0))),'
                                                                'GEOMETRYCOLLECTION('
                                                                       'MULTIPOINT((0 0),(2 2),(4 4),(6 6),(8 8),(10 10))),'
                                                                'GEOMETRYCOLLECTION('
                                                                       'MULTILINESTRING((0 0,10 10),(0 10,10 0))),'
                                                                'GEOMETRYCOLLECTION('
                                                                       'MULTIPOLYGON(((0 0,5 0,5 5,0 5,0 0)),((5 5,10 5,10 10,5 10,5 5)))))')))),
    (715, ST_GEOMCOLLFROMWKB(ST_ASWKB(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION('
                                                                'GEOMETRYCOLLECTION(),'
                                                                'POINT(0 0),'
                                                                'GEOMETRYCOLLECTION('
                                                                      'LINESTRING(0 0,10 10),'
                                                                      'GEOMETRYCOLLECTION('
                                                                            'GEOMETRYCOLLECTION())),'
                                                                'GEOMETRYCOLLECTION(),'
                                                                'GEOMETRYCOLLECTION('
                                                                       'GEOMETRYCOLLECTION()),'
                                                                'POLYGON((0 0,10 0,10 10,0 10, 0 0)),'
                                                                'MULTIPOINT((0 0),(2 2),(4 4),(6 6),(8 8),(10 10)),'
                                                                'MULTILINESTRING((0 0,10 10),(0 10,10 0)),'
                                                                'MULTIPOLYGON(((0 0,5 0,5 5,0 5,0 0)),((5 5,10 5,10 10,5 10,5 5))))'))));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:327
SELECT ST_ASTEXT(g), ST_SRID(g) FROM gis_geometrycollection_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:330
UPDATE gis_geometrycollection_srid SET g=ST_SRID(g, 4326);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:344
UPDATE gis_point_srid SET g=ST_SRID(g, -100);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:346
UPDATE gis_point_srid SET g=ST_SRID(g, 5094967295);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:349
UPDATE gis_linestring_srid SET g=ST_SRID(g, -100);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:351
UPDATE gis_linestring_srid SET g=ST_SRID(g, 5094967295);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:354
UPDATE gis_polygon_srid SET g=ST_SRID(g, -100);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:356
UPDATE gis_polygon_srid SET g=ST_SRID(g, 5094967295);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:359
UPDATE gis_multi_point_srid SET g=ST_SRID(g, -100);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:361
UPDATE gis_multi_point_srid SET g=ST_SRID(g, 5094967295);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:364
UPDATE gis_multi_linestring_srid SET g=ST_SRID(g, -100);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:366
UPDATE gis_multi_linestring_srid SET g=ST_SRID(g, 5094967295);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:369
UPDATE gis_multi_polygon_srid SET g=ST_SRID(g, -100);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:371
UPDATE gis_multi_polygon_srid SET g=ST_SRID(g, 5094967295);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:374
UPDATE gis_geometrycollection_srid SET g=ST_SRID(g, -100);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:376
UPDATE gis_geometrycollection_srid SET g=ST_SRID(g, 5094967295);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:386
UPDATE gis_point_srid SET g=ST_SRID();
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:388
UPDATE gis_point_srid SET g=ST_SRID(g, 4145, 0);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:391
UPDATE gis_linestring_srid SET g=ST_SRID();
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:393
UPDATE gis_linestring_srid SET g=ST_SRID(g, 4145, 0);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:396
UPDATE gis_polygon_srid SET g=ST_SRID();
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:398
UPDATE gis_polygon_srid SET g=ST_SRID(g, 4145, 0);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:401
UPDATE gis_multi_point_srid SET g=ST_SRID();
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:403
UPDATE gis_multi_point_srid SET g=ST_SRID(g, 4145, 0);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:406
UPDATE gis_multi_linestring_srid SET g=ST_SRID();
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:408
UPDATE gis_multi_linestring_srid SET g=ST_SRID(g, 4145, 0);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:411
UPDATE gis_multi_polygon_srid SET g=ST_SRID();
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:413
UPDATE gis_multi_polygon_srid SET g=ST_SRID(g, 4145, 0);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:416
UPDATE gis_geometrycollection_srid SET g=ST_SRID();
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:418
UPDATE gis_geometrycollection_srid SET g=ST_SRID(g, 4145, 0);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:426
UPDATE gis_point_srid SET g=ST_SRID(g, 10101);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:429
UPDATE gis_linestring_srid SET g=ST_SRID(g, 10101);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:432
UPDATE gis_polygon_srid SET g=ST_SRID(g, 10101);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:435
UPDATE gis_multi_point_srid SET g=ST_SRID(g, 10101);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:438
UPDATE gis_multi_linestring_srid SET g=ST_SRID(g, 10101);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:441
UPDATE gis_multi_polygon_srid SET g=ST_SRID(g, 10101);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:444
UPDATE gis_geometrycollection_srid SET g=ST_SRID(g, 10101);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:457
SET @geom_obj_too_short=x'311000000101';
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:459
SET @geom_obj_badly_formed=x'311000000101FFFFFF1221111100000011';
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:462
SELECT ST_SRID(@geom_obj_too_short, 4145);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:464
SELECT ST_SRID(@geom_obj_badly_formed, 4145);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:472
SELECT ST_SRID(g, NULL) FROM gis_point_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:473
SELECT ST_SRID(g, NULL) FROM gis_linestring_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:474
SELECT ST_SRID(g, NULL) FROM gis_polygon_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:475
SELECT ST_SRID(g, NULL) FROM gis_multi_point_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:476
SELECT ST_SRID(g, NULL) FROM gis_multi_linestring_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:477
SELECT ST_SRID(g, NULL) FROM gis_multi_polygon_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:478
SELECT ST_SRID(g, NULL) FROM gis_geometrycollection_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:481
SELECT ST_SRID(NULL, 4145) FROM gis_point_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:482
SELECT ST_SRID(NULL, 4145) FROM gis_linestring_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:483
SELECT ST_SRID(NULL, 4145) FROM gis_polygon_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:484
SELECT ST_SRID(NULL, 4145) FROM gis_multi_point_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:485
SELECT ST_SRID(NULL, 4145) FROM gis_multi_linestring_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:486
SELECT ST_SRID(NULL, 4145) FROM gis_multi_polygon_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:487
SELECT ST_SRID(NULL, 4145) FROM gis_geometrycollection_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:490
SELECT ST_SRID(NULL, NULL) FROM gis_point_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:491
SELECT ST_SRID(NULL, NULL) FROM gis_linestring_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:492
SELECT ST_SRID(NULL, NULL) FROM gis_polygon_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:493
SELECT ST_SRID(NULL, NULL) FROM gis_multi_point_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:494
SELECT ST_SRID(NULL, NULL) FROM gis_multi_linestring_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:495
SELECT ST_SRID(NULL, NULL) FROM gis_multi_polygon_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:496
SELECT ST_SRID(NULL, NULL) FROM gis_geometrycollection_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:503
UPDATE gis_point_srid SET g=ST_SRID(g, 0);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:504
UPDATE gis_linestring_srid SET g=ST_SRID(g, 0);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:505
UPDATE gis_polygon_srid SET g=ST_SRID(g, 0);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:506
UPDATE gis_multi_point_srid SET g=ST_SRID(g, 0);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:507
UPDATE gis_multi_linestring_srid SET g=ST_SRID(g, 0);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:508
UPDATE gis_multi_polygon_srid SET g=ST_SRID(g, 0);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:509
UPDATE gis_geometrycollection_srid SET g=ST_SRID(g, 0);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:512
SELECT ST_SRID(ST_SRID(g, 'a')) from gis_point_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:513
SELECT ST_SRID(ST_SRID(g, 'a')) from gis_linestring_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:514
SELECT ST_SRID(ST_SRID(g, 'a')) from gis_polygon_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:515
SELECT ST_SRID(ST_SRID(g, 'a')) from gis_multi_point_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:516
SELECT ST_SRID(ST_SRID(g, 'a')) from gis_multi_linestring_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:517
SELECT ST_SRID(ST_SRID(g, 'a')) from gis_multi_polygon_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:518
SELECT ST_SRID(ST_SRID(g, 'a')) from gis_geometrycollection_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:523
UPDATE gis_point_srid SET g=ST_SRID(g, 4294967295);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:525
UPDATE gis_linestring_srid SET g=ST_SRID(g, 4294967295);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:527
UPDATE gis_polygon_srid SET g=ST_SRID(g, 4294967295);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:529
UPDATE gis_multi_point_srid SET g=ST_SRID(g, 4294967295);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:531
UPDATE gis_multi_linestring_srid SET g=ST_SRID(g, 4294967295);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:533
UPDATE gis_multi_polygon_srid SET g=ST_SRID(g, 4294967295);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:535
UPDATE gis_geometrycollection_srid SET g=ST_SRID(g, 4294967295);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:539
UPDATE gis_point_srid SET g=ST_SRID(g, -1);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:541
UPDATE gis_linestring_srid SET g=ST_SRID(g, -1);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:543
UPDATE gis_polygon_srid SET g=ST_SRID(g, -1);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:545
UPDATE gis_multi_point_srid SET g=ST_SRID(g, -1);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:547
UPDATE gis_multi_linestring_srid SET g=ST_SRID(g, -1);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:549
UPDATE gis_multi_polygon_srid SET g=ST_SRID(g, -1);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:551
UPDATE gis_geometrycollection_srid SET g=ST_SRID(g, -1);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:555
UPDATE gis_point_srid SET g=ST_SRID(g, 4294967296);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:557
UPDATE gis_linestring_srid SET g=ST_SRID(g, 4294967296);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:559
UPDATE gis_polygon_srid SET g=ST_SRID(g, 4294967296);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:561
UPDATE gis_multi_point_srid SET g=ST_SRID(g, 4294967296);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:563
UPDATE gis_multi_linestring_srid SET g=ST_SRID(g, 4294967296);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:565
UPDATE gis_multi_polygon_srid SET g=ST_SRID(g, 4294967296);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:567
UPDATE gis_geometrycollection_srid SET g=ST_SRID(g, 4294967296);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:571
SELECT ST_SRID(g) FROM gis_point_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:572
SELECT ST_SRID(g) FROM gis_linestring_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:573
SELECT ST_SRID(g) FROM gis_polygon_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:574
SELECT ST_SRID(g) FROM gis_multi_point_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:575
SELECT ST_SRID(g) FROM gis_multi_linestring_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:576
SELECT ST_SRID(g) FROM gis_multi_polygon_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:577
SELECT ST_SRID(g) FROM gis_geometrycollection_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:580
DROP TABLE gis_point_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:581
DROP TABLE gis_linestring_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:582
DROP TABLE gis_polygon_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:583
DROP TABLE gis_multi_point_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:584
DROP TABLE gis_multi_linestring_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:585
DROP TABLE gis_multi_polygon_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:586
DROP TABLE gis_geometrycollection_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:592
INSERT INTO t1 VALUES (POINT(10, 10)), (NULL);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:593
SELECT ST_AsText(ST_SRID(g, 4326)) FROM t1;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:604
CREATE TABLE t1 (srid INT);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:605
INSERT INTO t1 VALUES (NULL), (4326);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:606
SELECT srid, HEX(ST_SRID(POINT(0, 0), srid)) FROM t1;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:609
CREATE TABLE t1 (pk INT PRIMARY KEY, g GEOMETRY);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:610
INSERT INTO t1 VALUES (0, NULL), (1, ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:611
SELECT pk, ST_SRID(g) FROM t1;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:612
SELECT pk, HEX(ST_SRID(g, 4326)) FROM t1;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:37
INSERT INTO gis_point VALUES
    (101, POINT(1.1111,-2.2222)),
    (102, POINT(10.0000,20.0000));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:41
INSERT INTO gis_point VALUES
    (103, POINT(1e308, 1e202));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:53
INSERT INTO gis_linestring VALUES
    (201, ST_LINEFROMTEXT('LINESTRING(0 2,2 4,4 8)'));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:56
INSERT INTO gis_linestring VALUES
    (202, ST_LINESTRINGFROMTEXT('LINESTRING(0 12,12 24,24 48)'));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:59
INSERT INTO gis_linestring VALUES
    (203, LINESTRING(POINT(0,0), POINT(-5,7),
POINT(-10,70)));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:72
INSERT INTO gis_polygon VALUES
    (301, ST_POLYFROMTEXT('POLYGON((0 0,5 0,5 5, 0 0))'));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:75
INSERT INTO gis_polygon VALUES
    (302, ST_POLYGONFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0),
(2 2,2 4,4 4,4 2,2 2),(6 6,6 8,8 8,8 6,6 6))'));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:79
INSERT INTO gis_polygon VALUES
    (303, POLYGON(LINESTRING(POINT(0,0), POINT(10,0),
POINT(10,10), POINT(0,10), POINT(0,0)), LINESTRING(POINT(4,4), POINT(4,6),
POINT(6,6), POINT(6,4), POINT(4,4))));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:93
INSERT INTO gis_multi_point VALUES
    (401, ST_MPOINTFROMTEXT('MULTIPOINT(0 0,5 5,10 10)'));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:96
INSERT INTO gis_multi_point VALUES
    (402, ST_MULTIPOINTFROMTEXT('MULTIPOINT(1e308 1e308,1e308 -1e308,-1e308
1e308,-1e308 -1e308)'));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:100
INSERT INTO gis_multi_point VALUES
    (403, ST_MPOINTFROMTEXT('MULTIPOINT(1e308
1e308, 1e308 -1e308, -1e308 1e308, -1e308 -1e308, 1e308 1e308)'));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:113
INSERT INTO gis_multi_linestring VALUES
    (501, ST_MLINEFROMTEXT('MULTILINESTRING((0 0,2 2,4 4),(6 6,8 8,10 10))'));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:116
INSERT INTO gis_multi_linestring VALUES
    (502, MULTILINESTRING(LINESTRING(POINT(0,0),
POINT(12,12), POINT(24,24)),
LINESTRING(POINT(36,36), POINT(48,48), POINT(50,50))));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:121
INSERT INTO gis_multi_linestring VALUES
    (503, ST_MULTILINESTRINGFROMTEXT
('MULTILINESTRING((0 0,0 100),(0 0,100 0),(0 0,0 -100),(0 0,-100 0))'));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:134
INSERT INTO gis_multi_polygon VALUES
    (601, MULTIPOLYGON(POLYGON(LINESTRING(POINT(0,0),
POINT(5,0), POINT(5,5), POINT(0,5), POINT(0,0))))),
    (602, MULTIPOLYGON(POLYGON(LINESTRING(POINT(0,0),
POINT(10, 0), POINT(10,10), POINT(10, 0), POINT(0,0)),
                                               LINESTRING(POINT(4,4),
                                               POINT(4,6), POINT(6,6),
                                               POINT(6,4), POINT(4,4))))),
    (603, MULTIPOLYGON(POLYGON(LINESTRING(POINT(0,0),
POINT(5,0), POINT(5,5), POINT(0,5), POINT(0,0))),
                                       POLYGON(LINESTRING(POINT(0,0),
                                       POINT(-5, 0), POINT(-5,-5), POINT(0 ,-5),
                                       POINT(0,0)))));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:155
INSERT INTO gis_geometrycollection VALUES
    (701, ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))')),
    (702, ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0),
    LINESTRING(0 0,10 10))')),
    (703, ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(5 5),
    POLYGON((0 0,10 0,10 10,0 10,0 0)))'));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:173
SELECT ST_ASTEXT(ST_SWAPXY(g)) FROM gis_point WHERE fid = 101;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:174
SELECT ST_ASTEXT(ST_SWAPXY(g)) FROM gis_point WHERE fid = 102;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:175
SELECT ST_ASTEXT(ST_SWAPXY(g)) FROM gis_point WHERE fid = 103;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:177
SELECT ST_ASTEXT(ST_SWAPXY(ST_POINTFROMTEXT(
'POINT(1.1111 -2.2222)')));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:179
SELECT ST_ASTEXT(ST_SWAPXY(ST_POINTFROMTEXT(
'POINT(10.0000 20.0000)')));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:181
SELECT ST_ASTEXT(ST_SWAPXY(ST_POINTFROMTEXT(
'POINT(1e308 1e202)')));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:189
SELECT ST_ASTEXT(ST_SWAPXY(g)) FROM gis_linestring WHERE fid = 201;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:190
SELECT ST_ASTEXT(ST_SWAPXY(g)) FROM gis_linestring WHERE fid = 202;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:191
SELECT ST_ASTEXT(ST_SWAPXY(g)) FROM gis_linestring WHERE fid = 203;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:193
SELECT ST_ASTEXT(ST_SWAPXY(ST_LINEFROMTEXT('LINESTRING(0 2,2 4,4 8)')));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:194
SELECT ST_ASTEXT(ST_SWAPXY(ST_LINESTRINGFROMTEXT('LINESTRING(0 12,12 24,24 48)')));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:195
SELECT ST_ASTEXT(ST_SWAPXY(LINESTRING(POINT(0,2), POINT(-5,7),
POINT(-10,70))));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:203
SELECT ST_ASTEXT(ST_SWAPXY(g)) FROM gis_polygon WHERE fid = 301;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:204
SELECT ST_ASTEXT(ST_SWAPXY(g)) FROM gis_polygon WHERE fid = 302;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:205
SELECT ST_ASTEXT(ST_SWAPXY(g)) FROM gis_polygon WHERE fid = 303;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:207
SELECT ST_ASTEXT(ST_SWAPXY(ST_POLYFROMTEXT('POLYGON((0 0,5 0,5 5, 0 0))')));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:208
SELECT ST_ASTEXT(ST_SWAPXY(ST_POLYGONFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0),
(2 2,2 4,4 4,4 2,2 2),(6 6,6 8,8 8,8 6,6 6))')));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:210
SELECT ST_ASTEXT(ST_SWAPXY(POLYGON(LINESTRING(POINT(0,0), POINT(10,0),
POINT(10,10), POINT(0,10), POINT(0,0)), LINESTRING(POINT(4,4), POINT(4,6),
POINT(6,6), POINT(6,4), POINT(4,4)))));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:218
SELECT ST_ASTEXT(ST_SWAPXY(g)) FROM gis_multi_point WHERE fid = 401;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:219
SELECT ST_ASTEXT(ST_SWAPXY(g)) FROM gis_multi_point WHERE fid = 402;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:220
SELECT ST_ASTEXT(ST_SWAPXY(g)) FROM gis_multi_point WHERE fid = 403;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:222
SELECT ST_ASTEXT(ST_SWAPXY(ST_MPOINTFROMTEXT('MULTIPOINT(0 5,5 10,10 20)')));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:223
SELECT ST_ASTEXT(ST_SWAPXY(ST_MPOINTFROMTEXT('MULTIPOINT(
1e308 1e208,1e308 -1e208,-1e308 1e208,-1e308 -1e208)')));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:225
SELECT ST_ASTEXT(ST_SWAPXY(ST_MPOINTFROMTEXT(
'MULTIPOINT(1e308 1e308,1e308 -1e308,-1e308 1e308,
-1e308 -1e308,1e308 1e308)')));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:234
SELECT ST_ASTEXT(ST_SWAPXY(g)) FROM gis_multi_linestring WHERE fid = 501;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:235
SELECT ST_ASTEXT(ST_SWAPXY(g)) FROM gis_multi_linestring WHERE fid = 502;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:236
SELECT ST_ASTEXT(ST_SWAPXY(g)) FROM gis_multi_linestring WHERE fid = 503;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:238
SELECT ST_ASTEXT(ST_SWAPXY(ST_MLINEFROMTEXT('MULTILINESTRING((0 0,2 2,4 4),
(6 6,8 8,10 10))')));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:241
SELECT ST_ASTEXT(ST_SWAPXY(MULTILINESTRING(
LINESTRING(POINT(0,0), POINT(12,12), POINT(24,24)), LINESTRING(POINT(36,36),
POINT(48,48), POINT(50,50)))));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:245
SELECT ST_ASTEXT(ST_SWAPXY(
ST_MULTILINESTRINGFROMTEXT('MULTILINESTRING((0 0,0 100),(0 0,100 0),
(0 0,0 -100),(0 0,-100 0))')));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:254
SELECT ST_ASTEXT(ST_SWAPXY(g)) FROM gis_multi_polygon WHERE fid = 601;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:255
SELECT ST_ASTEXT(ST_SWAPXY(g)) FROM gis_multi_polygon WHERE fid = 602;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:256
SELECT ST_ASTEXT(ST_SWAPXY(g)) FROM gis_multi_polygon WHERE fid = 603;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:258
SELECT ST_ASTEXT(ST_SWAPXY(MULTIPOLYGON(POLYGON(LINESTRING(POINT(0,0),
POINT(5,0), POINT(5,5), POINT(0,5), POINT(0,0))))));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:261
SELECT ST_ASTEXT(ST_SWAPXY(MULTIPOLYGON(POLYGON(LINESTRING(POINT(0,0),
POINT(10,0), POINT(10,10), POINT(0,10), POINT(0,0)), LINESTRING(POINT(4,4),
POINT(4,6), POINT(6,6), POINT(6,4), POINT(4,4))))));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:265
SELECT ST_ASTEXT(ST_SWAPXY(MULTIPOLYGON(POLYGON(LINESTRING(POINT(0,0),
POINT(5,0), POINT(5,5), POINT(0,5), POINT(0,0))),
POLYGON(LINESTRING(POINT(0,0), POINT(-5, 0), POINT(-5,-5), POINT(0, -5),
POINT(0,0))))));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:275
SELECT ST_ASTEXT(ST_SWAPXY(g)) FROM gis_geometrycollection WHERE fid = 701;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:276
SELECT ST_ASTEXT(ST_SWAPXY(g)) FROM gis_geometrycollection WHERE fid = 702;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:277
SELECT ST_ASTEXT(ST_SWAPXY(g)) FROM gis_geometrycollection WHERE fid = 703;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:279
SELECT ST_ASTEXT(ST_SWAPXY(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))')));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:280
SELECT ST_ASTEXT(ST_SWAPXY(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0),
LINESTRING(0 0,10 10))')));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:282
SELECT ST_ASTEXT(ST_SWAPXY(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(5 5),
POLYGON((0 0,10 0,10 10,0 10,0 0)))')));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:289
SELECT ST_ASTEXT(ST_SWAPXY(NULL));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:296
SELECT ST_ASTEXT(ST_SWAPXY());
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:299
SELECT ST_SWAPXY('foobar');
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:303
SELECT ST_SWAPXY(x'0101000000');
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:307
SELECT ST_SWAPXY(x'010200000000000000');
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:310
DROP TABLE gis_point;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:311
DROP TABLE gis_linestring;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:312
DROP TABLE gis_polygon;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:313
DROP TABLE gis_multi_point;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:314
DROP TABLE gis_multi_linestring;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:315
DROP TABLE gis_multi_polygon;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:323
DO ST_SWAPXY(x'0A000000010100000000000000000000000000000000000000');
--#
-- source: suite/gis/t/spatial_utility_function_validate.test:20
SELECT ST_ASTEXT(ST_VALIDATE( NULL ));
--#
-- source: suite/gis/t/spatial_utility_function_validate.test:21
SELECT ST_ASTEXT(ST_VALIDATE( ST_GEOMFROMTEXT(NULL,0)));
--#
-- source: suite/gis/t/spatial_utility_function_validate.test:22
SELECT ST_ASTEXT(ST_VALIDATE( ST_GEOMFROMTEXT(NULL,4053)));
--#
-- source: suite/gis/t/spatial_utility_function_validate.test:26
DO ST_VALIDATE( x'00000000DEADBEEF');
--#
-- source: suite/gis/t/spatial_utility_function_validate.test:30
DO ST_ASTEXT(ST_VALIDATE( ST_GEOMFROMTEXT('POINT(0 0)',10)));
--#
-- source: suite/gis/t/spatial_utility_function_validate.test:34
DO ST_VALIDATE(ST_GEOMFROMTEXT('POINT(0 270)', 4326));
--#
-- source: suite/gis/t/spatial_utility_function_validate.test:38
DO ST_VALIDATE(ST_GEOMFROMTEXT('POINT(270 0)', 4326));
--#
-- source: suite/gis/t/spatial_utility_function_validate.test:41
SELECT ST_ASTEXT(ST_VALIDATE( ST_GEOMFROMTEXT('POLYGON((0 0, 1 0, 1 1, 0 1, 0
0),( 0.25 0.25, 0.25 0.75, 0.75 0.75, 0.75 0.25, 0.25 0.25))'))) AS
valid_polygon;
--#
-- source: suite/gis/t/spatial_utility_function_validate.test:44
SELECT ST_ASTEXT(ST_VALIDATE( ST_GEOMFROMTEXT('POLYGON((0 0, 1 0, 1 1, 0 1, 0
0),( 0.25 0.25, 0.25 0.75, 0.75 0.75, 0.75 0.25, 0.25 0.25))',4053))) AS
valid_polygon;
--#
-- source: suite/gis/t/spatial_utility_function_validate.test:47
SELECT ST_ASTEXT(ST_VALIDATE( ST_GEOMFROMTEXT('POLYGON((0 0, 1 0, 1 1, 0 1, 0
0),( 0.25 0.25, 0.25 0.75, 0.75 0.75, 0.75 0.25, 0.25 0.25))',2000))) AS
valid_polygon;
--#
-- source: suite/gis/t/spatial_utility_function_validate.test:50
SELECT ST_ASTEXT(ST_VALIDATE( ST_GEOMFROMTEXT('POLYGON((0 0, 1 0, 1 1, 0 1, 0
0),( 0.25 0.25, 0.25 0.75, 0.75 0.75, 0.75 0.25, 0.25 0.25))',4326))) AS
valid_polygon;
--#
-- source: suite/gis/t/spatial_utility_function_validate.test:55
SELECT ST_ASTEXT(ST_VALIDATE( ST_GEOMFROMTEXT('POLYGON((0 0, 1 0, 1 1, 0 1, 0
0),( 0.25 0.25, 1.75 0.25, 0.75 0.75, 0.25 0.75, 0.25 0.25))'))) AS
should_be_null;
--#
-- source: suite/gis/t/spatial_utility_function_validate.test:58
SELECT ST_ASTEXT(ST_VALIDATE( ST_GEOMFROMTEXT('POLYGON((0 0, 1 0, 1 1, 0 1, 0
0),( 0.25 0.25, 1.75 0.25, 0.75 0.75, 0.25 0.75, 0.25 0.25))',4053))) AS
should_be_null;
--#
-- source: suite/gis/t/spatial_utility_function_validate.test:61
SELECT ST_ASTEXT(ST_VALIDATE( ST_GEOMFROMTEXT('POLYGON((0 0, 1 0, 1 1, 0 1, 0
0),( 0.25 0.25, 1.75 0.25, 0.75 0.75, 0.25 0.75, 0.25 0.25))',2000))) AS
should_be_null;
--#
-- source: suite/gis/t/spatial_utility_function_validate.test:64
SELECT ST_ASTEXT(ST_VALIDATE( ST_GEOMFROMTEXT('POLYGON((0 0, 1 0, 1 1, 0 1, 0
0),( 0.25 0.25, 1.75 0.25, 0.75 0.75, 0.25 0.75, 0.25 0.25))',4326))) AS
should_be_null;
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:61
SELECT ST_ASTEXT(ST_X(ST_POINTFROMTEXT('POINT(0 0)'),5));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:63
SELECT ST_ASTEXT(ST_X(ST_POINTFROMTEXT('POINT(10 10)'), 5));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:65
SELECT ST_ASTEXT(ST_X(ST_POINTFROMTEXT('POINT(1e308 1e308)'), 1e205));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:67
SELECT ST_ASTEXT(ST_X(ST_POINTFROMWKB(ST_ASWKB(POINT(1.1111,-1.1111))), 5.5555));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:69
SELECT ST_ASTEXT(ST_X(ST_POINTFROMWKB(ST_ASWKB(POINT(10.0000,10.0000))), 50.0000));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:71
SELECT ST_ASTEXT(ST_X(ST_POINTFROMWKB(ST_ASWKB(POINT(-1e308,-1e308))), -1e205));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:77
SELECT ST_ASTEXT(ST_Y(ST_POINTFROMTEXT('POINT(0 0)'),5));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:79
SELECT ST_ASTEXT(ST_Y(ST_POINTFROMTEXT('POINT(10 10)'), 5));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:81
SELECT ST_ASTEXT(ST_Y(ST_POINTFROMTEXT('POINT(1e308 1e308)'), 1e205));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:83
SELECT ST_ASTEXT(ST_Y(ST_POINTFROMWKB(ST_ASWKB(POINT(1.1111,-1.1111))), 5.5555));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:85
SELECT ST_ASTEXT(ST_Y(ST_POINTFROMWKB(ST_ASWKB(POINT(10.0000,10.0000))), 50.0000));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:87
SELECT ST_ASTEXT(ST_Y(ST_POINTFROMWKB(ST_ASWKB(POINT(-1e308,-1e308))), -1e205));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:97
SELECT ST_ASTEXT(ST_X(NULL, 5));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:98
SELECT ST_ASTEXT(ST_X(POINT(4, 5), NULL));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:99
SELECT ST_ASTEXT(ST_X(NULL, NULL));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:101
SELECT ST_ASTEXT(ST_X(ST_POINTFROMWKB(NULL), NULL));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:107
SELECT ST_ASTEXT(ST_X(ST_POINTFROMWKB(ST_ASWKB(POINT(1)), )));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:110
SELECT ST_ASTEXT(ST_X(ST_POINTFROMWKB(ST_ASWKB(POINT(1, 2)), a)));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:113
SELECT ST_ASTEXT(ST_X(ST_POINTFROMWKB(ST_ASWKB(POINT(a,b)), c)));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:116
SELECT ST_ASTEXT(ST_X(ST_POINTFROMTEXT('NULL'), NULL));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:119
SELECT ST_ASTEXT(ST_X(ST_POINTFROMTEXT('POINT()'), 5));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:122
SELECT ST_ASTEXT(ST_X(ST_POINTFROMTEXT('POINT(1)'), 5));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:132
SELECT ST_ASTEXT(ST_Y(NULL, 5));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:133
SELECT ST_ASTEXT(ST_Y(POINT(4, 5), NULL));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:134
SELECT ST_ASTEXT(ST_Y(NULL, NULL));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:136
SELECT ST_ASTEXT(ST_Y(ST_POINTFROMWKB(NULL), NULL));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:142
SELECT ST_ASTEXT(ST_Y(ST_POINTFROMWKB(ST_ASWKB(POINT(1)), )));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:145
SELECT ST_ASTEXT(ST_Y(ST_POINTFROMWKB(ST_ASWKB(POINT(1, 2)), a)));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:148
SELECT ST_ASTEXT(ST_Y(ST_POINTFROMWKB(ST_ASWKB(POINT(a,b)), c)));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:151
SELECT ST_ASTEXT(ST_Y(ST_POINTFROMTEXT('NULL'), NULL));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:154
SELECT ST_ASTEXT(ST_Y(ST_POINTFROMTEXT('POINT()'), 5));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:157
SELECT ST_ASTEXT(ST_Y(ST_POINTFROMTEXT('POINT(1)'), 5));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:166
SELECT ST_X(POINT(pow(2, 2048), 4), 5);
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:168
SELECT ST_Y(POINT(pow(2, 2048), 4), 5);
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:171
SELECT ST_Y(POINT(4, pow(2, 2048)), 5);
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:173
SELECT ST_X(POINT(4, pow(2, 2048)), 5);
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:176
SELECT ST_X(POINT(4, 5), pow(2, 2048));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:178
SELECT ST_Y(POINT(4, 5), pow(2, 2048));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:185
SELECT ST_X(ST_GeomFromText('LINESTRING(0 0, 1 1)'), 5);
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:188
SELECT ST_Y(ST_GeomFromText('LINESTRING(0 0, 1 1)'), 5);
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:191
SELECT ST_X(ST_GEOMFROMTEXT('POLYGON((0 0,2 2,0 2,0 0))'), -1024);
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:194
SELECT ST_Y(ST_GEOMFROMTEXT('POLYGON((0 0,2 2,0 2,0 0))'), -1024);
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:197
SELECT ST_X(ST_GEOMFROMTEXT('MULTIPOINT(10 40, 40 30, 20 20, 30 10)'), 1024);
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:200
SELECT ST_Y(ST_GEOMFROMTEXT('MULTIPOINT(10 40, 40 30, 20 20, 30 10)'), 1024);
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:203
SELECT ST_X(ST_GEOMFROMTEXT("MULTILINESTRING((10 10, 20 20, 10 40)," 
"(40 40, 30 30, 40 20, 30 10))"), 1024);
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:207
SELECT ST_Y(ST_GEOMFROMTEXT("MULTILINESTRING((10 10, 20 20, 10 40)," 
"(40 40, 30 30, 40 20, 30 10))"), 1024);
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:211
SELECT ST_X(ST_GEOMFROMTEXT("MULTIPOLYGON(((40 40, 20 45, 45 30, 40 40))," 
"((20 35, 10 30, 10 10, 30 5, 45 20, 20 35)))"), -1024);
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:215
SELECT ST_Y(ST_GEOMFROMTEXT("MULTIPOLYGON(((40 40, 20 45, 45 30, 40 40))," 
"((20 35, 10 30, 10 10, 30 5, 45 20, 20 35)))"), -1024);
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:219
SELECT ST_X(ST_GEOMFROMTEXT("GEOMETRYCOLLECTION("
                               "POINT(4 6),"
                               "LINESTRING(4 6,7 10),"
                               "POLYGON ((30 10, 40 40, 20 40, 10 20, 30 10)),"
                               "MULTIPOINT (10 40, 40 30, 20 20, 30 10),"
                               "MULTILINESTRING ((10 10, 20 20, 10 40),"
                                 "(40 40, 30 30, 40 20, 30 10)),"
                               "MULTIPOLYGON (((30 20, 45 40, 10 40, 30 20)),"
                                 "((15 5, 40 10, 10 20, 5 10, 15 5)))"
                               ")"
                             ), 1024);
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:232
SELECT ST_Y(ST_GEOMFROMTEXT("GEOMETRYCOLLECTION("
                               "POINT(4 6),"
                               "LINESTRING(4 6,7 10),"
                               "POLYGON ((30 10, 40 40, 20 40, 10 20, 30 10)),"
                               "MULTIPOINT (10 40, 40 30, 20 20, 30 10),"
                               "MULTILINESTRING ((10 10, 20 20, 10 40),"
                                 "(40 40, 30 30, 40 20, 30 10)),"
                               "MULTIPOLYGON (((30 20, 45 40, 10 40, 30 20)),"
                                 "((15 5, 40 10, 10 20, 5 10, 15 5)))"
                               ")"
                             ), 1024);
--#
-- source: suite/gis/t/srs.test:10
SET @number_of_srss =
  (SELECT COUNT(*) FROM INFORMATION_SCHEMA.ST_SPATIAL_REFERENCE_SYSTEMS);
--#
-- source: suite/gis/t/srs.test:17
SELECT
  ST_DISTANCE(
    ST_GEOMFROMTEXT('POINT(0 0)', srs_id),
    ST_GEOMFROMTEXT('POINT(0 0)', srs_id)
  )
  FROM information_schema.ST_SPATIAL_REFERENCE_SYSTEMS;
--#
-- source: suite/gis/t/srs.test:26
SELECT * FROM information_schema.ST_SPATIAL_REFERENCE_SYSTEMS WHERE srs_id=4326;
--#
-- source: suite/gis/t/srs.test:34
CREATE USER srs_test@localhost;
--#
-- source: suite/gis/t/srs.test:76
GRANT CREATE_SPATIAL_REFERENCE_SYSTEM ON *.* TO 'srs_test'@'localhost';
--#
-- source: suite/gis/t/srs.test:98
DROP USER srs_test@localhost;
--#
-- source: suite/gis/t/srs.test:111
CREATE SPATIAL REFERENCE SYSTEM -1
NAME 'foo'
DEFINITION 'GEOGCS["WGS 84",DATUM["World Geodetic System 1984",SPHEROID["WGS 84",6378137,298.257223563,AUTHORITY["EPSG","7030"]],AUTHORITY["EPSG","6326"]],PRIMEM["Greenwich",0,AUTHORITY["EPSG","8901"]],UNIT["degree",0.017453292519943278,AUTHORITY["EPSG","9122"]],AXIS["Lat",NORTH],AXIS["Lon",EAST],AUTHORITY["EPSG","4326"]]';
--#
-- source: suite/gis/t/srs.test:230
CREATE SPATIAL REFERENCE SYSTEM 1000000000
NAME 'foo'
ORGANIZATION 'foo' IDENTIFIED BY -1
DEFINITION 'GEOGCS["WGS 84",DATUM["World Geodetic System 1984",SPHEROID["WGS 84",6378137,298.257223563,AUTHORITY["EPSG","7030"]],AUTHORITY["EPSG","6326"]],PRIMEM["Greenwich",0,AUTHORITY["EPSG","8901"]],UNIT["degree",0.017453292519943278,AUTHORITY["EPSG","9122"]],AXIS["Lat",NORTH],AXIS["Lon",EAST],AUTHORITY["EPSG","4326"]]';
--#
-- source: suite/gis/t/srs.test:309
CREATE TABLE t1 (g GEOMETRY SRID 1000000000);
--#
-- source: suite/gis/t/srs.test:384
CREATE TABLE t1 (g GEOMETRY SRID 1000000001);
--#
-- source: suite/gis/t/srs.test:565
DROP SPATIAL REFERENCE SYSTEM -1;
--#
-- source: suite/gis/t/srs.test:601
SELECT COUNT(*) AS should_be_zero FROM information_schema.ST_SPATIAL_REFERENCE_SYSTEMS
WHERE srs_id >= 1000000 AND srs_id < 2000000;
--#
-- source: suite/gis/t/srs.test:2217
SELECT @number_of_srss = COUNT(*) AS should_be_true
FROM INFORMATION_SCHEMA.ST_SPATIAL_REFERENCE_SYSTEMS;
--#
-- source: suite/gis/t/srs.test:2239
REVOKE CREATE_SPATIAL_REFERENCE_SYSTEM ON *.* FROM root@localhost;
--#
-- source: suite/gis/t/srs.test:2240
REVOKE CREATE_SPATIAL_REFERENCE_SYSTEM ON *.* FROM u1;
--#
-- source: suite/gis/t/st_buffer.test:4
CREATE TABLE gis_geometries (fid INTEGER NOT NULL PRIMARY KEY, g GEOMETRY);
--#
-- source: suite/gis/t/st_buffer.test:8
INSERT INTO gis_geometries VALUES
  (119,ST_GEOMFROMTEXT('POINT(0 179)', 4326)),
  (120,ST_GEOMFROMTEXT('POINT(0 -179)', 4326));
--#
-- source: suite/gis/t/st_buffer.test:15
SELECT count(ST_ASTEXT(g) != 'NULL') FROM gis_geometries;
--#
-- source: suite/gis/t/st_buffer.test:28
SET @p_square = ST_BUFFER_STRATEGY('point_square');
--#
-- source: suite/gis/t/st_buffer.test:29
SET @p_circle = ST_BUFFER_STRATEGY('point_circle', 42);
--#
-- source: suite/gis/t/st_buffer.test:30
SET @e_flat = ST_BUFFER_STRATEGY('end_flat');
--#
-- source: suite/gis/t/st_buffer.test:31
SET @e_round = ST_BUFFER_STRATEGY('end_round', 42);
--#
-- source: suite/gis/t/st_buffer.test:32
SET @j_miter = ST_BUFFER_STRATEGY('join_miter', 3.3);
--#
-- source: suite/gis/t/st_buffer.test:33
SET @j_round = ST_BUFFER_STRATEGY('join_round', 42);
--#
-- source: suite/gis/t/st_buffer.test:35
SET @geo_pt = ST_GEOMFROMTEXT('POINT(0 0)', 4326);
--#
-- source: suite/gis/t/st_buffer.test:36
SET @cart_pt = ST_GEOMFROMTEXT('POINT(0 0)');
--#
-- source: suite/gis/t/st_buffer.test:37
SET @cart_ls = ST_GEOMFROMTEXT('LINESTRING(0 0, 1 1, 2 0)');
--#
-- source: suite/gis/t/st_buffer.test:38
SET @cart_py = ST_GEOMFROMTEXT('POLYGON((0 0, 0 1, 1 1, 1 0, 0 0))');
--#
-- source: suite/gis/t/st_buffer.test:39
SET @cart_mpt = ST_GEOMFROMTEXT('MULTIPOINT((0 0), (2 2))');
--#
-- source: suite/gis/t/st_buffer.test:40
SET @cart_mls = ST_GEOMFROMTEXT('MULTILINESTRING((0 0, 1 1, 2 0), (3 0, 4 1, 5 0))');
--#
-- source: suite/gis/t/st_buffer.test:41
SET @cart_mpy = ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0, 0 1, 1 1, 1 0, 0 0)), ((3 0, 3 1, 4 1, 4 0, 3 0)))');
--#
-- source: suite/gis/t/st_buffer.test:42
SET @cart_gc = ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(0 0, 1 1, 2 0), POLYGON((0 0, 0 1, 1 1, 1 0, 0 0)))');
--#
-- source: suite/gis/t/st_buffer.test:49
SELECT ST_ASTEXT(ST_BUFFER(@cart_pt, 2, ST_BUFFER_STRATEGY('point_square')));
--#
-- source: suite/gis/t/st_buffer.test:50
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 2, @p_square));
--#
-- source: suite/gis/t/st_buffer.test:53
SELECT ST_ASTEXT(ST_BUFFER(g, 200000)) FROM gis_geometries WHERE fid=119;
--#
-- source: suite/gis/t/st_buffer.test:55
SELECT ST_ASTEXT(ST_BUFFER(g, 200000)) FROM gis_geometries WHERE fid=120;
--#
-- source: suite/gis/t/st_buffer.test:56
DROP TABLE gis_geometries;
--#
-- source: suite/gis/t/st_buffer.test:63
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'), 20));
--#
-- source: suite/gis/t/st_buffer.test:68
DO ST_ASTEXT(ST_BUFFER(@cart_pt, 1, @e_flat));
--#
-- source: suite/gis/t/st_buffer.test:70
DO ST_ASTEXT(ST_BUFFER(@cart_pt, 1, @j_round));
--#
-- source: suite/gis/t/st_buffer.test:72
DO ST_ASTEXT(ST_BUFFER(@cart_pt, -1));
--#
-- source: suite/gis/t/st_buffer.test:74
DO ST_ASTEXT(ST_BUFFER(@cart_ls, 2, @p_square));
--#
-- source: suite/gis/t/st_buffer.test:76
DO ST_ASTEXT(ST_BUFFER(@cart_ls, -2));
--#
-- source: suite/gis/t/st_buffer.test:78
DO ST_ASTEXT(ST_BUFFER(@cart_py, 3, @p_square));
--#
-- source: suite/gis/t/st_buffer.test:80
DO ST_ASTEXT(ST_BUFFER(@cart_py, 3, @e_flat));
--#
-- source: suite/gis/t/st_buffer.test:82
DO ST_ASTEXT(ST_BUFFER(@cart_mpt, 4, @e_flat));
--#
-- source: suite/gis/t/st_buffer.test:84
DO ST_ASTEXT(ST_BUFFER(@cart_mpt, 4, @j_round));
--#
-- source: suite/gis/t/st_buffer.test:86
DO ST_ASTEXT(ST_BUFFER(@cart_mpt, -4));
--#
-- source: suite/gis/t/st_buffer.test:88
DO ST_ASTEXT(ST_BUFFER(@cart_mls, 5, @p_square));
--#
-- source: suite/gis/t/st_buffer.test:90
DO ST_ASTEXT(ST_BUFFER(@cart_mls, -5));
--#
-- source: suite/gis/t/st_buffer.test:92
DO ST_ASTEXT(ST_BUFFER(@cart_mpy, 6, @p_square));
--#
-- source: suite/gis/t/st_buffer.test:94
DO ST_ASTEXT(ST_BUFFER(@cart_mpy, 6, @e_flat));
--#
-- source: suite/gis/t/st_buffer.test:96
DO ST_ASTEXT(ST_BUFFER(@cart_gc, -7));
--#
-- source: suite/gis/t/st_buffer.test:98
DO ST_ASTEXT(ST_BUFFER(@geo_pt, 2000, @p_square));
--#
-- source: suite/gis/t/st_buffer.test:100
DO ST_ASTEXT(ST_BUFFER(@geo_pt, 2000, @e_flat));
--#
-- source: suite/gis/t/st_buffer.test:102
DO ST_ASTEXT(ST_BUFFER(@geo_pt, 2000, @j_round));
--#
-- source: suite/gis/t/st_buffer.test:104
DO ST_ASTEXT(ST_BUFFER(@geo_pt, -2000));
--#
-- source: suite/gis/t/st_buffer.test:108
DO ST_ASTEXT(ST_BUFFER(@cart_pt, 1, @p_square, @p_circle));
--#
-- source: suite/gis/t/st_buffer.test:110
DO ST_ASTEXT(ST_BUFFER(@cart_pt, 1, @p_circle, @p_square));
--#
-- source: suite/gis/t/st_buffer.test:112
DO ST_ASTEXT(ST_BUFFER(@cart_ls, 2, @e_flat, @e_round));
--#
-- source: suite/gis/t/st_buffer.test:114
DO ST_ASTEXT(ST_BUFFER(@cart_ls, 2, @e_round, @e_flat));
--#
-- source: suite/gis/t/st_buffer.test:116
DO ST_ASTEXT(ST_BUFFER(@cart_py, 2, @j_miter, @j_round));
--#
-- source: suite/gis/t/st_buffer.test:118
DO ST_ASTEXT(ST_BUFFER(@cart_py, 2, @j_round, @j_miter));
--#
-- source: suite/gis/t/st_buffer.test:122
DO ST_ASTEXT(ST_BUFFER(@cart_pt, 2, 2));
--#
-- source: suite/gis/t/st_buffer.test:125
DO ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(12,34 0)'), 1));
--#
-- source: suite/gis/t/st_buffer.test:128
DO ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0, 2 0, 2 2, 2 0, 1 1)', 4326), 100));
--#
-- source: suite/gis/t/st_buffer.test:131
DO ST_BUFFER(@pt_lat_minus_91, 20000);
--#
-- source: suite/gis/t/st_buffer.test:133
DO ST_BUFFER(@pt_lat_plus_91, 20000);
--#
-- source: suite/gis/t/st_buffer.test:135
DO ST_BUFFER(@pt_long_minus_181, 20000);
--#
-- source: suite/gis/t/st_buffer.test:137
DO ST_BUFFER(@pt_long_plus_181, 20000);
--#
-- source: suite/gis/t/st_collect.test:4
CREATE TABLE table_simple_aggregation ( running_number INTEGER NOT NULL
AUTO_INCREMENT, grouping_condition INTEGER, location GEOMETRY , PRIMARY KEY (
running_number));
--#
-- source: suite/gis/t/st_collect.test:7
INSERT INTO table_simple_aggregation ( grouping_condition, location ) VALUES
( 0,ST_GEOMFROMTEXT('POINT(0 0)',4326)),
( 1,ST_GEOMFROMTEXT('POINT(0 0)',4326)),
( 0,ST_GEOMFROMTEXT('POINT(1 0)',4326)),
( 1,ST_GEOMFROMTEXT('POINT(2 0)',4326)),
( 0,ST_GEOMFROMTEXT('POINT(3 0)',4326));
--#
-- source: suite/gis/t/st_collect.test:17
SELECT ST_EQUALS( (SELECT ST_COLLECT( location ) AS t FROM
table_simple_aggregation) , ST_GEOMFROMTEXT('MULTIPOINT((0 0),(0 0),(1 0),(2
0),(3 0)) ',4326));
--#
-- source: suite/gis/t/st_collect.test:22
SELECT ST_EQUALS( (SELECT ST_COLLECT( DISTINCT location ) AS t FROM
table_simple_aggregation) , ST_GEOMFROMTEXT('MULTIPOINT((0 0),(1 0),(2 0),(3
0)) ',4326));
--#
-- source: suite/gis/t/st_collect.test:31
SELECT ST_ASTEXT(ST_COLLECT( DISTINCT location )) AS t FROM
table_simple_aggregation GROUP BY grouping_condition;
--#
-- source: suite/gis/t/st_collect.test:35
SELECT st_astext(ST_COLLECT( distinct location )) AS t from
table_simple_aggregation group by st_latitude(location) with rollup;
--#
-- source: suite/gis/t/st_collect.test:39
INSERT INTO table_simple_aggregation (location) VALUES
( ST_GEOMFROMTEXT('POINT(0 -0)'         ,4326)),
( NULL);
--#
-- source: suite/gis/t/st_collect.test:46
SELECT ST_EQUALS((SELECT ST_COLLECT(LOCATION) AS T FROM
table_simple_aggregation), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION( MULTIPOINT((0
0),(1 0),(3 0)), MULTIPOINT((2 0),(0 0)), POINT(0 0))',4326));
--#
-- source: suite/gis/t/st_collect.test:53
SELECT  (SELECT ST_COLLECT(location) AS t FROM table_simple_aggregation WHERE
location = NULL) IS NULL;
--#
-- source: suite/gis/t/st_collect.test:57
SELECT  (SELECT ST_COLLECT(location) AS t FROM table_simple_aggregation WHERE
st_srid(location)=2110) IS NULL;
--#
-- source: suite/gis/t/st_collect.test:60
INSERT INTO table_simple_aggregation (location) VALUES
( ST_GEOMFROMTEXT('POINT(0 -0)'         ,4326)),
( NULL),
( NULL);
--#
-- source: suite/gis/t/st_collect.test:64
SELECT ST_ASTEXT(ST_COLLECT(location) OVER ( ROWS BETWEEN 1 PRECEDING AND
CURRENT ROW))  FROM table_simple_aggregation;
--#
-- source: suite/gis/t/st_collect.test:70
SELECT ST_ASTEXT(ST_COLLECT(DISTINCT location)) AS geo, SUM(running_number)
OVER()  FROM table_simple_aggregation GROUP BY running_number;
--#
-- source: suite/gis/t/st_collect.test:73
SELECT ST_ASTEXT(ST_COLLECT(DISTINCT location)) AS geo, SUM(grouping_condition)
OVER(), grouping_condition FROM table_simple_aggregation GROUP BY
grouping_condition;
--#
-- source: suite/gis/t/st_collect.test:77
SELECT ST_ASTEXT(ST_COLLECT(location)) AS geo, SUM(grouping_condition) OVER(),
grouping_condition FROM table_simple_aggregation GROUP BY grouping_condition;
--#
-- source: suite/gis/t/st_collect.test:80
SELECT ST_ASTEXT(ST_COLLECT(location)) AS geo, SUM(running_number) OVER()  FROM
table_simple_aggregation GROUP BY running_number;
--#
-- source: suite/gis/t/st_collect.test:86
DROP TABLE table_simple_aggregation;
--#
-- source: suite/gis/t/st_collect.test:90
CREATE TABLE multi_srs_table ( running_number INTEGER NOT NULL AUTO_INCREMENT,
geometry GEOMETRY , PRIMARY KEY ( running_number ));
--#
-- source: suite/gis/t/st_collect.test:92
INSERT INTO multi_srs_table( geometry ) VALUES
(ST_GEOMFROMTEXT('POINT(60 -24)'         ,4326)),
(ST_GEOMFROMTEXT('POINT(61 -24)'         ,4326)),
(ST_GEOMFROMTEXT('POINT(38 77)'));
--#
-- source: suite/gis/t/st_collect.test:100
SELECT ST_ASTEXT(ST_COLLECT(geometry)) AS t FROM multi_srs_table;
--#
-- source: suite/gis/t/st_collect.test:108
SELECT st_srid(geometry),ST_ASTEXT(ST_COLLECT( geometry )) AS t FROM
multi_srs_table GROUP BY ST_SRID(geometry);
--#
-- source: suite/gis/t/st_collect.test:113
SELECT st_srid(geometry),ST_ASTEXT(ST_COLLECT( geometry )) AS t FROM
multi_srs_table GROUP BY ST_SRID(geometry) WITH ROLLUP;
--#
-- source: suite/gis/t/st_collect.test:117
INSERT INTO multi_srs_table( geometry ) VALUES
(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(60 -24))'         ,4326));
--#
-- source: suite/gis/t/st_collect.test:125
DROP TABLE multi_srs_table;
--#
-- source: suite/gis/t/st_collect.test:128
CREATE TABLE simple_table ( running_number INTEGER NOT NULL AUTO_INCREMENT ,
geo GEOMETRY, PRIMARY KEY ( RUNNING_NUMBER));
--#
-- source: suite/gis/t/st_collect.test:130
INSERT INTO simple_table ( geo) VALUES
(ST_GEOMFROMTEXT('POINT(0 0)')),
(ST_GEOMFROMTEXT('LINESTRING(1 0, 1 1)')),
(ST_GEOMFROMTEXT('LINESTRING(2 0, 2 1)')),
(ST_GEOMFROMTEXT('POLYGON((3 0, 0 0, 0 3, 3 3, 3 0))')),
(ST_GEOMFROMTEXT('POLYGON((4 0, 0 0, 0 4, 4 4, 4 0))')),
(ST_GEOMFROMTEXT('MULTIPOINT(5 0)')),
(ST_GEOMFROMTEXT('MULTIPOINT(6 0)')),
(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY')),
(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/st_collect.test:153
SELECT ST_ASTEXT(ST_COLLECT(geo) OVER( ORDER BY running_number ROWS BETWEEN 1
PRECEDING AND CURRENT ROW)) AS geocollect  FROM simple_table;
--#
-- source: suite/gis/t/st_collect.test:158
SELECT ST_ASTEXT(ST_COLLECT( DISTINCT geo) OVER( ORDER BY running_number ROWS
BETWEEN 1 PRECEDING AND CURRENT ROW)) AS geocollect  FROM simple_table WHERE
ST_EQUALS(geo,ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/st_collect.test:163
SELECT ST_ASTEXT(ST_COLLECT(geo)) FROM simple_table GROUP BY geo WITH ROLLUP;
--#
-- source: suite/gis/t/st_collect.test:166
SELECT CAST(ST_COLLECT(geo) AS DECIMAL ) FROM simple_table;
--#
-- source: suite/gis/t/st_collect.test:168
DROP TABLE simple_table;
--#
-- source: suite/gis/t/st_collect.test:170
set @d:=repeat(1,228);
--#
-- source: suite/gis/t/st_collect.test:172
select st_collect(substr(@d,110,47));
--#
-- source: suite/gis/t/st_collect.test:174
select st_collect(left(@d,42));
--#
-- source: suite/gis/t/st_collect.test:176
select st_collect(right(@d,42));
--#
-- source: suite/gis/t/st_collect.test:179
create table t(a datetime);
--#
-- source: suite/gis/t/st_collect.test:181
select st_astext(st_collect(point(1,1))) from t group by a ;
--#
-- source: suite/gis/t/st_difference.test:16
SET @star_of_elems='MULTIPOLYGON(((5 0,15 5,25 0,22 10,30 15,19 15,5 0)),((19 15,15 25,11 15,19 15)))';
--#
-- source: suite/gis/t/st_difference.test:17
SET @star_collection_elems='GEOMETRYCOLLECTION(MULTIPOLYGON(((5 0,15 5,25 0,22 10,30 15,19 15,5 0)),((19 15,15 25,11 15,19 15))),POLYGON((5 0,7 10,0 15,10 15,15 25,20 15,30 15,22 10,25 0,15 5,5 0),(10 6,10 10,7 12,13 13,15 18,17 13,21 13,18 10,20 6,15 8,10 6)),MULTILINESTRING((25 0,0 15,15 30,0 5)),LINESTRING(15 25,15 10),MULTIPOINT(5 0,25 0),POINT(15 25))';
--#
-- source: suite/gis/t/st_difference.test:19
INSERT INTO gis_geometrycollection VALUES (103,ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/st_difference.test:23
SELECT count(g IS NULL) FROM gis_geometrycollection;
--#
-- source: suite/gis/t/st_difference.test:25
SELECT count(g2 IS NULL) FROM gis_geometrycollection_2;
--#
-- source: suite/gis/t/st_difference.test:30
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_collection_elems)));
--#
-- source: suite/gis/t/st_difference.test:31
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('POLYGON((1 1,2 1,2 2,1 2,1 1))')));
--#
-- source: suite/gis/t/st_difference.test:32
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POLYGON((1 1,2 1,2 2,1 2,1 1))')));
--#
-- source: suite/gis/t/st_difference.test:34
SELECT ST_ASTEXT(ST_DIFFERENCE(g,ST_GEOMFROMTEXT('POINT(0 0)'))) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/st_difference.test:41
SELECT ST_ASTEXT(ST_DIFFERENCE(NULL,ST_GEOMFROMTEXT(@star_of_elems)));
--#
-- source: suite/gis/t/st_difference.test:42
SELECT ST_ASTEXT(ST_DIFFERENCE(NULL,ST_GEOMFROMTEXT('POINT(0 0)')));
--#
-- source: suite/gis/t/st_difference.test:43
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT('POINT(0 0)'),NULL));
--#
-- source: suite/gis/t/st_difference.test:44
SELECT ST_ASTEXT(ST_DIFFERENCE(g,NULL)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/st_difference.test:46
SELECT ST_ASTEXT(ST_DIFFERENCE(fid,NULL)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/st_difference.test:73
DO ST_ASTEXT(ST_DIFFERENCE(x'40420f00010100000000000000000000000000000000000000',x'40420f00010100000000000000000000000000000000000000'));
--#
-- source: suite/gis/t/st_difference.test:77
DO ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POINT(0 1)',4326)));
--#
-- source: suite/gis/t/st_difference.test:79
DO ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT('POINT(0 0)',4145),ST_GEOMFROMTEXT('POINT(0 1)',4326)));
--#
-- source: suite/gis/t/st_difference.test:83
SELECT ST_ASTEXT(ST_DIFFERENCE(fid,ST_GEOMFROMTEXT('POINT(0 0)'))) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/st_difference.test:85
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT('POINT(0 0)'),fid)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/st_difference.test:104
DO ST_DIFFERENCE(@pt_lat_minus_91, @pt);
--#
-- source: suite/gis/t/st_difference.test:106
DO ST_DIFFERENCE(@pt_lat_plus_91, @pt);
--#
-- source: suite/gis/t/st_difference.test:108
DO ST_DIFFERENCE(@pt_long_minus_181, @pt);
--#
-- source: suite/gis/t/st_difference.test:110
DO ST_DIFFERENCE(@pt_long_plus_181, @pt);
--#
-- source: suite/gis/t/st_difference.test:116
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT('POLYGON((1 1,2 1,2 2,1 2,1 1))'),ST_GEOMFROMTEXT('POLYGON((0 1,1.5 1,1 2,0 2,0 1))')));
--#
-- source: suite/gis/t/st_difference.test:118
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT('POLYGON((1 1,1 2,2 2,2 1,1 1))', 4326),ST_GEOMFROMTEXT('POLYGON((0 1,0 2,1 2,1 1,0 1))', 4326)));
--#
-- source: suite/gis/t/st_frechet_distance.test:4
SELECT ST_FRECHETDISTANCE(NULL,NULL);
--#
-- source: suite/gis/t/st_frechet_distance.test:5
SELECT ST_FRECHETDISTANCE(NULL,'');
--#
-- source: suite/gis/t/st_frechet_distance.test:9
DO ST_FRECHETDISTANCE('LINESTRING(0 0, 0 1)');
--#
-- source: suite/gis/t/st_frechet_distance.test:13
DO ST_FRECHETDISTANCE('','');
--#
-- source: suite/gis/t/st_frechet_distance.test:16
SELECT ST_FRECHETDISTANCE(0xffffffff01020000000500000000000000000000000000000000000000000000000000F03F000000000000F03F000000000000F03F00000000000000400000000000000040000000000000F03F00000000000000400000000000000040,0xffffffff01020000000500000000000000000000000000000000000000000000000000F03F000000000000F03F000000000000F03F00000000000000400000000000000040000000000000F03F00000000000000400000000000000040);
--#
-- source: suite/gis/t/st_frechet_distance.test:19
DO ST_FRECHETDISTANCE
(ST_GEOMFROMTEXT('LINESTRING(0 0,1 1,2 1,1 2,2 2)', 4326),
 ST_GEOMFROMTEXT('LINESTRING(0 1,1 0,1 1,1 2,1 3)', 0));
--#
-- source: suite/gis/t/st_frechet_distance.test:28
DO ST_FRECHETDISTANCE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(0 1)'));
--#
-- source: suite/gis/t/st_frechet_distance.test:30
DO ST_FRECHETDISTANCE(ST_GEOMFROMTEXT('LINESTRING(0 0, 0 1)'), ST_GEOMFROMTEXT('MULTIPOINT(0 1)'));
--#
-- source: suite/gis/t/st_frechet_distance.test:32
DO ST_FRECHETDISTANCE(ST_GEOMFROMTEXT('LINESTRING(0 0, 0 1)'), ST_GEOMFROMTEXT('MULTILINESTRING((0 0, 1 0))'));
--#
-- source: suite/gis/t/st_frechet_distance.test:34
DO ST_FRECHETDISTANCE(ST_GEOMFROMTEXT('LINESTRING(0 0, 0 1)'), ST_GEOMFROMTEXT('POLYGON((0 0, 1 0, 1 1, 0 0))'));
--#
-- source: suite/gis/t/st_frechet_distance.test:36
DO ST_FRECHETDISTANCE(ST_GEOMFROMTEXT('LINESTRING(0 0, 0 1)'), ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0, 1 0, 1 1, 0 0)))'));
--#
-- source: suite/gis/t/st_frechet_distance.test:38
DO ST_FRECHETDISTANCE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0, 1 0, 1 1, 0 0)))', 4326), ST_GEOMFROMTEXT('LINESTRING(0 0, 0 1)', 4326));
--#
-- source: suite/gis/t/st_frechet_distance.test:40
DO ST_FRECHETDISTANCE(ST_GEOMFROMTEXT('LINESTRING(0 0, 0 1)'), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0, 0 1))'));
--#
-- source: suite/gis/t/st_frechet_distance.test:42
DO ST_FRECHETDISTANCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0, 0 1))'), ST_GEOMFROMTEXT('LINESTRING(0 0, 0 1)'));
--#
-- source: suite/gis/t/st_frechet_distance.test:44
DO ST_FRECHETDISTANCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0, 0 1))', 4326), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0, 0 1))', 4326));
--#
-- source: suite/gis/t/st_frechet_distance.test:49
DO ST_FRECHETDISTANCE(ST_GEOMFROMTEXT('LINESTRING(0 0, 0 1e308, 1e308 1e308)'), ST_GEOMFROMTEXT('LINESTRING(0 0, 0 1)'));
--#
-- source: suite/gis/t/st_frechet_distance.test:54
SELECT
  ROUND(
    ST_FRECHETDISTANCE
       (ST_GEOMFROMTEXT('LINESTRING(0 0,1 1,2 1,1 2,2 2)', 0),
        ST_GEOMFROMTEXT('LINESTRING(0 1,1 0,1 1,1 2,1 3)', 0)),
    2
  ) AS dfd;
--#
-- source: suite/gis/t/st_frechet_distance.test:63
SELECT
  ROUND(
    ST_FRECHETDISTANCE
       (ST_GEOMFROMTEXT('LINESTRING(0 0,1 1,2 1,1 2,2 2)', 4326),
        ST_GEOMFROMTEXT('LINESTRING(0 1,1 0,1 1,1 2,1 3)', 4326),
        'foot'),
    2
  ) AS dfd;
--#
-- source: suite/gis/t/st_hausdorff_distance.test:4
SELECT ST_HausdorffDistance(NULL,NULL);
--#
-- source: suite/gis/t/st_hausdorff_distance.test:5
SELECT ST_HausdorffDistance(NULL,'');
--#
-- source: suite/gis/t/st_hausdorff_distance.test:9
DO ST_HausdorffDistance('LINESTRING(0 0, 0 1)');
--#
-- source: suite/gis/t/st_hausdorff_distance.test:13
DO ST_HausdorffDistance('','');
--#
-- source: suite/gis/t/st_hausdorff_distance.test:16
SELECT st_hausdorffdistance(0xffffffff01020000000500000000000000000000000000000000000000000000000000F03F000000000000F03F000000000000F03F00000000000000400000000000000040000000000000F03F00000000000000400000000000000040,0xffffffff01020000000500000000000000000000000000000000000000000000000000F03F000000000000F03F000000000000F03F00000000000000400000000000000040000000000000F03F00000000000000400000000000000040);
--#
-- source: suite/gis/t/st_hausdorff_distance.test:19
DO ST_HausdorffDistance
(ST_GEOMFROMTEXT('LINESTRING(0 0,1 1,2 1,1 2,2 2)', 4326),
 ST_GEOMFROMTEXT('LINESTRING(0 1,1 0,1 1,1 2,1 3)', 0));
--#
-- source: suite/gis/t/st_hausdorff_distance.test:28
DO ST_HausdorffDistance(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(0 1)'));
--#
-- source: suite/gis/t/st_hausdorff_distance.test:30
DO ST_HausdorffDistance(ST_GEOMFROMTEXT('LINESTRING(0 0, 0 1)'), ST_GEOMFROMTEXT('MULTIPOINT(0 1)'));
--#
-- source: suite/gis/t/st_hausdorff_distance.test:32
DO ST_HausdorffDistance(ST_GEOMFROMTEXT('LINESTRING(0 0, 0 1)'), ST_GEOMFROMTEXT('POLYGON((0 0, 1 0, 1 1, 0 0))'));
--#
-- source: suite/gis/t/st_hausdorff_distance.test:34
DO ST_HausdorffDistance(ST_GEOMFROMTEXT('LINESTRING(0 0, 0 1)'), ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0, 1 0, 1 1, 0 0)))'));
--#
-- source: suite/gis/t/st_hausdorff_distance.test:36
DO ST_HausdorffDistance(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0, 1 0, 1 1, 0 0)))', 4326), ST_GEOMFROMTEXT('LINESTRING(0 0, 0 1)', 4326));
--#
-- source: suite/gis/t/st_hausdorff_distance.test:38
DO ST_HausdorffDistance(ST_GEOMFROMTEXT('LINESTRING(0 0, 0 1)'), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0, 0 1))'));
--#
-- source: suite/gis/t/st_hausdorff_distance.test:40
DO ST_HausdorffDistance(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0, 0 1))'), ST_GEOMFROMTEXT('LINESTRING(0 0, 0 1)'));
--#
-- source: suite/gis/t/st_hausdorff_distance.test:42
DO ST_HausdorffDistance(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0, 0 1))', 4326), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0, 0 1))', 4326));
--#
-- source: suite/gis/t/st_hausdorff_distance.test:47
DO ST_HausdorffDistance(ST_GEOMFROMTEXT('LINESTRING(0 0, 0 1e308, 1e308 1e308)'), ST_GEOMFROMTEXT('LINESTRING(0 0, 0 1)'));
--#
-- source: suite/gis/t/st_hausdorff_distance.test:52
SELECT
  ROUND(
    ST_HausdorffDistance
       (ST_GEOMFROMTEXT('LINESTRING(0 0, 100 0)', 0),
        ST_GEOMFROMTEXT('LINESTRING(0 0, 50 50, 100 0)', 0)),
    2
  ) AS dfd;
--#
-- source: suite/gis/t/st_hausdorff_distance.test:61
SELECT
  ROUND(
    ST_HausdorffDistance
       (ST_GEOMFROMTEXT('LINESTRING(0 0,1 1,2 1,1 2,2 2)', 4326),
        ST_GEOMFROMTEXT('LINESTRING(0 1,1 0,1 1,1 2,1 3)', 4326),
        'foot'),
    2
  ) AS dfd;
--#
-- source: suite/gis/t/st_intersection.test:16
SET @star_collection_elems='GEOMETRYCOLLECTION(POLYGON((5 0,7 10,0 15,10 15,15 25,20 15,30 15,22 10,25 0,15 5,5 0),(10 6,10 10,7 12,13 13,15 18,17 13,21 13,18 10,20 6,15 8,10 6)),MULTILINESTRING((25 0,0 15,15 30,0 5)),LINESTRING(15 25,15 10),MULTIPOINT(5 0,25 0),POINT(15 25))';
--#
-- source: suite/gis/t/st_intersection.test:31
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_collection_elems)));
--#
-- source: suite/gis/t/st_intersection.test:32
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('POLYGON((1 1,2 1,2 2,1 2,1 1))')));
--#
-- source: suite/gis/t/st_intersection.test:33
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POLYGON((1 1,2 1,2 2,1 2,1 1))')));
--#
-- source: suite/gis/t/st_intersection.test:34
SELECT ST_ASTEXT(ST_INTERSECTION(g,ST_GEOMFROMTEXT(@star_of_elems))) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/st_intersection.test:35
SELECT ST_ASTEXT(ST_INTERSECTION(g,ST_GEOMFROMTEXT('POINT(0 0)'))) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/st_intersection.test:36
SELECT ST_ASTEXT(ST_INTERSECTION(g,g2)) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/st_intersection.test:42
SELECT ST_ASTEXT(ST_INTERSECTION(NULL,ST_GEOMFROMTEXT(@star_of_elems)));
--#
-- source: suite/gis/t/st_intersection.test:43
SELECT ST_ASTEXT(ST_INTERSECTION(NULL,ST_GEOMFROMTEXT('POINT(0 0)')));
--#
-- source: suite/gis/t/st_intersection.test:44
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(0 0)'),NULL));
--#
-- source: suite/gis/t/st_intersection.test:45
SELECT ST_ASTEXT(ST_INTERSECTION(g,NULL)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/st_intersection.test:47
SELECT ST_ASTEXT(ST_INTERSECTION(fid,NULL)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/st_intersection.test:74
DO ST_ASTEXT(ST_INTERSECTION(x'40420f00010100000000000000000000000000000000000000',x'40420f00010100000000000000000000000000000000000000'));
--#
-- source: suite/gis/t/st_intersection.test:78
DO ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POINT(0 1)',4326)));
--#
-- source: suite/gis/t/st_intersection.test:80
DO ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(0 0)',4145),ST_GEOMFROMTEXT('POINT(0 1)',4326)));
--#
-- source: suite/gis/t/st_intersection.test:84
SELECT ST_ASTEXT(ST_INTERSECTION(fid,ST_GEOMFROMTEXT('POINT(0 0)'))) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/st_intersection.test:86
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(0 0)'),fid)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/st_intersection.test:105
DO ST_INTERSECTION(@pt_lat_minus_91, @pt);
--#
-- source: suite/gis/t/st_intersection.test:107
DO ST_INTERSECTION(@pt_lat_plus_91, @pt);
--#
-- source: suite/gis/t/st_intersection.test:109
DO ST_INTERSECTION(@pt_long_minus_181, @pt);
--#
-- source: suite/gis/t/st_intersection.test:111
DO ST_INTERSECTION(@pt_long_plus_181, @pt);
--#
-- source: suite/gis/t/st_intersection.test:113
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT('POLYGON((1 1,2 1,2 2,1 2,1 1))'),ST_GEOMFROMTEXT('POLYGON((0 1,1.5 1,1 2,0 2,0 1))')));
--#
-- source: suite/gis/t/st_latitude.test:4
SELECT ST_LATITUDE(NULL);
--#
-- source: suite/gis/t/st_latitude.test:5
SELECT ST_LATITUDE(NULL, NULL);
--#
-- source: suite/gis/t/st_latitude.test:6
SELECT ST_LATITUDE(NULL, 1);
--#
-- source: suite/gis/t/st_latitude.test:7
SELECT ST_LATITUDE(ST_GEOMFROMTEXT('POINT(0 0)', 4326), NULL);
--#
-- source: suite/gis/t/st_latitude.test:11
DO ST_LATITUDE(x'000000000123456789abcdef');
--#
-- source: suite/gis/t/st_latitude.test:13
DO ST_LATITUDE(x'000000000123456789abcdef', 1);
--#
-- source: suite/gis/t/st_latitude.test:17
DO ST_LATITUDE(ST_GEOMFROMTEXT('POINT(0 0)', 4326), -90.000000001);
--#
-- source: suite/gis/t/st_latitude.test:19
DO ST_LATITUDE(ST_GEOMFROMTEXT('POINT(0 0)', 4326), 90.000000001);
--#
-- source: suite/gis/t/st_latitude.test:24
DO ST_LATITUDE(ST_GEOMFROMTEXT('LINESTRING(0 0, 1 1)', 0));
--#
-- source: suite/gis/t/st_latitude.test:26
DO ST_LATITUDE(ST_GEOMFROMTEXT('POLYGON((0 0, 0 1, 1 1, 0 0))', 0));
--#
-- source: suite/gis/t/st_latitude.test:28
DO ST_LATITUDE(ST_GEOMFROMTEXT('MULTIPOINT((0 0))', 0));
--#
-- source: suite/gis/t/st_latitude.test:30
DO ST_LATITUDE(ST_GEOMFROMTEXT('MULTIPOINT((0 0), (1 1))', 0));
--#
-- source: suite/gis/t/st_latitude.test:32
DO ST_LATITUDE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0, 1 1))', 0));
--#
-- source: suite/gis/t/st_latitude.test:34
DO ST_LATITUDE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0, 0 1, 1 1, 0 0)))', 0));
--#
-- source: suite/gis/t/st_latitude.test:36
DO ST_LATITUDE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))', 0));
--#
-- source: suite/gis/t/st_latitude.test:39
DO ST_LATITUDE(ST_GEOMFROMTEXT('LINESTRING(0 0, 1 1)', 3857));
--#
-- source: suite/gis/t/st_latitude.test:41
DO ST_LATITUDE(ST_GEOMFROMTEXT('POLYGON((0 0, 0 1, 1 1, 0 0))', 3857));
--#
-- source: suite/gis/t/st_latitude.test:43
DO ST_LATITUDE(ST_GEOMFROMTEXT('MULTIPOINT((0 0))', 3857));
--#
-- source: suite/gis/t/st_latitude.test:45
DO ST_LATITUDE(ST_GEOMFROMTEXT('MULTIPOINT((0 0), (1 1))', 3857));
--#
-- source: suite/gis/t/st_latitude.test:47
DO ST_LATITUDE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0, 1 1))', 3857));
--#
-- source: suite/gis/t/st_latitude.test:49
DO ST_LATITUDE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0, 0 1, 1 1, 0 0)))', 3857));
--#
-- source: suite/gis/t/st_latitude.test:51
DO ST_LATITUDE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))', 3857));
--#
-- source: suite/gis/t/st_latitude.test:54
DO ST_LATITUDE(ST_GEOMFROMTEXT('LINESTRING(0 0, 1 1)', 4326));
--#
-- source: suite/gis/t/st_latitude.test:56
DO ST_LATITUDE(ST_GEOMFROMTEXT('POLYGON((0 0, 0 1, 1 1, 0 0))', 4326));
--#
-- source: suite/gis/t/st_latitude.test:58
DO ST_LATITUDE(ST_GEOMFROMTEXT('MULTIPOINT((0 0))', 4326));
--#
-- source: suite/gis/t/st_latitude.test:60
DO ST_LATITUDE(ST_GEOMFROMTEXT('MULTIPOINT((0 0), (1 1))', 4326));
--#
-- source: suite/gis/t/st_latitude.test:62
DO ST_LATITUDE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0, 1 1))', 4326));
--#
-- source: suite/gis/t/st_latitude.test:64
DO ST_LATITUDE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0, 0 1, 1 1, 0 0)))', 4326));
--#
-- source: suite/gis/t/st_latitude.test:66
DO ST_LATITUDE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))', 4326));
--#
-- source: suite/gis/t/st_latitude.test:70
DO ST_LATITUDE(ST_GEOMFROMTEXT('POINT(0 0)', 0));
--#
-- source: suite/gis/t/st_latitude.test:72
DO ST_LATITUDE(ST_GEOMFROMTEXT('POINT(0 0)', 3857));
--#
-- source: suite/gis/t/st_latitude.test:73
DO ST_LATITUDE(ST_GEOMFROMTEXT('POINT(0 0)', 4326));
--#
-- source: suite/gis/t/st_latitude.test:75
DO ST_LATITUDE(ST_GEOMFROMTEXT('POINT(0 0)', 0), 1);
--#
-- source: suite/gis/t/st_latitude.test:77
DO ST_LATITUDE(ST_GEOMFROMTEXT('POINT(0 0)', 3857), 1);
--#
-- source: suite/gis/t/st_latitude.test:78
DO ST_LATITUDE(ST_GEOMFROMTEXT('POINT(0 0)', 4326), 1);
--#
-- source: suite/gis/t/st_latitude.test:81
SELECT ST_LATITUDE(ST_GEOMFROMTEXT('POINT(1 0)', 4326));
--#
-- source: suite/gis/t/st_latitude.test:82
SELECT HEX(ST_LATITUDE(ST_GEOMFROMTEXT('POINT(0 0)', 4326), 1));
--#
-- source: suite/gis/t/st_latitude.test:85
SELECT ST_LATITUDE(ST_GEOMFROMTEXT('POINT(0 1)', 7035));
--#
-- source: suite/gis/t/st_latitude.test:86
SELECT HEX(ST_LATITUDE(ST_GEOMFROMTEXT('POINT(0 0)', 7035), 1));
--#
-- source: suite/gis/t/st_latitude.test:90
SELECT ST_LATITUDE(ST_GEOMFROMTEXT('POINT(1 0)', 4801));
--#
-- source: suite/gis/t/st_latitude.test:91
SELECT HEX(ST_LATITUDE(ST_GEOMFROMTEXT('POINT(1 0)', 4801), 1));
--#
-- source: suite/gis/t/st_line_interpolate.test:8
CREATE TABLE gis_geometrycollection(fid INTEGER NOT NULL PRIMARY KEY, g GEOMETRY);
--#
-- source: suite/gis/t/st_line_interpolate.test:9
SET @ls='LINESTRING(0 0,0 1)';
--#
-- source: suite/gis/t/st_line_interpolate.test:10
INSERT INTO gis_geometrycollection VALUES (101,ST_GEOMFROMTEXT(@ls));
--#
-- source: suite/gis/t/st_line_interpolate.test:15
SELECT ST_ASTEXT(ST_POINTATDISTANCE(ST_GEOMFROMTEXT(@ls), 0.5));
--#
-- source: suite/gis/t/st_line_interpolate.test:16
SELECT ST_ASTEXT(ST_POINTATDISTANCE(g, 0.5)) FROM gis_geometrycollection WHERE fid=101;
--#
-- source: suite/gis/t/st_line_interpolate.test:17
SELECT ST_ASTEXT(ST_POINTATDISTANCE(ST_GEOMFROMTEXT('LINESTRING(0 0,0 1)'), 0.5));
--#
-- source: suite/gis/t/st_line_interpolate.test:26
SELECT ST_POINTATDISTANCE(NULL, NULL);
--#
-- source: suite/gis/t/st_line_interpolate.test:27
SELECT ST_POINTATDISTANCE(NULL, 2);
--#
-- source: suite/gis/t/st_line_interpolate.test:28
SELECT ST_POINTATDISTANCE(ST_GEOMFROMTEXT('LINESTRING(0 0, 0 1)', 4326), NULL);
--#
-- source: suite/gis/t/st_line_interpolate.test:36
DO ST_POINTATDISTANCE(x'000000000123456789abcdef', 1);
--#
-- source: suite/gis/t/st_line_interpolate.test:41
DO ST_POINTATDISTANCE(0xffffffff01020000000500000000000000000000000000000000000000000000000000F03F000000000000F03F000000000000F03F00000000000000400000000000000040000000000000F03F00000000000000400000000000000040,1);
--#
-- source: suite/gis/t/st_line_interpolate.test:45
DO ST_POINTATDISTANCE(0xE61000000102000000020000000000000000000000F2D24D62108056C000000000000000000000000000000000, 1);
--#
-- source: suite/gis/t/st_line_interpolate.test:47
DO ST_POINTATDISTANCE(0xE6100000010200000002000000000000000000000000000000000000000000000000000000F2D24D62108056C0, 1);
--#
-- source: suite/gis/t/st_line_interpolate.test:49
DO ST_POINTATDISTANCE(0xE61000000102000000020000000000000000000000F2D24D621080564000000000000000000000000000000000, 1);
--#
-- source: suite/gis/t/st_line_interpolate.test:51
DO ST_POINTATDISTANCE(0xE6100000010200000002000000000000000000000000000000000000000000000000000000F2D24D6210805640, 1);
--#
-- source: suite/gis/t/st_line_interpolate.test:55
DO ST_POINTATDISTANCE(0xE610000001020000000200000079E92631088066C0000000000000000000000000000000000000000000000000, 1);
--#
-- source: suite/gis/t/st_line_interpolate.test:57
DO ST_POINTATDISTANCE(0xE61000000102000000020000000000000000000000000000000000000079E92631088066C00000000000000000, 1);
--#
-- source: suite/gis/t/st_line_interpolate.test:59
DO ST_POINTATDISTANCE(0xE610000001020000000200000079E9263108806640000000000000000000000000000000000000000000000000, 1);
--#
-- source: suite/gis/t/st_line_interpolate.test:61
DO ST_POINTATDISTANCE(0xE61000000102000000020000000000000000000000000000000000000079E92631088066400000000000000000, 1);
--#
-- source: suite/gis/t/st_line_interpolate.test:70
DO ST_POINTATDISTANCE(ST_GEOMFROMTEXT('POINT(0 0)', 0), 1);
--#
-- source: suite/gis/t/st_line_interpolate.test:72
DO ST_POINTATDISTANCE(ST_GEOMFROMTEXT('POLYGON((0 0, 0 1, 1 1, 0 0))', 0), 1);
--#
-- source: suite/gis/t/st_line_interpolate.test:74
DO ST_POINTATDISTANCE(ST_GEOMFROMTEXT('MULTIPOINT((0 0), (1 1))', 0), 1);
--#
-- source: suite/gis/t/st_line_interpolate.test:76
DO ST_POINTATDISTANCE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0, 1 1))', 0), 1);
--#
-- source: suite/gis/t/st_line_interpolate.test:78
DO ST_POINTATDISTANCE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0, 0 1, 1 1, 0 0)))', 0), 1);
--#
-- source: suite/gis/t/st_line_interpolate.test:80
DO ST_POINTATDISTANCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))', 0), 1);
--#
-- source: suite/gis/t/st_line_interpolate.test:83
DO ST_POINTATDISTANCE(ST_GEOMFROMTEXT('POINT(0 0)', 4326), 1);
--#
-- source: suite/gis/t/st_line_interpolate.test:85
DO ST_POINTATDISTANCE(ST_GEOMFROMTEXT('POLYGON((0 0, 0 1, 1 1, 0 0))', 4326), 1);
--#
-- source: suite/gis/t/st_line_interpolate.test:87
DO ST_POINTATDISTANCE(ST_GEOMFROMTEXT('MULTIPOINT((0 0), (1 1))', 4326), 1);
--#
-- source: suite/gis/t/st_line_interpolate.test:89
DO ST_POINTATDISTANCE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0, 1 1))', 4326), 1);
--#
-- source: suite/gis/t/st_line_interpolate.test:91
DO ST_POINTATDISTANCE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0, 0 1, 1 1, 0 0)))', 4326), 1);
--#
-- source: suite/gis/t/st_line_interpolate.test:93
DO ST_POINTATDISTANCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))', 4326), 1);
--#
-- source: suite/gis/t/st_line_interpolate.test:97
DO ST_POINTATDISTANCE(ST_GEOMFROMTEXT('LINESTRING(0 0, 0 1)'), 2);
--#
-- source: suite/gis/t/st_line_interpolate.test:99
DO ST_POINTATDISTANCE(ST_GEOMFROMTEXT('LINESTRING(0 0, 0 1)', 4326), 111400);
--#
-- source: suite/gis/t/st_line_interpolate.test:102
DO ST_POINTATDISTANCE(ST_GEOMFROMTEXT('LINESTRING(0 0, 0 1e308, 1e308 1e308)', 0), 1);
--#
-- source: suite/gis/t/st_line_interpolate.test:109
SELECT ST_ASTEXT(ST_POINTATDISTANCE(ST_GEOMFROMTEXT('LINESTRING(0 0, 0 1)'), 0.5));
--#
-- source: suite/gis/t/st_line_interpolate.test:110
SELECT ST_ASTEXT(ST_LINEINTERPOLATEPOINT(ST_GEOMFROMTEXT('LINESTRING(0 0, 0 1)'), 0.5));
--#
-- source: suite/gis/t/st_line_interpolate.test:111
SELECT ST_ASTEXT(ST_LINEINTERPOLATEPOINTS(ST_GEOMFROMTEXT('LINESTRING(0 0, 0 1)'), 0.2));
--#
-- source: suite/gis/t/st_lineinterpolate.test:3
Use test;
--#
-- source: suite/gis/t/st_lineinterpolate.test:8
CREATE PROCEDURE geom_lineinterpolate()
BEGIN
SET @g1 = ST_GeomFromText('LINESTRING(10 10,20 20,30 30,40 40,50 50,60 60,70 70,80 80,90 90)', 4326);
SELECT ST_ASTEXT(ST_PointAtDistance(@g1,0.0));
SELECT ST_ASTEXT(ST_LINEINTERPOLATEPOINT(@g1,0.0));
SELECT ST_ASTEXT(ST_LINEINTERPOLATEPOINTS(@g1,0.0));
SELECT ST_ASTEXT(ST_LINEINTERPOLATEPOINT(@g1,NULL));
SELECT ST_ASTEXT(ST_LINEINTERPOLATEPOINTS(@g1,NULL));
SELECT ST_ASTEXT(ST_PointAtDistance(@g1,NULL));
END || 

DELIMITER ;||

CALL geom_lineinterpolate();


DROP PROCEDURE geom_lineinterpolate;

--echo 

CREATE TABLE tab(c1 INT,c2 LINESTRING,c3 POINT,c4 GEOMETRY);

CREATE VIEW view1 AS SELECT * FROM tab;

SET @ls = ST_GEOMFROMTEXT('LINESTRING(10 10,20 20,30 30,40 40,50 50,60 60,70 70,80 80,90 90)');

INSERT INTO tab(c1,c2) VALUES(1,@g1);

SET @pt = ST_GEOMFROMTEXT('POINT(10 10)',4326);


SELECT c1, ST_ASTEXT(ST_LINEINTERPOLATEPOINT(c2,0.0)) FROM view1 WHERE ST_INTERSECTS(ST_LINEINTERPOLATEPOINT(c2,0.0),@pt) = 0;
SELECT c1, ST_ASTEXT(ST_LINEINTERPOLATEPOINT(c2,0.0)) FROM view1 WHERE ST_INTERSECTS(ST_LINEINTERPOLATEPOINT(c2,0.0),@pt) = 1;

SELECT c1, ST_ASTEXT(ST_LINEINTERPOLATEPOINTS(c2,0.0)) FROM view1 WHERE ST_INTERSECTS(ST_LINEINTERPOLATEPOINTS(c2,0.0),@pt) = 0;
SELECT c1, ST_ASTEXT(ST_LINEINTERPOLATEPOINTS(c2,0.0)) FROM view1 WHERE ST_INTERSECTS(ST_LINEINTERPOLATEPOINTS(c2,0.0),@pt) = 1;
SELECT c1, ST_ASTEXT(ST_POINTATDISTANCE(c2,0.0)) FROM view1 WHERE ST_INTERSECTS(ST_POINTATDISTANCE(c2,0.0),@pt) = 1;

SELECT c1, ST_ASTEXT(ST_POINTATDISTANCE(c2,0.0)) FROM view1 WHERE ST_INTERSECTS(ST_POINTATDISTANCE(c2,0.0),@pt) = 0;
UPDATE tab SET c3 = ST_LINEINTERPOLATEPOINT(@ls,0.0) WHERE c1 = 1;
SELECT ST_ASTEXT(c3) FROM tab;
UPDATE tab SET c3 = ST_POINTATDISTANCE(@ls,0.1) WHERE c1 = 1;
SELECT ST_ASTEXT(c3) FROM tab;
UPDATE tab SET c4 = ST_LINEINTERPOLATEPOINTS(@ls,0.0) WHERE c1 = 1;
SELECT ST_ASTEXT(c4) FROM tab;

DROP VIEW view1;
DROP TABLE tab;

--echo 
--echo 
--error ER_UNEXPECTED_GEOMETRY_TYPE
DO ST_LINEINTERPOLATEPOINT(ST_GEOMFROMTEXT('POINT(0 0)', 0), 1);
--error ER_UNEXPECTED_GEOMETRY_TYPE
DO ST_LINEINTERPOLATEPOINT(ST_GEOMFROMTEXT('POLYGON((0 0, 0 1, 1 1, 0 0))', 0), 1);
--error ER_UNEXPECTED_GEOMETRY_TYPE
DO ST_LINEINTERPOLATEPOINT(ST_GEOMFROMTEXT('MULTIPOINT((0 0), (1 1))', 0), 1);
--error ER_UNEXPECTED_GEOMETRY_TYPE
DO ST_LINEINTERPOLATEPOINT(ST_GEOMFROMTEXT('MULTILINESTRING((0 0, 1 1))', 0), 1);
--error ER_UNEXPECTED_GEOMETRY_TYPE
DO ST_LINEINTERPOLATEPOINT(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0, 0 1, 1 1, 0 0)))', 0), 1);
--error ER_UNEXPECTED_GEOMETRY_TYPE
DO ST_LINEINTERPOLATEPOINT(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))', 0), 1);

--echo 
--error ER_UNEXPECTED_GEOMETRY_TYPE
DO ST_LINEINTERPOLATEPOINT(ST_GEOMFROMTEXT('POINT(0 0)', 4326), 1);
--error ER_UNEXPECTED_GEOMETRY_TYPE
DO ST_LINEINTERPOLATEPOINT(ST_GEOMFROMTEXT('POLYGON((0 0, 0 1, 1 1, 0 0))', 4326), 1);
--error ER_UNEXPECTED_GEOMETRY_TYPE
DO ST_LINEINTERPOLATEPOINT(ST_GEOMFROMTEXT('MULTIPOINT((0 0), (1 1))', 4326), 1);
--error ER_UNEXPECTED_GEOMETRY_TYPE
DO ST_LINEINTERPOLATEPOINT(ST_GEOMFROMTEXT('MULTILINESTRING((0 0, 1 1))', 4326), 1);
--error ER_UNEXPECTED_GEOMETRY_TYPE
DO ST_LINEINTERPOLATEPOINT(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0, 0 1, 1 1, 0 0)))', 4326), 1);
--error ER_UNEXPECTED_GEOMETRY_TYPE
DO ST_LINEINTERPOLATEPOINT(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))', 4326), 1);

--echo 
--error ER_UNEXPECTED_GEOMETRY_TYPE
DO ST_LINEINTERPOLATEPOINTS(ST_GEOMFROMTEXT('POINT(0 0)', 0), 1);
--error ER_UNEXPECTED_GEOMETRY_TYPE
DO ST_LINEINTERPOLATEPOINTS(ST_GEOMFROMTEXT('POLYGON((0 0, 0 1, 1 1, 0 0))', 0), 1);
--error ER_UNEXPECTED_GEOMETRY_TYPE
DO ST_LINEINTERPOLATEPOINTS(ST_GEOMFROMTEXT('MULTIPOINT((0 0), (1 1))', 0), 1);
--error ER_UNEXPECTED_GEOMETRY_TYPE
DO ST_LINEINTERPOLATEPOINTS(ST_GEOMFROMTEXT('MULTILINESTRING((0 0, 1 1))', 0), 1);
--error ER_UNEXPECTED_GEOMETRY_TYPE
DO ST_LINEINTERPOLATEPOINT(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0, 0 1, 1 1, 0 0)))', 0), 1);
--error ER_UNEXPECTED_GEOMETRY_TYPE
DO ST_LINEINTERPOLATEPOINTS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))', 0), 1);

--echo 
--error ER_UNEXPECTED_GEOMETRY_TYPE
DO ST_LINEINTERPOLATEPOINTS(ST_GEOMFROMTEXT('POINT(0 0)', 4326), 1);
--error ER_UNEXPECTED_GEOMETRY_TYPE
DO ST_LINEINTERPOLATEPOINTS(ST_GEOMFROMTEXT('POLYGON((0 0, 0 1, 1 1, 0 0))', 4326), 1);
--error ER_UNEXPECTED_GEOMETRY_TYPE
DO ST_LINEINTERPOLATEPOINTS(ST_GEOMFROMTEXT('MULTIPOINT((0 0), (1 1))', 4326), 1);
--error ER_UNEXPECTED_GEOMETRY_TYPE
DO ST_LINEINTERPOLATEPOINTS(ST_GEOMFROMTEXT('MULTILINESTRING((0 0, 1 1))', 4326), 1);
--error ER_UNEXPECTED_GEOMETRY_TYPE
DO ST_LINEINTERPOLATEPOINTS(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0, 0 1, 1 1, 0 0)))', 4326), 1);
--error ER_UNEXPECTED_GEOMETRY_TYPE
DO ST_LINEINTERPOLATEPOINTS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))', 4326), 1);

--echo 
SET @g1 = ST_GeomFromText('LINESTRING(10 10,20 20,30 30,40 40,50 50,60 60,70 70,80 80,90 90)', 4326);
SELECT ST_LINEINTERPOLATEPOINTS(NULL, NULL);
SELECT ST_LINEINTERPOLATEPOINTS(@g1, NULL);

--echo 
SET @g1 = ST_GeomFromText('LINESTRING(10 10,20 20,30 30,40 40,50 50,60 60,70 70,80 80,90 90)', 4326);
SELECT ST_LINEINTERPOLATEPOINT(NULL, NULL);
SELECT ST_LINEINTERPOLATEPOINT(@g1, NULL);

--echo 
--error ER_GEOMETRY_PARAM_LATITUDE_OUT_OF_RANGE
SELECT ST_LINEINTERPOLATEPOINT(0xE6100000010200000002000000000000000000000000000000000000000000000000000000F2D24D62108056C0, 1);
--error ER_GEOMETRY_PARAM_LATITUDE_OUT_OF_RANGE
SELECT ST_LINEINTERPOLATEPOINT(0xE6100000010200000002000000000000000000000000000000000000000000000000000000F2D24D6210805640, 1);
--echo 
--error ER_GEOMETRY_PARAM_LONGITUDE_OUT_OF_RANGE
SELECT ST_LINEINTERPOLATEPOINT(0xE610000001020000000200000079E92631088066C0000000000000000000000000000000000000000000000000, 1);
--error ER_GEOMETRY_PARAM_LONGITUDE_OUT_OF_RANGE
SELECT ST_LINEINTERPOLATEPOINT(0xE61000000102000000020000000000000000000000000000000000000079E92631088066400000000000000000, 1);

--echo 
--error ER_GEOMETRY_PARAM_LATITUDE_OUT_OF_RANGE
SELECT ST_LINEINTERPOLATEPOINTS(0xE6100000010200000002000000000000000000000000000000000000000000000000000000F2D24D62108056C0, 1);
--error ER_GEOMETRY_PARAM_LATITUDE_OUT_OF_RANGE
SELECT ST_LINEINTERPOLATEPOINTS(0xE6100000010200000002000000000000000000000000000000000000000000000000000000F2D24D6210805640, 1);
--echo 
--error ER_GEOMETRY_PARAM_LONGITUDE_OUT_OF_RANGE
SELECT ST_LINEINTERPOLATEPOINTS(0xE610000001020000000200000079E92631088066C0000000000000000000000000000000000000000000000000, 1);
--error ER_GEOMETRY_PARAM_LONGITUDE_OUT_OF_RANGE
SELECT ST_LINEINTERPOLATEPOINTS(0xE61000000102000000020000000000000000000000000000000000000079E92631088066400000000000000000, 1);
--#
-- source: suite/gis/t/st_longitude.test:4
SELECT ST_LONGITUDE(NULL);
--#
-- source: suite/gis/t/st_longitude.test:5
SELECT ST_LONGITUDE(NULL, NULL);
--#
-- source: suite/gis/t/st_longitude.test:6
SELECT ST_LONGITUDE(NULL, 1);
--#
-- source: suite/gis/t/st_longitude.test:7
SELECT ST_LONGITUDE(ST_GEOMFROMTEXT('POINT(0 0)', 4326), NULL);
--#
-- source: suite/gis/t/st_longitude.test:11
DO ST_LONGITUDE(x'000000000123456789abcdef');
--#
-- source: suite/gis/t/st_longitude.test:13
DO ST_LONGITUDE(x'000000000123456789abcdef', 1);
--#
-- source: suite/gis/t/st_longitude.test:17
DO ST_LONGITUDE(ST_GEOMFROMTEXT('POINT(0 0)', 4326), -180.000000001);
--#
-- source: suite/gis/t/st_longitude.test:19
DO ST_LONGITUDE(ST_GEOMFROMTEXT('POINT(0 0)', 4326), 180.000000001);
--#
-- source: suite/gis/t/st_longitude.test:24
DO ST_LONGITUDE(ST_GEOMFROMTEXT('LINESTRING(0 0, 1 1)', 0));
--#
-- source: suite/gis/t/st_longitude.test:26
DO ST_LONGITUDE(ST_GEOMFROMTEXT('POLYGON((0 0, 0 1, 1 1, 0 0))', 0));
--#
-- source: suite/gis/t/st_longitude.test:28
DO ST_LONGITUDE(ST_GEOMFROMTEXT('MULTIPOINT((0 0))', 0));
--#
-- source: suite/gis/t/st_longitude.test:30
DO ST_LONGITUDE(ST_GEOMFROMTEXT('MULTIPOINT((0 0), (1 1))', 0));
--#
-- source: suite/gis/t/st_longitude.test:32
DO ST_LONGITUDE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0, 1 1))', 0));
--#
-- source: suite/gis/t/st_longitude.test:34
DO ST_LONGITUDE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0, 0 1, 1 1, 0 0)))', 0));
--#
-- source: suite/gis/t/st_longitude.test:36
DO ST_LONGITUDE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))', 0));
--#
-- source: suite/gis/t/st_longitude.test:39
DO ST_LONGITUDE(ST_GEOMFROMTEXT('LINESTRING(0 0, 1 1)', 3857));
--#
-- source: suite/gis/t/st_longitude.test:41
DO ST_LONGITUDE(ST_GEOMFROMTEXT('POLYGON((0 0, 0 1, 1 1, 0 0))', 3857));
--#
-- source: suite/gis/t/st_longitude.test:43
DO ST_LONGITUDE(ST_GEOMFROMTEXT('MULTIPOINT((0 0))', 3857));
--#
-- source: suite/gis/t/st_longitude.test:45
DO ST_LONGITUDE(ST_GEOMFROMTEXT('MULTIPOINT((0 0), (1 1))', 3857));
--#
-- source: suite/gis/t/st_longitude.test:47
DO ST_LONGITUDE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0, 1 1))', 3857));
--#
-- source: suite/gis/t/st_longitude.test:49
DO ST_LONGITUDE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0, 0 1, 1 1, 0 0)))', 3857));
--#
-- source: suite/gis/t/st_longitude.test:51
DO ST_LONGITUDE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))', 3857));
--#
-- source: suite/gis/t/st_longitude.test:54
DO ST_LONGITUDE(ST_GEOMFROMTEXT('LINESTRING(0 0, 1 1)', 4326));
--#
-- source: suite/gis/t/st_longitude.test:56
DO ST_LONGITUDE(ST_GEOMFROMTEXT('POLYGON((0 0, 0 1, 1 1, 0 0))', 4326));
--#
-- source: suite/gis/t/st_longitude.test:58
DO ST_LONGITUDE(ST_GEOMFROMTEXT('MULTIPOINT((0 0))', 4326));
--#
-- source: suite/gis/t/st_longitude.test:60
DO ST_LONGITUDE(ST_GEOMFROMTEXT('MULTIPOINT((0 0), (1 1))', 4326));
--#
-- source: suite/gis/t/st_longitude.test:62
DO ST_LONGITUDE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0, 1 1))', 4326));
--#
-- source: suite/gis/t/st_longitude.test:64
DO ST_LONGITUDE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0, 0 1, 1 1, 0 0)))', 4326));
--#
-- source: suite/gis/t/st_longitude.test:66
DO ST_LONGITUDE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))', 4326));
--#
-- source: suite/gis/t/st_longitude.test:70
DO ST_LONGITUDE(ST_GEOMFROMTEXT('POINT(0 0)', 0));
--#
-- source: suite/gis/t/st_longitude.test:72
DO ST_LONGITUDE(ST_GEOMFROMTEXT('POINT(0 0)', 3857));
--#
-- source: suite/gis/t/st_longitude.test:73
DO ST_LONGITUDE(ST_GEOMFROMTEXT('POINT(0 0)', 4326));
--#
-- source: suite/gis/t/st_longitude.test:75
DO ST_LONGITUDE(ST_GEOMFROMTEXT('POINT(0 0)', 0), 1);
--#
-- source: suite/gis/t/st_longitude.test:77
DO ST_LONGITUDE(ST_GEOMFROMTEXT('POINT(0 0)', 3857), 1);
--#
-- source: suite/gis/t/st_longitude.test:78
DO ST_LONGITUDE(ST_GEOMFROMTEXT('POINT(0 0)', 4326), 1);
--#
-- source: suite/gis/t/st_longitude.test:81
SELECT ST_LONGITUDE(ST_GEOMFROMTEXT('POINT(0 1)', 4326));
--#
-- source: suite/gis/t/st_longitude.test:82
SELECT HEX(ST_LONGITUDE(ST_GEOMFROMTEXT('POINT(0 1)', 4326), 1));
--#
-- source: suite/gis/t/st_longitude.test:85
SELECT ST_LONGITUDE(ST_GEOMFROMTEXT('POINT(1 0)', 7035));
--#
-- source: suite/gis/t/st_longitude.test:86
SELECT HEX(ST_LONGITUDE(ST_GEOMFROMTEXT('POINT(0 0)', 7035), 1));
--#
-- source: suite/gis/t/st_longitude.test:90
SELECT ST_LONGITUDE(ST_GEOMFROMTEXT('POINT(0 1)', 4801));
--#
-- source: suite/gis/t/st_longitude.test:91
SELECT HEX(ST_LONGITUDE(ST_GEOMFROMTEXT('POINT(0 1)', 4801), 1));
--#
-- source: suite/gis/t/st_symdifference.test:30
SELECT ST_AREA(ST_GeometryN((ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_collection_elems))),1));
--#
-- source: suite/gis/t/st_symdifference.test:31
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('POLYGON((1 1,2 1,2 2,1 2,1 1))')));
--#
-- source: suite/gis/t/st_symdifference.test:32
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POLYGON((1 1,2 1,2 2,1 2,1 1))')));
--#
-- source: suite/gis/t/st_symdifference.test:33
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(g,ST_GEOMFROMTEXT(@star_of_elems))) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/st_symdifference.test:34
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(g,ST_GEOMFROMTEXT('POINT(0 0)'))) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/st_symdifference.test:35
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(g,g2)) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/st_symdifference.test:41
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(NULL,ST_GEOMFROMTEXT(@star_of_elems)));
--#
-- source: suite/gis/t/st_symdifference.test:42
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(NULL,ST_GEOMFROMTEXT('POINT(0 0)')));
--#
-- source: suite/gis/t/st_symdifference.test:43
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('POINT(0 0)'),NULL));
--#
-- source: suite/gis/t/st_symdifference.test:44
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(g,NULL)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/st_symdifference.test:46
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(fid,NULL)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/st_symdifference.test:73
DO ST_ASTEXT(ST_SYMDIFFERENCE(x'40420f00010100000000000000000000000000000000000000',x'40420f00010100000000000000000000000000000000000000'));
--#
-- source: suite/gis/t/st_symdifference.test:77
DO ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POINT(0 1)',4326)));
--#
-- source: suite/gis/t/st_symdifference.test:79
DO ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('POINT(0 0)',4145),ST_GEOMFROMTEXT('POINT(0 1)',4326)));
--#
-- source: suite/gis/t/st_symdifference.test:83
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(fid,ST_GEOMFROMTEXT('POINT(0 0)'))) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/st_symdifference.test:85
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('POINT(0 0)'),fid)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/st_symdifference.test:116
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('POLYGON((1 1,2 1,2 2,1 2,1 1))'),ST_GEOMFROMTEXT('POLYGON((0 1,1.5 1,1 2,0 2,0 1))')));
--#
-- source: suite/gis/t/st_symdifference.test:118
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('POLYGON((1 1,1 2,2 2,2 1,1 1))', 4326),ST_GEOMFROMTEXT('POLYGON((0 1,0 2,1 2,1 1,0 1))', 4326)));
--#
-- source: suite/gis/t/st_transform.test:8
SELECT ST_TRANSFORM(NULL, NULL);
--#
-- source: suite/gis/t/st_transform.test:9
SELECT ST_TRANSFORM(NULL, 4326);
--#
-- source: suite/gis/t/st_transform.test:10
SELECT ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(0 0)', 4326), NULL);
--#
-- source: suite/gis/t/st_transform.test:18
DO ST_TRANSFORM(x'00000000DEADBEEF', 4326);
--#
-- source: suite/gis/t/st_transform.test:23
DO ST_TRANSFORM(
  x'94007735010100000000000000000000000000000000000000',
  4326
);
--#
-- source: suite/gis/t/st_transform.test:28
DO ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(0 0)', 4326), 1000000000);
--#
-- source: suite/gis/t/st_transform.test:35
SELECT
  ST_EQUALS(
    ST_GEOMFROMTEXT('POINT(0 0)'),
    ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(0 0)'), 0)
  ) AS is_noop;
--#
-- source: suite/gis/t/st_transform.test:44
DO ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(0 0)'), 4326);
--#
-- source: suite/gis/t/st_transform.test:46
DO ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(0 0)', 4326), 0);
--#
-- source: suite/gis/t/st_transform.test:49
DO ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(0 0)'), 4047);
--#
-- source: suite/gis/t/st_transform.test:51
DO ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(0 0)', 4047), 0);
--#
-- source: suite/gis/t/st_transform.test:55
DO ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(0 0)'), 3857);
--#
-- source: suite/gis/t/st_transform.test:57
DO ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(0 0)', 3857), 0);
--#
-- source: suite/gis/t/st_transform.test:64
DO ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(0 0)', 4326), 3819);
--#
-- source: suite/gis/t/st_transform.test:65
DO ST_TRANSFORM(ST_GEOMFROMTEXT('LINESTRING(0 0, 1 1)', 4326), 3819);
--#
-- source: suite/gis/t/st_transform.test:66
DO ST_TRANSFORM(ST_GEOMFROMTEXT('POLYGON((0 0, 0 1, 1 1, 0 0))', 4326), 3819);
--#
-- source: suite/gis/t/st_transform.test:67
DO ST_TRANSFORM(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))', 4326), 3819);
--#
-- source: suite/gis/t/st_transform.test:68
DO ST_TRANSFORM(ST_GEOMFROMTEXT('MULTIPOINT((0 0))', 4326), 3819);
--#
-- source: suite/gis/t/st_transform.test:69
DO ST_TRANSFORM(ST_GEOMFROMTEXT('MULTILINESTRING((0 0, 1 1))', 4326), 3819);
--#
-- source: suite/gis/t/st_transform.test:70
DO ST_TRANSFORM(
  ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0, 0 1, 1 1, 0 0)))', 4326),
  3819
);
--#
-- source: suite/gis/t/st_transform.test:82
DO ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(0 0)', 1000004326), 4326);
--#
-- source: suite/gis/t/st_transform.test:84
DO ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(0 0)', 4326), 1000004326);
--#
-- source: suite/gis/t/st_transform.test:253
SELECT
  ST_ASTEXT(
    ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(0 0)', 1000004326), 4326)
  ) AS lon_should_be_plus_one;
--#
-- source: suite/gis/t/st_transform.test:257
SELECT
  ST_ASTEXT(
    ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(0 0)', 4326), 1000004326)
  ) AS lon_should_be_minus_one;
--#
-- source: suite/gis/t/st_transform.test:268
SELECT
  ST_ASTEXT(
    ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(0 0)', 1000004326), 4326)
  ) AS lon_should_be_minus_one;
--#
-- source: suite/gis/t/st_transform.test:272
SELECT
  ST_ASTEXT(
    ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(0 0)', 4326), 1000004326)
  ) AS lon_should_be_plus_one;
--#
-- source: suite/gis/t/st_transform.test:282
SELECT
  ST_ASTEXT(
    ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(0 0)', 1000004326), 4326)
  ) AS lon_should_be_180;
--#
-- source: suite/gis/t/st_transform.test:288
SELECT
  ST_ASTEXT(
    ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(0 0)', 4326), 1000004326)
  ) AS lon_should_be_minus_180;
--#
-- source: suite/gis/t/st_transform.test:300
SELECT
  ST_ASTEXT(
    ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(0 0)', 1000004326), 4326)
  ) AS lon_should_be_minus_180;
--#
-- source: suite/gis/t/st_transform.test:304
SELECT
  ST_ASTEXT(
    ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(0 0)', 4326), 1000004326)
  ) AS lon_should_be_180;
--#
-- source: suite/gis/t/st_transform.test:314
SELECT
  ST_ASTEXT(
    ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(0 0)', 1000004326), 4326)
  ) AS should_be_0_0;
--#
-- source: suite/gis/t/st_transform.test:318
SELECT
  ST_ASTEXT(
    ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(0 0)', 4326), 1000004326)
  ) AS should_be_0_0;
--#
-- source: suite/gis/t/st_transform.test:322
SELECT
  ST_ASTEXT(
    ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(100 100)', 1000004326), 4326)
  ) AS should_be_90_90;
--#
-- source: suite/gis/t/st_transform.test:326
SELECT
  ST_ASTEXT(
    ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(90 90)', 4326), 1000004326)
  ) AS should_be_100_100;
--#
-- source: suite/gis/t/st_transform.test:330
SELECT
  ST_ASTEXT(
    ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(-100 -100)', 1000004326), 4326)
  ) AS should_be_minus_90_minus_90;
--#
-- source: suite/gis/t/st_transform.test:334
SELECT
  ST_ASTEXT(
    ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(-90 -90)', 4326), 1000004326)
  ) AS should_be_minus_100_minus_100;
--#
-- source: suite/gis/t/st_transform.test:346
SELECT
  ST_ASTEXT(
    ST_TRANSFORM(
      ST_GEOMFROMTEXT('POINT(63.4269121428687 10.3969184885902)', 4326),
      4230
    )
  ) AS ED50;
--#
-- source: suite/gis/t/st_transform.test:354
SELECT
  ST_ASTEXT(
    ST_TRANSFORM(
      ST_GEOMFROMTEXT('POINT(63.42724046084803 10.398501870897267)', 4230),
      4326
    )
  ) AS WGS84;
--#
-- source: suite/gis/t/st_transform.test:364
SELECT
  ST_ASTEXT(
    ST_TRANSFORM(
      ST_GEOMFROMTEXT('POINT(52.381389 13.064444)', 4326),
      4230
    )
  ) AS ED50;
--#
-- source: suite/gis/t/st_transform.test:372
SELECT
  ST_ASTEXT(
    ST_TRANSFORM(
      ST_GEOMFROMTEXT('POINT(52.38208611407426 13.065520672345304)', 4230),
      4326
    )
  ) AS WGS84;
--#
-- source: suite/gis/t/st_transform.test:391
DO ST_ASTEXT(ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(24.381786962 -100.33333332)', 4326), 3857));
--#
-- source: suite/gis/t/st_transform.test:392
DO ST_ASTEXT(ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(-11169055.574774178 2800000.005281789)', 3857), 4326));
--#
-- source: suite/gis/t/st_transform.test:395
DO ST_ASTEXT(ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(0.0008983333 0.001796667)', 4326, 'axis-order=long-lat'), 33001));
--#
-- source: suite/gis/t/st_transform.test:396
DO ST_ASTEXT(ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(-913.0663257585971 189.97410223677596)', 33001, 'axis-order=long-lat'), 4326), 'axis-order=long-lat');
--#
-- source: suite/gis/t/st_transform.test:402
DO ST_ASTEXT(ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(52 10)', 4326), 33001));
--#
-- source: suite/gis/t/st_transform.test:406
DO ST_ASTEXT(ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(52 10)', 4326), 4087));
--#
-- source: suite/gis/t/st_transform.test:415
DO ST_ASTEXT(ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(50.20901 16.84977)', 4326), 5514));
--#
-- source: suite/gis/t/st_transform.test:418
DO ST_ASTEXT(ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(43.750000014 -83.166666653)', 4326), 6201));
--#
-- source: suite/gis/t/st_transform.test:421
DO ST_ASTEXT(ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(4.7999999945 -74.250000023)', 4326), 6247));
--#
-- source: suite/gis/t/st_transform.test:424
DO ST_ASTEXT(ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(17.932166647 -76.943683174)', 4326), 24200));
--#
-- source: suite/gis/t/st_transform.test:427
DO ST_ASTEXT(ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(28.500000182 -95.99999989)', 4326), 32040));
--#
-- source: suite/gis/t/st_transform.test:430
DO ST_ASTEXT(ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(50.679572292 5.80737015)', 4326), 31300));
--#
-- source: suite/gis/t/st_transform.test:433
DO ST_ASTEXT(ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(-3.0000001398 119.99999986)', 4326), 3002));
--#
-- source: suite/gis/t/st_transform.test:436
DO ST_ASTEXT(ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(52.999999796 52.999999796)', 4326), 3388));
--#
-- source: suite/gis/t/st_transform.test:439
DO ST_ASTEXT(ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(10.000000275 -62.000000216)', 4326), 30200));
--#
-- source: suite/gis/t/st_transform.test:445
DO ST_ASTEXT(ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(50.499999871 0.50000021429)', 4326), 27700));
--#
-- source: suite/gis/t/st_transform.test:448
DO ST_AsText(ST_Transform(ST_GeomFromText('POINT(-25.732028354 28.282632944)', 4326), 2053));
--#
-- source: suite/gis/t/st_transform.test:451
DO ST_AsText(ST_Transform(ST_GeomFromText('POINT(53.000000025 5.9999999931)', 4326), 28992));
--#
-- source: suite/gis/t/st_transform.test:454
DO ST_AsText(ST_Transform(ST_GeomFromText('POINT(73.000000003 44.000000007)', 4326), 5041));
--#
-- source: suite/gis/t/st_transform.test:458
DO ST_AsText(ST_Transform(ST_GeomFromText('POINT(-36.848461 174.763336)', 4326), 27200));
--#
-- source: suite/gis/t/st_transform.test:461
DO ST_AsText(ST_Transform(ST_GeomFromText('POINT(12 117)', 4326), 3079));
--#
-- source: suite/gis/t/st_transform.test:464
DO ST_AsText(ST_Transform(ST_GeomFromText('POINT(-16.189799986 44.45757)', 4326), 8441));
--#
-- source: suite/gis/t/st_transform.test:470
DO ST_AsText(ST_Transform(ST_GeomFromText('POINT(5.3872536023 115.80550545)', 4326), 29873));
--#
-- source: suite/gis/t/st_transform.test:473
DO ST_AsText(ST_Transform(ST_GeomFromText('POINT(37.521562493 34.136469742)', 4326), 22700));
--#
-- source: suite/gis/t/st_transform.test:477
DO ST_AsText(ST_Transform(ST_GeomFromText('POINT(-6 -45)', 4674), 5880));
--#
-- source: suite/gis/t/st_transform.test:480
DO ST_ASTEXT(ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(50.20901 16.84977)', 4326), 5513));
--#
-- source: suite/gis/t/st_transform.test:483
DO ST_ASTEXT(ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(50 5)', 4326), 3035));
--#
-- source: suite/gis/t/st_transform.test:486
DO ST_ASTEXT(ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(42.749999987 -78.75)', 4326), 3174));
--#
-- source: suite/gis/t/st_transform.test:489
DO ST_ASTEXT(ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(56 12)', 4326), 32600));
--#
-- source: suite/gis/t/st_transform.test:490
DO ST_ASTEXT(ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(-44 174)', 4326), 32700));
--#
-- source: suite/gis/t/st_transform.test:493
DO ST_ASTEXT(ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(38.736946 -9.142685)', 4326), 5017));
--#
-- source: suite/gis/t/st_transform.test:496
DO ST_ASTEXT(ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(-75 120)', 4326), 3032));
--#
-- source: suite/gis/t/st_transform.test:499
DO ST_ASTEXT(ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(-66.605227791 140.07140001)', 4326), 2985));
--#
-- source: suite/gis/t/st_transform.test:502
DO ST_ASTEXT(ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(13.33903845 144.63533131)', 4326), 3993));
--#
-- source: suite/gis/t/st_transform.test:505
DO ST_ASTEXT(ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(9.5965258594 138.19303001)', 4326), 3295));
--#
-- source: suite/gis/t/st_transform.test:507
DO ST_ASTEXT(ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(9.5965258594 138.19303)', 33001), 3295));
--#
-- source: suite/gis/t/st_transform.test:510
DO ST_ASTEXT(ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(-16.841456514 179.99433651)', 4326), 3139));
--#
-- source: suite/gis/t/st_transform.test:525
DO ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(0 0)', 4326), 5515);
--#
-- source: suite/gis/t/st_transform.test:527
DO ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(0 0)', 4326), 5516);
--#
-- source: suite/gis/t/st_transform.test:529
DO ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(0 0)', 4326), 22300);
--#
-- source: suite/gis/t/st_transform.test:532
DO ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(0 0)', 4326), 33001);
--#
-- source: suite/gis/t/st_transform.test:534
DO ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(0 0)', 4326), 2218);
--#
-- source: suite/gis/t/st_transform.test:536
DO ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(0 0)', 5515), 4326);
--#
-- source: suite/gis/t/st_transform.test:538
DO ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(0 0)', 5516), 4326);
--#
-- source: suite/gis/t/st_transform.test:540
DO ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(0 0)', 22300), 4326);
--#
-- source: suite/gis/t/st_transform.test:542
DO ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(0 0)', 33001), 4326);
--#
-- source: suite/gis/t/st_transform.test:545
DO ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(0 0)', 2218), 4326);
--#
-- source: suite/gis/t/st_union.test:26
SELECT count(g2 is NULL) FROM gis_geometrycollection_2;
--#
-- source: suite/gis/t/st_union.test:32
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_collection_elems)));
--#
-- source: suite/gis/t/st_union.test:33
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('POLYGON((1 1,2 1,2 2,1 2,1 1))')));
--#
-- source: suite/gis/t/st_union.test:34
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POLYGON((1 1,2 1,2 2,1 2,1 1))')));
--#
-- source: suite/gis/t/st_union.test:36
SELECT ST_ASTEXT(ST_UNION(g,ST_GEOMFROMTEXT('POINT(0 0)'))) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/st_union.test:43
SELECT ST_ASTEXT(ST_UNION(NULL,ST_GEOMFROMTEXT(@star_of_elems)));
--#
-- source: suite/gis/t/st_union.test:44
SELECT ST_ASTEXT(ST_UNION(NULL,ST_GEOMFROMTEXT('POINT(0 0)')));
--#
-- source: suite/gis/t/st_union.test:45
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('POINT(0 0)'),NULL));
--#
-- source: suite/gis/t/st_union.test:46
SELECT ST_ASTEXT(ST_UNION(g,NULL)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/st_union.test:48
SELECT ST_ASTEXT(ST_UNION(fid,NULL)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/st_union.test:75
DO ST_ASTEXT(ST_UNION(x'40420f00010100000000000000000000000000000000000000',x'40420f00010100000000000000000000000000000000000000'));
--#
-- source: suite/gis/t/st_union.test:79
DO ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POINT(0 1)',4326)));
--#
-- source: suite/gis/t/st_union.test:81
DO ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('POINT(0 0)',4145),ST_GEOMFROMTEXT('POINT(0 1)',4326)));
--#
-- source: suite/gis/t/st_union.test:85
SELECT ST_ASTEXT(ST_UNION(fid,ST_GEOMFROMTEXT('POINT(0 0)'))) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/st_union.test:87
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('POINT(0 0)'),fid)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/st_union.test:106
DO ST_UNION(@pt_lat_minus_91, @pt);
--#
-- source: suite/gis/t/st_union.test:108
DO ST_UNION(@pt_lat_plus_91, @pt);
--#
-- source: suite/gis/t/st_union.test:110
DO ST_UNION(@pt_long_minus_181, @pt);
--#
-- source: suite/gis/t/st_union.test:112
DO ST_UNION(@pt_long_plus_181, @pt);
--#
-- source: suite/gis/t/st_union.test:115
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('POLYGON((1 1,2 1,2 2,1 2,1 1))'),ST_GEOMFROMTEXT('POLYGON((0 1,1 1,1 2,0 2,0 1))')));
--#
-- source: suite/gis/t/st_union.test:117
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('POLYGON((1 1,1 2,2 2,2 1,1 1))', 4326),ST_GEOMFROMTEXT('POLYGON((0 1,0 2,1 2,1 1,0 1))', 4326)));
--#
-- source: suite/gis/t/st_x.test:5
SELECT ST_X(NULL, NULL);
--#
-- source: suite/gis/t/st_x.test:6
SELECT ST_X(NULL, 1);
--#
-- source: suite/gis/t/st_x.test:7
SELECT ST_X(ST_GEOMFROMTEXT('POINT(0 0)', 4326), NULL);
--#
-- source: suite/gis/t/st_x.test:11
DO ST_X(x'000000000123456789abcdef');
--#
-- source: suite/gis/t/st_x.test:15
DO ST_X(ST_GEOMFROMTEXT('POINT(0 0)', 4326), -90.000000001);
--#
-- source: suite/gis/t/st_x.test:17
DO ST_X(ST_GEOMFROMTEXT('POINT(0 0)', 4326), 90.000000001);
--#
-- source: suite/gis/t/st_x.test:19
DO ST_X(ST_GEOMFROMTEXT('POINT(0 0)', 7035), -180.000000001);
--#
-- source: suite/gis/t/st_x.test:21
DO ST_X(ST_GEOMFROMTEXT('POINT(0 0)', 7035), 180.000000001);
--#
-- source: suite/gis/t/st_x.test:26
DO ST_X(ST_GEOMFROMTEXT('LINESTRING(0 0, 1 1)', 0));
--#
-- source: suite/gis/t/st_x.test:28
DO ST_X(ST_GEOMFROMTEXT('POLYGON((0 0, 0 1, 1 1, 0 0))', 0));
--#
-- source: suite/gis/t/st_x.test:30
DO ST_X(ST_GEOMFROMTEXT('MULTIPOINT((0 0))', 0));
--#
-- source: suite/gis/t/st_x.test:32
DO ST_X(ST_GEOMFROMTEXT('MULTIPOINT((0 0), (1 1))', 0));
--#
-- source: suite/gis/t/st_x.test:34
DO ST_X(ST_GEOMFROMTEXT('MULTILINESTRING((0 0, 1 1))', 0));
--#
-- source: suite/gis/t/st_x.test:36
DO ST_X(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0, 0 1, 1 1, 0 0)))', 0));
--#
-- source: suite/gis/t/st_x.test:38
DO ST_X(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))', 0));
--#
-- source: suite/gis/t/st_x.test:41
DO ST_X(ST_GEOMFROMTEXT('LINESTRING(0 0, 1 1)', 3857));
--#
-- source: suite/gis/t/st_x.test:43
DO ST_X(ST_GEOMFROMTEXT('POLYGON((0 0, 0 1, 1 1, 0 0))', 3857));
--#
-- source: suite/gis/t/st_x.test:45
DO ST_X(ST_GEOMFROMTEXT('MULTIPOINT((0 0))', 3857));
--#
-- source: suite/gis/t/st_x.test:47
DO ST_X(ST_GEOMFROMTEXT('MULTIPOINT((0 0), (1 1))', 3857));
--#
-- source: suite/gis/t/st_x.test:49
DO ST_X(ST_GEOMFROMTEXT('MULTILINESTRING((0 0, 1 1))', 3857));
--#
-- source: suite/gis/t/st_x.test:51
DO ST_X(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0, 0 1, 1 1, 0 0)))', 3857));
--#
-- source: suite/gis/t/st_x.test:53
DO ST_X(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))', 3857));
--#
-- source: suite/gis/t/st_x.test:56
DO ST_X(ST_GEOMFROMTEXT('LINESTRING(0 0, 1 1)', 4326));
--#
-- source: suite/gis/t/st_x.test:58
DO ST_X(ST_GEOMFROMTEXT('POLYGON((0 0, 0 1, 1 1, 0 0))', 4326));
--#
-- source: suite/gis/t/st_x.test:60
DO ST_X(ST_GEOMFROMTEXT('MULTIPOINT((0 0))', 4326));
--#
-- source: suite/gis/t/st_x.test:62
DO ST_X(ST_GEOMFROMTEXT('MULTIPOINT((0 0), (1 1))', 4326));
--#
-- source: suite/gis/t/st_x.test:64
DO ST_X(ST_GEOMFROMTEXT('MULTILINESTRING((0 0, 1 1))', 4326));
--#
-- source: suite/gis/t/st_x.test:66
DO ST_X(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0, 0 1, 1 1, 0 0)))', 4326));
--#
-- source: suite/gis/t/st_x.test:68
DO ST_X(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))', 4326));
--#
-- source: suite/gis/t/st_x.test:71
SELECT ST_X(ST_GEOMFROMTEXT('POINT(1 0)', 0));
--#
-- source: suite/gis/t/st_x.test:72
SELECT HEX(ST_X(ST_GEOMFROMTEXT('POINT(0 0)', 0), 1));
--#
-- source: suite/gis/t/st_x.test:75
SELECT ST_X(ST_GEOMFROMTEXT('POINT(1 0)', 3857));
--#
-- source: suite/gis/t/st_x.test:76
SELECT HEX(ST_X(ST_GEOMFROMTEXT('POINT(0 0)', 3857), 1));
--#
-- source: suite/gis/t/st_x.test:79
SELECT ST_X(ST_GEOMFROMTEXT('POINT(1 0)', 4326));
--#
-- source: suite/gis/t/st_x.test:80
SELECT HEX(ST_X(ST_GEOMFROMTEXT('POINT(0 0)', 4326), 1));
--#
-- source: suite/gis/t/st_x.test:83
SELECT ST_X(ST_GEOMFROMTEXT('POINT(1 0)', 7035));
--#
-- source: suite/gis/t/st_x.test:84
SELECT HEX(ST_X(ST_GEOMFROMTEXT('POINT(0 0)', 7035), 1));
--#
-- source: suite/gis/t/st_y.test:5
SELECT ST_Y(NULL, NULL);
--#
-- source: suite/gis/t/st_y.test:6
SELECT ST_Y(NULL, 1);
--#
-- source: suite/gis/t/st_y.test:7
SELECT ST_Y(ST_GEOMFROMTEXT('POINT(0 0)', 4326), NULL);
--#
-- source: suite/gis/t/st_y.test:11
DO ST_Y(x'000000000123456789abcdef');
--#
-- source: suite/gis/t/st_y.test:15
DO ST_Y(ST_GEOMFROMTEXT('POINT(0 0)', 4326), -180.000000001);
--#
-- source: suite/gis/t/st_y.test:17
DO ST_Y(ST_GEOMFROMTEXT('POINT(0 0)', 4326), 180.000000001);
--#
-- source: suite/gis/t/st_y.test:19
DO ST_Y(ST_GEOMFROMTEXT('POINT(0 0)', 7035), -90.000000001);
--#
-- source: suite/gis/t/st_y.test:21
DO ST_Y(ST_GEOMFROMTEXT('POINT(0 0)', 7035), 90.000000001);
--#
-- source: suite/gis/t/st_y.test:26
DO ST_Y(ST_GEOMFROMTEXT('LINESTRING(0 0, 1 1)', 0));
--#
-- source: suite/gis/t/st_y.test:28
DO ST_Y(ST_GEOMFROMTEXT('POLYGON((0 0, 0 1, 1 1, 0 0))', 0));
--#
-- source: suite/gis/t/st_y.test:30
DO ST_Y(ST_GEOMFROMTEXT('MULTIPOINT((0 0))', 0));
--#
-- source: suite/gis/t/st_y.test:32
DO ST_Y(ST_GEOMFROMTEXT('MULTIPOINT((0 0), (1 1))', 0));
--#
-- source: suite/gis/t/st_y.test:34
DO ST_Y(ST_GEOMFROMTEXT('MULTILINESTRING((0 0, 1 1))', 0));
--#
-- source: suite/gis/t/st_y.test:36
DO ST_Y(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0, 0 1, 1 1, 0 0)))', 0));
--#
-- source: suite/gis/t/st_y.test:38
DO ST_Y(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))', 0));
--#
-- source: suite/gis/t/st_y.test:41
DO ST_Y(ST_GEOMFROMTEXT('LINESTRING(0 0, 1 1)', 3857));
--#
-- source: suite/gis/t/st_y.test:43
DO ST_Y(ST_GEOMFROMTEXT('POLYGON((0 0, 0 1, 1 1, 0 0))', 3857));
--#
-- source: suite/gis/t/st_y.test:45
DO ST_Y(ST_GEOMFROMTEXT('MULTIPOINT((0 0))', 3857));
--#
-- source: suite/gis/t/st_y.test:47
DO ST_Y(ST_GEOMFROMTEXT('MULTIPOINT((0 0), (1 1))', 3857));
--#
-- source: suite/gis/t/st_y.test:49
DO ST_Y(ST_GEOMFROMTEXT('MULTILINESTRING((0 0, 1 1))', 3857));
--#
-- source: suite/gis/t/st_y.test:51
DO ST_Y(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0, 0 1, 1 1, 0 0)))', 3857));
--#
-- source: suite/gis/t/st_y.test:53
DO ST_Y(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))', 3857));
--#
-- source: suite/gis/t/st_y.test:56
DO ST_Y(ST_GEOMFROMTEXT('LINESTRING(0 0, 1 1)', 4326));
--#
-- source: suite/gis/t/st_y.test:58
DO ST_Y(ST_GEOMFROMTEXT('POLYGON((0 0, 0 1, 1 1, 0 0))', 4326));
--#
-- source: suite/gis/t/st_y.test:60
DO ST_Y(ST_GEOMFROMTEXT('MULTIPOINT((0 0))', 4326));
--#
-- source: suite/gis/t/st_y.test:62
DO ST_Y(ST_GEOMFROMTEXT('MULTIPOINT((0 0), (1 1))', 4326));
--#
-- source: suite/gis/t/st_y.test:64
DO ST_Y(ST_GEOMFROMTEXT('MULTILINESTRING((0 0, 1 1))', 4326));
--#
-- source: suite/gis/t/st_y.test:66
DO ST_Y(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0, 0 1, 1 1, 0 0)))', 4326));
--#
-- source: suite/gis/t/st_y.test:68
DO ST_Y(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))', 4326));
--#
-- source: suite/gis/t/st_y.test:71
SELECT ST_Y(ST_GEOMFROMTEXT('POINT(0 1)', 0));
--#
-- source: suite/gis/t/st_y.test:72
SELECT HEX(ST_Y(ST_GEOMFROMTEXT('POINT(0 0)', 0), 1));
--#
-- source: suite/gis/t/st_y.test:75
SELECT ST_Y(ST_GEOMFROMTEXT('POINT(0 1)', 3857));
--#
-- source: suite/gis/t/st_y.test:76
SELECT HEX(ST_Y(ST_GEOMFROMTEXT('POINT(0 0)', 3857), 1));
--#
-- source: suite/gis/t/st_y.test:79
SELECT ST_Y(ST_GEOMFROMTEXT('POINT(0 1)', 4326));
--#
-- source: suite/gis/t/st_y.test:80
SELECT HEX(ST_Y(ST_GEOMFROMTEXT('POINT(0 0)', 4326), 1));
--#
-- source: suite/gis/t/st_y.test:83
SELECT ST_Y(ST_GEOMFROMTEXT('POINT(0 1)', 7035));
--#
-- source: suite/gis/t/st_y.test:84
SELECT HEX(ST_Y(ST_GEOMFROMTEXT('POINT(0 0)', 7035), 1));
--#
-- source: suite/gis/t/wkb.test:14
SET @wkb_pt = ST_AsWKB(ST_GeomFromText('POINT(0 1)'));
--#
-- source: suite/gis/t/wkb.test:15
SET @wkb_ln = ST_AsWKB(ST_GeomFromText('LINESTRING(0 1,2 3,4 5,6 7,8 9, 10 11)'));
--#
-- source: suite/gis/t/wkb.test:16
SET @wkb_py = ST_AsWKB(ST_GeomFromText('POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4))'));
--#
-- source: suite/gis/t/wkb.test:17
SET @wkb_mpt = ST_AsWKB(ST_GeomFromText('MULTIPOINT(0 1,2 3,4 5,6 7)'));
--#
-- source: suite/gis/t/wkb.test:18
SET @wkb_mln = ST_AsWKB(ST_GeomFromText('MULTILINESTRING((0 1,2 3,4 5),(6 7,8 9,10 11))'));
--#
-- source: suite/gis/t/wkb.test:19
SET @wkb_mpy = ST_AsWKB(ST_GeomFromText('MULTIPOLYGON(((0 1,0 10,10 11,10 0,0 1),(4 5,4 6,6 7,6 4,4 5)),'
                                                     '((10 11,10 12,12 13,12 10,10 11)))'));
--#
-- source: suite/gis/t/wkb.test:21
SET @wkb_gc = ST_AsWKB(ST_GeomFromText('GEOMETRYCOLLECTION('
                                       'POINT(0 1),'
                                       'LINESTRING(0 1,10 11),'
                                       'POLYGON((0 0,0 10,10 10,10 0, 0 0)),'
                                       'MULTIPOINT(0 1,2 3,4 5,6 7,8 9,10 11),'
                                       'MULTILINESTRING((0 1,10 11),(0 10,10 0)),'
                                       'MULTIPOLYGON(((0 1,0 5,5 6,5 0,0 1)),((5 4,5 10,10 11,10 5,5 4))))'));
--#
-- source: suite/gis/t/wkb.test:34
SELECT ST_AsText(ST_GeomFromWKB(@wkb_pt));
--#
-- source: suite/gis/t/wkb.test:35
SELECT ST_AsText(ST_GeomFromWKB(@wkb_ln));
--#
-- source: suite/gis/t/wkb.test:36
SELECT ST_AsText(ST_GeomFromWKB(@wkb_py));
--#
-- source: suite/gis/t/wkb.test:37
SELECT ST_AsText(ST_GeomFromWKB(@wkb_mpt));
--#
-- source: suite/gis/t/wkb.test:38
SELECT ST_AsText(ST_GeomFromWKB(@wkb_mln));
--#
-- source: suite/gis/t/wkb.test:39
SELECT ST_AsText(ST_GeomFromWKB(@wkb_mpy));
--#
-- source: suite/gis/t/wkb.test:40
SELECT ST_AsText(ST_GeomFromWKB(@wkb_gc));
--#
-- source: suite/gis/t/wkb.test:43
SELECT ST_AsText(ST_GeometryFromWKB(@wkb_pt));
--#
-- source: suite/gis/t/wkb.test:44
SELECT ST_AsText(ST_GeometryFromWKB(@wkb_ln));
--#
-- source: suite/gis/t/wkb.test:45
SELECT ST_AsText(ST_GeometryFromWKB(@wkb_py));
--#
-- source: suite/gis/t/wkb.test:46
SELECT ST_AsText(ST_GeometryFromWKB(@wkb_mpt));
--#
-- source: suite/gis/t/wkb.test:47
SELECT ST_AsText(ST_GeometryFromWKB(@wkb_mln));
--#
-- source: suite/gis/t/wkb.test:48
SELECT ST_AsText(ST_GeometryFromWKB(@wkb_mpy));
--#
-- source: suite/gis/t/wkb.test:49
SELECT ST_AsText(ST_GeometryFromWKB(@wkb_gc));
--#
-- source: suite/gis/t/wkb.test:56
SELECT ST_AsText(ST_PointFromWKB(@wkb_pt));
--#
-- source: suite/gis/t/wkb.test:63
SELECT ST_AsText(ST_LineFromWKB(@wkb_ln));
--#
-- source: suite/gis/t/wkb.test:66
SELECT ST_AsText(ST_LineStringFromWKB(@wkb_ln));
--#
-- source: suite/gis/t/wkb.test:73
SELECT ST_AsText(ST_PolyFromWKB(@wkb_py));
--#
-- source: suite/gis/t/wkb.test:76
SELECT ST_AsText(ST_PolygonFromWKB(@wkb_py));
--#
-- source: suite/gis/t/wkb.test:83
SELECT ST_AsText(ST_MPointFromWKB(@wkb_mpt));
--#
-- source: suite/gis/t/wkb.test:86
SELECT ST_AsText(ST_MultiPointFromWKB(@wkb_mpt));
--#
-- source: suite/gis/t/wkb.test:93
SELECT ST_AsText(ST_MLineFromWKB(@wkb_mln));
--#
-- source: suite/gis/t/wkb.test:96
SELECT ST_AsText(ST_MultiLineStringFromWKB(@wkb_mln));
--#
-- source: suite/gis/t/wkb.test:103
SELECT ST_AsText(ST_MPolyFromWKB(@wkb_mpy));
--#
-- source: suite/gis/t/wkb.test:106
SELECT ST_AsText(ST_MultiPolygonFromWKB(@wkb_mpy));
--#
-- source: suite/gis/t/wkb.test:113
SELECT ST_AsText(ST_GeomCollFromWKB(@wkb_gc));
--#
-- source: suite/gis/t/wkb.test:116
SELECT ST_AsText(ST_GeometryCollectionFromWKB(@wkb_gc));
--#
-- source: suite/gis/t/wkb.test:123
SELECT ST_GeomFromWKB();
--#
-- source: suite/gis/t/wkb.test:125
SELECT ST_GeomFromWKB(NULL);
--#
-- source: suite/gis/t/wkb.test:128
SELECT ST_GeomFromWKB(ST_GeomFromText('POINT()'));
--#
-- source: suite/gis/t/wkb.test:131
SELECT ST_GeomFromWKB(ST_GeomFromText('LINESTRING(0 0,! 10)'));
--#
-- source: suite/gis/t/wkb.test:134
SELECT ST_GeometryFromWKB();
--#
-- source: suite/gis/t/wkb.test:136
SELECT ST_GeometryFromWKB(NULL);
--#
-- source: suite/gis/t/wkb.test:139
SELECT ST_GeometryFromWKB(ST_GeomFromText('POINT(! 0)'));
--#
-- source: suite/gis/t/wkb.test:142
SELECT ST_GeometryFromWKB(ST_GeomFromText('POLYGON((0 0,0 10,10 10,10 0,0 0)'));
--#
-- source: suite/gis/t/wkb.test:145
SELECT ST_PointFromWKB();
--#
-- source: suite/gis/t/wkb.test:147
SELECT ST_PointFromWKB(NULL);
--#
-- source: suite/gis/t/wkb.test:150
SELECT ST_PointFromWKB(ST_GeomFromText('POINT()'));
--#
-- source: suite/gis/t/wkb.test:153
SELECT ST_LineFromWKB();
--#
-- source: suite/gis/t/wkb.test:155
SELECT ST_LineFromWKB(NULL);
--#
-- source: suite/gis/t/wkb.test:158
SELECT ST_LineFromWKB(ST_GeomFromText('LINESTRING(a a,b b)'));
--#
-- source: suite/gis/t/wkb.test:161
SELECT ST_LineStringFromWKB();
--#
-- source: suite/gis/t/wkb.test:163
SELECT ST_LineStringFromWKB(NULL);
--#
-- source: suite/gis/t/wkb.test:166
SELECT ST_LineStringFromWKB(ST_GeomFromText('LINESTRING(1 1,1 b)'));
--#
-- source: suite/gis/t/wkb.test:169
SELECT ST_PolyFromWKB();
--#
-- source: suite/gis/t/wkb.test:171
SELECT ST_PolyFromWKB(NULL);
--#
-- source: suite/gis/t/wkb.test:174
SELECT ST_PolyFromWKB(ST_GeomFromText('POLYGON(())'));
--#
-- source: suite/gis/t/wkb.test:177
SELECT ST_PolygonFromWKB();
--#
-- source: suite/gis/t/wkb.test:179
SELECT ST_PolygonFromWKB(NULL);
--#
-- source: suite/gis/t/wkb.test:182
SELECT ST_PolygonFromWKB(ST_GeomFromText('POLYGON((0 0,0 5,5 5,5 0,0 0),())'));
--#
-- source: suite/gis/t/wkb.test:185
SELECT ST_MPointFromWKB();
--#
-- source: suite/gis/t/wkb.test:187
SELECT ST_MPointFromWKB(NULL);
--#
-- source: suite/gis/t/wkb.test:190
SELECT ST_MPointFromWKB(ST_GeomFromText('MULTIPOINT(0 0,1)'));
--#
-- source: suite/gis/t/wkb.test:193
SELECT ST_MultiPointFromWKB();
--#
-- source: suite/gis/t/wkb.test:195
SELECT ST_MultiPointFromWKB(NULL);
--#
-- source: suite/gis/t/wkb.test:198
SELECT ST_MultiPointFromWKB(ST_GeomFromText('MULTIPOINT(0 0,1 1 1)'));
--#
-- source: suite/gis/t/wkb.test:201
SELECT ST_MLineFromWKB();
--#
-- source: suite/gis/t/wkb.test:203
SELECT ST_MLineFromWKB(NULL);
--#
-- source: suite/gis/t/wkb.test:206
SELECT ST_MLineFromWKB(ST_GeomFromText('MULTILINESTRING((0 0,1),())'));
--#
-- source: suite/gis/t/wkb.test:209
SELECT ST_MultiLineStringFromWKB();
--#
-- source: suite/gis/t/wkb.test:211
SELECT ST_MultiLineStringFromWKB(NULL);
--#
-- source: suite/gis/t/wkb.test:214
SELECT ST_MultiLineStringFromWKB(ST_GeomFromText('MULTILINESTRING((0 0,1),(1 1,2 2)'));
--#
-- source: suite/gis/t/wkb.test:217
SELECT ST_MPolyFromWKB();
--#
-- source: suite/gis/t/wkb.test:219
SELECT ST_MPolyFromWKB(NULL);
--#
-- source: suite/gis/t/wkb.test:222
SELECT ST_MPolyFromWKB(ST_GeomFromText('MULTIPOLYGON(((0 0,1)),(()))'));
--#
-- source: suite/gis/t/wkb.test:225
SELECT ST_MultiPolygonFromWKB();
--#
-- source: suite/gis/t/wkb.test:227
SELECT ST_MultiPolygonFromWKB(NULL);
--#
-- source: suite/gis/t/wkb.test:230
SELECT ST_MultiPolygonFromWKB(ST_GeomFromText('MULTIPOLYGON(((0 0,0 1,1 1,1 0,0 0)),(2 2,2 3,3 3,3 2,2 2))'));
--#
-- source: suite/gis/t/wkb.test:233
SELECT ST_GeomCollFromWKB();
--#
-- source: suite/gis/t/wkb.test:235
SELECT ST_GeomCollFromWKB(NULL);
--#
-- source: suite/gis/t/wkb.test:238
SELECT ST_GeomCollFromWKB(ST_GeomFromText('GEOMETRYCOLLECTION(POINT(a a))'));
--#
-- source: suite/gis/t/wkb.test:241
SELECT ST_GeometryCollectionFromWKB();
--#
-- source: suite/gis/t/wkb.test:243
SELECT ST_GeometryCollectionFromWKB(NULL);
--#
-- source: suite/gis/t/wkb.test:246
SELECT ST_GeometryCollectionFromWKB(ST_GeomFromText('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(0 0,1 1)'));
--#
-- source: suite/gis/t/wkb_geometry_representation.test:50
INSERT INTO gis_point VALUES
    (101, ST_SRID(ST_POINTFROMTEXT('POINT(5 10)',0), 30000000)),
    (102, ST_SRID(ST_POINTFROMTEXT('POINT(5 10)',0), 30100000)),
    (103, ST_SRID(ST_POINTFROMTEXT('POINT(5 10)',0), 30200000)),
    (104, ST_SRID(ST_POINTFROMTEXT('POINT(5 10)',0), 30300000)),
    (105, ST_SRID(ST_POINTFROMTEXT('POINT(5 10)',0), 0));
--#
-- source: suite/gis/t/wkb_geometry_representation.test:63
INSERT INTO gis_linestring VALUES
    (201, ST_SRID(ST_LINEFROMTEXT('LINESTRING(0 5,5 10,10 15)',0), 30000000)),
    (202, ST_SRID(ST_LINEFROMTEXT('LINESTRING(0 5,5 10,10 15)',0), 30100000)),
    (203, ST_SRID(ST_LINEFROMTEXT('LINESTRING(0 5,5 10,10 15)',0), 30200000)),
    (204, ST_SRID(ST_LINEFROMTEXT('LINESTRING(0 5,5 10,10 15)',0), 30300000)),
    (205, ST_SRID(ST_LINEFROMTEXT('LINESTRING(0 5,5 10,10 15)',0), 0));
--#
-- source: suite/gis/t/wkb_geometry_representation.test:76
INSERT INTO gis_polygon VALUES
    (301, ST_SRID(ST_POLYFROMTEXT('POLYGON((0 0,5 0,5 5,0 5,0 0))',0), 30000000)),
    (302, ST_SRID(ST_POLYFROMTEXT('POLYGON((0 0,5 0,5 5,0 5,0 0))',0), 30100000)),
    (303, ST_SRID(ST_POLYFROMTEXT('POLYGON((0 0,5 0,5 5,0 5,0 0))',0), 30200000)),
    (304, ST_SRID(ST_POLYFROMTEXT('POLYGON((0 0,5 0,5 5,0 5,0 0))',0), 30300000)),
    (305, ST_SRID(ST_POLYFROMTEXT('POLYGON((0 0,5 0,5 5,0 5,0 0))',0), 0));
--#
-- source: suite/gis/t/wkb_geometry_representation.test:89
INSERT INTO gis_multi_point VALUES
    (401, ST_SRID(ST_MPOINTFROMTEXT('MULTIPOINT((0 2), (5 7), (8 2), (4 9))',0), 30000000)),
    (402, ST_SRID(ST_MPOINTFROMTEXT('MULTIPOINT((0 2), (5 7), (8 2), (4 9))',0), 30100000)),
    (403, ST_SRID(ST_MPOINTFROMTEXT('MULTIPOINT((0 2), (5 7), (8 2), (4 9))',0), 30200000)),
    (404, ST_SRID(ST_MPOINTFROMTEXT('MULTIPOINT((0 2), (5 7), (8 2), (4 9))',0), 30300000)),
    (405, ST_SRID(ST_MPOINTFROMTEXT('MULTIPOINT((0 2), (5 7), (8 2), (4 9))',0), 0));
--#
-- source: suite/gis/t/wkb_geometry_representation.test:102
INSERT INTO gis_multi_linestring VALUES
    (501, ST_SRID(ST_MLINEFROMTEXT('MULTILINESTRING((0 2,2 4,4 6),(8 11,11 14,14 17))',0), 30000000)),
    (502, ST_SRID(ST_MLINEFROMTEXT('MULTILINESTRING((0 2,2 4,4 6),(8 11,11 14,14 17))',0), 30100000)),
    (503, ST_SRID(ST_MLINEFROMTEXT('MULTILINESTRING((0 2,2 4,4 6),(8 11,11 14,14 17))',0), 30200000)),
    (504, ST_SRID(ST_MLINEFROMTEXT('MULTILINESTRING((0 2,2 4,4 6),(8 11,11 14,14 17))',0), 30300000)),
    (505, ST_SRID(ST_MLINEFROMTEXT('MULTILINESTRING((0 2,2 4,4 6),(8 11,11 14,14 17))',0), 0));
--#
-- source: suite/gis/t/wkb_geometry_representation.test:115
INSERT INTO gis_multi_polygon VALUES
    (601, ST_SRID(ST_MPOLYFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4, 4 4)),((0 0,-2 -2,0 -2, 0 0)))',0), 30000000)),
    (602, ST_SRID(ST_MPOLYFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4, 4 4)),((0 0,-2 -2,0 -2, 0 0)))',0), 30100000)),
    (603, ST_SRID(ST_MPOLYFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4, 4 4)),((0 0,-2 -2,0 -2, 0 0)))',0), 30200000)),
    (604, ST_SRID(ST_MPOLYFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4, 4 4)),((0 0,-2 -2,0 -2, 0 0)))',0), 30300000)),
    (605, ST_SRID(ST_MPOLYFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4, 4 4)),((0 0,-2 -2,0 -2, 0 0)))',0), 0));
--#
-- source: suite/gis/t/wkb_geometry_representation.test:128
INSERT INTO gis_geometrycollection VALUES
    (701, ST_SRID(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(3 5), POLYGON((0 0,10 0,10 10,0 10,0 0)), MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4, 4 4)),((0 0,-2 -2,0 -2, 0 0))))',0), 30000000)),
    (702, ST_SRID(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(3 5), POLYGON((0 0,10 0,10 10,0 10,0 0)), MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4, 4 4)),((0 0,-2 -2,0 -2, 0 0))))',0), 30100000)),
    (703, ST_SRID(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(3 5), POLYGON((0 0,10 0,10 10,0 10,0 0)), MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4, 4 4)),((0 0,-2 -2,0 -2, 0 0))))',0), 30200000)),
    (704, ST_SRID(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(3 5), POLYGON((0 0,10 0,10 10,0 10,0 0)), MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4, 4 4)),((0 0,-2 -2,0 -2, 0 0))))',0), 30300000)),
    (705, ST_SRID(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(3 5), POLYGON((0 0,10 0,10 10,0 10,0 0)), MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4, 4 4)),((0 0,-2 -2,0 -2, 0 0))))',0), 0));
--#
-- source: suite/gis/t/wkb_geometry_representation.test:141
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g))) FROM gis_point
 ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:145
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g))) FROM gis_linestring
 ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:149
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g))) FROM gis_polygon
 ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:153
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g))) FROM gis_multi_point
 ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:157
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g))) FROM gis_multi_linestring
 ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:161
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g))) FROM gis_multi_polygon
 ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:165
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g))) FROM gis_geometrycollection
 ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:174
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, 'axis-order=lat-long'))) FROM gis_point
 ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:178
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, 'axis-order=lat-long'))) FROM gis_linestring ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:181
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, 'axis-order=lat-long'))) FROM gis_polygon
 ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:185
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, 'axis-order=lat-long'))) FROM gis_multi_point ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:188
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, 'axis-order=lat-long'))) FROM gis_multi_linestring ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:191
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, 'axis-order=lat-long'))) FROM gis_multi_polygon ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:194
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, 'axis-order=lat-long'))) FROM gis_geometrycollection ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:202
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, 'axis-order=long-lat'))) FROM gis_point
 ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:206
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, 'axis-order=long-lat'))) FROM gis_linestring ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:209
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, 'axis-order=long-lat'))) FROM gis_polygon
 ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:213
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, 'axis-order=long-lat'))) FROM gis_multi_point ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:216
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, 'axis-order=long-lat'))) FROM gis_multi_linestring ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:219
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, 'axis-order=long-lat'))) FROM gis_multi_polygon ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:222
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, 'axis-order=long-lat'))) FROM gis_geometrycollection ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:230
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, 'axis-order=srid-defined'))) FROM gis_point
 ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:234
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, 'axis-order=srid-defined'))) FROM gis_linestring ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:237
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, 'axis-order=srid-defined'))) FROM gis_polygon ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:240
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, 'axis-order=srid-defined'))) FROM gis_multi_point ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:243
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, 'axis-order=srid-defined'))) FROM gis_multi_linestring ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:246
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, 'axis-order=srid-defined'))) FROM gis_multi_polygon ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:249
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, 'axis-order=srid-defined'))) FROM gis_geometrycollection ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:257
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, ''))) FROM gis_point
 ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:261
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, ''))) FROM gis_linestring
 ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:265
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, ''))) FROM gis_polygon
 ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:269
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, ''))) FROM gis_multi_point
 ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:273
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, ''))) FROM gis_multi_linestring
 ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:277
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, ''))) FROM gis_multi_polygon
 ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:281
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, ''))) FROM gis_geometrycollection
 ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:290
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, 'aXIs-oRDer=sriD-dEFineD'))) FROM gis_geometrycollection ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:291
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, 'axis-order=LaT-LOng'))) FROM gis_geometrycollection ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:292
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, 'axis-order=LOnG-lAT'))) FROM gis_geometrycollection ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:295
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, '   aXIs-oRDer=sriD-dEFineD    '))) FROM gis_geometrycollection ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:296
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, ' axis-order=LaT-LOng   '))) FROM gis_geometrycollection ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:297
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, '   axis-order=LOnG-lAT       '))) FROM gis_geometrycollection ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:300
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, '       '))) FROM gis_geometrycollection
 ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:310
SELECT ST_ASWKB(g, 'axis-order srid-defined') FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:312
SELECT ST_ASWKB(g, '=axis-order srid-defined') FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:314
SELECT ST_ASWKB(g, 'axis-order=srid-defined=') FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:316
SELECT ST_ASWKB(g, 'axis-order== srid-defined') FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:318
SELECT ST_ASWKB(g, 'axis-=order srid-def=ined') FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:320
SELECT ST_ASWKB(g, 'axis-order srid-defined,') FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:322
SELECT ST_ASWKB(g, ',axis-order srid-defined') FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:324
SELECT ST_ASWKB(g, 'axis-order,,srid-defined') FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:326
SELECT ST_ASWKB(g, 'axis-order=srid-defined, axis-order=lat-long') FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:333
SELECT ST_ASWKB(g, 'axis-order=srid-defined, axis-order2=lat-long') FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:338
SELECT ST_ASWKB(g, 'axix-order=srid-defined') FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:340
SELECT ST_ASWKB(g, 'axix-order=lat-long') FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:342
SELECT ST_ASWKB(g, 'axix-order=long-lat') FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:347
SELECT ST_ASWKB(g, 'axis-order=invalid-option') FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:352
SELECT ST_ASWKB(g, 'axis-order=long-lat', POINT(2, 4)) FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:357
SELECT ST_ASWKB(POINT(4, 2), 'axis-order=test,=long-lathello,=test');
--#
-- source: suite/gis/t/wkb_geometry_representation.test:360
SELECT ST_ASWKB(POINT(4, 2), 'axis-order=long-lat=, axis-order=lat-long');
--#
-- source: suite/gis/t/wkb_geometry_representation.test:365
SELECT ST_ASWKB(g, 'invalid_option=invalid-value') FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:370
SELECT ST_AsWKB(NULL, 'axis-order=srid-defined');
--#
-- source: suite/gis/t/wkb_geometry_representation.test:371
SELECT ST_AsWKB(POINT(0, 0), NULL);
--#
-- source: suite/gis/t/wkb_geometry_representation.test:372
SELECT ST_AsWKB(NULL, NULL);
--#
-- source: suite/gis/t/wkb_geometry_representation.test:376
SELECT ST_AsText(ST_GeomFromWKB(ST_AsWKB(ST_GeomFromText('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(MULTILINESTRING((1 9,18 2,0 -17,5 -3),(19 19,-4 -14),(-16 5,19 6),(-6 0,6 12,12 19,-19 -12),(5 -19,8 -19),(14 0,-16 -1,-1 -4,-1 20)),MULTILINESTRING((-14 -4,6 -4),(1 -4,-13 -1),(-17 5,-10 -8),(9 -17,-17 0,4 -19,12 2)))))),LINESTRING(-5 -12,-5 -9))', 4016))));
--#
-- source: suite/gis/t/wkb_geometry_representation.test:381
SELECT HEX(ST_ASWKB(ST_GEOMFROMTEXT('POINT(0 0)'), x'00c0ffee'));
--#
-- source: suite/gis/t/wkb_geometry_representation.test:386
SELECT ST_AsWKB(POINT(1, 1), 'axis-order=lat-long,foo=bar');
--#
-- source: suite/gis/t/wkb_geometry_representation.test:388
SELECT ST_AsWKB(POINT(1, 1), 'axis-order=lat-long , foo=bar');
--#
-- source: suite/gis/t/wkb_geometry_representation.test:394
DO ST_AsWKB(ST_GeomFromText('POINT(1 1)', 4326), 'axis-order = foo');
--#
-- source: suite/gis/t/wkb_geometry_representation.test:407
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASBINARY(g)))
FROM gis_geometrycollection ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:410
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASBINARY(g, 'axis-order=srid-defined')))
FROM gis_geometrycollection ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:413
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASBINARY(g, '')))
FROM gis_geometrycollection ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:416
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASBINARY(g, 'axis-order=lat-long')))
FROM gis_geometrycollection ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:419
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASBINARY(g, 'axis-order=long-lat')))
FROM gis_geometrycollection ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:423
SELECT ST_ASBINARY(g, 'invalid_option=invalid-value')
FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:427
SELECT ST_ASBINARY(g, 'axis-order=srid-defined, axis-order2=lat-long')
FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:431
SELECT ST_ASBINARY(g, 'axis-order=long-lat', POINT(2, 4))
FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:434
SELECT ST_ASBINARY(NULL, 'axis-order=srid-defined');
--#
-- source: suite/gis/t/wkb_geometry_representation.test:435
SELECT ST_ASBINARY(POINT(0, 0), NULL);
--#
-- source: suite/gis/t/wkb_geometry_representation.test:436
SELECT ST_ASBINARY(NULL, NULL);
--#
-- source: suite/gis/t/wkt.test:9
SET @wkt_pt = 'POINT(0 0)';
--#
-- source: suite/gis/t/wkt.test:10
SET @wkt_ln = 'LINESTRING(0 0,2 2,4 4,6 6,8 8, 10 10)';
--#
-- source: suite/gis/t/wkt.test:11
SET @wkt_py = 'POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4))';
--#
-- source: suite/gis/t/wkt.test:12
SET @wkt_mpt = 'MULTIPOINT(0 0,2 2,4 4,6 6)';
--#
-- source: suite/gis/t/wkt.test:13
SET @wkt_mln = 'MULTILINESTRING((0 0,2 2,4 4),(6 6,8 8,10 10))';
--#
-- source: suite/gis/t/wkt.test:14
SET @wkt_mpy = 'MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)),'
                            '((10 10,10 12,12 12,12 10,10 10)))';
--#
-- source: suite/gis/t/wkt.test:16
SET @wkt_gc = 'GEOMETRYCOLLECTION('
                  'POINT(0 0),'
                  'LINESTRING(0 0,10 10),'
                  'POLYGON((0 0,0 10,10 10,10 0, 0 0)),'
                  'MULTIPOINT(0 0,2 2,4 4,6 6,8 8,10 10),'
                  'MULTILINESTRING((0 0,10 10),(0 10,10 0)),'
                  'MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)),((5 5,5 10,10 10,10 5,5 5))))';
--#
-- source: suite/gis/t/wkt.test:29
SELECT ST_AsText(ST_GeomFromText(@wkt_pt));
--#
-- source: suite/gis/t/wkt.test:30
SELECT ST_AsText(ST_GeomFromText(@wkt_ln));
--#
-- source: suite/gis/t/wkt.test:31
SELECT ST_AsText(ST_GeomFromText(@wkt_py));
--#
-- source: suite/gis/t/wkt.test:32
SELECT ST_AsText(ST_GeomFromText(@wkt_mpt));
--#
-- source: suite/gis/t/wkt.test:33
SELECT ST_AsText(ST_GeomFromText(@wkt_mln));
--#
-- source: suite/gis/t/wkt.test:34
SELECT ST_AsText(ST_GeomFromText(@wkt_mpy));
--#
-- source: suite/gis/t/wkt.test:35
SELECT ST_AsText(ST_GeomFromText(@wkt_gc));
--#
-- source: suite/gis/t/wkt.test:38
SELECT ST_AsText(ST_GeometryFromText(@wkt_pt));
--#
-- source: suite/gis/t/wkt.test:39
SELECT ST_AsText(ST_GeometryFromText(@wkt_ln));
--#
-- source: suite/gis/t/wkt.test:40
SELECT ST_AsText(ST_GeometryFromText(@wkt_py));
--#
-- source: suite/gis/t/wkt.test:41
SELECT ST_AsText(ST_GeometryFromText(@wkt_mpt));
--#
-- source: suite/gis/t/wkt.test:42
SELECT ST_AsText(ST_GeometryFromText(@wkt_mln));
--#
-- source: suite/gis/t/wkt.test:43
SELECT ST_AsText(ST_GeometryFromText(@wkt_mpy));
--#
-- source: suite/gis/t/wkt.test:44
SELECT ST_AsText(ST_GeometryFromText(@wkt_gc));
--#
-- source: suite/gis/t/wkt.test:51
SELECT ST_AsText(ST_PointFromText(@wkt_pt));
--#
-- source: suite/gis/t/wkt.test:58
SELECT ST_AsText(ST_LineFromText(@wkt_ln));
--#
-- source: suite/gis/t/wkt.test:61
SELECT ST_AsText(ST_LineStringFromText(@wkt_ln));
--#
-- source: suite/gis/t/wkt.test:68
SELECT ST_AsText(ST_PolyFromText(@wkt_py));
--#
-- source: suite/gis/t/wkt.test:71
SELECT ST_AsText(ST_PolygonFromText(@wkt_py));
--#
-- source: suite/gis/t/wkt.test:78
SELECT ST_AsText(ST_MPointFromText(@wkt_mpt));
--#
-- source: suite/gis/t/wkt.test:81
SELECT ST_AsText(ST_MultiPointFromText(@wkt_mpt));
--#
-- source: suite/gis/t/wkt.test:88
SELECT ST_AsText(ST_MLineFromText(@wkt_mln));
--#
-- source: suite/gis/t/wkt.test:91
SELECT ST_AsText(ST_MultiLineStringFromText(@wkt_mln));
--#
-- source: suite/gis/t/wkt.test:98
SELECT ST_AsText(ST_MPolyFromText(@wkt_mpy));
--#
-- source: suite/gis/t/wkt.test:101
SELECT ST_AsText(ST_MultiPolygonFromText(@wkt_mpy));
--#
-- source: suite/gis/t/wkt.test:108
SELECT ST_AsText(ST_GeomCollFromTxt(@wkt_gc));
--#
-- source: suite/gis/t/wkt.test:111
SELECT ST_AsText(ST_GeomCollFromText(@wkt_gc));
--#
-- source: suite/gis/t/wkt.test:114
SELECT ST_AsText(ST_GeometryCollectionFromText(@wkt_gc));
--#
-- source: suite/gis/t/wkt.test:121
SELECT ST_GeomFromText();
--#
-- source: suite/gis/t/wkt.test:123
SELECT ST_GeomFromText(NULL);
--#
-- source: suite/gis/t/wkt.test:126
SELECT ST_GeomFromText('POINT()');
--#
-- source: suite/gis/t/wkt.test:129
SELECT ST_GeomFromText('LINESTRING(0 0,! 10)');
--#
-- source: suite/gis/t/wkt.test:132
SELECT ST_GeometryFromText();
--#
-- source: suite/gis/t/wkt.test:134
SELECT ST_GeometryFromText(NULL);
--#
-- source: suite/gis/t/wkt.test:137
SELECT ST_GeometryFromText('POINT(! 0)');
--#
-- source: suite/gis/t/wkt.test:140
SELECT ST_GeometryFromText('POLYGON((0 0,0 10,10 10,10 0,0 0)');
--#
-- source: suite/gis/t/wkt.test:143
SELECT ST_PointFromText();
--#
-- source: suite/gis/t/wkt.test:145
SELECT ST_PointFromText(NULL);
--#
-- source: suite/gis/t/wkt.test:148
SELECT ST_PointFromText('POINT()');
--#
-- source: suite/gis/t/wkt.test:151
SELECT ST_LineFromText();
--#
-- source: suite/gis/t/wkt.test:153
SELECT ST_LineFromText(NULL);
--#
-- source: suite/gis/t/wkt.test:156
SELECT ST_LineFromText('LINESTRING(a a,b b)');
--#
-- source: suite/gis/t/wkt.test:159
SELECT ST_LineStringFromText();
--#
-- source: suite/gis/t/wkt.test:161
SELECT ST_LineStringFromText(NULL);
--#
-- source: suite/gis/t/wkt.test:164
SELECT ST_LineStringFromText('LINESTRING(1 1,1 b)');
--#
-- source: suite/gis/t/wkt.test:167
SELECT ST_PolyFromText();
--#
-- source: suite/gis/t/wkt.test:169
SELECT ST_PolyFromText(NULL);
--#
-- source: suite/gis/t/wkt.test:172
SELECT ST_PolyFromText('POLYGON(())');
--#
-- source: suite/gis/t/wkt.test:175
SELECT ST_PolygonFromText();
--#
-- source: suite/gis/t/wkt.test:177
SELECT ST_PolygonFromText(NULL);
--#
-- source: suite/gis/t/wkt.test:180
SELECT ST_PolygonFromText('POLYGON((0 0,0 5,5 5,5 0,0 0),())');
--#
-- source: suite/gis/t/wkt.test:183
SELECT ST_MPointFromText();
--#
-- source: suite/gis/t/wkt.test:185
SELECT ST_MPointFromText(NULL);
--#
-- source: suite/gis/t/wkt.test:188
SELECT ST_MPointFromText('MULTIPOINT(0 0,1)');
--#
-- source: suite/gis/t/wkt.test:191
SELECT ST_MultiPointFromText();
--#
-- source: suite/gis/t/wkt.test:193
SELECT ST_MultiPointFromText(NULL);
--#
-- source: suite/gis/t/wkt.test:196
SELECT ST_MultiPointFromText('MULTIPOINT(0 0,1 1 1)');
--#
-- source: suite/gis/t/wkt.test:199
SELECT ST_MLineFromText();
--#
-- source: suite/gis/t/wkt.test:201
SELECT ST_MLineFromText(NULL);
--#
-- source: suite/gis/t/wkt.test:204
SELECT ST_MLineFromText('MULTILINESTRING((0 0,1),())');
--#
-- source: suite/gis/t/wkt.test:207
SELECT ST_MultiLineStringFromText();
--#
-- source: suite/gis/t/wkt.test:209
SELECT ST_MultiLineStringFromText(NULL);
--#
-- source: suite/gis/t/wkt.test:212
SELECT ST_MultiLineStringFromText('MULTILINESTRING((0 0,1),(1 1,2 2)');
--#
-- source: suite/gis/t/wkt.test:215
SELECT ST_MPolyFromText();
--#
-- source: suite/gis/t/wkt.test:217
SELECT ST_MPolyFromText(NULL);
--#
-- source: suite/gis/t/wkt.test:220
SELECT ST_MPolyFromText('MULTIPOLYGON(((0 0,1)),(()))');
--#
-- source: suite/gis/t/wkt.test:223
SELECT ST_MultiPolygonFromText();
--#
-- source: suite/gis/t/wkt.test:225
SELECT ST_MultiPolygonFromText(NULL);
--#
-- source: suite/gis/t/wkt.test:228
SELECT ST_MultiPolygonFromText('MULTIPOLYGON(((0 0,0 1,1 1,1 0,0 0)),(2 2,2 3,3 3,3 2,2 2))');
--#
-- source: suite/gis/t/wkt.test:231
SELECT ST_GeomCollFromTxt();
--#
-- source: suite/gis/t/wkt.test:233
SELECT ST_GeomCollFromTxt(NULL);
--#
-- source: suite/gis/t/wkt.test:236
SELECT ST_GeomCollFromTxt('GEOMETRYCOLLECTION(POINT())');
--#
-- source: suite/gis/t/wkt.test:239
SELECT ST_GeomCollFromText();
--#
-- source: suite/gis/t/wkt.test:241
SELECT ST_GeomCollFromText(NULL);
--#
-- source: suite/gis/t/wkt.test:244
SELECT ST_GeomCollFromText('GEOMETRYCOLLECTION(POINT(a a))');
--#
-- source: suite/gis/t/wkt.test:247
SELECT ST_GeometryCollectionFromText();
--#
-- source: suite/gis/t/wkt.test:249
SELECT ST_GeometryCollectionFromText(NULL);
--#
-- source: suite/gis/t/wkt.test:252
SELECT ST_GeometryCollectionFromText('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(0 0,1 1)');
--#
-- source: suite/gis/t/wkt_geometry_representation.test:50
INSERT INTO gis_point VALUES
    (101, ST_SRID(ST_POINTFROMTEXT('POINT(5 10)',0), 30400000)),
    (102, ST_SRID(ST_POINTFROMTEXT('POINT(5 10)',0), 30500000)),
    (103, ST_SRID(ST_POINTFROMTEXT('POINT(5 10)',0), 30600000)),
    (104, ST_SRID(ST_POINTFROMTEXT('POINT(5 10)',0), 30700000)),
    (105, ST_SRID(ST_POINTFROMTEXT('POINT(5 10)',0), 0));
--#
-- source: suite/gis/t/wkt_geometry_representation.test:63
INSERT INTO gis_linestring VALUES
    (201, ST_SRID(ST_LINEFROMTEXT('LINESTRING(0 5,5 10,10 15)',0), 30400000)),
    (202, ST_SRID(ST_LINEFROMTEXT('LINESTRING(0 5,5 10,10 15)',0), 30500000)),
    (203, ST_SRID(ST_LINEFROMTEXT('LINESTRING(0 5,5 10,10 15)',0), 30600000)),
    (204, ST_SRID(ST_LINEFROMTEXT('LINESTRING(0 5,5 10,10 15)',0), 30700000)),
    (205, ST_SRID(ST_LINEFROMTEXT('LINESTRING(0 5,5 10,10 15)',0), 0));
--#
-- source: suite/gis/t/wkt_geometry_representation.test:76
INSERT INTO gis_polygon VALUES
    (301, ST_SRID(ST_POLYFROMTEXT('POLYGON((0 0,5 0,5 5,0 5,0 0))',0), 30400000)),
    (302, ST_SRID(ST_POLYFROMTEXT('POLYGON((0 0,5 0,5 5,0 5,0 0))',0), 30500000)),
    (303, ST_SRID(ST_POLYFROMTEXT('POLYGON((0 0,5 0,5 5,0 5,0 0))',0), 30600000)),
    (304, ST_SRID(ST_POLYFROMTEXT('POLYGON((0 0,5 0,5 5,0 5,0 0))',0), 30700000)),
    (305, ST_SRID(ST_POLYFROMTEXT('POLYGON((0 0,5 0,5 5,0 5,0 0))',0), 0));
--#
-- source: suite/gis/t/wkt_geometry_representation.test:89
INSERT INTO gis_multi_point VALUES
    (401, ST_SRID(ST_MPOINTFROMTEXT('MULTIPOINT((0 2), (5 7), (8 2), (4 9))',0), 30400000)),
    (402, ST_SRID(ST_MPOINTFROMTEXT('MULTIPOINT((0 2), (5 7), (8 2), (4 9))',0), 30500000)),
    (403, ST_SRID(ST_MPOINTFROMTEXT('MULTIPOINT((0 2), (5 7), (8 2), (4 9))',0), 30600000)),
    (404, ST_SRID(ST_MPOINTFROMTEXT('MULTIPOINT((0 2), (5 7), (8 2), (4 9))',0), 30700000)),
    (405, ST_SRID(ST_MPOINTFROMTEXT('MULTIPOINT((0 2), (5 7), (8 2), (4 9))',0), 0));
--#
-- source: suite/gis/t/wkt_geometry_representation.test:102
INSERT INTO gis_multi_linestring VALUES
    (501, ST_SRID(ST_MLINEFROMTEXT('MULTILINESTRING((0 2,2 4,4 6),(8 11,11 14,14 17))',0), 30400000)),
    (502, ST_SRID(ST_MLINEFROMTEXT('MULTILINESTRING((0 2,2 4,4 6),(8 11,11 14,14 17))',0), 30500000)),
    (503, ST_SRID(ST_MLINEFROMTEXT('MULTILINESTRING((0 2,2 4,4 6),(8 11,11 14,14 17))',0), 30600000)),
    (504, ST_SRID(ST_MLINEFROMTEXT('MULTILINESTRING((0 2,2 4,4 6),(8 11,11 14,14 17))',0), 30700000)),
    (505, ST_SRID(ST_MLINEFROMTEXT('MULTILINESTRING((0 2,2 4,4 6),(8 11,11 14,14 17))',0), 0));
--#
-- source: suite/gis/t/wkt_geometry_representation.test:115
INSERT INTO gis_multi_polygon VALUES
    (601, ST_SRID(ST_MPOLYFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4, 4 4)),((0 0,-2 -2,0 -2, 0 0)))',0), 30400000)),
    (602, ST_SRID(ST_MPOLYFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4, 4 4)),((0 0,-2 -2,0 -2, 0 0)))',0), 30500000)),
    (603, ST_SRID(ST_MPOLYFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4, 4 4)),((0 0,-2 -2,0 -2, 0 0)))',0), 30600000)),
    (604, ST_SRID(ST_MPOLYFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4, 4 4)),((0 0,-2 -2,0 -2, 0 0)))',0), 30700000)),
    (605, ST_SRID(ST_MPOLYFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4, 4 4)),((0 0,-2 -2,0 -2, 0 0)))',0), 0));
--#
-- source: suite/gis/t/wkt_geometry_representation.test:128
INSERT INTO gis_geometrycollection VALUES
    (701, ST_SRID(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(3 5), POLYGON((0 0,10 0,10 10,0 10,0 0)), MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4, 4 4)),((0 0,-2 -2,0 -2, 0 0))))',0), 30400000)),
    (702, ST_SRID(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(3 5), POLYGON((0 0,10 0,10 10,0 10,0 0)), MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4, 4 4)),((0 0,-2 -2,0 -2, 0 0))))',0), 30500000)),
    (703, ST_SRID(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(3 5), POLYGON((0 0,10 0,10 10,0 10,0 0)), MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4, 4 4)),((0 0,-2 -2,0 -2, 0 0))))',0), 30600000)),
    (704, ST_SRID(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(3 5), POLYGON((0 0,10 0,10 10,0 10,0 0)), MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4, 4 4)),((0 0,-2 -2,0 -2, 0 0))))',0), 30700000)),
    (705, ST_SRID(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(3 5), POLYGON((0 0,10 0,10 10,0 10,0 0)), MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4, 4 4)),((0 0,-2 -2,0 -2, 0 0))))',0), 0));
--#
-- source: suite/gis/t/wkt_geometry_representation.test:141
SELECT ST_ASTEXT(g) FROM gis_point
 ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:145
SELECT ST_ASTEXT(g) FROM gis_linestring
 ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:149
SELECT ST_ASTEXT(g) FROM gis_polygon
 ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:153
SELECT ST_ASTEXT(g) FROM gis_multi_point
 ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:157
SELECT ST_ASTEXT(g) FROM gis_multi_linestring
 ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:161
SELECT ST_ASTEXT(g) FROM gis_multi_polygon
 ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:165
SELECT ST_ASTEXT(g) FROM gis_geometrycollection
 ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:174
SELECT ST_ASTEXT(g, 'axis-order=lat-long') FROM gis_point
 ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:178
SELECT ST_ASTEXT(g, 'axis-order=lat-long') FROM gis_linestring ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:181
SELECT ST_ASTEXT(g, 'axis-order=lat-long') FROM gis_polygon
 ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:185
SELECT ST_ASTEXT(g, 'axis-order=lat-long') FROM gis_multi_point ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:188
SELECT ST_ASTEXT(g, 'axis-order=lat-long') FROM gis_multi_linestring ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:191
SELECT ST_ASTEXT(g, 'axis-order=lat-long') FROM gis_multi_polygon ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:194
SELECT ST_ASTEXT(g, 'axis-order=lat-long') FROM gis_geometrycollection ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:202
SELECT ST_ASTEXT(g, 'axis-order=long-lat') FROM gis_point
 ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:206
SELECT ST_ASTEXT(g, 'axis-order=long-lat') FROM gis_linestring ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:209
SELECT ST_ASTEXT(g, 'axis-order=long-lat') FROM gis_polygon
 ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:213
SELECT ST_ASTEXT(g, 'axis-order=long-lat') FROM gis_multi_point ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:216
SELECT ST_ASTEXT(g, 'axis-order=long-lat') FROM gis_multi_linestring ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:219
SELECT ST_ASTEXT(g, 'axis-order=long-lat') FROM gis_multi_polygon ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:222
SELECT ST_ASTEXT(g, 'axis-order=long-lat') FROM gis_geometrycollection ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:230
SELECT ST_ASTEXT(g, 'axis-order=srid-defined') FROM gis_point
 ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:234
SELECT ST_ASTEXT(g, 'axis-order=srid-defined') FROM gis_linestring ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:237
SELECT ST_ASTEXT(g, 'axis-order=srid-defined') FROM gis_polygon ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:240
SELECT ST_ASTEXT(g, 'axis-order=srid-defined') FROM gis_multi_point ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:243
SELECT ST_ASTEXT(g, 'axis-order=srid-defined') FROM gis_multi_linestring ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:246
SELECT ST_ASTEXT(g, 'axis-order=srid-defined') FROM gis_multi_polygon ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:249
SELECT ST_ASTEXT(g, 'axis-order=srid-defined') FROM gis_geometrycollection ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:257
SELECT ST_ASTEXT(g, '') FROM gis_point
 ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:261
SELECT ST_ASTEXT(g, '') FROM gis_linestring
 ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:265
SELECT ST_ASTEXT(g, '') FROM gis_polygon
 ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:269
SELECT ST_ASTEXT(g, '') FROM gis_multi_point
 ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:273
SELECT ST_ASTEXT(g, '') FROM gis_multi_linestring
 ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:277
SELECT ST_ASTEXT(g, '') FROM gis_multi_polygon
 ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:281
SELECT ST_ASTEXT(g, '') FROM gis_geometrycollection
 ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:290
SELECT ST_ASTEXT(g, 'aXIs-oRDer=sriD-dEFineD') FROM gis_geometrycollection ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:293
SELECT ST_ASTEXT(g, '   aXIs-oRDer=sriD-dEFineD    ') FROM gis_geometrycollection ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:296
SELECT ST_ASTEXT(g, '       ') FROM gis_geometrycollection
 ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:306
SELECT ST_ASTEXT(g, 'axis-order srid-defined') FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:308
SELECT ST_ASTEXT(g, '=axis-order srid-defined') FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:310
SELECT ST_ASWKT(g, 'axis-order=srid-defined, axis-order=lat-long') FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:316
SELECT ST_ASTEXT(g, 'axis-order=srid-defined, axis-order2=lat-long') FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:321
SELECT ST_ASTEXT(g, 'axis-order=invalid-option') FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:326
SELECT ST_ASTEXT(g, 'axis-order=long-lat', POINT(2, 4)) FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:331
SELECT ST_ASTEXT(POINT(4, 2), 'axis-order=test,=long-lathello,=test');
--#
-- source: suite/gis/t/wkt_geometry_representation.test:334
SELECT ST_ASTEXT(POINT(4, 2), 'axis-order=long-lat=, axis-order=lat-long');
--#
-- source: suite/gis/t/wkt_geometry_representation.test:339
SELECT ST_ASTEXT(g, 'invalid_option=invalid-value') FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:342
SELECT ST_ASWKT(g, 'axis-order=invalid-option') FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:345
SELECT ST_ASWKT(ST_POINTFROMTEXT('POINT(4 2)', 0));
--#
-- source: suite/gis/t/wkt_geometry_representation.test:350
SELECT ST_ASTEXT(NULL, 'axis-order=srid-defined');
--#
-- source: suite/gis/t/wkt_geometry_representation.test:351
SELECT ST_ASTEXT(POINT(0, 0), NULL);
--#
-- source: suite/gis/t/wkt_geometry_representation.test:352
SELECT ST_ASTEXT(NULL, NULL);
--#
-- source: suite/group_replication/t/comp_gr_elect_prefers_most_updated.test:53
SELECT * FROM performance_schema.global_status WHERE VARIABLE_NAME LIKE '%most_uptodate%';
--#
-- source: suite/group_replication/t/comp_gr_elect_prefers_most_updated.test:69
SET @member_weight2_save= @@GLOBAL.group_replication_member_weight;
--#
-- source: suite/group_replication/t/comp_gr_elect_prefers_most_updated_disabled.test:64
SET SESSION sql_log_bin = 0;
--#
-- source: suite/group_replication/t/comp_gr_elect_prefers_most_updated_disabled.test:65
call mtr.add_suppression(".*Members have different configurations.*on usage of most up-to-date method on primary failover, method will not be used.*");
--#
-- source: suite/group_replication/t/comp_gr_elect_prefers_most_updated_disabled.test:66
SET SESSION sql_log_bin = 1;
--#
-- source: suite/group_replication/t/comp_gr_elect_prefers_most_updated_negative_cases.test:159
show variables like '%most_updated%';
--#
-- source: suite/group_replication/t/comp_gr_elect_prefers_most_updated_negative_cases.test:219
set session sql_log_bin=0;
--#
-- source: suite/group_replication/t/comp_gr_elect_prefers_most_updated_negative_cases.test:220
call mtr.add_suppression(".*Members have different configurations.*");
--#
-- source: suite/group_replication/t/comp_gr_elect_prefers_most_updated_negative_cases.test:221
set session sql_log_bin=1;
--#
-- source: suite/group_replication/t/comp_gr_elect_prefers_most_updated_negative_cases.test:232
call mtr.add_suppression("There was an issue when cloning from another server: Error number: 1317 Error message: Query execution was interrupted'");
--#
-- source: suite/group_replication/t/comp_gr_elect_prefers_most_updated_negative_cases.test:233
call mtr.add_suppression("Fatal error during the primary election process of Group Replication. The server will leave the group.");
--#
-- source: suite/group_replication/t/comp_gr_elect_prefers_most_updated_negative_cases.test:234
call mtr.add_suppression("The server was automatically set into read only mode after an error was detected.");
--#
-- source: suite/group_replication/t/comp_gr_elect_prefers_most_updated_negative_cases.test:235
call mtr.add_suppression("While leaving the group due to a stop, shutdown or failure there was a timeout receiving a view change. This can lead to a possible inconsistent state. Check the log for more details");
--#
-- source: suite/group_replication/t/comp_gr_elect_prefers_most_updated_negative_cases.test:236
call mtr.add_suppression("The server was automatically set into offline mode after an error was detected.");
--#
-- source: suite/group_replication/t/comp_gr_flow_control_stats_metrics.test:32
SET @group_replication_flow_control_certifier_threshold_save= @@GLOBAL.group_replication_flow_control_certifier_threshold;
--#
-- source: suite/group_replication/t/comp_gr_flow_control_stats_metrics.test:33
SET @group_replication_flow_control_applier_threshold_save= @@GLOBAL.group_replication_flow_control_applier_threshold;
--#
-- source: suite/group_replication/t/comp_gr_flow_control_stats_metrics.test:34
SET @group_replication_flow_control_max_quota_save= @@GLOBAL.group_replication_flow_control_max_quota;
--#
-- source: suite/group_replication/t/comp_gr_flow_control_stats_metrics.test:48
SELECT * FROM performance_schema.global_status WHERE VARIABLE_NAME LIKE 'Gr\_flow\_control%';
--#
-- source: suite/group_replication/t/comp_gr_flow_control_stats_metrics.test:50
SHOW GLOBAL STATUS LIKE 'Gr\_flow\_control%';
--#
-- source: suite/group_replication/t/comp_gr_flow_control_stats_without_plugin.test:28
SET @local_address= @@GLOBAL.group_replication_local_address;
--#
-- source: suite/group_replication/t/comp_gr_flow_control_stats_without_plugin.test:30
call mtr.add_suppression("Failure when unregistering service 'group_replication_flow_control_service'");
--#
-- source: suite/group_replication/t/gr_DML_error.test:16
CREATE TABLE t1(c1 INT PRIMARY KEY) ENGINE=innodb;
--#
-- source: suite/group_replication/t/gr_DML_error.test:17
CREATE TABLE t2(c1 INT PRIMARY KEY) ENGINE=innodb;
--#
-- source: suite/group_replication/t/gr_DML_error.test:43
INSERT INTO t1 SELECT 1 UNION SELECT 2;
--#
-- source: suite/group_replication/t/gr_DML_error.test:52
INSERT INTO t1 SELECT 3 UNION SELECT 2;
--#
-- source: suite/group_replication/t/gr_DML_error.test:67
UPDATE t1 SET c1=4;
--#
-- source: suite/group_replication/t/gr_DML_error.test:78
UPDATE t1, t2 SET t1.c1= 5, t2.c1=5;
--#
-- source: suite/group_replication/t/gr_abort_query_on_plugin_error.test:38
SET sql_log_bin=0;
--#
-- source: suite/group_replication/t/gr_abort_query_on_plugin_error.test:39
CREATE USER 'dummy_user'@'%';
--#
-- source: suite/group_replication/t/gr_abort_query_on_plugin_error.test:40
GRANT GROUP_REPLICATION_STREAM ON *.* TO 'dummy_user'@'%';
--#
-- source: suite/group_replication/t/gr_abort_query_on_plugin_error.test:42
SET sql_log_bin=1;
--#
-- source: suite/group_replication/t/gr_abort_query_on_plugin_error.test:46
CREATE TABLE t1 (a INT NOT NULL AUTO_INCREMENT PRIMARY KEY , b INT);
--#
-- source: suite/group_replication/t/gr_abort_query_on_plugin_error.test:66
call mtr.add_suppression("Replica I/O for channel 'group_replication_recovery': Source command COM_REGISTER_REPLICA failed*");
--#
-- source: suite/group_replication/t/gr_abort_query_on_plugin_error.test:67
call mtr.add_suppression("Replica I/O thread couldn't register on source*");
--#
-- source: suite/group_replication/t/gr_abort_query_on_plugin_error.test:68
call mtr.add_suppression("There was an error when connecting to the donor*");
--#
-- source: suite/group_replication/t/gr_abort_query_on_plugin_error.test:69
call mtr.add_suppression("For details please check performance_schema.replication_connection_status table and error log messages of Replica I/O for channel group_replication_recovery.");
--#
-- source: suite/group_replication/t/gr_abort_query_on_plugin_error.test:70
call mtr.add_suppression("Maximum number of retries when*");
--#
-- source: suite/group_replication/t/gr_abort_query_on_plugin_error.test:71
call mtr.add_suppression("Fatal error during the incremental recovery process of Group Replication.*");
--#
-- source: suite/group_replication/t/gr_abort_query_on_plugin_error.test:72
call mtr.add_suppression("Transaction cannot be executed while Group Replication is OFFLINE.*");
--#
-- source: suite/group_replication/t/gr_abort_query_on_plugin_error.test:73
call mtr.add_suppression("Run function 'before_commit' in plugin 'group_replication' failed");
--#
-- source: suite/group_replication/t/gr_abort_query_on_plugin_error.test:74
call mtr.add_suppression("The member is leaving a group without being on one");
--#
-- source: suite/group_replication/t/gr_abort_query_on_plugin_error.test:75
call mtr.add_suppression("The member is already leaving or joining a group.");
--#
-- source: suite/group_replication/t/gr_abort_query_on_plugin_error.test:76
call mtr.add_suppression("Error leaving the group");
--#
-- source: suite/group_replication/t/gr_abort_query_on_plugin_error.test:77
call mtr.add_suppression("Skipping leave operation: concurrent attempt to leave the group is on-going.");
--#
-- source: suite/group_replication/t/gr_abort_query_on_plugin_error.test:86
INSERT INTO test.t1 (b) VALUES (0);
--#
-- source: suite/group_replication/t/gr_abort_query_on_plugin_error.test:91
CHANGE REPLICATION SOURCE TO SOURCE_USER='dummy_user' FOR CHANNEL 'group_replication_recovery';
--#
-- source: suite/group_replication/t/gr_abort_query_on_plugin_error.test:95
SET @debug_save_retries= @@GLOBAL.group_replication_recovery_retry_count;
--#
-- source: suite/group_replication/t/gr_abort_query_on_plugin_error.test:112
INSERT INTO test.t1 (b) VALUES (1);
--#
-- source: suite/group_replication/t/gr_abort_query_on_plugin_error.test:130
DROP USER 'dummy_user'@'%';
--#
-- source: suite/group_replication/t/gr_abort_query_on_plugin_error.test:133
CHANGE REPLICATION SOURCE TO SOURCE_USER='root' FOR CHANNEL 'group_replication_recovery';
--#
-- source: suite/group_replication/t/gr_abort_query_on_plugin_recovery.test:36
CREATE TABLE test.t1 (a INT NOT NULL AUTO_INCREMENT PRIMARY KEY , b INT);
--#
-- source: suite/group_replication/t/gr_abort_query_on_plugin_recovery.test:46
call mtr.add_suppression("Transaction cannot be executed while Group Replication is recovering.*");
--#
-- source: suite/group_replication/t/gr_abort_query_on_plugin_recovery.test:77
SET DEBUG_SYNC= "now WAIT_FOR signal.recovery_thread_wait_before_finish_reached";
--#
-- source: suite/group_replication/t/gr_abort_query_on_plugin_recovery.test:79
SET DEBUG_SYNC= "now SIGNAL signal.recovery_end";
--#
-- source: suite/group_replication/t/gr_acf_2groups_failover.test:236
call mtr.add_suppression("The source .* for channel 'ch1' has joined the group .*, and so added its entry into replication_asynchronous_connection_failover table.");
--#
-- source: suite/group_replication/t/gr_acf_2groups_failover.test:237
call mtr.add_suppression("The Monitor IO thread detected that the source .* does not belong to the group majority, thence the channel .* will try to connect to another source.");
--#
-- source: suite/group_replication/t/gr_acf_2groups_failover.test:238
call mtr.add_suppression("The source .* for channel 'ch1' has left the group .*, and so removed its entry from replication_asynchronous_connection_failover table.");
--#
-- source: suite/group_replication/t/gr_acf_2groups_failover.test:239
call mtr.add_suppression("The group .* for the channel .* has been removed, and so removed its entry from replication_asynchronous_connection_failover_managed and all the group members from replication_asynchronous_connection_failover table.");
--#
-- source: suite/group_replication/t/gr_acf_2groups_failover.test:240
call mtr.add_suppression("The group .* for the channel .* has been added, and so added its entry in replication_asynchronous_connection_failover_managed and source to replication_asynchronous_connection_failover table.");
--#
-- source: suite/group_replication/t/gr_acf_2groups_failover.test:241
call mtr.add_suppression("The IO thread detected that the source .* does not belong to the group majority, thence the channel .* will try to connect to another source.");
--#
-- source: suite/group_replication/t/gr_acf_2groups_failover.test:242
call mtr.add_suppression("The Monitor IO thread failed to detect if the source belongs to the group majority on the source .* for channel 'ch1'.");
--#
-- source: suite/group_replication/t/gr_acf_basic.test:59
CREATE TABLE test.t1 (c1 INT NOT NULL PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: suite/group_replication/t/gr_acf_basic.test:72
call mtr.add_suppression("The source.*for channel.*has joined the group.*and so added its entry into replication_asynchronous_connection_failover table");
--#
-- source: suite/group_replication/t/gr_acf_connect_to_member_recovering.test:152
call mtr.add_suppression("The source .* for channel 'ch1_3' has joined the group .*, and so added its entry into replication_asynchronous_connection_failover table.");
--#
-- source: suite/group_replication/t/gr_acf_disable_failover.test:83
CHANGE REPLICATION SOURCE TO SOURCE_CONNECTION_AUTO_FAILOVER=0 FOR CHANNEL 'ch1';
--#
-- source: suite/group_replication/t/gr_acf_enable_disable_on_secondaries.test:37
SELECT asynchronous_connection_failover_reset();
--#
-- source: suite/group_replication/t/gr_acf_enable_disable_on_secondaries.test:40
SELECT asynchronous_connection_failover_add_source('ch1', '127.0.0.1', 3306, '', 50);
--#
-- source: suite/group_replication/t/gr_acf_enable_disable_on_secondaries.test:43
SELECT asynchronous_connection_failover_delete_source('ch1', '127.0.0.1', 3306, '');
--#
-- source: suite/group_replication/t/gr_acf_enable_disable_on_secondaries.test:46
SELECT asynchronous_connection_failover_add_managed('ch1', 'GroupReplication', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa','127.0.0.1', 3306, '', 80, 60);
--#
-- source: suite/group_replication/t/gr_acf_enable_disable_on_secondaries.test:49
SELECT asynchronous_connection_failover_delete_managed('ch1', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa');
--#
-- source: suite/group_replication/t/gr_acf_enable_disable_on_secondaries.test:52
CHANGE REPLICATION SOURCE TO SOURCE_AUTO_POSITION=1, SOURCE_CONNECTION_AUTO_FAILOVER=1 FOR CHANNEL 'ch1';
--#
-- source: suite/group_replication/t/gr_acf_enable_failover.test:66
CHANGE REPLICATION SOURCE TO SOURCE_CONNECTION_AUTO_FAILOVER=1 FOR CHANNEL 'ch1';
--#
-- source: suite/group_replication/t/gr_acf_error_state_handling.test:45
call mtr.add_suppression("Failed to fetch Transaction_context_log_event containing required transaction info for certification");
--#
-- source: suite/group_replication/t/gr_acf_error_state_handling.test:46
call mtr.add_suppression("Fatal error during execution on the Applier process of Group Replication. The server will now leave the group.");
--#
-- source: suite/group_replication/t/gr_acf_error_state_handling.test:47
call mtr.add_suppression("Error at event handling! Got error: 1");
--#
-- source: suite/group_replication/t/gr_acf_error_state_handling.test:49
call mtr.add_suppression("Due to a plugin error, some transactions were unable to be certified and will now rollback.");
--#
-- source: suite/group_replication/t/gr_acf_error_state_handling.test:52
call mtr.add_suppression("Error while waiting for conflict detection procedure to finish on session .*");
--#
-- source: suite/group_replication/t/gr_acf_error_state_handling.test:65
CALL mtr.add_suppression("Could not execute Write_rows event on table test.t1");
--#
-- source: suite/group_replication/t/gr_acf_error_state_handling.test:66
CALL mtr.add_suppression("The applier thread execution was aborted. Unable to process more transactions, this member will now leave the group.");
--#
-- source: suite/group_replication/t/gr_acf_error_state_handling.test:67
CALL mtr.add_suppression("Fatal error during execution on the Applier process of Group Replication. The server will now leave the group.");
--#
-- source: suite/group_replication/t/gr_acf_error_state_handling.test:68
CALL mtr.add_suppression("The server was automatically set into read only mode after an error was detected.");
--#
-- source: suite/group_replication/t/gr_acf_error_state_handling.test:69
CALL mtr.add_suppression("The server was automatically set into offline mode after an error was detected.");
--#
-- source: suite/group_replication/t/gr_acf_error_state_handling.test:70
CALL mtr.add_suppression("Skipping leave operation: concurrent attempt to leave the group is on-going.");
--#
-- source: suite/group_replication/t/gr_acf_error_state_handling.test:71
CALL mtr.add_suppression("The replica coordinator and worker threads are stopped");
--#
-- source: suite/group_replication/t/gr_acf_error_state_handling.test:89
call mtr.add_suppression("The .* for channel 'ch1_4' has left the group .*, and so removed its entry from replication_asynchronous_connection_failover table.");
--#
-- source: suite/group_replication/t/gr_acf_group_member_maintenance.test:231
call mtr.add_suppression("The Monitor IO thread detected that the source .* does not belong to the group majority, thence the channel .* will try to connect to another source.*");
--#
-- source: suite/group_replication/t/gr_acf_group_member_maintenance.test:236
call mtr.add_suppression("The Monitor IO thread failed to connect to the source .* for channel .*, thence it will try to connect to another source.");
--#
-- source: suite/group_replication/t/gr_acf_group_member_maintenance.test:237
call mtr.add_suppression("Replica I/O for channel 'ch1': Source command COM_REGISTER_REPLICA failed: failed registering on source, reconnecting to try again.*");
--#
-- source: suite/group_replication/t/gr_acf_join_unreachable_member.test:130
call mtr.add_suppression("The source .* for channel 'ch2_4' has joined the group .*, and so added its entry into replication_asynchronous_connection_failover table.");
--#
-- source: suite/group_replication/t/gr_acf_join_unreachable_member.test:132
call mtr.add_suppression("The source .* for channel 'ch2_4' has left the group .*, and so removed its entry from replication_asynchronous_connection_failover table.");
--#
-- source: suite/group_replication/t/gr_acf_master_retry.test:38
CREATE USER 'rpl_user' IDENTIFIED BY '';
--#
-- source: suite/group_replication/t/gr_acf_master_retry.test:39
GRANT ALL PRIVILEGES ON *.* TO 'rpl_user';
--#
-- source: suite/group_replication/t/gr_acf_master_retry.test:152
DROP USER 'rpl_user';
--#
-- source: suite/group_replication/t/gr_acf_master_retry.test:179
call mtr.add_suppression("The Monitor IO thread failed to connect to the source .* for channel 'ch1_3', thence it will try to connect to another source.");
--#
-- source: suite/group_replication/t/gr_acf_monitor_io_stopping.test:187
call mtr.add_suppression("The IO thread detected that the source .* does not belong to the group majority, thence the channel 'ch2' will try to connect to another source.");
--#
-- source: suite/group_replication/t/gr_acf_monitor_io_stopping.test:188
call mtr.add_suppression("The Monitor IO thread detected that the source .* does not belong to the group majority, thence the channel 'ch2' will try to connect to another source.");
--#
-- source: suite/group_replication/t/gr_acf_not_change_if_recovering.test:163
CHANGE REPLICATION SOURCE TO SOURCE_AUTO_POSITION=0 FOR CHANNEL 'ch1_3';
--#
-- source: suite/group_replication/t/gr_acf_ps_query_fail.test:52
REVOKE ALL PRIVILEGES, GRANT OPTION FROM 'rpl_user';
--#
-- source: suite/group_replication/t/gr_acf_ps_query_fail.test:179
call mtr.add_suppression("The source .* has lost quorum, and so channel 'ch1_3' connected to it will be stopped.*");
--#
-- source: suite/group_replication/t/gr_acf_ps_query_fail.test:180
call mtr.add_suppression("The source .* does not have quorum, and so connection will be killed for channel 'ch1_3'. Check for errors in its error log.");
--#
-- source: suite/group_replication/t/gr_acf_ps_query_fail.test:181
call mtr.add_suppression("The source (.*) does not belong to the group majority, .*");
--#
-- source: suite/group_replication/t/gr_acf_ps_query_fail.test:185
call mtr.add_suppression("The .* thread failed to detect if the source belongs to the group majority.*");
--#
-- source: suite/group_replication/t/gr_acf_receive_channel_status_autocommit_off.test:46
"GLOBAL.autocommit"
];
--#
-- source: suite/group_replication/t/gr_acf_receiver_clone_on_rejoin.test:83
SELECT asynchronous_connection_failover_add_managed('ch1', 'GroupReplication', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', '10.0.0.2', 3306, '', 80, 70);
--#
-- source: suite/group_replication/t/gr_acf_receiver_clone_on_rejoin.test:177
CHANGE REPLICATION SOURCE TO SOURCE_HOST='10.0.0.1', SOURCE_USER='root', SOURCE_AUTO_POSITION=1, SOURCE_CONNECTION_AUTO_FAILOVER=0, SOURCE_PORT=3306, SOURCE_CONNECT_RETRY=1, SOURCE_RETRY_COUNT=1 FOR CHANNEL 'ch1';
--#
-- source: suite/group_replication/t/gr_acf_receiver_clone_on_rejoin.test:222
START GROUP_REPLICATION;
--#
-- source: suite/group_replication/t/gr_acf_receiver_clone_on_rejoin.test:272
SET @debug_saved = @@GLOBAL.DEBUG;
--#
-- source: suite/group_replication/t/gr_acf_receiver_clone_on_rejoin.test:282
SET DEBUG_SYNC = "now WAIT_FOR signal.autorejoin_waiting";
--#
-- source: suite/group_replication/t/gr_acf_receiver_clone_on_rejoin.test:298
SELECT asynchronous_connection_failover_add_source('ch1', '10.0.0.1', 3307, '', 50);
--#
-- source: suite/group_replication/t/gr_acf_receiver_clone_on_rejoin.test:323
SET DEBUG_SYNC = "now SIGNAL signal.autorejoin_continue";
--#
-- source: suite/group_replication/t/gr_acf_receiver_clone_on_rejoin.test:447
call mtr.add_suppression("The Monitor IO thread failed to connect to the source .* for channel 'ch1', thence it will try to connect to another source.");
--#
-- source: suite/group_replication/t/gr_acf_receiver_clone_on_rejoin.test:475
call mtr.add_suppression("Recovery from source pos .* and file .* for channel 'ch1'. Previous relay log pos and relay log file had been set to .* respectively.");
--#
-- source: suite/group_replication/t/gr_acf_receiver_clone_on_rejoin.test:477
call mtr.add_suppression("This member will start distributed recovery using clone. It is due to the number of missing transactions being higher than the configured threshold of*");
--#
-- source: suite/group_replication/t/gr_acf_receiver_clone_on_rejoin.test:478
call mtr.add_suppression("Member was expelled from the group due to network failures, changing member status to ERROR.");
--#
-- source: suite/group_replication/t/gr_acf_receiver_clone_on_rejoin.test:480
call mtr.add_suppression("Started auto-rejoin procedure attempt*");
--#
-- source: suite/group_replication/t/gr_acf_receiver_clone_on_rejoin.test:481
call mtr.add_suppression("Auto-rejoin procedure attempt 1 of 1");
--#
-- source: suite/group_replication/t/gr_acf_receiver_clone_on_rejoin.test:482
call mtr.add_suppression("Clone removing all user data for provisioning: Started");
--#
-- source: suite/group_replication/t/gr_acf_receiver_clone_on_rejoin.test:483
call mtr.add_suppression("Clone removing all user data for provisioning: Finished");
--#
-- source: suite/group_replication/t/gr_acf_receiver_clone_on_rejoin.test:484
call mtr.add_suppression("Applier metadata information for channel 'ch1' was found after a clone operation. Relay log recovery will be executed to adjust positions .*");
--#
-- source: suite/group_replication/t/gr_acf_receiver_clone_on_rejoin.test:485
call mtr.add_suppression("Error during .* Could not locate rotate event from the source.");
--#
-- source: suite/group_replication/t/gr_acf_receiver_clone_on_rejoin.test:486
call mtr.add_suppression("Server was not able to find a rotate event from source server to initialize relay log recovery for channel .*");
--#
-- source: suite/group_replication/t/gr_acf_receiver_failover_channel_non_existent_on_the_group.test:37
call mtr.add_suppression("Unable to set SOURCE_CONNECTION_AUTO_FAILOVER on a non-existent or misconfigured replication channel 'ch1', please create the channel and rejoin the server to the group.");
--#
-- source: suite/group_replication/t/gr_acf_receiver_failover_channel_non_existent_on_the_group.test:38
call mtr.add_suppression("A message sent through the Group Replication message deliver service was not delivered successfully. The server will now leave the group.*");
--#
-- source: suite/group_replication/t/gr_acf_receiver_member_join.test:31
CHANGE REPLICATION SOURCE TO SOURCE_HOST='10.0.0.1', SOURCE_USER='root', SOURCE_AUTO_POSITION=1, SOURCE_CONNECTION_AUTO_FAILOVER=1, SOURCE_PORT=3306, SOURCE_CONNECT_RETRY=1, SOURCE_RETRY_COUNT=1 FOR CHANNEL 'ch1';
--#
-- source: suite/group_replication/t/gr_acf_receiver_member_join.test:32
SELECT asynchronous_connection_failover_add_source('ch1', '10.0.0.1', 3306, '', 50);
--#
-- source: suite/group_replication/t/gr_acf_receiver_member_join.test:33
SELECT asynchronous_connection_failover_add_managed('ch1', 'GroupReplication', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', '10.0.0.2', 3306, '', 90, 70);
--#
-- source: suite/group_replication/t/gr_acf_receiver_member_join.test:59
SELECT * FROM performance_schema.replication_asynchronous_connection_failover;
--#
-- source: suite/group_replication/t/gr_acf_receiver_member_join.test:61
SELECT * FROM performance_schema.replication_asynchronous_connection_failover_managed;
--#
-- source: suite/group_replication/t/gr_acf_receiver_member_join.test:63
SELECT * FROM performance_schema.replication_group_configuration_version WHERE name LIKE 'replication_asynchronous_connection_failover%';
--#
-- source: suite/group_replication/t/gr_acf_receiver_member_join.test:74
SELECT group_replication_disable_member_action("mysql_start_failover_channels_if_primary", "AFTER_PRIMARY_ELECTION");
--#
-- source: suite/group_replication/t/gr_acf_receiver_member_join.test:121
SELECT asynchronous_connection_failover_add_source('ch9', '10.0.0.19', 3306, '', 50);
--#
-- source: suite/group_replication/t/gr_acf_receiver_member_join.test:122
SELECT asynchronous_connection_failover_add_source('ch9', '10.0.0.20', 3306, '', 50);
--#
-- source: suite/group_replication/t/gr_acf_receiver_member_join.test:123
SELECT asynchronous_connection_failover_add_managed('ch9', 'GroupReplication', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', '10.0.0.29', 3306, '', 90, 70);
--#
-- source: suite/group_replication/t/gr_acf_receiver_mpm_to_spm.test:108
SELECT asynchronous_connection_failover_add_source('ch1', '10.0.0.2', 3306, '', 50);
--#
-- source: suite/group_replication/t/gr_acf_receiver_mpm_to_spm.test:119
SELECT * FROM performance_schema.replication_group_configuration_version WHERE name LIKE 'replication_asynchronous_connection_failover';
--#
-- source: suite/group_replication/t/gr_acf_receiver_network_partition.test:53
call mtr.add_suppression("This server is not able to reach a majority of members in the group. This server will skip the replication failover channels handling until this server is back to the group majority.");
--#
-- source: suite/group_replication/t/gr_acf_receiver_network_partition.test:54
call mtr.add_suppression("This server is back to the group majority. Replication failover channels handling is resumed.");
--#
-- source: suite/group_replication/t/gr_acf_receiver_network_partition.test:70
CREATE TABLE pid_table(pid_no INT);
--#
-- source: suite/group_replication/t/gr_acf_receiver_network_partition.test:75
DROP TABLE pid_table;
--#
-- source: suite/group_replication/t/gr_acf_receiver_old_primary_rejoin.test:31
call mtr.add_suppression("The 'replica applier' thread of channel 'ch1' will error out as this server is a group secondary.");
--#
-- source: suite/group_replication/t/gr_acf_receiver_old_primary_rejoin.test:32
call mtr.add_suppression("The 'replica IO' thread of channel 'ch1' will error out as this server is a group secondary.");
--#
-- source: suite/group_replication/t/gr_acf_receiver_old_primary_rejoin.test:33
call mtr.add_suppression("Run function 'applier_start' in plugin 'group_replication' failed");
--#
-- source: suite/group_replication/t/gr_acf_receiver_old_primary_rejoin.test:34
call mtr.add_suppression("Run function 'thread_start' in plugin 'group_replication' failed");
--#
-- source: suite/group_replication/t/gr_acf_receiver_old_primary_rejoin.test:35
call mtr.add_suppression("Replica SQL for channel 'ch1': Fatal error: Failed to run 'applier_start' hook, Error_code: MY-013117");
--#
-- source: suite/group_replication/t/gr_acf_receiver_old_primary_rejoin.test:36
call mtr.add_suppression("Replica I/O for channel 'ch1': Fatal error: Failed to run 'thread_start' hook, Error_code: MY-013117");
--#
-- source: suite/group_replication/t/gr_acf_receiver_old_primary_rejoin.test:37
call mtr.add_suppression("Plugin group_replication reported: 'Can't start replica IO THREAD of channel 'ch1' when group replication is running with single-primary mode on a secondary member.");
--#
-- source: suite/group_replication/t/gr_acf_receiver_on_spm.test:75
call mtr.add_suppression("Can't start replica IO THREAD of channel 'ch1' when group replication is running with single-primary mode on a secondary member.");
--#
-- source: suite/group_replication/t/gr_acf_receiver_on_spm.test:76
call mtr.add_suppression("Can't start replica SQL THREAD of channel 'ch1' when group replication is running with single-primary mode on a secondary member.");
--#
-- source: suite/group_replication/t/gr_acf_receiver_on_spm.test:79
call mtr.add_suppression("Failed to run 'thread_start' hook");
--#
-- source: suite/group_replication/t/gr_acf_receiver_on_spm.test:80
call mtr.add_suppression("Failed to run 'applier_start' hook");
--#
-- source: suite/group_replication/t/gr_acf_receiver_on_spm.test:260
START REPLICA FOR CHANNEL 'ch1';
--#
-- source: suite/group_replication/t/gr_acf_receiver_on_spm.test:278
STOP REPLICA FOR CHANNEL 'ch1';
--#
-- source: suite/group_replication/t/gr_acf_receiver_spm_to_mpm.test:143
SELECT group_replication_switch_to_multi_primary_mode();
--#
-- source: suite/group_replication/t/gr_acf_select_access_error.test:46
SET sql_log_bin = 0;
--#
-- source: suite/group_replication/t/gr_acf_select_access_error.test:50
SET sql_log_bin = 1;
--#
-- source: suite/group_replication/t/gr_acf_select_access_error.test:65
call mtr.add_suppression("The Monitor IO thread failed to detect if the source belongs to the group majority. Error: SELECT command denied to user \'rpl_user.* for table \'replication_group_members.*");
--#
-- source: suite/group_replication/t/gr_acf_select_access_error.test:66
call mtr.add_suppression("The replica IO thread failed to detect if the source belongs to the group majority. Error: SELECT command denied to user \'rpl_user.* for table \'replication_group_members.*");
--#
-- source: suite/group_replication/t/gr_acf_sender_change_group.test:206
call mtr.add_suppression("The Monitor IO thread failed to detect if the source belongs to the group majority on the source .* for channel .*");
--#
-- source: suite/group_replication/t/gr_acf_sender_no_majority.test:242
call mtr.add_suppression("The Monitor IO thread failed to detect if the source belongs to the group majority on the source.*");
--#
-- source: suite/group_replication/t/gr_acf_sender_no_majority_2groups.test:261
call mtr.add_suppression("\\[GCS\\] Timeout while waiting for the group communication engine to exit!");
--#
-- source: suite/group_replication/t/gr_acf_sender_no_majority_2groups.test:262
call mtr.add_suppression("\\[GCS\\] The member has failed to gracefully leave the group.");
--#
-- source: suite/group_replication/t/gr_acf_source_unmanaged_and_group_member.test:83
SELECT * FROM performance_schema.replication_asynchronous_connection_failover ORDER BY weight DESC;
--#
-- source: suite/group_replication/t/gr_acf_start_failover_channels_error_on_bootstrap.test:53
call mtr.add_suppression("The member action \"mysql_start_failover_channels_if_primary\" for event \"AFTER_PRIMARY_ELECTION\" with priority \"10\" failed. Please check previous messages in the error log for hints about what could have caused this failure.");
--#
-- source: suite/group_replication/t/gr_acf_start_failover_channels_error_on_bootstrap.test:57
call mtr.add_suppression("Error while sending message. Context: primary election process.");
--#
-- source: suite/group_replication/t/gr_acf_switch_highest_weight_auto.test:33
call mtr.add_suppression("The source.*for channel.*has left the group.*and so removed its entry from replication_asynchronous_connection_failover table");
--#
-- source: suite/group_replication/t/gr_acf_switch_highest_weight_auto.test:37
call mtr.add_suppression("The Monitor IO thread failed to detect if the source belongs to the group majority on the source .* for channel 'ch1_5'.");
--#
-- source: suite/group_replication/t/gr_acf_valid_sender_status.test:205
call mtr.add_suppression("The source .* for channel 'ch1_4' has joined the group .*, and so added its entry into replication_asynchronous_connection_failover table.");
--#
-- source: suite/group_replication/t/gr_add_node_with_ill_configurated_stack.test:50
call mtr.add_suppression("\\[GCS\\] Error connecting to all peers. Member join failed. Local port:*");
--#
-- source: suite/group_replication/t/gr_add_node_with_ill_configurated_stack.test:51
call mtr.add_suppression("\\[GCS\\] The member was unable to join the group.*");
--#
-- source: suite/group_replication/t/gr_add_node_with_ill_configurated_stack.test:52
call mtr.add_suppression("Timeout on wait for view after joining group");
--#
-- source: suite/group_replication/t/gr_add_node_with_same_local_address.test:47
SET @local_address_save= @@GLOBAL.group_replication_local_address;
--#
-- source: suite/group_replication/t/gr_addmember_during_dml.test:46
CREATE TABLE test.t1 ( a int primary key);
--#
-- source: suite/group_replication/t/gr_addmember_insert_on_donor.test:23
CREATE TABLE test.t1 (a int primary key);
--#
-- source: suite/group_replication/t/gr_applier_and_shutdown.test:43
call mtr.add_suppression("There was an issue on the primary election process: Could not wait for the execution of local transactions. The member will now leave the group.");
--#
-- source: suite/group_replication/t/gr_applier_and_shutdown.test:45
call mtr.add_suppression("The group replication applier thread has received KILL request.");
--#
-- source: suite/group_replication/t/gr_applier_and_shutdown.test:47
call mtr.add_suppression("Skipping leave operation: member already left the group.");
--#
-- source: suite/group_replication/t/gr_applier_and_shutdown.test:50
call mtr.add_suppression("Error, maximum number of retries exceeded when waiting for the internal server session state to be operating");
--#
-- source: suite/group_replication/t/gr_applier_and_shutdown.test:51
call mtr.add_suppression("Failed to establish an internal server connection to execute plugin operations");
--#
-- source: suite/group_replication/t/gr_applier_and_shutdown.test:78
SET DEBUG_SYNC= "now WAIT_FOR signal.group_replication_wait_for_current_events_execution_fail_applier_add_suspension_packet";
--#
-- source: suite/group_replication/t/gr_applier_channel_reset.test:38
SET SQL_LOG_BIN=0;
--#
-- source: suite/group_replication/t/gr_applier_channel_reset.test:40
SET SQL_LOG_BIN=1;
--#
-- source: suite/group_replication/t/gr_applier_channel_reset.test:80
GRANT REPLICATION_APPLIER, SYSTEM_VARIABLES_ADMIN ON *.* TO 'u1'@'localhost';
--#
-- source: suite/group_replication/t/gr_applier_channel_reset.test:109
call mtr.add_suppression(" Replica SQL for channel 'group_replication_applier': PRIVILEGE_CHECKS_USER for replication channel *");
--#
-- source: suite/group_replication/t/gr_applier_channel_reset.test:110
call mtr.add_suppression("The applier thread execution was aborted. *");
--#
-- source: suite/group_replication/t/gr_applier_channel_reset.test:112
call mtr.add_suppression("Unable to confirm whether the server has left the group or not. *");
--#
-- source: suite/group_replication/t/gr_applier_channel_reset.test:114
call mtr.add_suppression("Unable to initialize the Group Replication applier module.");
--#
-- source: suite/group_replication/t/gr_applier_channel_reset.test:115
call mtr.add_suppression("There was a previous plugin error while the member joined the group. The member will now exit the group.");
--#
-- source: suite/group_replication/t/gr_applier_early_failure.test:112
call mtr.add_suppression("The applier thread execution was aborted. Unable to process more transactions, this member will now leave the group.");
--#
-- source: suite/group_replication/t/gr_applier_early_failure.test:116
call mtr.add_suppression("Unable to confirm whether the server has left the group or not. Check *.*");
--#
-- source: suite/group_replication/t/gr_applier_early_failure.test:118
call mtr.add_suppression("Replica SQL for channel 'group_replication_applier': Could not execute Write_rows event on table");
--#
-- source: suite/group_replication/t/gr_applier_early_failure.test:119
call mtr.add_suppression("Error writing relay log configuration.");
--#
-- source: suite/group_replication/t/gr_applier_early_failure.test:121
call mtr.add_suppression("Replica SQL for channel 'group_replication_applier': Worker [0-9] failed executing transaction*");
--#
-- source: suite/group_replication/t/gr_applier_early_failure.test:122
call mtr.add_suppression("Replica SQL for channel 'group_replication_applier': ... The replica coordinator and worker threads are stopped,*");
--#
-- source: suite/group_replication/t/gr_applier_early_failure.test:123
call mtr.add_suppression("Can't evaluate the group replication applier execution status. Group replication recovery will shutdown to avoid data corruption.");
--#
-- source: suite/group_replication/t/gr_applier_early_failure.test:124
call mtr.add_suppression("Fatal error during the Recovery process of Group Replication. The server will leave the group.");
--#
-- source: suite/group_replication/t/gr_applier_early_failure.test:125
call mtr.add_suppression("It was not possible to identify the group replication applier thread");
--#
-- source: suite/group_replication/t/gr_applier_early_failure.test:126
call mtr.add_suppression("Error on group communication engine start");
--#
-- source: suite/group_replication/t/gr_applier_early_failure.test:127
call mtr.add_suppression("Error reading relay log event for channel 'group_replication_applier': Error purging processed logs");
--#
-- source: suite/group_replication/t/gr_applier_error.test:28
CREATE TABLE t1(i INT PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_applier_initialization.test:29
call mtr.add_suppression("A group replication applier handler, marked *.*");
--#
-- source: suite/group_replication/t/gr_applier_initialization.test:30
call mtr.add_suppression("Cannot start the group replication applier as *.*");
--#
-- source: suite/group_replication/t/gr_applier_initialization.test:31
call mtr.add_suppression("On shutdown there was a timeout on the group replication applier *.*");
--#
-- source: suite/group_replication/t/gr_applier_initialization.test:35
SET @group_replication_components_stop_timeout_save = @@GLOBAL.group_replication_components_stop_timeout;
--#
-- source: suite/group_replication/t/gr_applier_initialization.test:65
STOP GROUP_REPLICATION;
--#
-- source: suite/group_replication/t/gr_applier_initialization.test:72
SET DEBUG_SYNC= "now SIGNAL signal.applier_continue";
--#
-- source: suite/group_replication/t/gr_applier_privileged_user.test:34
CREATE TABLE db1.t1 (c1 INT NOT NULL PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: suite/group_replication/t/gr_applier_privileged_user.test:36
SET @@sql_log_bin = 0;
--#
-- source: suite/group_replication/t/gr_applier_privileged_user.test:37
CALL mtr.add_suppression(".*Replica SQL for channel 'group_replication_applier': INSERT command denied to user 'u1'@'localhost' for table 't1'.*");
--#
-- source: suite/group_replication/t/gr_applier_privileged_user.test:38
CALL mtr.add_suppression(".*Worker .* failed executing transaction .* INSERT command denied to user 'u1'@'localhost' for table 't1'.*");
--#
-- source: suite/group_replication/t/gr_applier_privileged_user.test:39
CALL mtr.add_suppression(".*Plugin group_replication reported: 'The applier thread execution was aborted. Unable to process more transactions, this member will now leave the group.'.*");
--#
-- source: suite/group_replication/t/gr_applier_privileged_user.test:40
CALL mtr.add_suppression(".*Plugin group_replication reported: 'Fatal error during execution on the Applier process of Group Replication. The server will now leave the group.'.*");
--#
-- source: suite/group_replication/t/gr_applier_privileged_user.test:41
CALL mtr.add_suppression(".*Plugin group_replication reported: 'The server was automatically set into read only mode after an error was detected.'.*");
--#
-- source: suite/group_replication/t/gr_applier_privileged_user.test:43
CALL mtr.add_suppression(".*Plugin group_replication reported: 'Skipping leave operation: concurrent attempt to leave the group is on-going.'.*");
--#
-- source: suite/group_replication/t/gr_applier_privileged_user.test:44
CALL mtr.add_suppression(".*The replica coordinator and worker threads are stopped.*");
--#
-- source: suite/group_replication/t/gr_applier_privileged_user.test:45
SET @@sql_log_bin = 1;
--#
-- source: suite/group_replication/t/gr_applier_queue_reset_when_applier_waiting.test:92
call mtr.add_suppression("There was an error when connecting to the donor server.*");
--#
-- source: suite/group_replication/t/gr_applier_queue_reset_when_applier_waiting.test:142
SET DEBUG_SYNC = "now SIGNAL signal.continue";
--#
-- source: suite/group_replication/t/gr_applier_slave_commands.test:77
CHANGE REPLICATION SOURCE TO SOURCE_HOST="localhost", SOURCE_PORT=10 FOR CHANNEL "group_replication_applier";
--#
-- source: suite/group_replication/t/gr_applier_slave_commands.test:82
CHANGE REPLICATION SOURCE TO SOURCE_CONNECTION_AUTO_FAILOVER=1 FOR CHANNEL "group_replication_applier";
--#
-- source: suite/group_replication/t/gr_applier_slave_commands.test:87
CHANGE REPLICATION SOURCE TO PRIVILEGE_CHECKS_USER='user' FOR CHANNEL "group_replication_applier";
--#
-- source: suite/group_replication/t/gr_applier_slave_commands.test:92
START REPLICA IO_THREAD FOR CHANNEL 'group_replication_applier';
--#
-- source: suite/group_replication/t/gr_applier_slave_commands.test:97
STOP REPLICA IO_THREAD FOR CHANNEL 'group_replication_applier';
--#
-- source: suite/group_replication/t/gr_applier_slave_commands.test:107
START REPLICA FOR CHANNEL 'group_replication_applier';
--#
-- source: suite/group_replication/t/gr_applier_slave_commands.test:112
STOP REPLICA FOR CHANNEL 'group_replication_applier';
--#
-- source: suite/group_replication/t/gr_applier_slave_commands.test:117
SHOW REPLICA STATUS FOR CHANNEL 'group_replication_applier';
--#
-- source: suite/group_replication/t/gr_applier_slave_commands.test:122
START REPLICA SQL_THREAD FOR CHANNEL "group_replication_applier";
--#
-- source: suite/group_replication/t/gr_applier_slave_commands.test:127
STOP REPLICA SQL_THREAD FOR CHANNEL "group_replication_applier";
--#
-- source: suite/group_replication/t/gr_applier_slave_commands.test:131
START REPLICA SQL_THREAD UNTIL SQL_BEFORE_GTIDS='11111111-1111-1111-1111-111111111111:1-23' FOR CHANNEL 'group_replication_applier';
--#
-- source: suite/group_replication/t/gr_applier_slave_commands.test:135
START REPLICA SQL_THREAD UNTIL RELAY_LOG_FILE = 'server-relay-log-group_replication_applier.000002', RELAY_LOG_POS = 10000 FOR CHANNEL 'group_replication_applier';
--#
-- source: suite/group_replication/t/gr_applier_slave_commands.test:163
CREATE USER gr_applier_slave_user;
--#
-- source: suite/group_replication/t/gr_applier_slave_commands.test:166
CHANGE REPLICATION SOURCE TO PRIVILEGE_CHECKS_USER='gr_applier_slave_user' FOR CHANNEL "group_replication_applier";
--#
-- source: suite/group_replication/t/gr_applier_slave_commands.test:167
CHANGE REPLICATION SOURCE TO PRIVILEGE_CHECKS_USER=NULL FOR CHANNEL "group_replication_applier";
--#
-- source: suite/group_replication/t/gr_applier_slave_commands.test:170
DROP USER gr_applier_slave_user;
--#
-- source: suite/group_replication/t/gr_applier_thread_error_detection.test:25
call mtr.add_suppression("Replica SQL for channel 'group_replication_applier': Could not execute Write_rows event on table test.t1;*");
--#
-- source: suite/group_replication/t/gr_applier_thread_error_detection.test:27
call mtr.add_suppression("Replica SQL for channel 'group_replication_applier': Worker .* failed executing transaction .*; Could not execute Write_rows event on table test.t1; Duplicate entry '1' for key 't1.PRIMARY'.*");
--#
-- source: suite/group_replication/t/gr_applier_thread_error_detection.test:28
call mtr.add_suppression("Replica SQL for channel 'group_replication_applier': ... The replica coordinator and worker threads are stopped.*");
--#
-- source: suite/group_replication/t/gr_applier_thread_error_detection.test:95
DELETE FROM t1 WHERE c1=1;
--#
-- source: suite/group_replication/t/gr_applier_thread_failure_detection.test:81
call mtr.add_suppression("Replica SQL for channel 'group_replication_applier': Could not execute Write_rows event on table test.t1*.*");
--#
-- source: suite/group_replication/t/gr_applier_thread_failure_detection.test:86
call mtr.add_suppression("Replica SQL for channel 'group_replication_applier': Worker .* failed executing transaction .*");
--#
-- source: suite/group_replication/t/gr_applier_thread_failure_detection.test:87
call mtr.add_suppression("Replica SQL for channel 'group_replication_applier': ... The replica coordinator and worker threads are stopped,.*");
--#
-- source: suite/group_replication/t/gr_async_channel_transaction_retry.test:54
CREATE TABLE t1(c1 INT PRIMARY KEY, c2 INT, INDEX(c2)) ENGINE = InnoDB;
--#
-- source: suite/group_replication/t/gr_async_channel_transaction_retry.test:55
INSERT INTO t1 VALUES
    (1, NULL),
    (2, 2),
    (3, NULL),
    (4, 4),
    (5, NULL),
    (6, 6);
--#
-- source: suite/group_replication/t/gr_async_channel_transaction_retry.test:76
INSERT INTO t1 VALUES(13, 13);
--#
-- source: suite/group_replication/t/gr_auto_increment_start_stop_parallel.test:29
CREATE TABLE t1 (c1 INT NOT NULL PRIMARY KEY AUTO_INCREMENT) ENGINE=InnoDB;
--#
-- source: suite/group_replication/t/gr_autoincrement_parallel_insert.test:18
CREATE TABLE t1 (a INT AUTO_INCREMENT, PRIMARY KEY (a)) engine=innodb;
--#
-- source: suite/group_replication/t/gr_autorejoin_error_during_rejoin.test:39
call mtr.add_suppression("This member could not reach a majority of the members for more than 10 seconds. The member will now leave the group as instructed by the group_replication_unreachable_majority_timeout option");
--#
-- source: suite/group_replication/t/gr_autorejoin_error_during_rejoin.test:44
call mtr.add_suppression("Auto-rejoin procedure attempt*");
--#
-- source: suite/group_replication/t/gr_autorejoin_error_during_rejoin.test:46
call mtr.add_suppression("Replica SQL for channel 'group_replication_applier': Could not execute Update_rows event on table test.t1; Duplicate entry '1' for key 't1.PRIMARY'.*");
--#
-- source: suite/group_replication/t/gr_autorejoin_error_during_rejoin.test:47
call mtr.add_suppression("Replica SQL for channel 'group_replication_applier': Worker .* failed executing transaction .*; Could not execute Update_rows event on table test.t1; Duplicate entry '1' for key 't1.PRIMARY'*");
--#
-- source: suite/group_replication/t/gr_autorejoin_error_during_rejoin.test:51
call mtr.add_suppression("Unable to confirm whether the server has left the group or not. Check performance_schema.replication_group_members to check group membership information.");
--#
-- source: suite/group_replication/t/gr_autorejoin_error_during_rejoin.test:87
UPDATE t1 SET a=1 WHERE a=0;
--#
-- source: suite/group_replication/t/gr_autorejoin_error_during_rejoin.test:99
SET DEBUG_SYNC = "now WAIT_FOR applier_read_blocked";
--#
-- source: suite/group_replication/t/gr_autorejoin_error_during_rejoin.test:120
SET DEBUG_SYNC = "now WAIT_FOR signal.autorejoin_entering_loop";
--#
-- source: suite/group_replication/t/gr_autorejoin_error_during_rejoin.test:164
SET DEBUG_SYNC = "now SIGNAL signal.autorejoin_enter_loop";
--#
-- source: suite/group_replication/t/gr_autorejoin_error_during_rejoin.test:173
SET DEBUG_SYNC = "now SIGNAL resume_applier_read";
--#
-- source: suite/group_replication/t/gr_autorejoin_failure_during_mid_join.test:46
call mtr.add_suppression("Timeout while waiting for a view change event during the leave step before a auto-rejoin attempt.");
--#
-- source: suite/group_replication/t/gr_autorejoin_failure_during_mid_join.test:47
call mtr.add_suppression("Timeout while waiting for a view change event during the auto-rejoin procedure");
--#
-- source: suite/group_replication/t/gr_autorejoin_failure_during_mid_join.test:48
call mtr.add_suppression("Error while sending message in the group replication incremental recovery process.");
--#
-- source: suite/group_replication/t/gr_autorejoin_failure_during_mid_join.test:54
SET @group_replication_autorejoin_tries_saved = @@GLOBAL.group_replication_autorejoin_tries;
--#
-- source: suite/group_replication/t/gr_autorejoin_failure_during_mid_join.test:91
SET DEBUG_SYNC= "now SIGNAL signal.group_replication_autorejoin_allow_join_to_change_state_resume";
--#
-- source: suite/group_replication/t/gr_autorejoin_majority_loss_rejoin_failed_abort.test:41
call mtr.add_suppression("This member could not reach a majority of the members for more than 10 seconds. The member will now leave the group as instructed by the group_replication_unreachable_majority_timeout option.");
--#
-- source: suite/group_replication/t/gr_autorejoin_majority_loss_rejoin_failed_abort.test:45
call mtr.add_suppression("The plugin encountered a critical error and will abort: Could not rejoin the member to the group after");
--#
-- source: suite/group_replication/t/gr_autorejoin_majority_loss_rejoin_failed_offline_mode.test:63
SET @saved_exit_state_action = @@GLOBAL.group_replication_exit_state_action;
--#
-- source: suite/group_replication/t/gr_autorejoin_majority_loss_rejoin_successful.test:138
SET DEBUG_SYNC = "now WAIT_FOR signal.recovery_waiting";
--#
-- source: suite/group_replication/t/gr_autorejoin_majority_loss_rejoin_successful.test:158
SET DEBUG_SYNC = "now SIGNAL signal.recovery_continue";
--#
-- source: suite/group_replication/t/gr_autorejoin_member_expel_rejoin_parallel_group_mode_change.test:45
call mtr.add_suppression("The member configuration is not compatible with the group configuration. Variables such as group_replication_single_primary_mode or group_replication_enforce_update_everywhere_checks.*");
--#
-- source: suite/group_replication/t/gr_autorejoin_member_expel_rejoin_parallel_group_mode_change.test:119
SELECT group_replication_switch_to_single_primary_mode();
--#
-- source: suite/group_replication/t/gr_autorejoin_monitoring_test.test:58
call mtr.add_suppression("\\[GCS\\] read failed");
--#
-- source: suite/group_replication/t/gr_autorejoin_option.test:42
call mtr.add_suppression("\\[GCS\\] The member has left the group but the new view will not be installed*");
--#
-- source: suite/group_replication/t/gr_autorejoin_option.test:185
SELECT * FROM performance_schema.global_status WHERE VARIABLE_NAME LIKE 'Gr\_data\_messages\_sent\_%' OR VARIABLE_NAME LIKE 'Gr\_transactions\_consistency\_%';
--#
-- source: suite/group_replication/t/gr_autorejoin_stop_gr.test:42
call mtr.add_suppression("\\[GCS\\] The member has left the group but the new view will not be installed, probably because it has not been delivered yet.");
--#
-- source: suite/group_replication/t/gr_autorejoin_stop_gr.test:47
call mtr.add_suppression("\\[GCS\\] There is no local IP address matching the one configured for the local node .*");
--#
-- source: suite/group_replication/t/gr_autorejoin_stop_gr.test:48
call mtr.add_suppression("Unable to initialize the group communication engine");
--#
-- source: suite/group_replication/t/gr_autorejoin_while_applier_locked.test:47
CREATE TABLE t1 (c1 INT NOT NULL AUTO_INCREMENT PRIMARY KEY, c2 INT);
--#
-- source: suite/group_replication/t/gr_autorejoin_while_applier_locked.test:72
SET @group_replication_autorejoin_tries_save = @@GLOBAL.group_replication_autorejoin_tries;
--#
-- source: suite/group_replication/t/gr_autorejoin_while_applier_locked.test:84
call mtr.add_suppression('On shutdown there was a timeout on the Group Replication applier termination.');
--#
-- source: suite/group_replication/t/gr_autorejoin_while_applier_locked.test:85
call mtr.add_suppression('Failed to stop the group replication applier thread.');
--#
-- source: suite/group_replication/t/gr_autorejoin_while_applier_locked.test:86
call mtr.add_suppression("Replica SQL for channel 'group_replication_applier': ... The replica coordinator and worker threads are stopped*");
--#
-- source: suite/group_replication/t/gr_autorejoin_while_applier_locked.test:87
call mtr.add_suppression('Member was expelled from the group due to network failures, changing member status to ERROR.');
--#
-- source: suite/group_replication/t/gr_autorejoin_while_applier_locked.test:88
call mtr.add_suppression('The server was automatically set into read only mode after an error was detected.');
--#
-- source: suite/group_replication/t/gr_autorejoin_while_applier_locked.test:89
call mtr.add_suppression('The group_replication_applier channel is still running, most likely it is waiting for a database/table lock*');
--#
-- source: suite/group_replication/t/gr_autorejoin_while_applier_locked.test:90
call mtr.add_suppression('Unable to confirm whether the server has left the group or not.*');
--#
-- source: suite/group_replication/t/gr_autorejoin_while_applier_locked.test:92
CREATE TABLE pid_table(pid_no INT PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_autorejoin_while_applier_locked.test:127
INSERT INTO test.t1 VALUES (1, 1);
--#
-- source: suite/group_replication/t/gr_autorejoin_while_applier_locked.test:128
INSERT INTO test.t1 VALUES (2, 1);
--#
-- source: suite/group_replication/t/gr_autorejoin_while_recovery_locked.test:92
call mtr.add_suppression('On shutdown there was a timeout on the Group Replication recovery module termination. Check the log for more details');
--#
-- source: suite/group_replication/t/gr_autorejoin_while_recovery_locked.test:95
call mtr.add_suppression("Error when stopping the group replication incremental recovery's donor connection");
--#
-- source: suite/group_replication/t/gr_autorejoin_while_recovery_locked.test:96
call mtr.add_suppression('Unable to confirm whether the server has left the group or not. Check performance_schema.replication_group_members to check group membership information.');
--#
-- source: suite/group_replication/t/gr_autorejoin_with_clone_while_recovery_locked.test:294
call mtr.add_suppression("This member will start distributed recovery using clone. It is due to the number of missing transactions being higher than the configured threshold of 1.");
--#
-- source: suite/group_replication/t/gr_autorejoin_with_clone_while_recovery_locked.test:297
call mtr.add_suppression("Applier metadata information for channel '' was found after a clone operation. Relay log recovery will be executed to adjust positions and file information for this new server.*");
--#
-- source: suite/group_replication/t/gr_autorejoin_with_clone_while_recovery_locked.test:298
call mtr.add_suppression("Error during --relay-log-recovery: Could not locate rotate event from the source.");
--#
-- source: suite/group_replication/t/gr_autorejoin_with_clone_while_recovery_locked.test:299
call mtr.add_suppression("Server was not able to find a rotate event from source server to initialize relay log recovery for channel ''. Skipping relay log recovery for the channel.");
--#
-- source: suite/group_replication/t/gr_binlog_checksum_mixed.test:38
SET @binlog_checksum_saved= @@GLOBAL.binlog_checksum;
--#
-- source: suite/group_replication/t/gr_binlog_replay_to_group.test:43
UPDATE t1 SET c1=2 WHERE c1=0;
--#
-- source: suite/group_replication/t/gr_binlog_replay_to_group.test:45
SET GTID_NEXT= 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa:1';
--#
-- source: suite/group_replication/t/gr_binlog_replay_to_group.test:48
SET GTID_NEXT= 'AUTOMATIC';
--#
-- source: suite/group_replication/t/gr_blob.test:32
DROP TABLE IF EXISTS test.t2;
--#
-- source: suite/group_replication/t/gr_blob.test:45
INSERT INTO test.t1 VALUES (NULL, NULL);
--#
-- source: suite/group_replication/t/gr_blob.test:46
INSERT INTO test.t1 VALUES (NULL, repeat('a',1*1024));
--#
-- source: suite/group_replication/t/gr_blob.test:47
INSERT INTO test.t1 VALUES (NULL, repeat('b',16*1024));
--#
-- source: suite/group_replication/t/gr_blob.test:52
SELECT LENGTH(data) FROM test.t1 WHERE c1 = 1;
--#
-- source: suite/group_replication/t/gr_blob.test:53
SELECT LENGTH(data) FROM test.t1 WHERE c1 = 8;
--#
-- source: suite/group_replication/t/gr_blob.test:54
SELECT LENGTH(data) FROM test.t1 WHERE c1 = 15;
--#
-- source: suite/group_replication/t/gr_blob.test:68
UPDATE test.t1 set data=repeat('a',18*1024) where c1 = 1;
--#
-- source: suite/group_replication/t/gr_blob.test:69
UPDATE t1 set data=repeat('c',17*1024) where c1 = 8;
--#
-- source: suite/group_replication/t/gr_blob.test:97
set @x0 = '01234567012345670123456701234567';
--#
-- source: suite/group_replication/t/gr_blob.test:98
set @x0 = concat(@x0,@x0,@x0,@x0,@x0,@x0,@x0,@x0);
--#
-- source: suite/group_replication/t/gr_blob.test:101
set @b1 = 'b1';
--#
-- source: suite/group_replication/t/gr_blob.test:102
set @b1 = concat(@b1,@b1,@b1,@b1,@b1,@b1,@b1,@b1,@b1,@b1);
--#
-- source: suite/group_replication/t/gr_blob.test:105
set @b1 = concat(@b1,@x0);
--#
-- source: suite/group_replication/t/gr_blob.test:108
set @d1 = 'dd1';
--#
-- source: suite/group_replication/t/gr_blob.test:109
set @d1 = concat(@d1,@d1,@d1,@d1,@d1,@d1,@d1,@d1,@d1,@d1);
--#
-- source: suite/group_replication/t/gr_blob.test:114
set @b2 = 'b2';
--#
-- source: suite/group_replication/t/gr_blob.test:115
set @b2 = concat(@b2,@b2,@b2,@b2,@b2,@b2,@b2,@b2,@b2,@b2);
--#
-- source: suite/group_replication/t/gr_blob.test:121
set @d2 = 'dd2';
--#
-- source: suite/group_replication/t/gr_blob.test:122
set @d2 = concat(@d2,@d2,@d2,@d2,@d2,@d2,@d2,@d2,@d2,@d2);
--#
-- source: suite/group_replication/t/gr_blob.test:130
INSERT INTO test.t2 VALUES(1,@b1,111,@d1);
--#
-- source: suite/group_replication/t/gr_blob.test:131
INSERT INTO test.t2 VALUES(2,@b2,222,@d2);
--#
-- source: suite/group_replication/t/gr_blob.test:136
SELECT c1, LENGTH(c2), SUBSTR(c2,1+2*900,2), LENGTH(c4), SUBSTR(c4,1+3*900,3)
FROM test.t2 WHERE c1=1;
--#
-- source: suite/group_replication/t/gr_blob.test:138
SELECT c1, LENGTH(c2), SUBSTR(c2,1+2*900,2), LENGTH(c4), SUBSTR(c4,1+3*900,3)
FROM test.t2 WHERE c1=2;
--#
-- source: suite/group_replication/t/gr_blob.test:155
UPDATE test.t2 SET c2=@b2, c4=@d2 WHERE c1=1;
--#
-- source: suite/group_replication/t/gr_blob.test:156
UPDATE test.t2 SET c2=@b1, c4=@d1 WHERE c1=2;
--#
-- source: suite/group_replication/t/gr_blocked_start_gr_killed.test:42
CALL mtr.add_suppression("Error writing file.*(errno: 28 - No space left on device)");
--#
-- source: suite/group_replication/t/gr_blocked_start_gr_killed.test:43
CALL mtr.add_suppression("Disk is full writing.*(OS errno 28 - No space left on device)");
--#
-- source: suite/group_replication/t/gr_blocked_start_gr_killed.test:44
CALL mtr.add_suppression("Retry in 60 secs. Message reprinted in 600 secs");
--#
-- source: suite/group_replication/t/gr_blocked_start_gr_killed.test:45
CALL mtr.add_suppression("Unblocking the group replication thread waiting for applier to start, as the start group replication was killed");
--#
-- source: suite/group_replication/t/gr_blocked_start_gr_killed.test:46
CALL mtr.add_suppression("Unable to initialize the Group Replication applier module.");
--#
-- source: suite/group_replication/t/gr_blocked_start_gr_killed.test:47
CALL mtr.add_suppression("MYSQL_BIN_LOG::open failed to sync the index file.");
--#
-- source: suite/group_replication/t/gr_blocked_start_gr_killed.test:48
CALL mtr.add_suppression("Failed in open_log.*called from Relay_log_info::rli_init_info");
--#
-- source: suite/group_replication/t/gr_blocked_start_gr_killed.test:49
CALL mtr.add_suppression("Failed to setup the group replication applier thread.");
--#
-- source: suite/group_replication/t/gr_blocked_start_gr_killed.test:52
CALL mtr.add_suppression("Unable to confirm whether the server has left the group or not. Check performance_schema.replication_group_members to check group membership information.");
--#
-- source: suite/group_replication/t/gr_blocked_view_change_invalid_arg.test:88
call mtr.add_suppression("The peer is trying to set up a configuration where there are members that don't belong to the current view.");
--#
-- source: suite/group_replication/t/gr_blocked_view_change_invalid_arg.test:89
call mtr.add_suppression("Error setting group_replication_force_members value '127.0.0.1:10000' on group communication interfaces");
--#
-- source: suite/group_replication/t/gr_blocked_view_change_invalid_arg.test:90
call mtr.add_suppression("Timeout while waiting for the group communication engine to exit!");
--#
-- source: suite/group_replication/t/gr_blocked_view_change_invalid_arg.test:91
call mtr.add_suppression("The member has failed to gracefully leave the group.");
--#
-- source: suite/group_replication/t/gr_certification_data_gc_psi_memory.test:31
SELECT * FROM performance_schema.setup_instruments WHERE NAME LIKE 'memory/group_rpl/certification_data_gc';
--#
-- source: suite/group_replication/t/gr_certification_data_gc_psi_memory.test:35
SELECT EVENT_NAME FROM performance_schema.memory_summary_global_by_event_name WHERE EVENT_NAME LIKE 'memory/group_rpl/certification_data_gc';
--#
-- source: suite/group_replication/t/gr_certification_data_gc_psi_memory.test:66
SELECT EVENT_NAME, CURRENT_NUMBER_OF_BYTES_USED FROM performance_schema.memory_summary_global_by_event_name WHERE EVENT_NAME LIKE 'memory/group_rpl/certification_data_gc';
--#
-- source: suite/group_replication/t/gr_certification_data_psi_memory.test:34
SELECT * FROM performance_schema.setup_instruments WHERE NAME LIKE 'memory/group_rpl/certification_data';
--#
-- source: suite/group_replication/t/gr_certification_data_psi_memory.test:38
SELECT EVENT_NAME FROM performance_schema.memory_summary_global_by_event_name WHERE EVENT_NAME LIKE 'memory/group_rpl/certification_data';
--#
-- source: suite/group_replication/t/gr_certification_data_psi_memory.test:55
SET DEBUG_SYNC= "now WAIT_FOR signal.group_replication_certification_handler_set_transaction_context_reached";
--#
-- source: suite/group_replication/t/gr_certification_data_psi_memory.test:63
SET DEBUG_SYNC= "now SIGNAL signal.group_replication_certification_handler_set_transaction_context_continue";
--#
-- source: suite/group_replication/t/gr_certification_data_psi_memory.test:64
SET DEBUG_SYNC= "now WAIT_FOR signal.group_replication_certification_handler_reset_transaction_context_reached";
--#
-- source: suite/group_replication/t/gr_certification_data_psi_memory.test:71
SET DEBUG_SYNC= "now SIGNAL signal.group_replication_certification_handler_reset_transaction_context_continue";
--#
-- source: suite/group_replication/t/gr_certification_data_psi_memory.test:96
SELECT EVENT_NAME, CURRENT_NUMBER_OF_BYTES_USED FROM performance_schema.memory_summary_global_by_event_name WHERE EVENT_NAME LIKE 'memory/group_rpl/certification_data';
--#
-- source: suite/group_replication/t/gr_certification_info_psi_memory.test:32
SELECT * FROM performance_schema.setup_instruments WHERE NAME LIKE 'memory/group_rpl/certification_info';
--#
-- source: suite/group_replication/t/gr_certification_info_psi_memory.test:36
SELECT EVENT_NAME FROM performance_schema.memory_summary_global_by_event_name WHERE EVENT_NAME LIKE 'memory/group_rpl/certification_info';
--#
-- source: suite/group_replication/t/gr_certification_info_psi_memory.test:52
SET DEBUG_SYNC= "now WAIT_FOR signal.group_replication_certifier_after_add_item_reached";
--#
-- source: suite/group_replication/t/gr_certification_info_psi_memory.test:59
SET DEBUG_SYNC= "now SIGNAL signal.group_replication_certifier_after_add_item_continue";
--#
-- source: suite/group_replication/t/gr_certification_info_psi_memory.test:83
SELECT EVENT_NAME, CURRENT_NUMBER_OF_BYTES_USED FROM performance_schema.memory_summary_global_by_event_name WHERE EVENT_NAME LIKE 'memory/group_rpl/certification_info';
--#
-- source: suite/group_replication/t/gr_certifier_garbage_collection.test:83
UPDATE t1 SET c1=2 WHERE c1=1;
--#
-- source: suite/group_replication/t/gr_certifier_garbage_collection.test:175
UPDATE t1 SET c1=3 WHERE c1=2;
--#
-- source: suite/group_replication/t/gr_certifier_garbage_collection2.test:55
UPDATE t1 SET b=10 WHERE a=1;
--#
-- source: suite/group_replication/t/gr_certifier_garbage_collection2.test:73
UPDATE t1 SET b=20 WHERE a=1;
--#
-- source: suite/group_replication/t/gr_certifier_garbage_collection2.test:85
SET DEBUG_SYNC='now SIGNAL waiting';
--#
-- source: suite/group_replication/t/gr_certifier_garbage_collection2.test:118
SET DEBUG_SYNC='now SIGNAL continue_apply';
--#
-- source: suite/group_replication/t/gr_certifier_garbage_collection_counter_overflow.test:47
CREATE TABLE t1 (c1 INT NOT NULL PRIMARY KEY, c2 INT UNIQUE KEY NOT NULL, c3 INT UNIQUE KEY NOT NULL);
--#
-- source: suite/group_replication/t/gr_certifier_garbage_collection_counter_overflow.test:105
INSERT INTO t1 VALUES (1001, 1001, 1001);
--#
-- source: suite/group_replication/t/gr_certifier_garbage_collection_with_clone.test:112
SET DEBUG_SYNC = 'now WAIT_FOR gr_clone_paused';
--#
-- source: suite/group_replication/t/gr_certifier_garbage_collection_with_clone.test:218
SET DEBUG_SYNC = 'now SIGNAL gr_clone_continue';
--#
-- source: suite/group_replication/t/gr_certifier_garbage_collection_with_clone.test:322
call mtr.add_suppression("Internal query: CLONE INSTANCE FROM 'root'@'127.0.0.1':.* Error number: 3862");
--#
-- source: suite/group_replication/t/gr_certifier_garbage_collection_with_clone.test:323
call mtr.add_suppression("There was an issue when cloning from another server: Error number: 3862 Error message: Clone Donor Error: 1524 : Plugin 'clone' is not loaded.");
--#
-- source: suite/group_replication/t/gr_change_master_not_replicated.test:26
CREATE USER 'manish'@'%' IDENTIFIED BY 'rpl';
--#
-- source: suite/group_replication/t/gr_change_master_not_replicated.test:27
GRANT REPLICATION SLAVE ON *.* TO 'manish'@'%';
--#
-- source: suite/group_replication/t/gr_change_master_not_replicated.test:28
GRANT GROUP_REPLICATION_STREAM ON *.* TO 'manish'@'%';
--#
-- source: suite/group_replication/t/gr_change_master_not_replicated.test:33
CHANGE REPLICATION SOURCE TO SOURCE_USER='manish', SOURCE_PASSWORD='rpl' FOR CHANNEL 'group_replication_recovery';
--#
-- source: suite/group_replication/t/gr_change_master_not_replicated.test:89
DROP USER manish;
--#
-- source: suite/group_replication/t/gr_change_member_actions_during_stop.test:43
SET DEBUG_SYNC= "now WAIT_FOR signal.reached_plugin_gr_stop_after_holding_plugin_running_lock";
--#
-- source: suite/group_replication/t/gr_change_member_actions_during_stop.test:70
SET DEBUG_SYNC= "now SIGNAL signal.resume_plugin_gr_stop_after_holding_plugin_running_lock";
--#
-- source: suite/group_replication/t/gr_change_option_during_pfs.test:46
SET DEBUG_SYNC= "now WAIT_FOR signal.reached_get_group_member_stats_plugin_running_lock_acquired";
--#
-- source: suite/group_replication/t/gr_change_option_during_pfs.test:54
SET @group_replication_member_weight_saved= @@GLOBAL.group_replication_member_weight;
--#
-- source: suite/group_replication/t/gr_change_option_during_pfs.test:67
SET DEBUG_SYNC= "now SIGNAL signal.resume_get_group_member_stats_plugin_running_lock_acquired";
--#
-- source: suite/group_replication/t/gr_check_count_tx_remote_applier_queue_2.test:39
CREATE TABLE test.t1 (c1 INT NOT NULL PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_check_count_tx_remote_applier_queue_2.test:71
SET DEBUG_SYNC = "now WAIT_FOR signal.recovery_thread_wait_before_wait_for_applier_module_recovery";
--#
-- source: suite/group_replication/t/gr_check_count_tx_remote_applier_queue_2.test:84
INSERT INTO test.t1 VALUES (2);
--#
-- source: suite/group_replication/t/gr_check_count_tx_remote_applier_queue_2.test:137
SET DEBUG_SYNC= "now SIGNAL signal.recovery_thread_resume_before_wait_for_applier_module_recovery";
--#
-- source: suite/group_replication/t/gr_check_stage_values_correctness.test:25
CREATE TABLE test.t1 (a INT PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_check_stage_values_correctness.test:73
INSERT INTO test.t1 values (1);
--#
-- source: suite/group_replication/t/gr_check_stage_values_correctness.test:77
SET @debug_save_2= @@GLOBAL.DEBUG;
--#
-- source: suite/group_replication/t/gr_check_stage_values_correctness.test:113
SET DEBUG_SYNC= "now SIGNAL signal.recovery_continue";
--#
-- source: suite/group_replication/t/gr_check_stage_values_correctness.test:151
SET DEBUG_SYNC= "now SIGNAL signal.recovery_end_end";
--#
-- source: suite/group_replication/t/gr_clone_applier_reset.test:125
call mtr.add_suppression("Clone removing all user data for provisioning: *");
--#
-- source: suite/group_replication/t/gr_clone_applier_stop.test:101
SET DEBUG_SYNC = 'now SIGNAL applier_stopped';
--#
-- source: suite/group_replication/t/gr_clone_applier_stop.test:198
INSERT INTO t1 values (6);
--#
-- source: suite/group_replication/t/gr_clone_applier_stop.test:219
SET DEBUG_SYNC = 'now WAIT_FOR signal.run_clone_query_waiting';
--#
-- source: suite/group_replication/t/gr_clone_applier_stop.test:231
SET DEBUG_SYNC = 'now SIGNAL signal.run_clone_query_continue';
--#
-- source: suite/group_replication/t/gr_clone_applier_stop.test:276
call mtr.add_suppression("Replica SQL for channel 'group_replication_applier': Relay log read failure: *.*");
--#
-- source: suite/group_replication/t/gr_clone_applier_stop.test:277
call mtr.add_suppression("The applier thread execution was aborted. *.*");
--#
-- source: suite/group_replication/t/gr_clone_applier_stop.test:278
call mtr.add_suppression("Error running query, replica SQL thread aborted. *");
--#
-- source: suite/group_replication/t/gr_clone_applier_stop.test:288
call mtr.add_suppression("Internal query: CLONE INSTANCE FROM *");
--#
-- source: suite/group_replication/t/gr_clone_applier_stop.test:289
call mtr.add_suppression("There was an issue when cloning from another server: *");
--#
-- source: suite/group_replication/t/gr_clone_applier_stop.test:290
call mtr.add_suppression("Due to some issue on the previous step distributed recovery is now executing: Incremental Recovery.");
--#
-- source: suite/group_replication/t/gr_clone_applier_stop.test:291
call mtr.add_suppression("Timeout while waiting for the group communication engine to be ready!");
--#
-- source: suite/group_replication/t/gr_clone_applier_stop.test:292
call mtr.add_suppression("The group communication engine is not ready for the member to join. .*");
--#
-- source: suite/group_replication/t/gr_clone_applier_stop.test:293
call mtr.add_suppression("The member was unable to join the group.*");
--#
-- source: suite/group_replication/t/gr_clone_applier_stop.test:294
call mtr.add_suppression("There was an issue when configuring the remote cloning process: The plugin was not able to stop the group_replication_applier channel.");
--#
-- source: suite/group_replication/t/gr_clone_from_unsupported_version.test:79
SET @gr_recovery_retry_count_save = @@GLOBAL.group_replication_recovery_retry_count;
--#
-- source: suite/group_replication/t/gr_clone_from_unsupported_version.test:81
SET @gr_clone_threshold_save= @@GLOBAL.group_replication_clone_threshold;
--#
-- source: suite/group_replication/t/gr_clone_from_unsupported_version.test:102
call mtr.add_suppression("Cannot replicate to server with server_uuid*");
--#
-- source: suite/group_replication/t/gr_clone_from_unsupported_version.test:118
call mtr.add_suppression("Member version is read compatible with the group.");
--#
-- source: suite/group_replication/t/gr_clone_from_unsupported_version.test:119
call mtr.add_suppression("Error reading packet from server for channel 'group_replication_recovery'*");
--#
-- source: suite/group_replication/t/gr_clone_from_unsupported_version.test:120
call mtr.add_suppression("Replica I/O for channel 'group_replication_recovery': Got fatal error 1236*");
--#
-- source: suite/group_replication/t/gr_clone_from_unsupported_version.test:121
call mtr.add_suppression("Error while starting the group replication incremental recovery receiver/applier threads");
--#
-- source: suite/group_replication/t/gr_clone_from_unsupported_version.test:122
call mtr.add_suppression("Fatal error during the incremental recovery process of Group Replication. The server will leave the group.");
--#
-- source: suite/group_replication/t/gr_clone_from_unsupported_version.test:126
call mtr.add_suppression("Maximum number of retries when trying to connect to a donor reached. Aborting group replication incremental recovery.");
--#
-- source: suite/group_replication/t/gr_clone_integration_basics.test:94
CREATE TABLE t2 (c1 INT NOT NULL PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: suite/group_replication/t/gr_clone_integration_basics.test:175
call mtr.add_suppression(".*This member has more executed transactions *.*");
--#
-- source: suite/group_replication/t/gr_clone_integration_basics.test:176
call mtr.add_suppression(".*The member contains transactions not present *.*");
--#
-- source: suite/group_replication/t/gr_clone_integration_clone_not_installed.test:98
call mtr.add_suppression("There was an issue when configuring the remote cloning process: The clone plugin is not present or active*");
