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
-- source: t/histogram_equi_height.test:93
EXPLAIN SELECT * FROM tbl_varchar WHERE "lorem ipsum" != col1;
--#
-- source: t/histogram_equi_height.test:94
EXPLAIN SELECT * FROM tbl_varchar WHERE col1 <> "lorem ipsum";
--#
-- source: t/histogram_equi_height.test:95
EXPLAIN SELECT * FROM tbl_varchar WHERE "lorem ipsum" <> col1;
--#
-- source: t/histogram_equi_height.test:99
EXPLAIN SELECT * FROM tbl_varchar WHERE col1 = "sierra";
--#
-- source: t/histogram_equi_height.test:100
EXPLAIN SELECT * FROM tbl_varchar WHERE "sierra" = col1;
--#
-- source: t/histogram_equi_height.test:103
EXPLAIN SELECT * FROM tbl_varchar WHERE col1 IS NULL;
--#
-- source: t/histogram_equi_height.test:106
EXPLAIN SELECT * FROM tbl_varchar WHERE col1 IS NOT NULL;
--#
-- source: t/histogram_equi_height.test:109
EXPLAIN SELECT * FROM tbl_varchar WHERE col1 BETWEEN "a" AND "b";
--#
-- source: t/histogram_equi_height.test:112
EXPLAIN SELECT * FROM tbl_varchar WHERE col1 NOT BETWEEN "a" AND "b";
--#
-- source: t/histogram_equi_height.test:120
DROP TABLE tbl_varchar;
--#
-- source: t/histogram_equi_height.test:123
INSERT INTO tbl_varchar VALUES

  ("abcdefghijklmnopqrstuvwxyzabcdefghijklmnop"),
  ("abcdefghijklmnopqrstuvwxyzabcdefghijklmnoq"),
  ("abcdefghijklmnopqrstuvwxyzabcdefghijklmnor"),
  ("abcdefghijklmnopqrstuvwxyzabcdefghijklmnos"),
  ("abcdefghijklmnopqrstuvwxyzabcdefghijklmnopp"),
  ("abcdefghijklmnopqrstuvwxyzabcdefghijklmnopq"),
  ("abcdefghijklmnopqrstuvwxyzabcdefghijklmnoss"),
  ("abcdefghijklmnopqrstuvwxyzabcdefghijklmnost");
--#
-- source: t/histogram_equi_height.test:137
EXPLAIN SELECT * FROM tbl_varchar WHERE col1 < "abcdefghijklmnopqrstuvwxyzabcdefghijklmnos";
--#
-- source: t/histogram_equi_height.test:140
EXPLAIN SELECT * FROM tbl_varchar WHERE col1 < "abcdefghijklmnopqrstuvwxyzabcdefghijklmnopr";
--#
-- source: t/histogram_equi_height.test:147
CREATE TABLE tbl_double (col1 DOUBLE);
--#
-- source: t/histogram_equi_height.test:148
INSERT INTO tbl_double VALUES (-1.1), (0.0), (1.1), (2.2), (3.3), (4.4), (5.5), (6.6), (NULL), (NULL);
--#
-- source: t/histogram_equi_height.test:153
EXPLAIN SELECT * FROM tbl_double WHERE col1 > 0.0e0;
--#
-- source: t/histogram_equi_height.test:154
EXPLAIN SELECT * FROM tbl_double WHERE 0.0e0 < col1;
--#
-- source: t/histogram_equi_height.test:157
EXPLAIN SELECT * FROM tbl_double WHERE col1 > 6.6e0;
--#
-- source: t/histogram_equi_height.test:158
EXPLAIN SELECT * FROM tbl_double WHERE 6.6e0 < col1;
--#
-- source: t/histogram_equi_height.test:161
EXPLAIN SELECT * FROM tbl_double WHERE col1 < 100.0;
--#
-- source: t/histogram_equi_height.test:162
EXPLAIN SELECT * FROM tbl_double WHERE 100.0 > col1;
--#
-- source: t/histogram_equi_height.test:165
EXPLAIN SELECT * FROM tbl_double WHERE col1 >= 3.3e0;
--#
-- source: t/histogram_equi_height.test:166
EXPLAIN SELECT * FROM tbl_double WHERE 3.3e0 <= col1;
--#
-- source: t/histogram_equi_height.test:169
EXPLAIN SELECT * FROM tbl_double WHERE col1 >= -2.0e0;
--#
-- source: t/histogram_equi_height.test:170
EXPLAIN SELECT * FROM tbl_double WHERE -2.0e0 <= col1;
--#
-- source: t/histogram_equi_height.test:173
EXPLAIN SELECT * FROM tbl_double WHERE col1 != 0.0e0;
--#
-- source: t/histogram_equi_height.test:174
EXPLAIN SELECT * FROM tbl_double WHERE 0.0e0 != col1;
--#
-- source: t/histogram_equi_height.test:175
EXPLAIN SELECT * FROM tbl_double WHERE col1 <> 0.0e0;
--#
-- source: t/histogram_equi_height.test:176
EXPLAIN SELECT * FROM tbl_double WHERE 0.0e0 <> col1;
--#
-- source: t/histogram_equi_height.test:180
EXPLAIN SELECT * FROM tbl_double WHERE col1 = 100.0;
--#
-- source: t/histogram_equi_height.test:181
EXPLAIN SELECT * FROM tbl_double WHERE 100.0 = col1;
--#
-- source: t/histogram_equi_height.test:184
EXPLAIN SELECT * FROM tbl_double WHERE col1 IS NULL;
--#
-- source: t/histogram_equi_height.test:187
EXPLAIN SELECT * FROM tbl_double WHERE col1 IS NOT NULL;
--#
-- source: t/histogram_equi_height.test:190
EXPLAIN SELECT * FROM tbl_double WHERE col1 BETWEEN 1.1e0 AND 3.3e0;
--#
-- source: t/histogram_equi_height.test:193
EXPLAIN SELECT * FROM tbl_double WHERE col1 NOT BETWEEN 1.1e0 AND 3.3e0;
--#
-- source: t/histogram_equi_height.test:196
EXPLAIN SELECT * FROM tbl_double WHERE col1 IN (-1.1e0, 0.0e0, 1.1e0, 2.2e0);
--#
-- source: t/histogram_equi_height.test:199
EXPLAIN SELECT * FROM tbl_double WHERE col1 NOT IN (-1.1e0, 0.0e0, 1.1e0, 2.2e0);
--#
-- source: t/histogram_equi_height.test:201
DROP TABLE tbl_double;
--#
-- source: t/histogram_equi_height.test:207
CREATE TABLE tbl_time (col1 TIME);
--#
-- source: t/histogram_equi_height.test:208
INSERT INTO tbl_time VALUES
  ("-01:00:00"), ("00:00:00"), ("00:00:01"), ("00:01:00"), ("01:00:00"),
  ("01:01:00"), ("02:00:00"), ("03:00:00"), (NULL), (NULL);
--#
-- source: t/histogram_equi_height.test:215
EXPLAIN SELECT * FROM tbl_time WHERE col1 > "00:00:00";
--#
-- source: t/histogram_equi_height.test:216
EXPLAIN SELECT * FROM tbl_time WHERE "00:00:00" < col1;
--#
-- source: t/histogram_equi_height.test:219
EXPLAIN SELECT * FROM tbl_time WHERE col1 > "03:00:00";
--#
-- source: t/histogram_equi_height.test:220
EXPLAIN SELECT * FROM tbl_time WHERE "03:00:00" < col1;
--#
-- source: t/histogram_equi_height.test:223
EXPLAIN SELECT * FROM tbl_time WHERE col1 < "10:00:00";
--#
-- source: t/histogram_equi_height.test:224
EXPLAIN SELECT * FROM tbl_time WHERE "10:00:00" > col1;
--#
-- source: t/histogram_equi_height.test:227
EXPLAIN SELECT * FROM tbl_time WHERE col1 >= "00:00:01";
--#
-- source: t/histogram_equi_height.test:228
EXPLAIN SELECT * FROM tbl_time WHERE "00:00:01" <= col1;
--#
-- source: t/histogram_equi_height.test:231
EXPLAIN SELECT * FROM tbl_time WHERE col1 >= "-01:00:00";
--#
-- source: t/histogram_equi_height.test:232
EXPLAIN SELECT * FROM tbl_time WHERE "-01:00:00" <= col1;
--#
-- source: t/histogram_equi_height.test:235
EXPLAIN SELECT * FROM tbl_time WHERE col1 != "01:01:00";
--#
-- source: t/histogram_equi_height.test:236
EXPLAIN SELECT * FROM tbl_time WHERE "01:01:00" != col1;
--#
-- source: t/histogram_equi_height.test:237
EXPLAIN SELECT * FROM tbl_time WHERE col1 <> "01:01:00";
--#
-- source: t/histogram_equi_height.test:238
EXPLAIN SELECT * FROM tbl_time WHERE "01:01:00" <> col1;
--#
-- source: t/histogram_equi_height.test:242
EXPLAIN SELECT * FROM tbl_time WHERE col1 = "10:00:00";
--#
-- source: t/histogram_equi_height.test:243
EXPLAIN SELECT * FROM tbl_time WHERE "10:00:00" = col1;
--#
-- source: t/histogram_equi_height.test:246
EXPLAIN SELECT * FROM tbl_time WHERE col1 IS NULL;
--#
-- source: t/histogram_equi_height.test:249
EXPLAIN SELECT * FROM tbl_time WHERE col1 IS NOT NULL;
--#
-- source: t/histogram_equi_height.test:254
EXPLAIN SELECT * FROM tbl_time WHERE col1 BETWEEN "00:00:01" AND "02:00:00";
--#
-- source: t/histogram_equi_height.test:259
EXPLAIN SELECT * FROM tbl_time WHERE col1 NOT BETWEEN "00:00:01" AND "02:00:00";
--#
-- source: t/histogram_equi_height.test:262
EXPLAIN SELECT * FROM tbl_time WHERE col1 IN ("-01:00:00", "00:00:00", "03:00:00");
--#
-- source: t/histogram_equi_height.test:265
EXPLAIN SELECT * FROM tbl_time WHERE col1 NOT IN ("-01:00:00", "00:00:00", "03:00:00");
--#
-- source: t/histogram_equi_height.test:267
DROP TABLE tbl_time;
--#
-- source: t/histogram_equi_height.test:269
CREATE TABLE tbl_time (col1 TIME(6));
--#
-- source: t/histogram_equi_height.test:270
INSERT INTO tbl_time VALUES
  ("00:00:00.000000"), ("00:00:00.000001"), ("00:00:00.000002"),
  ("00:00:00.000003"), ("00:00:00.000004"), ("00:00:00.000005");
--#
-- source: t/histogram_equi_height.test:276
EXPLAIN SELECT * FROM tbl_time WHERE col1 < "00:00:00.000004";
--#
-- source: t/histogram_equi_height.test:283
CREATE TABLE tbl_date (col1 DATE);
--#
-- source: t/histogram_equi_height.test:284
INSERT INTO tbl_date VALUES
  ("1000-01-01"), ("9999-12-30"), ("2017-01-01"), ("2017-01-02"), ("2017-02-01"),
  ("2018-01-01"), ("2019-01-01"), ("3019-01-01"), (NULL), (NULL);
--#
-- source: t/histogram_equi_height.test:291
EXPLAIN SELECT * FROM tbl_date WHERE col1 > "2017-01-02";
--#
-- source: t/histogram_equi_height.test:292
EXPLAIN SELECT * FROM tbl_date WHERE "2017-01-02" < col1;
--#
-- source: t/histogram_equi_height.test:295
EXPLAIN SELECT * FROM tbl_date WHERE col1 > "9999-12-31";
--#
-- source: t/histogram_equi_height.test:296
EXPLAIN SELECT * FROM tbl_date WHERE "9999-12-31" < col1;
--#
-- source: t/histogram_equi_height.test:299
EXPLAIN SELECT * FROM tbl_date WHERE col1 < "9999-12-31";
--#
-- source: t/histogram_equi_height.test:300
EXPLAIN SELECT * FROM tbl_date WHERE "9999-12-31" > col1;
--#
-- source: t/histogram_equi_height.test:303
EXPLAIN SELECT * FROM tbl_date WHERE col1 >= "2018-01-01";
--#
-- source: t/histogram_equi_height.test:304
EXPLAIN SELECT * FROM tbl_date WHERE "2018-01-01" <= col1;
--#
-- source: t/histogram_equi_height.test:307
EXPLAIN SELECT * FROM tbl_date WHERE col1 >= "1000-01-01";
--#
-- source: t/histogram_equi_height.test:308
EXPLAIN SELECT * FROM tbl_date WHERE "1000-01-01" <= col1;
--#
-- source: t/histogram_equi_height.test:311
EXPLAIN SELECT * FROM tbl_date WHERE col1 != "2017-01-02";
--#
-- source: t/histogram_equi_height.test:312
EXPLAIN SELECT * FROM tbl_date WHERE "2017-01-02" != col1;
--#
-- source: t/histogram_equi_height.test:313
EXPLAIN SELECT * FROM tbl_date WHERE col1 <> "2017-01-02";
--#
-- source: t/histogram_equi_height.test:314
EXPLAIN SELECT * FROM tbl_date WHERE "2017-01-02" <> col1;
--#
-- source: t/histogram_equi_height.test:318
EXPLAIN SELECT * FROM tbl_date WHERE col1 = "9999-12-31";
--#
-- source: t/histogram_equi_height.test:319
EXPLAIN SELECT * FROM tbl_date WHERE "9999-12-31" = col1;
--#
-- source: t/histogram_equi_height.test:322
EXPLAIN SELECT * FROM tbl_date WHERE col1 IS NULL;
--#
-- source: t/histogram_equi_height.test:325
EXPLAIN SELECT * FROM tbl_date WHERE col1 IS NOT NULL;
--#
-- source: t/histogram_equi_height.test:330
EXPLAIN SELECT * FROM tbl_date WHERE col1 BETWEEN "2017-01-01" AND "3019-01-01";
--#
-- source: t/histogram_equi_height.test:335
EXPLAIN SELECT * FROM tbl_date WHERE col1 NOT BETWEEN "2017-01-01" AND "3019-01-01";
--#
-- source: t/histogram_equi_height.test:338
EXPLAIN SELECT * FROM tbl_date WHERE col1 IN ("1000-01-01", "2017-01-02", "2018-01-01");
--#
-- source: t/histogram_equi_height.test:341
EXPLAIN SELECT * FROM tbl_date WHERE col1 NOT IN ("1000-01-01", "2017-01-02", "2018-01-01");
--#
-- source: t/histogram_equi_height.test:343
DROP TABLE tbl_date;
--#
-- source: t/histogram_equi_height.test:349
CREATE TABLE tbl_datetime (col1 DATETIME(6));
--#
-- source: t/histogram_equi_height.test:350
INSERT INTO tbl_datetime VALUES
  ("1000-01-01 00:00:00"), ("9999-12-31 23:59:59.999998"),
  ("2017-01-01 00:00:00"), ("2017-01-01 00:00:00.000001"),
  ("2017-02-01 00:00:00"), ("2018-01-01 00:00:00.999999"),
  ("2018-01-01 00:00:01"), ("3019-01-01 10:10:10.101010"), (NULL), (NULL);
--#
-- source: t/histogram_equi_height.test:359
EXPLAIN SELECT * FROM tbl_datetime WHERE col1 > "2018-01-01 00:00:00";
--#
-- source: t/histogram_equi_height.test:360
EXPLAIN SELECT * FROM tbl_datetime WHERE "2018-01-01 00:00:00" < col1;
--#
-- source: t/histogram_equi_height.test:363
EXPLAIN SELECT * FROM tbl_datetime WHERE col1 > "9999-12-31 23:59:59.999999";
--#
-- source: t/histogram_equi_height.test:364
EXPLAIN SELECT * FROM tbl_datetime WHERE "9999-12-31 23:59:59.999999" < col1;
--#
-- source: t/histogram_equi_height.test:367
EXPLAIN SELECT * FROM tbl_datetime WHERE col1 < "9999-12-31 23:59:59.999999";
--#
-- source: t/histogram_equi_height.test:368
EXPLAIN SELECT * FROM tbl_datetime WHERE "9999-12-31 23:59:59.999999" > col1;
--#
-- source: t/histogram_equi_height.test:371
EXPLAIN SELECT * FROM tbl_datetime WHERE col1 >= "2018-01-01 00:00:00.999999";
--#
-- source: t/histogram_equi_height.test:372
EXPLAIN SELECT * FROM tbl_datetime WHERE "2018-01-01 00:00:00.999999" <= col1;
--#
-- source: t/histogram_equi_height.test:375
EXPLAIN SELECT * FROM tbl_datetime WHERE col1 >= "1000-01-01 00:00:00.000000";
--#
-- source: t/histogram_equi_height.test:376
EXPLAIN SELECT * FROM tbl_datetime WHERE "1000-01-01 00:00:00.000000" <= col1;
--#
-- source: t/histogram_equi_height.test:379
EXPLAIN SELECT * FROM tbl_datetime WHERE col1 != "3019-01-01 10:10:10.101010";
--#
-- source: t/histogram_equi_height.test:380
EXPLAIN SELECT * FROM tbl_datetime WHERE "3019-01-01 10:10:10.101010" != col1;
--#
-- source: t/histogram_equi_height.test:381
EXPLAIN SELECT * FROM tbl_datetime WHERE col1 <> "3019-01-01 10:10:10.101010";
--#
-- source: t/histogram_equi_height.test:382
EXPLAIN SELECT * FROM tbl_datetime WHERE "3019-01-01 10:10:10.101010" <> col1;
--#
-- source: t/histogram_equi_height.test:386
EXPLAIN SELECT * FROM tbl_datetime WHERE col1 = "9999-12-31 23:59:59.999999";
--#
-- source: t/histogram_equi_height.test:387
EXPLAIN SELECT * FROM tbl_datetime WHERE "9999-12-31 23:59:59.999999" = col1;
--#
-- source: t/histogram_equi_height.test:390
EXPLAIN SELECT * FROM tbl_datetime WHERE col1 IS NULL;
--#
-- source: t/histogram_equi_height.test:393
EXPLAIN SELECT * FROM tbl_datetime WHERE col1 IS NOT NULL;
--#
-- source: t/histogram_equi_height.test:398
EXPLAIN SELECT * FROM tbl_datetime WHERE col1 BETWEEN "2017-01-01 00:00:00.000001" AND "3019-01-01 10:10:10.101010";
--#
-- source: t/histogram_equi_height.test:403
EXPLAIN SELECT * FROM tbl_datetime WHERE col1 NOT BETWEEN "2017-01-01 00:00:00.000001" AND "3019-01-01 10:10:10.101010";
--#
-- source: t/histogram_equi_height.test:406
EXPLAIN SELECT * FROM tbl_datetime WHERE col1 IN ("1000-01-01 00:00:00.000000", "2018-01-01 00:00:00.999999", "9999-12-31 23:59:59.999998");
--#
-- source: t/histogram_equi_height.test:409
EXPLAIN SELECT * FROM tbl_datetime WHERE col1 NOT IN ("1000-01-01 00:00:00.000000", "2018-01-01 00:00:00.999999", "9999-12-31 23:59:59.999998");
--#
-- source: t/histogram_equi_height.test:411
DROP TABLE tbl_datetime;
--#
-- source: t/histogram_equi_height.test:417
CREATE TABLE tbl_decimal (col1 DECIMAL(65, 30));
--#
-- source: t/histogram_equi_height.test:418
INSERT INTO tbl_decimal VALUES
  (00000000000000000000000000000000000.000000000000000000000000000000),
  (99999999999999999999999999999999999.999999999999999999999999999998),
  (-99999999999999999999999999999999999.999999999999999999999999999999),
  (1), (2), (3), (4), (-1), (NULL), (NULL);
--#
-- source: t/histogram_equi_height.test:427
EXPLAIN SELECT * FROM tbl_decimal WHERE col1 > 1;
--#
-- source: t/histogram_equi_height.test:428
EXPLAIN SELECT * FROM tbl_decimal WHERE 1 < col1;
--#
-- source: t/histogram_equi_height.test:431
EXPLAIN SELECT * FROM tbl_decimal WHERE col1 > 100000000000000000000000000000000000;
--#
-- source: t/histogram_equi_height.test:432
EXPLAIN SELECT * FROM tbl_decimal WHERE 100000000000000000000000000000000000 < col1;
--#
-- source: t/histogram_equi_height.test:435
EXPLAIN SELECT * FROM tbl_decimal WHERE col1 < 99999999999999999999999999999999999.999999999999999999999999999999;
--#
-- source: t/histogram_equi_height.test:436
EXPLAIN SELECT * FROM tbl_decimal WHERE 99999999999999999999999999999999999.999999999999999999999999999999 > col1;
--#
-- source: t/histogram_equi_height.test:439
EXPLAIN SELECT * FROM tbl_decimal WHERE col1 >= 4;
--#
-- source: t/histogram_equi_height.test:440
EXPLAIN SELECT * FROM tbl_decimal WHERE 4 <= col1;
--#
-- source: t/histogram_equi_height.test:443
EXPLAIN SELECT * FROM tbl_decimal WHERE col1 >= -1;
--#
-- source: t/histogram_equi_height.test:444
EXPLAIN SELECT * FROM tbl_decimal WHERE -1 <= col1;
--#
-- source: t/histogram_equi_height.test:447
EXPLAIN SELECT * FROM tbl_decimal WHERE col1 != 2.0;
--#
-- source: t/histogram_equi_height.test:448
EXPLAIN SELECT * FROM tbl_decimal WHERE 2.0 != col1;
--#
-- source: t/histogram_equi_height.test:449
EXPLAIN SELECT * FROM tbl_decimal WHERE col1 <> 2.0;
--#
-- source: t/histogram_equi_height.test:450
EXPLAIN SELECT * FROM tbl_decimal WHERE 2.0 <> col1;
--#
-- source: t/histogram_equi_height.test:454
EXPLAIN SELECT * FROM tbl_decimal WHERE col1 = "99999999999999999999999999999999999.999999999999999999999999999999";
--#
-- source: t/histogram_equi_height.test:455
EXPLAIN SELECT * FROM tbl_decimal WHERE "99999999999999999999999999999999999.999999999999999999999999999999" = col1;
--#
-- source: t/histogram_equi_height.test:458
EXPLAIN SELECT * FROM tbl_decimal WHERE col1 IS NULL;
--#
-- source: t/histogram_equi_height.test:461
EXPLAIN SELECT * FROM tbl_decimal WHERE col1 IS NOT NULL;
--#
-- source: t/histogram_equi_height.test:466
EXPLAIN SELECT * FROM tbl_decimal WHERE col1 BETWEEN -1.0 AND 4.0;
--#
-- source: t/histogram_equi_height.test:471
EXPLAIN SELECT * FROM tbl_decimal WHERE col1 NOT BETWEEN -1.0 AND 4.0;
--#
-- source: t/histogram_equi_height.test:474
EXPLAIN SELECT * FROM tbl_decimal WHERE col1 IN
  (-99999999999999999999999999999999999.999999999999999999999999999999, 1.0, 2.0);
--#
-- source: t/histogram_equi_height.test:478
EXPLAIN SELECT * FROM tbl_decimal WHERE col1 NOT IN
  (-99999999999999999999999999999999999.999999999999999999999999999999, 1.0, 2.0);
--#
-- source: t/histogram_equi_height.test:481
DROP TABLE tbl_decimal;
--#
-- source: t/histogram_equi_height.test:488
CREATE TABLE tbl_enum (col1 ENUM('red', 'black', 'blue', 'green'));
--#
-- source: t/histogram_equi_height.test:489
INSERT INTO tbl_enum VALUES ('red'), ('red'), ('black'), ('blue'), ('green'),
                            ('green'), (NULL), (NULL), (NULL);
--#
-- source: t/histogram_equi_height.test:495
EXPLAIN SELECT * FROM tbl_enum WHERE col1 = 'red';
--#
-- source: t/histogram_equi_height.test:496
EXPLAIN SELECT * FROM tbl_enum WHERE 'red' = col1;
--#
-- source: t/histogram_equi_height.test:499
EXPLAIN SELECT * FROM tbl_enum WHERE col1 != 'black';
--#
-- source: t/histogram_equi_height.test:500
EXPLAIN SELECT * FROM tbl_enum WHERE 'black' != col1;
--#
-- source: t/histogram_equi_height.test:501
EXPLAIN SELECT * FROM tbl_enum WHERE col1 <> 'black';
--#
-- source: t/histogram_equi_height.test:502
EXPLAIN SELECT * FROM tbl_enum WHERE 'black' <> col1;
--#
-- source: t/histogram_equi_height.test:505
EXPLAIN SELECT * FROM tbl_enum WHERE col1 != '';
--#
-- source: t/histogram_equi_height.test:506
EXPLAIN SELECT * FROM tbl_enum WHERE col1 != 0;
--#
-- source: t/histogram_equi_height.test:507
EXPLAIN SELECT * FROM tbl_enum WHERE col1 <> '';
--#
-- source: t/histogram_equi_height.test:508
EXPLAIN SELECT * FROM tbl_enum WHERE col1 <> 0;
--#
-- source: t/histogram_equi_height.test:511
EXPLAIN SELECT * FROM tbl_enum WHERE col1 IN ('black', 'blue', 'green');
--#
-- source: t/histogram_equi_height.test:514
EXPLAIN SELECT * FROM tbl_enum WHERE col1 NOT IN ('green', 'blue');
--#
-- source: t/histogram_equi_height.test:517
EXPLAIN SELECT * FROM tbl_enum WHERE col1 IS NULL;
--#
-- source: t/histogram_equi_height.test:520
EXPLAIN SELECT * FROM tbl_enum WHERE col1 IS NOT NULL;
--#
-- source: t/histogram_equi_height.test:527
EXPLAIN SELECT * FROM tbl_enum WHERE col1 = 1;
--#
-- source: t/histogram_equi_height.test:528
EXPLAIN SELECT * FROM tbl_enum WHERE 1 = col1;
--#
-- source: t/histogram_equi_height.test:531
EXPLAIN SELECT * FROM tbl_enum WHERE col1 != 2;
--#
-- source: t/histogram_equi_height.test:532
EXPLAIN SELECT * FROM tbl_enum WHERE 2 != col1;
--#
-- source: t/histogram_equi_height.test:533
EXPLAIN SELECT * FROM tbl_enum WHERE col1 <> 2;
--#
-- source: t/histogram_equi_height.test:534
EXPLAIN SELECT * FROM tbl_enum WHERE 2 <> col1;
--#
-- source: t/histogram_equi_height.test:538
EXPLAIN SELECT * FROM tbl_enum WHERE col1 = 100;
--#
-- source: t/histogram_equi_height.test:539
EXPLAIN SELECT * FROM tbl_enum WHERE 100 = col1;
--#
-- source: t/histogram_equi_height.test:542
EXPLAIN SELECT * FROM tbl_enum WHERE col1 IN (2, 3, 4);
--#
-- source: t/histogram_equi_height.test:545
EXPLAIN SELECT * FROM tbl_enum WHERE col1 NOT IN (4, 3);
--#
-- source: t/histogram_equi_height.test:547
DROP TABLE tbl_enum;
--#
-- source: t/histogram_equi_height.test:555
CREATE TABLE tbl_set (col1 SET('red', 'black', 'blue', 'green'));
--#
-- source: t/histogram_equi_height.test:556
INSERT INTO tbl_set VALUES ('red'), ('red,black'), ('black,green,blue'),
                           ('black,green,blue'), ('black,green,blue'),
                           ('green'), ('green,red'), ('red,green'), (NULL),
                           (NULL), (NULL);
--#
-- source: t/histogram_equi_height.test:564
EXPLAIN SELECT * FROM tbl_set WHERE col1 = 'red,green';
--#
-- source: t/histogram_equi_height.test:565
EXPLAIN SELECT * FROM tbl_set WHERE 'red,green' = col1;
--#
-- source: t/histogram_equi_height.test:568
EXPLAIN SELECT * FROM tbl_set WHERE col1 != 'red';
--#
-- source: t/histogram_equi_height.test:569
EXPLAIN SELECT * FROM tbl_set WHERE 'red' != col1;
--#
-- source: t/histogram_equi_height.test:570
EXPLAIN SELECT * FROM tbl_set WHERE col1 <> 'red';
--#
-- source: t/histogram_equi_height.test:571
EXPLAIN SELECT * FROM tbl_set WHERE 'red' <> col1;
--#
-- source: t/histogram_equi_height.test:574
EXPLAIN SELECT * FROM tbl_set WHERE col1 != '';
--#
-- source: t/histogram_equi_height.test:575
EXPLAIN SELECT * FROM tbl_set WHERE col1 != 0;
--#
-- source: t/histogram_equi_height.test:576
EXPLAIN SELECT * FROM tbl_set WHERE col1 <> '';
--#
-- source: t/histogram_equi_height.test:577
EXPLAIN SELECT * FROM tbl_set WHERE col1 <> 0;
--#
-- source: t/histogram_equi_height.test:580
EXPLAIN SELECT * FROM tbl_set WHERE col1 IN ('green', 'black,blue,green');
--#
-- source: t/histogram_equi_height.test:583
EXPLAIN SELECT * FROM tbl_set WHERE col1 NOT IN ('green', 'black,blue,green');
--#
-- source: t/histogram_equi_height.test:586
EXPLAIN SELECT * FROM tbl_set WHERE col1 IS NULL;
--#
-- source: t/histogram_equi_height.test:589
EXPLAIN SELECT * FROM tbl_set WHERE col1 IS NOT NULL;
--#
-- source: t/histogram_equi_height.test:596
EXPLAIN SELECT * FROM tbl_set WHERE col1 = 9;
--#
-- source: t/histogram_equi_height.test:597
EXPLAIN SELECT * FROM tbl_set WHERE 9 = col1;
--#
-- source: t/histogram_equi_height.test:600
EXPLAIN SELECT * FROM tbl_set WHERE col1 != 1;
--#
-- source: t/histogram_equi_height.test:601
EXPLAIN SELECT * FROM tbl_set WHERE 1 != col1;
--#
-- source: t/histogram_equi_height.test:602
EXPLAIN SELECT * FROM tbl_set WHERE col1 <> 1;
--#
-- source: t/histogram_equi_height.test:603
EXPLAIN SELECT * FROM tbl_set WHERE 1 <> col1;
--#
-- source: t/histogram_equi_height.test:613
EXPLAIN SELECT * FROM tbl_set WHERE col1 = 100;
--#
-- source: t/histogram_equi_height.test:614
EXPLAIN SELECT * FROM tbl_set WHERE 100 = col1;
--#
-- source: t/histogram_equi_height.test:617
EXPLAIN SELECT * FROM tbl_set WHERE col1 IN (8, 14);
--#
-- source: t/histogram_equi_height.test:620
EXPLAIN SELECT * FROM tbl_set WHERE col1 NOT IN (8, 14);
--#
-- source: t/histogram_equi_height.test:622
DROP TABLE tbl_set;
--#
-- source: t/histogram_equi_height.test:628
CREATE TABLE t1 (col1 VARCHAR(255));
--#
-- source: t/histogram_equi_height.test:629
INSERT INTO t1 VALUES ("a"), ("a"), ("a"), ("a"), ("a"), ("a"), ("a"), ("b"),
                      ("c"), ("d");
--#
-- source: t/histogram_equi_height.test:633
EXPLAIN SELECT * FROM t1 WHERE col1 < "a";
--#
-- source: t/histogram_equi_height.test:636
CREATE TABLE t1 (col1 DECIMAL);
--#
-- source: t/histogram_equi_height.test:637
INSERT INTO t1 VALUES (1.0), (1.0), (1.0), (1.0), (1.0), (1.0), (1.0), (2.0),
                      (3.0), (4.0);
--#
-- source: t/histogram_equi_height.test:641
EXPLAIN SELECT * FROM t1 WHERE col1 < 0.0;
--#
-- source: t/histogram_equi_height.test:642
EXPLAIN SELECT * FROM t1 WHERE col1 < 1.0;
--#
-- source: t/histogram_equi_height.test:645
CREATE TABLE t1 (col1 BIGINT UNSIGNED);
--#
-- source: t/histogram_equi_height.test:646
INSERT INTO t1 VALUES (100), (100), (100), (100), (100), (100), (100), (200),
                      (300), (400);
--#
-- source: t/histogram_equi_height.test:650
EXPLAIN SELECT * FROM t1 WHERE col1 <= 100;
--#
-- source: t/histogram_equi_height.test:651
EXPLAIN SELECT * FROM t1 WHERE col1 <= 150;
--#
-- source: t/histogram_equi_height.test:652
EXPLAIN SELECT * FROM t1 WHERE 150 >= col1;
--#
-- source: t/histogram_equi_height.test:653
EXPLAIN SELECT * FROM t1 WHERE col1 BETWEEN 0 AND RAND();
--#
-- source: t/histogram_equi_height.test:654
EXPLAIN SELECT * FROM t1 WHERE col1 BETWEEN 1 AND NULL;
--#
-- source: t/histogram_equi_height.test:655
EXPLAIN SELECT * FROM t1 WHERE col1 IN (1, RAND());
--#
-- source: t/histogram_equi_height.test:656
EXPLAIN SELECT * FROM t1 WHERE col1 IN (1, NULL);
--#
-- source: t/histogram_equi_height.test:657
EXPLAIN SELECT * FROM t1 WHERE col1 IN (100, 100, 100, 100, 100, 100);
--#
-- source: t/histogram_equi_height.test:658
EXPLAIN SELECT * FROM t1 WHERE col1 NOT IN (1, NULL);
--#
-- source: t/histogram_equi_height.test:659
EXPLAIN SELECT * FROM t1 WHERE col1 NOT IN (100, 100, 100, 100, 100, 100);
--#
-- source: t/histogram_equi_height.test:660
EXPLAIN SELECT * FROM t1 WHERE col1 <= NULL;
--#
-- source: t/histogram_equi_height.test:661
EXPLAIN SELECT * FROM t1 WHERE col1 >= NULL;
--#
-- source: t/histogram_equi_height.test:662
EXPLAIN SELECT * FROM t1 WHERE col1 != NULL;
--#
-- source: t/histogram_equi_height.test:666
CREATE TABLE t1 (col1 TIME);
--#
-- source: t/histogram_equi_height.test:667
INSERT INTO t1 VALUES ("00:00:00"), ("00:00:00"), ("00:00:00"), ("00:00:00"),
                      ("00:00:00"), ("00:00:00"), ("00:00:00"), ("00:01:00"),
                      ("00:02:00"), ("00:03:00");
--#
-- source: t/histogram_equi_height.test:672
EXPLAIN SELECT * FROM t1 WHERE col1 < "00:00:00";
--#
-- source: t/histogram_equi_height.test:673
EXPLAIN SELECT * FROM t1 WHERE col1 NOT BETWEEN "00:00:00" AND "";
--#
-- source: t/histogram_equi_height.test:698
CREATE PROCEDURE insert_repeat(IN value INT, IN num_insertions INT)
BEGIN
  DECLARE i INT DEFAULT 0;
  SET i = 1;
  WHILE i <= num_insertions DO
    INSERT INTO t1 VALUES (value);
    SET i = i + 1;
  END WHILE;
END//

CREATE PROCEDURE insert_range(IN first INT, IN last INT)
BEGIN
  DECLARE i INT DEFAULT 0;
  SET i = first;
  WHILE i <= last DO
    INSERT INTO t1 VALUES (i);
    SET i = i + 1;
  END WHILE;
END//

delimiter ;//

CREATE TABLE t1(x INT);
CALL insert_range(1, 10);
CALL insert_repeat(11, 10);
CALL insert_repeat(12, 20);



ANALYZE TABLE t1 UPDATE HISTOGRAM ON x WITH 10 BUCKETS;



ANALYZE TABLE t1;


EXPLAIN SELECT * FROM t1 WHERE x = 11;
EXPLAIN SELECT * FROM t1 WHERE x = 12;

TRUNCATE TABLE t1;






CALL insert_range(1, 100);
ANALYZE TABLE t1 UPDATE HISTOGRAM ON x WITH 10 BUCKETS;
SELECT JSON_PRETTY(JSON_REMOVE(histogram, '$."last-updated"'))
FROM INFORMATION_SCHEMA.column_statistics
WHERE table_name = 't1' AND column_name = 'x';
TRUNCATE TABLE t1;





CALL insert_range(1, 100);
CALL insert_repeat(101, 100);
CALL insert_repeat(102, 100);
CALL insert_repeat(103, 100);
ANALYZE TABLE t1 UPDATE HISTOGRAM ON x WITH 10 BUCKETS;
SELECT JSON_PRETTY(JSON_REMOVE(histogram, '$."last-updated"'))
FROM INFORMATION_SCHEMA.column_statistics
WHERE table_name = 't1' AND column_name = 'x';
TRUNCATE TABLE t1;





CALL insert_range(1, 100);
CALL insert_repeat(2, 100);
CALL insert_repeat(5, 100);
CALL insert_repeat(10, 100);
ANALYZE TABLE t1 UPDATE HISTOGRAM ON x WITH 10 BUCKETS;
SELECT JSON_PRETTY(JSON_REMOVE(histogram, '$."last-updated"'))
FROM INFORMATION_SCHEMA.column_statistics
WHERE table_name = 't1' AND column_name = 'x';
TRUNCATE TABLE t1;

DROP TABLE t1;
DROP PROCEDURE insert_repeat;
DROP PROCEDURE insert_range;
--#
-- source: t/histogram_singleton.test:18
EXPLAIN SELECT * FROM tbl_int WHERE col1 < 0;
--#
-- source: t/histogram_singleton.test:19
EXPLAIN SELECT * FROM tbl_int WHERE 0 > col1;
--#
-- source: t/histogram_singleton.test:41
EXPLAIN SELECT * FROM tbl_int WHERE col1 = 10;
--#
-- source: t/histogram_singleton.test:42
EXPLAIN SELECT * FROM tbl_int WHERE 10 = col1;
--#
-- source: t/histogram_singleton.test:148
EXPLAIN SELECT * FROM tbl_double WHERE col1 < -2.2;
--#
-- source: t/histogram_singleton.test:149
EXPLAIN SELECT * FROM tbl_double WHERE -2.2 > col1;
--#
-- source: t/histogram_singleton.test:152
EXPLAIN SELECT * FROM tbl_double WHERE col1 < 10.0;
--#
-- source: t/histogram_singleton.test:153
EXPLAIN SELECT * FROM tbl_double WHERE 10.0 > col1;
--#
-- source: t/histogram_singleton.test:214
EXPLAIN SELECT * FROM tbl_time WHERE col1 < "-02:00:00";
--#
-- source: t/histogram_singleton.test:215
EXPLAIN SELECT * FROM tbl_time WHERE "-02:00:00" > col1;
--#
-- source: t/histogram_singleton.test:265
INSERT INTO tbl_date VALUES
  ("1000-01-02"), ("9999-12-30"), ("2017-01-01"), ("2017-01-02"), ("2017-02-01"),
  ("2018-01-01"), ("2019-01-01"), ("3019-01-01"), (NULL), (NULL);
--#
-- source: t/histogram_singleton.test:280
EXPLAIN SELECT * FROM tbl_date WHERE col1 < "1000-01-01";
--#
-- source: t/histogram_singleton.test:281
EXPLAIN SELECT * FROM tbl_date WHERE "1000-01-01" > col1;
--#
-- source: t/histogram_singleton.test:292
EXPLAIN SELECT * FROM tbl_date WHERE col1 >= "1000-01-02";
--#
-- source: t/histogram_singleton.test:293
EXPLAIN SELECT * FROM tbl_date WHERE "1000-01-02" <= col1;
--#
-- source: t/histogram_singleton.test:319
EXPLAIN SELECT * FROM tbl_date WHERE col1 IN ("1000-01-02", "2017-01-02", "2018-01-01");
--#
-- source: t/histogram_singleton.test:322
EXPLAIN SELECT * FROM tbl_date WHERE col1 NOT IN ("1000-01-02", "2017-01-02", "2018-01-01");
--#
-- source: t/histogram_singleton.test:331
INSERT INTO tbl_datetime VALUES
  ("1000-01-01 00:00:01"), ("9999-12-31 23:59:59.999998"),
  ("2017-01-01 00:00:00"), ("2017-01-01 00:00:00.000001"),
  ("2017-02-01 00:00:00"), ("2018-01-01 00:00:00.999999"),
  ("2018-01-01 00:00:01"), ("3019-01-01 10:10:10.101010"), (NULL), (NULL);
--#
-- source: t/histogram_singleton.test:344
EXPLAIN SELECT * FROM tbl_datetime WHERE col1 > "9999-12-31 23:59:59.999998";
--#
-- source: t/histogram_singleton.test:345
EXPLAIN SELECT * FROM tbl_datetime WHERE "9999-12-31 23:59:59.999998" < col1;
--#
-- source: t/histogram_singleton.test:348
EXPLAIN SELECT * FROM tbl_datetime WHERE col1 < "1000-01-01 00:00:00";
--#
-- source: t/histogram_singleton.test:349
EXPLAIN SELECT * FROM tbl_datetime WHERE "1000-01-01 00:00:00" > col1;
--#
-- source: t/histogram_singleton.test:360
EXPLAIN SELECT * FROM tbl_datetime WHERE col1 >= "1000-01-01 00:00:01.000000";
--#
-- source: t/histogram_singleton.test:361
EXPLAIN SELECT * FROM tbl_datetime WHERE "1000-01-01 00:00:01.000000" <= col1;
--#
-- source: t/histogram_singleton.test:387
EXPLAIN SELECT * FROM tbl_datetime WHERE col1 IN ("1000-01-01 00:00:01.000000", "2018-01-01 00:00:00.999999", "9999-12-31 23:59:59.999998");
--#
-- source: t/histogram_singleton.test:390
EXPLAIN SELECT * FROM tbl_datetime WHERE col1 NOT IN ("1000-01-01 00:00:01.000000", "2018-01-01 00:00:00.999999", "9999-12-31 23:59:59.999998");
--#
-- source: t/histogram_singleton.test:399
INSERT INTO tbl_decimal VALUES
  (00000000000000000000000000000000000.000000000000000000000000000000),
  (99999999999999999999999999999999999.999999999999999999999999999998),
  (-99999999999999999999999999999999999.999999999999999999999999999998),
  (1), (2), (3), (4), (-1), (NULL), (NULL);
--#
-- source: t/histogram_singleton.test:416
EXPLAIN SELECT * FROM tbl_decimal WHERE col1 < -99999999999999999999999999999999999.999999999999999999999999999999;
--#
-- source: t/histogram_singleton.test:417
EXPLAIN SELECT * FROM tbl_decimal WHERE -99999999999999999999999999999999999.999999999999999999999999999999 > col1;
--#
-- source: t/histogram_singleton.test:455
EXPLAIN SELECT * FROM tbl_decimal WHERE col1 IN
  (-99999999999999999999999999999999999.999999999999999999999999999998, 1.0, 2.0);
--#
-- source: t/histogram_singleton.test:459
EXPLAIN SELECT * FROM tbl_decimal WHERE col1 NOT IN
  (-99999999999999999999999999999999999.999999999999999999999999999998, 1.0, 2.0);
--#
-- source: t/histogram_update_using_data.test:11
CREATE TABLE tbl_int(col1 INT);
--#
-- source: t/histogram_update_using_data.test:12
INSERT INTO tbl_int VALUES (4), (52), (12), (12), (4), (23), (NULL), (NULL);
--#
-- source: t/histogram_update_using_data.test:170
INSERT INTO tbl_int VALUES (4), (52), (12), (12), (4), (23);
--#
-- source: t/histogram_update_using_data.test:257
CREATE TABLE tbl_uint(col1 BIGINT UNSIGNED);
--#
-- source: t/histogram_update_using_data.test:258
INSERT INTO tbl_uint VALUES (4), (52), (12), (12), (4), (23), (NULL), (NULL);
--#
-- source: t/histogram_update_using_data.test:269
DROP TABLE tbl_uint;
--#
-- source: t/histogram_update_using_data.test:304
CREATE TABLE tbl_double(col1 DOUBLE);
--#
-- source: t/histogram_update_using_data.test:305
INSERT INTO tbl_double VALUES (4.0), (52.0), (12.0), (12.0), (4.0), (23.0), (NULL), (NULL);
--#
-- source: t/histogram_update_using_data.test:350
CREATE TABLE tbl_string(col1 VARCHAR(8));
--#
-- source: t/histogram_update_using_data.test:351
INSERT INTO tbl_string VALUES ("Charles"), ("Mark"), ("Bill"), ("Bill"), ("Charles"), ("Vincent"), (NULL), (NULL);
--#
-- source: t/histogram_update_using_data.test:363
DROP TABLE tbl_string;
--#
-- source: t/histogram_update_using_data.test:402
CREATE TABLE tbl_date(col1 DATE);
--#
-- source: t/histogram_update_using_data.test:403
INSERT INTO tbl_date VALUES ("2018-03-21"), ("2017-02-06"), ("2017-02-10"), ("2017-02-10"), ("2018-03-21"), ("2018-02-12"), (NULL), (NULL);
--#
-- source: t/histogram_update_using_data.test:455
CREATE TABLE tbl_time(col1 TIME);
--#
-- source: t/histogram_update_using_data.test:456
INSERT INTO tbl_time VALUES ("21:12:42"), ("16:22:23"), ("08:15:18"), ("08:15:18"), ("21:12:42"), ("07:04:18"), (NULL), (NULL);
--#
-- source: t/histogram_update_using_data.test:509
CREATE TABLE tbl_datetime(col1 DATETIME);
--#
-- source: t/histogram_update_using_data.test:510
INSERT INTO tbl_datetime VALUES ("2018-03-21 21:12:42"), ("2017-02-06 16:22:23"), ("2017-02-10 08:15:18"), ("2017-02-10 08:15:18"), ("2018-03-21 21:12:42"), ("2018-02-12 07:04:18"), (NULL), (NULL);
--#
-- source: t/histogram_update_using_data.test:563
CREATE TABLE tbl_decimal(col1 DECIMAL(5,2));
--#
-- source: t/histogram_update_using_data.test:564
INSERT INTO tbl_decimal VALUES (4.12), (52.12), (12.12), (12.12), (4.12), (23.12), (NULL), (NULL);
--#
-- source: t/histogram_update_using_data.test:617
INSERT INTO tbl_enum VALUES ('red'), ('red'), ('black'), ('blue'), ('green'),
                            ('green'), (NULL), (NULL), (NULL), (NULL);
--#
-- source: t/histogram_update_using_data.test:644
INSERT INTO tbl_set VALUES ('red'), ('red,black'), ('black,green,blue'),
                           ('black,green,blue'), ('black,green,blue'),
                           ('green'), ('green,red'), ('red,green'),
                           (NULL), (NULL);
--#
-- source: t/histogram_update_using_data.test:696
CREATE TABLE tbl_bigint(col1 BIGINT);
--#
-- source: t/histogram_update_using_data.test:697
INSERT INTO tbl_bigint VALUES (100000000000);
--#
-- source: t/histogram_update_using_data.test:701
DROP TABLE tbl_bigint;
--#
-- source: t/histograms.test:9
CREATE TABLE all_types (
  col_bool BOOLEAN,
  col_bit BIT(64),
  col_tinyint TINYINT,
  col_smallint SMALLINT,
  col_mediumint MEDIUMINT,
  col_integer INTEGER,
  col_bigint BIGINT,
  col_tinyint_unsigned TINYINT UNSIGNED,
  col_smallint_unsigned SMALLINT UNSIGNED,
  col_mediumint_unsigned MEDIUMINT UNSIGNED,
  col_integer_unsigned INTEGER UNSIGNED,
  col_bigint_unsigned BIGINT UNSIGNED,
  col_float FLOAT,
  col_double DOUBLE,
  col_decimal DECIMAL(65, 2),
  col_date DATE,
  col_time TIME,
  col_year YEAR,
  col_datetime DATETIME,
  col_timestamp TIMESTAMP NULL,
  col_char CHAR(255),
  col_varchar VARCHAR(255),
  col_tinytext TINYTEXT,
  col_text TEXT,
  col_mediumtext MEDIUMTEXT,
  col_longtext LONGTEXT,
  col_binary BINARY(255),
  col_varbinary VARBINARY(255),
  col_tinyblob TINYBLOB,
  col_blob BLOB,
  col_mediumblob MEDIUMBLOB,
  col_longblob LONGBLOB,
  col_enum ENUM('red', 'black', 'pink', 'white', 'purple'),
  col_set SET('one', 'two', 'three'));
--#
-- source: t/histograms.test:44
INSERT INTO all_types VALUES (
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL);
--#
-- source: t/histograms.test:80
INSERT INTO all_types VALUES (
  FALSE,                                                               
  b'0000000000000000000000000000000000000000000000000000000000000000', 
  -128,                                                                
  -32768,                                                              
  -8388608,                                                            
  -2147483648,                                                         
  -9223372036854775808,                                                
  0,                                                                   
  0,                                                                   
  0,                                                                   
  0,                                                                   
  0,                                                                   
  -3.402823466E+38,                                                    
  -1.7976931348623157E+308,                                            
  -999999999999999999999999999999999999999999999999999999999999999.99, 
  '1000-01-01',                                                        
  '-838:59:59.000000',                                                 
  1901,                                                                
  '1000-01-01 00:00:00',                                               
  '1970-01-02 00:00:01',                                               
  '',                                                                  
  '',                                                                  
  '',                                                                  
  '',                                                                  
  '',                                                                  
  '',                                                                  
  '',                                                                  
  '',                                                                  
  '',                                                                  
  '',                                                                  
  '',                                                                  
  '',                                                                  
  'red',                                                               
  '');
--#
-- source: t/histograms.test:116
INSERT INTO all_types VALUES (
  TRUE,                                                                
  b'1111111111111111111111111111111111111111111111111111111111111111', 
  127,                                                                 
  32767,                                                               
  8388607,                                                             
  2147483647,                                                          
  9223372036854775807,                                                 
  255,                                                                 
  65535,                                                               
  16777215,                                                            
  4294967295,                                                          
  18446744073709551615,                                                
  3.402823466E+38,                                                     
  1.7976931348623157E+308,                                             
  999999999999999999999999999999999999999999999999999999999999999.99,  
  '9999-12-31',                                                        
  '838:59:59.000000',                                                  
  2155,                                                                
  '9999-12-31 23:59:59',                                               
  '2038-01-19 03:14:07',                                               
  'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa',                     
  'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa',                     
  'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa',                     
  'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa',                     
  'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa',                     
  'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa',                     
  'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa',                     
  'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa',                     
  'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa',                     
  'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa',                     
  'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa',                     
  'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa',                     
  'purple',                                                            
  'three');
--#
-- source: t/histograms.test:153
SELECT COUNT(*) AS should_be_0 FROM information_schema.COLUMN_STATISTICS;
--#
-- source: t/histograms.test:205
DROP TABLE all_types;
--#
-- source: t/histograms.test:214
CREATE TABLE unsupported_types (col_geometry GEOMETRY,
                                col_point POINT,
                                col_linestring LINESTRING,
                                col_polygon POLYGON,
                                col_multipoint MULTIPOINT,
                                col_multilinestring MULTILINESTRING,
                                col_multipolygon MULTIPOLYGON,
                                col_geometrycollection GEOMETRYCOLLECTION,
                                col_json JSON);
--#
-- source: t/histograms.test:236
DROP TABLE unsupported_types;
--#
-- source: t/histograms.test:238
CREATE TABLE t1 (col_integer INT);
--#
-- source: t/histograms.test:258
CREATE TEMPORARY TABLE temp_table (col1 INT);
--#
-- source: t/histograms.test:261
DROP TABLE temp_table;
--#
-- source: t/histograms.test:267
CREATE VIEW my_view AS SELECT * FROM t1;
--#
-- source: t/histograms.test:270
DROP VIEW my_view;
--#
-- source: t/histograms.test:276
ALTER TABLE t1 ADD COLUMN virtual_generated INT AS (col_integer + 10) VIRTUAL,
               ADD COLUMN stored_generated INT AS (col_integer + 20) STORED;
--#
-- source: t/histograms.test:278
INSERT INTO t1 (col_integer) VALUES (10), (20), (30);
--#
-- source: t/histograms.test:290
ALTER TABLE t1 DROP COLUMN virtual_generated, DROP COLUMN stored_generated;
--#
-- source: t/histograms.test:295
SELECT schema_name, table_name, column_name
FROM information_schema.COLUMN_STATISTICS;
--#
-- source: t/histograms.test:309
SELECT schema_name, table_name, column_name,
       JSON_EXTRACT(histogram, '$."histogram-type"') AS should_be_singleton
FROM information_schema.COLUMN_STATISTICS;
--#
-- source: t/histograms.test:316
SELECT schema_name, table_name, column_name,
       JSON_EXTRACT(histogram, '$."histogram-type"') AS should_be_equiheight
FROM information_schema.COLUMN_STATISTICS;
--#
-- source: t/histograms.test:334
ANALYZE TABLE foo UPDATE HISTOGRAM ON foo WITH -1 BUCKETS;
--#
-- source: t/histograms.test:341
ANALYZE TABLE foo UPDATE HISTOGRAM ON tbl.col WITH 100 BUCKETS;
--#
-- source: t/histograms.test:344
ANALYZE TABLE foo UPDATE HISTOGRAM ON db.tbl.col WITH 100 BUCKETS;
--#
-- source: t/histograms.test:357
CREATE TABLE t1 (col1 INT PRIMARY KEY,
                 col2 INT,
                 col3 INT,
                 UNIQUE INDEX index_1 (col2),
                 UNIQUE INDEX index_2 (col3, col2));
--#
-- source: t/histograms.test:383
CREATE TABLE t1 (col1 INT);
--#
-- source: t/histograms.test:384
INSERT INTO t1 SELECT 1;
--#
-- source: t/histograms.test:385
INSERT INTO t1 SELECT col1 + 1 FROM t1;
--#
-- source: t/histograms.test:386
INSERT INTO t1 SELECT col1 + 2 FROM t1;
--#
-- source: t/histograms.test:387
INSERT INTO t1 SELECT col1 + 4 FROM t1;
--#
-- source: t/histograms.test:388
INSERT INTO t1 SELECT col1 + 8 FROM t1;
--#
-- source: t/histograms.test:389
INSERT INTO t1 SELECT col1 + 16 FROM t1;
--#
-- source: t/histograms.test:390
INSERT INTO t1 SELECT col1 + 32 FROM t1;
--#
-- source: t/histograms.test:391
INSERT INTO t1 SELECT col1 + 64 FROM t1;
--#
-- source: t/histograms.test:392
INSERT INTO t1 SELECT col1 + 128 FROM t1;
--#
-- source: t/histograms.test:396
SELECT JSON_LENGTH(histogram->'$.buckets') <= 10
FROM information_schema.COLUMN_STATISTICS
WHERE schema_name = 'test' AND table_name = 't1' AND column_name = 'col1';
--#
-- source: t/histograms.test:401
SELECT JSON_LENGTH(histogram->'$.buckets') <= 57
FROM information_schema.COLUMN_STATISTICS
WHERE schema_name = 'test' AND table_name = 't1' AND column_name = 'col1';
--#
-- source: t/histograms.test:406
SELECT JSON_LENGTH(histogram->'$.buckets') <= 255
FROM information_schema.COLUMN_STATISTICS
WHERE schema_name = 'test' AND table_name = 't1' AND column_name = 'col1';
--#
-- source: t/histograms.test:425
INSERT INTO t1 (c1) VALUES (10), (20), (30);
--#
-- source: t/histograms.test:426
CREATE TABLE t2 (c2 INT);
--#
-- source: t/histograms.test:427
INSERT INTO t2 (c2) VALUES (10), (20), (30);
--#
-- source: t/histograms.test:456
CREATE TABLE t1 (col1 INT, col2 VARCHAR(255));
--#
-- source: t/histograms.test:457
INSERT INTO t1 VALUES (1, "1"), (2, "2"), (3, "3"), (4, "4"), (5, "5"),
                      (6, "6"), (7, "7"), (8, "8"), (9, "9"), (10, "10");
--#
-- source: t/histograms.test:525
CREATE TABLE t2 (col1 INT);
--#
-- source: t/histograms.test:609
ALTER TABLE t1 DROP COLUMN col2;
--#
-- source: t/histograms.test:626
ALTER TABLE t1_renamed RENAME TO t1;
--#
-- source: t/histograms.test:644
CREATE TABLE t1 (col1 VARCHAR(255), col2 VARCHAR(255));
--#
-- source: t/histograms.test:645
INSERT INTO t1 VALUES ('foo', 'foo'), ('bar', 'bar'), ('fo', 'fo'),
                      ('yay', 'yay');
--#
-- source: t/histograms.test:656
DROP TABLE t1_renamed;
--#
-- source: t/histograms.test:662
CREATE TABLE histogram_db.t1 (col1 INT);
--#
-- source: t/histograms.test:674
CREATE TABLE t1 (col1 VARCHAR(255), col2 CHAR(10), col3 TEXT, col4 INT,
                 col5 BLOB) CHARACTER SET latin1;
--#
-- source: t/histograms.test:728
ALTER TABLE t1 DROP COLUMN COL1;
--#
-- source: t/histograms.test:747
CREATE TABLE t1 (col1 INT, col2 INT, col3 INT, col4 INT, col5 INT, col6 INT);
--#
-- source: t/histograms.test:774
CREATE UNIQUE INDEX index_col5 ON t1 (col5);
--#
-- source: t/histograms.test:779
CREATE INDEX index_col6 ON t1 (col6);
--#
-- source: t/histograms.test:799
CREATE TABLE t1 (
c1 int(11) DEFAULT NULL,
c2 int(11) GENERATED ALWAYS AS ((c1 * 2)) VIRTUAL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
--#
-- source: t/histograms.test:805
INSERT into t1(c1) VALUES (1);
--#
-- source: t/histograms.test:828
CREATE TABLE foo (col1 INT,
                  col2 INT AS (col1 + 1) VIRTUAL,
                  col3 INT AS (col2 + 1) VIRTUAL);
--#
-- source: t/histograms.test:831
INSERT INTO foo (col1) VALUES (1);
--#
-- source: t/histograms.test:852
INSERT INTO t1 SELECT col1 + 256 FROM t1 LIMIT 38;
--#
-- source: t/histograms.test:853
INSERT INTO t1 SELECT NULL;
--#
-- source: t/histograms.test:860
CREATE TABLE p (col1 INT PRIMARY KEY, col2 INT, col3 INT)
               PARTITION BY KEY (col1) PARTITIONS 4;
--#
-- source: t/histograms.test:862
INSERT INTO p VALUES (1, 1, 1), (2, 2, 2), (3, 3, 3);
--#
-- source: t/histograms.test:879
DROP TABLE p;
--#
-- source: t/histograms.test:887
CREATE TABLE foo.tbl (col1 INT);
--#
-- source: t/histograms.test:905
CREATE TABLE not_encrypted1 (col1 INT) ENCRYPTION='n';
--#
-- source: t/histograms.test:906
CREATE TABLE not_encrypted2 (col1 INT) ENCRYPTION='N';
--#
-- source: t/histograms.test:907
CREATE TABLE encrypted1 (col1 INT) ENCRYPTION='y';
--#
-- source: t/histograms.test:908
CREATE TABLE encrypted2 (col1 INT) ENCRYPTION='Y';
--#
-- source: t/histograms.test:910
INSERT INTO not_encrypted1 VALUES (1);
--#
-- source: t/histograms.test:911
INSERT INTO not_encrypted2 VALUES (1);
--#
-- source: t/histograms.test:912
INSERT INTO encrypted1 VALUES (1);
--#
-- source: t/histograms.test:913
INSERT INTO encrypted2 VALUES (1);
--#
-- source: t/histograms.test:930
DROP TABLE encrypted1;
--#
-- source: t/histograms.test:931
DROP TABLE not_encrypted1;
--#
-- source: t/histograms.test:932
DROP TABLE encrypted2;
--#
-- source: t/histograms.test:933
DROP TABLE not_encrypted2;
--#
-- source: t/histograms.test:940
CREATE TABLE t1 (i INT, at INT, k INT) ENGINE=InnoDB;
--#
-- source: t/histograms.test:948
CREATE TABLE ftidx_encrypted (a VARCHAR(255), FULLTEXT ftidx(a))
             ENGINE=InnoDB ENCRYPTION='N';
--#
-- source: t/histograms.test:951
DROP TABLE ftidx_encrypted_renamed;
--#
-- source: t/histograms.test:957
CREATE TABLE t1 (
  ten int(11) DEFAULT NULL,
  twenty int(11) DEFAULT NULL,
  forty int(11) DEFAULT NULL,
  eighty int(11) DEFAULT NULL,
  KEY idx3 (twenty,ten),
  KEY idx (ten)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
--#
-- source: t/histograms.test:965
INSERT INTO t1 VALUES
(6,16,36,76), (5,15,35,35), (9,19,39,79), (1,1,1,41), (7,17,17,17),
(3,13,33,73), (7,17,37,37), (1,1,1,1), (9,9,9,9), (0,0,20,60), (5,15,35,75),
(0,10,10,10), (3,3,3,3), (8,8,8,48), (8,18,38,38), (8,8,28,28), (3,13,33,33),
(7,7,7,7), (2,2,22,62), (0,0,0,40), (0,0,0,0), (2,12,12,52), (6,6,6,6),
(9,19,19,19), (5,15,15,15), (5,5,5,5), (5,5,25,65), (4,14,14,14), (3,3,23,23),
(4,4,4,44), (4,14,34,74), (6,6,26,26), (7,17,17,57), (7,17,17,17), (8,18,18,18),
(1,11,11,11), (4,4,4,4), (4,4,24,24), (8,18,18,18), (1,11,11,51), (7,7,27,27),
(8,8,8,8), (9,9,29,29), (7,7,7,47), (1,1,1,1), (5,5,25,25), (4,4,24,64),
(9,9,29,69), (0,10,10,10), (9,9,9,49);
--#
-- source: t/histograms.test:978
EXPLAIN SELECT a.forty, b.twenty FROM t1 AS a, t1 AS b
        WHERE a.twenty = b.ten AND b.eighty >= (3 + 20);
--#
-- source: t/histograms.test:987
CREATE TABLE `t1` (
  `two` blob,
  `ten` blob,
  `sixty` text,
  `eighty` blob,
  `tenPercent` text
) DEFAULT CHARSET=utf8mb4;
--#
-- source: t/histograms.test:994
INSERT INTO `t1` VALUES
('0','6','16','76','6'), ('1','5','35','35','5'), ('1','9','19','79','9'),
('1','1','41','41','1'), ('1','7','37','17','7'), ('1','3','13','73','3'),
('1','7','37','37','7'), ('1','1','1','1','1'), ('1','9','29','9','9'),
('0','0','0','60','0'), ('1','5','15','75','5'), ('0','0','10','10','0'),
('1','3','3','3','3'), ('0','8','48','48','8'), ('0','8','38','38','8'),
('0','8','28','28','8'), ('1','3','33','33','3'), ('1','7','7','7','7'),
('0','2','2','62','2'), ('0','0','40','40','0'), ('0','0','20','0','0'),
('0','2','52','52','2'), ('0','6','26','6','6'), ('1','9','19','19','9'),
('1','5','15','15','5'), ('1','5','25','5','5'), ('1','5','5','65','5'),
('0','4','14','14','4'), ('1','3','23','23','3'), ('0','4','44','44','4'),
('0','4','14','74','4'), ('0','6','26','26','6'), ('1','7','57','57','7'),
('1','7','17','17','7'), ('0','8','18','18','8'), ('1','1','11','11','1'),
('0','4','24','4','4'), ('0','4','24','24','4'), ('0','8','38','18','8'),
('1','1','51','51','1'), ('1','7','27','27','7'), ('0','8','8','8','8'),
('1','9','29','29','9'), ('1','7','47','47','7'), ('1','1','21','1','1'),
('1','5','25','25','5'), ('0','4','4','64','4'), ('1','9','9','69','9'),
('0','0','30','10','0'), ('1','9','49','49','9'), ('0','6','36','36','6'),
('0','0','20','20','0'), ('0','2','2','2','2'), ('1','1','1','61','1'),
('0','8','28','8','8'), ('0','2','42','42','2'), ('0','2','12','72','2'),
('0','6','6','66','6'), ('1','7','7','67','7'), ('0','8','8','68','8'),
('0','4','34','14','4'), ('0','4','4','4','4'), ('0','6','6','6','6'),
('0','6','16','16','6'), ('1','7','17','77','7'), ('0','8','18','78','8'),
('0','2','22','22','2'), ('0','0','0','0','0'), ('1','9','9','9','9'),
('1','9','39','39','9'), ('1','7','27','7','7'), ('0','2','32','32','2'),
('1','1','31','11','1'), ('0','2','12','12','2'), ('0','4','54','54','4'),
('0','4','34','34','4'), ('1','1','21','21','1'), ('1','3','33','13','3'),
('0','6','56','56','6'), ('1','1','11','71','1'), ('1','3','53','53','3'),
('0','0','10','70','0'), ('0','6','36','16','6'), ('1','5','55','55','5'),
('0','2','22','2','2'), ('1','5','45','45','5'), ('1','3','43','43','3'),
('0','2','32','12','2'), ('1','1','31','31','1'), ('0','0','50','50','0'),
('1','3','13','13','3'), ('1','5','35','15','5'), ('1','9','59','59','9'),
('1','5','5','5','5'), ('0','6','46','46','6'), ('0','0','30','30','0'),
('0','8','58','58','8'), ('1','3','23','3','3'), ('1','3','3','63','3'),
('1','9','39','19','9'), ('1','3','44',NULL,'5'), ('1','7','38',NULL,'6'),
('1','1','52','64','6'), ('1','6','39',NULL,'0'), ('1','7','44','48','6'),
('0','8','42',NULL,'6'), ('0','0','7',NULL,'9'), ('1','0','45',NULL,'1'),
('1','5','40','32','0'), ('0','3','52',NULL,'3'), ('1','1','8','48','2'),
('0','3','20','16','2'), ('0','2','15',NULL,'6'), ('1','6','48','48','8'),
('0','5','31',NULL,'7'), ('0','6','20','0','4'), ('0','2','12','16','6'),
('0','4','20','64','4'), ('0','6','56','48','8'), ('0','2','40','16','4'),
('0','2','52','48','6'), ('1','9','25',NULL,'0'), ('0','0','12',NULL,'1'),
('0','1','0','64','8'), ('1','4','48','32','6'), ('1','2','0','0','4'),
('0','5','52','64','8'), ('0','8','44','48','2'), ('0','8','40','0','2'),
('0','6','8',NULL,'6'), ('1','1','24','16','6'), ('0','6','44','0','4'),
('1','1','36','0','2'), ('1','0','39',NULL,'7'), ('0','0','8','32','8'),
('0','2','16','32','0'), ('0','5','8','64','4'), ('0','9','38',NULL,'9'),
('1','7','32','48','4'), ('0','3','8','48','4'), ('1','8','32',NULL,'5'),
('1','3','12','32','0'), ('0','3','24','16','6'), ('0','3','53',NULL,'3'),
('1','6','44','32','8'), ('1','0','4','32','2'), ('1','4','4','48','8'),
('1','8','8',NULL,'5'), ('1','6','16',NULL,'2'), ('0','7','20','64','8'),
('0','2','55',NULL,'6'), ('0','8','5',NULL,'1'), ('1','9','36','48','8'),
('1','3','20','32','2'), ('0','0','56','0','6'), ('1','4','25',NULL,'2'),
('0','3','0',NULL,'9'), ('1','1','32',NULL,'5'), ('0','4','32',NULL,'0'),
('0','9','4','0','2'), ('1','9','36','64','8'), ('0','3','48','16','4'),
('0','9','12','0','0'), ('1','4','39',NULL,'6'), ('0','5','16','16','6'),
('0','2','17',NULL,'3'), ('1','9','52','0','8'), ('1','2','28',NULL,'3'),
('1','5','28','32','8'), ('1','4','0','48','8'), ('1','4','39',NULL,'7'),
('1','3','16',NULL,'6'), ('0','3','17',NULL,'4'), ('1','2','18',NULL,'9'),
('0','6','52','16','2'), ('1','1','15',NULL,'7'), ('0','5','4','64','6'),
('0','6','48','64','8'), ('0','7','56',NULL,'0'), ('1','0','28',NULL,'9'),
('0','4','40','32','8'), ('1','9','52','0','6'), ('1','4','30',NULL,'3'),
('0','8','8',NULL,'0'), ('0','6','0','64','8'), ('0','6','38',NULL,'9'),
('0','0','52','64','0'), ('0','5','39',NULL,'3'), ('0','0','52','16','0'),
('0','5','8','64','0'), ('1','1','44','16','0'), ('0','4','52',NULL,'2'),
('0','9','0',NULL,'3'), ('0','3','36','64','2'), ('0','3','52','16','8'),
('1','5','4','16','2'), ('0','9','58',NULL,'9');
--#
-- source: t/histograms.test:1064
EXPLAIN SELECT a.two, b.eighty FROM t1 AS a,t1 AS b
        WHERE a.ten = b.sixty AND b.tenPercent < (9 + (5*10));
--#
-- source: t/histograms.test:1073
CREATE TABLE t1 (
  tenPercent int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
--#
-- source: t/histograms.test:1076
INSERT INTO t1 VALUES (6),(5),(9),(1),(7);
--#
-- source: t/histograms.test:1080
EXPLAIN SELECT b.tenPercent FROM t1 AS b WHERE  b.tenPercent NOT BETWEEN 3 AND 0;
--#
-- source: t/histograms.test:1081
EXPLAIN SELECT b.tenPercent FROM t1 AS b WHERE  b.tenPercent BETWEEN 3 AND 0;
--#
-- source: t/histograms.test:1090
CREATE TABLE k (
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_varchar_255_utf8 varchar(255) CHARACTER SET utf8mb3 DEFAULT NULL,
  col_varchar_10_utf8_key varchar(10) CHARACTER SET utf8mb3 DEFAULT NULL,
  col_varchar_10_latin1 varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  col_varchar_255_utf8_key varchar(255) CHARACTER SET utf8mb3 DEFAULT NULL,
  col_int_key int(11) DEFAULT NULL,
  col_varchar_255_latin1 varchar(255) CHARACTER SET latin1 DEFAULT NULL,
  col_datetime_key datetime DEFAULT NULL,
  col_date_key date DEFAULT NULL,
  col_varchar_255_latin1_key varchar(255) CHARACTER SET latin1 DEFAULT NULL,
  col_varchar_10_latin1_key varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  col_date date DEFAULT NULL,
  col_int int(11) DEFAULT NULL,
  col_varchar_10_utf8 varchar(10) CHARACTER SET utf8mb3 DEFAULT NULL,
  col_datetime datetime DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY col_varchar_10_utf8_key (col_varchar_10_utf8_key),
  KEY col_varchar_255_utf8_key (col_varchar_255_utf8_key),
  KEY col_int_key (col_int_key),
  KEY col_datetime_key (col_datetime_key),
  KEY col_date_key (col_date_key),
  KEY col_varchar_255_latin1_key (col_varchar_255_latin1_key),
  KEY col_varchar_10_latin1_key (col_varchar_10_latin1_key)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4;
--#
-- source: t/histograms.test:1115
INSERT INTO k VALUES (1,
                      'wrhhsy',
                      'rhgpwcrafs',
                      'hgpwcrafsb',
                      'i',
                      NULL,
                      'gpwcrafsbt',
                      '1000-01-01 00:00:00',
                      '1000-01-01',
                      'n',
                      'LUWOS',
                      '1000-01-01',
                      NULL,
                      'pwcrafsbtn',
                      '2002-08-22 03:35:28');
--#
-- source: t/histograms.test:1131
CREATE TABLE a (
  col_datetime_key datetime DEFAULT NULL,
  col_datetime datetime DEFAULT NULL,
  col_varchar_10_utf8_key varchar(10) CHARACTER SET utf8mb3 DEFAULT NULL,
  col_varchar_255_latin1 varchar(255) CHARACTER SET latin1 DEFAULT NULL,
  col_varchar_10_latin1_key varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  col_varchar_10_latin1 varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  col_varchar_10_utf8 varchar(10) CHARACTER SET utf8mb3 DEFAULT NULL,
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_varchar_255_utf8_key varchar(255) CHARACTER SET utf8mb3 DEFAULT NULL,
  col_date date DEFAULT NULL,
  col_int_key int(11) DEFAULT NULL,
  col_date_key date DEFAULT NULL,
  col_int int(11) DEFAULT NULL,
  col_varchar_255_utf8 varchar(255) CHARACTER SET utf8mb3 DEFAULT NULL,
  col_varchar_255_latin1_key varchar(255) CHARACTER SET latin1 DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY col_datetime_key (col_datetime_key),
  KEY col_varchar_10_utf8_key (col_varchar_10_utf8_key),
  KEY col_varchar_10_latin1_key (col_varchar_10_latin1_key),
  KEY col_varchar_255_utf8_key (col_varchar_255_utf8_key),
  KEY col_int_key (col_int_key),
  KEY col_date_key (col_date_key),
  KEY col_varchar_255_latin1_key (col_varchar_255_latin1_key)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4;
--#
-- source: t/histograms.test:1156
INSERT INTO a VALUES (NULL,
                      '2008-10-25 07:07:49',
                      'BXLIC',
                      'GSDDY',
                      'w',
                      'crbhsozfbh',
                      's',
                      1,
                      'the',
                      '2005-04-01',
                      104529920,
                      '1000-01-01',
                      NULL,
                      'like',
                      'CGLFP');
--#
-- source: t/histograms.test:1172
CREATE TABLE g (
  col_varchar_10_latin1 varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  col_datetime datetime DEFAULT NULL,
  col_varchar_255_latin1_key varchar(255) CHARACTER SET latin1 DEFAULT NULL,
  col_varchar_10_utf8 varchar(10) CHARACTER SET utf8mb3 DEFAULT NULL,
  col_varchar_255_latin1 varchar(255) CHARACTER SET latin1 DEFAULT NULL,
  col_varchar_255_utf8 varchar(255) CHARACTER SET utf8mb3 DEFAULT NULL,
  col_date_key date DEFAULT NULL,
  col_date date DEFAULT NULL,
  col_int_key int(11) DEFAULT NULL,
  col_int int(11) DEFAULT NULL,
  col_varchar_10_utf8_key varchar(10) CHARACTER SET utf8mb3 DEFAULT NULL,
  col_varchar_10_latin1_key varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_varchar_255_utf8_key varchar(255) CHARACTER SET utf8mb3 DEFAULT NULL,
  col_datetime_key datetime DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY col_varchar_255_latin1_key (col_varchar_255_latin1_key),
  KEY col_date_key (col_date_key),
  KEY col_int_key (col_int_key),
  KEY col_varchar_10_utf8_key (col_varchar_10_utf8_key),
  KEY col_varchar_10_latin1_key (col_varchar_10_latin1_key),
  KEY col_varchar_255_utf8_key (col_varchar_255_utf8_key),
  KEY col_datetime_key (col_datetime_key)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4;
--#
-- source: t/histograms.test:1197
INSERT INTO g VALUES ('o',
                      '2009-05-15 00:00:00',
                      'PFJGE',
                      'ASUNU',
                      'yj',
                      'if',
                      '1000-01-01',
                      '2001-04-06',
                      4,
                      -1442512896,
                      'm',
                      'his',
                      1,
                      'I',
                      '2007-05-11 00:00:00');
--#
-- source: t/histograms.test:1221
DROP TABLE a, k, g;
--#
-- source: t/histograms.test:1230
EXPLAIN SELECT * FROM t1 WHERE col1 <= 3;
--#
-- source: t/histograms.test:1237
CREATE TABLE table1 (
  col_datetime_key datetime DEFAULT NULL,
  col_datetime datetime DEFAULT NULL,
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_date date DEFAULT NULL,
  col_time time DEFAULT NULL,
  col_varchar varchar(1) DEFAULT NULL,
  col_int_key int(11) DEFAULT NULL,
  col_blob_key blob,
  col_time_key time DEFAULT NULL,
  col_int int(11) DEFAULT NULL,
  col_varchar_key varchar(1) DEFAULT NULL,
  col_date_key date DEFAULT NULL,
  col_blob blob,
  PRIMARY KEY (pk),
  KEY col_datetime_key (col_datetime_key),
  KEY col_int_key (col_int_key),
  KEY col_blob_key (col_blob_key(255)),
  KEY col_time_key (col_time_key),
  KEY col_varchar_key (col_varchar_key),
  KEY col_date_key (col_date_key),
  KEY test_idx (col_int_key,col_int)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4;
--#
-- source: t/histograms.test:1260
INSERT INTO table1 VALUES ('2000-09-05 00:00:00',
                      '2003-11-25 11:17:04',
                      1,
                      '2006-02-27',
                      '00:20:06',
                      'l',
                      1,
                      'uajnlnsnzyo',
                      '23:18:41',
                      7,
                      'a',
                      '2001-02-18',
                      'jn');
--#
-- source: t/histograms.test:1284
CREATE TABLE table2 (
  col_time_key time DEFAULT NULL,
  col_blob_key blob,
  col_int int(11) DEFAULT NULL,
  col_datetime_key datetime DEFAULT NULL,
  col_varchar varchar(1) DEFAULT NULL,
  col_date date DEFAULT NULL,
  col_time time DEFAULT NULL,
  col_blob blob,
  col_date_key date DEFAULT NULL,
  col_int_key int(11) DEFAULT NULL,
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_varchar_key varchar(1) DEFAULT NULL,
  col_datetime datetime DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY col_time_key (col_time_key),
  KEY col_blob_key (col_blob_key(255)),
  KEY col_datetime_key (col_datetime_key),
  KEY col_date_key (col_date_key),
  KEY col_int_key (col_int_key),
  KEY col_varchar_key (col_varchar_key),
  KEY test_idx (col_int_key,pk)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4;
--#
-- source: t/histograms.test:1307
INSERT INTO table2 VALUES ('10:39:59',
                       'tymjpskqjjap',
                       9,
                       '2006-07-17 08:29:28',
                       'y',
                       '2002-10-02',
                       '00:20:00',
                       'mjpskqjjapldefot',
                       '2008-11-12',
                       3,
                       1,
                       NULL,
                       '2009-03-19 00:00:00');
--#
-- source: t/histograms.test:1329
CREATE TABLE table3 (
  col_int_key int(11) DEFAULT NULL,
  col_datetime datetime DEFAULT NULL,
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_datetime_key datetime DEFAULT NULL,
  col_blob blob,
  col_blob_key blob,
  col_int int(11) DEFAULT NULL,
  col_time time DEFAULT NULL,
  col_varchar varchar(1) DEFAULT NULL,
  col_varchar_key varchar(1) DEFAULT NULL,
  col_time_key time DEFAULT NULL,
  col_date_key date DEFAULT NULL,
  col_date date DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY col_int_key (col_int_key),
  KEY col_datetime_key (col_datetime_key),
  KEY col_blob_key (col_blob_key(255)),
  KEY col_varchar_key (col_varchar_key),
  KEY col_time_key (col_time_key),
  KEY col_date_key (col_date_key)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4;
--#
-- source: t/histograms.test:1351
INSERT INTO table3 VALUES (6,
                      '2003-08-27 00:00:00',
                      1,
                      '2002-07-10 12:41:35',
                      NULL,
                      'xgtmzjkhjqplanraxafy',
                      5,
                      '05:20:53',
                      'q',
                      'g',
                      '00:30:27',
                      '2008-11-18',
                      '2008-05-26');
--#
-- source: t/histograms.test:1376
CREATE TABLE table4 (
  col_datetime datetime DEFAULT NULL,
  col_time time DEFAULT NULL,
  col_time_key time DEFAULT NULL,
  col_varchar varchar(1) DEFAULT NULL,
  col_int_key int(11) DEFAULT NULL,
  col_date date DEFAULT NULL,
  col_int int(11) DEFAULT NULL,
  col_blob blob,
  col_blob_key blob,
  col_varchar_key varchar(1) DEFAULT NULL,
  col_date_key date DEFAULT NULL,
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_datetime_key datetime DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY col_time_key (col_time_key),
  KEY col_int_key (col_int_key),
  KEY col_blob_key (col_blob_key(255)),
  KEY col_varchar_key (col_varchar_key),
  KEY col_date_key (col_date_key),
  KEY col_datetime_key (col_datetime_key),
  KEY test_idx (pk,col_int_key)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4;
--#
-- source: t/histograms.test:1399
INSERT INTO table4 VALUES ('2009-05-17 00:00:00',
                      '00:20:03',
                      '00:20:04',
                      'u',
                      6,
                      '2008-02-12',
                      0,
                      'orecqsomotqciisj',
                      'recqsomotqciisjzx',
                      'e',
                      '2005-03-21',
                      1,
                      '2009-11-16 02:30:22');
--#
-- source: t/histograms.test:1424
CREATE VIEW view_BB AS SELECT * FROM table2;
--#
-- source: t/histograms.test:1425
CREATE VIEW view_A AS SELECT * FROM table1;
--#
-- source: t/histograms.test:1426
WITH cte AS (
SELECT alias2 . col_time AS field1
FROM  view_BB AS alias1  LEFT  JOIN view_A AS alias2
ON  alias1 . col_varchar =  alias2 . col_varchar_key
WHERE  alias2 . col_int_key > 2 AND alias2 . col_int_key < ( 5 + 1 )
ORDER BY field1
LIMIT 1000 OFFSET 35)
UPDATE table3 AS OUTR1, table4 AS OUTR2, cte AS OUTRcte, cte AS OUTRcte1
SET OUTR1.col_varchar_key = 'hey'
WHERE OUTRcte . field1 <> 3;
--#
-- source: t/histograms.test:1437
DROP VIEW view_BB, view_A;
--#
-- source: t/histograms.test:1438
DROP TABLE table1, table2, table3, table4;
--#
-- source: t/histograms.test:1447
EXPLAIN SELECT * FROM t1 WHERE col1 BETWEEN 4 AND 2;
--#
-- source: t/histograms.test:1448
EXPLAIN SELECT * FROM t1 WHERE col1 NOT BETWEEN 4 AND 2;
--#
-- source: t/histograms.test:1455
CREATE TABLE t1 (col1 BIGINT);
--#
-- source: t/histograms.test:1456
INSERT INTO t1 VALUES (-8454100925504552960), (-3300857051885862912), (0), (0),
(0), (0), (0), (2), (2), (2), (6), (16), (56), (86), (142), (191), (7294),
(16729), (22243), (23035), (23731), (23807), (39158), (51338),
(762515711909167104), (1976517286462226432), (5793317970658721792),
(6453095316068499456), (7648519542158655488), (8601593813300936704);
--#
-- source: t/histograms.test:1463
EXPLAIN SELECT * FROM t1 WHERE col1 <= 0;
--#
-- source: t/histograms.test:1472
INSERT INTO t1 VALUES ("c"), ("f"), ("get"), ("going"), ("look"), ("MOZVN"),
("n"), ("NJAOC"), ("o"), ("on"), ("qnqzklkafp"), ("say"), ("sckaeiqnqz"),
("the"), ("there"), ("VXPRU"), ("w"), ("WBQDQ"), ("your"), ("ZHZXW");
--#
-- source: t/histograms.test:1477
EXPLAIN SELECT * FROM t1 WHERE col1 BETWEEN 'b' AND 'z';
--#
-- source: t/histograms.test:1492
EXPLAIN SELECT * FROM t1 WHERE col1 > 3;
--#
-- source: t/histograms.test:1520
CREATE TABLE t1 (
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_int int(11) NOT NULL,
  col_int_key int(11) GENERATED ALWAYS AS ((col_int + col_int)) VIRTUAL,
  col_date date NOT NULL,
  col_date_key date GENERATED ALWAYS AS ((col_date + interval 30 day))
VIRTUAL,
  col_datetime datetime NOT NULL,
  col_time time NOT NULL,
  col_datetime_key datetime GENERATED ALWAYS AS
(addtime(col_datetime,col_time)) VIRTUAL,
  col_time_key time GENERATED ALWAYS AS (addtime(col_datetime,col_time))
VIRTUAL,
  col_varchar varchar(1) NOT NULL,
  col_varchar_key varchar(2) GENERATED ALWAYS AS
(concat(col_varchar,col_varchar)) VIRTUAL,
  PRIMARY KEY (pk),
  KEY col_date_key (col_date_key)
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4;
--#
-- source: t/histograms.test:1539
INSERT INTO t1 (pk, col_int, col_date, col_datetime, col_time, col_varchar)
VALUES (10,8,'2006-08-19','2001-07-04
14:30:59','23:33:39','v'),(11,8,'2006-08-13','2006-12-15
06:22:01','11:50:10','j'),(12,9,'2008-05-12','2002-06-19
14:43:00','07:14:03','h'),(13,0,'2003-07-05','2005-08-19
04:46:53','18:13:22','q'),(14,1,'2003-10-21','2007-05-14
06:19:04','00:00:00','g'),(29,1,'2008-12-24','2004-04-02
07:16:01','16:30:10','e');
--#
-- source: t/histograms.test:1555
CREATE TABLE t2 (
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_int int(11) NOT NULL,
  col_int_key int(11) GENERATED ALWAYS AS ((col_int + col_int)) VIRTUAL,
  col_date date NOT NULL,
  col_date_key date GENERATED ALWAYS AS ((col_date + interval 30 day))
VIRTUAL,
  col_datetime datetime NOT NULL,
  col_time time NOT NULL,
  col_datetime_key datetime GENERATED ALWAYS AS
(addtime(col_datetime,col_time)) VIRTUAL,
  col_time_key time GENERATED ALWAYS AS (addtime(col_datetime,col_time))
VIRTUAL,
  col_varchar varchar(1) NOT NULL,
  col_varchar_key varchar(2) GENERATED ALWAYS AS
(concat(col_varchar,col_varchar)) VIRTUAL,
  PRIMARY KEY (pk),
  KEY col_date_key (col_date_key)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4;
--#
-- source: t/histograms.test:1574
INSERT INTO t2 (pk, col_int, col_date, col_datetime, col_time, col_varchar)
VALUES (1,2,'2002-10-13','1900-01-01
00:00:00','00:00:00','s'),(2,4,'1900-01-01','2005-08-15
00:00:00','15:57:25','r'),(3,8,'0000-00-00','1900-01-01
00:00:00','07:05:51','m'),(4,4,'2006-03-09','2008-05-16
08:09:06','19:22:21','b'),(5,4,'2001-06-05','2001-01-20
12:47:23','03:53:16','x'),(6,7,'2006-05-28','2008-07-02
00:00:00','09:16:38','g'),(7,4,'2001-04-19','1900-01-01
00:00:00','15:37:26','p'),(8,1,'1900-01-01','2002-12-08
11:34:58','00:00:00','q'),(9,9,'2004-08-20','1900-01-01
00:00:00','05:03:03','w'),(10,4,'2004-10-10','1900-01-01
00:00:00','02:59:24','d'),(11,8,'2000-04-02','2002-08-25
20:35:06','00:01:58','e'),(12,4,'2006-11-02','2001-10-22
11:13:24','00:00:00','b'),(13,8,'2009-01-28','2003-03-12
02:00:34','02:20:16','y'),(14,0,'2005-04-19','2007-04-10
12:16:04','04:59:50','p'),(15,0,'2006-08-12','2009-11-07
00:00:00','21:14:04','f'),(16,0,'2005-03-12','2003-12-04
11:14:26','00:00:00','p'),(17,7,'1900-01-01','2006-09-11
18:25:21','12:59:27','d'),(18,7,'1900-01-01','1900-01-01
00:00:00','16:39:36','f'),(19,5,'0000-00-00','2001-07-25
08:40:24','00:00:00','j'),(20,3,'2007-09-09','2009-06-07
13:48:58','00:00:00','e');
--#
-- source: t/histograms.test:1605
SELECT  STD( OUTR . pk ) AS x
FROM t2 AS OUTR2 LEFT JOIN t2 AS OUTR
ON ( OUTR2 . col_datetime_key >= OUTR . col_datetime_key )
WHERE OUTR . col_int IN (
SELECT DISTINCT INNR . col_int_key AS y
FROM t1 AS INNR2 LEFT JOIN t1 AS INNR
ON ( INNR2 . col_varchar_key > INNR . col_varchar_key )
WHERE INNR . col_varchar_key IS NOT NULL
AND NOT OUTR . pk <> 7  )
AND OUTR . col_varchar_key IS NULL
HAVING x <= 3
ORDER BY OUTR . pk , OUTR . pk;
--#
-- source: t/histograms.test:1624
SELECT schema_name, table_name, column_name,
       JSON_REMOVE(histogram, '$."last-updated"')
FROM information_schema.COLUMN_STATISTICS WHERE table_name = 't2' and column_name = 'col_datetime';
--#
-- source: t/histograms.test:1634
CREATE TABLE t1 (
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_int int(11) DEFAULT NULL,
  col_int_key int(11) GENERATED ALWAYS AS ((col_int + col_int)) VIRTUAL,
  col_date date DEFAULT NULL,
  col_date_key date GENERATED ALWAYS AS ((col_date + interval 30 day)) VIRTUAL,
  col_datetime datetime DEFAULT NULL,
  col_time time DEFAULT NULL,
  col_datetime_key datetime GENERATED ALWAYS AS (addtime(col_datetime,col_time)) VIRTUAL,
  col_time_key time GENERATED ALWAYS AS (addtime(col_datetime,col_time)) VIRTUAL,
  col_varchar varchar(1) DEFAULT NULL,
  col_varchar_key varchar(2) GENERATED ALWAYS AS (concat(col_varchar,col_varchar)) VIRTUAL,
  PRIMARY KEY (pk),
  KEY col_date_key (col_date_key) /*!80000 INVISIBLE */
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4;
--#
-- source: t/histograms.test:1649
INSERT INTO t1 (pk, col_int, col_date, col_datetime, col_time, col_varchar) VALUES
(10,3,'2007-02-04','2006-02-10 18:41:38',NULL,'t'),
(11,48,'1900-01-01','2009-02-16 14:58:58',NULL,'d'),
(12,8,'2001-03-14','2007-08-14 00:00:00','23:28:51','h'),
(13,9,NULL,'1900-01-01 00:00:00',NULL,NULL),
(14,2,'2008-10-05',NULL,'20:31:20','f'),
(15,0,'2001-11-25','2008-12-03 06:59:23','21:39:14','l'),
(16,205,'2003-01-27','2008-10-04 00:00:00','02:10:00','g'),
(17,NULL,'2008-08-08','2009-07-07 07:00:21','02:03:54','v'),
(18,3,'2006-07-03','2001-04-15 00:00:00','22:37:33',NULL),
(19,3,'2002-11-21','2007-07-08 04:01:58','12:17:48','m');
--#
-- source: t/histograms.test:1667
CREATE TABLE t2 (
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_int int(11) DEFAULT NULL,
  col_int_key int(11) GENERATED ALWAYS AS ((col_int + col_int)) VIRTUAL,
  col_date date DEFAULT NULL,
  col_date_key date GENERATED ALWAYS AS ((col_date + interval 30 day)) VIRTUAL,
  col_datetime datetime DEFAULT NULL,
  col_time time DEFAULT NULL,
  col_datetime_key datetime GENERATED ALWAYS AS (addtime(col_datetime,col_time)) VIRTUAL,
  col_time_key time GENERATED ALWAYS AS (addtime(col_datetime,col_time)) VIRTUAL,
  col_varchar varchar(1) DEFAULT NULL,
  col_varchar_key varchar(2) GENERATED ALWAYS AS (concat(col_varchar,col_varchar)) VIRTUAL,
  PRIMARY KEY (pk),
  KEY col_date_key (col_date_key)
) ENGINE=InnoDB AUTO_INCREMENT=50 DEFAULT CHARSET=utf8mb4;
--#
-- source: t/histograms.test:1682
INSERT INTO t2 (pk, col_int, col_date, col_datetime, col_time, col_varchar) VALUES
(10,7,'2006-03-07','2008-03-04 06:14:13','13:08:22','b'),
(11,8,'2001-10-15','2001-03-17 00:00:00','12:54:48','m'),
(12,NULL,'1900-01-01','2009-02-21 11:35:50','00:00:00','i'),
(13,0,NULL,'1900-01-01 00:00:00','20:56:23','w'),
(14,1,'2009-04-05','1900-01-01 00:00:00','04:25:03','m'),
(15,NULL,'2001-03-19','2001-04-12 00:00:00','00:00:00','q'),
(16,9,'2009-12-08','2001-12-04 20:21:01','00:00:00','k'),
(17,9,'2005-02-09','2001-05-27 08:41:01','00:58:58','l'),
(18,1,'2004-05-25','2004-09-18 00:00:00','18:39:28','c'),
(19,1,'2005-01-17','2002-09-12 11:18:48','19:47:45','d'),
(20,3,'2003-08-28','1900-01-01 00:00:00','05:20:00','k'),
(21,7,'2006-10-11','2003-10-28 03:31:02','11:43:03','a'),
(22,4,'1900-01-01','2001-08-22 10:20:09','02:38:39','p'),
(23,NULL,'1900-01-01','2008-04-24 00:00:00','05:34:27','o'),
(24,4,'2005-08-18','2006-11-10 10:08:49','11:13:16','e'),
(25,1,'2007-03-12','2007-10-16 00:00:00','00:00:00','n'),
(26,6,'2000-11-18','2009-05-27 12:25:07','08:56:42','t'),
(27,5,'2001-03-03',NULL,'03:20:29','u'),
(28,4,'2003-09-11','2001-09-10 18:10:10',NULL,'f'),
(29,1,'2007-06-17','1900-01-01 00:00:00',NULL,'t'),
(30,5,'2008-09-11','2004-06-07 23:17:09','10:39:48','k'),
(31,NULL,'2008-05-03','2007-06-09 02:05:46','00:00:00','m'),
(32,4,'2009-09-07','2000-07-03 00:00:00','10:52:33','y'),
(33,4,'2005-12-15','2001-04-15 14:12:38','21:41:45','m'),
(34,203,'2005-05-10','2007-04-12 13:29:59',NULL,'x'),
(35,9,'2008-01-22','2002-03-24 01:35:46','08:33:38',NULL),
(36,7,'2005-10-23','2001-12-27 07:56:29','19:27:01','q'),
(37,NULL,'2005-11-01','2002-06-08 09:04:13','09:31:22','f'),
(38,NULL,NULL,'2002-02-05 12:54:23','17:16:58','t'),
(39,0,'2005-06-25','2009-09-19 00:00:00','16:44:24','x'),
(40,1,'2005-12-09','2006-12-18 02:43:37','05:22:56','s'),
(41,5,'2006-06-28','2002-10-18 00:00:00','13:32:21','i'),
(42,NULL,'2002-03-16','2004-08-03 22:46:02','15:59:32','l'),
(43,6,'2006-07-20','1900-01-01 00:00:00','07:19:58','t'),
(44,7,'1900-01-01','2006-11-15 05:00:37','12:50:41','b'),
(45,NULL,'2002-09-13','2005-01-21 07:18:44','04:38:11','h'),
(46,6,'2002-08-17','1900-01-01 00:00:00','20:25:46',NULL),
(47,9,NULL,'2002-09-22 01:36:27','00:00:00',NULL),
(48,5,'2007-12-08','2003-04-22 16:42:22','10:53:24',NULL),
(49,1,'2008-07-05','2000-10-18 08:28:55','06:16:28','x');
--#
-- source: t/histograms.test:1733
CREATE OR REPLACE VIEW view_AA AS SELECT * FROM t1;
--#
-- source: t/histograms.test:1734
CREATE OR REPLACE VIEW view_CC AS SELECT * FROM t2;
--#
-- source: t/histograms.test:1736
SELECT LEFT(col_varchar_key, 1) AS field1 FROM view_AA WHERE ( pk, NULL ) IN
(  SELECT col_int AS subfield11, pk AS subfield12 FROM view_CC WHERE ( col_datetime, col_date_key, col_varchar_key ) IN
 (  SELECT col_time_key AS subfield21, pk AS subfield22, col_time_key AS subfield23 FROM t1 WHERE col_varchar != col_varchar_key    )
 ORDER BY subfield12   ) OR col_int IS NOT NULL  ORDER BY field1 LIMIT 10 OFFSET 25;
--#
-- source: t/histograms.test:1741
DROP VIEW view_AA, view_CC;
--#
-- source: t/histograms.test:1747
CREATE TABLE t1 (col1 TIME, col2 DATE);
--#
-- source: t/histograms.test:1748
INSERT INTO t1 VALUES ("00:00:00", "2017-01-01");
--#
-- source: t/histograms.test:1751
EXPLAIN SELECT * FROM t1 WHERE col1 < "";
--#
-- source: t/histograms.test:1753
EXPLAIN SELECT * FROM t1 WHERE col2 < "";
--#
-- source: t/histograms.test:1757
INSERT INTO tbl_int VALUES (1), (2), (2), (2), (3), (6), (8), (8), (NULL), (NULL);
--#
-- source: t/histograms.test:1765
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 > 0;
--#
-- source: t/histograms.test:1767
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 > 1;
--#
-- source: t/histograms.test:1768
EXPLAIN SELECT * FROM tbl_int WHERE col1 > 1;
--#
-- source: t/histograms.test:1769
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 > 2;
--#
-- source: t/histograms.test:1770
EXPLAIN SELECT * FROM tbl_int WHERE col1 > 2;
--#
-- source: t/histograms.test:1771
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 > 3;
--#
-- source: t/histograms.test:1772
EXPLAIN SELECT * FROM tbl_int WHERE col1 > 3;
--#
-- source: t/histograms.test:1773
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 > 4;
--#
-- source: t/histograms.test:1774
EXPLAIN SELECT * FROM tbl_int WHERE col1 > 4;
--#
-- source: t/histograms.test:1775
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 > 5;
--#
-- source: t/histograms.test:1776
EXPLAIN SELECT * FROM tbl_int WHERE col1 > 5;
--#
-- source: t/histograms.test:1777
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 > 6;
--#
-- source: t/histograms.test:1778
EXPLAIN SELECT * FROM tbl_int WHERE col1 > 6;
--#
-- source: t/histograms.test:1779
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 > 7;
--#
-- source: t/histograms.test:1780
EXPLAIN SELECT * FROM tbl_int WHERE col1 > 7;
--#
-- source: t/histograms.test:1781
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 > 8;
--#
-- source: t/histograms.test:1783
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 > 9;
--#
-- source: t/histograms.test:1784
EXPLAIN SELECT * FROM tbl_int WHERE col1 > 9;
--#
-- source: t/histograms.test:1785
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 >= 0;
--#
-- source: t/histograms.test:1786
EXPLAIN SELECT * FROM tbl_int WHERE col1 >= 0;
--#
-- source: t/histograms.test:1787
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 >= 1;
--#
-- source: t/histograms.test:1788
EXPLAIN SELECT * FROM tbl_int WHERE col1 >= 1;
--#
-- source: t/histograms.test:1789
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 >= 2;
--#
-- source: t/histograms.test:1790
EXPLAIN SELECT * FROM tbl_int WHERE col1 >= 2;
--#
-- source: t/histograms.test:1791
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 >= 3;
--#
-- source: t/histograms.test:1792
EXPLAIN SELECT * FROM tbl_int WHERE col1 >= 3;
--#
-- source: t/histograms.test:1793
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 >= 4;
--#
-- source: t/histograms.test:1794
EXPLAIN SELECT * FROM tbl_int WHERE col1 >= 4;
--#
-- source: t/histograms.test:1795
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 >= 5;
--#
-- source: t/histograms.test:1796
EXPLAIN SELECT * FROM tbl_int WHERE col1 >= 5;
--#
-- source: t/histograms.test:1797
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 >= 6;
--#
-- source: t/histograms.test:1799
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 >= 7;
--#
-- source: t/histograms.test:1800
EXPLAIN SELECT * FROM tbl_int WHERE col1 >= 7;
--#
-- source: t/histograms.test:1801
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 >= 8;
--#
-- source: t/histograms.test:1802
EXPLAIN SELECT * FROM tbl_int WHERE col1 >= 8;
--#
-- source: t/histograms.test:1803
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 >= 9;
--#
-- source: t/histograms.test:1804
EXPLAIN SELECT * FROM tbl_int WHERE col1 >= 9;
--#
-- source: t/histograms.test:1805
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 = 0;
--#
-- source: t/histograms.test:1806
EXPLAIN SELECT * FROM tbl_int WHERE col1 = 0;
--#
-- source: t/histograms.test:1807
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 = 1;
--#
-- source: t/histograms.test:1808
EXPLAIN SELECT * FROM tbl_int WHERE col1 = 1;
--#
-- source: t/histograms.test:1809
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 = 2;
--#
-- source: t/histograms.test:1810
EXPLAIN SELECT * FROM tbl_int WHERE col1 = 2;
--#
-- source: t/histograms.test:1811
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 = 3;
--#
-- source: t/histograms.test:1812
EXPLAIN SELECT * FROM tbl_int WHERE col1 = 3;
--#
-- source: t/histograms.test:1813
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 = 4;
--#
-- source: t/histograms.test:1814
EXPLAIN SELECT * FROM tbl_int WHERE col1 = 4;
--#
-- source: t/histograms.test:1815
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 = 5;
--#
-- source: t/histograms.test:1816
EXPLAIN SELECT * FROM tbl_int WHERE col1 = 5;
--#
-- source: t/histograms.test:1817
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 = 6;
--#
-- source: t/histograms.test:1818
EXPLAIN SELECT * FROM tbl_int WHERE col1 = 6;
--#
-- source: t/histograms.test:1819
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 = 7;
--#
-- source: t/histograms.test:1820
EXPLAIN SELECT * FROM tbl_int WHERE col1 = 7;
--#
-- source: t/histograms.test:1821
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 = 8;
--#
-- source: t/histograms.test:1822
EXPLAIN SELECT * FROM tbl_int WHERE col1 = 8;
--#
-- source: t/histograms.test:1823
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 = 9;
--#
-- source: t/histograms.test:1824
EXPLAIN SELECT * FROM tbl_int WHERE col1 = 9;
--#
-- source: t/histograms.test:1825
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 <= 0;
--#
-- source: t/histograms.test:1826
EXPLAIN SELECT * FROM tbl_int WHERE col1 <= 0;
--#
-- source: t/histograms.test:1827
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 <= 1;
--#
-- source: t/histograms.test:1828
EXPLAIN SELECT * FROM tbl_int WHERE col1 <= 1;
--#
-- source: t/histograms.test:1829
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 <= 2;
--#
-- source: t/histograms.test:1830
EXPLAIN SELECT * FROM tbl_int WHERE col1 <= 2;
--#
-- source: t/histograms.test:1831
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 <= 3;
--#
-- source: t/histograms.test:1832
EXPLAIN SELECT * FROM tbl_int WHERE col1 <= 3;
--#
-- source: t/histograms.test:1833
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 <= 4;
--#
-- source: t/histograms.test:1834
EXPLAIN SELECT * FROM tbl_int WHERE col1 <= 4;
--#
-- source: t/histograms.test:1835
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 <= 5;
--#
-- source: t/histograms.test:1836
EXPLAIN SELECT * FROM tbl_int WHERE col1 <= 5;
--#
-- source: t/histograms.test:1837
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 <= 6;
--#
-- source: t/histograms.test:1838
EXPLAIN SELECT * FROM tbl_int WHERE col1 <= 6;
--#
-- source: t/histograms.test:1839
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 <= 7;
--#
-- source: t/histograms.test:1840
EXPLAIN SELECT * FROM tbl_int WHERE col1 <= 7;
--#
-- source: t/histograms.test:1841
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 <= 8;
--#
-- source: t/histograms.test:1842
EXPLAIN SELECT * FROM tbl_int WHERE col1 <= 8;
--#
-- source: t/histograms.test:1843
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 <= 9;
--#
-- source: t/histograms.test:1844
EXPLAIN SELECT * FROM tbl_int WHERE col1 <= 9;
--#
-- source: t/histograms.test:1845
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 < 0;
--#
-- source: t/histograms.test:1847
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 < 1;
--#
-- source: t/histograms.test:1848
EXPLAIN SELECT * FROM tbl_int WHERE col1 < 1;
--#
-- source: t/histograms.test:1849
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 < 2;
--#
-- source: t/histograms.test:1850
EXPLAIN SELECT * FROM tbl_int WHERE col1 < 2;
--#
-- source: t/histograms.test:1851
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 < 3;
--#
-- source: t/histograms.test:1852
EXPLAIN SELECT * FROM tbl_int WHERE col1 < 3;
--#
-- source: t/histograms.test:1853
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 < 4;
--#
-- source: t/histograms.test:1854
EXPLAIN SELECT * FROM tbl_int WHERE col1 < 4;
--#
-- source: t/histograms.test:1855
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 < 5;
--#
-- source: t/histograms.test:1856
EXPLAIN SELECT * FROM tbl_int WHERE col1 < 5;
--#
-- source: t/histograms.test:1857
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 < 6;
--#
-- source: t/histograms.test:1858
EXPLAIN SELECT * FROM tbl_int WHERE col1 < 6;
--#
-- source: t/histograms.test:1859
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 < 7;
--#
-- source: t/histograms.test:1860
EXPLAIN SELECT * FROM tbl_int WHERE col1 < 7;
--#
-- source: t/histograms.test:1861
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 < 8;
--#
-- source: t/histograms.test:1862
EXPLAIN SELECT * FROM tbl_int WHERE col1 < 8;
--#
-- source: t/histograms.test:1863
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 < 9;
--#
-- source: t/histograms.test:1864
EXPLAIN SELECT * FROM tbl_int WHERE col1 < 9;
--#
-- source: t/histograms.test:1865
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 <> 0;
--#
-- source: t/histograms.test:1866
EXPLAIN SELECT * FROM tbl_int WHERE col1 <> 0;
--#
-- source: t/histograms.test:1867
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 <> 1;
--#
-- source: t/histograms.test:1868
EXPLAIN SELECT * FROM tbl_int WHERE col1 <> 1;
--#
-- source: t/histograms.test:1869
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 <> 2;
--#
-- source: t/histograms.test:1870
EXPLAIN SELECT * FROM tbl_int WHERE col1 <> 2;
--#
-- source: t/histograms.test:1871
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 <> 3;
--#
-- source: t/histograms.test:1872
EXPLAIN SELECT * FROM tbl_int WHERE col1 <> 3;
--#
-- source: t/histograms.test:1873
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 <> 4;
--#
-- source: t/histograms.test:1874
EXPLAIN SELECT * FROM tbl_int WHERE col1 <> 4;
--#
-- source: t/histograms.test:1875
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 <> 5;
--#
-- source: t/histograms.test:1876
EXPLAIN SELECT * FROM tbl_int WHERE col1 <> 5;
--#
-- source: t/histograms.test:1877
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 <> 6;
--#
-- source: t/histograms.test:1878
EXPLAIN SELECT * FROM tbl_int WHERE col1 <> 6;
--#
-- source: t/histograms.test:1879
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 <> 7;
--#
-- source: t/histograms.test:1880
EXPLAIN SELECT * FROM tbl_int WHERE col1 <> 7;
--#
-- source: t/histograms.test:1881
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 <> 8;
--#
-- source: t/histograms.test:1883
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 <> 9;
--#
-- source: t/histograms.test:1884
EXPLAIN SELECT * FROM tbl_int WHERE col1 <> 9;
--#
-- source: t/histograms.test:1885
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 BETWEEN 0 AND 0;
--#
-- source: t/histograms.test:1888
EXPLAIN SELECT * FROM tbl_int WHERE col1 BETWEEN @const AND @const;
--#
-- source: t/histograms.test:1889
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 BETWEEN 0 AND 1;
--#
-- source: t/histograms.test:1890
EXPLAIN SELECT * FROM tbl_int WHERE col1 BETWEEN 0 AND 1;
--#
-- source: t/histograms.test:1891
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 BETWEEN 0 AND 2;
--#
-- source: t/histograms.test:1892
EXPLAIN SELECT * FROM tbl_int WHERE col1 BETWEEN 0 AND 2;
--#
-- source: t/histograms.test:1893
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 BETWEEN 0 AND 3;
--#
-- source: t/histograms.test:1894
EXPLAIN SELECT * FROM tbl_int WHERE col1 BETWEEN 0 AND 3;
--#
-- source: t/histograms.test:1895
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 BETWEEN 0 AND 4;
--#
-- source: t/histograms.test:1896
EXPLAIN SELECT * FROM tbl_int WHERE col1 BETWEEN 0 AND 4;
--#
-- source: t/histograms.test:1897
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 BETWEEN 0 AND 5;
--#
-- source: t/histograms.test:1898
EXPLAIN SELECT * FROM tbl_int WHERE col1 BETWEEN 0 AND 5;
--#
-- source: t/histograms.test:1899
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 BETWEEN 0 AND 6;
--#
-- source: t/histograms.test:1900
EXPLAIN SELECT * FROM tbl_int WHERE col1 BETWEEN 0 AND 6;
--#
-- source: t/histograms.test:1901
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 BETWEEN 0 AND 7;
--#
-- source: t/histograms.test:1902
EXPLAIN SELECT * FROM tbl_int WHERE col1 BETWEEN 0 AND 7;
--#
-- source: t/histograms.test:1903
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 BETWEEN 0 AND 8;
--#
-- source: t/histograms.test:1904
EXPLAIN SELECT * FROM tbl_int WHERE col1 BETWEEN 0 AND 8;
--#
-- source: t/histograms.test:1905
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 BETWEEN 0 AND 9;
--#
-- source: t/histograms.test:1906
EXPLAIN SELECT * FROM tbl_int WHERE col1 BETWEEN 0 AND 9;
--#
-- source: t/histograms.test:1909
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 BETWEEN 1 AND 9;
--#
-- source: t/histograms.test:1910
EXPLAIN SELECT * FROM tbl_int WHERE col1 BETWEEN 1 AND 9;
--#
-- source: t/histograms.test:1911
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 BETWEEN 2 AND 9;
--#
-- source: t/histograms.test:1912
EXPLAIN SELECT * FROM tbl_int WHERE col1 BETWEEN 2 AND 9;
--#
-- source: t/histograms.test:1913
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 BETWEEN 3 AND 9;
--#
-- source: t/histograms.test:1914
EXPLAIN SELECT * FROM tbl_int WHERE col1 BETWEEN 3 AND 9;
--#
-- source: t/histograms.test:1915
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 BETWEEN 4 AND 9;
--#
-- source: t/histograms.test:1916
EXPLAIN SELECT * FROM tbl_int WHERE col1 BETWEEN 4 AND 9;
--#
-- source: t/histograms.test:1917
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 BETWEEN 5 AND 9;
--#
-- source: t/histograms.test:1918
EXPLAIN SELECT * FROM tbl_int WHERE col1 BETWEEN 5 AND 9;
--#
-- source: t/histograms.test:1919
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 BETWEEN 6 AND 9;
--#
-- source: t/histograms.test:1920
EXPLAIN SELECT * FROM tbl_int WHERE col1 BETWEEN 6 AND 9;
--#
-- source: t/histograms.test:1921
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 BETWEEN 7 AND 9;
--#
-- source: t/histograms.test:1922
EXPLAIN SELECT * FROM tbl_int WHERE col1 BETWEEN 7 AND 9;
--#
-- source: t/histograms.test:1923
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 BETWEEN 8 AND 9;
--#
-- source: t/histograms.test:1924
EXPLAIN SELECT * FROM tbl_int WHERE col1 BETWEEN 8 AND 9;
--#
-- source: t/histograms.test:1925
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 BETWEEN 9 AND 9;
--#
-- source: t/histograms.test:1929
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 IN (0,1,2,3,4,5,6,7,8,9);
--#
-- source: t/histograms.test:1930
EXPLAIN SELECT * FROM tbl_int WHERE col1 IN (0,1,2,3,4,5,6,7,8,9);
--#
-- source: t/histograms.test:1931
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 IN (2,3,4,5,6,7,8,9);
--#
-- source: t/histograms.test:1932
EXPLAIN SELECT * FROM tbl_int WHERE col1 IN (2,3,4,5,6,7,8,9);
--#
-- source: t/histograms.test:1933
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 IN (3,4,5,6,7,8,9);
--#
-- source: t/histograms.test:1934
EXPLAIN SELECT * FROM tbl_int WHERE col1 IN (3,4,5,6,7,8,9);
--#
-- source: t/histograms.test:1935
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 IN (4,5,6,7,8,9);
--#
-- source: t/histograms.test:1936
EXPLAIN SELECT * FROM tbl_int WHERE col1 IN (4,5,6,7,8,9);
--#
-- source: t/histograms.test:1937
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 IN (5,6,7,8,9);
--#
-- source: t/histograms.test:1938
EXPLAIN SELECT * FROM tbl_int WHERE col1 IN (5,6,7,8,9);
--#
-- source: t/histograms.test:1939
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 IN (6,7,8,9);
--#
-- source: t/histograms.test:1940
EXPLAIN SELECT * FROM tbl_int WHERE col1 IN (6,7,8,9);
--#
-- source: t/histograms.test:1941
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 IN (7,8,9);
--#
-- source: t/histograms.test:1942
EXPLAIN SELECT * FROM tbl_int WHERE col1 IN (7,8,9);
--#
-- source: t/histograms.test:1943
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 IN (8,9);
--#
-- source: t/histograms.test:1944
EXPLAIN SELECT * FROM tbl_int WHERE col1 IN (8,9);
--#
-- source: t/histograms.test:1945
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 IN (9);
--#
-- source: t/histograms.test:1946
EXPLAIN SELECT * FROM tbl_int WHERE col1 IN (9);
--#
-- source: t/histograms.test:1947
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 IN (1,3,5,7);
--#
-- source: t/histograms.test:1948
EXPLAIN SELECT * FROM tbl_int WHERE col1 IN (1,3,5,7);
--#
-- source: t/histograms.test:1949
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 IN (2,4,6,8);
--#
-- source: t/histograms.test:1950
EXPLAIN SELECT * FROM tbl_int WHERE col1 IN (2,4,6,8);
--#
-- source: t/histograms.test:1951
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 IN (2,5,6);
--#
-- source: t/histograms.test:1952
EXPLAIN SELECT * FROM tbl_int WHERE col1 IN (2,5,6);
--#
-- source: t/histograms.test:1953
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 IN (9,10,11,12,13);
--#
-- source: t/histograms.test:1954
EXPLAIN SELECT * FROM tbl_int WHERE col1 IN (9,10,11,12,13);
--#
-- source: t/histograms.test:1958
CREATE TABLE tbl_float (col double);
--#
-- source: t/histograms.test:1959
INSERT INTO tbl_float VALUES (0.1), (0.2), (0.3), (0.3), (0.4), (0.5), (0.5),
                             (0.8), (NULL), (NULL);
--#
-- source: t/histograms.test:1968
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col > 0.0;
--#
-- source: t/histograms.test:1969
EXPLAIN SELECT * FROM tbl_float WHERE col > 0.0;
--#
-- source: t/histograms.test:1970
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col > 0.1;
--#
-- source: t/histograms.test:1971
EXPLAIN SELECT * FROM tbl_float WHERE col > 0.1;
--#
-- source: t/histograms.test:1972
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col > 0.2;
--#
-- source: t/histograms.test:1973
EXPLAIN SELECT * FROM tbl_float WHERE col > 0.2;
--#
-- source: t/histograms.test:1974
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col > 0.3;
--#
-- source: t/histograms.test:1975
EXPLAIN SELECT * FROM tbl_float WHERE col > 0.3;
--#
-- source: t/histograms.test:1976
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col > 0.4;
--#
-- source: t/histograms.test:1977
EXPLAIN SELECT * FROM tbl_float WHERE col > 0.4;
--#
-- source: t/histograms.test:1978
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col > 0.5;
--#
-- source: t/histograms.test:1979
EXPLAIN SELECT * FROM tbl_float WHERE col > 0.5;
--#
-- source: t/histograms.test:1980
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col > 0.6;
--#
-- source: t/histograms.test:1981
EXPLAIN SELECT * FROM tbl_float WHERE col > 0.6;
--#
-- source: t/histograms.test:1982
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col > 0.7;
--#
-- source: t/histograms.test:1983
EXPLAIN SELECT * FROM tbl_float WHERE col > 0.7;
--#
-- source: t/histograms.test:1984
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col > 0.8;
--#
-- source: t/histograms.test:1985
EXPLAIN SELECT * FROM tbl_float WHERE col > 0.8;
--#
-- source: t/histograms.test:1986
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col > 0.9;
--#
-- source: t/histograms.test:1987
EXPLAIN SELECT * FROM tbl_float WHERE col > 0.9;
--#
-- source: t/histograms.test:1988
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col >= 0.0;
--#
-- source: t/histograms.test:1989
EXPLAIN SELECT * FROM tbl_float WHERE col >= 0.0;
--#
-- source: t/histograms.test:1990
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col >= 0.1;
--#
-- source: t/histograms.test:1991
EXPLAIN SELECT * FROM tbl_float WHERE col >= 0.1;
--#
-- source: t/histograms.test:1992
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col >= 0.2;
--#
-- source: t/histograms.test:1993
EXPLAIN SELECT * FROM tbl_float WHERE col >= 0.2;
--#
-- source: t/histograms.test:1994
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col >= 0.3;
--#
-- source: t/histograms.test:1995
EXPLAIN SELECT * FROM tbl_float WHERE col >= 0.3;
--#
-- source: t/histograms.test:1996
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col >= 0.4;
--#
-- source: t/histograms.test:1997
EXPLAIN SELECT * FROM tbl_float WHERE col >= 0.4;
--#
-- source: t/histograms.test:1998
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col >= 0.5;
--#
-- source: t/histograms.test:1999
EXPLAIN SELECT * FROM tbl_float WHERE col >= 0.5;
--#
-- source: t/histograms.test:2000
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col >= 0.6;
--#
-- source: t/histograms.test:2001
EXPLAIN SELECT * FROM tbl_float WHERE col >= 0.6;
--#
-- source: t/histograms.test:2002
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col >= 0.7;
--#
-- source: t/histograms.test:2003
EXPLAIN SELECT * FROM tbl_float WHERE col >= 0.7;
--#
-- source: t/histograms.test:2004
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col >= 0.8;
--#
-- source: t/histograms.test:2005
EXPLAIN SELECT * FROM tbl_float WHERE col >= 0.8;
--#
-- source: t/histograms.test:2006
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col >= 0.9;
--#
-- source: t/histograms.test:2007
EXPLAIN SELECT * FROM tbl_float WHERE col >= 0.9;
--#
-- source: t/histograms.test:2008
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col = 0.0;
--#
-- source: t/histograms.test:2009
EXPLAIN SELECT * FROM tbl_float WHERE col = 0.0;
--#
-- source: t/histograms.test:2010
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col = 0.1;
--#
-- source: t/histograms.test:2011
EXPLAIN SELECT * FROM tbl_float WHERE col = 0.1;
--#
-- source: t/histograms.test:2012
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col = 0.2;
--#
-- source: t/histograms.test:2013
EXPLAIN SELECT * FROM tbl_float WHERE col = 0.2;
--#
-- source: t/histograms.test:2014
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col = 0.3;
--#
-- source: t/histograms.test:2015
EXPLAIN SELECT * FROM tbl_float WHERE col = 0.3;
--#
-- source: t/histograms.test:2016
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col = 0.4;
--#
-- source: t/histograms.test:2017
EXPLAIN SELECT * FROM tbl_float WHERE col = 0.4;
--#
-- source: t/histograms.test:2018
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col = 0.5;
--#
-- source: t/histograms.test:2019
EXPLAIN SELECT * FROM tbl_float WHERE col = 0.5;
--#
-- source: t/histograms.test:2020
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col = 0.6;
--#
-- source: t/histograms.test:2021
EXPLAIN SELECT * FROM tbl_float WHERE col = 0.6;
--#
-- source: t/histograms.test:2022
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col = 0.7;
--#
-- source: t/histograms.test:2023
EXPLAIN SELECT * FROM tbl_float WHERE col = 0.7;
--#
-- source: t/histograms.test:2024
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col = 0.8;
--#
-- source: t/histograms.test:2025
EXPLAIN SELECT * FROM tbl_float WHERE col = 0.8;
--#
-- source: t/histograms.test:2026
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col = 0.9;
--#
-- source: t/histograms.test:2027
EXPLAIN SELECT * FROM tbl_float WHERE col = 0.9;
--#
-- source: t/histograms.test:2028
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col <= 0.0;
--#
-- source: t/histograms.test:2029
EXPLAIN SELECT * FROM tbl_float WHERE col <= 0.0;
--#
-- source: t/histograms.test:2030
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col <= 0.1;
--#
-- source: t/histograms.test:2031
EXPLAIN SELECT * FROM tbl_float WHERE col <= 0.1;
--#
-- source: t/histograms.test:2032
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col <= 0.2;
--#
-- source: t/histograms.test:2033
EXPLAIN SELECT * FROM tbl_float WHERE col <= 0.2;
--#
-- source: t/histograms.test:2034
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col <= 0.3;
--#
-- source: t/histograms.test:2035
EXPLAIN SELECT * FROM tbl_float WHERE col <= 0.3;
--#
-- source: t/histograms.test:2036
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col <= 0.4;
--#
-- source: t/histograms.test:2037
EXPLAIN SELECT * FROM tbl_float WHERE col <= 0.4;
--#
-- source: t/histograms.test:2038
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col <= 0.5;
--#
-- source: t/histograms.test:2039
EXPLAIN SELECT * FROM tbl_float WHERE col <= 0.5;
--#
-- source: t/histograms.test:2040
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col <= 0.6;
--#
-- source: t/histograms.test:2041
EXPLAIN SELECT * FROM tbl_float WHERE col <= 0.6;
--#
-- source: t/histograms.test:2042
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col <= 0.7;
--#
-- source: t/histograms.test:2043
EXPLAIN SELECT * FROM tbl_float WHERE col <= 0.7;
--#
-- source: t/histograms.test:2044
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col <= 0.8;
--#
-- source: t/histograms.test:2045
EXPLAIN SELECT * FROM tbl_float WHERE col <= 0.8;
--#
-- source: t/histograms.test:2046
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col <= 0.9;
--#
-- source: t/histograms.test:2047
EXPLAIN SELECT * FROM tbl_float WHERE col <= 0.9;
--#
-- source: t/histograms.test:2048
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col < 0.0;
--#
-- source: t/histograms.test:2049
EXPLAIN SELECT * FROM tbl_float WHERE col < 0.0;
--#
-- source: t/histograms.test:2050
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col < 0.1;
--#
-- source: t/histograms.test:2051
EXPLAIN SELECT * FROM tbl_float WHERE col < 0.1;
--#
-- source: t/histograms.test:2052
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col < 0.2;
--#
-- source: t/histograms.test:2053
EXPLAIN SELECT * FROM tbl_float WHERE col < 0.2;
--#
-- source: t/histograms.test:2054
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col < 0.3;
--#
-- source: t/histograms.test:2055
EXPLAIN SELECT * FROM tbl_float WHERE col < 0.3;
--#
-- source: t/histograms.test:2056
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col < 0.4;
--#
-- source: t/histograms.test:2057
EXPLAIN SELECT * FROM tbl_float WHERE col < 0.4;
--#
-- source: t/histograms.test:2058
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col < 0.5;
--#
-- source: t/histograms.test:2059
EXPLAIN SELECT * FROM tbl_float WHERE col < 0.5;
--#
-- source: t/histograms.test:2060
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col < 0.6;
--#
-- source: t/histograms.test:2061
EXPLAIN SELECT * FROM tbl_float WHERE col < 0.6;
--#
-- source: t/histograms.test:2062
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col < 0.7;
--#
-- source: t/histograms.test:2063
EXPLAIN SELECT * FROM tbl_float WHERE col < 0.7;
--#
-- source: t/histograms.test:2064
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col < 0.8;
--#
-- source: t/histograms.test:2065
EXPLAIN SELECT * FROM tbl_float WHERE col < 0.8;
--#
-- source: t/histograms.test:2066
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col < 0.9;
--#
-- source: t/histograms.test:2067
EXPLAIN SELECT * FROM tbl_float WHERE col < 0.9;
--#
-- source: t/histograms.test:2068
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col <> 0.0;
--#
-- source: t/histograms.test:2069
EXPLAIN SELECT * FROM tbl_float WHERE col <> 0.0;
--#
-- source: t/histograms.test:2070
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col <> 0.1;
--#
-- source: t/histograms.test:2071
EXPLAIN SELECT * FROM tbl_float WHERE col <> 0.1;
--#
-- source: t/histograms.test:2072
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col <> 0.2;
--#
-- source: t/histograms.test:2073
EXPLAIN SELECT * FROM tbl_float WHERE col <> 0.2;
--#
-- source: t/histograms.test:2074
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col <> 0.3;
--#
-- source: t/histograms.test:2075
EXPLAIN SELECT * FROM tbl_float WHERE col <> 0.3;
--#
-- source: t/histograms.test:2076
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col <> 0.4;
--#
-- source: t/histograms.test:2077
EXPLAIN SELECT * FROM tbl_float WHERE col <> 0.4;
--#
-- source: t/histograms.test:2078
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col <> 0.5;
--#
-- source: t/histograms.test:2079
EXPLAIN SELECT * FROM tbl_float WHERE col <> 0.5;
--#
-- source: t/histograms.test:2080
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col <> 0.6;
--#
-- source: t/histograms.test:2081
EXPLAIN SELECT * FROM tbl_float WHERE col <> 0.6;
--#
-- source: t/histograms.test:2082
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col <> 0.7;
--#
-- source: t/histograms.test:2083
EXPLAIN SELECT * FROM tbl_float WHERE col <> 0.7;
--#
-- source: t/histograms.test:2084
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col <> 0.8;
--#
-- source: t/histograms.test:2085
EXPLAIN SELECT * FROM tbl_float WHERE col <> 0.8;
--#
-- source: t/histograms.test:2086
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col <> 0.9;
--#
-- source: t/histograms.test:2087
EXPLAIN SELECT * FROM tbl_float WHERE col <> 0.9;
--#
-- source: t/histograms.test:2088
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col BETWEEN 0.0 AND 0.0;
--#
-- source: t/histograms.test:2091
EXPLAIN SELECT * FROM tbl_float WHERE col BETWEEN @const AND @const;
--#
-- source: t/histograms.test:2092
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col BETWEEN 0.0 AND 0.1;
--#
-- source: t/histograms.test:2093
EXPLAIN SELECT * FROM tbl_float WHERE col BETWEEN 0.0 AND 0.1;
--#
-- source: t/histograms.test:2094
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col BETWEEN 0.0 AND 0.2;
--#
-- source: t/histograms.test:2095
EXPLAIN SELECT * FROM tbl_float WHERE col BETWEEN 0.0 AND 0.2;
--#
-- source: t/histograms.test:2096
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col BETWEEN 0.0 AND 0.3;
--#
-- source: t/histograms.test:2097
EXPLAIN SELECT * FROM tbl_float WHERE col BETWEEN 0.0 AND 0.3;
--#
-- source: t/histograms.test:2098
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col BETWEEN 0.0 AND 0.4;
--#
-- source: t/histograms.test:2099
EXPLAIN SELECT * FROM tbl_float WHERE col BETWEEN 0.0 AND 0.4;
--#
-- source: t/histograms.test:2100
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col BETWEEN 0.0 AND 0.5;
--#
-- source: t/histograms.test:2101
EXPLAIN SELECT * FROM tbl_float WHERE col BETWEEN 0.0 AND 0.5;
--#
-- source: t/histograms.test:2102
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col BETWEEN 0.0 AND 0.6;
--#
-- source: t/histograms.test:2103
EXPLAIN SELECT * FROM tbl_float WHERE col BETWEEN 0.0 AND 0.6;
--#
-- source: t/histograms.test:2104
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col BETWEEN 0.0 AND 0.7;
--#
-- source: t/histograms.test:2105
EXPLAIN SELECT * FROM tbl_float WHERE col BETWEEN 0.0 AND 0.7;
--#
-- source: t/histograms.test:2106
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col BETWEEN 0.0 AND 0.8;
--#
-- source: t/histograms.test:2107
EXPLAIN SELECT * FROM tbl_float WHERE col BETWEEN 0.0 AND 0.8;
--#
-- source: t/histograms.test:2108
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col BETWEEN 0.0 AND 0.9;
--#
-- source: t/histograms.test:2109
EXPLAIN SELECT * FROM tbl_float WHERE col BETWEEN 0.0 AND 0.9;
--#
-- source: t/histograms.test:2112
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col BETWEEN 0.1 AND 0.9;
--#
-- source: t/histograms.test:2113
EXPLAIN SELECT * FROM tbl_float WHERE col BETWEEN 0.1 AND 0.9;
--#
-- source: t/histograms.test:2114
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col BETWEEN 0.2 AND 0.9;
--#
-- source: t/histograms.test:2115
EXPLAIN SELECT * FROM tbl_float WHERE col BETWEEN 0.2 AND 0.9;
--#
-- source: t/histograms.test:2116
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col BETWEEN 0.3 AND 0.9;
--#
-- source: t/histograms.test:2117
EXPLAIN SELECT * FROM tbl_float WHERE col BETWEEN 0.3 AND 0.9;
--#
-- source: t/histograms.test:2118
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col BETWEEN 0.4 AND 0.9;
--#
-- source: t/histograms.test:2119
EXPLAIN SELECT * FROM tbl_float WHERE col BETWEEN 0.4 AND 0.9;
--#
-- source: t/histograms.test:2120
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col BETWEEN 0.5 AND 0.9;
--#
-- source: t/histograms.test:2121
EXPLAIN SELECT * FROM tbl_float WHERE col BETWEEN 0.5 AND 0.9;
--#
-- source: t/histograms.test:2122
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col BETWEEN 0.6 AND 0.9;
--#
-- source: t/histograms.test:2123
EXPLAIN SELECT * FROM tbl_float WHERE col BETWEEN 0.6 AND 0.9;
--#
-- source: t/histograms.test:2124
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col BETWEEN 0.7 AND 0.9;
--#
-- source: t/histograms.test:2125
EXPLAIN SELECT * FROM tbl_float WHERE col BETWEEN 0.7 AND 0.9;
--#
-- source: t/histograms.test:2126
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col BETWEEN 0.8 AND 0.9;
--#
-- source: t/histograms.test:2127
EXPLAIN SELECT * FROM tbl_float WHERE col BETWEEN 0.8 AND 0.9;
--#
-- source: t/histograms.test:2128
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col BETWEEN 0.9 AND 0.9;
--#
-- source: t/histograms.test:2132
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col IN (0.0,0.1,0.2,0.3,0.4,0.5,0.6,0.7,0.8,0.9);
--#
-- source: t/histograms.test:2133
EXPLAIN SELECT * FROM tbl_float WHERE col IN (0.0,0.1,0.2,0.3,0.4,0.5,0.6,0.7,0.8,0.9);
--#
-- source: t/histograms.test:2134
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col IN (0.2,0.3,0.4,0.5,0.6,0.7,0.8,0.9);
--#
-- source: t/histograms.test:2135
EXPLAIN SELECT * FROM tbl_float WHERE col IN (0.2,0.3,0.4,0.5,0.6,0.7,0.8,0.9);
--#
-- source: t/histograms.test:2136
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col IN (0.3,0.4,0.5,0.6,0.7,0.8,0.9);
--#
-- source: t/histograms.test:2137
EXPLAIN SELECT * FROM tbl_float WHERE col IN (0.3,0.4,0.5,0.6,0.7,0.8,0.9);
--#
-- source: t/histograms.test:2138
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col IN (0.4,0.5,0.6,0.7,0.8,0.9);
--#
-- source: t/histograms.test:2139
EXPLAIN SELECT * FROM tbl_float WHERE col IN (0.4,0.5,0.6,0.7,0.8,0.9);
--#
-- source: t/histograms.test:2140
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col IN (0.5,0.6,0.7,0.8,0.9);
--#
-- source: t/histograms.test:2141
EXPLAIN SELECT * FROM tbl_float WHERE col IN (0.5,0.6,0.7,0.8,0.9);
--#
-- source: t/histograms.test:2142
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col IN (0.6,0.7,0.8,0.9);
--#
-- source: t/histograms.test:2143
EXPLAIN SELECT * FROM tbl_float WHERE col IN (0.6,0.7,0.8,0.9);
--#
-- source: t/histograms.test:2144
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col IN (0.7,0.8,0.9);
--#
-- source: t/histograms.test:2145
EXPLAIN SELECT * FROM tbl_float WHERE col IN (0.7,0.8,0.9);
--#
-- source: t/histograms.test:2146
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col IN (0.8,0.9);
--#
-- source: t/histograms.test:2147
EXPLAIN SELECT * FROM tbl_float WHERE col IN (0.8,0.9);
--#
-- source: t/histograms.test:2148
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col IN (0.9);
--#
-- source: t/histograms.test:2149
EXPLAIN SELECT * FROM tbl_float WHERE col IN (0.9);
--#
-- source: t/histograms.test:2150
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col IN (0.1,0.3,0.5,0.7);
--#
-- source: t/histograms.test:2151
EXPLAIN SELECT * FROM tbl_float WHERE col IN (0.1,0.3,0.5,0.7);
--#
-- source: t/histograms.test:2152
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col IN (0.2,0.4,0.6,0.8);
--#
-- source: t/histograms.test:2153
EXPLAIN SELECT * FROM tbl_float WHERE col IN (0.2,0.4,0.6,0.8);
--#
-- source: t/histograms.test:2154
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col IN (0.2,0.5,0.6);
--#
-- source: t/histograms.test:2155
EXPLAIN SELECT * FROM tbl_float WHERE col IN (0.2,0.5,0.6);
--#
-- source: t/histograms.test:2156
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col IN (0.9,1.0,1.1,1.2,1.3);
--#
-- source: t/histograms.test:2157
EXPLAIN SELECT * FROM tbl_float WHERE col IN (0.9,1.0,1.1,1.2,1.3);
--#
-- source: t/histograms.test:2159
DROP TABLE tbl_float;
--#
-- source: t/histograms.test:2161
CREATE TABLE t1 (col1 BIGINT, col2 BIGINT UNSIGNED, col3 DOUBLE);
--#
-- source: t/histograms.test:2162
INSERT INTO t1 VALUES
  (-9223372036854775808, 0, -1.7976931348623157E+308),
  (9223372036854775806, 18446744073709551614, 1.7976931348623155e+308),
  (9223372036854775807, 18446744073709551615, 1.7976931348623157e+308);
--#
-- source: t/histograms.test:2169
EXPLAIN SELECT * FROM t1 WHERE col1 < 100;
--#
-- source: t/histograms.test:2170
EXPLAIN SELECT * FROM t1 WHERE col2 < 100;
--#
-- source: t/histograms.test:2171
EXPLAIN SELECT * FROM t1 WHERE col3 < 100;
--#
-- source: t/histograms.test:2182
INSERT INTO t1 (col1)
WITH RECURSIVE cte (n, val) AS
(
  SELECT 1, CONCAT(SHA2(RAND(),0), SHA2(RAND(),0))
  UNION ALL
  SELECT n + 1, CONCAT(SHA2(RAND(),0), SHA2(RAND(),0)) FROM cte WHERE n < 10000
)
SELECT val FROM cte;
--#
-- source: t/histograms.test:2196
SELECT
  histogram->>'$."sampling-rate"' < 1.0 AS should_be_true
FROM
  INFORMATION_SCHEMA.COLUMN_STATISTICS;
--#
-- source: t/histograms.test:2214
SELECT JSON_EXTRACT(histogram, '$."number-of-buckets-specified"')
FROM INFORMATION_SCHEMA.column_statistics
WHERE table_name = "t1" AND column_name = "col1";
--#
-- source: t/histograms.test:2247
CREATE TABLE ten (x INT);
--#
-- source: t/histograms.test:2248
INSERT INTO ten VALUES (0), (1), (2), (3), (4), (5), (6), (7), (8), (9);
--#
-- source: t/histograms.test:2250
CREATE TABLE hundred (x INT);
--#
-- source: t/histograms.test:2251
INSERT INTO hundred SELECT 10*ten1.x + ten0.x AS v
FROM ten AS ten1, ten AS ten0 ORDER BY v;
--#
-- source: t/histograms.test:2254
CREATE TABLE ten_thousand (x INT);
--#
-- source: t/histograms.test:2255
INSERT INTO ten_thousand SELECT 100*h1.x + h0.x AS v
FROM hundred AS h1, hundred AS h0 ORDER BY v;
--#
-- source: t/histograms.test:2263
EXPLAIN SELECT * FROM ten WHERE x = -1;
--#
-- source: t/histograms.test:2264
EXPLAIN SELECT * FROM hundred WHERE x = -1;
--#
-- source: t/histograms.test:2265
EXPLAIN SELECT * FROM ten_thousand WHERE x = -1;
--#
-- source: t/histograms.test:2283
EXPLAIN SELECT * FROM ten_thousand WHERE x < -1;
--#
-- source: t/histograms.test:2284
EXPLAIN SELECT * FROM ten_thousand WHERE x BETWEEN -100 AND -1;
--#
-- source: t/histograms.test:2285
EXPLAIN SELECT * FROM ten_thousand WHERE x IN (-2, -1);
--#
-- source: t/histograms.test:2286
EXPLAIN SELECT * FROM ten_thousand WHERE x IN (1, 2, 3);
--#
-- source: t/histograms.test:2288
DROP TABLE ten;
--#
-- source: t/histograms.test:2289
DROP TABLE hundred;
--#
-- source: t/histograms.test:2290
DROP TABLE ten_thousand;
--#
-- source: t/histograms.test:2298
INSERT INTO t1 VALUES (1),(1),(2),(2),(3),(3),(NULL),(NULL);
--#
-- source: t/histograms.test:2303
EXPLAIN SELECT * FROM t1 WHERE col1 = FLOOR(RAND(0));
--#
-- source: t/histograms.test:2307
EXPLAIN SELECT * FROM t1 WHERE col1 <> FLOOR(RAND(0));
--#
-- source: t/histograms.test:2324
DROP TABLE mysql.t1;
--#
-- source: t/histograms.test:2327
CREATE TABLE column_statistics(x INT);
--#
-- source: t/histograms.test:2328
INSERT INTO column_statistics VALUES (1), (2), (3), (4), (5);
--#
-- source: t/histograms.test:2330
EXPLAIN SELECT x AS should_filter_33 FROM column_statistics WHERE x > 0;
--#
-- source: t/histograms.test:2334
SELECT COUNT(*) FROM information_schema.column_statistics;
--#
-- source: t/histograms.test:2337
EXPLAIN SELECT x AS should_filter_100 FROM column_statistics WHERE x > 0;
--#
-- source: t/histograms.test:2341
DROP TABLE column_statistics;
--#
-- source: t/histograms_debug.test:16
SELECT COUNT(*) FROM information_schema.TABLES
WHERE TABLE_SCHEMA = 'test' AND TABLE_NAME = 't1';
--#
-- source: t/histograms_debug.test:36
SELECT COUNT(*) FROM information_schema.COLUMNS
WHERE TABLE_SCHEMA = 'test' AND TABLE_NAME = 't1' AND COLUMN_NAME = 'col2';
--#
-- source: t/histograms_debug.test:76
CREATE TABLE t1 (col1 DOUBLE);
--#
-- source: t/histograms_debug.test:77
INSERT INTO t1 SELECT RAND(1);
--#
-- source: t/histograms_debug.test:78
INSERT INTO t1 SELECT RAND(2) FROM t1;
--#
-- source: t/histograms_debug.test:79
INSERT INTO t1 SELECT RAND(3) FROM t1;
--#
-- source: t/histograms_debug.test:80
INSERT INTO t1 SELECT RAND(4) FROM t1;
--#
-- source: t/histograms_debug.test:81
INSERT INTO t1 SELECT RAND(5) FROM t1;
--#
-- source: t/histograms_debug.test:82
INSERT INTO t1 SELECT RAND(6) FROM t1;
--#
-- source: t/histograms_debug.test:83
INSERT INTO t1 SELECT RAND(7) FROM t1;
--#
-- source: t/histograms_debug.test:84
INSERT INTO t1 SELECT RAND(8) FROM t1;
--#
-- source: t/histograms_debug.test:85
INSERT INTO t1 SELECT RAND(9) FROM t1;
--#
-- source: t/histograms_debug.test:86
INSERT INTO t1 SELECT RAND(10) FROM t1;
--#
-- source: t/histograms_debug.test:149
SELECT OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME, COLUMN_NAME
  FROM performance_schema.metadata_locks
  WHERE LOCK_TYPE = "EXCLUSIVE"
    AND OBJECT_TYPE = "COLUMN STATISTICS"
  ORDER BY OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME, COLUMN_NAME;
--#
-- source: t/histograms_debug.test:168
SELECT OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME, INDEX_NAME
  FROM performance_schema.events_waits_current
  WHERE OBJECT_TYPE = "COLUMN STATISTICS"
  ORDER BY OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME, INDEX_NAME;
--#
-- source: t/histograms_debug.test:193
CREATE TABLE t1(col1 INT);
--#
-- source: t/histograms_debug.test:196
INSERT INTO t1 (col1) VALUES (1);
--#
-- source: t/histograms_debug.test:212
CREATE TABLE mysqltest.t1 (i INT);
--#
-- source: t/histograms_debug.test:213
INSERT INTO mysqltest.t1 VALUES (1), (2), (3);
--#
-- source: t/histograms_debug.test:215
CREATE TABLE mysqltest.t2 (j INT);
--#
-- source: t/histograms_debug.test:225
SELECT object_type, object_schema, object_name, column_name, lock_type
  FROM performance_schema.metadata_locks
  WHERE object_schema = "mysqltest"
  ORDER BY object_type, object_schema, object_name, column_name, lock_type;
--#
-- source: t/histograms_debug.test:238
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "Waiting for table metadata lock" and
        info = "ANALYZE TABLE mysqltest.t1 DROP HISTOGRAM ON i";
--#
-- source: t/histograms_debug.test:274
CREATE TABLE all_types (
  col_bool BOOLEAN,
  col_bit BIT(4),
  col_tinyint TINYINT,
  col_smallint SMALLINT,
  col_mediumint MEDIUMINT,
  col_integer INTEGER,
  col_bigint BIGINT,
  col_tinyint_unsigned TINYINT UNSIGNED,
  col_smallint_unsigned SMALLINT UNSIGNED,
  col_mediumint_unsigned MEDIUMINT UNSIGNED,
  col_integer_unsigned INTEGER UNSIGNED,
  col_bigint_unsigned BIGINT UNSIGNED,
  col_float FLOAT,
  col_double DOUBLE,
  col_decimal DECIMAL(2, 2),
  col_date DATE,
  col_time TIME,
  col_year YEAR,
  col_datetime DATETIME,
  col_timestamp TIMESTAMP NULL,
  col_char CHAR(255),
  col_varchar VARCHAR(255),
  col_tinytext TINYTEXT,
  col_text TEXT,
  col_mediumtext MEDIUMTEXT,
  col_longtext LONGTEXT,
  col_binary BINARY(255),
  col_varbinary VARBINARY(255),
  col_tinyblob TINYBLOB,
  col_blob BLOB,
  col_mediumblob MEDIUMBLOB,
  col_longblob LONGBLOB,
  col_enum ENUM('zero', 'one', 'two'),
  col_set SET('zero', 'one', 'two')
);
--#
-- source: t/histograms_debug.test:315
INSERT INTO all_types VALUES (
  FALSE,                 
  b'0000',               
  0,                     
  0,                     
  0,                     
  0,                     
  0,                     
  0,                     
  0,                     
  0,                     
  0,                     
  0,                     
  0,                     
  0,                     
  00.00,                 
  '1000-01-01',          
  '00:00:00.000000',     
  1901,                  
  '1000-01-01 00:00:00', 
  '1971-01-01 00:00:00', 
  '0',                   
  '0',                   
  '0',                   
  '0',                   
  '0',                   
  '0',                   
  '0',                   
  '0',                   
  '0',                   
  '0',                   
  '0',                   
  '0',                   
  'zero',                 
  'zero'                  
);
--#
-- source: t/histograms_debug.test:352
INSERT INTO all_types VALUES (
  TRUE,                  
  b'0001',               
  1,                     
  1,                     
  1,                     
  1,                     
  1,                     
  1,                     
  1,                     
  1,                     
  1,                     
  1,                     
  1,                     
  1,                     
  00.01,                 
  '1001-01-01',          
  '00:00:00.000001',     
  1902,                  
  '1001-01-01 00:00:00', 
  '1971-01-01 00:00:01', 
  '1',                   
  '1',                   
  '1',                   
  '1',                   
  '1',                   
  '1',                   
  '1',                   
  '1',                   
  '1',                   
  '1',                   
  '1',                   
  '1',                   
  'one',                 
  'one'                  
);
--#
-- source: t/histograms_debug.test:389
INSERT INTO all_types VALUES (
  TRUE,                  
  b'0010',               
  2,                     
  2,                     
  2,                     
  2,                     
  2,                     
  2,                     
  2,                     
  2,                     
  2,                     
  2,                     
  2,                     
  2,                     
  00.02,                 
  '1002-01-01',          
  '00:00:00.000002',     
  1903,                  
  '1002-01-01 00:00:00', 
  '1971-01-01 00:00:02', 
  '2',                   
  '2',                   
  '2',                   
  '2',                   
  '2',                   
  '2',                   
  '2',                   
  '2',                   
  '2',                   
  '2',                   
  '2',                   
  '2',                   
  'two',                 
  'two'                  
);
--#
-- source: t/histograms_debug.test:504
SELECT schema_name, table_name, column_name,
JSON_EXTRACT(histogram, '$."histogram-type"') AS should_be_singleton
FROM information_schema.column_statistics;
--#
-- source: t/histograms_debug.test:622
SELECT schema_name, table_name, column_name,
JSON_EXTRACT(histogram, '$."histogram-type"') AS should_be_equiheight
FROM information_schema.column_statistics;
--#
-- source: t/histograms_debug.test:632
CREATE TABLE t(x VARCHAR(8));
--#
-- source: t/histograms_debug.test:662
CREATE TABLE t1(x TEXT);
--#
-- source: t/histograms_debug.test:663
INSERT INTO t1 VALUES ("1");
--#
-- source: t/histograms_debug.test:665
SELECT * FROM t1 AS a JOIN t1 AS b ON a.x = REVERSE(1);
--#
-- source: t/host_cache_size_functionality.test:30
SELECT COUNT(@@GLOBAL.Host_Cache_Size);
--#
-- source: t/host_cache_size_functionality.test:35
select @@global.Host_Cache_Size=@Default_host_cache_size;
--#
-- source: t/host_cache_size_functionality.test:52
SELECT @@GLOBAL.Host_Cache_Size;
--#
-- source: t/host_cache_size_functionality.test:86
SELECT @@GLOBAL.Host_Cache_Size = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='Host_Cache_Size';
--#
-- source: t/host_cache_size_functionality.test:94
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='Host_Cache_Size';
--#
-- source: t/host_cache_size_functionality.test:103
SELECT @@Host_Cache_Size = @@GLOBAL.Host_Cache_Size;
--#
-- source: t/host_cache_size_functionality.test:107
SELECT COUNT(@@local.Host_Cache_Size);
--#
-- source: t/host_cache_size_functionality.test:111
SELECT COUNT(@@SESSION.Host_Cache_Size);
--#
-- source: t/host_cache_size_functionality.test:118
SELECT Host_Cache_Size;
--#
-- source: t/hostname_length.test:38
SELECT DEFINER FROM INFORMATION_SCHEMA.EVENTS WHERE EVENT_NAME='e1';
--#
-- source: t/hostname_length.test:54
SELECT ROUTINE_NAME, DEFINER
  FROM INFORMATION_SCHEMA.ROUTINES
  WHERE ROUTINE_NAME LIKE 'p1';
--#
-- source: t/hostname_length.test:71
SELECT ROUTINE_NAME, DEFINER
  FROM INFORMATION_SCHEMA.ROUTINES
  WHERE ROUTINE_NAME LIKE 'f1';
--#
-- source: t/hostname_length.test:88
SELECT TABLE_NAME, DEFINER FROM INFORMATION_SCHEMA.VIEWS
  WHERE TABLE_NAME LIKE 'v1';
--#
-- source: t/hostname_length.test:107
SELECT TRIGGER_NAME, DEFINER FROM INFORMATION_SCHEMA.TRIGGERS
  WHERE TRIGGER_NAME LIKE 'trg1';
--#
-- source: t/hostname_length.test:140
SELECT host,user,length(authentication_string) FROM mysql.user
  WHERE user LIKE 'some_user_name%' ORDER BY host,user,authentication_string;
--#
-- source: t/hostname_length.test:147
SELECT host,db,user FROM mysql.db
  WHERE user LIKE 'some_user_name%' ORDER BY host,db,user;
--#
-- source: t/hostname_length.test:154
SELECT host,db,user,table_name FROM mysql.tables_priv
  WHERE user LIKE 'some_user_name%' ORDER BY host,db,user,table_name;
--#
-- source: t/hostname_length.test:161
SELECT host,db,user,table_name,column_name FROM mysql.columns_priv
  WHERE user LIKE 'some_user_name%'
  ORDER BY host,db,user,table_name,column_name;
--#
-- source: t/hostname_length.test:169
SELECT GRANTEE FROM INFORMATION_SCHEMA.USER_PRIVILEGES
 WHERE GRANTEE LIKE "\'some_user_name%";
--#
-- source: t/hostname_length.test:171
SELECT GRANTEE FROM INFORMATION_SCHEMA.SCHEMA_PRIVILEGES
 WHERE GRANTEE LIKE "\'some_user_name%";
--#
-- source: t/hostname_length.test:173
SELECT GRANTEE FROM INFORMATION_SCHEMA.TABLE_PRIVILEGES
 WHERE GRANTEE LIKE "\'some_user_name%";
--#
-- source: t/hostname_length.test:175
SELECT GRANTEE FROM INFORMATION_SCHEMA.COLUMN_PRIVILEGES
 WHERE GRANTEE LIKE "\'some_user_name%";
--#
-- source: t/hostname_length.test:213
SELECT USER, HOST, COUNT(*) > 0  FROM mysql.global_grants
  WHERE USER LIKE 'some_user_name%' AND HOST LIKE 'host_%' GROUP BY USER, HOST;
--#
-- source: t/hostname_length.test:216
SELECT * FROM mysql.global_grants WHERE USER LIKE 'some_user_name%';
--#
-- source: t/hostname_length.test:224
SELECT User, Host FROM mysql.password_history WHERE User='pass_hist_user';
--#
-- source: t/hostname_length.test:241
SELECT * FROM mysql.servers ORDER BY SERVER_NAME;
--#
-- source: t/hostname_length.test:253
SELECT User, Host FROM mysql.procs_priv WHERE User LIKE 'some_user_name%';
--#
-- source: t/hostname_length.test:265
SELECT * FROM mysql.proxies_priv WHERE user ='some_user_name';
--#
-- source: t/hostname_length.test:267
SELECT * FROM mysql.proxies_priv WHERE Proxied_user ='some_user_name';
--#
-- source: t/hostname_length_ipv4.test:52
SELECT host FROM performance_schema.hosts WHERE host LIKE 'aaaa%';
--#
-- source: t/hostname_length_ipv4.test:53
SELECT user, host FROM performance_schema.accounts WHERE user='rick';
--#
-- source: t/hostname_length_ipv4.test:54
SELECT ip, host FROM performance_schema.host_cache WHERE host LIKE 'aaaa%';
--#
-- source: t/hostname_length_ipv6.test:54
SELECT user, host FROM performance_schema.accounts WHERE user='morty';
--#
-- source: t/hypergraph_bugs.test:15
INSERT INTO t1 VALUES (1),(2),(5);
--#
-- source: t/hypergraph_bugs.test:30
SELECT
IF(TRACE LIKE '%Left join [companion set %] (extra join condition = (t1.a = 5) AND (t2.a = 5))%',
   'OK', TRACE)
FROM INFORMATION_SCHEMA.OPTIMIZER_TRACE;
--#
-- source: t/hypergraph_bugs.test:39
CREATE TABLE t0 (a0 INTEGER);
--#
-- source: t/hypergraph_bugs.test:40
CREATE TABLE t1 (a1 INTEGER);
--#
-- source: t/hypergraph_bugs.test:41
CREATE TABLE t2 (a2 INTEGER);
--#
-- source: t/hypergraph_bugs.test:42
CREATE TABLE t3 (a3 INTEGER);
--#
-- source: t/hypergraph_bugs.test:43
INSERT INTO t0 VALUES (0),(1);
--#
-- source: t/hypergraph_bugs.test:52
SELECT * FROM t0, t1 LEFT JOIN (t2,t3) ON a1=5 WHERE a0=a1 AND a0=1;
--#
-- source: t/hypergraph_bugs.test:53
DROP TABLE t0,t1,t2,t3;
--#
-- source: t/hypergraph_bugs.test:59
CREATE TABLE t1 (f1 INTEGER);
--#
-- source: t/hypergraph_bugs.test:77
CREATE TABLE t1 (f1 YEAR);
--#
-- source: t/hypergraph_bugs.test:90
SELECT 1
FROM t1 LEFT JOIN (SELECT t2.*
                   FROM (t1 AS t2 INNER JOIN t1 AS t3 ON (t3.f1 = t2.f1))
                   WHERE (t3.f1 <> 1 OR t2.f1 > t2.f1)) AS dt
ON (t1.f1 = dt.f1);
--#
-- source: t/hypergraph_bugs.test:109
SELECT * FROM t1
WHERE t1.f1 NOT IN (SELECT t2.f1
                    FROM (t1 AS t2 JOIN t1 AS t3 ON (t3.f1 = t2.f1))
                    WHERE (t3.f1 <> t2.f1 OR t3.f1 < t2.f1));
--#
-- source: t/hypergraph_bugs.test:139
INSERT INTO t VALUES (1, 10), (2, 20), (3, 30);
--#
-- source: t/hypergraph_bugs.test:146
SELECT * FROM
  t RIGHT JOIN
  (SELECT MAX(y) AS m FROM t WHERE FALSE GROUP BY x) AS dt
  ON t.x = dt.m;
--#
-- source: t/hypergraph_bugs.test:159
SELECT * FROM
  t LEFT JOIN
  (SELECT MAX(y) AS m FROM t WHERE FALSE GROUP BY x) AS dt
  ON t.x = dt.m;
--#
-- source: t/hypergraph_bugs.test:171
SELECT * FROM
  t AS t1 LEFT JOIN
  (t AS t2
   INNER JOIN (SELECT MAX(y) AS m FROM t WHERE FALSE GROUP BY x) AS dt
   ON t2.x = dt.m)
  ON t1.x = t2.y;
--#
-- source: t/hypergraph_bugs.test:207
CREATE TABLE t1 (a INT, ah INT, ai INT, KEY ix1(ai));
--#
-- source: t/hypergraph_bugs.test:209
INSERT INTO t1 SELECT k%25, k%25, K%25 FROM
  (SELECT num1.n+num2.n*10 k FROM num num1, num num2) d1;
--#
-- source: t/hypergraph_bugs.test:212
CREATE TABLE t2 (b INT, bh INT, bi INT, KEY ix2(bi));
--#
-- source: t/hypergraph_bugs.test:214
INSERT INTO t2 SELECT k%25, k%25, k%25 FROM
  (SELECT num1.n+num2.n*10 k FROM num num1, num num2, num num3) d1;
--#
-- source: t/hypergraph_bugs.test:273
DROP TABLE num, t1, t2;
--#
-- source: t/hypergraph_bugs.test:280
CREATE TABLE t1 (f1 INTEGER, f2 INTEGER);
--#
-- source: t/hypergraph_bugs.test:283
SELECT f1 FROM t1
WHERE EXISTS (SELECT t2.f1
              FROM (t1 AS t2 JOIN t1 AS t3 ON (t3.f1 = t2.f2))
              LEFT JOIN t1 AS t4 ON TRUE
              WHERE t4.f1 = t3.f1 OR t3.f2 >= t2.f2)
GROUP BY f1;
--#
-- source: t/hypergraph_bugs.test:301
CREATE TABLE t1 (pk INT PRIMARY KEY AUTO_INCREMENT, x INT);
--#
-- source: t/hypergraph_bugs.test:310
WITH subq AS (
  SELECT * FROM t2
  WHERE x IN (SELECT t1.pk FROM t1, t2 AS t3 WHERE t1.x = t3.x)
)
SELECT 1 FROM subq LEFT JOIN t2 AS t4 ON TRUE WHERE subq.x = t4.x;
--#
-- source: t/hypergraph_bugs.test:332
SELECT 1
FROM (SELECT * FROM t1
      WHERE f1 IN (SELECT t1.f1 FROM (t1 AS t2 JOIN t1 AS t3 ON t3.f1 = t2.f2)
                   LEFT JOIN t1 AS t4 ON TRUE
                   WHERE (t3.f2 <> t3.f2 OR t4.f2 = t2.f2))) AS t5 JOIN t1 AS t6
ON TRUE;
--#
-- source: t/hypergraph_bugs.test:350
CREATE TABLE t1 (x INTEGER NOT NULL);
--#
-- source: t/hypergraph_bugs.test:351
CREATE TABLE t2 (y INTEGER, z INTEGER);
--#
-- source: t/hypergraph_bugs.test:353
SELECT 1 IN (
  SELECT COUNT(*) FROM t1 WHERE x NOT IN (
    SELECT 1 FROM t2 WHERE y <> y OR z <> z));
--#
-- source: t/hypergraph_bugs.test:366
CREATE TABLE t (table_id BIGINT UNSIGNED);
--#
-- source: t/hypergraph_bugs.test:367
SELECT   1
FROM t AS t1 JOIN t AS t2 USING (table_id)
     JOIN INFORMATION_SCHEMA.INNODB_TABLES AS t3 USING (table_id)
     JOIN INFORMATION_SCHEMA.INNODB_TABLES AS t4 USING (table_id)
     JOIN INFORMATION_SCHEMA.INNODB_TABLES AS t5 USING (table_id)
     JOIN INFORMATION_SCHEMA.INNODB_TABLES AS t6 USING (table_id)
     JOIN INFORMATION_SCHEMA.INNODB_TABLES AS t7 USING (table_id)
     JOIN INFORMATION_SCHEMA.INNODB_TABLES AS t8 USING (table_id);
--#
-- source: t/hypergraph_bugs.test:381
CREATE TABLE t0 (x INT) ENGINE = MyISAM;
--#
-- source: t/hypergraph_bugs.test:382
CREATE TABLE t1 (x INT) ENGINE = InnoDB;
--#
-- source: t/hypergraph_bugs.test:383
SELECT   1
FROM t0 AS a NATURAL JOIN
     t0 AS b NATURAL JOIN
     t0 AS c NATURAL JOIN
     t0 AS d NATURAL JOIN
     t0 AS e NATURAL JOIN
     t0 AS f NATURAL JOIN
     t1 AS g NATURAL JOIN
     t1 AS h;
--#
-- source: t/hypergraph_bugs.test:405
INSERT INTO t1 SELECT n,n FROM num UNION SELECT n+10,n+10 FROM num;
--#
-- source: t/hypergraph_bugs.test:407
CREATE TABLE t2 (a INT, b INT);
--#
-- source: t/hypergraph_bugs.test:420
DROP TABLE t1,t2,num;
--#
-- source: t/hypergraph_bugs.test:430
CREATE TABLE t1(a INT, b INT, c INT);
--#
-- source: t/hypergraph_bugs.test:434
INSERT INTO t1 SELECT NULL, x1.n+x2.n*10, NULL FROM num10 x1, num10 x2;
--#
-- source: t/hypergraph_bugs.test:435
INSERT INTO t1 VALUES (NULL, 0, 0);
--#
-- source: t/hypergraph_bugs.test:463
DROP TABLE num10, t1;
--#
-- source: t/hypergraph_bugs.test:467
INSERT INTO t2 VALUES (0, 0), (0, 1), (1, 2), (NULL, 3), (NULL, 4), (NULL, 5);
--#
-- source: t/hypergraph_bugs.test:484
CREATE TABLE num10 (n INT PRIMARY KEY);
--#
-- source: t/hypergraph_bugs.test:488
CREATE TABLE t1(
  a INT,
  b INT,
  c INT,
  d INT,
  e INT,
  f INT,
  g INT,
  h INT,
  v VARCHAR(5),
  PRIMARY KEY(a,b,c),
  KEY k1 (e,f,g),
  UNIQUE KEY k2(h)
);
--#
-- source: t/hypergraph_bugs.test:503
INSERT INTO t1
  SELECT k%25, k%50, k, k, k%25, k%50, k, k, CAST( k%25 AS CHAR(5))
  FROM (select x1.n*10+x2.n k from num10 x1, num10 x2) d1;
--#
-- source: t/hypergraph_bugs.test:605
CREATE TABLE t2(x INT, y INT, z INT, KEY (x, y), KEY(y, x));
--#
-- source: t/hypergraph_bugs.test:607
INSERT INTO t2(x, y) VALUES (1, 1), (2, 2), (3, 3), (4, 4);
--#
-- source: t/hypergraph_bugs.test:609
CREATE TABLE t3 AS SELECT * FROM t2;
--#
-- source: t/hypergraph_bugs.test:616
DROP TABLE t1, t2, t3, num10;
--#
-- source: t/hypergraph_bugs.test:623
CREATE TABLE t1(
       a INT PRIMARY KEY,
       b INT,
       KEY(b),
       c INT
);
--#
-- source: t/hypergraph_bugs.test:630
INSERT INTO t1
WITH RECURSIVE qn(n) AS (SELECT 1 UNION ALL SELECT n+1 FROM qn WHERE n<100)
SELECT n,  n%5, n%7 FROM qn;
--#
-- source: t/hypergraph_bugs.test:655
CREATE TABLE t1(
  a INT PRIMARY KEY,
  b VARCHAR(128),
  c INT
);
--#
-- source: t/hypergraph_bugs.test:661
INSERT INTO t1 SELECT k, CAST(100+k AS CHAR(10)), k
FROM (SELECT x1.n+x2.n*10 AS k FROM num x1, num x2) d1;
--#
-- source: t/hypergraph_bugs_debug.test:9
INSERT INTO t VALUES (0), (1), (2), (3), (4), (5), (6), (7), (8), (9);
--#
-- source: t/hypergraph_bugs_debug.test:13
CREATE TABLE t3 (x INT);
--#
-- source: t/hypergraph_bugs_debug.test:15
INSERT INTO t1 SELECT 10*tens.x + ones.x FROM t AS ones, t AS tens;
--#
-- source: t/hypergraph_bugs_debug.test:16
INSERT INTO t2 SELECT 10*tens.x + ones.x FROM t AS ones, t AS tens;
--#
-- source: t/hypergraph_bugs_debug.test:17
INSERT INTO t3 SELECT 10*tens.x + ones.x FROM t AS ones, t AS tens;
--#
-- source: t/hypergraph_bugs_debug.test:40
DROP TABLE t, t1, t2, t3;
--#
-- source: t/hypergraph_compiled_out.test:22
CREATE TABLE t2 (a INT PRIMARY KEY, c INT);
--#
-- source: t/hypergraph_compiled_out.test:23
INSERT INTO t1 VALUES (1,10),(2,20),(3,30);
--#
-- source: t/hypergraph_compiled_out.test:24
INSERT INTO t2 VALUES (1,100),(2,200),(4,400);
--#
-- source: t/hypergraph_compiled_out.test:27
SELECT   t1.a
  FROM t1 JOIN t2 ON t1.a=t2.a
  WHERE t1.b >= 20;
--#
-- source: t/hypergraph_compiled_out.test:45
SELECT COUNT(*)
  FROM INFORMATION_SCHEMA.OPTIMIZER_TRACE
  WHERE TRACE LIKE '%Constructed hypergraph%';
--#
-- source: t/hypergraph_cost_constants.test:27
INSERT INTO t VALUES (0), (1), (2);
--#
-- source: t/hypergraph_cost_constants.test:44
UPDATE mysql.engine_cost SET cost_value = 2*default_value;
--#
-- source: t/hypergraph_cost_constants.test:53
UPDATE mysql.engine_cost SET cost_value = DEFAULT;
--#
-- source: t/hypergraph_cost_constants.test:61
CREATE TABLE t(x INT PRIMARY KEY);
--#
-- source: t/hypergraph_cost_constants.test:79
UPDATE mysql.server_cost SET cost_value = 2*default_value;
--#
-- source: t/hypergraph_cost_constants.test:88
UPDATE mysql.server_cost SET cost_value = DEFAULT;
--#
-- source: t/hypergraph_cost_model.test:16
CREATE TABLE thousand (x INT);
--#
-- source: t/hypergraph_cost_model.test:17
INSERT INTO thousand SELECT 100*hundreds.x + 10*tens.x + ones.x FROM ten AS hundreds, ten AS tens, ten AS ones;
--#
-- source: t/hypergraph_cost_model.test:46
CREATE TABLE t2 (c1 INT, c2 INT, c3 INT, c4 INT, c5 INT, c6 INT, c7 INT, c8 INT, c9 INT, c10 INT);
--#
-- source: t/hypergraph_cost_model.test:47
INSERT INTO t2 VALUES (1, 1, 1, 1, 1, 1, 1, 1, 1, 1), (1, 1, 1, 1, 1, 1, 1, 1, 1, 1),
(1, 1, 1, 1, 1, 1, 1, 1, 1, 1), (1, 1, 1, 1, 1, 1, 1, 1, 1, 1);
--#
-- source: t/hypergraph_cost_model.test:71
CREATE TABLE t1 (p INT PRIMARY KEY, s0 INT, s1 INT, s2 INT, c INT, KEY(s0), KEY(s1,s2));
--#
-- source: t/hypergraph_cost_model.test:72
INSERT INTO t1 SELECT x, x, x, x, x FROM thousand;
--#
-- source: t/hypergraph_cost_model.test:136
CREATE TABLE t1 (c1 INT, c2 INT, c3 INT, c4 INT, c5 INT);
--#
-- source: t/hypergraph_cost_model.test:200
CREATE TABLE t1(c1 INT, c2 INT, c5 INT, c10 INT);
--#
-- source: t/hypergraph_cost_model.test:201
CREATE TABLE t2(c1 INT, c2 INT, c5 INT, c10 INT);
--#
-- source: t/hypergraph_cost_model.test:202
CREATE TABLE t3(c1 INT, c2 INT, c5 INT, c10 INT);
--#
-- source: t/hypergraph_cost_model.test:203
INSERT INTO t1 SELECT x, x DIV 2, x DIV 5, x DIV 10 FROM thousand;
--#
-- source: t/hypergraph_cost_model.test:204
INSERT INTO t2 SELECT c1, c2, c5, c10 FROM t1 WHERE c1 < 200;
--#
-- source: t/hypergraph_cost_model.test:205
INSERT INTO t3 SELECT c1, c2, c5, c10 FROM t1 WHERE c1 < 100;
--#
-- source: t/hypergraph_cost_model.test:229
DROP TABLE thousand;
--#
-- source: t/hypergraph_cost_model_sanity.test:9
CREATE TABLE hundred(x INT);
--#
-- source: t/hypergraph_cost_model_sanity.test:10
INSERT INTO hundred SELECT 10*a.x + b.x FROM ten AS a, ten AS b;
--#
-- source: t/hypergraph_cost_model_sanity.test:12
CREATE TABLE thousand(x INT);
--#
-- source: t/hypergraph_cost_model_sanity.test:13
INSERT INTO thousand SELECT 10*a.x + b.x FROM hundred AS a, ten AS b;
--#
-- source: t/hypergraph_cost_model_sanity.test:15
CREATE TABLE t0(p INT PRIMARY KEY, s INT, c INT, KEY(s));
--#
-- source: t/hypergraph_cost_model_sanity.test:16
INSERT INTO t0 VALUES (0, 0, 0);
--#
-- source: t/hypergraph_cost_model_sanity.test:19
CREATE TABLE t1(p INT PRIMARY KEY, s INT, c INT, KEY(s));
--#
-- source: t/hypergraph_cost_model_sanity.test:20
INSERT INTO t1 SELECT a.x, a.x, a.x FROM ten AS a;
--#
-- source: t/hypergraph_cost_model_sanity.test:23
CREATE TABLE t2(p INT PRIMARY KEY, s INT, c INT, KEY(s));
--#
-- source: t/hypergraph_cost_model_sanity.test:24
INSERT INTO t2 SELECT a.x, a.x, a.x FROM hundred AS a;
--#
-- source: t/hypergraph_cost_model_sanity.test:27
CREATE TABLE t3(p INT PRIMARY KEY, s INT, c INT, KEY(s));
--#
-- source: t/hypergraph_cost_model_sanity.test:28
INSERT INTO t3 SELECT a.x, a.x, a.x FROM thousand AS a;
--#
-- source: t/hypergraph_cost_model_sanity.test:92
CREATE TABLE t_wide(p INT PRIMARY KEY, s INT,
c0 INT, c1 INT, c2 INT, c3 INT, c4 INT, c5 INT, c6 INT, c7 INT,
c8 INT, c9 INT, c10 INT, c11 INT, c12 INT, c13 INT, c14 INT, c15 INT,
KEY(s));
--#
-- source: t/hypergraph_cost_model_sanity.test:97
INSERT INTO t_wide SELECT a.x, a.x,
a.x, a.x, a.x, a.x, a.x, a.x, a.x, a.x,
a.x, a.x, a.x, a.x, a.x, a.x, a.x, a.x
FROM hundred AS a;
--#
-- source: t/hypergraph_cost_model_sanity.test:117
DROP TABLE t_wide;
--#
-- source: t/hypergraph_cost_model_sanity.test:121
CREATE TABLE t(s0 INT, s1 INT, s2 INT, s3 INT, KEY(s0), KEY(s1), KEY(s2), KEY(s3));
--#
-- source: t/hypergraph_cost_model_sanity.test:122
INSERT INTO t SELECT a.x, a.x DIV 10, a.x DIV 100, a.x DIV 1000 FROM thousand AS a;
--#
-- source: t/hypergraph_cost_model_sanity.test:137
DROP TABLE ten, hundred, thousand, t0, t1, t2, t3;
--#
-- source: t/hypergraph_index_on_derived.test:15
(SELECT 1 UNION ALL SELECT n+1 FROM qn WHERE n<25)
SELECT n,REGEXP_SUBSTR(trace,
'"(.*considered during planning| - <auto_key[0-9]+> : ).*',1,n) AS line
FROM qn, INFORMATION_SCHEMA.OPTIMIZER_TRACE ORDER BY n) dt
WHERE line IS NOT NULL;
--#
-- source: t/hypergraph_index_on_derived.test:23
CREATE TABLE t1 (a INT primary key, b INT, c INT, d INT);
--#
-- source: t/hypergraph_index_on_derived.test:25
INSERT INTO t1
WITH RECURSIVE qn(n) AS
(SELECT 0 UNION ALL SELECT n+1 FROM qn WHERE n<100)
SELECT n, n%11, n%13, n%17 FROM qn;
--#
-- source: t/hypergraph_index_on_derived.test:63
INSERT INTO t1 VALUES (0,0), (1,2), (2,2);
--#
-- source: t/hypergraph_index_on_derived.test:68
CREATE VIEW v1 AS SELECT MAX(a) m, b FROM t1 GROUP BY b;
--#
-- source: t/hypergraph_index_on_derived.test:108
SELECT MAX(t1.f1), (SELECT COUNT(f1) FROM t1) FROM
  (t1 JOIN (SELECT * FROM (SELECT DISTINCT * FROM t1) AS dt) AS t2 ON 1)
  WHERE ((SELECT f1 FROM t1) IS NULL);
--#
-- source: t/hypergraph_index_on_derived.test:119
CREATE TABLE t (f1 INT PRIMARY KEY, f2 INT);
--#
-- source: t/hypergraph_index_on_derived.test:120
INSERT INTO t VALUES (1, 1), (2, 3), (3, 2), (4, 4);
--#
-- source: t/hypergraph_index_on_derived.test:122
SELECT   *
FROM t AS t1,
     t AS t2,
     (SELECT * FROM t) AS t3
WHERE t3.f1 = t1.f1 + 1 AND t3.f1 = t2.f2;
--#
-- source: t/hypergraph_io_cost.test:13
CREATE VIEW num_1e5 AS
WITH RECURSIVE qn(n) AS (SELECT 0 UNION ALL SELECT n+1 FROM qn WHERE n<1e5)
SELECT n FROM qn;
--#
-- source: t/hypergraph_io_cost.test:17
CREATE TABLE t1(
  pk INT NOT NULL PRIMARY KEY,
  a INT NOT NULL,
  b INT NOT NULL,
  fill VARCHAR(500) NOT NULL,
  KEY k1(a)
) ENGINE=InnoDB, CHARSET=latin1;
--#
-- source: t/hypergraph_io_cost.test:25
INSERT INTO t1
SELECT n, FLOOR(RAND(0)*1e5), FLOOR(RAND(1)*1e5), REPEAT('A',500) FROM num_1e5;
--#
-- source: t/hypergraph_io_cost.test:29
DROP VIEW num_1e5;
--#
-- source: t/hypergraph_io_cost.test:35
SELECT @@innodb_buffer_pool_size=24*1024*1024;
--#
-- source: t/hypergraph_io_cost_debug.test:22
CREATE VIEW num_1e3 AS
WITH RECURSIVE qn(n) AS (SELECT 0 UNION ALL SELECT n+1 FROM qn WHERE n<1e3)
SELECT n FROM qn;
--#
-- source: t/hypergraph_io_cost_debug.test:34
INSERT INTO t1
SELECT n, FLOOR(RAND(0)*1e3), FLOOR(RAND(1)*1e3), REPEAT('A',500) FROM num_1e3;
--#
-- source: t/hypergraph_io_cost_debug.test:42
SELECT check_cost_ratio(@explain50, @explain0, 0.5, 0.05);
--#
-- source: t/hypergraph_io_cost_debug.test:101
SELECT check_cost_ratio(@explain_1_row, @explain_2_rows, 1.0, 0.01);
--#
-- source: t/hypergraph_io_cost_debug.test:125
SELECT check_cost_ratio(@explain_non_covering, @explain_covering, 13.0, 0.05);
--#
-- source: t/hypergraph_io_cost_debug.test:130
CREATE TABLE t2(
  pk INT NOT NULL PRIMARY KEY,
  t1 LONGTEXT
);
--#
-- source: t/hypergraph_io_cost_debug.test:136
INSERT INTO t2
SELECT n, REPEAT('A',12*1024) FROM num_1e3 WHERE n<10;
--#
-- source: t/hypergraph_io_cost_debug.test:145
SELECT check_cost_ratio(@lob, @no_lob, 16.0, 0.05);
--#
-- source: t/hypergraph_io_cost_debug.test:152
DROP VIEW num_1e3;
--#
-- source: t/hypergraph_oom.test:17
CREATE TABLE t1 ( c INTEGER, b INTEGER, a INTEGER, KEY (b), KEY (a) );
--#
-- source: t/hypergraph_oom.test:18
CREATE TABLE t2 ( pk INTEGER, b INTEGER, KEY (pk), KEY (b) );
--#
-- source: t/hypergraph_oom.test:19
CREATE TABLE t3 ( a INTEGER, KEY (a) );
--#
-- source: t/hypergraph_oom.test:20
CREATE TABLE t4 ( b INTEGER, c INTEGER, a INTEGER, pk INTEGER, KEY (b), KEY (a) );
--#
-- source: t/hypergraph_oom.test:21
CREATE TABLE t5 ( b INTEGER, a INTEGER, KEY (b), KEY (a) );
--#
-- source: t/hypergraph_oom.test:22
CREATE TABLE t7 ( pk INTEGER, a INTEGER, KEY (pk), KEY (a) );
--#
-- source: t/hypergraph_oom.test:23
CREATE TABLE t8 ( pk INTEGER, c INTEGER, a INTEGER, b INTEGER, KEY (pk), KEY (b), KEY (a) );
--#
-- source: t/hypergraph_oom.test:24
CREATE TABLE t12 ( b INTEGER, pk INTEGER, c INTEGER, a INTEGER, KEY (pk), KEY (b), KEY (a) );
--#
-- source: t/hypergraph_oom.test:25
CREATE TABLE t13 ( pk INTEGER, a INTEGER, KEY (pk), KEY (a) );
--#
-- source: t/hypergraph_oom.test:27
INSERT INTO t1 VALUES (1,56,1), (0,4,3), (2,79,0), (2,29,1), (0,80,2), (NULL,30,0), (3,2,3), (0,21,2), (2,61,0), (0,37,0), (NULL,85,2), (3,1,2), (2,19,2), (1,72,3), (0,6,3), (2,28,0), (0,84,3), (1,12,2), (3,0,2), (1,96,1), (2,86,3), (2,18,3), (NULL,78,1), (1,47,2), (1,65,2), (1,3,0);
--#
-- source: t/hypergraph_oom.test:28
INSERT INTO t2 VALUES (1,37), (2,42), (3,2), (4,15), (5,53), (6,0), (7,62), (8,14), (9,1), (10,52), (11,10), (12,82), (13,47), (14,63), (15,NULL), (16,23), (17,4), (18,24), (19,35), (20,56), (21,31);
--#
-- source: t/hypergraph_oom.test:29
INSERT INTO t3 VALUES (3), (3), (3), (2), (2), (0), (0), (2), (3), (0), (2), (0), (1), (1), (0), (2), (1), (1), (2), (0);
--#
-- source: t/hypergraph_oom.test:30
INSERT INTO t4 VALUES (15,1,0,1), (49,2,2,2), (7,0,2,3), (24,2,2,4), (21,2,2,5), (58,3,2,6), (59,1,0,7), (14,1,0,8), (23,0,0,9), (80,NULL,NULL,10), (31,3,3,11), (71,1,3,12), (38,1,0,13), (66,0,2,14), (9,1,2,15), (16,2,0,16), (NULL,0,3,17), (99,1,2,18), (NULL,2,3,19), (44,0,1,20), (17,3,0,21), (3,0,1,22), (62,0,1,23), (37,0,3,24), (64,0,0,25), (65,3,2,26), (39,2,0,27), (28,1,3,28), (82,1,1,29), (8,1,3,30), (92,0,2,31), (0,1,3,32), (4,3,1,33), (87,0,2,34), (97,0,3,51), (NULL,0,1,52), (20,2,0,53), (NULL,0,3,54), (1,0,3,55), (NULL,NULL,1,56), (77,1,3,57), (27,2,0,58), (18,NULL,3,59), (47,1,2,60), (2,1,3,61), (NULL,1,1,62), (84,0,1,63), (41,2,2,64), (98,0,1,65), (NULL,3,1,66), (53,3,0,67), (42,3,0,68), (94,2,2,69), (52,0,3,70), (NULL,2,1,71);
--#
-- source: t/hypergraph_oom.test:31
INSERT INTO t5 VALUES (86,0), (37,2), (31,2), (6,3), (2,0), (15,0), (41,1), (78,1), (55,1), (4,1), (5,1), (80,3), (32,1), (NULL,2), (9,2), (38,0), (83,2), (85,1), (44,2), (8,3), (10,2), (96,3);
--#
-- source: t/hypergraph_oom.test:32
INSERT INTO t7 VALUES (1,3), (2,3), (3,3), (4,0), (5,1), (6,2), (7,2), (8,3), (9,2), (10,2), (11,3), (12,1), (13,0), (14,0), (15,2), (16,3), (17,3), (18,3), (19,1), (20,0), (21,2), (22,2), (23,0), (24,2);
--#
-- source: t/hypergraph_oom.test:33
INSERT INTO t8 VALUES (1,0,1,11), (2,0,0,77), (3,3,1,90), (4,3,3,5), (5,2,2,73), (6,1,1,13), (7,2,1,14), (8,0,1,55), (9,2,3,29), (10,0,2,63), (11,1,NULL,76), (12,2,1,10), (13,0,2,41), (14,0,3,50), (15,3,1,0), (16,0,2,18), (17,0,0,61), (18,0,1,80), (19,0,0,9), (20,3,3,NULL), (21,1,1,62), (22,0,NULL,92), (23,2,2,1), (24,0,0,17), (25,1,0,43), (26,2,1,53), (27,1,2,31), (28,1,0,79), (29,2,2,30);
--#
-- source: t/hypergraph_oom.test:34
INSERT INTO t12 VALUES (15,1,3,3), (49,2,1,2), (8,3,1,2), (32,4,0,3), (NULL,5,1,2), (73,6,0,NULL), (3,7,2,1), (25,8,1,2), (5,9,3,2), (71,10,1,0), (85,11,2,0), (89,12,2,3), (39,13,3,0), (18,14,NULL,3), (84,15,3,2), (11,16,0,1), (7,17,2,1), (87,18,3,2), (86,19,1,3), (95,20,1,3), (72,21,1,1), (23,22,0,1), (1,23,2,0), (43,24,1,3), (22,25,3,0), (6,26,1,1), (92,27,3,2), (14,28,3,1), (62,29,0,2), (19,30,3,3);
--#
-- source: t/hypergraph_oom.test:35
INSERT INTO t13 VALUES (1,0), (2,1), (3,0), (4,0), (5,2), (6,0), (7,NULL), (8,1), (9,0), (10,3), (11,2), (12,NULL), (13,0), (14,0), (15,1), (16,1), (17,1), (18,0);
--#
-- source: t/hypergraph_oom.test:39
SELECT DISTINCT
  1
FROM
  t7
  JOIN t8 ON t7.pk = t8.pk
  JOIN t4 AS t6 ON t6.c = t7.pk
  JOIN (
    t4 AS t9
    JOIN t1 AS t10 ON t9.a = t10.a AND t9.b = t10.b
  ) ON t8.a = t10.a AND t6.b = t10.b
  JOIN t8 AS t11 ON t8.b = t11.c
  JOIN t12 ON t8.c = t12.c AND t10.a = t12.a AND t8.b = t12.b
  JOIN t5 ON t5.a = t10.c AND t5.b = t12.pk
  JOIN t13 ON t6.b = t13.pk
  JOIN t4 ON t4.a = t11.a
  JOIN t3 ON t3.a = t10.b
  JOIN t2 ON t2.pk = t7.a
  JOIN t1 ON t1.a = t12.b
WHERE
  t10.c < 8
  AND t6.pk = 6
  AND t2.b <> 3;
--#
-- source: t/hypergraph_oom.test:62
DROP TABLE t1,t2,t3,t4,t5,t7,t8,t12,t13;
--#
-- source: t/ignore_strict.test:35
CREATE TABLE t1 (a int) ENGINE = InnoDB PARTITION BY HASH (a) PARTITIONS 2;
--#
-- source: t/ignore_strict.test:36
INSERT INTO t1 VALUES (0), (1), (2), (3);
--#
-- source: t/ignore_strict.test:37
CREATE VIEW v1 AS SELECT a FROM t1 PARTITION (p0);
--#
-- source: t/ignore_strict.test:41
INSERT INTO v1 VALUES (10),(11);
--#
-- source: t/ignore_strict.test:42
INSERT IGNORE INTO v1 VALUES (10),(11);
--#
-- source: t/ignore_strict.test:43
UPDATE IGNORE v1 SET a=11 WHERE a=2;
--#
-- source: t/ignore_strict.test:55
INSERT INTO t1 VALUES (2), (3), (5);
--#
-- source: t/ignore_strict.test:57
INSERT INTO t1 VALUES (2),(4);
--#
-- source: t/ignore_strict.test:58
INSERT IGNORE INTO t1 VALUES (2),(4);
--#
-- source: t/ignore_strict.test:61
UPDATE t1 SET a=a+1;
--#
-- source: t/ignore_strict.test:62
UPDATE IGNORE t1 SET a=a+1;
--#
-- source: t/ignore_strict.test:69
CREATE TABLE t1 (a INT PRIMARY KEY) ENGINE = InnoDB;
--#
-- source: t/ignore_strict.test:70
CREATE TABLE t2 (b INT, FOREIGN KEY(b) REFERENCES t1(a)) ENGINE = InnoDB;
--#
-- source: t/ignore_strict.test:71
CREATE TABLE t3 (c INT PRIMARY KEY, FOREIGN KEY(c) REFERENCES t2(b)) ENGINE = InnoDB;
--#
-- source: t/ignore_strict.test:72
INSERT INTO t1 VALUES (1), (2), (5);
--#
-- source: t/ignore_strict.test:76
INSERT IGNORE INTO t3 VALUES (1), (2);
--#
-- source: t/ignore_strict.test:78
UPDATE t3 SET c=2 where c=1;
--#
-- source: t/ignore_strict.test:79
UPDATE IGNORE t3 SET c=2 where c=1;
--#
-- source: t/ignore_strict.test:83
DELETE IGNORE FROM t1;
--#
-- source: t/ignore_strict.test:86
UPDATE t2 SET b=b+5;
--#
-- source: t/ignore_strict.test:87
UPDATE IGNORE t2 SET b=b+5;
--#
-- source: t/ignore_strict.test:90
DROP TABLE t3,t2,t1;
--#
-- source: t/ignore_strict.test:94
CREATE TABLE t1 (a INT) ENGINE = InnoDB;
--#
-- source: t/ignore_strict.test:95
INSERT INTO t1 VALUES (1),(NULL),(2);
--#
-- source: t/ignore_strict.test:100
UPDATE IGNORE t1 SET a=NULL WHERE a=0;
--#
-- source: t/ignore_strict.test:105
INSERT IGNORE INTO t1 VALUES (NULL);
--#
-- source: t/ignore_strict.test:107
INSERT IGNORE INTO t1 VALUES (NULL),(3);
--#
-- source: t/ignore_strict.test:110
CREATE TABLE t1(a INT, b INT) ENGINE = InnoDB;
--#
-- source: t/ignore_strict.test:111
CREATE TABLE t2(a INT, b INT NOT NULL) ENGINE = InnoDB;
--#
-- source: t/ignore_strict.test:112
INSERT INTO t1 VALUES(1, NULL),(2,NULL);
--#
-- source: t/ignore_strict.test:113
INSERT INTO t2 VALUES (1,3), (2,4);
--#
-- source: t/ignore_strict.test:116
UPDATE IGNORE t1,t2 SET t2.b=NULL;
--#
-- source: t/ignore_strict.test:127
CREATE TABLE t2 (b INT PRIMARY KEY, FOREIGN KEY(b) REFERENCES t1(a)) ENGINE = InnoDB;
--#
-- source: t/ignore_strict.test:128
CREATE TABLE t3 (c INT PRIMARY KEY) ENGINE = InnoDB;
--#
-- source: t/ignore_strict.test:131
INSERT INTO t3 VALUES (1),(2),(3),(4),(5);
--#
-- source: t/ignore_strict.test:133
CREATE TRIGGER post_insert_t1 AFTER INSERT ON t1
FOR EACH ROW BEGIN
  INSERT INTO t3 VALUES(5);
END|
CREATE TRIGGER post_update_t1 AFTER UPDATE ON t1
FOR EACH ROW BEGIN
  INSERT INTO t3 VALUES(4);
END|
DELIMITER ;|
--error ER_DUP_ENTRY
INSERT IGNORE INTO t1 VALUES(3);
SELECT * FROM t1;
--error ER_DUP_ENTRY
UPDATE IGNORE t1 SET a=3 WHERE a=2;
SELECT * FROM t1;

DROP TRIGGER post_insert_t1;
DROP TRIGGER post_update_t1;

DELIMITER;
--#
-- source: t/ignore_strict.test:657
CREATE PROCEDURE p1()
BEGIN
  
  DECLARE too_few_records CONDITION FOR SQLSTATE '01000';
  SIGNAL too_few_records SET MYSQL_ERRNO = 1261;
END |

DELIMITER ;|

--echo 
CALL p1();

--echo 
DROP PROCEDURE p1;
--echo 
SET sql_mode= @org_mode;

--echo 
--echo 
--echo 
--echo 
CREATE TABLE t1(a INT);
SET @org_safe_updates= @@sql_safe_updates;
SET SESSION sql_safe_updates=ON;

--error ER_UPDATE_WITHOUT_KEY_IN_SAFE_MODE
DELETE IGNORE FROM t1 WHERE a=1;
DROP TABLE t1;
SET sql_safe_updates= @org_safe_updates;

--echo 
--echo 
--echo 
CREATE TABLE t1(c0 INT);
INSERT INTO t1 VALUES (1), (2);
SET @@SESSION.OPTIMIZER_SWITCH = 'subquery_to_derived=on';
--error ER_SUBQUERY_NO_1_ROW
INSERT IGNORE INTO t1 (SELECT (SELECT t1.c0 FROM t1) FROM t1);
SET @@SESSION.OPTIMIZER_SWITCH = 'subquery_to_derived=default';
DROP TABLE t1;
--#
-- source: t/implicit_char_to_num_conversion.test:17
DROP TABLE IF EXISTS t5;
--#
-- source: t/implicit_char_to_num_conversion.test:26
INSERT INTO t5 VALUES (0), (1), (2);
--#
-- source: t/implicit_char_to_num_conversion.test:27
SELECT HEX(c1) FROM t5 ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:31
SELECT HEX(c1) FROM t5 WHERE c1 = b'1' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:32
SELECT HEX(c1) FROM t5 WHERE c1 <=> b'1' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:33
SELECT HEX(c1) FROM t5 WHERE c1 != b'1' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:36
SELECT HEX(c1) FROM t5 WHERE c1 >= '1' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:37
SELECT HEX(c1) FROM t5 WHERE c1 <= '1' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:38
SELECT HEX(c1) FROM t5 WHERE c1 < '1' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:39
SELECT HEX(c1) FROM t5 WHERE c1 > '0' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:45
INSERT INTO t5 VALUES (95.95), (-10.10), (1), (0);
--#
-- source: t/implicit_char_to_num_conversion.test:46
SELECT c1 FROM t5 ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:52
SELECT c1 FROM t5 WHERE c1 >= '95' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:53
SELECT c1 FROM t5 WHERE c1 <= '10.10' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:54
SELECT c1 FROM t5 WHERE c1 != '1' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:55
SELECT c1 FROM t5 WHERE c1 < '1' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:56
SELECT c1 FROM t5 WHERE c1 > '0' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:62
INSERT INTO t5 VALUES (95), (10),(11),(-8);
--#
-- source: t/implicit_char_to_num_conversion.test:65
SELECT c1 FROM t5 WHERE c1 = '10' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:66
SELECT c1 FROM t5 WHERE c1 <=> '10' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:68
SELECT c1 FROM t5 WHERE c1 <= '11' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:69
SELECT c1 FROM t5 WHERE c1 != '-8' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:70
SELECT c1 FROM t5 WHERE c1 < '11' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:71
SELECT c1 FROM t5 WHERE c1 > '10' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:77
INSERT INTO t5 VALUES (395), (-200), (100), (111);
--#
-- source: t/implicit_char_to_num_conversion.test:80
SELECT c1 FROM t5 WHERE c1 = '100' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:81
SELECT c1 FROM t5 WHERE c1 <=> '100' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:82
SELECT c1 FROM t5 WHERE c1 >= '395' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:83
SELECT c1 FROM t5 WHERE c1 <= '-200' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:84
SELECT c1 FROM t5 WHERE c1 != '100' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:85
SELECT c1 FROM t5 WHERE c1 < '111' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:86
SELECT c1 FROM t5 WHERE c1 > '111' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:92
INSERT INTO t5 VALUES (-8388607), (311),(215),(88608);
--#
-- source: t/implicit_char_to_num_conversion.test:95
SELECT c1 FROM t5 WHERE c1 = '311' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:96
SELECT c1 FROM t5 WHERE c1 <=> '311' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:97
SELECT c1 FROM t5 WHERE c1 >= '215' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:98
SELECT c1 FROM t5 WHERE c1 <= '88608' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:99
SELECT c1 FROM t5 WHERE c1 != '-8388607' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:100
SELECT c1 FROM t5 WHERE c1 < '215' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:101
SELECT c1 FROM t5 WHERE c1 > '215' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:107
INSERT INTO t5 VALUES (-2147483647), (1011),(15),(9388607);
--#
-- source: t/implicit_char_to_num_conversion.test:110
SELECT c1 FROM t5 WHERE c1 = '9388607' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:111
SELECT c1 FROM t5 WHERE c1 <=> '9388607' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:112
SELECT c1 FROM t5 WHERE c1 >= '15' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:113
SELECT c1 FROM t5 WHERE c1 <= '1011' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:114
SELECT c1 FROM t5 WHERE c1 != '-2147483647' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:115
SELECT c1 FROM t5 WHERE c1 < '15' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:116
SELECT c1 FROM t5 WHERE c1 > '15' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:122
INSERT INTO t5 VALUES (-9223372036854775807), (12011),(500),(3372036854775808);
--#
-- source: t/implicit_char_to_num_conversion.test:125
SELECT c1 FROM t5 WHERE c1 = '-9223372036854775807' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:126
SELECT c1 FROM t5 WHERE c1 <=> '-9223372036854775807' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:127
SELECT c1 FROM t5 WHERE c1 >= '12011' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:128
SELECT c1 FROM t5 WHERE c1 <= '500' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:129
SELECT c1 FROM t5 WHERE c1 != '3372036854775808' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:130
SELECT c1 FROM t5 WHERE c1 < '12011' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:131
SELECT c1 FROM t5 WHERE c1 > '12011' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:137
INSERT INTO t5 VALUES (95.95), (11.11),(5),(-908.92);
--#
-- source: t/implicit_char_to_num_conversion.test:140
SELECT c1 FROM t5 WHERE c1 = '11.11' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:141
SELECT c1 FROM t5 WHERE c1 <=> '11.11' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:142
SELECT c1 FROM t5 WHERE c1 >= '5' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:143
SELECT c1 FROM t5 WHERE c1 <= '95.95' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:144
SELECT c1 FROM t5 WHERE c1 != '-908.92' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:145
SELECT c1 FROM t5 WHERE c1 < '95.95' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:146
SELECT c1 FROM t5 WHERE c1 > '-908.92' ORDER BY c1;
--#
-- source: t/implicit_commit.test:9
CREATE TABLE t1 (a INT, KEY a(a)) ENGINE=INNODB;
--#
-- source: t/implicit_commit.test:11
CREATE TABLE t3 (a INT) ENGINE=InnoDB;
--#
-- source: t/implicit_commit.test:13
CREATE TABLE trans (a INT) ENGINE=INNODB;
--#
-- source: t/import.test:22
CREATE TABLE s1.t1(i VARCHAR(32)) ENGINE MYISAM;
--#
-- source: t/import.test:23
INSERT INTO s1.t1 VALUES ('abc'), ('DEF'), ('Ghi'), ('ghI');
--#
-- source: t/import.test:24
SELECT I FROM s1.t1 ORDER BY i;
--#
-- source: t/import.test:65
CREATE TABLE t1(i VARCHAR(32)) ENGINE MYISAM;
--#
-- source: t/import.test:66
INSERT INTO t1 VALUES ('abc'), ('DEF'), ('Ghi'), ('ghI');
--#
-- source: t/import.test:67
SELECT i FROM t1 ORDER BY i;
--#
-- source: t/import.test:91
CREATE TABLE t1 (i int) ENGINE MYISAM;
--#
-- source: t/import.test:107
CREATE TABLE t1(i INT) ENGINE MYISAM;
--#
-- source: t/import.test:113
INSERT INTO t1 VALUES ('AAA'), ('BBB'), ('CCC');
--#
-- source: t/import.test:167
CREATE TABLE t1(i INT) ENGINE=MYISAM;
--#
-- source: t/import.test:213
CREATE TABLE s1.t1(i INT) ENGINE MYISAM;
--#
-- source: t/import.test:307
CREATE TABLE t1 (i INT) ENGINE=MYISAM;
--#
-- source: t/import.test:308
INSERT INTO t1 VALUES (1), (3), (5);
--#
-- source: t/import.test:310
CREATE TABLE t2 (i INT) ENGINE=MYISAM;
--#
-- source: t/import.test:311
INSERT INTO t2 VALUES (2), (4), (6);
--#
-- source: t/import.test:344
CREATE TABLE t1 (i INT) ENGINE MYISAM;
--#
-- source: t/import.test:346
SELECT * FROM t1 ORDER BY i;
--#
-- source: t/import.test:378
SELECT * FROM t1 ORDER BY k;
--#
-- source: t/import.test:410
SELECT i FROM s1.t1 ORDER BY i;
--#
-- source: t/import.test:414
CREATE TABLE s1.t2(i VARCHAR(32));
--#
-- source: t/import.test:415
INSERT INTO s1.t2 VALUES ('abc'), ('DEF'), ('Ghi'), ('ghI');
--#
-- source: t/import.test:417
SELECT I FROM s1.t2 ORDER BY i;
--#
-- source: t/import.test:474
CREATE TABLE T_CASE(i INT) ENGINE MYISAM;
--#
-- source: t/import.test:475
INSERT INTO T_CASE VALUES (1), (3), (5);
--#
-- source: t/import.test:476
SELECT * FROM T_CASE ORDER BY i;
--#
-- source: t/import.test:481
DROP TABLE T_CASE;
--#
-- source: t/import.test:524
SELECT i FROM t_case ORDER BY i;
--#
-- source: t/import.test:525
DROP TABLE t_case;
--#
-- source: t/import.test:593
CREATE TABLE t1 (i INT DEFAULT 42, dt DATETIME(3) DEFAULT CURRENT_TIMESTAMP(3),
                 de DECIMAL(10,2), j INT GENERATED ALWAYS AS (42+i)) ENGINE=MYISAM;
--#
-- source: t/import.test:596
INSERT INTO t1(dt,de) VALUES ('2017-03-28 18:48:01', 1.1),
                             ('2017-03-28 18:48:02', 1.2),
                             ('2017-03-28 18:48:03', 1.5);
--#
-- source: t/import.test:656
CREATE TABLE t1 (i INT UNIQUE KEY NOT NULL);
--#
-- source: t/import.test:680
CREATE TABLE t1 (f1 INT CHECK (f1 < 10)) ENGINE=MyISAM;
--#
-- source: t/import_empty_secure_file_priv.test:31
CREATE TABLE t1 (i int) ENGINE=MYISAM;
--#
-- source: t/import_empty_secure_file_priv.test:34
CREATE TABLE t2 (i int) ENGINE=MYISAM;
--#
-- source: t/import_schema_mismatch.test:9
CREATE TABLE t1 (a INT PRIMARY KEY) ENGINE=InnoDB ROW_FORMAT=COMPACT;
--#
-- source: t/import_schema_mismatch.test:17
CREATE TABLE t1 (a INT PRIMARY KEY) ENGINE=InnoDB ROW_FORMAT=DYNAMIC;
--#
-- source: t/import_symlink.test:26
INSERT INTO t1 VALUES (0), (2), (4);
--#
-- source: t/inconsistent_scan.test:1
create table bureau (
 id int(11) default null,
 c2 int(11) default null,
 c3 varchar(20),
 c4 varchar(20),
 c5 int(11) default null,
 c6 int(11) default null,
 c7 varchar(20),
 c8 varchar(20),
 c9 varchar(20),
 c10 int(11) default null,
 c11 double default null,
 c12 varchar(20),
 c13 varchar(20),
 c14 double default null,
 c15 varchar(20),
 c16 int(11) default null,
 amt_annuity varchar(20),
 key bureau (id,c2),
 key bureau_i2 (c2)
 ) engine=innodb default charset=utf8mb4 collate=utf8mb4_0900_ai_ci;
--#
-- source: t/inconsistent_scan.test:27
create table t1 as
select id, c2, count(*) over w cnt,
       c3,
       c4, c5,
       c6, c7, c8,
       c9, c10, c11,
       c12, c13,
       c14, c15, c16
from bureau window w as (partition by id);
--#
-- source: t/inconsistent_scan.test:38
create table t2 as
select id, c2, count(*) over w cnt,
       c3,
       c4, c5,
       c6, c7, c8,
       c9, c10, c11,
       c12, c13,
       c14, c15, c16
from bureau window w as (partition by id);
--#
-- source: t/inconsistent_scan.test:48
create table t3 as
select * from t1 union select * from t2;
--#
-- source: t/inconsistent_scan.test:56
select count(*) from t2;
--#
-- source: t/inconsistent_scan.test:57
select count(*) from t3;
--#
-- source: t/inconsistent_scan.test:61
drop table bureau;
--#
-- source: t/index_merge_bug29952775.test:11
CREATE TABLE t0(c0 INT UNIQUE, c1 INT UNIQUE);
--#
-- source: t/index_merge_bug29952775.test:12
INSERT INTO t0(c0) VALUES(1), (2), (3);
--#
-- source: t/index_merge_bug29952775.test:13
SELECT * FROM t0 WHERE NOT((t0.c1 IS NULL) AND ((t0.c0) != (1)));
--#
-- source: t/index_merge_bugs.test:7
CREATE TABLE t1 (
  id int auto_increment NOT NULL,
  c1 int NOT NULL ,
  c2 int NOT NULL,
  c3 int NOT NULL,
  PRIMARY KEY(id),
  KEY c1 (c1),
  KEY c2 (c2)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: t/index_merge_bugs.test:16
INSERT INTO t1(c1, c2, c3) VALUES (1, 1, 1);
--#
-- source: t/index_merge_bugs.test:17
INSERT INTO t1 (c1, c2, c3) SELECT c1+1, c2+1, c3+1 FROM t1;
--#
-- source: t/index_merge_bugs.test:18
INSERT INTO t1 (c1, c2, c3) SELECT c1+8, c2+8, c3+8 FROM t1;
--#
-- source: t/index_merge_bugs.test:19
INSERT INTO t1 (c1, c2, c3) VALUES (1, 2, 888);
--#
-- source: t/index_merge_bugs.test:24
EXPLAIN SELECT * FROM t1 WHERE c1 = 1 AND c2 = 2 FOR UPDATE;
--#
-- source: t/index_merge_bugs.test:25
SELECT * FROM t1 WHERE c1 = 1 AND c2 = 2 FOR UPDATE;
--#
-- source: t/index_merge_bugs.test:33
CREATE TABLE t1 (f1 INTEGER, f2 INTEGER, INDEX i1(f1), INDEX i2(f2));
--#
-- source: t/index_merge_bugs.test:36
INSERT INTO t1 SELECT f1+2, f2+2 FROM t1;
--#
-- source: t/index_merge_bugs.test:43
SELECT * FROM t1 WHERE f1 < 3 or f2 > 1020;
--#
-- source: t/index_merge_bugs.test:51
CREATE TABLE t1 (f1 INT, f2 INT, f3 INT, key(f1), key(f2, f3), key(f2));
--#
-- source: t/index_merge_bugs.test:53
INSERT INTO t1 VALUES (0,1,2);
--#
-- source: t/index_merge_bugs.test:54
INSERT INTO t1 VALUES (1,2,3);
--#
-- source: t/index_merge_bugs.test:55
INSERT INTO t1 VALUES (2,3,4);
--#
-- source: t/index_merge_bugs.test:58
EXPLAIN SELECT * FROM t1 WHERE f1 = 0 OR f2 = 2;
--#
-- source: t/index_merge_bugs_no_ps.test:10
INSERT INTO t1 VALUES (0,1,2),(1,2,3),(2,3,4);
--#
-- source: t/index_merge_bugs_no_ps.test:11
INSERT INTO t1 SELECT f1,f2+1,f3+2 FROM t1;
--#
-- source: t/index_merge_bugs_no_ps.test:30
SELECT SUM_ROWS_EXAMINED, SUM_ROWS_SENT
FROM performance_schema.events_statements_summary_by_digest
WHERE schema_name = 'test' AND NOT DIGEST_TEXT LIKE '%TRUNCATE%';
--#
-- source: t/index_merge_bugs_no_ps.test:42
SELECT   * FROM t1 WHERE f1 > 1 OR f2 < 0;
--#
-- source: t/index_merge_innodb_hypergraph.test:9
CREATE TABLE t1 (f1 INT, f2 INT, f3 INT, PRIMARY KEY(f1), KEY(f2), KEY(f3));
--#
-- source: t/index_merge_innodb_hypergraph.test:10
SELECT 1
FROM t1 WHERE (f3 IN (SELECT f3 FROM t1)) AND f1 IN (75, 70) OR (f2 IS NULL);
--#
-- source: t/index_merge_innodb_hypergraph.test:19
CREATE TABLE t1 (f1 INT AUTO_INCREMENT, f2 INT, f3 INT,
PRIMARY KEY(f1), KEY(f2), KEY(f3));
--#
-- source: t/index_merge_innodb_hypergraph.test:22
INSERT INTO t1 (f2,f3)
WITH RECURSIVE qn(n) AS
(SELECT 0 UNION ALL SELECT n+1 FROM qn WHERE n<20)
SELECT 2,3 FROM qn;
--#
-- source: t/index_merge_innodb_hypergraph.test:33
SELECT COUNT(f2) FROM t1 WHERE (f3 = 10 OR f2 BETWEEN 5 AND 10) AND f1 = f2;
--#
-- source: t/index_merge_innodb_hypergraph.test:41
CREATE TABLE t1 (
  a INT PRIMARY KEY,
  b INT,
  c INT,
  KEY k_b(b),
  KEY k_c(c)
);
--#
-- source: t/index_merge_innodb_hypergraph.test:49
INSERT INTO t1 VALUES (1,0,0),(2,1,1),(3,0,0),(4,1,1),(5,0,0),
  (6,1,1),(7,0,0),(8,1,1),(9,0,0),(10,1,1);
--#
-- source: t/index_merge_innodb_hypergraph.test:63
CREATE TABLE t1 (f1 INT, f2 INT, f3 INT, PRIMARY KEY (f1,f2), KEY(f1));
--#
-- source: t/index_merge_innodb_hypergraph.test:64
INSERT INTO t1 VALUES (1,1,1),(2,2,2),(3,3,3),(4,4,4),(5,5,5),(6,6,6),
(7,7,7),(8,8,8),(9,9,9),(10,10,10);
--#
-- source: t/index_skip_scan_end_range.test:7
CREATE TABLE `demo` (
  `id` varchar(40) NOT NULL,
  `col_1` varchar(40) NOT NULL,
  `col_2` varchar(40) DEFAULT NULL,
  `col_3` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_sec` (`col_2`,`col_3`,`col_1`)
) ENGINE=InnoDB;
--#
-- source: t/index_skip_scan_end_range.test:16
INSERT INTO demo (id, col_1, col_2, col_3) VALUES (1, 'same_value_col1', 'same_value_col2', 'different_value');
--#
-- source: t/index_skip_scan_end_range.test:19
CREATE PROCEDURE insert_demo_data()
BEGIN
    DECLARE i INT DEFAULT 2;
    DECLARE col_1 VARCHAR(40);
    DECLARE col_2 VARCHAR(40);
    DECLARE col_3 VARCHAR(45);
    WHILE i <= 500 DO
        IF i % 7 = 0 THEN
            SET col_1 = 'another_value_col1';
            SET col_2 = 'another_value_col1';
            SET col_3 = 'another_value_col1';
        ELSE
            SET col_1 = 'same_value_col1';
            SET col_2 = 'same_value_col2';
            SET col_3 = 'same_value_col3';
        END IF;
        INSERT INTO demo (id, col_1, col_2, col_3) VALUES
            (i, col_1, col_2, col_3);
        SET i = i + 1;
    END WHILE;
END |
DELIMITER ;|
CALL insert_demo_data();

connect (conn1, localhost, root,'', );
connect (conn2, localhost, root,'', );

connection conn1;
SET @@autocommit=0;
SET TRANSACTION ISOLATION LEVEL REPEATABLE READ;

connection conn2;
SET @@autocommit=0;
SET TRANSACTION ISOLATION LEVEL REPEATABLE READ;

--echo 
connection conn1;
SELECT COUNT(*) FROM demo WHERE col_1='same_value_col1' AND col_3 IS NOT NULL;


--echo 
connection conn2;
BEGIN;
UPDATE demo SET col_3 = NULL WHERE col_1='same_value_col1' AND col_3='same_value_col3';

--echo 
connection conn1;
SELECT COUNT(*) FROM demo WHERE col_1='same_value_col1' AND col_3 IS NOT NULL;

connection conn2;
ROLLBACK;

connection conn1;
ROLLBACK;

--echo 
DROP PROCEDURE IF EXISTS insert_demo_data;
DROP TABLE demo;
--#
-- source: t/information_schema_cs.test:23
DROP TABLE IF EXISTS t0,t1,t2,t3,t4,t5;
--#
-- source: t/information_schema_cs.test:33
select table_name, data_type, column_type from information_schema.columns  where column_name = 'numeric_precision' and table_schema = 'information_schema';
--#
-- source: t/information_schema_cs.test:45
select * from information_schema.SCHEMATA where schema_name > 'm' ORDER BY SCHEMA_NAME;
--#
-- source: t/information_schema_cs.test:46
select schema_name from information_schema.schemata ORDER BY schema_name;
--#
-- source: t/information_schema_cs.test:55
create table mysqltest.t1(a int, b VARCHAR(30), KEY string_data (b));
--#
-- source: t/information_schema_cs.test:56
create table test.t2(a int);
--#
-- source: t/information_schema_cs.test:57
create table t3(a int, KEY a_data (a));
--#
-- source: t/information_schema_cs.test:58
create table mysqltest.t4(a int);
--#
-- source: t/information_schema_cs.test:59
create table t5 (id int auto_increment primary key);
--#
-- source: t/information_schema_cs.test:60
insert into t5 values (10);
--#
-- source: t/information_schema_cs.test:61
create view v1 (c) as
 SELECT table_name FROM information_schema.TABLES
  WHERE table_schema IN ('mysql', 'information_schema', 'test', 'mysqltest') AND
        table_name COLLATE utf8mb3_general_ci not like 'ndb_%' AND
        table_name COLLATE utf8mb3_general_ci not like 'innodb_%';
--#
-- source: t/information_schema_cs.test:69
select c,table_name from v1
inner join information_schema.TABLES v2 on (v1.c=v2.table_name)
where v1.c rlike "t[1-5]{1}$" order by c;
--#
-- source: t/information_schema_cs.test:73
select c,table_name from v1
left join information_schema.TABLES v2 on (v1.c=v2.table_name)
where v1.c rlike "t[1-5]{1}$" order by c;
--#
-- source: t/information_schema_cs.test:77
select c, v2.table_name from v1
right join information_schema.TABLES v2 on (v1.c=v2.table_name)
where v1.c rlike "t[1-5]{1}$" order by c;
--#
-- source: t/information_schema_cs.test:81
select table_name from information_schema.TABLES
where table_schema = "mysqltest" and
table_name rlike "t[1-5]{1}$" order by table_name;
--#
-- source: t/information_schema_cs.test:84
select * from information_schema.STATISTICS where TABLE_SCHEMA = "mysqltest" order by table_name, index_name;
--#
-- source: t/information_schema_cs.test:96
select * from information_schema.COLUMNS where table_name="t1"
and column_name= "a" order by table_name;
--#
-- source: t/information_schema_cs.test:100
create view mysqltest.v1 (c) as select a from mysqltest.t1;
--#
-- source: t/information_schema_cs.test:105
select table_name, column_name, privileges from information_schema.columns
where table_schema = 'mysqltest' and table_name = 't1' order by table_name, column_name;
--#
-- source: t/information_schema_cs.test:110
select table_name, column_name, privileges from information_schema.columns
where table_schema = 'mysqltest' and table_name = 'v1' order by table_name, column_name;
--#
-- source: t/information_schema_cs.test:113
explain select * from v1;
--#
-- source: t/information_schema_cs.test:117
drop view v1, mysqltest.v1;
--#
-- source: t/information_schema_cs.test:124
select * from information_schema.CHARACTER_SETS
where CHARACTER_SET_NAME like 'latin1%' order by character_set_name;
--#
-- source: t/information_schema_cs.test:133
select * from information_schema.COLLATIONS
where COLLATION_NAME like 'latin1%' order by collation_name;
--#
-- source: t/information_schema_cs.test:140
select * from information_schema.COLLATION_CHARACTER_SET_APPLICABILITY
where COLLATION_NAME like 'latin1%' ORDER BY COLLATION_NAME;
--#
-- source: t/information_schema_cs.test:592
create trigger trg1 before insert on t1 for each row
begin
  if new.j > 10 then
    set new.j := 10;
  end if;
end|
create trigger trg2 before update on t1 for each row
begin
  if old.i % 2 = 0 then
    set new.j := -1;
  end if;
end|
create trigger trg3 after update on t1 for each row
begin
  if new.j = -1 then
    set @fired:= "Yes";
  end if;
end|
delimiter ;|

--replace_column 6 
show triggers;
--replace_column 17 
select * from information_schema.triggers where trigger_schema in ('mysql', 'information_schema', 'test', 'mysqltest')
order by trigger_name;

drop trigger trg1;
drop trigger trg2;
drop trigger trg3;
drop table t1;






create database mysqltest;
create table mysqltest.t1 (f1 int, f2 int);
create table mysqltest.t2 (f1 int);
create user user1@localhost, user2@localhost, user3@localhost, user4@localhost;
grant select (f1) on mysqltest.t1 to user1@localhost;
grant select on mysqltest.t2 to user2@localhost;
grant select on mysqltest.* to user3@localhost;
grant select on *.* to user4@localhost;

connect (con1,localhost,user1,,mysqltest);
connect (con2,localhost,user2,,mysqltest);
connect (con3,localhost,user3,,mysqltest);
connect (con4,localhost,user4,,);
connection con1;
select * from information_schema.column_privileges order by grantee;
select * from information_schema.table_privileges order by grantee;
select * from information_schema.schema_privileges order by grantee;
select * from information_schema.user_privileges order by grantee;
show grants;
connection con2;
select * from information_schema.column_privileges order by grantee;
select * from information_schema.table_privileges order by grantee;
select * from information_schema.schema_privileges order by grantee;
select * from information_schema.user_privileges order by grantee;
show grants;
connection con3;
select * from information_schema.column_privileges order by grantee;
select * from information_schema.table_privileges order by grantee;
select * from information_schema.schema_privileges order by grantee;
select * from information_schema.user_privileges order by grantee;
show grants;
connection con4;
select * from information_schema.column_privileges where grantee like '%user%'
order by grantee;
select * from information_schema.table_privileges where grantee like '%user%'
and table_schema !='mysql' order by grantee;
select * from information_schema.schema_privileges where grantee like '%user%'
and table_schema !='performance_schema' order by grantee;
select * from information_schema.user_privileges where grantee like '%user%' and grantee not like '%session%'
order by grantee;
show grants;
connection default;
disconnect con1;
disconnect con2;
disconnect con3;
disconnect con4;
drop user user1@localhost, user2@localhost, user3@localhost, user4@localhost;
use test;
drop database mysqltest;




--disable_warnings
drop procedure if exists p1;
drop procedure if exists p2;
--enable_warnings

create procedure p1 () modifies sql data set @a = 5;
create procedure p2 () set @a = 5;
--sorted_result
select sql_data_access from information_schema.routines
where specific_name like 'p%' and ROUTINE_SCHEMA != 'sys';
drop procedure p1;
drop procedure p2;




show create database information_schema;





create table t1(f1 LONGBLOB, f2 LONGTEXT);
select column_name,data_type,CHARACTER_OCTET_LENGTH,
       CHARACTER_MAXIMUM_LENGTH
from information_schema.columns
where table_name='t1' order by column_name;
drop table t1;
create table t1(f1 tinyint, f2 SMALLINT, f3 mediumint, f4 int,
                f5 BIGINT, f6 BIT, f7 bit(64));
select column_name, NUMERIC_PRECISION, NUMERIC_SCALE
from information_schema.columns
where table_name='t1' order by column_name;
drop table t1;




create table t1 (f1 integer);
create trigger tr1 after insert on t1 for each row set @test_var=42;
use information_schema;
select trigger_schema, trigger_name from triggers where
trigger_name='tr1';
use test;
drop table t1;




create table t1 (a int not null, b int);
use information_schema;
--sorted_result
select column_name, column_default from columns
  where table_schema='test' and table_name='t1';
use test;
show columns from t1;
drop table t1;






CREATE TABLE t1 (a int);
CREATE TABLE t2 (b int);

analyze table t1, t2;
--replace_column 7 
SHOW TABLE STATUS FROM test
  WHERE name IN ( SELECT TABLE_NAME FROM INFORMATION_SCHEMA.TABLES
                    WHERE TABLE_SCHEMA='test' AND TABLE_TYPE='BASE TABLE');

DROP TABLE t1,t2;




create table t1(f1 int);
create view v1 (c) as select f1 from t1;
connect (con5,localhost,root,,*NO-ONE*);
select database();
show fields from test.v1;
connection default;
disconnect con5;
drop view v1;
drop table t1;




--error ER_PARSE_ERROR
alter database information_schema;
--error ER_DBACCESS_DENIED_ERROR
drop database information_schema;
--error ER_DBACCESS_DENIED_ERROR
drop table information_schema.tables;
--error ER_DBACCESS_DENIED_ERROR
alter table information_schema.tables;



use information_schema;
--error ER_DBACCESS_DENIED_ERROR
create temporary table schemata(f1 char(10));



delimiter;
--#
-- source: t/information_schema_cs.test:790
CREATE PROCEDURE p1 ()
BEGIN
  SELECT 'foo' FROM DUAL;
END |
delimiter ;|
select ROUTINE_NAME from routines where ROUTINE_SCHEMA='information_schema';



--error ER_DBACCESS_DENIED_ERROR
grant all on information_schema.* to 'user1'@'localhost';
--error ER_DBACCESS_DENIED_ERROR
grant select on information_schema.* to 'user1'@'localhost';




use test;
create table t1(id int);
insert into t1(id) values (1);
select 1 from (select 1 from test.t1) a;
use information_schema;
select 1 from (select 1 from test.t1) a;
use test;
drop table t1;




create table t1 (f1 int(11));
create view v1 as select * from t1;
drop table t1;
select table_type from information_schema.tables
where table_name="v1";
drop view v1;






create temporary table t1(f1 int, index(f1));
show columns from t1;
describe t1;
show indexes from t1;
drop table t1;




create table t1(f1 binary(32), f2 varbinary(64));
--sorted_result
select character_maximum_length, character_octet_length
from information_schema.columns where table_name='t1';
drop table t1;




CREATE TABLE t1 (f1 BIGINT, f2 VARCHAR(20), f3 BIGINT);
INSERT INTO t1 SET f1 = 1, f2 = 'Schoenenbourg', f3 = 1;

CREATE FUNCTION func2() RETURNS BIGINT RETURN 1;

delimiter //;
CREATE FUNCTION func1() RETURNS BIGINT
BEGIN
  RETURN ( SELECT COUNT(*) FROM information_schema.views WHERE TABLE_SCHEMA != 'sys' AND
           TABLE_SCHEMA != 'information_schema');
END//
delimiter ;//

CREATE VIEW v1 AS SELECT 1 FROM t1
                    WHERE f3 = (SELECT func2 ());
SELECT func1();
DROP TABLE t1;
DROP VIEW v1;
DROP FUNCTION func1;
DROP FUNCTION func2;





SELECT column_type, GROUP_CONCAT(table_schema, '.', table_name ORDER BY table_name), COUNT(*) AS num
FROM information_schema.columns WHERE
table_schema='information_schema' AND
(column_type = 'varchar(7)' OR column_type = 'varchar(20)'
 OR column_type = 'varchar(30)')
GROUP BY column_type ORDER BY num, column_type;




create table t1(f1 char(1) not null, f2 char(9) not null)
default character set utf8mb3;
--sorted_result
select CHARACTER_MAXIMUM_LENGTH, CHARACTER_OCTET_LENGTH from
information_schema.columns where table_schema='test' and table_name = 't1';
drop table t1;




create user mysqltest_1@localhost;
grant select on test.* to mysqltest_1@localhost;
create table t1 (id int);
create view v1 as select * from t1;
create definer = mysqltest_1@localhost
sql security definer view v2 as select 1;

connect (con16681,localhost,mysqltest_1,,test);
connection con16681;

--sorted_result
select * from information_schema.views
where table_name='v1' or table_name='v2';
connection default;
disconnect con16681;
drop view v1, v2;
drop table t1;
drop user mysqltest_1@localhost;




set @a:= '.';
create table t1(f1 char(5));
create table t2(f1 char(5));
select concat(@a, table_name), @a, table_name
from information_schema.tables where table_schema = 'test' order by table_name;
drop table t1,t2;





--disable_warnings
DROP PROCEDURE IF EXISTS p1;
DROP FUNCTION IF EXISTS f1;
--enable_warnings

CREATE PROCEDURE p1() SET @a= 1;
CREATE FUNCTION f1() RETURNS INT RETURN @a + 1;
CREATE USER mysql_bug20230@localhost;
GRANT EXECUTE ON PROCEDURE p1 TO mysql_bug20230@localhost;
GRANT EXECUTE ON FUNCTION f1 TO mysql_bug20230@localhost;

SELECT ROUTINE_NAME, ROUTINE_DEFINITION FROM INFORMATION_SCHEMA.ROUTINES
WHERE ROUTINE_SCHEMA='test' ORDER BY ROUTINE_NAME;
SHOW CREATE PROCEDURE p1;
SHOW CREATE FUNCTION f1;

connect (conn1, localhost, mysql_bug20230,,);

SELECT ROUTINE_NAME, ROUTINE_DEFINITION FROM INFORMATION_SCHEMA.ROUTINES
WHERE ROUTINE_SCHEMA='test' ORDER BY ROUTINE_NAME;
SHOW CREATE PROCEDURE p1;
SHOW CREATE FUNCTION f1;
CALL p1();
SELECT f1();

disconnect conn1;
connection default;

DROP FUNCTION f1;
DROP PROCEDURE p1;
DROP USER mysql_bug20230@localhost;






SELECT MAX(table_name)
  FROM information_schema.tables
  WHERE table_schema IN ('mysql', 'information_schema', 'test');
SELECT table_name FROM information_schema.tables
  WHERE table_name=(SELECT MAX(table_name)
                      FROM information_schema.tables WHERE
                      table_schema IN ('mysql',
                                       'information_schema',
                                       'test')) order by table_name;






--disable_warnings
DROP TABLE IF EXISTS bug23037;
DROP FUNCTION IF EXISTS get_value;
--enable_warnings
--disable_query_log
DELIMITER;
--#
-- source: t/information_schema_cs_myisam.test:32
CREATE TABLE mysql.procs_priv_copy ENGINE=MyISAM AS SELECT * FROM mysql.procs_priv;
--#
-- source: t/information_schema_cs_myisam.test:35
select * from
information_schema . innodb_cmp as table1
left outer join mysql . procs_priv_copy as table2
on ( table2 . routine_name = table1 . compress_time )
where not table1 . compress_time <> '2006-09-03 10:11:37.046313'
having  table2 . grantor <> '2008-02-28 22:17:05.025739' limit 9;
--#
-- source: t/information_schema_cs_myisam.test:44
DROP TABLE mysql.procs_priv_copy;
--#
-- source: t/information_schema_inno.test:11
CREATE TABLE t1 (id INT NOT NULL, PRIMARY KEY (id)) ENGINE=INNODB;
--#
-- source: t/information_schema_inno.test:12
CREATE TABLE t2 (id INT PRIMARY KEY, t1_id INT, INDEX par_ind (t1_id, id),
FOREIGN KEY (t1_id) REFERENCES t1(id)  ON DELETE CASCADE,
FOREIGN KEY (t1_id) REFERENCES t1(id)  ON UPDATE CASCADE) ENGINE=INNODB;
--#
-- source: t/information_schema_inno.test:16
CREATE TABLE t3 (id INT PRIMARY KEY, t2_id INT, INDEX par_ind (t2_id),
FOREIGN KEY (id, t2_id) REFERENCES t2(t1_id, id)  ON DELETE CASCADE) ENGINE=INNODB;
--#
-- source: t/information_schema_inno.test:19
select * from information_schema.TABLE_CONSTRAINTS where
TABLE_SCHEMA= "test" order by TABLE_SCHEMA, TABLE_NAME, CONSTRAINT_NAME;
--#
-- source: t/information_schema_inno.test:21
select * from information_schema.KEY_COLUMN_USAGE where
TABLE_SCHEMA= "test" order by TABLE_SCHEMA, TABLE_NAME, CONSTRAINT_NAME, COLUMN_NAME;
--#
-- source: t/information_schema_inno.test:24
drop table t3, t2, t1;
--#
-- source: t/information_schema_inno.test:30
CREATE TABLE t1(a1 INT NOT NULL, a2 INT NOT NULL,
                PRIMARY KEY(a1, a2)) ENGINE=INNODB;
--#
-- source: t/information_schema_inno.test:32
CREATE TABLE t2(b1 INT, b2 INT, INDEX (b1, b2),
                CONSTRAINT A1
                FOREIGN KEY (b1, b2) REFERENCES t1(a1, a2)
                ON UPDATE CASCADE ON DELETE NO ACTION) ENGINE=INNODB;
--#
-- source: t/information_schema_inno.test:36
CREATE TABLE t3(b1 INT, b2 INT, INDEX t3_indx (b1, b2),
		CONSTRAINT A2
		FOREIGN KEY (b1, b2) REFERENCES t2(b1, b2)
		ON UPDATE SET NULL ON DELETE RESTRICT) ENGINE=INNODB;
--#
-- source: t/information_schema_inno.test:40
CREATE TABLE t4(b1 INT, b2 INT, UNIQUE KEY t4_ukey (b1, b2),
                CONSTRAINT A3
                FOREIGN KEY (b1, b2) REFERENCES t3(b1, b2)
                ON UPDATE NO ACTION ON DELETE SET NULL) ENGINE=INNODB;
--#
-- source: t/information_schema_inno.test:44
CREATE TABLE t5(b1 INT, b2 INT, INDEX (b1, b2),
                CONSTRAINT A4
                FOREIGN KEY (b1, b2) REFERENCES t4(b1, b2)
                ON UPDATE RESTRICT ON DELETE CASCADE) ENGINE=INNODB;
--#
-- source: t/information_schema_inno.test:50
select a.CONSTRAINT_SCHEMA, b.TABLE_NAME, CONSTRAINT_TYPE,
       b.CONSTRAINT_NAME, UNIQUE_CONSTRAINT_SCHEMA, UNIQUE_CONSTRAINT_NAME,
       MATCH_OPTION, UPDATE_RULE, DELETE_RULE, b.REFERENCED_TABLE_NAME
from information_schema.TABLE_CONSTRAINTS a,
     information_schema.REFERENTIAL_CONSTRAINTS b
where a.CONSTRAINT_SCHEMA COLLATE utf8mb3_GENERAL_CI = 'test' and
      a.CONSTRAINT_SCHEMA COLLATE utf8mb3_GENERAL_CI = b.CONSTRAINT_SCHEMA and
      a.CONSTRAINT_NAME = b.CONSTRAINT_NAME;
--#
-- source: t/information_schema_inno.test:68
create table `t-2` (
  id int(10) unsigned not null auto_increment,
  primary key (id)
) engine=innodb;
--#
-- source: t/information_schema_inno.test:73
create table `t-1` (
  id int(10) unsigned not null auto_increment,
  idtype int(10) unsigned not null,
  primary key (id),
  key fk_t1_1 (idtype),
  constraint fk_t1_1 foreign key (idtype) references `t-2` (id)
) engine=innodb;
--#
-- source: t/information_schema_inno.test:81
select referenced_table_schema, referenced_table_name 
from information_schema.key_column_usage
where constraint_schema = 'db-1' and table_schema != 'PERFORMANCE_SCHEMA' order by referenced_table_schema, referenced_table_name;
--#
-- source: t/information_schema_inno.test:89
create table t1(id int primary key) engine = Innodb;
--#
-- source: t/information_schema_inno.test:90
create table t2(pid int, foreign key (pid) references t1(id)) engine = Innodb;
--#
-- source: t/information_schema_inno.test:93
select UNIQUE_CONSTRAINT_NAME
from information_schema.referential_constraints
where constraint_schema = schema();
--#
-- source: t/information_schema_inno.test:112
CREATE TABLE t1 engine = InnoDB AS
  SELECT * FROM information_schema.partitions
  WHERE table_schema= 'test' AND table_name= 'v1';
--#
-- source: t/information_schema_libraries.test:36
SELECT * FROM information_schema.columns
WHERE table_schema = 'information_schema'
  AND table_name   = 'LIBRARIES'
ORDER BY ordinal_position;
--#
-- source: t/information_schema_libraries.test:56
CREATE PROCEDURE test_2_proc (OUT param1 INT)
  BEGIN
   SELECT 2+2 as param1;
  END;
//
delimiter ;//

--replace_column 6 <created> 7 <modified>
SELECT * FROM INFORMATION_SCHEMA.LIBRARIES
WHERE LIBRARY_SCHEMA = 'i_s_libraries_test';

--replace_column 24 <created> 25 <modified>
SELECT ROUTINE_NAME, ROUTINE_TYPE FROM INFORMATION_SCHEMA.ROUTINES
WHERE ROUTINE_SCHEMA = 'i_s_libraries_test' ORDER BY ROUTINE_TYPE, ROUTINE_NAME;
DROP FUNCTION test_2_func;
DROP PROCEDURE test_2_proc;


CREATE FUNCTION test_2 (s char(20)) RETURNS CHAR(50)
RETURN CONCAT('Hello, ',s,'!');
delimiter;
--#
-- source: t/information_schema_libraries.test:77
CREATE PROCEDURE test_2 (OUT param1 INT)
  BEGIN
   SELECT 2+2 as param1;
  END;
//
delimiter ;//

--replace_column 6 <created> 7 <modified>
SELECT * FROM INFORMATION_SCHEMA.LIBRARIES
WHERE LIBRARY_SCHEMA = 'i_s_libraries_test';

--replace_column 24 <created> 25 <modified>
SELECT ROUTINE_NAME, ROUTINE_TYPE FROM INFORMATION_SCHEMA.ROUTINES
WHERE ROUTINE_SCHEMA = 'i_s_libraries_test' ORDER BY ROUTINE_TYPE, ROUTINE_NAME;


DROP FUNCTION test_2;
DROP PROCEDURE test_2;
--replace_column 6 <created> 7 <modified>
SELECT * FROM INFORMATION_SCHEMA.LIBRARIES
WHERE LIBRARY_SCHEMA = 'i_s_libraries_test';

--replace_column 24 <created> 25 <modified>
SELECT ROUTINE_NAME, ROUTINE_TYPE FROM INFORMATION_SCHEMA.ROUTINES
WHERE ROUTINE_SCHEMA = 'i_s_libraries_test' ORDER BY ROUTINE_TYPE, ROUTINE_NAME;

DROP DATABASE i_s_libraries_test;





CREATE DATABASE i_s_libraries_test;
USE i_s_libraries_test;


--error ER_PARSE_ERROR
CREATE LIBRARY test_library_3 LANGUAGE JAVASCRIPT (AS $$
export function f(n) {
  return n
}
$$;
--replace_column 6 <created> 7 <modified>
SELECT * FROM INFORMATION_SCHEMA.LIBRARIES
WHERE LIBRARY_SCHEMA = 'i_s_libraries_test';







DROP DATABASE IF EXISTS i_s_libraries_test;

CREATE DATABASE i_s_libraries_test;
USE i_s_libraries_test;

CREATE LIBRARY test_library_4 LANGUAGE JAVASCRIPT AS $$
export function f(n) {  return n } $$;
--replace_column 6 <created> 7 <modified>
SELECT * FROM INFORMATION_SCHEMA.LIBRARIES
WHERE LIBRARY_SCHEMA = 'i_s_libraries_test';
DROP LIBRARY test_library_4;
--replace_column 6 <created> 7 <modified>
SELECT * FROM INFORMATION_SCHEMA.LIBRARIES
WHERE LIBRARY_SCHEMA = 'i_s_libraries_test';


DROP DATABASE i_s_libraries_test;
USE test;

SELECT * FROM INFORMATION_SCHEMA.LIBRARIES;
--echo
--#
-- source: t/information_schema_parameters.test:63
CREATE FUNCTION test_func1 (s char(20) RETURNS CHAR(50)
RETURN CONCAT('Hello', ,s,'!');
--#
-- source: t/information_schema_parameters.test:66
SELECT * FROM INFORMATION_SCHEMA.PARAMETERS
WHERE SPECIFIC_SCHEMA = 'i_s_parameters_test' AND SPECIFIC_NAME = 'test_func1';
--#
-- source: t/information_schema_parameters.test:100
CREATE PROCEDURE testproc (OUT param1 INT)
  BEGIN
   SELECT 2+2 as param1;
  END;
//
delimiter ;//
--sorted_result
SELECT * FROM INFORMATION_SCHEMA.PARAMETERS
WHERE SPECIFIC_SCHEMA = 'i_s_parameters_test' AND SPECIFIC_NAME = 'testproc';






DROP DATABASE IF EXISTS i_s_parameters_test;

CREATE DATABASE i_s_parameters_test;
USE i_s_parameters_test;

CREATE PROCEDURE test_proc(INOUT P INT) SET @x=P*2;
--sorted_result
SELECT * FROM INFORMATION_SCHEMA.PARAMETERS
WHERE SPECIFIC_SCHEMA = 'i_s_parameters_test' AND SPECIFIC_NAME = 'test_proc';





DROP DATABASE IF EXISTS i_s_parameters_test;

CREATE DATABASE i_s_parameters_test;
USE i_s_parameters_test;

CREATE PROCEDURE test_proc(OUT p VARCHAR(10)) SET P='test';
--sorted_result
SELECT * FROM INFORMATION_SCHEMA.PARAMETERS
WHERE SPECIFIC_SCHEMA = 'i_s_parameters_test' AND SPECIFIC_NAME = 'test_proc';











DROP DATABASE IF EXISTS i_s_parameters_test;

CREATE DATABASE i_s_parameters_test;
USE i_s_parameters_test;

CREATE FUNCTION test_func1 (s char(20), t char(20)) RETURNS CHAR(40)
RETURN CONCAT(s,t);
--sorted_result
SELECT * FROM INFORMATION_SCHEMA.PARAMETERS
WHERE SPECIFIC_SCHEMA = 'i_s_parameters_test' AND SPECIFIC_NAME = 'test_func1';







DROP DATABASE IF EXISTS i_s_parameters_test;

CREATE DATABASE i_s_parameters_test;
USE i_s_parameters_test;

CREATE FUNCTION test_func1 (s char(20)) RETURNS CHAR(50)
RETURN CONCAT('Hello, ',s,'!');
--sorted_result
SELECT * FROM INFORMATION_SCHEMA.PARAMETERS
WHERE SPECIFIC_SCHEMA = 'i_s_parameters_test' AND SPECIFIC_NAME = 'test_func1';







DROP DATABASE IF EXISTS i_s_parameters_test;

CREATE DATABASE i_s_parameters_test;
USE i_s_parameters_test;

CREATE FUNCTION test_func2 (s int) RETURNS INT RETURN s*2;
--sorted_result
SELECT * FROM INFORMATION_SCHEMA.PARAMETERS
WHERE SPECIFIC_SCHEMA = 'i_s_parameters_test' AND SPECIFIC_NAME = 'test_func2';






DROP DATABASE IF EXISTS i_s_parameters_test;

CREATE DATABASE i_s_parameters_test;
USE i_s_parameters_test;

CREATE FUNCTION test_func5 (s date) RETURNS TIMESTAMP
RETURN CURRENT_TIMESTAMP;
--sorted_result
SELECT * FROM INFORMATION_SCHEMA.PARAMETERS
WHERE SPECIFIC_SCHEMA = 'i_s_parameters_test' AND SPECIFIC_NAME = 'test_func5';








DROP DATABASE IF EXISTS i_s_parameters_test;

CREATE DATABASE i_s_parameters_test;
USE i_s_parameters_test;

CREATE FUNCTION test_func5 (s date) RETURNS TIMESTAMP
RETURN CURRENT_TIMESTAMP;
--sorted_result
SELECT * FROM INFORMATION_SCHEMA.PARAMETERS
WHERE SPECIFIC_SCHEMA = 'i_s_parameters_test' AND SPECIFIC_NAME = 'test_func5';
ALTER FUNCTION test_func5 COMMENT 'new comment added';
--sorted_result
SELECT * FROM INFORMATION_SCHEMA.PARAMETERS
WHERE SPECIFIC_SCHEMA = 'i_s_parameters_test' AND SPECIFIC_NAME = 'test_func5';








DROP DATABASE IF EXISTS i_s_parameters_test;

CREATE DATABASE i_s_parameters_test CHARACTER SET  utf8mb3;
USE i_s_parameters_test;

CREATE FUNCTION test_func5 (s CHAR(20)) RETURNS VARCHAR(30)
RETURN CONCAT('XYZ, ' ,s);
--sorted_result
SELECT * FROM INFORMATION_SCHEMA.PARAMETERS
WHERE SPECIFIC_SCHEMA = 'i_s_parameters_test' AND SPECIFIC_NAME = 'test_func5';






--disable_warnings
DROP DATABASE IF EXISTS i_s_parameters_test;
--enable_warnings

CREATE DATABASE i_s_parameters_test;
USE i_s_parameters_test;

delimiter \\;
CREATE PROCEDURE test_proc (OUT p_p1 datetime,OUT p_p2 time,OUT p_p3 timestamp) BEGIN SELECT 1 ; END; \\
CREATE PROCEDURE test_proc0 (OUT p_p1 datetime(0),OUT p_p2 time(0),OUT p_p3 timestamp(0)) BEGIN SELECT 1 ; END; \\
CREATE PROCEDURE test_proc1 (OUT p_p1 datetime(1),OUT p_p2 time(1),OUT p_p3 timestamp(1)) BEGIN SELECT 1 ; END; \\
CREATE PROCEDURE test_proc2 (OUT p_p1 datetime(2),OUT p_p2 time(2),OUT p_p3 timestamp(2)) BEGIN SELECT 1 ; END; \\
CREATE PROCEDURE test_proc3 (OUT p_p1 datetime(3),OUT p_p2 time(3),OUT p_p3 timestamp(3)) BEGIN SELECT 1 ; END; \\
CREATE PROCEDURE test_proc4 (OUT p_p1 datetime(4),OUT p_p2 time(4),OUT p_p3 timestamp(4)) BEGIN SELECT 1 ; END; \\
CREATE PROCEDURE test_proc5 (OUT p_p1 datetime(5),OUT p_p2 time(5),OUT p_p3 timestamp(5)) BEGIN SELECT 1 ; END; \\
CREATE PROCEDURE test_proc6 (OUT p_p1 datetime(6),OUT p_p2 time(6),OUT p_p3 timestamp(6)) BEGIN SELECT 1 ; END; \\
delimiter ;\\

CREATE FUNCTION test_func (f_p1 DATETIME, f_p2 TIMESTAMP) RETURNS TIME RETURN NULL;
CREATE FUNCTION test_func0 (f_p1 DATETIME(0), f_p2 TIMESTAMP(0)) RETURNS TIME(0) RETURN NULL;
CREATE FUNCTION test_func1 (f_p1 DATETIME(1), f_p2 TIMESTAMP(1)) RETURNS TIME(1) RETURN NULL;
CREATE FUNCTION test_func2 (f_p1 DATETIME(2), f_p2 TIMESTAMP(2)) RETURNS TIME(2) RETURN NULL;
CREATE FUNCTION test_func3 (f_p1 DATETIME(3), f_p2 TIMESTAMP(3)) RETURNS TIME(3) RETURN NULL;
CREATE FUNCTION test_func4 (f_p1 DATETIME(4), f_p2 TIMESTAMP(4)) RETURNS TIME(4) RETURN NULL;
CREATE FUNCTION test_func5 (f_p1 DATETIME(5), f_p2 TIMESTAMP(5)) RETURNS TIME(5) RETURN NULL;
CREATE FUNCTION test_func6 (f_p1 DATETIME(6), f_p2 TIMESTAMP(6)) RETURNS TIME(6) RETURN NULL;

SELECT SPECIFIC_SCHEMA, SPECIFIC_NAME, PARAMETER_NAME, DATA_TYPE, 
DATETIME_PRECISION from INFORMATION_SCHEMA.PARAMETERS WHERE 
SPECIFIC_SCHEMA='i_s_parameters_test' ORDER BY SPECIFIC_NAME,PARAMETER_NAME;



DROP DATABASE i_s_parameters_test;
--#
-- source: t/information_schema_part.test:14
select * from information_schema.partitions where table_schema="test"
and table_name="t1";
--#
-- source: t/information_schema_part.test:26
select * from information_schema.partitions where table_schema="test"
and table_name="t2";
--#
-- source: t/information_schema_part.test:29
create table t3 (f1 date)
partition by hash(month(f1))
partitions 3;
--#
-- source: t/information_schema_part.test:34
select * from information_schema.partitions where table_schema="test"
and table_name="t3";
--#
-- source: t/information_schema_part.test:37
create table t4 (f1 date, f2 int)
partition by key(f1,f2)
partitions 3;
--#
-- source: t/information_schema_part.test:42
select * from information_schema.partitions where table_schema="test"
and table_name="t4";
--#
-- source: t/information_schema_part.test:71
select * from information_schema.partitions where table_schema="test";
--#
-- source: t/information_schema_part.test:105
create table t1 (f1 date)
partition by linear hash(month(f1))
partitions 3;
--#
-- source: t/information_schema_part.test:123
select SUBPARTITION_METHOD FROM information_schema.partitions WHERE
table_schema="test" AND table_name="t1";
--#
-- source: t/information_schema_part.test:133
SELECT PARTITION_DESCRIPTION FROM information_schema.partitions WHERE
table_schema = "test" AND table_name = "t1";
--#
-- source: t/information_schema_part.test:143
create table t1 (f1 int key) partition by key(f1) partitions 2;
--#
-- source: t/information_schema_part.test:145
select create_options from information_schema.tables where table_schema="test";
--#
-- source: t/information_schema_part.test:164
INSERT INTO t1 VALUES (NULL, 1);
--#
-- source: t/information_schema_part.test:166
INSERT INTO t1 SELECT NULL, 3
                FROM t1 a, t1 b, t1 c, t1 d, t1 e, t1 f, t1 g;
--#
-- source: t/information_schema_part.test:173
SELECT TABLE_NAME, NON_UNIQUE, INDEX_SCHEMA INDEX_NAME, SEQ_IN_INDEX,
       COLUMN_NAME, COLLATION, IF(CARDINALITY > 0, "non-zero", "zero"),
       SUB_PART PACKED, NULLABLE, INDEX_TYPE, COMMENT, INDEX_COMMENT,
       IS_VISIBLE, EXPRESSION
  FROM INFORMATION_SCHEMA.STATISTICS
  WHERE TABLE_SCHEMA='test' AND TABLE_NAME='t1';
--#
-- source: t/information_schema_part.test:185
INSERT INTO t1 SELECT NULL, 4 FROM t1;
--#
-- source: t/information_schema_routine_libraries.test:36
SELECT * FROM information_schema.columns
WHERE table_schema = 'information_schema'
  AND table_name   = 'ROUTINE_LIBRARIES'
ORDER BY ordinal_position;
--#
-- source: t/information_schema_routine_libraries.test:55
CREATE FUNCTION test_function_2(n INTEGER RETURNS INTEGER LANGUAGE JAVASCRIPT
USING (test_library_2)
AS $$ return test_library_2.f(n) $$;
--#
-- source: t/information_schema_routine_libraries.test:58
SELECT * FROM INFORMATION_SCHEMA.ROUTINE_LIBRARIES
WHERE ROUTINE_SCHEMA = 'i_s_routine_libraries_test'
ORDER BY ROUTINE_SCHEMA, ROUTINE_NAME, ROUTINE_TYPE, LIBRARY_CATALOG, LIBRARY_SCHEMA, LIBRARY_NAME, LIBRARY_VERSION;
--#
-- source: t/information_schema_routine_libraries.test:160
SELECT * FROM INFORMATION_SCHEMA.ROUTINE_LIBRARIES;
--#
-- source: t/information_schema_routines.test:94
SELECT * FROM INFORMATION_SCHEMA.ROUTINES
WHERE ROUTINE_SCHEMA = 'i_s_routines_test' AND ROUTINE_NAME = 'test_func1';
--#
-- source: t/information_schema_routines.test:130
CREATE PROCEDURE testproc (OUT param1 INT)
  BEGIN
   SELECT 2+2 as param1;
  END;
//
delimiter ;//
--replace_column 24 <created> 25 <modified>
SELECT * FROM INFORMATION_SCHEMA.ROUTINES
WHERE ROUTINE_SCHEMA = 'i_s_routines_test' AND ROUTINE_NAME = 'testproc';










DROP DATABASE IF EXISTS i_s_routines_test;

CREATE DATABASE i_s_routines_test;
USE i_s_routines_test;

CREATE FUNCTION test_func1 (s char(20)) RETURNS CHAR(50)
RETURN CONCAT('Hello, ',s,'!');
--replace_column 24 <created> 25 <modified>
SELECT * FROM INFORMATION_SCHEMA.ROUTINES
WHERE ROUTINE_SCHEMA = 'i_s_routines_test' AND ROUTINE_NAME = 'test_func1';











DROP DATABASE IF EXISTS i_s_routines_test;

CREATE DATABASE i_s_routines_test;
USE i_s_routines_test;

CREATE FUNCTION test_func2 (s int) RETURNS INT RETURN s*2;
--replace_column 24 <created> 25 <modified>
SELECT * FROM INFORMATION_SCHEMA.ROUTINES
WHERE ROUTINE_SCHEMA = 'i_s_routines_test' AND ROUTINE_NAME = 'test_func2';








DROP DATABASE IF EXISTS i_s_routines_test;

CREATE DATABASE i_s_routines_test;
USE i_s_routines_test;

CREATE FUNCTION test_func5 (s date) RETURNS TIMESTAMP
RETURN CURRENT_TIMESTAMP;
--replace_column 24 <created> 25 <modified>
SELECT * FROM INFORMATION_SCHEMA.ROUTINES
WHERE ROUTINE_SCHEMA = 'i_s_routines_test' AND ROUTINE_NAME = 'test_func5';







DROP DATABASE IF EXISTS i_s_routines_test;

CREATE DATABASE i_s_routines_test;
USE i_s_routines_test;

CREATE FUNCTION test_func5 (s date) RETURNS TIMESTAMP
RETURN CURRENT_TIMESTAMP;
--replace_column 24 <created> 25 <modified>
SELECT * FROM INFORMATION_SCHEMA.ROUTINES
WHERE ROUTINE_SCHEMA = 'i_s_routines_test' AND ROUTINE_NAME = 'test_func5';
ALTER FUNCTION test_func5 COMMENT 'new comment added';
--replace_column 24 <created> 25 <modified>
SELECT * FROM INFORMATION_SCHEMA.ROUTINES
WHERE ROUTINE_SCHEMA = 'i_s_routines_test' AND ROUTINE_NAME = 'test_func5';








DROP DATABASE IF EXISTS i_s_routines_test;


CREATE DATABASE i_s_routines_test CHARACTER SET  utf8mb3;
USE i_s_routines_test;

CREATE FUNCTION test_func5 (s CHAR(20)) RETURNS VARCHAR(30)
RETURN CONCAT('XYZ, ' ,s);
--replace_column 24 <created> 25 <modified>
SELECT * FROM INFORMATION_SCHEMA.ROUTINES
WHERE ROUTINE_SCHEMA = 'i_s_routines_test' AND ROUTINE_NAME = 'test_func5';






--disable_warnings
DROP DATABASE IF EXISTS i_s_routines_test;
--enable_warnings

CREATE DATABASE i_s_routines_test;
USE i_s_routines_test;

delimiter \\;
CREATE PROCEDURE test_proc1 (OUT p_p1 timestamp) BEGIN SELECT 1 ; END; \\
delimiter ;\\

CREATE FUNCTION test_func_t (f_p1 DATETIME) RETURNS TIME RETURN NULL;
CREATE FUNCTION test_func_dt (f_p1 DATETIME) RETURNS DATETIME RETURN NULL;
CREATE FUNCTION test_func_ts (f_p1 DATETIME) RETURNS TIMESTAMP RETURN NULL;

CREATE FUNCTION test_func_t0 (f_p1 DATETIME) RETURNS TIME(0) RETURN NULL;
CREATE FUNCTION test_func_dt0 (f_p1 DATETIME) RETURNS DATETIME(0) RETURN NULL;
CREATE FUNCTION test_func_ts0 (f_p1 DATETIME) RETURNS TIMESTAMP(0) RETURN NULL;

CREATE FUNCTION test_func_t1 (f_p1 DATETIME) RETURNS TIME(1) RETURN NULL;
CREATE FUNCTION test_func_dt1 (f_p1 DATETIME) RETURNS DATETIME(1) RETURN NULL;
CREATE FUNCTION test_func_ts1 (f_p1 DATETIME) RETURNS TIMESTAMP(1) RETURN NULL;

CREATE FUNCTION test_func_t2 (f_p1 DATETIME) RETURNS TIME(2) RETURN NULL;
CREATE FUNCTION test_func_dt2 (f_p1 DATETIME) RETURNS DATETIME(2) RETURN NULL;
CREATE FUNCTION test_func_ts2 (f_p1 DATETIME) RETURNS TIMESTAMP(2) RETURN NULL;

CREATE FUNCTION test_func_t3 (f_p1 DATETIME) RETURNS TIME(3) RETURN NULL;
CREATE FUNCTION test_func_dt3 (f_p1 DATETIME) RETURNS DATETIME(3) RETURN NULL;
CREATE FUNCTION test_func_ts3 (f_p1 DATETIME) RETURNS TIMESTAMP(3) RETURN NULL;

CREATE FUNCTION test_func_t4 (f_p1 DATETIME) RETURNS TIME(4) RETURN NULL;
CREATE FUNCTION test_func_dt4 (f_p1 DATETIME) RETURNS DATETIME(4) RETURN NULL;
CREATE FUNCTION test_func_ts4 (f_p1 DATETIME) RETURNS TIMESTAMP(4) RETURN NULL;

CREATE FUNCTION test_func_t5 (f_p1 DATETIME) RETURNS TIME(5) RETURN NULL;
CREATE FUNCTION test_func_dt5 (f_p1 DATETIME) RETURNS DATETIME(5) RETURN NULL;
CREATE FUNCTION test_func_ts5 (f_p1 DATETIME) RETURNS TIMESTAMP(5) RETURN NULL;

CREATE FUNCTION test_func_t6 (f_p1 DATETIME) RETURNS TIME(6) RETURN NULL;
CREATE FUNCTION test_func_dt6 (f_p1 DATETIME) RETURNS DATETIME(6) RETURN NULL;
CREATE FUNCTION test_func_ts6 (f_p1 DATETIME) RETURNS TIMESTAMP(6) RETURN NULL;




--sorted_result
SELECT ROUTINE_NAME, ROUTINE_TYPE, DATA_TYPE, DATETIME_PRECISION from 
INFORMATION_SCHEMA.ROUTINES WHERE ROUTINE_SCHEMA='i_s_routines_test';



DROP DATABASE i_s_routines_test;
USE test;


--echo 
--echo 
--echo 
--echo 

SELECT @@sql_mode INTO @old_sql_mode;
SET sql_mode = 'pad_char_to_full_length';
CREATE FUNCTION f() RETURNS INT RETURN 1;
--echo 
--disable_result_log
SHOW FUNCTION STATUS;
--enable_result_log
DROP FUNCTION IF EXISTS f;
SET sql_mode = @old_sql_mode;


--echo
--#
-- source: t/information_schema_statistics.test:10
CREATE TEMPORARY TABLE t1 (f1 int, f2 int primary key, UNIQUE KEY (f1));
--#
-- source: t/information_schema_statistics.test:14
SELECT * FROM information_schema.tmp_tables_columns;
--#
-- source: t/information_schema_statistics.test:16
SELECT * FROM information_schema.tmp_tables_keys;
--#
-- source: t/information_schema_statistics.test:27
SELECT TABLE_SCHEMA, TABLE_NAME, TABLE_TYPE
  FROM information_schema.tables WHERE table_name='t1';
--#
-- source: t/information_schema_statistics.test:48
CREATE TABLE abc.memorytable (id INT NOT NULL) ENGINE=MEMORY;
--#
-- source: t/information_schema_statistics.test:52
SELECT * FROM information_schema.TABLES WHERE TABLE_SCHEMA = 'abc';
--#
-- source: t/information_schema_statistics.test:74
CREATE TABLE t0 (c0 INT);
--#
-- source: t/information_schema_statistics.test:75
INSERT INTO t0 VALUES (1),(2),(3),(4),(5);
--#
-- source: t/information_schema_statistics.test:76
INSERT INTO t0 SELECT * FROM t0;
--#
-- source: t/information_schema_statistics.test:85
INTO @v1, @v2, @v3
       FROM INFORMATION_SCHEMA.TABLES WHERE table_name='t0';
--#
-- source: t/information_schema_statistics.test:92
SELECT TABLE_NAME, ENGINE, TABLE_ROWS
  INTO @v1, @v2, @v3
  FROM INFORMATION_SCHEMA.TABLES WHERE table_name='t0';
--#
-- source: t/information_schema_statistics.test:118
CREATE TABLE t0 (c0 INT) ENGINE=MyISAM;
--#
-- source: t/information_schema_statistics.test:209
CREATE TABLE t1 (
org_id INT NOT NULL AUTO_INCREMENT,
org_code VARCHAR(16) NOT NULL,
PRIMARY KEY (org_id));
--#
-- source: t/information_schema_statistics.test:214
INSERT INTO t1 VALUES (NULL, '1');
--#
-- source: t/information_schema_statistics.test:215
INSERT INTO t1 VALUES (NULL, '2');
--#
-- source: t/information_schema_statistics.test:221
CREATE FUNCTION f1(table_name VARCHAR(64)) RETURNS INT
BEGIN
DECLARE dbname VARCHAR(32) DEFAULT 'test';
DECLARE nextid INT;
SELECT DATABASE() INTO dbname;
SELECT MAX(AUTO_INCREMENT) INTO nextid FROM information_schema.tables t WHERE
table_schema = dbname AND t.table_name = table_name;
RETURN nextid;
END;
/

DELIMITER ;/

PREPARE ps1 FROM 'SELECT MAX(AUTO_INCREMENT) = ? FROM information_schema.tables WHERE
table_schema = ? AND table_name = ?';

--echo 
SELECT MAX(AUTO_INCREMENT) FROM information_schema.tables t WHERE
table_schema = 'test' AND t.table_name = 't1';

SELECT f1('t1') = 3;

SET @expected = 3;
SET @db = 'test';
SET @table = 't1';
EXECUTE ps1 USING @expected, @db, @table;

INSERT INTO t1 VALUES (NULL, '1');

--echo 
SELECT MAX(AUTO_INCREMENT) FROM information_schema.tables t WHERE
table_schema = 'test' AND t.table_name = 't1';

--echo 
SELECT f1('t1') = 4;

--echo 
SET @expected = 4;
EXECUTE ps1 USING @expected, @db, @table;

--echo 
CREATE TABLE t2 (b CHAR(250), c CHAR(250));

--echo 
DELIMITER;
--#
-- source: t/information_schema_statistics.test:266
CREATE PROCEDURE p2(tablespace VARCHAR(64))
BEGIN
SELECT DATA_FREE, FREE_EXTENTS, TOTAL_EXTENTS FROM information_schema.files WHERE
TABLESPACE_NAME = tablespace;
END;
/

--echo 
--echo 
CREATE PROCEDURE populate_t2()
BEGIN
DECLARE i INT DEFAULT 1;
WHILE (i <= 6000) DO
  INSERT INTO t2 (b,c) VALUES (repeat('b', 250), repeat('c', 250));
  SET i = i + 1;
END WHILE;
END; /
DELIMITER ;/

PREPARE ps2 FROM 'SELECT DATA_FREE, FREE_EXTENTS, TOTAL_EXTENTS FROM information_schema.files WHERE
TABLESPACE_NAME = ?';

--echo 
CALL p2('test/t2');
SET @tablespace = 'test/t2';
EXECUTE ps2 USING @tablepspace;

CALL populate_t2();

--echo 
CALL p2('test/t2');
EXECUTE ps2 USING @tablespace;
SELECT DATA_FREE, FREE_EXTENTS, TOTAL_EXTENTS FROM information_schema.files WHERE
TABLESPACE_NAME = 'test/t2';

--echo 
DROP PROCEDURE populate_t2;
DROP PROCEDURE p2;
DROP TABLE t2;
DEALLOCATE PREPARE ps1;
DROP FUNCTION f1;
DROP TABLE t1;
SET SESSION information_schema_stats_expiry = default;
--#
-- source: t/information_schema_statistics_myisam.test:21
CREATE TABLE t1 (f0 INT KEY AUTO_INCREMENT, f1 INT, f2 INT);
--#
-- source: t/information_schema_statistics_myisam.test:22
CREATE TABLE t2 (f0 INT KEY AUTO_INCREMENT, f1 INT, f2 INT) ENGINE=MYISAM;
--#
-- source: t/information_schema_statistics_myisam.test:23
CREATE TABLE t3 (f0 INT KEY AUTO_INCREMENT, f1 INT, f2 INT, KEY (f0), KEY (f1), KEY (f1, f2));
--#
-- source: t/information_schema_statistics_myisam.test:25
INSERT INTO t1 (f1, f2) VALUES (1,1 ),(2,2),(3,3),(4,4);
--#
-- source: t/information_schema_statistics_myisam.test:26
INSERT INTO t1 (f1, f2) SELECT f1, f2 FROM t1;
--#
-- source: t/information_schema_statistics_myisam.test:30
INSERT INTO t2 (f1, f2) SELECT f1, f2 FROM t1;
--#
-- source: t/information_schema_statistics_myisam.test:31
INSERT INTO t3 (f1, f2) SELECT f1, f2 FROM t1;
--#
-- source: t/information_schema_statistics_myisam.test:34
DELETE FROM t2 WHERE f1=1;
--#
-- source: t/information_schema_statistics_myisam.test:42
SELECT COUNT(*) FROM t3;
--#
-- source: t/information_schema_statistics_myisam.test:48
SELECT table_rows, avg_row_length, data_length, max_data_length, index_length,
       data_free, auto_increment, checksum, update_time, check_time
FROM information_schema.tables WHERE table_name in ('t1', 't2');
--#
-- source: t/information_schema_statistics_myisam.test:52
SELECT * FROM information_schema.statistics WHERE table_name='t3'
ORDER BY index_name, seq_in_index;
--#
-- source: t/information_schema_stats_expiry_debug.test:6
CREATE TABLE t1(a int,KEY(a));
--#
-- source: t/information_schema_stats_expiry_debug.test:9
SELECT TABLE_NAME, ENGINE, ROW_FORMAT, TABLE_ROWS, AVG_ROW_LENGTH, DATA_LENGTH,
  MAX_DATA_LENGTH, INDEX_LENGTH, DATA_FREE, AUTO_INCREMENT from
  information_schema.tables WHERE table_name='t1';
--#
-- source: t/information_schema_stats_expiry_debug.test:12
SELECT table_name, table_rows, avg_row_length, data_length, max_data_length,
  index_length, data_free, auto_increment from mysql.table_stats where table_name='t1';
--#
-- source: t/information_schema_stats_expiry_debug.test:17
SELECT TABLE_NAME,COLUMN_NAME, INDEX_NAME, CARDINALITY from
  information_schema.statistics where table_name='t1' ORDER BY COLUMN_NAME;
--#
-- source: t/information_schema_stats_expiry_debug.test:19
SELECT table_name, column_name, index_name, cardinality from mysql.index_stats
  where table_name='t1' ORDER bY column_name;
--#
-- source: t/information_schema_stats_expiry_debug.test:23
INSERT INTO t1 VALUES(3);
--#
-- source: t/information_schema_stats_expiry_debug.test:36
SELECT table_name, column_name, index_name, cardinality from mysql.index_stats
  where table_name='t1' ORDER BY column_name;
--#
-- source: t/information_schema_stats_expiry_debug.test:39
DELETE FROM mysql.table_stats;
--#
-- source: t/information_schema_stats_expiry_debug.test:40
DELETE FROM mysql.index_stats;
--#
-- source: t/information_schema_stats_expiry_debug.test:43
CREATE TABLE t2(a int,KEY(a));
--#
-- source: t/information_schema_stats_expiry_debug.test:44
CREATE TABLE t3(b int, KEY(b));
--#
-- source: t/information_schema_stats_expiry_debug.test:49
SELECT TABLE_NAME, ENGINE, ROW_FORMAT, TABLE_ROWS, AVG_ROW_LENGTH, DATA_LENGTH,
  MAX_DATA_LENGTH, INDEX_LENGTH, DATA_FREE, AUTO_INCREMENT from
  information_schema.tables WHERE table_name='t2';
--#
-- source: t/information_schema_stats_expiry_debug.test:53
SELECT table_name, table_rows, avg_row_length, data_length, max_data_length,
  index_length, data_free, auto_increment from mysql.table_stats where table_name='t2';
--#
-- source: t/information_schema_stats_expiry_debug.test:66
ROLLBACK;
--#
-- source: t/information_schema_stats_expiry_debug.test:83
SELECT TABLE_NAME, ENGINE, ROW_FORMAT, TABLE_ROWS, AVG_ROW_LENGTH, DATA_LENGTH,
  MAX_DATA_LENGTH, INDEX_LENGTH, DATA_FREE, AUTO_INCREMENT from
  information_schema.tables WHERE table_name='t3';
--#
-- source: t/information_schema_stats_expiry_debug.test:89
DROP TABLE t2,t3;
--#
-- source: t/information_schema_stats_expiry_debug.test:104
INSERT INTO t1 VALUES
  (0),(1),(2),(3),(4),(5),(6),(7),(8),(9),
  (10),(11),(12),(13),(14),(15),(16),(17),(18),(19);
--#
-- source: t/information_schema_stats_expiry_debug.test:109
SELECT table_rows FROM information_schema.tables WHERE table_name = "t1";
--#
-- source: t/information_schema_stats_expiry_debug.test:114
SELECT schema_name, table_name, table_rows
  FROM mysql.table_stats WHERE table_name="t1";
--#
-- source: t/init_connect.test:12
select hex(@a);
--#
-- source: t/init_connect.test:20
select @a, @b;
--#
-- source: t/init_connect.test:61
create table t1 (x int);
--#
-- source: t/init_connect.test:62
insert into t1 values (3), (5), (7);
--#
-- source: t/init_connect.test:63
create table t2 (y int);
--#
-- source: t/init_connect.test:86
select @x;
--#
-- source: t/init_connect.test:115
create procedure p1(out sum int)
begin
  declare n int default 0;
  declare c cursor for select * from t1;
  declare exit handler for not found
    begin
      close c;
      set sum = n;
    end;

  open c;
  loop
    begin
      declare x int;

      fetch c into x;
      if x > 3 then
        set n = n + x;
      end if;
    end;
  end loop;
end|
delimiter ;|

set global init_connect="call p1(@sum)";
connect (con1,localhost,mysqltest1,,);
connection con1;
select @sum;

connection con0;
disconnect con1;
drop procedure p1;



delimiter;
--#
-- source: t/init_connect.test:151
create procedure p1(tbl char(10), v int)
begin
  set @s = concat('insert into ', tbl, ' values (?)');
  set @v = v;
  prepare stmt1 from @s;
  execute stmt1 using @v;
  deallocate prepare stmt1;
end|
delimiter ;|

set global init_connect="call p1('t1', 11)";
connect (con1,localhost,mysqltest1,,);
connection con1;
select * from t1;

connection con0;
disconnect con1;
drop procedure p1;



delimiter;
--#
-- source: t/init_file.test:13
INSERT INTO init_file.startup VALUES ( NOW() );
--#
-- source: t/init_file.test:14
SELECT * INTO @X FROM init_file.startup limit 0,1;
--#
-- source: t/init_file.test:15
SELECT * INTO @Y FROM init_file.startup limit 1,1;
--#
-- source: t/init_file.test:16
SELECT YEAR(@X)-YEAR(@Y);
--#
-- source: t/initialize-bug20350099.test:77
SELECT TABLE_NAME,COLUMN_NAME FROM INFORMATION_SCHEMA.COLUMNS
  WHERE TABLE_SCHEMA='mysql' ORDER BY TABLE_NAME,ORDINAL_POSITION;
--#
-- source: t/initialize-bug20350099.test:83
SELECT user, host, plugin, LENGTH(authentication_string)
  FROM mysql.user ORDER BY user;
--#
-- source: t/initialize-bug21335821.test:55
SELECT PLUGIN_STATUS FROM mysql.t1
  WHERE PLUGIN_NAME = 'validate_password';
--#
-- source: t/initialize-bug21335821.test:59
SELECT PLUGIN_STATUS FROM INFORMATION_SCHEMA.plugins
  WHERE PLUGIN_NAME = 'validate_password';
--#
-- source: t/initialize-sha256.test:79
SELECT user, host, plugin, LENGTH(authentication_string) > 0
  FROM mysql.user ORDER BY user;
--#
-- source: t/initialize.test:100
SELECT user, host, plugin, LENGTH(authentication_string)
  FROM mysql.user ORDER by user;
--#
-- source: t/initialize.test:106
SELECT COUNT(*) FROM INFORMATION_SCHEMA.ROUTINES WHERE ROUTINE_SCHEMA = 'sys' AND ROUTINE_TYPE = 'PROCEDURE';
--#
-- source: t/initialize.test:108
SELECT COUNT(*) FROM INFORMATION_SCHEMA.ROUTINES WHERE ROUTINE_SCHEMA = 'sys' AND ROUTINE_TYPE = 'FUNCTION';
--#
-- source: t/initialize.test:110
SELECT COUNT(*) FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA = 'sys' AND TABLE_TYPE = 'BASE TABLE';
--#
-- source: t/initialize.test:112
SELECT COUNT(*) FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA = 'sys' AND TABLE_TYPE = 'VIEW';
--#
-- source: t/initialize.test:114
SELECT COUNT(*) FROM INFORMATION_SCHEMA.TRIGGERS WHERE TRIGGER_SCHEMA = 'sys';
--#
-- source: t/initialize.test:202
SELECT a FROM t1 ORDER BY a;
--#
-- source: t/initialize.test:325
SELECT * FROM information_schema.schemata;
--#
-- source: t/innodb_deadlock.test:8
create table t2(b int)engine=innodb;
--#
-- source: t/innodb_deadlock.test:11
create procedure p1()
begin
  declare counter integer default 0;
  declare continue handler for sqlexception begin set counter = counter + 10;end;
  repeat
    if rand()>0.5 then start transaction; end if;
    if rand()>0.5 then 
      select var_samp(1), exists(select 1 from t1 lock in share mode) 
      from t1 into @a,@b; 
    end if;
    if rand()>0.5 then 
      select var_samp(1), exists(select 1 from t1 for update)
      from t1 into @a,@b; 
    end if;
    if rand()>0.5 then insert ignore into t1 values (); end if;
    if rand()>0.5 then insert ignore into t2 values (); end if;
    if rand()>0.5 then delete from t1; end if;
    if rand()>0.5 then delete from t2; end if;
    if rand()>0.5 then commit; end if;
    set counter = counter + 1;
  until counter >= 100 end repeat;
end $
delimiter ;$

--enable_connect_log
--connect(con1, localhost, root)
--disable_result_log
--send call p1();   
--connection default
call p1();
--connection con1
--echo reap
--reap
--echo reap done
--disconnect con1
--source include/wait_until_disconnected.inc 
--enable_result_log
--connection default
--disable_connect_log

drop procedure p1;
drop table t1,t2;

set sql_mode=default;
--#
-- source: t/innodb_mysql_lock.test:20
CREATE TABLE t1(s1 INT UNIQUE) ENGINE=innodb;
--#
-- source: t/innodb_mysql_lock.test:38
SELECT COUNT(*) = 1 FROM information_schema.innodb_trx
  WHERE trx_query = 'INSERT INTO t1 VALUES (1)' AND
  trx_operation_state = 'inserting' AND
  trx_state = 'LOCK WAIT';
--#
-- source: t/innodb_mysql_lock.test:44
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE info = "DROP TABLE t1" and 
  state = "Waiting for table metadata lock";
--#
-- source: t/innodb_mysql_lock.test:79
create table t1 (c1 int primary key, c2 int, c3 int) engine=InnoDB;
--#
-- source: t/innodb_mysql_lock.test:80
insert into t1 values (1,1,0),(2,2,0),(3,3,0),(4,4,0),(5,5,0);
--#
-- source: t/innodb_mysql_lock.test:83
update t1 set c3=c3+1 where c2=3;
--#
-- source: t/innodb_mysql_lock.test:101
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table metadata lock" and
        info = "alter table t1 add column c4 int";
--#
-- source: t/innodb_mysql_lock.test:108
update t1 set c3=c3+1 where c2=4;
--#
-- source: t/innodb_mysql_lock.test:134
CREATE TABLE t1 (a INT) engine=innodb;
--#
-- source: t/innodb_mysql_lock.test:170
DROP VIEW IF EXISTS v2;
--#
-- source: t/innodb_mysql_lock.test:173
CREATE TABLE t1 ( f1 INTEGER ) ENGINE = innodb;
--#
-- source: t/innodb_mysql_lock.test:174
CREATE TABLE t2 ( f1 INTEGER );
--#
-- source: t/innodb_mysql_lock.test:175
CREATE VIEW v1 AS SELECT 1 FROM t1;
--#
-- source: t/innodb_mysql_lock.test:195
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "Waiting for table metadata lock" AND info = "SELECT * FROM v1";
--#
-- source: t/innodb_mysql_lock.test:206
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "Waiting for table metadata lock" AND
        info = "ALTER VIEW v1 AS SELECT 2 FROM t2";
--#
-- source: t/innodb_mysql_lock.test:246
CREATE TABLE t1 (id INT PRIMARY KEY, value INT) ENGINE = InnoDB;
--#
-- source: t/innodb_mysql_lock.test:247
INSERT INTO t1 VALUES (1, 12345);
--#
-- source: t/innodb_mysql_lock.test:278
CREATE TABLE t1(a INT, b VARCHAR(250), PRIMARY KEY(a,b))
  engine=innodb default charset=utf8mb3;
--#
-- source: t/innodb_mysql_lock.test:280
INSERT INTO t1 VALUES (1, 'a'), (2, 'b');
--#
-- source: t/innodb_mysql_lock.test:284
CREATE INDEX t1ba ON t1(b,a);
--#
-- source: t/innodb_mysql_lock2.test:32
select @@session.transaction_isolation;
--#
-- source: t/innodb_mysql_lock2.test:39
drop table if exists t0, t1, t2, t3, t4, t5;
--#
-- source: t/innodb_mysql_lock2.test:59
create table t1 (i int primary key) engine=innodb;
--#
-- source: t/innodb_mysql_lock2.test:61
create table t2 (j int primary key) engine=innodb;
--#
-- source: t/innodb_mysql_lock2.test:62
insert into t2 values (1), (2), (3), (4), (5);
--#
-- source: t/innodb_mysql_lock2.test:63
create table t3 (k int primary key) engine=innodb;
--#
-- source: t/innodb_mysql_lock2.test:64
insert into t3 values (1), (2), (3);
--#
-- source: t/innodb_mysql_lock2.test:65
create table t4 (l int primary key) engine=innodb;
--#
-- source: t/innodb_mysql_lock2.test:66
insert into t4 values (1);
--#
-- source: t/innodb_mysql_lock2.test:67
create table t5 (l int primary key) engine=innodb;
--#
-- source: t/innodb_mysql_lock2.test:68
insert into t5 values (1);
--#
-- source: t/innodb_mysql_lock2.test:69
create view v1 as select i from t1;
--#
-- source: t/innodb_mysql_lock2.test:70
create view v2 as select j from t2 where j in (select i from t1);
--#
-- source: t/innodb_mysql_sync.test:20
CREATE TABLE t1 (id INT) engine=innodb;
--#
-- source: t/innodb_mysql_sync.test:59
CREATE TABLE t1(a INT) ENGINE= InnoDB;
--#
-- source: t/innodb_mysql_sync.test:93
CREATE TABLE t2(id INT);
--#
-- source: t/innodb_mysql_sync.test:97
INSERT INTO t2 VALUES(connection_id());
--#
-- source: t/innodb_mysql_sync.test:104
SELECT ((@id := id) - id) FROM t2;
--#
-- source: t/innodb_mysql_sync.test:169
CREATE TABLE db1.t1(id INT NOT NULL AUTO_INCREMENT PRIMARY KEY, value INT) engine=innodb;
--#
-- source: t/innodb_mysql_sync.test:170
INSERT INTO db1.t1(value) VALUES (1), (2);
--#
-- source: t/innodb_mysql_sync.test:191
CREATE TABLE t1(a INT NOT NULL, b INT NOT NULL) engine=innodb;
--#
-- source: t/innodb_mysql_sync.test:293
INSERT INTO t1 VALUES (1, 12345), (2, 23456);
--#
-- source: t/innodb_mysql_sync.test:318
CREATE TABLE t1(a int) engine=InnoDB;
--#
-- source: t/innodb_mysql_sync.test:341
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "Waiting for schema metadata lock" and
        info = "DROP DATABASE db1";
--#
-- source: t/innodb_mysql_sync.test:408
INSERT INTO t1 VALUES (4,4);
--#
-- source: t/innodb_mysql_sync.test:416
INSERT INTO t1 VALUES (5,5);
--#
-- source: t/innodb_mysql_sync.test:424
INSERT INTO t1 VALUES (6,6);
--#
-- source: t/innodb_mysql_sync.test:432
DELETE FROM t1 WHERE a= 3;
--#
-- source: t/innodb_mysql_sync.test:462
SELECT * FROM t1 limit 1;
--#
-- source: t/innodb_mysql_sync.test:525
INSERT INTO t1 VALUES (7,7);
--#
-- source: t/innodb_mysql_sync.test:533
DELETE FROM t1 WHERE a= 3 OR a= 4;
--#
-- source: t/innodb_mysql_sync.test:603
CREATE TABLE t1(fld1 INT, fld2 INT, fld3 INT) ENGINE= INNODB;
--#
-- source: t/innodb_mysql_sync.test:604
INSERT INTO t1 VALUES (155, 45, 55);
--#
-- source: t/innodb_mysql_sync.test:616
INSERT INTO t1 VALUES (10, 11, 12);
--#
-- source: t/innodb_mysql_sync.test:617
UPDATE t1 SET fld1= 20 WHERE fld1= 155;
--#
-- source: t/innodb_mysql_sync.test:618
DELETE FROM t1 WHERE fld1= 20;
--#
-- source: t/innodb_mysql_sync.test:632
CREATE TABLE t1(fld1 INT) ENGINE= INNODB PARTITION BY HASH(fld1) PARTITIONS 4;
--#
-- source: t/innodb_mysql_sync.test:641
INSERT INTO t1 VALUES (30);
--#
-- source: t/innodb_mysql_sync.test:642
UPDATE t1 SET fld1= 20 WHERE fld1= 10;
--#
-- source: t/innodb_mysql_sync.test:655
CREATE TABLE t1(fld1 INT, fld2 INT);
--#
-- source: t/innodb_mysql_sync.test:656
INSERT INTO t1 VALUES(10, 20);
--#
-- source: t/innodb_mysql_sync.test:698
CREATE TABLE t1(fld1 CHAR(10), FULLTEXT(fld1)) ENGINE= INNODB;
--#
-- source: t/innodb_mysql_sync.test:699
INSERT INTO t1 VALUES("String1");
--#
-- source: t/innodb_mysql_sync.test:706
INSERT INTO t1 VALUES("String2");
--#
-- source: t/innodb_mysql_sync.test:802
CREATE TABLE t1(f1 INT NOT NULL, PRIMARY KEY(f1)) ENGINE=INNODB;
--#
-- source: t/innodb_mysql_sync.test:803
CREATE TABLE t2(f2 INT NOT NULL, foreign key(f2) REFERENCES t1(f1)
                ON DELETE CASCADE)ENGINE=INNODB;
--#
-- source: t/innodb_mysql_sync.test:844
CREATE TABLE t1(f1 INT NOT NULL, PRIMARY KEY(f1))ENGINE=INNODB;
--#
-- source: t/innodb_mysql_sync.test:845
CREATE TABLE t2(f2 INT NOT NULL, FOREIGN KEY(f2) REFERENCES t1(f1) ON DELETE CASCADE)ENGINE=INNODB;
--#
-- source: t/innodb_mysql_sync.test:879
CREATE TABLE t2(f2 INT NOT NULL, f3 INT NOT NULL, FOREIGN KEY(f2)
                REFERENCES t1(f1) ON DELETE CASCADE,
                PRIMARY KEY(f3))ENGINE=INNODB;
--#
-- source: t/innodb_mysql_sync.test:882
CREATE TABLE t3(f4 INT NOT NULL, FOREIGN KEY(f4) REFERENCES t2(f3)
                ON DELETE CASCADE) ENGINE=INNODB;
--#
-- source: t/innodb_mysql_sync.test:885
INSERT INTO t2 VALUES(1, 2);
--#
-- source: t/innodb_mysql_sync.test:886
INSERT INTO t3 VALUES(2);
--#
-- source: t/innodb_mysql_sync.test:1055
CREATE TABLE t1 (fld1 VARCHAR(300), fld2 INT, KEY idx1(fld2, fld1(200)))
ENGINE=InnoDB;
--#
-- source: t/innodb_mysql_sync.test:1068
CREATE TABLE t1 (fld1 CHAR(10), KEY idx1(fld1(5))) ENGINE=InnoDB;
--#
-- source: t/innodb_mysql_sync.test:1082
CREATE TABLE t1 (fld1 CHAR(10), KEY idx1(fld1)) ENGINE=InnoDB;
--#
-- source: t/innodb_mysql_sync.test:1109
CREATE TABLE t1(fld1 VARCHAR(5), KEY(fld1)) ENGINE= InnoDB;
--#
-- source: t/innodb_recovery_with_upper_case_names.test:12
CREATE TABLE mytable (id int primary key) ENGINE=innodb;
--#
-- source: t/innodb_recovery_with_upper_case_names.test:17
INSERT INTO mytable VALUES (10),(20),(30),(40);
--#
-- source: t/innodb_recovery_with_upper_case_names.test:18
INSERT INTO FOO VALUES (20),(10);
--#
-- source: t/innodb_recovery_with_upper_case_names.test:19
INSERT INTO mytable_ref VALUES (20),(10);
--#
-- source: t/innodb_recovery_with_upper_case_names.test:25
INSERT INTO mytable VALUES (50);
--#
-- source: t/innodb_recovery_with_upper_case_names.test:26
INSERT INTO FOO VALUES (50);
--#
-- source: t/innodb_recovery_with_upper_case_names.test:27
INSERT INTO mytable_ref VALUES (50);
--#
-- source: t/innodb_recovery_with_upper_case_names.test:39
SELECT * FROM mytable;
--#
-- source: t/innodb_recovery_with_upper_case_names.test:41
SELECT * FROM FOO;
--#
-- source: t/innodb_recovery_with_upper_case_names.test:43
SELECT * FROM mytable_ref;
--#
-- source: t/innodb_recovery_with_upper_case_names.test:45
DELETE FROM mytable WHERE id =10;
--#
-- source: t/innodb_recovery_with_upper_case_names.test:54
CREATE TABLE MYtable (id int) ENGINE=innodb;
--#
-- source: t/innodb_recovery_with_upper_case_names.test:57
CREATE TABLE Foo (id int) ENGINE=innodb;
--#
-- source: t/innodb_recovery_with_upper_case_names.test:59
DROP TABLE mytable_ref,FOO;
--#
-- source: t/innodb_recovery_with_upper_case_names.test:60
DROP TABLE mytable;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:13
select * from information_schema.collations order by id limit 1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:26
create table t1 (
  a int not null,
  b int not null,
  c datetime default null
);
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:32
insert into t1 values 
(406989,67,'2006-02-23 17:08:46'), (150078,67,'2005-10-26 11:17:45'),
(406993,67,'2006-02-27 11:20:57'), (245655,67,'2005-12-08 15:59:08'),
(406994,67,'2006-02-27 11:26:46'), (256,67,null),
(398341,67,'2006-02-20 04:48:44'), (254,67,null),(1120,67,null),
(406988,67,'2006-02-23 17:07:22'), (255,67,null),
(398340,67,'2006-02-20 04:38:53'),(406631,67,'2006-02-23 10:49:42'),
(245653,67,'2005-12-08 15:59:07'),(406992,67,'2006-02-24 16:47:18'),
(245654,67,'2005-12-08 15:59:08'),(406995,67,'2006-02-28 11:55:00'),
(127261,67,'2005-10-13 12:17:58'),(406991,67,'2006-02-24 16:42:32'),
(245652,67,'2005-12-08 15:58:27'),(398545,67,'2006-02-20 04:53:13'),
(154504,67,'2005-10-28 11:53:01'),(9199,67,null),(1,67,'2006-02-23 15:01:35'),
(223456,67,null),(4101,67,null),(1133,67,null),
(406990,67,'2006-02-23 18:01:45'),(148815,67,'2005-10-25 15:34:17'),
(148812,67,'2005-10-25 15:30:01'),(245651,67,'2005-12-08 15:58:27');
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:47
insert into t1 select a+10, b+10, c from t1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:48
insert into t1 select a+20, b+20, c from t1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:49
insert into t1 select a+30, b+30, c from t1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:50
insert into t1 select a+40, b+40, c from t1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:51
insert into t1 select a+50, b+50, c from t1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:52
insert into t1 select a+60, b+60, c from t1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:53
insert into t1 select a+70, b+70, c from t1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:54
insert into t1 select a+80, b+80, c from t1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:55
drop table if exists t11;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:56
create table t11 select * from t1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:59
explain select * from t1 where a in (select a from t11) order by 1, 2, 3 limit 1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:60
select * from t1 where a in (select a from t11) order by 1, 2, 3 limit 1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:68
drop table t11;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:75
INSERT INTO t1 (id) VALUES (1), (1), (1),(1);
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:76
INSERT INTO t1 (id) SELECT id FROM t1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:81
INSERT INTO t1 SELECT id+1 FROM t1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:82
INSERT INTO t1 SELECT id+2 FROM t1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:83
INSERT INTO t1 SELECT id+4 FROM t1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:84
INSERT INTO t1 SELECT id+8 FROM t1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:85
INSERT INTO t1 SELECT id+16 FROM t1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:86
INSERT INTO t1 SELECT id+32 FROM t1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:87
INSERT INTO t1 SELECT id+64 FROM t1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:88
INSERT INTO t1 SELECT id+128 FROM t1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:89
INSERT INTO t1 SELECT id+256 FROM t1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:90
INSERT INTO t1 SELECT id+512 FROM t1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:91
INSERT INTO t1 SELECT id+1024 FROM t1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:93
INSERT INTO t2 SELECT id + 2000 FROM t1 limit 4000;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:96
explain select * from t1 union select * from t2 order by 1 limit 1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:97
select * from t1 union select * from t2 order by 1 limit 1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:100
explain SELECT SUM(id) sm FROM t1 group by id order by sm limit 1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:101
SELECT SUM(id) sm FROM t1 group by id order by sm limit 1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:104
explain SELECT SUM(DISTINCT t1.id) sm FROM t1 left join t2 on t1.id=t2.id GROUP BY t1.id order by sm limit 1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:105
SELECT SUM(DISTINCT t1.id) sm FROM t1 left join t2 on t1.id=t2.id GROUP BY t1.id order by sm limit 1;
--#
-- source: t/insert.test:28
insert into t1 values (a+2);
--#
-- source: t/insert.test:29
insert into t1 values (a+3),(a+4);
--#
-- source: t/insert.test:30
insert into t1 values (5),(a+6);
--#
-- source: t/insert.test:38
create table t1 (id int not null auto_increment primary key, username varchar(32) not null, unique (username));
--#
-- source: t/insert.test:39
insert into t1 values (0,"mysql");
--#
-- source: t/insert.test:40
insert into t1 values (0,"mysql ab");
--#
-- source: t/insert.test:41
insert into t1 values (0,"mysql a");
--#
-- source: t/insert.test:42
insert into t1 values (0,"r1manic");
--#
-- source: t/insert.test:43
insert into t1 values (0,"r1man");
--#
-- source: t/insert.test:50
create table t1 (a int not null auto_increment, primary key (a), t timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP, c char(10) default "hello", i int);
--#
-- source: t/insert.test:52
select a,t>0,c,i from t1;
--#
-- source: t/insert.test:54
insert into t1 set a=default,t=default,c=default;
--#
-- source: t/insert.test:55
insert into t1 set a=default,t=default,c=default,i=default;
--#
-- source: t/insert.test:56
insert into t1 set a=4,t=0,c="a",i=5;
--#
-- source: t/insert.test:57
insert into t1 set a=5,t=0,c="a",i=null;
--#
-- source: t/insert.test:66
create table t1 (id int NOT NULL DEFAULT 8);
--#
-- source: t/insert.test:69
insert into t1 values (1), (NULL), (2);
--#
-- source: t/insert.test:77
create table t1 (email varchar(50));
--#
-- source: t/insert.test:78
insert into t1 values ('sasha@mysql.com'),('monty@mysql.com'),('foo@hotmail.com'),('foo@aol.com'),('bar@aol.com');
--#
-- source: t/insert.test:79
create table t2(id int not null auto_increment primary key, t2 varchar(50), unique(t2));
--#
-- source: t/insert.test:80
insert into t2 (t2) select distinct substring(email, locate('@', email)+1) from t1;
--#
-- source: t/insert.test:85
select id from t2;
--#
-- source: t/insert.test:87
select t2 from t2;
--#
-- source: t/insert.test:96
create table t1 (c int);
--#
-- source: t/insert.test:97
insert into mysqltest.t1 set mysqltest.t1.c = '1';
--#
-- source: t/insert.test:105
create table t1(number int auto_increment primary key, original_value varchar(50), f_double double, f_float float, f_double_7_2 double(7,2), f_float_4_3 float (4,3), f_double_u double unsigned, f_float_u float unsigned, f_double_15_1_u double(15,1) unsigned, f_float_3_1_u float (3,1) unsigned);
--#
-- source: t/insert.test:108
insert into t1 values(null,@value,@value,@value,@value,@value,@value,@value,@value,@value);
--#
-- source: t/insert.test:157
create table t1(id1 int not null auto_increment primary key, t char(12));
--#
-- source: t/insert.test:158
create table t2(id2 int not null, t char(12));
--#
-- source: t/insert.test:159
create table t3(id3 int not null, t char(12), index(id3));
--#
-- source: t/insert.test:181
insert into  t2 select t1.* from t1, t2 t, t3 where  t1.id1 = t.id2 and t.id2 = t3.id3;
--#
-- source: t/insert.test:195
INSERT INTO t1 VALUES(1, 1), (2);
--#
-- source: t/insert.test:199
INSERT INTO t1 VALUES(1, 1), (3, 3, 3);
--#
-- source: t/insert.test:201
INSERT INTO t1(a, b) VALUES(1);
--#
-- source: t/insert.test:203
INSERT INTO t1(a, b) VALUES(1, 1, 1);
--#
-- source: t/insert.test:205
INSERT INTO t1(a, b) VALUES(1, 1), (2);
--#
-- source: t/insert.test:209
INSERT INTO t1(a, b) VALUES(1, 1), (3, 3, 3);
--#
-- source: t/insert.test:217
insert into t1 (a,b) values (a,b);
--#
-- source: t/insert.test:218
insert into t1 SET a=1, b=a+1;
--#
-- source: t/insert.test:219
insert into t1 (a,b) select 1,2;
--#
-- source: t/insert.test:220
INSERT INTO t1 ( a ) SELECT 0 ON DUPLICATE KEY UPDATE a = a + VALUES (a);
--#
-- source: t/insert.test:224
insert into t1 (a,b) values (1,1,1);
--#
-- source: t/insert.test:226
insert into t1 (a,b,b) values (1,1,1);
--#
-- source: t/insert.test:228
insert into t1 (a,a) values (1,1,1);
--#
-- source: t/insert.test:230
insert into t1 (a,a) values (1,1);
--#
-- source: t/insert.test:232
insert into t1 SET a=1,b=2,a=1;
--#
-- source: t/insert.test:234
insert into t1 (b,b) select 1,2;
--#
-- source: t/insert.test:236
INSERT INTO t1 (b,b) SELECT 0,0 ON DUPLICATE KEY UPDATE a = a + VALUES (a);
--#
-- source: t/insert.test:244
create table t1 (id int primary key, data int);
--#
-- source: t/insert.test:245
insert into t1 values (1, 1), (2, 2), (3, 3);
--#
-- source: t/insert.test:246
select row_count();
--#
-- source: t/insert.test:247
insert ignore into t1 values (1, 1);
--#
-- source: t/insert.test:252
replace into t1 values (1, 11);
--#
-- source: t/insert.test:254
replace into t1 values (4, 4);
--#
-- source: t/insert.test:258
insert into t1 values (2, 2) on duplicate key update data= data + 10;
--#
-- source: t/insert.test:260
insert into t1 values (5, 5) on duplicate key update data= data + 10;
--#
-- source: t/insert.test:267
create table t1 (f1 int unique, f2 int);
--#
-- source: t/insert.test:268
create table t2 (f3 int, f4 int);
--#
-- source: t/insert.test:269
create view v1 as select * from t1, t2 where f1= f3;
--#
-- source: t/insert.test:270
insert into t1 values (1,11), (2,22);
--#
-- source: t/insert.test:271
insert into t2 values (1,12), (2,24);
--#
-- source: t/insert.test:273
insert into v1 (f1) values (3) on duplicate key update f3= f3 + 10;
--#
-- source: t/insert.test:275
insert into v1 (f1) values (3) on duplicate key update f1= f3 + 10;
--#
-- source: t/insert.test:288
CREATE TABLE t1 (
  a char(20) NOT NULL,
  b char(7) DEFAULT NULL,
  c char(4) DEFAULT NULL
);
--#
-- source: t/insert.test:294
INSERT INTO t1(a,b,c) VALUES (9.999999e+0, 9.999999e+0, 9.999e+0);
--#
-- source: t/insert.test:295
INSERT INTO t1(a,b,c) VALUES (1.225e-05, 1.225e-05, 1.225e-05);
--#
-- source: t/insert.test:296
INSERT INTO t1(a,b) VALUES (1.225e-04, 1.225e-04);
--#
-- source: t/insert.test:297
INSERT INTO t1(a,b) VALUES (1.225e-01, 1.225e-01);
--#
-- source: t/insert.test:298
INSERT INTO t1(a,b) VALUES (1.225877e-01, 1.225877e-01);
--#
-- source: t/insert.test:299
INSERT INTO t1(a,b) VALUES (1.225e+01, 1.225e+01);
--#
-- source: t/insert.test:300
INSERT INTO t1(a,b,c) VALUES (1.225e+01, 1.225e+01, 1.225e+01);
--#
-- source: t/insert.test:301
INSERT INTO t1(a,b) VALUES (1.225e+05, 1.225e+05);
--#
-- source: t/insert.test:302
INSERT INTO t1(a,b) VALUES (1.225e+10, 1.225e+10);
--#
-- source: t/insert.test:303
INSERT INTO t1(a,b) VALUES (1.225e+15, 1.225e+15);
--#
-- source: t/insert.test:304
INSERT INTO t1(a,b) VALUES (5000000e+0, 5000000e+0);
--#
-- source: t/insert.test:305
INSERT INTO t1(a,b) VALUES (1.25e+78, 1.25e+78);
--#
-- source: t/insert.test:306
INSERT INTO t1(a,b) VALUES (1.25e-94, 1.25e-94);
--#
-- source: t/insert.test:307
INSERT INTO t1(a,b) VALUES (1.25e+203, 1.25e+203);
--#
-- source: t/insert.test:308
INSERT INTO t1(a,b) VALUES (1.25e-175, 1.25e-175);
--#
-- source: t/insert.test:309
INSERT INTO t1(a,c) VALUES (1.225e+0, 1.225e+0);
--#
-- source: t/insert.test:310
INSERT INTO t1(a,c) VALUES (1.37e+0, 1.37e+0);
--#
-- source: t/insert.test:311
INSERT INTO t1(a,c) VALUES (-1.37e+0, -1.37e+0);
--#
-- source: t/insert.test:312
INSERT INTO t1(a,c) VALUES (1.87e-3, 1.87e-3);
--#
-- source: t/insert.test:313
INSERT INTO t1(a,c) VALUES (-1.87e-2, -1.87e-2);
--#
-- source: t/insert.test:314
INSERT INTO t1(a,c) VALUES (5000e+0, 5000e+0);
--#
-- source: t/insert.test:315
INSERT INTO t1(a,c) VALUES (-5000e+0, -5000e+0);
--#
-- source: t/insert.test:320
CREATE TABLE t1 (
  a char(20) NOT NULL,
  b char(7) DEFAULT NULL,
  c char(5)
);
--#
-- source: t/insert.test:358
CREATE TABLE t (a CHAR(10),b INT);
--#
-- source: t/insert.test:360
INSERT INTO t(a) SELECT rand() FROM t;
--#
-- source: t/insert.test:367
CREATE TABLE t1 (c1 INT NOT NULL);
--#
-- source: t/insert.test:368
INSERT INTO t1 VALUES(4188.32999999999992724042385816574096679687500),
('4188.32999999999992724042385816574096679687500'), (4188);
--#
-- source: t/insert.test:372
CREATE TABLE t2 (c1 BIGINT);
--#
-- source: t/insert.test:373
INSERT INTO t2 VALUES('15449237462.0000000000');
--#
-- source: t/insert.test:381
CREATE TABLE t1(f1 FLOAT);
--#
-- source: t/insert.test:382
INSERT INTO t1 VALUES (1.23);
--#
-- source: t/insert.test:383
CREATE TABLE t2(f1 CHAR(1));
--#
-- source: t/insert.test:384
INSERT INTO t2 SELECT f1 FROM t1;
--#
-- source: t/insert.test:396
create table t1 (data varchar(4) not null);
--#
-- source: t/insert.test:430
INSERT INTO t1 (a, a) VALUES (1, 1);
--#
-- source: t/insert.test:433
INSERT IGNORE t1 (a, a) VALUES (1, 1);
--#
-- source: t/insert.test:436
INSERT IGNORE t1 (a, a) SELECT 1,1;
--#
-- source: t/insert.test:439
INSERT IGNORE t1 (a, a) SELECT 1,1 UNION SELECT 2,2;
--#
-- source: t/insert.test:448
INSERT DELAYED INTO t1 VALUES ( 1 );
--#
-- source: t/insert.test:449
REPLACE DELAYED INTO t1 VALUES ( 1 );
--#
-- source: t/insert.test:473
CREATE TABLE default_date(a DATE NOT NULL DEFAULT '0000-00-00');
--#
-- source: t/insert.test:487
INSERT INTO default_date VALUES('0000-00-00');
--#
-- source: t/insert.test:489
SELECT * FROM default_date;
--#
-- source: t/insert.test:491
DROP TABLE default_date;
--#
-- source: t/insert.test:498
CREATE TABLE t (a INT PRIMARY KEY);
--#
-- source: t/insert.test:499
INSERT IGNORE INTO t VALUES (1);
--#
-- source: t/insert.test:500
INSERT IGNORE INTO t VALUES (1),(1);
--#
-- source: t/insert.test:508
CREATE TABLE t1(pk INTEGER PRIMARY KEY, a INTEGER);
--#
-- source: t/insert.test:509
CREATE TABLE t2(pk INTEGER PRIMARY KEY, a INTEGER);
--#
-- source: t/insert.test:510
CREATE TABLE t3(a INTEGER);
--#
-- source: t/insert.test:511
CREATE TABLE t4(b INTEGER);
--#
-- source: t/insert.test:513
INSERT INTO t2 VALUES(1, 10), (2, 20), (3, 30), (4, 40);
--#
-- source: t/insert.test:514
INSERT INTO t3 VALUES(1), (3);
--#
-- source: t/insert.test:517
CREATE VIEW v1 AS
SELECT * FROM t1 WHERE pk IN (SELECT a FROM t3);
--#
-- source: t/insert.test:520
CREATE VIEW v2 AS
SELECT * FROM t2 WHERE pk IN (SELECT a FROM t3);
--#
-- source: t/insert.test:523
CREATE VIEW v3 AS
SELECT t1.pk,t1.a FROM t1 JOIN t4 ON pk IN (SELECT a FROM t3);
--#
-- source: t/insert.test:529
INSERT INTO v1
SELECT * FROM v2;
--#
-- source: t/insert.test:537
INSERT INTO v3(pk,a)
SELECT * FROM v2;
--#
-- source: t/insert.test:547
INSERT INTO v1
SELECT dt.pk, v2.a
FROM (SELECT * FROM v2) AS dt JOIN v2 ON dt.pk=v2.pk;
--#
-- source: t/insert.test:560
CREATE VIEW v AS SELECT * FROM t1 JOIN t2 ON TRUE;
--#
-- source: t/insert.test:563
INSERT INTO v(a) VALUES(1);
--#
-- source: t/insert.test:569
INSERT INTO v(b) VALUES(1);
--#
-- source: t/insert.test:575
INSERT INTO v(a) SELECT 2;
--#
-- source: t/insert.test:581
INSERT INTO v(b) SELECT 2;
--#
-- source: t/insert.test:594
CREATE TABLE t1(a1 INTEGER PRIMARY KEY, b1 INTEGER);
--#
-- source: t/insert.test:595
CREATE TABLE t2(a2 INTEGER PRIMARY KEY, b2 INTEGER);
--#
-- source: t/insert.test:598
INSERT INTO v(a1,b1) VALUES (11, 0) ON DUPLICATE KEY UPDATE b1=b1+1;
--#
-- source: t/insert.test:601
INSERT INTO v(a2,b2) VALUES (21, 0) ON DUPLICATE KEY UPDATE b2=b2+1;
--#
-- source: t/insert.test:604
SELECT * FROM v;
--#
-- source: t/insert.test:609
INSERT INTO v(a1,b1) SELECT 11, 0 ON DUPLICATE KEY UPDATE b1=b1+1;
--#
-- source: t/insert.test:612
INSERT INTO v(a2,b2) SELECT 21, 0 ON DUPLICATE KEY UPDATE b2=b2+1;
--#
-- source: t/insert.test:624
CREATE VIEW v1 AS SELECT a FROM t1 ORDER BY a;
--#
-- source: t/insert.test:626
INSERT INTO v1 SELECT 3;
--#
-- source: t/insert.test:627
REPLACE INTO v1 SELECT 3;
--#
-- source: t/insert.test:629
INSERT INTO v1 VALUES(3);
--#
-- source: t/insert.test:630
REPLACE INTO v1 VALUES(3);
--#
-- source: t/insert.test:639
CREATE TABLE t1 ( pk INT, PRIMARY KEY (pk));
--#
-- source: t/insert.test:645
CREATE VIEW v1 AS SELECT * FROM t2 AS a
                  WHERE a.pk IN ( SELECT pk FROM t1 AS b WHERE b.pk = a.pk );
--#
-- source: t/insert.test:648
CREATE VIEW v2 AS SELECT * FROM t1 AS a
                  WHERE a.pk IN ( SELECT pk FROM v1 AS b WHERE b.pk = a.pk );
--#
-- source: t/insert.test:664
CREATE TABLE t1 (pk INT, PRIMARY KEY (pk));
--#
-- source: t/insert.test:687
CREATE TABLE t1 (fld1 INT PRIMARY KEY) ENGINE=INNODB;
--#
-- source: t/insert.test:688
CREATE TABLE t2 (fld2 INT, FOREIGN KEY (fld2) REFERENCES t1 (fld1))
ENGINE=INNODB;
--#
-- source: t/insert.test:694
INSERT IGNORE INTO t2 VALUES(1);
--#
-- source: t/insert.test:695
UPDATE IGNORE t2 SET fld2=20 WHERE fld2=0;
--#
-- source: t/insert.test:696
UPDATE IGNORE t1 SET fld1=20 WHERE fld1=0;
--#
-- source: t/insert.test:699
UPDATE IGNORE t1, t2 SET t2.fld2= t2.fld2 + 3;
--#
-- source: t/insert.test:700
UPDATE IGNORE t1, t2 SET t1.fld1= t1.fld1 + 3;
--#
-- source: t/insert.test:707
UPDATE t2 SET fld2=20 WHERE fld2=0;
--#
-- source: t/insert.test:710
UPDATE t1 SET fld1=20 WHERE fld1=0;
--#
-- source: t/insert.test:713
UPDATE t1, t2 SET t2.fld2= t2.fld2 + 3;
--#
-- source: t/insert.test:716
UPDATE t1, t2 SET t1.fld1= t1.fld1 + 3;
--#
-- source: t/insert.test:725
CREATE TABLE t1 (fld1 INT PRIMARY KEY) ENGINE= INNODB;
--#
-- source: t/insert.test:727
CREATE TABLE t2 (fld1 VARCHAR(10), fld2 INT NOT NULL,
CONSTRAINT fk FOREIGN KEY (fld2) REFERENCES t1(fld1)) ENGINE= INNODB;
--#
-- source: t/insert.test:732
INSERT INTO t2 VALUES('abc', 2) ON DUPLICATE KEY UPDATE fld1= 'def';
--#
-- source: t/insert.test:734
REPLACE INTO t2 VALUES('abc', 2);
--#
-- source: t/insert.test:736
INSERT IGNORE INTO t2 VALUES('abc', 2) ON DUPLICATE KEY UPDATE fld1= 'def';
--#
-- source: t/insert.test:754
CREATE TABLE table_target   ( mexs_id CHAR(8), messzeit TIMESTAMP, PRIMARY KEY (mexs_id));
--#
-- source: t/insert.test:755
CREATE TABLE table_target2  ( mexs_id CHAR(8), messzeit TIMESTAMP, PRIMARY KEY (mexs_id));
--#
-- source: t/insert.test:756
CREATE TABLE table_target3  ( mexs_id CHAR(8), messzeit TIMESTAMP, PRIMARY KEY (mexs_id));
--#
-- source: t/insert.test:757
CREATE VIEW view_target2 AS SELECT mexs_id,messzeit FROM table_target2;
--#
-- source: t/insert.test:761
CREATE TABLE table_countries ( country CHAR(2), iso_short_en VARCHAR(64), PRIMARY KEY (country));
--#
-- source: t/insert.test:762
INSERT INTO table_countries VALUES ('YY','Entenhausen');
--#
-- source: t/insert.test:764
CREATE TABLE table_stations ( mexs_id VARCHAR(8), icao VARCHAR(4), country CHAR(2), PRIMARY KEY (mexs_id), UNIQUE KEY icao (icao), KEY country (country), CONSTRAINT stations_ibfk_8 FOREIGN KEY (country) REFERENCES table_countries (country) ON UPDATE CASCADE);
--#
-- source: t/insert.test:765
INSERT INTO table_stations VALUES ('87654321','XXXX','YY');
--#
-- source: t/insert.test:769
CREATE TABLE table_source ( id varchar(4), datetime TIMESTAMP, PRIMARY KEY (id));
--#
-- source: t/insert.test:770
INSERT INTO  table_source VALUES ('XXXX','2006-07-12 07:50:00');
--#
-- source: t/insert.test:785
REPLACE INTO    table_target
SELECT          stations.mexs_id AS mexs_id, datetime AS messzeit
FROM            table_source
INNER JOIN      view_stations AS stations
ON              table_source.id = stations.icao
LEFT JOIN       table_target AS old
USING           (mexs_id);
--#
-- source: t/insert.test:794
REPLACE INTO    view_target2
SELECT          stations.mexs_id AS mexs_id, datetime AS messzeit
FROM            table_source
INNER JOIN      view_stations AS stations
ON              table_source.id = stations.icao
LEFT JOIN       view_target2 AS old
USING           (mexs_id);
--#
-- source: t/insert.test:803
REPLACE INTO    view_target3
SELECT          stations.mexs_id AS mexs_id, datetime AS messzeit
FROM            table_source
INNER JOIN      view_stations AS stations
ON              table_source.id = stations.icao
LEFT JOIN       view_target3 AS old
USING           (mexs_id);
--#
-- source: t/insert.test:830
REPLACE INTO    table_target2 VALUES ('00X45Y78','2006-07-12 07:50:00');
--#
-- source: t/insert.test:831
REPLACE INTO    view_target2  VALUES ('12X45Y78','2006-07-12 07:50:00');
--#
-- source: t/insert.test:833
SELECT          stations.mexs_id AS mexs_id, datetime AS messzeit
FROM            table_source
INNER JOIN      view_stations AS stations
ON              table_source.id = stations.icao
LEFT JOIN       view_target2 AS old
USING           (mexs_id);
--#
-- source: t/insert.test:859
SELECT * FROM table_target;
--#
-- source: t/insert.test:860
SELECT * FROM view_target2;
--#
-- source: t/insert.test:861
SELECT * FROM view_target3;
--#
-- source: t/insert.test:863
DROP VIEW  view_stations;
--#
-- source: t/insert.test:864
DROP TABLE table_source;
--#
-- source: t/insert.test:865
DROP TABLE table_stations;
--#
-- source: t/insert.test:866
DROP TABLE table_countries;
--#
-- source: t/insert.test:867
DROP TABLE table_target;
--#
-- source: t/insert.test:868
DROP TABLE table_target2;
--#
-- source: t/insert.test:869
DROP TABLE table_target3;
--#
-- source: t/insert.test:870
DROP VIEW  view_target2;
--#
-- source: t/insert.test:871
DROP VIEW  view_target3;
--#
-- source: t/insert.test:895
INSERT INTO t1(a, a) VALUES (1, 1);
--#
-- source: t/insert.test:898
INSERT INTO t1(a, a, b, b) VALUES (1, 1, 2, 2);
--#
-- source: t/insert.test:902
INSERT INTO t1(a, a, a, a) VALUES (1, 1, 1, 1);
--#
-- source: t/insert.test:908
CREATE TABLE t1(a INT,
                b INT GENERATED ALWAYS AS (-a) VIRTUAL,
		        c INT GENERATED ALWAYS AS (-a) STORED);
--#
-- source: t/insert.test:912
INSERT INTO t1(a) VALUES (1);
--#
-- source: t/insert.test:914
INSERT INTO t1(a,a) VALUES (1,1);
--#
-- source: t/insert.test:926
CREATE TABLE t1 ( f1 INTEGER, INDEX ( f1 ) );
--#
-- source: t/insert.test:931
INSERT INTO t2
  SELECT STRAIGHT_JOIN *
  FROM t1 AS alias1
  WHERE EXISTS (
    SELECT * FROM (
      SELECT * FROM t1 JOIN t1 AS alias2 USING ( f1 )
    ) AS alias3
    WHERE alias1.f1 < 20
  );
--#
-- source: t/insert.test:950
CREATE TABLE t(id INT PRIMARY KEY, x INT);
--#
-- source: t/insert.test:951
INSERT INTO t VALUES (0, 0) ON DUPLICATE KEY UPDATE x = VALUES(x) + 1;
--#
-- source: t/insert.test:952
INSERT INTO t VALUES (0, 0)
       ON DUPLICATE KEY UPDATE x = (SELECT VALUES(x)+1 FROM t t1);
--#
-- source: t/insert.test:954
SELECT VALUES(x) FROM t;
--#
-- source: t/insert.test:955
INSERT INTO t VALUES (1, VALUES(x));
--#
-- source: t/insert.test:961
CREATE TABLE t1 (
  pk INTEGER NOT NULL,
  col_varchar VARCHAR(64) DEFAULT NULL,
  col_blob BLOB,
  PRIMARY KEY (pk)
);
--#
-- source: t/insert.test:968
CREATE VIEW v1 AS
SELECT col_blob, pk, col_varchar
FROM t1
WHERE pk between 4 and 5;
--#
-- source: t/insert.test:973
CREATE TABLE t2 (
  pk INTEGER NOT NULL,
  col_int INTEGER DEFAULT NULL,
  col_blob BLOB,
  PRIMARY KEY (pk)
);
--#
-- source: t/insert.test:980
INSERT INTO t2 VALUES (7,8, 0xEFBFBDEFBFBDEFBFBDEFBFBD004A);
--#
-- source: t/insert.test:1048
CREATE TABLE t1 (f1 INTEGER, KEY k1 ((1)));
--#
-- source: t/insert.test:1060
CREATE TABLE t1 (f1 INTEGER, b INTEGER AS ((1)) INVISIBLE, KEY k1(b));
--#
-- source: t/insert.test:1075
INSERT INTO t1 (*) VALUES (0, 1);
--#
-- source: t/insert_debug.test:13
CREATE TABLE t1(c1 VARCHAR(10) NOT NULL, c2 VARCHAR(10) NOT NULL, c3 VARCHAR(10) NOT NULL);
--#
-- source: t/insert_debug.test:14
INSERT INTO t1(c1, c2, c3) VALUES('A1','B1','IT1'), ('A2','B2','IT1'), ('A3','B3','IT1'), ('A4','B4','IT1'), ('A5','B5','IT1'), ('A6','B6','IT1'), ('A7','B7','IT1');
--#
-- source: t/insert_debug.test:16
CREATE TABLE t2(c1 VARCHAR(10) NOT NULL, c2 VARCHAR(10) NOT NULL, c3 VARCHAR(10) NOT NULL);
--#
-- source: t/insert_debug.test:17
INSERT INTO t2(c1, c2, c3) VALUES ('A3','B3','IT2'), ('A2','B2','IT2'), ('A4','B4','IT2'), ('A5','B5','II2');
--#
-- source: t/insert_debug.test:19
CREATE TABLE result(id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT, c1 VARCHAR(10) NOT NULL, c2 VARCHAR(10),
c3 VARCHAR(10), update_count INT DEFAULT 0, UNIQUE KEY uniq_idx (c1,c2), PRIMARY KEY (id)) ENGINE = innodb;
--#
-- source: t/insert_debug.test:42
INSERT INTO result(c1, c2, c3) SELECT * FROM t2 ON DUPLICATE KEY UPDATE c2=t2.c2, c3='UT2', update_count=update_count+1;
--#
-- source: t/insert_debug.test:48
SELECT * FROM result;
--#
-- source: t/insert_debug.test:52
DROP TABLE result;
--#
-- source: t/insert_myisam.test:8
create table t1 (sid char(20), id int(2) NOT NULL auto_increment, key(sid, id)) engine=myisam;
--#
-- source: t/insert_myisam.test:9
insert into t1 values ('skr',NULL),('skr',NULL),('test',NULL);
--#
-- source: t/insert_myisam.test:12
insert into t1 values ('rts',NULL),('rts',NULL),('test',NULL);
--#
-- source: t/insert_myisam.test:18
create table t1 (id int primary key auto_increment, data int, unique(data)) engine=myisam;
--#
-- source: t/insert_myisam.test:19
insert ignore into t1 values(NULL,100),(NULL,110),(NULL,120);
--#
-- source: t/insert_myisam.test:20
insert ignore into t1 values(NULL,10),(NULL,20),(NULL,110),(NULL,120),(NULL,100),(NULL,90);
--#
-- source: t/insert_myisam.test:21
insert ignore into t1 values(NULL,130),(NULL,140),(500,110),(550,120),(450,100),(NULL,150);
--#
-- source: t/insert_myisam.test:31
CREATE TABLE t2(a INT) ENGINE=MyISAM;
--#
-- source: t/insert_myisam.test:34
INSERT INTO t1(b) VALUES (1);
--#
-- source: t/insert_select.test:9
create table t1 (bandID MEDIUMINT UNSIGNED NOT NULL PRIMARY KEY, payoutID SMALLINT UNSIGNED NOT NULL);
--#
-- source: t/insert_select.test:11
create table t2 (payoutID SMALLINT UNSIGNED NOT NULL PRIMARY KEY);
--#
-- source: t/insert_select.test:12
insert into t2 (payoutID) SELECT DISTINCT payoutID FROM t1;
--#
-- source: t/insert_select.test:14
insert into t2 (payoutID) SELECT payoutID+10 FROM t1;
--#
-- source: t/insert_select.test:15
insert ignore into t2 (payoutID) SELECT payoutID+10 FROM t1;
--#
-- source: t/insert_select.test:30
create table t2 (a int not null);
--#
-- source: t/insert_select.test:33
insert into t1 values (a+3);
--#
-- source: t/insert_select.test:34
insert into t1 values (4),(a+5);
--#
-- source: t/insert_select.test:38
insert into t1 select * from t1 as t2;
--#
-- source: t/insert_select.test:41
insert into t2 select * from t1 as t2;
--#
-- source: t/insert_select.test:44
insert into t1 select t2.a from t1,t2;
--#
-- source: t/insert_select.test:48
insert into t1 select * from t1,t1;
--#
-- source: t/insert_select.test:55
create table t1 (a int not null primary key, b char(10));
--#
-- source: t/insert_select.test:56
create table t2 (a int not null, b char(10));
--#
-- source: t/insert_select.test:57
insert into t1 values (1,"t1:1"),(3,"t1:3");
--#
-- source: t/insert_select.test:58
insert into t2 values (2,"t2:2"), (3,"t2:3");
--#
-- source: t/insert_select.test:63
replace into t1 select * from t2;
--#
-- source: t/insert_select.test:71
CREATE TABLE t1 ( USID INTEGER UNSIGNED, ServerID TINYINT UNSIGNED, State ENUM ('unknown', 'Access-Granted', 'Session-Active', 'Session-Closed' ) NOT NULL DEFAULT 'unknown', SessionID CHAR(32), User CHAR(32) NOT NULL DEFAULT '<UNKNOWN>', NASAddr INTEGER UNSIGNED, NASPort INTEGER UNSIGNED, NASPortType INTEGER UNSIGNED, ConnectSpeed INTEGER UNSIGNED, CarrierType CHAR(32), CallingStationID CHAR(32), CalledStationID CHAR(32), AssignedAddr INTEGER UNSIGNED, SessionTime INTEGER UNSIGNED, PacketsIn INTEGER UNSIGNED, OctetsIn INTEGER UNSIGNED, PacketsOut INTEGER UNSIGNED, OctetsOut INTEGER UNSIGNED, TerminateCause INTEGER UNSIGNED, UnauthTime TINYINT UNSIGNED, AccessRequestTime DATETIME, AcctStartTime DATETIME, AcctLastTime DATETIME, LastModification TIMESTAMP NOT NULL);
--#
-- source: t/insert_select.test:72
CREATE TABLE t2 ( USID INTEGER UNSIGNED AUTO_INCREMENT, ServerID TINYINT UNSIGNED, State ENUM ('unknown', 'Access-Granted', 'Session-Active', 'Session-Closed' ) NOT NULL DEFAULT 'unknown', SessionID CHAR(32), User TEXT NOT NULL, NASAddr INTEGER UNSIGNED, NASPort INTEGER UNSIGNED, NASPortType INTEGER UNSIGNED, ConnectSpeed INTEGER UNSIGNED, CarrierType CHAR(32), CallingStationID CHAR(32), CalledStationID CHAR(32), AssignedAddr INTEGER UNSIGNED, SessionTime INTEGER UNSIGNED, PacketsIn INTEGER UNSIGNED, OctetsIn INTEGER UNSIGNED, PacketsOut INTEGER UNSIGNED, OctetsOut INTEGER UNSIGNED, TerminateCause INTEGER UNSIGNED, UnauthTime TINYINT UNSIGNED, AccessRequestTime DATETIME, AcctStartTime DATETIME, AcctLastTime DATETIME, LastModification TIMESTAMP NOT NULL, INDEX(USID,ServerID,NASAddr,SessionID), INDEX(AssignedAddr));
--#
-- source: t/insert_select.test:73
INSERT INTO t1 VALUES (39,42,'Access-Granted','46','491721000045',2130706433,17690,NULL,NULL,'Localnet','491721000045','49172200000',754974766,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2003-07-18 00:11:21',NULL,NULL,20030718001121);
--#
-- source: t/insert_select.test:74
INSERT INTO t2 SELECT USID, ServerID, State, SessionID, User, NASAddr, NASPort, NASPortType, ConnectSpeed, CarrierType, CallingStationID, CalledStationID, AssignedAddr, SessionTime, PacketsIn, OctetsIn, PacketsOut, OctetsOut, TerminateCause, UnauthTime, AccessRequestTime, AcctStartTime, AcctLastTime, LastModification from t1 LIMIT 1;
--#
-- source: t/insert_select.test:81
create table t2 (ff1 int unique, ff2 int default 1);
--#
-- source: t/insert_select.test:82
insert into t1 values (1),(1),(2);
--#
-- source: t/insert_select.test:83
insert into t2(ff1) select f1 from t1 on duplicate key update ff2=ff2+1;
--#
-- source: t/insert_select.test:93
create table t3 (c int, d int);
--#
-- source: t/insert_select.test:95
insert into t2 values (1,2);
--#
-- source: t/insert_select.test:96
insert into t3 values (1,6),(3,7);
--#
-- source: t/insert_select.test:98
insert into t1 select a from t2 on duplicate key update a= t1.a + t2.b;
--#
-- source: t/insert_select.test:101
insert into t1 select a+1 from t2 on duplicate key update t1.a= t1.a + t2.b+1;
--#
-- source: t/insert_select.test:104
insert into t1 select t3.c from t3 on duplicate key update a= a + t3.d;
--#
-- source: t/insert_select.test:107
insert into t1 select t2.a from t2 group by t2.a on duplicate key update a= a + 10;
--#
-- source: t/insert_select.test:111
insert into t1 select t2.a from t2 on duplicate key update a= a + t2.b;
--#
-- source: t/insert_select.test:113
insert into t1 select t2.a from t2 on duplicate key update t2.a= a + t2.b;
--#
-- source: t/insert_select.test:115
insert into t1 select t2.a from t2 group by t2.a on duplicate key update a= t1.a + t2.b;
--#
-- source: t/insert_select.test:122
insert into t1(f1) select if(max(f1) is null, '2000',max(f1)+1) from t1;
--#
-- source: t/insert_select.test:131
create table t1(x int, y int);
--#
-- source: t/insert_select.test:132
create table t2(x int, z int);
--#
-- source: t/insert_select.test:133
insert into t1(x,y) select x,z from t2 on duplicate key update x=values(x);
--#
-- source: t/insert_select.test:135
insert into t1(x,y) select x,z from t2 on duplicate key update x=values(z);
--#
-- source: t/insert_select.test:137
insert into t1(x,y) select x,z from t2 on duplicate key update x=values(t2.x);
--#
-- source: t/insert_select.test:150
INSERT INTO t1 SELECT a + 2 FROM t1 LIMIT 1;
--#
-- source: t/insert_select.test:160
CREATE TABLE t1 (
    f1 int(10) unsigned NOT NULL auto_increment PRIMARY KEY,
    f2 varchar(100) NOT NULL default ''
);
--#
-- source: t/insert_select.test:164
CREATE TABLE t2 (
    f1 varchar(10) NOT NULL default '',
    f2 char(3) NOT NULL default '',
    PRIMARY KEY  (`f1`),
    KEY `k1` (`f2`, `f1`)
);
--#
-- source: t/insert_select.test:175
SELECT min(t2.f1) FROM t1, t2 where t2.f2 = 'SIR' GROUP BY t1.f1;
--#
-- source: t/insert_select.test:177
INSERT INTO t1 (f2)
  SELECT min(t2.f1) FROM t1, t2 where t2.f2 = 'SIR' GROUP BY t1.f1;
--#
-- source: t/insert_select.test:189
CREATE TABLE t1 (x int, y int);
--#
-- source: t/insert_select.test:190
CREATE TABLE t2 (z int, y int);
--#
-- source: t/insert_select.test:201
CREATE TABLE bug21774_1.t1(id VARCHAR(10) NOT NULL,label VARCHAR(255));
--#
-- source: t/insert_select.test:202
CREATE TABLE bug21774_2.t1(id VARCHAR(10) NOT NULL,label VARCHAR(255));
--#
-- source: t/insert_select.test:203
CREATE TABLE bug21774_1.t2(id VARCHAR(10) NOT NULL,label VARCHAR(255));
--#
-- source: t/insert_select.test:205
INSERT INTO bug21774_2.t1 SELECT t1.* FROM bug21774_1.t1;
--#
-- source: t/insert_select.test:208
INSERT INTO bug21774_2.t1 SELECT t1.* FROM t1;
--#
-- source: t/insert_select.test:218
create table t1(f1 int primary key, f2 int);
--#
-- source: t/insert_select.test:221
insert into t1 values (1,1) on duplicate key update f2=1;
--#
-- source: t/insert_select.test:222
insert into t1 values (1,1) on duplicate key update f2=2;
--#
-- source: t/insert_select.test:230
CREATE TABLE t1 (f1 INT, f2 INT );
--#
-- source: t/insert_select.test:231
CREATE TABLE t2  (f1 INT PRIMARY KEY, f2 INT);
--#
-- source: t/insert_select.test:232
INSERT INTO t1 VALUES (1,1),(2,2),(10,10);
--#
-- source: t/insert_select.test:234
INSERT INTO t2 (f1, f2)
  SELECT f1, f1 FROM t2 src WHERE f1 < 2
  ON DUPLICATE KEY UPDATE f1 = 100 + src.f1;
--#
-- source: t/insert_select.test:244
CREATE TABLE t1 ( a INT KEY, b INT );
--#
-- source: t/insert_select.test:245
INSERT INTO t1 VALUES ( 0, 1 );
--#
-- source: t/insert_select.test:247
INSERT INTO t1 ( b ) SELECT MAX( b ) FROM t1 WHERE b = 2;
--#
-- source: t/insert_select.test:255
CREATE TABLE t1 (c VARCHAR(30), INDEX ix_c (c(10))) charset utf8mb4;
--#
-- source: t/insert_select.test:256
CREATE TABLE t2 (d VARCHAR(10));
--#
-- source: t/insert_select.test:257
INSERT INTO t1 (c) VALUES ('7_chars'), ('13_characters');
--#
-- source: t/insert_select.test:259
EXPLAIN
  SELECT (SELECT SUM(LENGTH(c)) FROM t1 WHERE c='13_characters') FROM t1;
--#
-- source: t/insert_select.test:262
SELECT (SELECT SUM(LENGTH(c)) FROM t1 WHERE c='13_characters') FROM t1;
--#
-- source: t/insert_select.test:264
INSERT INTO t2 (d) 
  SELECT (SELECT SUM(LENGTH(c)) FROM t1 WHERE c='13_characters') FROM t1;
--#
-- source: t/insert_select.test:267
INSERT INTO t2 (d) 
  SELECT (SELECT SUM(LENGTH(c)) FROM t1 WHERE c='7_chars') FROM t1;
--#
-- source: t/insert_select.test:270
INSERT INTO t2 (d)
  SELECT (SELECT SUM(LENGTH(c)) FROM t1 WHERE c IN (SELECT t1.c FROM t1)) 
  FROM t1;
--#
-- source: t/insert_select.test:282
CREATE TABLE t1 (
  id INT AUTO_INCREMENT PRIMARY KEY,
  prev_id INT,
  join_id INT DEFAULT 0);
--#
-- source: t/insert_select.test:287
INSERT INTO t1 (prev_id) VALUES (NULL), (1), (2);
--#
-- source: t/insert_select.test:290
CREATE TABLE t2 (join_id INT);
--#
-- source: t/insert_select.test:291
INSERT INTO t2 (join_id) VALUES (0);
--#
-- source: t/insert_select.test:293
INSERT INTO t1 (prev_id) SELECT id
  FROM t2 LEFT JOIN t1 ON t1.join_id = t2.join_id
  ORDER BY id DESC LIMIT 1;
--#
-- source: t/insert_select.test:308
CREATE TABLE t1 (
  id INT AUTO_INCREMENT PRIMARY KEY,
  a VARCHAR(100) CHARACTER SET ARMSCII8
);
--#
-- source: t/insert_select.test:312
INSERT INTO t1 (a) VALUES('abc-def');
--#
-- source: t/insert_select.test:313
INSERT INTO t1 (a) VALUES(x'616263AC646566');
--#
-- source: t/insert_select.test:314
INSERT INTO t1 (a) VALUES('\'(),-.');
--#
-- source: t/insert_select.test:315
INSERT INTO t1 (a) VALUES(x'FFA5A4ABACA9');
--#
-- source: t/insert_select.test:317
SELECT *, HEX(a) FROM t1 WHERE a = 'abc-def';
--#
-- source: t/insert_select.test:318
SELECT *, HEX(a) FROM t1 WHERE a = x'616263AC646566';
--#
-- source: t/insert_select.test:319
SELECT *, HEX(a) FROM t1 WHERE a = '\'(),-.';
--#
-- source: t/insert_select.test:320
SELECT *, HEX(a) FROM t1 WHERE a = x'FFA5A4ABACA9';
--#
-- source: t/insert_select.test:326
CREATE TABLE t1(id INTEGER PRIMARY KEY);
--#
-- source: t/insert_select.test:327
CREATE TABLE t2(id INTEGER PRIMARY KEY);
--#
-- source: t/insert_select.test:329
INSERT INTO t2 VALUES (2), (3);
--#
-- source: t/insert_select.test:330
INSERT INTO t1
  SELECT MAX(id) FROM t2 GROUP BY id ORDER BY id
    ON DUPLICATE KEY UPDATE t1.id = id + 10;
--#
-- source: t/insert_select.test:340
CREATE TABLE t(id INTEGER PRIMARY KEY, x INTEGER);
--#
-- source: t/insert_select.test:341
INSERT INTO t VALUES (1, 1), (2, 2), (3, 3);
--#
-- source: t/insert_select.test:349
SELECT * FROM t ORDER BY id;
--#
-- source: t/insert_select_myisam.test:13
CREATE TABLE `t1` (
  `numeropost` bigint(20) unsigned NOT NULL default '0',
  `icone` tinyint(4) unsigned NOT NULL default '0',
  `numreponse` bigint(20) unsigned NOT NULL auto_increment,
  `contenu` text NOT NULL,
  `pseudo` varchar(50) NOT NULL default '',
  `date` datetime NOT NULL default '0000-00-00 00:00:00',
  `ip` bigint(11) NOT NULL default '0',
  `signature` tinyint(1) unsigned NOT NULL default '0',
  PRIMARY KEY  (`numeropost`,`numreponse`)
  ,KEY `ip` (`ip`),
  KEY `date` (`date`),
  KEY `pseudo` (`pseudo`),
  KEY `numreponse` (`numreponse`)
) ENGINE=MyISAM;
--#
-- source: t/insert_select_myisam.test:29
CREATE TABLE `t2` (
  `numeropost` bigint(20) unsigned NOT NULL default '0',
  `icone` tinyint(4) unsigned NOT NULL default '0',
  `numreponse` bigint(20) unsigned NOT NULL auto_increment,
  `contenu` text NOT NULL,
  `pseudo` varchar(50) NOT NULL default '',
  `date` datetime NOT NULL default '0000-00-00 00:00:00',
  `ip` bigint(11) NOT NULL default '0',
  `signature` tinyint(1) unsigned NOT NULL default '0',
  PRIMARY KEY  (`numeropost`,`numreponse`),
  KEY `ip` (`ip`),
  KEY `date` (`date`),
  KEY `pseudo` (`pseudo`),
  KEY `numreponse` (`numreponse`)
) ENGINE=MyISAM;
--#
-- source: t/insert_select_myisam.test:45
INSERT INTO t2
(numeropost,icone,numreponse,contenu,pseudo,date,ip,signature) VALUES
(9,1,56,'test','joce','2001-07-25 13:50:53'
,3649052399,0);
--#
-- source: t/insert_select_myisam.test:51
INSERT INTO t1 (numeropost,icone,contenu,pseudo,date,signature,ip)
SELECT 1618,icone,contenu,pseudo,date,signature,ip FROM t2
WHERE numeropost=9 ORDER BY numreponse ASC;
--#
-- source: t/insert_select_myisam.test:57
INSERT INTO t1 (numeropost,icone,contenu,pseudo,date,signature,ip)
SELECT 1718,icone,contenu,pseudo,date,signature,ip FROM t2
WHERE numeropost=9 ORDER BY numreponse ASC;
--#
-- source: t/insert_select_myisam.test:67
CREATE TABLE t1(
 Month date NOT NULL,
 Type tinyint(3) unsigned NOT NULL auto_increment,
 Field int(10) unsigned NOT NULL,
 Count int(10) unsigned NOT NULL,
 UNIQUE KEY Month (Month,Type,Field)
)engine=myisam;
--#
-- source: t/insert_select_myisam.test:75
insert into t1 Values
(20030901, 1, 1, 100),
(20030901, 1, 2, 100),
(20030901, 2, 1, 100),
(20030901, 2, 2, 100),
(20030901, 3, 1, 100);
--#
-- source: t/insert_select_myisam.test:84
Select null, Field, Count From t1 Where Month=20030901 and Type=2;
--#
-- source: t/insert_select_myisam.test:86
create table t2(No int not null, Field int not null, Count int not null);
--#
-- source: t/insert_select_myisam.test:88
insert into t2 Select null, Field, Count From t1 Where Month=20030901 and Type=2;
--#
-- source: t/insert_select_myisam.test:104
INSERT INTO t1 (SEQ, NO) SELECT "1" AS SEQ, IF(MAX(NO) IS NULL, 0, MAX(NO)) + 1 AS NO FROM t1 WHERE (SEQ = 1);
--#
-- source: t/insert_select_myisam.test:105
select SQL_BUFFER_RESULT * from t1 WHERE (SEQ = 1);
--#
-- source: t/insert_update.test:6
CREATE TABLE t1 (a INT, b INT, c INT, UNIQUE (A), UNIQUE(B));
--#
-- source: t/insert_update.test:7
INSERT t1 VALUES (1,2,10), (3,4,20);
--#
-- source: t/insert_update.test:8
INSERT t1 VALUES (5,6,30) ON DUPLICATE KEY UPDATE c=c+100;
--#
-- source: t/insert_update.test:10
INSERT t1 VALUES (5,7,40) ON DUPLICATE KEY UPDATE c=c+100;
--#
-- source: t/insert_update.test:12
INSERT t1 VALUES (8,4,50) ON DUPLICATE KEY UPDATE c=c+1000;
--#
-- source: t/insert_update.test:14
INSERT t1 VALUES (1,4,60) ON DUPLICATE KEY UPDATE c=c+10000;
--#
-- source: t/insert_update.test:17
INSERT t1 VALUES (1,9,70) ON DUPLICATE KEY UPDATE c=c+100000, b=4;
--#
-- source: t/insert_update.test:21
INSERT t1 VALUES (5,6,30), (7,4,40), (8,9,60) ON DUPLICATE KEY UPDATE c=c+100;
--#
-- source: t/insert_update.test:23
INSERT t1 SET a=5 ON DUPLICATE KEY UPDATE b=0;
--#
-- source: t/insert_update.test:25
INSERT t1 VALUES (2,1,11), (7,4,40) ON DUPLICATE KEY UPDATE c=c+VALUES(a);
--#
-- source: t/insert_update.test:26
SELECT *, VALUES(a) FROM t1;
--#
-- source: t/insert_update.test:29
explain SELECT *, VALUES(a) FROM t1;
--#
-- source: t/insert_update.test:30
explain select * from t1 where values(a);
--#
-- source: t/insert_update.test:37
create table t1(a int primary key, b int);
--#
-- source: t/insert_update.test:38
insert into t1 values(1,1),(2,2),(3,3),(4,4),(5,5);
--#
-- source: t/insert_update.test:42
insert into t1 values(4,14),(5,15),(6,16),(7,17),(8,18)
 on duplicate key update b=b+10;
--#
-- source: t/insert_update.test:49
replace into t1 values(5,25),(6,26),(7,27),(8,28),(9,29);
--#
-- source: t/insert_update.test:61
INSERT t1 SELECT 5,6,30 FROM DUAL ON DUPLICATE KEY UPDATE c=c+100;
--#
-- source: t/insert_update.test:63
INSERT t1 SELECT 5,7,40 FROM DUAL ON DUPLICATE KEY UPDATE c=c+100;
--#
-- source: t/insert_update.test:65
INSERT t1 SELECT 8,4,50 FROM DUAL ON DUPLICATE KEY UPDATE c=c+1000;
--#
-- source: t/insert_update.test:67
INSERT t1 SELECT 1,4,60 FROM DUAL ON DUPLICATE KEY UPDATE c=c+10000;
--#
-- source: t/insert_update.test:70
INSERT t1 SELECT 1,9,70 FROM DUAL ON DUPLICATE KEY UPDATE c=c+100000, b=4;
--#
-- source: t/insert_update.test:76
INSERT t2 VALUES (5,6,30,1), (7,4,40,1), (8,9,60,1);
--#
-- source: t/insert_update.test:77
INSERT t2 VALUES (2,1,11,2), (7,4,40,2);
--#
-- source: t/insert_update.test:78
INSERT t1 SELECT a,b,c FROM t2 WHERE d=1 ON DUPLICATE KEY UPDATE c=t1.c+100;
--#
-- source: t/insert_update.test:83
INSERT t1 SELECT a,b,c FROM t2 WHERE d=2 ON DUPLICATE KEY UPDATE c=c+VALUES(a);
--#
-- source: t/insert_update.test:84
INSERT t1 SELECT a,b,c FROM t2 WHERE d=2 ON DUPLICATE KEY UPDATE c=t1.c+VALUES(t1.a);
--#
-- source: t/insert_update.test:95
CREATE TABLE t1
(
  a   BIGINT UNSIGNED,
  b   BIGINT UNSIGNED,
  PRIMARY KEY (a)
);
--#
-- source: t/insert_update.test:102
INSERT INTO t1 VALUES (45, 1) ON DUPLICATE KEY UPDATE b =
  IF(VALUES(b) > t1.b, VALUES(b), t1.b);
--#
-- source: t/insert_update.test:105
INSERT INTO t1 VALUES (45, 2) ON DUPLICATE KEY UPDATE b =
  IF(VALUES(b) > t1.b, VALUES(b), t1.b);
--#
-- source: t/insert_update.test:117
CREATE TABLE t1 (i INT PRIMARY KEY, j INT);
--#
-- source: t/insert_update.test:119
INSERT INTO t1 SELECT 1, j;
--#
-- source: t/insert_update.test:124
CREATE TABLE t3 (a INT, c INT);
--#
-- source: t/insert_update.test:132
INSERT INTO t2 VALUES (1), (3);
--#
-- source: t/insert_update.test:134
INSERT INTO t1 SELECT 1, COUNT(*) FROM t2 ON DUPLICATE KEY UPDATE j= a;
--#
-- source: t/insert_update.test:143
CREATE TABLE t1 (a INT PRIMARY KEY, b INT NOT NULL);
--#
-- source: t/insert_update.test:146
INSERT INTO t1 (a) VALUES (1);
--#
-- source: t/insert_update.test:149
INSERT INTO t1 (a) VALUES (1) ON DUPLICATE KEY UPDATE a = b;
--#
-- source: t/insert_update.test:152
INSERT INTO t1 (a) VALUES (1) ON DUPLICATE KEY UPDATE b = b;
--#
-- source: t/insert_update.test:162
CREATE TABLE t1 (f1 INT AUTO_INCREMENT PRIMARY KEY,
                 f2 VARCHAR(5) NOT NULL UNIQUE);
--#
-- source: t/insert_update.test:164
INSERT t1 (f2) VALUES ('test') ON DUPLICATE KEY UPDATE f1 = LAST_INSERT_ID(f1);
--#
-- source: t/insert_update.test:175
CREATE TABLE `t1` (
  `id` int(11) PRIMARY KEY auto_increment,
  `f1` varchar(10) NOT NULL UNIQUE,
  tim1 timestamp default '2003-01-01 00:00:00' on update current_timestamp
);
--#
-- source: t/insert_update.test:180
INSERT INTO t1 (f1) VALUES ("test1");
--#
-- source: t/insert_update.test:181
SELECT id, f1 FROM t1;
--#
-- source: t/insert_update.test:182
REPLACE INTO t1 VALUES (0,"test1",null);
--#
-- source: t/insert_update.test:192
CREATE TABLE t1 (
  id INT AUTO_INCREMENT PRIMARY KEY,
  c1 CHAR(1) UNIQUE KEY,
  cnt INT DEFAULT 1
);
--#
-- source: t/insert_update.test:197
INSERT INTO t1 (c1) VALUES ('A'), ('B'), ('C');
--#
-- source: t/insert_update.test:199
INSERT  INTO t1 (c1) VALUES ('A'), ('X'), ('Y'), ('Z')
  ON DUPLICATE KEY UPDATE cnt=cnt+1;
--#
-- source: t/insert_update.test:208
CREATE TABLE t1 (
  id INT AUTO_INCREMENT PRIMARY KEY,
  c1 INT NOT NULL,
  cnt INT DEFAULT 1
);
--#
-- source: t/insert_update.test:213
INSERT INTO t1 (id,c1) VALUES (1,10);
--#
-- source: t/insert_update.test:215
CREATE TABLE t2 (id INT, c1 INT);
--#
-- source: t/insert_update.test:216
INSERT INTO t2 VALUES (1,NULL), (2,2);
--#
-- source: t/insert_update.test:218
INSERT INTO t1 (id,c1) SELECT 1,NULL
  ON DUPLICATE KEY UPDATE c1=NULL;
--#
-- source: t/insert_update.test:221
INSERT IGNORE INTO t1 (id,c1) SELECT 1,NULL
  ON DUPLICATE KEY UPDATE c1=NULL, cnt=cnt+1;
--#
-- source: t/insert_update.test:224
INSERT IGNORE INTO t1 (id,c1) SELECT * FROM t2
  ON DUPLICATE KEY UPDATE c1=NULL, cnt=cnt+1;
--#
-- source: t/insert_update.test:235
create table t1(f1 int primary key,
 f2 timestamp NOT NULL default CURRENT_TIMESTAMP on update CURRENT_TIMESTAMP);
--#
-- source: t/insert_update.test:237
insert into t1(f1) values(1);
--#
-- source: t/insert_update.test:239
select @stamp1:=f2 from t1;
--#
-- source: t/insert_update.test:241
insert into t1(f1) values(1) on duplicate key update f1=1;
--#
-- source: t/insert_update.test:243
select @stamp2:=f2 from t1;
--#
-- source: t/insert_update.test:244
select if( @stamp1 = @stamp2, "correct", "wrong");
--#
-- source: t/insert_update.test:248
CREATE TABLE t1(
  a CHAR(20) CHARACTER SET ascii,
  b VARCHAR(20) CHARACTER SET ascii,
  c TEXT(20) CHARACTER SET ascii
);
--#
-- source: t/insert_update.test:253
CREATE TABLE t2(
  a CHAR(20) CHARACTER SET ascii COLLATE ascii_general_ci,
  b VARCHAR(20) CHARACTER SET ascii COLLATE ascii_general_ci,
  c TEXT(20) CHARACTER SET ascii COLLATE ascii_general_ci
);
--#
-- source: t/insert_update.test:258
CREATE TABLE t3(
  a CHAR(20) CHARACTER SET ascii COLLATE ascii_bin,
  b VARCHAR(20) CHARACTER SET ascii COLLATE ascii_bin,
  c TEXT(20) CHARACTER SET ascii COLLATE ascii_bin
);
--#
-- source: t/insert_update.test:266
INSERT INTO t1 values(x'8142', x'8142', x'8142');
--#
-- source: t/insert_update.test:267
INSERT INTO t1 values(x'6162', x'6162', x'6162');
--#
-- source: t/insert_update.test:269
UPDATE t1 SET a=x'8243' where a=x'6162';
--#
-- source: t/insert_update.test:271
INSERT INTO t2 values(x'8142', x'8142', x'8142');
--#
-- source: t/insert_update.test:272
INSERT INTO t2 values(x'6162', x'6162', x'6162');
--#
-- source: t/insert_update.test:274
UPDATE t2 SET a=x'8243' where a=x'6162';
--#
-- source: t/insert_update.test:276
INSERT INTO t3 values(x'8142', x'8142', x'8142');
--#
-- source: t/insert_update.test:277
INSERT INTO t3 values(x'6162', x'6162', x'6162');
--#
-- source: t/insert_update.test:279
UPDATE t3 SET a=x'8243' where a=x'6162';
--#
-- source: t/insert_update.test:299
CREATE VIEW v3 AS SELECT * FROM t3;
--#
-- source: t/insert_update.test:303
INSERT INTO v1 values(x'8142', x'8142', x'8142');
--#
-- source: t/insert_update.test:304
INSERT INTO v1 values(x'6162', x'6162', x'6162');
--#
-- source: t/insert_update.test:308
UPDATE v1 SET a=x'8243' where a=x'6162';
--#
-- source: t/insert_update.test:310
INSERT INTO v2 values(x'8142', x'8142', x'8142');
--#
-- source: t/insert_update.test:311
INSERT INTO v2 values(x'6162', x'6162', x'6162');
--#
-- source: t/insert_update.test:315
UPDATE v2 SET a=x'8243' where a=x'6162';
--#
-- source: t/insert_update.test:317
INSERT INTO v3 values(x'8142', x'8142', x'8142');
--#
-- source: t/insert_update.test:318
INSERT INTO v3 values(x'6162', x'6162', x'6162');
--#
-- source: t/insert_update.test:322
UPDATE v3 SET a=x'8243' where a=x'6162';
--#
-- source: t/insert_update.test:348
CREATE TABLE t_latin1(
  a CHAR(20) CHARACTER SET latin1,
  b VARCHAR(20) CHARACTER SET latin1,
  c TEXT(20) CHARACTER SET latin1
);
--#
-- source: t/insert_update.test:353
CREATE TABLE t_gb2312(
  a CHAR(20) CHARACTER SET gb2312,
  b VARCHAR(20) CHARACTER SET gb2312,
  c TEXT(20) CHARACTER SET gb2312
);
--#
-- source: t/insert_update.test:358
CREATE TABLE t_utf8(
  a CHAR(20) CHARACTER SET utf8mb3,
  b VARCHAR(20) CHARACTER SET utf8mb3,
  c TEXT(20) CHARACTER SET utf8mb3
);
--#
-- source: t/insert_update.test:364
INSERT INTO t_latin1 values(x'f242', x'f242', x'f242');
--#
-- source: t/insert_update.test:365
UPDATE t_latin1 SET a=x'f343' where a=x'f242';
--#
-- source: t/insert_update.test:366
INSERT INTO t_gb2312 values(x'e5ac', x'e5ac', x'e5ac');
--#
-- source: t/insert_update.test:367
UPDATE t_gb2312 SET a=x'e6af' where a=x'e5ac';
--#
-- source: t/insert_update.test:369
INSERT INTO t_utf8 values(x'e4b8ad', x'e4b8ad', x'e4b8ad');
--#
-- source: t/insert_update.test:371
INSERT INTO t_utf8 values(x'f4b8ad', x'f4b8ad', x'f4b8ad');
--#
-- source: t/insert_update.test:373
UPDATE t_utf8 SET a=x'e69687' where a=x'e4b8ad';
--#
-- source: t/insert_update.test:375
UPDATE t_utf8 SET a=x'f69687' where a=x'e69687';
--#
-- source: t/insert_update.test:392
CREATE VIEW v_latin1 AS SELECT * FROM t_latin1;
--#
-- source: t/insert_update.test:393
CREATE VIEW v_gb2312 AS SELECT * FROM t_gb2312;
--#
-- source: t/insert_update.test:394
CREATE VIEW v_utf8 AS SELECT * FROM t_utf8;
--#
-- source: t/insert_update.test:397
INSERT INTO v_latin1 values(x'f242', x'f242', x'f242');
--#
-- source: t/insert_update.test:398
UPDATE v_latin1 SET a=x'f343' where a=x'f242';
--#
-- source: t/insert_update.test:399
INSERT INTO v_gb2312 values(x'e5ac', x'e5ac', x'e5ac');
--#
-- source: t/insert_update.test:400
UPDATE v_gb2312 SET a=x'e6af' where a=x'e5ac';
--#
-- source: t/insert_update.test:402
INSERT INTO v_utf8 values(x'e4b8ad', x'e4b8ad', x'e4b8ad');
--#
-- source: t/insert_update.test:404
INSERT INTO v_utf8 values(x'f4b8ad', x'f4b8ad', x'f4b8ad');
--#
-- source: t/insert_update.test:406
UPDATE v_utf8 SET a=x'e69687' where a=x'e4b8ad';
--#
-- source: t/insert_update.test:410
UPDATE v_utf8 SET a=x'f69687' where a=x'e69687';
--#
-- source: t/insert_update.test:429
DROP VIEW v_latin1;
--#
-- source: t/insert_update.test:430
DROP VIEW v_gb2312;
--#
-- source: t/insert_update.test:431
DROP VIEW v_utf8;
--#
-- source: t/insert_update.test:433
DROP TABLE t_latin1;
--#
-- source: t/insert_update.test:434
DROP TABLE t_gb2312;
--#
-- source: t/insert_update.test:435
DROP TABLE t_utf8;
--#
-- source: t/insert_update.test:441
CREATE TABLE t0 (k INTEGER PRIMARY KEY);
--#
-- source: t/insert_update.test:446
INSERT INTO t0 SELECT a FROM t1 UNION SELECT a FROM t2;
--#
-- source: t/insert_update.test:449
INSERT INTO t0
SELECT a FROM t1
ON DUPLICATE KEY UPDATE k= a + t1.a + 10;
--#
-- source: t/insert_update.test:453
SELECT * FROM t0;
--#
-- source: t/insert_update.test:455
DELETE FROM t0;
--#
-- source: t/insert_update.test:486
INSERT INTO t0
SELECT DISTINCT a FROM t1
ON DUPLICATE KEY UPDATE k= a + 10;
--#
-- source: t/insert_update.test:497
INSERT INTO t0
SELECT a FROM (SELECT DISTINCT a FROM t1) AS dt
ON DUPLICATE KEY UPDATE k= a + 10;
--#
-- source: t/insert_update.test:509
INSERT INTO t0
SELECT a FROM t1 GROUP BY a
ON DUPLICATE KEY UPDATE k= a + 10;
--#
-- source: t/insert_update.test:516
INSERT INTO t0
SELECT SUM(a) FROM t1
ON DUPLICATE KEY UPDATE k= a + 10;
--#
-- source: t/insert_update.test:522
INSERT INTO t0
SELECT a FROM (SELECT a FROM t1 GROUP BY a) AS dt
ON DUPLICATE KEY UPDATE k= a + 10;
--#
-- source: t/insert_update.test:534
INSERT INTO t0
SELECT a FROM t1 UNION SELECT a FROM t2
ON DUPLICATE KEY UPDATE k= a + 10;
--#
-- source: t/insert_update.test:540
INSERT INTO t0
SELECT a
FROM (SELECT a, COUNT(*) AS c FROM t1 GROUP BY a
      UNION
      SELECT a, COUNT(*) AS c FROM t2 GROUP BY a) AS dt
ON DUPLICATE KEY UPDATE k= dt.a + dt.c + 10;
--#
-- source: t/insert_update.test:556
CREATE TABLE t1 (
  a INTEGER NOT NULL
);
--#
-- source: t/insert_update.test:561
CREATE TABLE t2 (
  d INTEGER
);
--#
-- source: t/insert_update.test:566
INSERT INTO t1(a) VALUES (1)
ON DUPLICATE KEY UPDATE a= (SELECT d FROM t2 GROUP BY 1);
--#
-- source: t/insert_update.test:572
INSERT INTO t1(a) SELECT 1
ON DUPLICATE KEY UPDATE a= (SELECT d FROM t2 GROUP BY 1);
--#
-- source: t/insert_update.test:578
INSERT INTO t1(a) SELECT 1 UNION SELECT 2
ON DUPLICATE KEY UPDATE a= (SELECT d FROM t2 GROUP BY 1);
--#
-- source: t/insert_update.test:591
INSERT INTO t1(a) VALUES (1)
ON DUPLICATE KEY UPDATE a= (SELECT b FROM (SELECT b FROM t2) AS w);
--#
-- source: t/insert_update.test:598
CREATE TABLE t1(a INTEGER, b INTEGER, PRIMARY KEY(a,b));
--#
-- source: t/insert_update.test:599
CREATE TABLE t2(c2 INTEGER NOT NULL PRIMARY KEY);
--#
-- source: t/insert_update.test:600
CREATE TABLE t3(c3 INTEGER NOT NULL PRIMARY KEY);
--#
-- source: t/insert_update.test:606
INSERT INTO t1 VALUES (1,1)
ON DUPLICATE KEY UPDATE a= (SELECT c2
                            FROM t2 JOIN t3 ON c3 = c2
                            WHERE c2 = 1);
--#
-- source: t/insert_update.test:613
INSERT INTO t1
SELECT 1, 1 FROM t2
ON DUPLICATE KEY UPDATE a= t2.c2 + 100, b= t2.c2 + 100;
--#
-- source: t/insert_update.test:625
CREATE TABLE t1 (pk VARCHAR(10) PRIMARY KEY, col VARCHAR(10));
--#
-- source: t/insert_update.test:626
INSERT INTO t1 VALUES (1 , "Carmen" ),(2 , "Martin" );
--#
-- source: t/insert_update.test:627
INSERT INTO t1 SELECT * FROM t1 AS source
  ON DUPLICATE KEY UPDATE t1.col = source.col;
--#
-- source: t/insert_update.test:629
SELECT * FROM t1 ;
--#
-- source: t/insert_update.test:634
CREATE TABLE t0(a INT PRIMARY KEY, b INT);
--#
-- source: t/insert_update.test:635
CREATE TABLE t1(x INT PRIMARY KEY, y INT);
--#
-- source: t/insert_update.test:651
INSERT INTO t0 VALUES (1, 5), (2, 7) AS n
ON DUPLICATE KEY UPDATE b= t0.b + n.b;
--#
-- source: t/insert_update.test:659
INSERT INTO t0 VALUES (1, 5), (2, 7) AS t0
ON DUPLICATE KEY UPDATE b= t0.a;
--#
-- source: t/insert_update.test:676
INSERT INTO t1 VALUES (1, 50), (2, 100);
--#
-- source: t/insert_update.test:678
INSERT INTO t0 VALUES (1, 10), (2, 20) AS n
ON DUPLICATE KEY UPDATE b= (SELECT y FROM t1 WHERE x = n.a);
--#
-- source: t/insert_update.test:692
CREATE TABLE n(a INT, b INT);
--#
-- source: t/insert_update.test:701
INSERT INTO n VALUES (1, 50);
--#
-- source: t/insert_update.test:710
CREATE TABLE t2(a INT, b INT PRIMARY KEY, c INT);
--#
-- source: t/insert_update.test:711
INSERT INTO t2 VALUES (1, 10, 100);
--#
-- source: t/insert_update.test:722
INSERT INTO t0 VALUES (1, 10);
--#
-- source: t/insert_update.test:724
INSERT INTO t0 SET a=1, b=20 AS n
ON DUPLICATE KEY UPDATE b= n.b;
--#
-- source: t/insert_update.test:732
CREATE TABLE t1(a BIGINT UNSIGNED PRIMARY KEY, b BIGINT UNSIGNED);
--#
-- source: t/insert_update.test:734
INSERT INTO t1 VALUES (45, 1) AS n
ON DUPLICATE KEY UPDATE b= IF(n.b > t1.b, n.b, t1.b);
--#
-- source: t/insert_update.test:739
INSERT INTO t1 VALUES (45, 2) AS n
ON DUPLICATE KEY UPDATE b= IF(n.b > t1.b, n.b, t1.b);
--#
-- source: t/insert_update.test:753
CREATE TABLE t1(a INT PRIMARY KEY DEFAULT 3, b INT);
--#
-- source: t/insert_update.test:754
CREATE VIEW v AS SELECT b FROM t1;
--#
-- source: t/insert_update.test:756
INSERT INTO t1 VALUES(3, 2);
--#
-- source: t/insert_update.test:758
INSERT INTO v VALUES(3) AS n
ON DUPLICATE KEY UPDATE b= n.b;
--#
-- source: t/insert_update.test:770
INSERT INTO t1 VALUES(1, 10) as n;
--#
-- source: t/insert_update.test:777
INSERT INTO t1 VALUES(n.a, 10) as n
ON DUPLICATE KEY UPDATE b= n.b;
--#
-- source: t/insert_update.test:783
DROP TABLE n;
--#
-- source: t/insert_update.test:784
CREATE TABLE n(x INT, y INT);
--#
-- source: t/insert_update.test:791
INSERT INTO t0 VALUES(1, 10);
--#
-- source: t/insert_update.test:792
INSERT INTO n VALUES(1, 11);
--#
-- source: t/insert_update.test:805
INSERT INTO t0 VALUES(2, 20);
--#
-- source: t/insert_update.test:807
INSERT INTO t0 VALUES(2, 29) as n
ON DUPLICATE KEY UPDATE b= t0.b+1;
--#
-- source: t/insert_update.test:823
CREATE TABLE insert_2_keys (a INT UNIQUE KEY, b INT UNIQUE KEY);
--#
-- source: t/insert_update.test:824
INSERT INTO insert_2_keys values (1, 1);
--#
-- source: t/insert_update.test:826
INSERT INTO insert_2_keys VALUES (1, 2)
ON DUPLICATE KEY UPDATE a= VALUES(a) + 10, b= VALUES(b) + 10;
--#
-- source: t/insert_update.test:829
SELECT * FROM insert_2_keys;
--#
-- source: t/insert_update.test:831
DROP TABLE insert_2_keys;
--#
-- source: t/insert_update.test:837
INSERT INTO insert_2_keys VALUES (1, 2) AS n
ON DUPLICATE KEY UPDATE a= n.a + 10, b= n.b + 10;
--#
-- source: t/insert_update.test:846
CREATE TABLE t(id INT PRIMARY KEY, j JSON);
--#
-- source: t/insert_update.test:847
INSERT INTO t VALUES (1, '[1]')
ON DUPLICATE KEY UPDATE j = JSON_OBJECT("a", VALUES(j));
--#
-- source: t/insert_update.test:850
INSERT INTO t VALUES (1, '[1,2]')
ON DUPLICATE KEY UPDATE j = JSON_OBJECT("ab", VALUES(j));
--#
-- source: t/insert_update.test:853
INSERT INTO t VALUES (1, '[1,2,3]')
ON DUPLICATE KEY UPDATE j = JSON_OBJECT("abc", VALUES(j));
--#
-- source: t/insert_update.test:860
INSERT INTO t VALUES (1, '[1]') AS n
ON DUPLICATE KEY UPDATE j = JSON_OBJECT("a", n.j);
--#
-- source: t/insert_update.test:863
INSERT INTO t VALUES (1, '[1,2]') AS n
ON DUPLICATE KEY UPDATE j = JSON_OBJECT("ab", n.j);
--#
-- source: t/insert_update.test:866
INSERT INTO t VALUES (1, '[1,2,3]') AS n
ON DUPLICATE KEY UPDATE j = JSON_OBJECT("abc", n.j);
--#
-- source: t/insert_update.test:878
INSERT INTO t2(a, b) VALUES (1, 0);
--#
-- source: t/insert_update.test:879
INSERT INTO t2(a, b) VALUES (1, 0)
ON DUPLICATE KEY UPDATE b= (SELECT VALUES(a) + 2 FROM t1);
--#
-- source: t/insert_update.test:894
INSERT INTO t2(a, b) VALUES (1, 0) AS n
ON DUPLICATE KEY UPDATE b= (SELECT n.a + 2 FROM t1);
--#
-- source: t/insert_update.test:906
INSERT INTO t1 VALUES (1, 2);
--#
-- source: t/insert_update.test:907
INSERT INTO t1 VALUES (1, 3)
ON DUPLICATE KEY UPDATE b= GREATEST(b, VALUES(b));
--#
-- source: t/insert_update.test:918
INSERT INTO t1 VALUES (1, 3) AS n
ON DUPLICATE KEY UPDATE b= GREATEST(t1.b, n.b);
--#
-- source: t/insert_update.test:927
CREATE TABLE t1 (a INT, b BLOB, UNIQUE KEY(a));
--#
-- source: t/insert_update.test:929
INSERT INTO t1 SET b='11', a=0
ON DUPLICATE KEY UPDATE b= VALUES(a), a= values(b);
--#
-- source: t/insert_update.test:942
INSERT INTO t1 SET b='11', a=0 AS n
ON DUPLICATE KEY UPDATE b= n.a, a= n.b;
--#
-- source: t/insert_update.test:954
CREATE TABLE t1(id INT NOT NULL, text1 TEXT, text2 TEXT, PRIMARY KEY (id));
--#
-- source: t/insert_update.test:955
INSERT INTO t1 VALUES (0, "x",  "x"), (1, "y",  "y");
--#
-- source: t/insert_update.test:957
INSERT INTO t1 (id, text1, text2) VALUES (0, "x", "y")
ON DUPLICATE KEY UPDATE text1 = VALUES(text1), text2 = VALUES(text2);
