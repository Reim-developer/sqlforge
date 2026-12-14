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
-- source: t/fk_datatypes.test:1171
DROP TABLE ct_nvarchar_uc;
--#
-- source: t/fk_datatypes.test:1172
DROP TABLE ct_nvarchar_dc;
--#
-- source: t/fk_datatypes.test:1173
DROP TABLE ct_nvarchar_un;
--#
-- source: t/fk_datatypes.test:1174
DROP TABLE ct_nvarchar_dn;
--#
-- source: t/fk_datatypes.test:1175
DROP TABLE pt_nvarchar;
--#
-- source: t/fk_datatypes.test:1179
CREATE TABLE pt_set (
  id INT PRIMARY KEY,
  p SET('a','b','c','d','e','f','g','h','i','j','k','l','m') NOT NULL UNIQUE
);
--#
-- source: t/fk_datatypes.test:1184
CREATE TABLE ct_set (
  id INT PRIMARY KEY,
  c SET('a','b','c','d','e','f','g','h','i','j','k','l','m') NOT NULL,
  FOREIGN KEY (c) REFERENCES pt_set(p)
);
--#
-- source: t/fk_datatypes.test:1190
CREATE TABLE ct_set_uc (
  id INT PRIMARY KEY,
  c SET('a','b','c','d','e','f','g','h','i','j','k','l','m'),
  FOREIGN KEY (c) REFERENCES pt_set(p) ON UPDATE CASCADE
);
--#
-- source: t/fk_datatypes.test:1196
CREATE TABLE ct_set_un (
  id INT PRIMARY KEY,
  c SET('a','b','c','d','e','f','g','h','i','j','k','l','m'),
  FOREIGN KEY (c) REFERENCES pt_set(p) ON UPDATE SET NULL
);
--#
-- source: t/fk_datatypes.test:1202
CREATE TABLE ct_set_dc (
  id INT PRIMARY KEY,
  c SET('a','b','c','d','e','f','g','h','i','j','k','l','m'),
  FOREIGN KEY (c) REFERENCES pt_set(p) ON DELETE CASCADE
);
--#
-- source: t/fk_datatypes.test:1208
CREATE TABLE ct_set_dn (
  id INT PRIMARY KEY,
  c SET('a','b','c','d','e','f','g','h','i','j','k','l','m'),
  FOREIGN KEY (c) REFERENCES pt_set(p) ON DELETE SET NULL
);
--#
-- source: t/fk_datatypes.test:1214
INSERT INTO pt_set (id, p) VALUES
  (1,'a'), (2,'b'), (3,'c'), (4,'d'), (5,'e'),
  (6,'f'), (7,'g'), (8,'h'), (9,'i'), (10,'j'),
  (11,'b,c'), (12,'d,e'), (13,'h,i,g'), (14,'c,a,b');
--#
-- source: t/fk_datatypes.test:1219
INSERT INTO ct_set (id, c) VALUES (1,'i'), (2,'j');
--#
-- source: t/fk_datatypes.test:1220
INSERT INTO ct_set_uc (id, c) VALUES (1,'a'), (2,'b'), (3,'e,d');
--#
-- source: t/fk_datatypes.test:1221
INSERT INTO ct_set_dc (id, c) VALUES (1,'c'), (2,'d'), (3,'g,i,h');
--#
-- source: t/fk_datatypes.test:1222
INSERT INTO ct_set_un (id, c) VALUES (1,'e'), (2,'f'), (3,'c,b');
--#
-- source: t/fk_datatypes.test:1223
INSERT INTO ct_set_dn (id, c) VALUES (1,'g'), (2,'h'), (3,'b,c,a');
--#
-- source: t/fk_datatypes.test:1225
UPDATE pt_set SET p = 'k' WHERE id = 1;
--#
-- source: t/fk_datatypes.test:1226
SELECT * FROM ct_set_uc ORDER BY id;
--#
-- source: t/fk_datatypes.test:1228
UPDATE pt_set SET p = 'g,f' WHERE id = 12;
--#
-- source: t/fk_datatypes.test:1231
DELETE FROM pt_set WHERE id = 3;
--#
-- source: t/fk_datatypes.test:1232
SELECT * FROM ct_set_dc ORDER BY id;
--#
-- source: t/fk_datatypes.test:1234
DELETE FROM pt_set WHERE id = 13;
--#
-- source: t/fk_datatypes.test:1237
UPDATE pt_set SET p = 'l' WHERE id = 5;
--#
-- source: t/fk_datatypes.test:1238
SELECT * FROM ct_set_un ORDER BY id;
--#
-- source: t/fk_datatypes.test:1240
UPDATE pt_set SET p = 'l,b' WHERE id = 11;
--#
-- source: t/fk_datatypes.test:1243
DELETE FROM pt_set WHERE id = 7;
--#
-- source: t/fk_datatypes.test:1244
SELECT * FROM ct_set_dn ORDER BY id;
--#
-- source: t/fk_datatypes.test:1246
DELETE FROM pt_set WHERE id = 14;
--#
-- source: t/fk_datatypes.test:1250
UPDATE pt_set SET p = 'm' WHERE id = 9;
--#
-- source: t/fk_datatypes.test:1253
DELETE FROM pt_set WHERE id = 10;
--#
-- source: t/fk_datatypes.test:1255
DROP TABLE ct_set;
--#
-- source: t/fk_datatypes.test:1256
DROP TABLE ct_set_uc;
--#
-- source: t/fk_datatypes.test:1257
DROP TABLE ct_set_dc;
--#
-- source: t/fk_datatypes.test:1258
DROP TABLE ct_set_un;
--#
-- source: t/fk_datatypes.test:1259
DROP TABLE ct_set_dn;
--#
-- source: t/fk_datatypes.test:1260
DROP TABLE pt_set;
--#
-- source: t/fk_datatypes.test:1264
CREATE TABLE pt_smallint (
  id INT PRIMARY KEY,
  p SMALLINT NOT NULL UNIQUE
);
--#
-- source: t/fk_datatypes.test:1269
CREATE TABLE ct_smallint (
  id INT PRIMARY KEY,
  c SMALLINT NOT NULL,
  FOREIGN KEY (c) REFERENCES pt_smallint(p)
);
--#
-- source: t/fk_datatypes.test:1275
CREATE TABLE ct_smallint_uc (
  id INT PRIMARY KEY,
  c SMALLINT,
  FOREIGN KEY (c) REFERENCES pt_smallint(p) ON UPDATE CASCADE
);
--#
-- source: t/fk_datatypes.test:1281
CREATE TABLE ct_smallint_un (
  id INT PRIMARY KEY,
  c SMALLINT,
  FOREIGN KEY (c) REFERENCES pt_smallint(p) ON UPDATE SET NULL
);
--#
-- source: t/fk_datatypes.test:1287
CREATE TABLE ct_smallint_dc (
  id INT PRIMARY KEY,
  c SMALLINT,
  FOREIGN KEY (c) REFERENCES pt_smallint(p) ON DELETE CASCADE
);
--#
-- source: t/fk_datatypes.test:1293
CREATE TABLE ct_smallint_dn (
  id INT PRIMARY KEY,
  c SMALLINT,
  FOREIGN KEY (c) REFERENCES pt_smallint(p) ON DELETE SET NULL
);
--#
-- source: t/fk_datatypes.test:1299
INSERT INTO pt_smallint (id, p) VALUES
  (1, 1), (2, 2), (3, 3), (4, 4), (5, 5),
  (6, 6), (7, 7), (8, 8), (9, 9), (10, 10);
--#
-- source: t/fk_datatypes.test:1303
INSERT INTO ct_smallint (id, c) VALUES
  (1, 1), (2, 2), (3, 3), (4, 4), (5, 5),
  (6, 6), (7, 7), (8, 8), (9, 9), (10, 10);
--#
-- source: t/fk_datatypes.test:1307
DELETE FROM ct_smallint WHERE id < 9;
--#
-- source: t/fk_datatypes.test:1309
INSERT INTO ct_smallint_uc (id, c) VALUES (1, 1), (2, 2);
--#
-- source: t/fk_datatypes.test:1310
INSERT INTO ct_smallint_dc (id, c) VALUES (3, 3), (4, 4);
--#
-- source: t/fk_datatypes.test:1311
INSERT INTO ct_smallint_un (id, c) VALUES (5, 5), (6, 6);
--#
-- source: t/fk_datatypes.test:1312
INSERT INTO ct_smallint_dn (id, c) VALUES (7, 7), (8, 8);
--#
-- source: t/fk_datatypes.test:1314
UPDATE pt_smallint SET p = 42 WHERE id = 1;
--#
-- source: t/fk_datatypes.test:1315
SELECT * FROM ct_smallint_uc ORDER BY id;
--#
-- source: t/fk_datatypes.test:1317
DELETE FROM pt_smallint WHERE id = 3;
--#
-- source: t/fk_datatypes.test:1318
SELECT * FROM ct_smallint_dc ORDER BY id;
--#
-- source: t/fk_datatypes.test:1320
UPDATE pt_smallint SET p = 55 WHERE id = 5;
--#
-- source: t/fk_datatypes.test:1321
SELECT * FROM ct_smallint_un ORDER BY id;
--#
-- source: t/fk_datatypes.test:1323
DELETE FROM pt_smallint WHERE id = 7;
--#
-- source: t/fk_datatypes.test:1324
SELECT * FROM ct_smallint_dn ORDER BY id;
--#
-- source: t/fk_datatypes.test:1327
UPDATE pt_smallint SET p = 56 WHERE id = 9;
--#
-- source: t/fk_datatypes.test:1330
DELETE FROM pt_smallint WHERE id = 10;
--#
-- source: t/fk_datatypes.test:1332
DROP TABLE ct_smallint;
--#
-- source: t/fk_datatypes.test:1333
DROP TABLE ct_smallint_uc;
--#
-- source: t/fk_datatypes.test:1334
DROP TABLE ct_smallint_dc;
--#
-- source: t/fk_datatypes.test:1335
DROP TABLE ct_smallint_un;
--#
-- source: t/fk_datatypes.test:1336
DROP TABLE ct_smallint_dn;
--#
-- source: t/fk_datatypes.test:1337
DROP TABLE pt_smallint;
--#
-- source: t/fk_datatypes.test:1341
CREATE TABLE pt_time (
  id INT PRIMARY KEY,
  p TIME(6) NOT NULL UNIQUE
);
--#
-- source: t/fk_datatypes.test:1346
CREATE TABLE ct_time (
  id INT PRIMARY KEY,
  c TIME(6) NOT NULL,
  FOREIGN KEY (c) REFERENCES pt_time(p)
);
--#
-- source: t/fk_datatypes.test:1352
CREATE TABLE ct_time_uc (
  id INT PRIMARY KEY,
  c TIME(6),
  FOREIGN KEY (c) REFERENCES pt_time(p) ON UPDATE CASCADE
);
--#
-- source: t/fk_datatypes.test:1358
CREATE TABLE ct_time_un (
  id INT PRIMARY KEY,
  c TIME(6),
  FOREIGN KEY (c) REFERENCES pt_time(p) ON UPDATE SET NULL
);
--#
-- source: t/fk_datatypes.test:1364
CREATE TABLE ct_time_dc (
  id INT PRIMARY KEY,
  c TIME(6),
  FOREIGN KEY (c) REFERENCES pt_time(p) ON DELETE CASCADE
);
--#
-- source: t/fk_datatypes.test:1370
CREATE TABLE ct_time_dn (
  id INT PRIMARY KEY,
  c TIME(6),
  FOREIGN KEY (c) REFERENCES pt_time(p) ON DELETE SET NULL
);
--#
-- source: t/fk_datatypes.test:1376
INSERT INTO pt_time (id, p) VALUES
  (1, '13:14:15.123401'),
  (2, '13:14:15.123402'),
  (3, '13:14:15.123403'),
  (4, '13:14:15.123404'),
  (5, '13:14:15.123405'),
  (6, '13:14:15.123406'),
  (7, '13:14:15.123407'),
  (8, '13:14:15.123408'),
  (9, '13:14:15.123409'),
  (10, '13:14:15.123410');
--#
-- source: t/fk_datatypes.test:1388
INSERT INTO ct_time (id, c) VALUES
  (1, '13:14:15.123409'),
  (2, '13:14:15.123410');
--#
-- source: t/fk_datatypes.test:1392
INSERT INTO ct_time_uc (id, c) VALUES (1, '13:14:15.123401'), (2, '13:14:15.123402');
--#
-- source: t/fk_datatypes.test:1393
INSERT INTO ct_time_dc (id, c) VALUES (3, '13:14:15.123403'), (4, '13:14:15.123404');
--#
-- source: t/fk_datatypes.test:1394
INSERT INTO ct_time_un (id, c) VALUES (5, '13:14:15.123405'), (6, '13:14:15.123406');
--#
-- source: t/fk_datatypes.test:1395
INSERT INTO ct_time_dn (id, c) VALUES (7, '13:14:15.123407'), (8, '13:14:15.123408');
--#
-- source: t/fk_datatypes.test:1397
UPDATE pt_time SET p = '16:17:18' WHERE id = 1;
--#
-- source: t/fk_datatypes.test:1398
SELECT * FROM ct_time_uc ORDER BY id;
--#
-- source: t/fk_datatypes.test:1400
DELETE FROM pt_time WHERE id = 3;
--#
-- source: t/fk_datatypes.test:1401
SELECT * FROM ct_time_dc ORDER BY id;
--#
-- source: t/fk_datatypes.test:1403
UPDATE pt_time SET p = '18:19:20' WHERE id = 5;
--#
-- source: t/fk_datatypes.test:1404
SELECT * FROM ct_time_un ORDER BY id;
--#
-- source: t/fk_datatypes.test:1406
DELETE FROM pt_time WHERE id = 7;
--#
-- source: t/fk_datatypes.test:1407
SELECT * FROM ct_time_dn ORDER BY id;
--#
-- source: t/fk_datatypes.test:1410
UPDATE pt_time SET p = '19:20:21' WHERE id = 9;
--#
-- source: t/fk_datatypes.test:1413
DELETE FROM pt_time WHERE id = 10;
--#
-- source: t/fk_datatypes.test:1415
DROP TABLE ct_time;
--#
-- source: t/fk_datatypes.test:1416
DROP TABLE ct_time_uc;
--#
-- source: t/fk_datatypes.test:1417
DROP TABLE ct_time_dc;
--#
-- source: t/fk_datatypes.test:1418
DROP TABLE ct_time_un;
--#
-- source: t/fk_datatypes.test:1419
DROP TABLE ct_time_dn;
--#
-- source: t/fk_datatypes.test:1420
DROP TABLE pt_time;
--#
-- source: t/fk_datatypes.test:1424
CREATE TABLE pt_timestamp (
  id INT PRIMARY KEY,
  p TIMESTAMP NOT NULL UNIQUE
);
--#
-- source: t/fk_datatypes.test:1429
CREATE TABLE ct_timestamp (
  id INT PRIMARY KEY,
  c TIMESTAMP NOT NULL,
  FOREIGN KEY (c) REFERENCES pt_timestamp(p)
);
--#
-- source: t/fk_datatypes.test:1435
CREATE TABLE ct_timestamp_uc (
  id INT PRIMARY KEY,
  c TIMESTAMP,
  FOREIGN KEY (c) REFERENCES pt_timestamp(p) ON UPDATE CASCADE
);
--#
-- source: t/fk_datatypes.test:1441
CREATE TABLE ct_timestamp_un (
  id INT PRIMARY KEY,
  c TIMESTAMP,
  FOREIGN KEY (c) REFERENCES pt_timestamp(p) ON UPDATE SET NULL
);
--#
-- source: t/fk_datatypes.test:1447
CREATE TABLE ct_timestamp_dc (
  id INT PRIMARY KEY,
  c TIMESTAMP,
  FOREIGN KEY (c) REFERENCES pt_timestamp(p) ON DELETE CASCADE
);
--#
-- source: t/fk_datatypes.test:1453
CREATE TABLE ct_timestamp_dn (
  id INT PRIMARY KEY,
  c TIMESTAMP,
  FOREIGN KEY (c) REFERENCES pt_timestamp(p) ON DELETE SET NULL
);
--#
-- source: t/fk_datatypes.test:1459
INSERT INTO pt_timestamp (id, p) VALUES
  (1, '2025-04-01 13:14:15'), (2, '2025-04-02 13:14:15'), (3, '2025-04-03 13:14:15'), (4, '2025-04-04 13:14:15'), (5, '2025-04-05 13:14:15'),
  (6, '2025-04-06 13:14:15'), (7, '2025-04-07 13:14:15'), (8, '2025-04-08 13:14:15'), (9, '2025-04-09 13:14:15'), (10, '2025-04-10 13:14:15');
--#
-- source: t/fk_datatypes.test:1463
INSERT INTO ct_timestamp (id, c) VALUES
  (1, '2025-04-09 13:14:15'),
  (2, '2025-04-10 13:14:15');
--#
-- source: t/fk_datatypes.test:1467
INSERT INTO ct_timestamp_uc (id, c) VALUES (1, '2025-04-01 13:14:15'), (2, '2025-04-02 13:14:15');
--#
-- source: t/fk_datatypes.test:1468
INSERT INTO ct_timestamp_dc (id, c) VALUES (3, '2025-04-03 13:14:15'), (4, '2025-04-04 13:14:15');
--#
-- source: t/fk_datatypes.test:1469
INSERT INTO ct_timestamp_un (id, c) VALUES (5, '2025-04-05 13:14:15'), (6, '2025-04-06 13:14:15');
--#
-- source: t/fk_datatypes.test:1470
INSERT INTO ct_timestamp_dn (id, c) VALUES (7, '2025-04-07 13:14:15'), (8, '2025-04-08 13:14:15');
--#
-- source: t/fk_datatypes.test:1472
UPDATE pt_timestamp SET p = '1972-01-20 16:17:18' WHERE id = 1;
--#
-- source: t/fk_datatypes.test:1473
SELECT * FROM ct_timestamp_uc ORDER BY id;
--#
-- source: t/fk_datatypes.test:1475
DELETE FROM pt_timestamp WHERE id = 3;
--#
-- source: t/fk_datatypes.test:1476
SELECT * FROM ct_timestamp_dc ORDER BY id;
--#
-- source: t/fk_datatypes.test:1478
UPDATE pt_timestamp SET p = '1972-01-21 18:19:20' WHERE id = 5;
--#
-- source: t/fk_datatypes.test:1479
SELECT * FROM ct_timestamp_un ORDER BY id;
--#
-- source: t/fk_datatypes.test:1481
DELETE FROM pt_timestamp WHERE id = 7;
--#
-- source: t/fk_datatypes.test:1482
SELECT * FROM ct_timestamp_dn ORDER BY id;
--#
-- source: t/fk_datatypes.test:1485
UPDATE pt_timestamp SET p = '1972-01-22 19:20:21' WHERE id = 9;
--#
-- source: t/fk_datatypes.test:1488
DELETE FROM pt_timestamp WHERE id = 10;
--#
-- source: t/fk_datatypes.test:1490
DROP TABLE ct_timestamp;
--#
-- source: t/fk_datatypes.test:1491
DROP TABLE ct_timestamp_uc;
--#
-- source: t/fk_datatypes.test:1492
DROP TABLE ct_timestamp_dc;
--#
-- source: t/fk_datatypes.test:1493
DROP TABLE ct_timestamp_un;
--#
-- source: t/fk_datatypes.test:1494
DROP TABLE ct_timestamp_dn;
--#
-- source: t/fk_datatypes.test:1495
DROP TABLE pt_timestamp;
--#
-- source: t/fk_datatypes.test:1499
CREATE TABLE pt_tinyint (
  id INT PRIMARY KEY,
  p TINYINT NOT NULL UNIQUE
);
--#
-- source: t/fk_datatypes.test:1504
CREATE TABLE ct_tinyint (
  id INT PRIMARY KEY,
  c TINYINT NOT NULL,
  FOREIGN KEY (c) REFERENCES pt_tinyint(p)
);
--#
-- source: t/fk_datatypes.test:1510
CREATE TABLE ct_tinyint_uc (
  id INT PRIMARY KEY,
  c TINYINT,
  FOREIGN KEY (c) REFERENCES pt_tinyint(p) ON UPDATE CASCADE
);
--#
-- source: t/fk_datatypes.test:1516
CREATE TABLE ct_tinyint_un (
  id INT PRIMARY KEY,
  c TINYINT,
  FOREIGN KEY (c) REFERENCES pt_tinyint(p) ON UPDATE SET NULL
);
--#
-- source: t/fk_datatypes.test:1522
CREATE TABLE ct_tinyint_dc (
  id INT PRIMARY KEY,
  c TINYINT,
  FOREIGN KEY (c) REFERENCES pt_tinyint(p) ON DELETE CASCADE
);
--#
-- source: t/fk_datatypes.test:1528
CREATE TABLE ct_tinyint_dn (
  id INT PRIMARY KEY,
  c TINYINT,
  FOREIGN KEY (c) REFERENCES pt_tinyint(p) ON DELETE SET NULL
);
--#
-- source: t/fk_datatypes.test:1534
INSERT INTO pt_tinyint (id, p) VALUES
  (1, 1), (2, 2), (3, 3), (4, 4), (5, 5),
  (6, 6), (7, 7), (8, 8), (9, 9), (10, 10);
--#
-- source: t/fk_datatypes.test:1538
INSERT INTO ct_tinyint (id, c) VALUES
  (1, 1), (2, 2), (3, 3), (4, 4), (5, 5),
  (6, 6), (7, 7), (8, 8), (9, 9), (10, 10);
--#
-- source: t/fk_datatypes.test:1542
DELETE FROM ct_tinyint WHERE id < 9;
--#
-- source: t/fk_datatypes.test:1544
INSERT INTO ct_tinyint_uc (id, c) VALUES (1, 1), (2, 2);
--#
-- source: t/fk_datatypes.test:1545
INSERT INTO ct_tinyint_dc (id, c) VALUES (3, 3), (4, 4);
--#
-- source: t/fk_datatypes.test:1546
INSERT INTO ct_tinyint_un (id, c) VALUES (5, 5), (6, 6);
--#
-- source: t/fk_datatypes.test:1547
INSERT INTO ct_tinyint_dn (id, c) VALUES (7, 7), (8, 8);
--#
-- source: t/fk_datatypes.test:1549
UPDATE pt_tinyint SET p = 42 WHERE id = 1;
--#
-- source: t/fk_datatypes.test:1550
SELECT * FROM ct_tinyint_uc ORDER BY id;
--#
-- source: t/fk_datatypes.test:1552
DELETE FROM pt_tinyint WHERE id = 3;
--#
-- source: t/fk_datatypes.test:1553
SELECT * FROM ct_tinyint_dc ORDER BY id;
--#
-- source: t/fk_datatypes.test:1555
UPDATE pt_tinyint SET p = 55 WHERE id = 5;
--#
-- source: t/fk_datatypes.test:1556
SELECT * FROM ct_tinyint_un ORDER BY id;
--#
-- source: t/fk_datatypes.test:1558
DELETE FROM pt_tinyint WHERE id = 7;
--#
-- source: t/fk_datatypes.test:1559
SELECT * FROM ct_tinyint_dn ORDER BY id;
--#
-- source: t/fk_datatypes.test:1562
UPDATE pt_tinyint SET p = 56 WHERE id = 9;
--#
-- source: t/fk_datatypes.test:1565
DELETE FROM pt_tinyint WHERE id = 10;
--#
-- source: t/fk_datatypes.test:1567
DROP TABLE ct_tinyint;
--#
-- source: t/fk_datatypes.test:1568
DROP TABLE ct_tinyint_uc;
--#
-- source: t/fk_datatypes.test:1569
DROP TABLE ct_tinyint_dc;
--#
-- source: t/fk_datatypes.test:1570
DROP TABLE ct_tinyint_un;
--#
-- source: t/fk_datatypes.test:1571
DROP TABLE ct_tinyint_dn;
--#
-- source: t/fk_datatypes.test:1572
DROP TABLE pt_tinyint;
--#
-- source: t/fk_datatypes.test:1576
CREATE TABLE pt_varbinary (
  id INT PRIMARY KEY,
  p VARBINARY(20) NOT NULL UNIQUE
);
--#
-- source: t/fk_datatypes.test:1581
CREATE TABLE ct_varbinary (
  id INT PRIMARY KEY,
  c VARBINARY(20) NOT NULL,
  FOREIGN KEY (c) REFERENCES pt_varbinary(p)
);
--#
-- source: t/fk_datatypes.test:1587
CREATE TABLE ct_varbinary_uc (
  id INT PRIMARY KEY,
  c VARBINARY(20),
  FOREIGN KEY (c) REFERENCES pt_varbinary(p) ON UPDATE CASCADE
);
--#
-- source: t/fk_datatypes.test:1593
CREATE TABLE ct_varbinary_un (
  id INT PRIMARY KEY,
  c VARBINARY(20),
  FOREIGN KEY (c) REFERENCES pt_varbinary(p) ON UPDATE SET NULL
);
--#
-- source: t/fk_datatypes.test:1599
CREATE TABLE ct_varbinary_dc (
  id INT PRIMARY KEY,
  c VARBINARY(20),
  FOREIGN KEY (c) REFERENCES pt_varbinary(p) ON DELETE CASCADE
);
--#
-- source: t/fk_datatypes.test:1605
CREATE TABLE ct_varbinary_dn (
  id INT PRIMARY KEY,
  c VARBINARY(20),
  FOREIGN KEY (c) REFERENCES pt_varbinary(p) ON DELETE SET NULL
);
--#
-- source: t/fk_datatypes.test:1611
INSERT INTO pt_varbinary (id, p) VALUES
  (1, 0x1), (2, 0x21), (3, 0x321), (4, 0x4321), (5, 0x54321),
  (6, 0x654321), (7, 0x7654321), (8, 0x87654321), (9, 0x987654321), (10, 0xA987654321);
--#
-- source: t/fk_datatypes.test:1615
INSERT INTO ct_varbinary (id, c) VALUES (7, 0x987654321), (8, 0xa987654321);
--#
-- source: t/fk_datatypes.test:1616
INSERT INTO ct_varbinary_uc (id, c) VALUES (1, 0x1), (2, 0x21);
--#
-- source: t/fk_datatypes.test:1617
INSERT INTO ct_varbinary_dc (id, c) VALUES (1, 0x321), (2, 0x4321);
--#
-- source: t/fk_datatypes.test:1618
INSERT INTO ct_varbinary_un (id, c) VALUES (3, 0x54321), (4, 0x654321);
--#
-- source: t/fk_datatypes.test:1619
INSERT INTO ct_varbinary_dn (id, c) VALUES (5, 0x7654321), (6, 0x87654321);
--#
-- source: t/fk_datatypes.test:1621
UPDATE pt_varbinary SET p = 0xb WHERE id = 1;
--#
-- source: t/fk_datatypes.test:1622
SELECT id, HEX(c) FROM ct_varbinary_uc ORDER BY id;
--#
-- source: t/fk_datatypes.test:1624
DELETE FROM pt_varbinary WHERE id = 3;
--#
-- source: t/fk_datatypes.test:1625
SELECT id, HEX(c) FROM ct_varbinary_dc ORDER BY id;
--#
-- source: t/fk_datatypes.test:1627
UPDATE pt_varbinary SET p = 0xc WHERE id = 5;
--#
-- source: t/fk_datatypes.test:1628
SELECT id, HEX(c) FROM ct_varbinary_un ORDER BY id;
--#
-- source: t/fk_datatypes.test:1630
DELETE FROM pt_varbinary WHERE id = 7;
--#
-- source: t/fk_datatypes.test:1631
SELECT id, HEX(c) FROM ct_varbinary_dn ORDER BY id;
--#
-- source: t/fk_datatypes.test:1634
UPDATE pt_varbinary SET p = 0xe WHERE id = 9;
--#
-- source: t/fk_datatypes.test:1637
DELETE FROM pt_varbinary WHERE id = 10;
--#
-- source: t/fk_datatypes.test:1639
DROP TABLE ct_varbinary;
--#
-- source: t/fk_datatypes.test:1640
DROP TABLE ct_varbinary_uc;
--#
-- source: t/fk_datatypes.test:1641
DROP TABLE ct_varbinary_dc;
--#
-- source: t/fk_datatypes.test:1642
DROP TABLE ct_varbinary_un;
--#
-- source: t/fk_datatypes.test:1643
DROP TABLE ct_varbinary_dn;
--#
-- source: t/fk_datatypes.test:1644
DROP TABLE pt_varbinary;
--#
-- source: t/fk_datatypes.test:1648
CREATE TABLE pt_varchar (
  id INT PRIMARY KEY,
  p VARCHAR(20) NOT NULL UNIQUE
);
--#
-- source: t/fk_datatypes.test:1653
CREATE TABLE ct_varchar (
  id INT PRIMARY KEY,
  c VARCHAR(20) NOT NULL,
  FOREIGN KEY (c) REFERENCES pt_varchar(p)
);
--#
-- source: t/fk_datatypes.test:1659
CREATE TABLE ct_varchar_uc (
  id INT PRIMARY KEY,
  c VARCHAR(20),
  FOREIGN KEY (c) REFERENCES pt_varchar(p) ON UPDATE CASCADE
);
--#
-- source: t/fk_datatypes.test:1665
CREATE TABLE ct_varchar_un (
  id INT PRIMARY KEY,
  c VARCHAR(20),
  FOREIGN KEY (c) REFERENCES pt_varchar(p) ON UPDATE SET NULL
);
--#
-- source: t/fk_datatypes.test:1671
CREATE TABLE ct_varchar_dc (
  id INT PRIMARY KEY,
  c VARCHAR(20),
  FOREIGN KEY (c) REFERENCES pt_varchar(p) ON DELETE CASCADE
);
--#
-- source: t/fk_datatypes.test:1677
CREATE TABLE ct_varchar_dn (
  id INT PRIMARY KEY,
  c VARCHAR(20),
  FOREIGN KEY (c) REFERENCES pt_varchar(p) ON DELETE SET NULL
);
--#
-- source: t/fk_datatypes.test:1683
INSERT INTO pt_varchar (id, p) VALUES
  (1, X'61'),
  (2, X'61C3A1'),
  (3, X'61C3A162'),
  (4, X'61C3A16263'),
  (5, X'61C3A16263C3A7'),
  (6, X'61C3A16263C3A765'),
  (7, X'61C3A16263C3A765C3AA'),
  (8, X'61C3A16263C3A765C3AAC3AB'),
  (9, X'61C3A16263C3A765C3AAC3ABE282AC'),
  (10, X'61C3A16263C3A765C3AAC3ABE282ACC4B0');
--#
-- source: t/fk_datatypes.test:1695
INSERT INTO ct_varchar (id, c) VALUES
  (7, X'61C3A16263C3A765C3AAC3ABE282AC'),
  (8, X'61C3A16263C3A765C3AAC3ABE282ACC4B0');
--#
-- source: t/fk_datatypes.test:1699
INSERT INTO ct_varchar_uc (id, c) VALUES (1, 'a'), (2, X'61C3A1');
--#
-- source: t/fk_datatypes.test:1700
INSERT INTO ct_varchar_dc (id, c) VALUES (3, X'61C3A162'), (4, X'61C3A16263');
--#
-- source: t/fk_datatypes.test:1701
INSERT INTO ct_varchar_un (id, c) VALUES (5, X'61C3A16263C3A7'), (6, X'61C3A16263C3A765');
--#
-- source: t/fk_datatypes.test:1702
INSERT INTO ct_varchar_dn (id, c) VALUES (7, X'61C3A16263C3A765C3AA'), (8, X'61C3A16263C3A765C3AAC3AB');
--#
-- source: t/fk_datatypes.test:1705
UPDATE pt_varchar SET p = 'updated' WHERE id = 1;
--#
-- source: t/fk_datatypes.test:1706
SELECT * FROM ct_varchar_uc ORDER BY id;
--#
-- source: t/fk_datatypes.test:1708
DELETE FROM pt_varchar WHERE id = 3;
--#
-- source: t/fk_datatypes.test:1709
SELECT * FROM ct_varchar_dc ORDER BY id;
--#
-- source: t/fk_datatypes.test:1711
UPDATE pt_varchar SET p = 'upd to null' WHERE id = 5;
--#
-- source: t/fk_datatypes.test:1712
SELECT * FROM ct_varchar_un ORDER BY id;
--#
-- source: t/fk_datatypes.test:1714
DELETE FROM pt_varchar WHERE id = 7;
--#
-- source: t/fk_datatypes.test:1715
SELECT * FROM ct_varchar_dn ORDER BY id;
--#
-- source: t/fk_datatypes.test:1719
UPDATE pt_varchar SET p = 'can''t' WHERE id = 9;
--#
-- source: t/fk_datatypes.test:1722
DELETE FROM pt_varchar WHERE id = 10;
--#
-- source: t/fk_datatypes.test:1724
SELECT id, p, HEX(p) FROM pt_varchar ORDER BY id;
--#
-- source: t/fk_datatypes.test:1726
DROP TABLE ct_varchar;
--#
-- source: t/fk_datatypes.test:1727
DROP TABLE ct_varchar_uc;
--#
-- source: t/fk_datatypes.test:1728
DROP TABLE ct_varchar_dc;
--#
-- source: t/fk_datatypes.test:1729
DROP TABLE ct_varchar_un;
--#
-- source: t/fk_datatypes.test:1730
DROP TABLE ct_varchar_dn;
--#
-- source: t/fk_datatypes.test:1731
DROP TABLE pt_varchar;
--#
-- source: t/fk_datatypes.test:1735
CREATE TABLE pt_year (
  id INT PRIMARY KEY,
  p YEAR NOT NULL UNIQUE
);
--#
-- source: t/fk_datatypes.test:1740
CREATE TABLE ct_year (
  id INT PRIMARY KEY,
  c YEAR NOT NULL,
  FOREIGN KEY (c) REFERENCES pt_year(p)
);
--#
-- source: t/fk_datatypes.test:1746
CREATE TABLE ct_year_uc (
  id INT PRIMARY KEY,
  c YEAR,
  FOREIGN KEY (c) REFERENCES pt_year(p) ON UPDATE CASCADE
);
--#
-- source: t/fk_datatypes.test:1752
CREATE TABLE ct_year_un (
  id INT PRIMARY KEY,
  c YEAR,
  FOREIGN KEY (c) REFERENCES pt_year(p) ON UPDATE SET NULL
);
--#
-- source: t/fk_datatypes.test:1758
CREATE TABLE ct_year_dc (
  id INT PRIMARY KEY,
  c YEAR,
  FOREIGN KEY (c) REFERENCES pt_year(p) ON DELETE CASCADE
);
--#
-- source: t/fk_datatypes.test:1764
CREATE TABLE ct_year_dn (
  id INT PRIMARY KEY,
  c YEAR,
  FOREIGN KEY (c) REFERENCES pt_year(p) ON DELETE SET NULL
);
--#
-- source: t/fk_datatypes.test:1770
INSERT INTO pt_year (id, p) VALUES
  (1, 1), (2, 2), (3, 3), (4, 4), (5, 5),
  (6, 6), (7, 7), (8, 8), (9, 9), (10, 10);
--#
-- source: t/fk_datatypes.test:1774
INSERT INTO ct_year (id, c) VALUES
  (1, 1), (2, 2), (3, 3), (4, 4), (5, 5),
  (6, 6), (7, 7), (8, 8), (9, 9), (10, 10);
--#
-- source: t/fk_datatypes.test:1778
DELETE FROM ct_year WHERE id < 9;
--#
-- source: t/fk_datatypes.test:1780
INSERT INTO ct_year_uc (id, c) VALUES (1, 1), (2, 2);
--#
-- source: t/fk_datatypes.test:1781
INSERT INTO ct_year_dc (id, c) VALUES (3, 3), (4, 4);
--#
-- source: t/fk_datatypes.test:1782
INSERT INTO ct_year_un (id, c) VALUES (5, 5), (6, 6);
--#
-- source: t/fk_datatypes.test:1783
INSERT INTO ct_year_dn (id, c) VALUES (7, 7), (8, 8);
--#
-- source: t/fk_datatypes.test:1785
UPDATE pt_year SET p = 42 WHERE id = 1;
--#
-- source: t/fk_datatypes.test:1786
SELECT * FROM ct_year_uc ORDER BY id;
--#
-- source: t/fk_datatypes.test:1788
DELETE FROM pt_year WHERE id = 3;
--#
-- source: t/fk_datatypes.test:1789
SELECT * FROM ct_year_dc ORDER BY id;
--#
-- source: t/fk_datatypes.test:1791
UPDATE pt_year SET p = 55 WHERE id = 5;
--#
-- source: t/fk_datatypes.test:1792
SELECT * FROM ct_year_un ORDER BY id;
--#
-- source: t/fk_datatypes.test:1794
DELETE FROM pt_year WHERE id = 7;
--#
-- source: t/fk_datatypes.test:1795
SELECT * FROM ct_year_dn ORDER BY id;
--#
-- source: t/fk_datatypes.test:1798
UPDATE pt_year SET p = 56 WHERE id = 9;
--#
-- source: t/fk_datatypes.test:1801
DELETE FROM pt_year WHERE id = 10;
--#
-- source: t/fk_datatypes.test:1803
DROP TABLE ct_year;
--#
-- source: t/fk_datatypes.test:1804
DROP TABLE ct_year_uc;
--#
-- source: t/fk_datatypes.test:1805
DROP TABLE ct_year_dc;
--#
-- source: t/fk_datatypes.test:1806
DROP TABLE ct_year_un;
--#
-- source: t/fk_datatypes.test:1807
DROP TABLE ct_year_dn;
--#
-- source: t/fk_datatypes.test:1808
DROP TABLE pt_year;
--#
-- source: t/fk_datatypes.test:1812
CREATE TABLE parent (
  f1 CHAR(12),
  f2 INT,
  PRIMARY KEY (f1, f2)
);
--#
-- source: t/fk_datatypes.test:1818
CREATE TABLE child (
  f1 CHAR(12),
  f2 INT,
  UNIQUE KEY (f1, f2),
  FOREIGN KEY (f1, f2) REFERENCES parent(f1, f2) ON UPDATE CASCADE
);
--#
-- source: t/fk_datatypes.test:1825
CREATE TABLE grandchild (
  f1 CHAR(12),
  f2 INT,
  UNIQUE KEY (f1, f2),
  FOREIGN KEY (f1, f2) REFERENCES child(f1, f2) ON UPDATE CASCADE
);
--#
-- source: t/fk_datatypes.test:1832
INSERT INTO parent (f1, f2) VALUES ('One', 1), ('Two', 2);
--#
-- source: t/fk_datatypes.test:1833
INSERT INTO child (f1, f2) VALUES ('One', 1), ('Two', 2);
--#
-- source: t/fk_datatypes.test:1834
INSERT INTO grandchild (f1, f2) VALUES ('One', 1), ('Two', 2);
--#
-- source: t/fk_datatypes.test:1836
UPDATE parent SET f1 = 'Three', f2 = 3 WHERE f1 = 'One';
--#
-- source: t/fk_datatypes.test:1840
SELECT * FROM grandchild;
--#
-- source: t/fk_datatypes.test:1842
DROP TABLE parent, child, grandchild;
--#
-- source: t/fk_datatypes.test:1846
CREATE TABLE parent (
  f1 VARCHAR(12),
  f2 INT,
  PRIMARY KEY (f1, f2)
);
--#
-- source: t/fk_datatypes.test:1852
CREATE TABLE child (
  f1 VARCHAR(12),
  f2 INT,
  UNIQUE KEY (f1, f2),
  FOREIGN KEY (f1, f2) REFERENCES parent(f1, f2) ON UPDATE CASCADE
);
--#
-- source: t/fk_datatypes.test:1859
CREATE TABLE grandchild (
  f1 VARCHAR(12),
  f2 INT,
  UNIQUE KEY (f1, f2),
  FOREIGN KEY (f1, f2) REFERENCES child(f1, f2) ON UPDATE CASCADE
);
--#
-- source: t/fk_var_fixed_col_widths.test:6
CREATE TABLE t1 (vc1 VARCHAR(10) PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: t/fk_var_fixed_col_widths.test:7
CREATE TABLE t2 (c1 CHAR(4), FOREIGN KEY (c1) REFERENCES t1 (vc1) ON UPDATE CASCADE ON DELETE CASCADE);
--#
-- source: t/fk_var_fixed_col_widths.test:8
INSERT INTO t1 VALUES ('this'), ('that'),('the other');
--#
-- source: t/fk_var_fixed_col_widths.test:9
INSERT INTO t2 VALUES ('this'), ('that'),('this'), ('that');
--#
-- source: t/fk_var_fixed_col_widths.test:11
SELECT * FROM t2 order by c1;
--#
-- source: t/fk_var_fixed_col_widths.test:14
UPDATE t1 SET vc1='what' WHERE vc1='that';
--#
-- source: t/fk_var_fixed_col_widths.test:19
DELETE FROM t1 WHERE vc1 = 'this';
--#
-- source: t/fk_var_fixed_col_widths.test:25
INSERT INTO t1 VALUES ('hi'), ('hi  ');
--#
-- source: t/fk_var_fixed_col_widths.test:26
INSERT INTO t2 VALUES ('hi'), ('hi  ');
--#
-- source: t/fk_var_fixed_col_widths.test:27
SELECT CONCAT('"',vc1,'"') FROM t1;
--#
-- source: t/fk_var_fixed_col_widths.test:28
SELECT CONCAT('"',c1,'"') FROM t2 order by c1;
--#
-- source: t/fk_var_fixed_col_widths.test:32
DELETE FROM t1 WHERE vc1='hi  ';
--#
-- source: t/fk_var_fixed_col_widths.test:35
DELETE FROM t1 WHERE vc1='hi';
--#
-- source: t/fk_var_fixed_col_widths.test:38
DROP TABLE t2,t1;
--#
-- source: t/fk_var_fixed_col_widths.test:43
CREATE TABLE t2 (c1 CHAR(10), FOREIGN KEY (c1) REFERENCES t1 (vc1) ON UPDATE CASCADE ON DELETE CASCADE);
--#
-- source: t/fk_var_fixed_col_widths.test:76
CREATE TABLE t1 (a INT PRIMARY KEY,s1 VARCHAR(2) BINARY NOT NULL UNIQUE) engine=innodb;
--#
-- source: t/fk_var_fixed_col_widths.test:77
CREATE TABLE t2 (s1 CHAR(2) BINARY NOT NULL, CONSTRAINT c FOREIGN KEY(s1) REFERENCES t1(s1) ON UPDATE CASCADE) engine=innodb;
--#
-- source: t/fk_var_fixed_col_widths.test:79
INSERT INTO t1 VALUES(1,0x4100),(2,0x41);
--#
-- source: t/fk_var_fixed_col_widths.test:80
INSERT INTO t2 VALUES(0x41);
--#
-- source: t/fk_var_fixed_col_widths.test:81
SELECT HEX(s1) FROM t2 order by s1;
--#
-- source: t/fk_var_fixed_col_widths.test:82
UPDATE t1 SET s1=0x1234 where a=1;
--#
-- source: t/fk_var_fixed_col_widths.test:84
UPDATE t1 SET s1=0x12 where a=2;
--#
-- source: t/fk_var_fixed_col_widths.test:86
DELETE FROM t1 where a=1;
--#
-- source: t/fk_var_fixed_col_widths.test:90
DELETE FROM t1 where a=2;
--#
-- source: t/fk_var_fixed_col_widths.test:91
SELECT a,HEX(s1) FROM t1;
--#
-- source: t/fk_var_fixed_col_widths.test:97
CREATE TABLE t1 (c1 CHAR(10) PRIMARY KEY);
--#
-- source: t/fk_var_fixed_col_widths.test:98
CREATE TABLE t2 (vc1 VARCHAR(20), FOREIGN KEY (vc1) REFERENCES t1 (c1) ON UPDATE CASCADE ON DELETE CASCADE) ENGINE=InnoDB;
--#
-- source: t/fk_var_fixed_col_widths.test:99
INSERT INTO t1 VALUES ('this'), ('that'), ('the other'), ('0123456789');
--#
-- source: t/fk_var_fixed_col_widths.test:101
INSERT INTO t2 VALUES ('this');
--#
-- source: t/fk_var_fixed_col_widths.test:106
INSERT INTO t2 VALUES ('this ');
--#
-- source: t/fk_var_fixed_col_widths.test:110
INSERT INTO t2 VALUES ('that'), ('the other'), ('0123456789');
--#
-- source: t/fk_var_fixed_col_widths.test:111
INSERT INTO t2 VALUES ('0123456789');
--#
-- source: t/fk_var_fixed_col_widths.test:113
INSERT INTO t2 VALUES ('that      ');
--#
-- source: t/fk_var_fixed_col_widths.test:116
UPDATE t1 SET c1 = 'otherwise' where c1 = 'this';
--#
-- source: t/fk_var_fixed_col_widths.test:118
SELECT * FROM t2 order by vc1;
--#
-- source: t/fk_var_fixed_col_widths.test:121
DELETE FROM t1 WHERE c1 = 'that';
--#
-- source: t/fk_var_fixed_col_widths.test:130
CREATE TABLE t1 (a INT PRIMARY KEY,s1 VARCHAR(10) NOT NULL UNIQUE) engine=innodb;
--#
-- source: t/fk_var_fixed_col_widths.test:131
CREATE TABLE t2 (s1 VARCHAR(5) NOT NULL, CONSTRAINT c FOREIGN KEY(s1) REFERENCES t1(s1) ON UPDATE CASCADE) engine=innodb;
--#
-- source: t/fk_var_fixed_col_widths.test:132
INSERT INTO t1 VALUES(1, 'one');
--#
-- source: t/fk_var_fixed_col_widths.test:133
INSERT INTO t2 VALUES('one');
--#
-- source: t/fk_var_fixed_col_widths.test:137
UPDATE t1 SET s1 = 'too long' WHERE a = 1;
--#
-- source: t/fk_var_fixed_col_widths.test:138
SELECT a,s1 FROM t1;
--#
-- source: t/fk_var_fixed_col_widths.test:139
SELECT s1 FROM t2 order by s1;
--#
-- source: t/fk_var_fixed_col_widths.test:141
INSERT INTO t1 VALUES (2, 'two');
--#
-- source: t/fk_var_fixed_col_widths.test:143
UPDATE t1 SET s1 = 'too long' WHERE s1='two';
--#
-- source: t/fk_var_fixed_col_widths.test:146
UPDATE t1 SET s1='fives' WHERE s1='one';
--#
-- source: t/fk_var_fixed_col_widths.test:154
CREATE TABLE t1 (a INT PRIMARY KEY,s1 CHAR(10) NOT NULL UNIQUE) engine=innodb;
--#
-- source: t/fk_var_fixed_col_widths.test:155
CREATE TABLE t2 (s1 CHAR(5)  NOT NULL, CONSTRAINT c FOREIGN KEY(s1) REFERENCES t1(s1) ON UPDATE CASCADE) engine=innodb;
--#
-- source: t/fk_var_fixed_col_widths.test:156
INSERT INTO t1 VALUES (1, 'one');
--#
-- source: t/fk_var_fixed_col_widths.test:157
INSERT INTO t2 VALUES ('one');
--#
-- source: t/fk_var_fixed_col_widths.test:159
UPDATE t1 SET s1='too long' WHERE a=1;
--#
-- source: t/fk_var_fixed_col_widths.test:177
CREATE TABLE p(id INT PRIMARY KEY, p1 CHAR(5) UNIQUE NOT NULL) COLLATE utf8mb4_0900_ai_ci;
--#
-- source: t/fk_var_fixed_col_widths.test:178
CREATE TABLE c(id INT PRIMARY KEY, c1 VARCHAR(5), FOREIGN KEY (c1) REFERENCES p(p1) ON UPDATE CASCADE) COLLATE utf8mb4_0900_ai_ci;
--#
-- source: t/fk_var_fixed_col_widths.test:179
INSERT INTO p (id, p1) VALUES (1,'12345'),(2,'67890');
--#
-- source: t/fk_var_fixed_col_widths.test:180
INSERT INTO p (id, p1) VALUES (3,'1234'),(4,'678'), (5,'789');
--#
-- source: t/fk_var_fixed_col_widths.test:181
INSERT INTO c (id, c1) VALUES (1,'12345'),(2,'67890');
--#
-- source: t/fk_var_fixed_col_widths.test:183
INSERT INTO c (id, c1) VALUES (3,'1234');
--#
-- source: t/fk_var_fixed_col_widths.test:186
INSERT INTO c (id, c1) VALUES (4,'1234 ');
--#
-- source: t/fk_var_fixed_col_widths.test:187
INSERT INTO c (id, c1) VALUES (5,'678  ');
--#
-- source: t/fk_var_fixed_col_widths.test:188
UPDATE c SET c1 = '789  ' WHERE  c1 = '678  ';
--#
-- source: t/fk_var_fixed_col_widths.test:189
SELECT p1, c1 FROM p INNER JOIN c ON p.p1 = c.c1 ORDER BY p.id, c.id;
--#
-- source: t/fk_var_fixed_col_widths.test:190
SELECT id, CONCAT('"', c1, '"') FROM c ORDER BY id;
--#
-- source: t/fk_var_fixed_col_widths.test:194
SELECT p.id AS 'p.id', CONCAT('"', p1, '"'), CONCAT('"', c1, '"'), c.id AS 'c.id' FROM p INNER JOIN c ON p.p1 = c.c1 ORDER BY p.id, c.id;
--#
-- source: t/fk_var_fixed_col_widths.test:197
UPDATE p set p1='910' WHERE id=3;
--#
-- source: t/fk_var_fixed_col_widths.test:198
SELECT id, CONCAT('"', p1, '"') FROM p ORDER BY id;
--#
-- source: t/fk_var_fixed_col_widths.test:200
DROP TABLE c,p;
--#
-- source: t/fk_var_fixed_col_widths.test:205
CREATE TABLE p(id INT PRIMARY KEY, p1 CHAR(5) UNIQUE NOT NULL) COLLATE utf8mb4_general_ci;
--#
-- source: t/fk_var_fixed_col_widths.test:206
CREATE TABLE c(id INT PRIMARY KEY, c1 VARCHAR(5), FOREIGN KEY (c1) REFERENCES p(p1) ON UPDATE CASCADE) COLLATE utf8mb4_general_ci;
--#
-- source: t/fk_var_fixed_col_widths.test:209
INSERT INTO p (id, p1) VALUES (3,'1234'),(4,'678');
--#
-- source: t/fk_var_fixed_col_widths.test:230
CREATE TABLE c_long(id INT PRIMARY KEY, c1 VARCHAR(10), FOREIGN KEY (c1) REFERENCES p(p1) ON UPDATE CASCADE) COLLATE utf8mb4_general_ci;
--#
-- source: t/fk_var_fixed_col_widths.test:232
INSERT INTO c_long (id, c1) VALUES (1, '910');
--#
-- source: t/fk_var_fixed_col_widths.test:233
INSERT INTO c_long (id, c1) VALUES (2, '910 ');
--#
-- source: t/fk_var_fixed_col_widths.test:234
INSERT INTO c_long (id, c1) VALUES (3, '910  ');
--#
-- source: t/fk_var_fixed_col_widths.test:235
INSERT INTO c_long (id, c1) VALUES (4, '910   ');
--#
-- source: t/fk_var_fixed_col_widths.test:238
SELECT p.id AS 'p.id', CONCAT('"', p1, '"'), CONCAT('"', c1, '"'), c_long.id AS 'c_long.id' FROM p INNER JOIN c_long ON p.p1 = c_long.c1 ORDER BY p.id, c_long.id;
--#
-- source: t/fk_var_fixed_col_widths.test:240
UPDATE p set p1='456' WHERE id = 3;
--#
-- source: t/fk_var_fixed_col_widths.test:241
SELECT id, CONCAT('"',c1,'"') FROM c_long ORDER BY id;
--#
-- source: t/fk_var_fixed_col_widths.test:243
DROP TABLE c_long,c,p;
--#
-- source: t/fk_var_fixed_col_widths.test:248
CREATE TABLE t2 (vc1 VARCHAR(300), FOREIGN KEY (vc1) REFERENCES t1 (c1) ON UPDATE CASCADE);
--#
-- source: t/fk_var_fixed_col_widths.test:249
INSERT INTO t1 VALUES ('this');
--#
-- source: t/fk_var_fixed_col_widths.test:254
UPDATE t1 SET c1 = 'that';
--#
-- source: t/flush.test:15
create temporary table t1(n int not null primary key);
--#
-- source: t/flush.test:16
create table t2(n int);
--#
-- source: t/flush.test:17
insert into t2 values(3);
--#
-- source: t/flush.test:49
create table mysqltest.t1(n int);
--#
-- source: t/flush.test:50
insert into mysqltest.t1 values (23);
--#
-- source: t/flush.test:66
insert into t1 values (345);
--#
-- source: t/flush.test:91
create table t2 (c1 int);
--#
-- source: t/flush.test:92
create table t3 (c1 int);
--#
-- source: t/flush.test:152
set session low_priority_updates=1;
--#
-- source: t/flush.test:155
create table t2 (b int);
--#
-- source: t/flush.test:162
lock tables t1 read, t2 write;
--#
-- source: t/flush.test:174
set session low_priority_updates=default;
--#
-- source: t/flush.test:181
set @old_general_log= @@general_log;
--#
-- source: t/flush.test:182
set @old_read_only= @@read_only;
--#
-- source: t/flush.test:186
flush logs;
--#
-- source: t/flush.test:231
flush tables with read lock, hosts;
--#
-- source: t/flush.test:255
flush tables t1, t2 with read lock;
--#
-- source: t/flush.test:267
insert into t2 (a) values (1);
--#
-- source: t/flush.test:269
insert into t3 (a) values (1);
--#
-- source: t/flush.test:287
insert into t1 (a) values (2);
--#
-- source: t/flush.test:289
insert into t2 (a) values (2);
--#
-- source: t/flush.test:291
insert into t3 (a) values (2);
--#
-- source: t/flush.test:307
flush tables t1 with read lock;
--#
-- source: t/flush.test:312
insert into t2 (a) values (3);
--#
-- source: t/flush.test:379
drop view if exists v1, v2, v3;
--#
-- source: t/flush.test:380
drop table if exists t1, v1;
--#
-- source: t/flush.test:383
create view v1 as select 1;
--#
-- source: t/flush.test:384
create view v2 as select * from t1;
--#
-- source: t/flush.test:385
create view v3 as select * from v2;
--#
-- source: t/flush.test:395
create temporary table v1 (a int);
--#
-- source: t/flush.test:399
create table v1 (a int);
--#
-- source: t/flush.test:403
drop view v2, v3;
--#
-- source: t/flush.test:404
drop table t1, v1;
--#
-- source: t/flush.test:413
create table t1 (a int, key a (a));
--#
-- source: t/flush.test:414
insert into t1 (a) values (1), (2), (3);
--#
-- source: t/flush.test:415
handler t1 open;
--#
-- source: t/flush.test:416
handler t1 read a next;
--#
-- source: t/flush.test:426
handler t1 close;
--#
-- source: t/flush.test:442
begin;
--#
-- source: t/flush.test:462
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table flush"
  and info = "flush table t1";
--#
-- source: t/flush.test:470
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table flush"
  and info = "select * from t1";
--#
-- source: t/flush.test:507
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table flush"
  and info = "flush tables";
--#
-- source: t/flush.test:567
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table flush"
  and info = "flush tables with read lock";
--#
-- source: t/flush.test:582
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for global read lock"
  and info = "insert into t2 values (1)";
--#
-- source: t/flush.test:621
FLUSH TABLES t1 WITH READ LOCK;
--#
-- source: t/flush.test:627
CREATE TRIGGER t1_bi BEFORE INSERT ON t1 FOR EACH ROW SET @a= 1;
--#
-- source: t/flush.test:629
ALTER TABLE t1 COMMENT 'test';
--#
-- source: t/flush.test:647
CREATE TABLE t1 (id INT PRIMARY KEY, value INT);
--#
-- source: t/flush.test:649
CREATE TRIGGER t1_au AFTER UPDATE ON t1 FOR EACH ROW SET @var = "a";
--#
-- source: t/flush.test:650
BEGIN;
--#
-- source: t/flush.test:651
UPDATE t1 SET value= value + 1 WHERE id = 1;
--#
-- source: t/flush2.test:5
call mtr.add_suppression("\\[Warning\\] \\[[^]]*\\] \\[[^]]*\\] You need to use --log-bin to make --binlog-expire-logs-seconds work.");
--#
-- source: t/flush2.test:12
select @@GLOBAL.binlog_expire_logs_seconds into @save_binlog_expire_logs_seconds;
--#
-- source: t/flush2.test:18
show variables like 'log_bin%';
--#
-- source: t/flush2.test:20
show variables like 'relay_log%';
--#
-- source: t/flush_block_commit.test:40
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for commit lock" and info = "COMMIT";
--#
-- source: t/flush_block_commit.test:97
SHOW CREATE DATABASE test;
--#
-- source: t/flush_block_commit_have_log_bin.test:43
create table t1 (a int) engine=innodb;
--#
-- source: t/flush_block_commit_have_log_bin.test:51
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for global read lock" and
        info = "insert into t1 values (1)";
--#
-- source: t/flush_myisam.test:9
drop table if exists t1, t2, tm;
--#
-- source: t/flush_myisam.test:11
create table t1 (i int) engine = myisam;
--#
-- source: t/flush_myisam.test:12
create table t2 (i int) engine = myisam;
--#
-- source: t/flush_myisam.test:15
insert into t2 values (3), (4);
--#
-- source: t/flush_myisam.test:19
flush tables tm with read lock;
--#
-- source: t/flush_myisam.test:20
select * from tm;
--#
-- source: t/flush_myisam.test:27
flush tables tm, t1, t2 with read lock;
--#
-- source: t/flush_privileges_sql_mode.test:7
CREATE DATABASE db35380295;
--#
-- source: t/flush_privileges_sql_mode.test:8
CREATE USER u1b35380295, u2b35380295;
--#
-- source: t/flush_privileges_sql_mode.test:10
GRANT ALL PRIVILEGES ON db35380295.* TO u1b35380295;
--#
-- source: t/flush_privileges_sql_mode.test:13
USE db35380295;
--#
-- source: t/flush_privileges_sql_mode.test:14
CREATE TABLE t1(i1 INT NOT NULL PRIMARY KEY, v2 VARCHAR(20));
--#
-- source: t/flush_privileges_sql_mode.test:17
CREATE PROCEDURE p35380295(v_max INT)
BEGIN
  DECLARE v_id INT DEFAULT 0;
  REPEAT
    SET v_id = v_id + 1;
    INSERT IGNORE INTO t1 VALUES(FLOOR(RAND()*100000000), v_id);
    IF (MOD(v_id,10000) = 0) THEN COMMIT;
    END IF;
  UNTIL v_id >= v_max
  END REPEAT;
END$
DELIMITER ;$

connection default;
disconnect conu1;
GRANT EXECUTE ON PROCEDURE db35380295.p35380295 TO u2b35380295;
--echo 
--sorted_result
SHOW GRANTS FOR u2b35380295;
FLUSH PRIVILEGES;
--echo 
--sorted_result
SHOW GRANTS FOR u2b35380295;

connect(conu2,localhost,u2b35380295);
--echo 
CALL db35380295.p35380295(10);
connection default;
disconnect conu2;

--echo 
--source include/wait_until_count_sessions.inc
REVOKE EXECUTE ON PROCEDURE db35380295.p35380295 FROM u2b35380295;
DROP PROCEDURE db35380295.p35380295;
DROP TABLE db35380295.t1;
REVOKE ALL PRIVILEGES ON db35380295.* FROM u1b35380295;
DROP USER u1b35380295, u2b35380295;
DROP DATABASE db35380295;


--echo
--#
-- source: t/flush_read_lock.test:74
drop database if exists mysqltest1;
--#
-- source: t/flush_read_lock.test:76
drop database if exists `#mysql50#mysqltest-2`;
--#
-- source: t/flush_read_lock.test:77
drop procedure if exists p1;
--#
-- source: t/flush_read_lock.test:80
drop procedure if exists p2;
--#
-- source: t/flush_read_lock.test:81
drop function if exists f2_base;
--#
-- source: t/flush_read_lock.test:82
drop event if exists e1;
--#
-- source: t/flush_read_lock.test:85
create table t1_base(i int) engine=myisam;
--#
-- source: t/flush_read_lock.test:86
create table t2_base(j int) engine=myisam;
--#
-- source: t/flush_read_lock.test:87
create table t3_trans(i int) engine=innodb;
--#
-- source: t/flush_read_lock.test:88
create temporary table t1_temp(i int) engine=myisam;
--#
-- source: t/flush_read_lock.test:89
create temporary table t2_temp(j int) engine=myisam;
--#
-- source: t/flush_read_lock.test:90
create temporary table t3_temp_trans(i int) engine=innodb;
--#
-- source: t/flush_read_lock.test:91
create database mysqltest1;
--#
-- source: t/flush_read_lock.test:92
create database `#mysql50#mysqltest-2`;
--#
-- source: t/flush_read_lock.test:93
create procedure p1() begin end;
--#
-- source: t/flush_read_lock.test:94
create function f1() returns int return 0;
--#
-- source: t/flush_read_lock.test:95
create view v1 as select 1 as i;
--#
-- source: t/flush_read_lock.test:96
create procedure p2(i int) begin end;
--#
-- source: t/flush_read_lock_kill.test:22
CREATE TABLE t1 (kill_id INT) engine = InnoDB;
--#
-- source: t/flush_read_lock_kill.test:23
INSERT INTO t1 VALUES(connection_id());
--#
-- source: t/flush_read_lock_kill.test:32
SET DEBUG_SYNC='ha_commit_trans_after_acquire_commit_lock SIGNAL acquired WAIT_FOR go';
--#
-- source: t/flush_read_lock_kill.test:41
SET DEBUG_SYNC='now WAIT_FOR acquired';
--#
-- source: t/flush_read_lock_kill.test:47
SELECT ((@id := kill_id) - kill_id) FROM t1 LIMIT 1;
--#
-- source: t/flush_read_lock_kill.test:52
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for commit lock"
  and info = "flush tables with read lock";
--#
-- source: t/flush_read_lock_on_function_update_temp_table_row.test:36
create temporary table t1_temp(i int);
--#
-- source: t/flush_table.test:71
create table t1(table_id char(20) primary key);
--#
-- source: t/flush_table.test:72
create table t2(table_id char(20) primary key);
--#
-- source: t/flush_table.test:73
insert into t1 values ('test.t1');
--#
-- source: t/flush_table.test:74
insert into t1 values ('');
--#
-- source: t/flush_table.test:75
insert into t2 values ('test.t2');
--#
-- source: t/flush_table.test:76
insert into t2 values ('');
--#
-- source: t/flush_table.test:77
handler t1 open as a1;
--#
-- source: t/flush_table.test:78
handler t1 open as a2;
--#
-- source: t/flush_table.test:79
handler t2 open;
--#
-- source: t/flush_table.test:80
handler a1 read first limit 9;
--#
-- source: t/flush_table.test:81
handler a2 read first limit 9;
--#
-- source: t/flush_table.test:82
handler t2 read first limit 9;
--#
-- source: t/flush_table.test:102
handler t2 close;
--#
-- source: t/flush_table.test:110
insert into t1 values ('Record-01');
--#
-- source: t/flush_table.test:111
insert into t1 values ('Record-02');
--#
-- source: t/flush_table.test:112
insert into t1 values ('Record-03');
--#
-- source: t/flush_table.test:113
insert into t1 values ('Record-04');
--#
-- source: t/flush_table.test:114
insert into t1 values ('Record-05');
--#
-- source: t/flush_table.test:116
handler t1 read first limit 1;
--#
-- source: t/flush_table.test:117
handler t1 read next limit 1;
--#
-- source: t/flush_table.test:128
FLUSH TABLES WITH READ LOCK ;
--#
-- source: t/flush_table.test:141
SET @old_innodb_file_per_table= @@GLOBAL.innodb_file_per_table;
--#
-- source: t/flush_table.test:146
SET @export = 10;
--#
-- source: t/flush_table.test:150
CREATE PROCEDURE p1(export INT) BEGIN END;
--#
-- source: t/flush_table_myisam.test:7
CREATE TABLE t1(a INT) engine= MyISAM;
--#
-- source: t/foreign_key.test:6
call mtr.add_suppression(" In RENAME TABLE table `test`.`parent` is referenced in foreign key constraints which are not compatible with the new table definition.");
--#
-- source: t/foreign_key.test:8
SET @saved_binlog_format= @@SESSION.binlog_format;
--#
-- source: t/foreign_key.test:17
drop table if exists t_34455;
--#
-- source: t/foreign_key.test:52
create table t_34455 (a int not null);
--#
-- source: t/foreign_key.test:56
alter table t_34455
  add foreign key (a) references t3 (a) match full match partial);
--#
-- source: t/foreign_key.test:61
alter table t_34455
  add foreign key (a) references t3 (a) on delete set default match full);
--#
-- source: t/foreign_key.test:66
alter table t_34455
  add foreign key (a) references t3 (a) on update set default match full);
--#
-- source: t/foreign_key.test:71
alter table t_34455
  add foreign key (a) references t3 (a)
  on delete set default on delete set default);
--#
-- source: t/foreign_key.test:77
alter table t_34455
  add foreign key (a) references t3 (a)
  on update set default on update set default);
--#
-- source: t/foreign_key.test:81
drop table t_34455;
--#
-- source: t/foreign_key.test:90
SET @@foreign_key_checks= 0;
--#
-- source: t/foreign_key.test:91
CREATE TABLE t1(a INT PRIMARY KEY, b INT, FOREIGN KEY (b) REFERENCES non(a));
--#
-- source: t/foreign_key.test:92
ALTER TABLE t1 ADD FOREIGN KEY (b) REFERENCES non(a);
--#
-- source: t/foreign_key.test:96
CREATE TABLE t2(a INT PRIMARY KEY, b INT, FOREIGN KEY (b) REFERENCES t1(a));
--#
-- source: t/foreign_key.test:100
SET @@foreign_key_checks= 1;
--#
-- source: t/foreign_key.test:104
CREATE TABLE t1(a INT PRIMARY KEY, b INT REFERENCES non(a));
--#
-- source: t/foreign_key.test:116
SET @@foreign_key_checks= DEFAULT;
--#
-- source: t/foreign_key.test:124
CREATE TABLE t2(a INT PRIMARY KEY, b INT);
--#
-- source: t/foreign_key.test:131
SELECT CONSTRAINT_NAME FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE WHERE REFERENCED_TABLE_NAME = 't1';
--#
-- source: t/foreign_key.test:141
ALTER TABLE t2 ADD CONSTRAINT
name5678901234567890123456789012345678901234567890123456789012345
FOREIGN KEY (b) REFERENCES t1(a);
--#
-- source: t/foreign_key.test:147
CREATE TABLE t2(a INT PRIMARY KEY, b INT UNIQUE);
--#
-- source: t/foreign_key.test:161
CREATE TABLE t1(a INT PRIMARY KEY, b INT,
FOREIGN KEY(b) REFERENCES name5678901234567890123456789012345678901234567890123456789012345.t2(a));
--#
-- source: t/foreign_key.test:164
CREATE TABLE t1(a INT PRIMARY KEY, b INT,
FOREIGN KEY(b) REFERENCES name5678901234567890123456789012345678901234567890123456789012345(a));
--#
-- source: t/foreign_key.test:167
CREATE TABLE t1(a INT PRIMARY KEY, b INT,
FOREIGN KEY(b) REFERENCES t2(name5678901234567890123456789012345678901234567890123456789012345));
--#
-- source: t/foreign_key.test:194
CREATE TABLE t1(c1 INT PRIMARY KEY);
--#
-- source: t/foreign_key.test:195
CREATE TABLE t2(c1 INT, FOREIGN KEY (c1) REFERENCES t1(c1));
--#
-- source: t/foreign_key.test:200
INSERT INTO t3 VALUES(1);
--#
-- source: t/foreign_key.test:202
ALTER TABLE t3 RENAME TO t4, ALGORITHM= INPLACE;
--#
-- source: t/foreign_key.test:205
INSERT INTO t4 VALUES(1);
--#
-- source: t/foreign_key.test:208
ALTER TABLE t4 RENAME TO t5;
--#
-- source: t/foreign_key.test:209
SHOW CREATE TABLE t5;
--#
-- source: t/foreign_key.test:211
INSERT INTO t5 VALUES(1);
--#
-- source: t/foreign_key.test:213
RENAME TABLE t5 to t6;
--#
-- source: t/foreign_key.test:216
INSERT INTO t6 VALUES(1);
--#
-- source: t/foreign_key.test:218
DROP TABLE t6, t1;
--#
-- source: t/foreign_key.test:224
CREATE TABLE t2(a INT, b INT, FOREIGN KEY(a) REFERENCES t1(a));
--#
-- source: t/foreign_key.test:225
SELECT constraint_name FROM information_schema.referential_constraints
  WHERE table_name = 't2' ORDER BY constraint_name;
--#
-- source: t/foreign_key.test:227
SELECT constraint_name FROM information_schema.table_constraints
  WHERE table_name = 't2' ORDER BY constraint_name;
--#
-- source: t/foreign_key.test:231
ALTER TABLE t2 ADD FOREIGN KEY(b) REFERENCES t1(a);
--#
-- source: t/foreign_key.test:238
ALTER TABLE t2 DROP FOREIGN KEY t2_ibfk_1;
--#
-- source: t/foreign_key.test:239
ALTER TABLE t2 ADD FOREIGN KEY(a) REFERENCES t1(a);
--#
-- source: t/foreign_key.test:247
SELECT constraint_name FROM information_schema.referential_constraints
  WHERE table_name = 't3' ORDER BY constraint_name;
--#
-- source: t/foreign_key.test:249
SELECT constraint_name FROM information_schema.table_constraints
  WHERE table_name = 't3' ORDER BY constraint_name;
--#
-- source: t/foreign_key.test:252
SELECT constraint_name FROM information_schema.referential_constraints
  WHERE table_name = 't4' ORDER BY constraint_name;
--#
-- source: t/foreign_key.test:254
SELECT constraint_name FROM information_schema.table_constraints
  WHERE table_name = 't4' ORDER BY constraint_name;
--#
-- source: t/foreign_key.test:258
SELECT constraint_name FROM information_schema.referential_constraints
  WHERE table_name = 't5' ORDER BY constraint_name;
--#
-- source: t/foreign_key.test:260
SELECT constraint_name FROM information_schema.table_constraints
  WHERE table_name = 't5' ORDER BY constraint_name;
--#
-- source: t/foreign_key.test:262
RENAME TABLE t5 TO t6;
--#
-- source: t/foreign_key.test:263
SELECT constraint_name FROM information_schema.referential_constraints
  WHERE table_name = 't6' ORDER BY constraint_name;
--#
-- source: t/foreign_key.test:265
SELECT constraint_name FROM information_schema.table_constraints
  WHERE table_name = 't6' ORDER BY constraint_name;
--#
-- source: t/foreign_key.test:270
CREATE TABLE `t6` (
  `a` int(11) DEFAULT NULL,
  `b` int(11) DEFAULT NULL,
  KEY `b` (`b`),
  KEY `a` (`a`),
  CONSTRAINT `t6_ibfk_2` FOREIGN KEY (`b`) REFERENCES `t1` (`a`),
  CONSTRAINT `t6_ibfk_3` FOREIGN KEY (`a`) REFERENCES `t1` (`a`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: t/foreign_key.test:282
RENAME TABLE t6 TO t2;
--#
-- source: t/foreign_key.test:289
ALTER TABLE t2 DROP FOREIGN KEY t2_ibfk_2, DROP FOREIGN KEY t2_ibfk_3;
--#
-- source: t/foreign_key.test:297
ALTER TABLE t2 ADD CONSTRAINT t3_ibfk_2 FOREIGN KEY(b) REFERENCES t1(a);
--#
-- source: t/foreign_key.test:304
RENAME TABLE t2 TO t3;
--#
-- source: t/foreign_key.test:311
RENAME TABLE t3 TO t4;
--#
-- source: t/foreign_key.test:320
ALTER TABLE t2 ADD CONSTRAINT t2_ibfk_1 FOREIGN KEY(a) REFERENCES t1(a);
--#
-- source: t/foreign_key.test:331
ALTER TABLE t2 ADD CONSTRAINT FK FOREIGN KEY(a) REFERENCES t1(a);
--#
-- source: t/foreign_key.test:338
ALTER TABLE t2 ADD CONSTRAINT fk FOREIGN KEY(b) REFERENCES t1(a);
--#
-- source: t/foreign_key.test:339
ALTER TABLE t2 DROP FOREIGN KEY FK;
--#
-- source: t/foreign_key.test:342
ALTER TABLE t2 ADD CONSTRAINT T2_IBFK_1 FOREIGN KEY(a) REFERENCES t1(a);
--#
-- source: t/foreign_key.test:345
ALTER TABLE t2 DROP FOREIGN KEY T2_IBFK_1;
--#
-- source: t/foreign_key.test:349
CREATE TABLE t2 (a INT, FOREIGN KEY (a) REFERENCES t1(a));
--#
-- source: t/foreign_key.test:351
RENAME TABLE t2 TO t123456789012345678901234567890123456789012345678901234567;
--#
-- source: t/foreign_key.test:352
RENAME TABLE t2 TO t12345678901234567890123456789012345678901234567890123456;
--#
-- source: t/foreign_key.test:353
SELECT constraint_name FROM information_schema.referential_constraints
  WHERE table_name = 't12345678901234567890123456789012345678901234567890123456'
  ORDER BY constraint_name;
--#
-- source: t/foreign_key.test:356
SELECT constraint_name FROM information_schema.table_constraints
  WHERE table_name = 't12345678901234567890123456789012345678901234567890123456'
  ORDER BY constraint_name;
--#
-- source: t/foreign_key.test:359
DROP TABLE t12345678901234567890123456789012345678901234567890123456;
--#
-- source: t/foreign_key.test:361
CREATE TABLE t123456789012345678901234567890123456789012345678901234567(
  a INT, FOREIGN KEY (a) REFERENCES t1(a));
--#
-- source: t/foreign_key.test:363
CREATE TABLE t123456789012345678901234567890123456789012345678901234567890123(
  a INT, CONSTRAINT fk FOREIGN KEY (a) REFERENCES t1(a));
--#
-- source: t/foreign_key.test:365
DROP TABLE t123456789012345678901234567890123456789012345678901234567890123;
--#
-- source: t/foreign_key.test:370
CREATE TABLE t1(a INT PRIMARY KEY,
                b INT GENERATED ALWAYS AS (a+1) VIRTUAL UNIQUE);
--#
-- source: t/foreign_key.test:373
CREATE TABLE t2(a INT, FOREIGN KEY (a) REFERENCES t1(b));
--#
-- source: t/foreign_key.test:376
ALTER TABLE t2 ADD FOREIGN KEY(a) REFERENCES t1(b);
--#
-- source: t/foreign_key.test:381
CREATE TABLE t2(a INT, b INT GENERATED ALWAYS AS (a+1) STORED UNIQUE);
--#
-- source: t/foreign_key.test:383
CREATE TABLE t3(a INT, b INT GENERATED ALWAYS AS (a+1) STORED UNIQUE,
                FOREIGN KEY (b) REFERENCES t1(a));
--#
-- source: t/foreign_key.test:390
CREATE TABLE t3(a INT, b INT GENERATED ALWAYS AS (a+1) STORED UNIQUE,
                FOREIGN KEY (b) REFERENCES t1(a) ON UPDATE CASCADE);
--#
-- source: t/foreign_key.test:393
ALTER TABLE t2 ADD FOREIGN KEY(b) REFERENCES t1(a) ON UPDATE CASCADE;
--#
-- source: t/foreign_key.test:396
CREATE TABLE t3(a INT, b INT GENERATED ALWAYS AS (a+1) STORED UNIQUE,
                FOREIGN KEY (b) REFERENCES t1(a) ON DELETE SET NULL);
--#
-- source: t/foreign_key.test:399
ALTER TABLE t2 ADD FOREIGN KEY(b) REFERENCES t1(a) ON DELETE SET NULL;
--#
-- source: t/foreign_key.test:402
CREATE TABLE t3(a INT, b INT GENERATED ALWAYS AS (a+1) STORED UNIQUE,
                FOREIGN KEY (b) REFERENCES t1(a) ON UPDATE SET NULL);
--#
-- source: t/foreign_key.test:405
ALTER TABLE t2 ADD FOREIGN KEY(b) REFERENCES t1(a) ON UPDATE SET NULL;
--#
-- source: t/foreign_key.test:408
CREATE TABLE t3(a INT, b INT GENERATED ALWAYS AS (a+1) STORED UNIQUE,
                FOREIGN KEY (a) REFERENCES t1(a));
--#
-- source: t/foreign_key.test:415
CREATE TABLE t3(a INT, b INT GENERATED ALWAYS AS (a+1) STORED UNIQUE,
                FOREIGN KEY (a) REFERENCES t1(a) ON UPDATE CASCADE);
--#
-- source: t/foreign_key.test:418
ALTER TABLE t2 ADD FOREIGN KEY(a) REFERENCES t1(a) ON UPDATE CASCADE;
--#
-- source: t/foreign_key.test:421
CREATE TABLE t3(a INT, b INT GENERATED ALWAYS AS (a+1) STORED UNIQUE,
                FOREIGN KEY (a) REFERENCES t1(a) ON DELETE SET NULL);
--#
-- source: t/foreign_key.test:424
ALTER TABLE t2 ADD FOREIGN KEY(a) REFERENCES t1(a) ON DELETE SET NULL;
--#
-- source: t/foreign_key.test:427
CREATE TABLE t3(a INT, b INT GENERATED ALWAYS AS (a+1) STORED UNIQUE,
                FOREIGN KEY (a) REFERENCES t1(a) ON UPDATE SET NULL);
--#
-- source: t/foreign_key.test:430
ALTER TABLE t2 ADD FOREIGN KEY(a) REFERENCES t1(a) ON UPDATE SET NULL;
--#
-- source: t/foreign_key.test:438
CREATE TABLE t2(a INT, b INT GENERATED ALWAYS AS (a+1) VIRTUAL UNIQUE,
                FOREIGN KEY(b) REFERENCES t1(a));
--#
-- source: t/foreign_key.test:441
CREATE TABLE t2(a INT, b INT GENERATED ALWAYS AS (a+1) VIRTUAL UNIQUE);
--#
-- source: t/foreign_key.test:443
ALTER TABLE t2 ADD FOREIGN KEY (b) REFERENCES t1(a);
--#
-- source: t/foreign_key.test:446
CREATE TABLE t2(a INT, b INT, FOREIGN KEY(b) REFERENCES t1(a));
--#
-- source: t/foreign_key.test:448
ALTER TABLE t2 MODIFY COLUMN b INT GENERATED ALWAYS AS (a+1) VIRTUAL;
--#
-- source: t/foreign_key.test:454
CREATE TABLE t1(a INT PRIMARY KEY, b INT, INDEX(a, b));
--#
-- source: t/foreign_key.test:456
CREATE TABLE t2(a INT, b INT, FOREIGN KEY(a, b) REFERENCES t1(a, b));
--#
-- source: t/foreign_key.test:458
ALTER TABLE t2 DROP COLUMN a;
--#
-- source: t/foreign_key.test:460
ALTER TABLE t2 DROP COLUMN b;
--#
-- source: t/foreign_key.test:464
CREATE TABLE t2(a INT, b INT, INDEX idx(a, b),
                FOREIGN KEY(a, b) REFERENCES t1(a, b));
--#
-- source: t/foreign_key.test:474
CREATE TABLE t1 (PK VARCHAR(100) PRIMARY KEY);
--#
-- source: t/foreign_key.test:475
CREATE TABLE t2 (FK VARCHAR(100), FOREIGN KEY(FK) REFERENCES t1 (PK), KEY(FK));
--#
-- source: t/foreign_key.test:477
ALTER TABLE t2 DROP INDEX FK, ADD INDEX FK2(FK(10));
--#
-- source: t/foreign_key.test:484
CREATE TABLE t1(fld1 INT NOT NULL PRIMARY KEY);
--#
-- source: t/foreign_key.test:486
CREATE TABLE t2(fld1 INT NOT NULL, fld2 INT AS (fld1) VIRTUAL, KEY(fld2),
		FOREIGN KEY(fld1) REFERENCES t1(fld1) ON UPDATE CASCADE);
--#
-- source: t/foreign_key.test:492
UPDATE t1 SET fld1= 2;
--#
-- source: t/foreign_key.test:505
UPDATE t1 SET fld1= 3;
--#
-- source: t/foreign_key.test:519
CREATE TABLE t1 (id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(100) UNIQUE);
--#
-- source: t/foreign_key.test:521
CREATE TABLE t2 (id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(100), fname VARCHAR(100), FOREIGN KEY (fname) REFERENCES t1 (name) ON UPDATE CASCADE ON DELETE CASCADE);
--#
-- source: t/foreign_key.test:527
ALTER TABLE t2 CONVERT TO CHARACTER SET latin1;
--#
-- source: t/foreign_key.test:529
SET foreign_key_checks= OFF;
--#
-- source: t/foreign_key.test:533
SET foreign_key_checks= ON;
--#
-- source: t/foreign_key.test:537
INSERT INTO t1(name) VALUES ('test1');
--#
-- source: t/foreign_key.test:538
INSERT INTO t2(name, fname) VALUES ('test1', 'test1');
--#
-- source: t/foreign_key.test:540
UPDATE t1 SET name=CONCAT('St', UNHEX('C3A5') ,'le') WHERE name = 'test1';
--#
-- source: t/foreign_key.test:542
SELECT id, HEX(name), LENGTH(name), CHAR_LENGTH(name) FROM t1;
--#
-- source: t/foreign_key.test:543
SELECT id, HEX(fname), LENGTH(fname), CHAR_LENGTH(fname) FROM t2;
--#
-- source: t/foreign_key.test:546
SELECT t1.name, t2.fname FROM t1, t2 WHERE t1.name <> t2.fname;
--#
-- source: t/foreign_key.test:549
UPDATE t1 SET name=CONCAT('Wroc', UNHEX('C582') ,'aw') WHERE id = 1;
--#
-- source: t/foreign_key.test:551
INSERT INTO t1(name) VALUES ('test2');
--#
-- source: t/foreign_key.test:552
INSERT INTO t2(name, fname) VALUES ('test2', 'test2');
--#
-- source: t/foreign_key.test:555
DELETE FROM t1 WHERE id=2;
--#
-- source: t/foreign_key.test:559
INSERT INTO t1(name) VALUES ('unrelated');
--#
-- source: t/foreign_key.test:564
UPDATE t1 SET name=CONCAT('Wroc', UNHEX('C582') ,'aw') WHERE name='unrelated';
--#
-- source: t/foreign_key.test:579
CREATE TABLE grandparent (gpf1 INT PRIMARY KEY, gpf2 INT);
--#
-- source: t/foreign_key.test:581
INSERT INTO grandparent VALUES (1,10), (2,20);
--#
-- source: t/foreign_key.test:583
CREATE TABLE parent (
  pf1 INT PRIMARY KEY, pf2 INT, sleep_dummy INT,
  CONSTRAINT pc1 FOREIGN KEY (pf2) REFERENCES grandparent (gpf1)
  ON DELETE NO ACTION ON UPDATE NO ACTION);
--#
-- source: t/foreign_key.test:588
INSERT INTO parent VALUES (1,1,0), (2,2,0);
--#
-- source: t/foreign_key.test:590
CREATE TABLE child (
  cf1 INT PRIMARY KEY, cf2 INT,
  CONSTRAINT cc1 FOREIGN KEY (cf2) REFERENCES parent (pf1)
  ON DELETE NO ACTION ON UPDATE NO ACTION);
--#
-- source: t/foreign_key.test:595
INSERT INTO child VALUES (1,1), (2,2);
--#
-- source: t/foreign_key.test:599
SET @@session.lock_wait_timeout= 1;
--#
-- source: t/foreign_key.test:606
SELECT COUNT(*) = 1
    FROM information_schema.processlist
    WHERE id = @conA_id AND state LIKE 'user sleep';
--#
-- source: t/foreign_key.test:615
UPDATE grandparent SET gpf2= 4;
--#
-- source: t/foreign_key.test:616
UPDATE grandparent SET gpf2= 100 * gpf1;
--#
-- source: t/foreign_key.test:621
SET @@session.lock_wait_timeout= DEFAULT;
--#
-- source: t/foreign_key.test:633
DROP TABLE grandparent;
--#
-- source: t/foreign_key.test:656
CREATE TABLE parent (pk INT PRIMARY KEY);
--#
-- source: t/foreign_key.test:668
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "Waiting for table metadata lock" AND
        info LIKE "CREATE TABLE child%";
--#
-- source: t/foreign_key.test:685
CREATE TABLE IF NOT EXISTS child (fk INT, FOREIGN KEY (fk) REFERENCES parent(pk));
--#
-- source: t/foreign_key.test:702
CREATE TABLE child (fk INT, FOREIGN KEY (fk) REFERENCES parent(pk));
--#
-- source: t/foreign_key.test:714
SET FOREIGN_KEY_CHECKS=0;
--#
-- source: t/foreign_key.test:716
SET FOREIGN_KEY_CHECKS=1;
--#
-- source: t/foreign_key.test:728
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "Waiting for table metadata lock" AND
        info LIKE "CREATE TABLE parent%";
--#
-- source: t/foreign_key.test:745
CREATE TABLE IF NOT EXISTS parent (pk INT PRIMARY KEY);
--#
-- source: t/foreign_key.test:779
CREATE TABLE child (fk INT, FOREIGN KEY (fk) REFERENCES parent(pk) ON DELETE CASCADE);
--#
-- source: t/foreign_key.test:792
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "Waiting for table metadata lock" AND
        info LIKE "SELECT * FROM child";
--#
-- source: t/foreign_key.test:816
LOCK TABLES parent WRITE;
--#
-- source: t/foreign_key.test:819
CREATE TABLE child2 LIKE child;
--#
-- source: t/foreign_key.test:831
CREATE TABLE parent_source (pk INT PRIMARY KEY);
--#
-- source: t/foreign_key.test:860
CREATE TABLE IF NOT EXISTS parent LIKE parent_source;
--#
-- source: t/foreign_key.test:886
DROP TABLE child, parent_source;
--#
-- source: t/foreign_key.test:896
CREATE TABLE source (fk INT);
--#
-- source: t/foreign_key.test:897
INSERT INTO source VALUES (NULL);
--#
-- source: t/foreign_key.test:901
SELECT * FROM source FOR UPDATE;
--#
-- source: t/foreign_key.test:911
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "System lock" AND
        info LIKE "CREATE TABLE child%";
--#
-- source: t/foreign_key.test:918
INSERT INTO parent VALUES (1);
--#
-- source: t/foreign_key.test:923
ALTER TABLE parent ADD COLUMN a INT;
--#
-- source: t/foreign_key.test:933
SET SESSION binlog_format= @saved_binlog_format;
--#
-- source: t/foreign_key.test:964
CREATE TABLE parent2 (pk INT PRIMARY KEY);
--#
-- source: t/foreign_key.test:977
DROP TABLE parent2;
--#
-- source: t/foreign_key.test:1133
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "Waiting for table metadata lock" AND
        info LIKE "DROP TABLES child";
--#
-- source: t/foreign_key.test:1173
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "Waiting for table metadata lock" AND
        info LIKE "DROP TABLES parent";
--#
-- source: t/foreign_key.test:1242
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "Waiting for table metadata lock" AND
        info LIKE "RENAME TABLES child%";
--#
-- source: t/foreign_key.test:1282
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "Waiting for table metadata lock" AND
        info LIKE "RENAME TABLES parent%";
--#
-- source: t/foreign_key.test:1314
CREATE TABLE child (fk INT, FOREIGN KEY (fk) REFERENCES parent1(pk));
--#
-- source: t/foreign_key.test:1381
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "Waiting for table metadata lock" AND
        info LIKE "SELECT * FROM child1";
--#
-- source: t/foreign_key.test:1414
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "Waiting for table metadata lock" AND
        info LIKE "ALTER TABLE child%";
--#
-- source: t/foreign_key.test:1435
ALTER TABLE child RENAME TO child1;
--#
-- source: t/foreign_key.test:1454
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "Waiting for table metadata lock" AND
        info LIKE "ALTER TABLE parent%";
--#
-- source: t/foreign_key.test:1475
ALTER TABLE parent RENAME TO parent1;
--#
-- source: t/foreign_key.test:1582
CREATE TABLE child (fk INT);
--#
-- source: t/foreign_key.test:1606
ALTER TABLE child DROP FOREIGN KEY fk;
--#
-- source: t/foreign_key.test:1616
ALTER TABLE child ADD CONSTRAINT fk FOREIGN KEY (fk) REFERENCES parent(pk), ALGORITHM=INPLACE;
--#
-- source: t/foreign_key.test:1644
ALTER TABLE child ADD CONSTRAINT fk FOREIGN KEY (fk) REFERENCES parent(pk) ON DELETE CASCADE, ALGORITHM=INPLACE;
--#
-- source: t/foreign_key.test:1691
ALTER TABLE child ADD CONSTRAINT fk FOREIGN KEY (fk) REFERENCES parent(pk) ON DELETE CASCADE;
--#
-- source: t/foreign_key.test:1702
ALTER TABLE child DROP FOREIGN KEY fk, ALGORITHM=INPLACE;
--#
-- source: t/foreign_key.test:1730
CREATE TABLE parent (pk INT NOT NULL, UNIQUE u(pk));
--#
-- source: t/foreign_key.test:1762
ALTER TABLE parent RENAME KEY u1 TO u, ALGORITHM=INPLACE;
--#
-- source: t/foreign_key.test:1802
ALTER TABLE child RENAME TO child1, ADD COLUMN b INT, ALGORITHM=INPLACE;
--#
-- source: t/foreign_key.test:1842
ALTER TABLE parent RENAME TO parent1, ADD COLUMN b INT, ALGORITHM=INPLACE;
--#
-- source: t/foreign_key.test:1892
ALTER TABLE parent RENAME TO parent1, ADD COLUMN d INT, ALGORITHM=INPLACE;
--#
-- source: t/foreign_key.test:1907
ALTER TABLE child RENAME TO child1, ADD COLUMN a INT, ALGORITHM=INPLACE;
--#
-- source: t/foreign_key.test:1984
ALTER TABLE child ADD CONSTRAINT fk FOREIGN KEY (fk) REFERENCES parent(pk), ALGORITHM=COPY;
--#
-- source: t/foreign_key.test:1995
DELETE FROM parent;
--#
-- source: t/foreign_key.test:2025
ALTER TABLE child ADD CONSTRAINT fk FOREIGN KEY (fk) REFERENCES parent(pk) ON DELETE CASCADE, ALGORITHM=COPY;
--#
-- source: t/foreign_key.test:2082
ALTER TABLE child DROP FOREIGN KEY fk, ALGORITHM=COPY;
--#
-- source: t/foreign_key.test:2142
ALTER TABLE parent RENAME KEY u1 TO u, ALGORITHM=COPY;
--#
-- source: t/foreign_key.test:2182
ALTER TABLE child RENAME TO child1, ADD COLUMN b INT, ALGORITHM=COPY;
--#
-- source: t/foreign_key.test:2222
ALTER TABLE parent RENAME TO parent1, ADD COLUMN b INT, ALGORITHM=COPY;
--#
-- source: t/foreign_key.test:2272
ALTER TABLE parent RENAME TO parent1, ADD COLUMN d INT, ALGORITHM=COPY;
--#
-- source: t/foreign_key.test:2287
ALTER TABLE child RENAME TO child1, ADD COLUMN a INT, ALGORITHM=COPY;
--#
-- source: t/foreign_key.test:2329
CREATE TABLE t (pk INTEGER PRIMARY KEY, fk_i INTEGER,
  CONSTRAINT xxxxxxxxx1xxxxxxxxx2xxxxxxxxx3xxxxxxxxx4xxxxxxxxx5xxxxxxxxx6xxxxx
  FOREIGN KEY (fk_i) REFERENCES x(x));
--#
-- source: t/foreign_key.test:2335
CREATE TABLE t (pk INTEGER PRIMARY KEY, fk_i INTEGER,
  FOREIGN KEY (fk_i) REFERENCES x(xxxxxxxxx1xxxxxxxxx2xxxxxxxxx3xxxxxxxxx4xxxxxxxxx5xxxxxxxxx6xxxxx));
--#
-- source: t/foreign_key.test:2340
CREATE TABLE t (pk INTEGER PRIMARY KEY, fk_i INTEGER,
  FOREIGN KEY (fk_i) REFERENCES x(`x `));
--#
-- source: t/foreign_key.test:2347
CREATE TABLE parent(pk INTEGER PRIMARY KEY, i INTEGER, fk_i INTEGER,
  UNIQUE KEY parent_i_key(i),
  FOREIGN KEY (fk_i) REFERENCES parent(i));
--#
-- source: t/foreign_key.test:2351
CREATE TABLE child(pk INTEGER PRIMARY KEY, fk_i INTEGER,
  FOREIGN KEY (fk_i) REFERENCES parent(i));
--#
-- source: t/foreign_key.test:2354
SET @@session.foreign_key_checks= 1;
--#
-- source: t/foreign_key.test:2361
SET @@session.foreign_key_checks= 0;
--#
-- source: t/foreign_key.test:2368
CREATE TABLE parent(pk INTEGER PRIMARY KEY, i INTEGER,
  UNIQUE KEY parent_i_key(i));
--#
-- source: t/foreign_key.test:2372
LOCK TABLES child WRITE, parent WRITE;
--#
-- source: t/foreign_key.test:2376
SET @@session.foreign_key_checks= DEFAULT;
--#
-- source: t/foreign_key.test:2383
LOCK TABLES child WRITE;
--#
-- source: t/foreign_key.test:2385
ALTER TABLE child ADD CONSTRAINT fk FOREIGN KEY (fk) REFERENCES parent(pk);
--#
-- source: t/foreign_key.test:2388
LOCK TABLES child WRITE, parent READ;
--#
-- source: t/foreign_key.test:2408
LOCK TABLES child1 WRITE, parent1 WRITE;
--#
-- source: t/foreign_key.test:2409
ALTER TABLE child1 RENAME TO child;
--#
-- source: t/foreign_key.test:2410
INSERT INTO child VALUES (NULL);
--#
-- source: t/foreign_key.test:2411
DELETE FROM parent1;
--#
-- source: t/foreign_key.test:2413
LOCK TABLES child WRITE, parent1 WRITE;
--#
-- source: t/foreign_key.test:2414
ALTER TABLE parent1 RENAME TO parent;
--#
-- source: t/foreign_key.test:2421
ALTER TABLE child RENAME TO child1, ADD CONSTRAINT fk FOREIGN KEY (fk) REFERENCES parent(pk);
--#
-- source: t/foreign_key.test:2423
INSERT INTO child1 VALUES (NULL);
--#
-- source: t/foreign_key.test:2426
DROP TABLE child1;
--#
-- source: t/foreign_key.test:2431
CREATE TABLE child (fk INT, FOREIGN KEY(fk) REFERENCES parent1(pk) ON DELETE CASCADE);
--#
-- source: t/foreign_key.test:2456
CREATE TABLE t1 (pk INT PRIMARY KEY, fk INT,
                 FOREIGN KEY (fk) REFERENCES t1 (pk));
--#
-- source: t/foreign_key.test:2458
SELECT constraint_name, table_name, column_name, referenced_column_name
  FROM information_schema.key_column_usage
  WHERE table_schema='test' AND table_name='t1'
  ORDER BY constraint_name;
--#
-- source: t/foreign_key.test:2462
ALTER TABLE t1 CHANGE pk id INT;
--#
-- source: t/foreign_key.test:2469
ALTER TABLE t1 CHANGE id pk INT, ALGORITHM=COPY;
--#
-- source: t/foreign_key.test:2474
ALTER TABLE t1 CHANGE id pk INT, ALGORITHM=INPLACE;
--#
-- source: t/foreign_key.test:2479
ALTER TABLE t1 RENAME COLUMN pk TO id;
--#
-- source: t/foreign_key.test:2486
ALTER TABLE t1 RENAME COLUMN id TO pk, ALGORITHM=COPY;
--#
-- source: t/foreign_key.test:2491
ALTER TABLE t1 RENAME COLUMN id TO pk, ALGORITHM=INPLACE;
--#
-- source: t/foreign_key.test:2499
CREATE TABLE t2 (fk INT, FOREIGN KEY (fk) REFERENCES t1 (pk));
--#
-- source: t/foreign_key.test:2500
SELECT constraint_name, table_name, column_name, referenced_column_name
  FROM information_schema.key_column_usage
  WHERE table_schema='test' AND table_name='t2'
  ORDER BY constraint_name;
--#
-- source: t/foreign_key.test:2541
CREATE TABLE t1 (pk INT PRIMARY KEY, u1 INT, u2 INT, fk1 INT, fk2 INT,
                 UNIQUE (u1), UNIQUE (u2),
                 FOREIGN KEY (fk1) REFERENCES t1 (u1),
                 FOREIGN KEY (fk2) REFERENCES t1 (u2));
--#
-- source: t/foreign_key.test:2549
ALTER TABLE t1 RENAME COLUMN u1 TO u3;
--#
-- source: t/foreign_key.test:2554
ALTER TABLE t1 RENAME COLUMN u3 TO u4, RENAME COLUMN u2 TO u5;
--#
-- source: t/foreign_key.test:2560
CREATE TABLE t1 (pk INT PRIMARY KEY, u1 INT, u2 INT, UNIQUE (u1), UNIQUE (u2));
--#
-- source: t/foreign_key.test:2561
CREATE TABLE t2 (fk1 INT, fk2 INT,
                FOREIGN KEY (fk1) REFERENCES t1 (u1),
                FOREIGN KEY (fk2) REFERENCES t1 (u2));
--#
-- source: t/foreign_key.test:2585
CREATE TABLE t1 (u INT NOT NULL, UNIQUE u(u));
--#
-- source: t/foreign_key.test:2589
CREATE TABLE t2 (fk INT, FOREIGN KEY (fk) REFERENCES t1 (u));
--#
-- source: t/foreign_key.test:2591
HANDLER t1 OPEN AS a;
--#
-- source: t/foreign_key.test:2592
HANDLER t1 OPEN AS b;
--#
-- source: t/foreign_key.test:2593
CREATE TABLE t3 (fk INT, FOREIGN KEY (fk) REFERENCES t1 (u));
--#
-- source: t/foreign_key.test:2594
HANDLER a CLOSE;
--#
-- source: t/foreign_key.test:2595
HANDLER b CLOSE;
--#
-- source: t/foreign_key.test:2598
HANDLER t2 OPEN;
--#
-- source: t/foreign_key.test:2599
HANDLER t3 OPEN AS a;
--#
-- source: t/foreign_key.test:2600
HANDLER t3 OPEN AS b;
--#
-- source: t/foreign_key.test:2601
ALTER TABLE t1 RENAME KEY u TO u1;
--#
-- source: t/foreign_key.test:2602
HANDLER t2 CLOSE;
--#
-- source: t/foreign_key.test:2609
ALTER TABLE t1 RENAME TO t4;
--#
-- source: t/foreign_key.test:2628
CREATE TABLE t1 (i INT PRIMARY KEY);
--#
-- source: t/foreign_key.test:2629
CREATE TABLE t2 (j INT, FOREIGN KEY (j) REFERENCES t1 (i) ON DELETE CASCADE);
--#
-- source: t/foreign_key.test:2630
CREATE TABLE t3 (k INT);
--#
-- source: t/foreign_key.test:4053
CREATE FUNCTION f1() RETURNS INT SQL SECURITY INVOKER
BEGIN
  INSERT INTO t2 (fld1, fld2) VALUES (1, 2);
  RETURN 0;
END|

CREATE FUNCTION f2() RETURNS INT SQL SECURITY DEFINER
BEGIN
  INSERT INTO t2 (fld1, fld2) VALUES (1, 2);
  RETURN 0;
END|

DELIMITER ;|

--echo 
CREATE SQL SECURITY INVOKER VIEW v1 AS SELECT * FROM t2;
CREATE SQL SECURITY DEFINER VIEW v2 AS SELECT * FROM t2;

--echo 
CREATE USER user1@localhost;
CREATE USER user2@localhost;
CREATE USER user3@localhost;
CREATE USER user4@localhost;
CREATE USER user5@localhost;
CREATE USER user6@localhost;
CREATE USER user7@localhost;
GRANT INSERT (fld1, fld2) ON t2 TO user1@localhost;
GRANT INSERT ON v1 TO user2@localhost;
GRANT INSERT ON v2 TO user2@localhost;
GRANT SYSTEM_USER ON *.* TO user2@localhost;
GRANT SET_ANY_DEFINER ON *.* TO user2@localhost;
GRANT EXECUTE ON PROCEDURE p1 TO user2@localhost;
GRANT EXECUTE ON PROCEDURE p2 TO user2@localhost;
GRANT EXECUTE ON FUNCTION f1 TO user2@localhost;
GRANT EXECUTE ON FUNCTION f2 TO user2@localhost;
GRANT SELECT, DELETE, INSERT, UPDATE on wl8910db.* to user4@localhost;
GRANT SELECT, DELETE, INSERT, UPDATE on wl8910db.parent to user5@localhost;
GRANT SELECT, DELETE, INSERT, UPDATE on wl8910db.parent to user6@localhost;
GRANT SELECT, DELETE, INSERT, UPDATE on wl8910db.child to user6@localhost;
GRANT SELECT ON wl8910db.* TO user7@localhost;
GRANT DELETE ON wl8910db.parent TO user7@localhost;

--enable_connect_log

connect (con1, localhost, user1,,wl8910db);
--echo 
--error ER_NO_REFERENCED_ROW_2
INSERT INTO t2 (fld1, fld2) VALUES (1, 2);

--echo 
INSERT IGNORE INTO t2 (fld1, fld2) VALUES (1, 2);
SHOW WARNINGS;

connection default;
GRANT SELECT ON t1 TO user1@localhost;

connection con1;
--error ER_NO_REFERENCED_ROW_2
INSERT INTO t2 (fld1, fld2) VALUES (1, 2);

connection default;
ALTER TABLE t2 ADD CONSTRAINT fk3 FOREIGN KEY (fld2) REFERENCES t3(fld1);

connection con1;
--echo 
--error ER_NO_REFERENCED_ROW_2
INSERT INTO t2 (fld1, fld2) VALUES (1, 2);

--echo 
INSERT IGNORE INTO t2 (fld1, fld2) VALUES (1, 2);
SHOW WARNINGS;

connection default;
GRANT SELECT ON t3 TO user1@localhost;

connection con1;
--error ER_NO_REFERENCED_ROW_2
INSERT INTO t2 (fld1, fld2) VALUES (1, 2);

connection default;
GRANT INSERT (fld1, fld2) ON t2 TO user2@localhost;
GRANT CREATE ROUTINE ON wl8910db.* TO user2@localhost;

--echo 
connect (con2, localhost, user2,,wl8910db);

--echo 
--echo 
--error ER_NO_REFERENCED_ROW_2
CALL p1();

--echo 
--echo 
--error ER_NO_REFERENCED_ROW_2
CALL p2();

--echo 
--echo 
--error ER_NO_REFERENCED_ROW_2
SELECT f1();

--echo 
--echo 
--error ER_NO_REFERENCED_ROW_2
SELECT f2();

--echo 

--echo 
--echo 
--error ER_NO_REFERENCED_ROW_2
INSERT INTO v1 VALUES (1, 2);

--echo 
--echo 
--echo 
--error ER_NO_REFERENCED_ROW_2
INSERT INTO v2 VALUES (1, 2);

connection default;
GRANT SELECT ON t1 TO user2@localhost;
GRANT SELECT ON t3 TO user2@localhost;
GRANT CREATE VIEW ON wl8910db.* TO user2@localhost;

disconnect con2;
connect (con2, localhost, user2,,wl8910db);

--echo 
--echo 
--echo 
--error ER_NO_REFERENCED_ROW_2
INSERT INTO v2 VALUES (1, 2);

--echo 

--echo 
--echo 

CREATE DEFINER=root@localhost PROCEDURE p3() SQL SECURITY DEFINER
INSERT INTO t2 (fld1, fld2) VALUES (1, 2);

DELIMITER;
--#
-- source: t/foreign_key_binlog.test:12
SET @saved_binlog_format = (SELECT @@global.binlog_format);
--#
-- source: t/foreign_key_binlog.test:14
SET BINLOG_FORMAT='ROW';
--#
-- source: t/foreign_key_binlog.test:19
CREATE TABLE t1 (f1 INT PRIMARY KEY);
--#
-- source: t/foreign_key_binlog.test:20
CREATE TABLE t2 (f1 INT PRIMARY KEY, f2 INT, UNIQUE KEY(f2), FOREIGN KEY (f2) REFERENCES t1(f1) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_binlog.test:21
CREATE TABLE t22 (f1 INT PRIMARY KEY, f2 INT, FOREIGN KEY (f2) REFERENCES t1(f1) ON DELETE SET NULL ON UPDATE SET NULL);
--#
-- source: t/foreign_key_binlog.test:22
CREATE TABLE t3 (f1 INT PRIMARY KEY, f2 INT, UNIQUE KEY(f2), FOREIGN KEY (f2) REFERENCES t2(f2) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_binlog.test:23
CREATE TABLE t4 (f1 INT PRIMARY KEY, f2 INT, FOREIGN KEY (f2) REFERENCES t3(f2) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_binlog.test:25
INSERT INTO t2 VALUES (1, 1),(2, 2),(3, 3);
--#
-- source: t/foreign_key_binlog.test:26
INSERT INTO t22 VALUES (1, 1),(2, 2),(3, 3);
--#
-- source: t/foreign_key_binlog.test:27
INSERT INTO t3 VALUES (1, 1),(2, 2),(3, 3);
--#
-- source: t/foreign_key_binlog.test:28
INSERT INTO t4 VALUES (1, 1),(2, 2),(3, 3);
--#
-- source: t/foreign_key_binlog.test:29
DELETE FROM t1 WHERE f1=2;
--#
-- source: t/foreign_key_binlog.test:30
UPDATE t1 SET f1=5 WHERE f1=3;
--#
-- source: t/foreign_key_binlog.test:36
DELETE FROM t22;
--#
-- source: t/foreign_key_binlog.test:37
DELETE FROM t3;
--#
-- source: t/foreign_key_binlog.test:38
DELETE FROM t4;
--#
-- source: t/foreign_key_binlog.test:39
DROP TABLE t4, t3, t22, t2, t1;
--#
-- source: t/foreign_key_binlog.test:54
SELECT * FROM t2 ORDER BY f1;
--#
-- source: t/foreign_key_binlog.test:55
SELECT * FROM t22 ORDER BY f1;
--#
-- source: t/foreign_key_binlog.test:56
SELECT * FROM t3 ORDER BY f1;
--#
-- source: t/foreign_key_binlog.test:57
SELECT * FROM t4 ORDER BY f1;
--#
-- source: t/foreign_key_binlog.test:61
SET BINLOG_FORMAT='STATEMENT';
--#
-- source: t/foreign_key_binlog.test:78
CREATE TABLE t2 (f1 INT PRIMARY KEY, f2 INT, FOREIGN KEY (f2) REFERENCES t1(f1) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_binlog.test:79
CREATE TABLE t3 (f1 INT PRIMARY KEY, f2 INT, FOREIGN KEY (f2) REFERENCES t1(f1) ON DELETE SET NULL ON UPDATE SET NULL);
--#
-- source: t/foreign_key_binlog.test:81
INSERT INTO t2 VALUES (1, 1),(2, 2),(3, 3), (4, 4), (5, 5);
--#
-- source: t/foreign_key_binlog.test:82
INSERT INTO t3 VALUES (1, 1),(2, 2),(3, 3), (4, 4), (5, 5);
--#
-- source: t/foreign_key_binlog.test:85
UPDATE t1 SET f1=9 WHERE f1=3;
--#
-- source: t/foreign_key_binlog.test:87
DELETE FROM t1 WHERE f1=4;
--#
-- source: t/foreign_key_binlog.test:89
UPDATE t1 SET f1=10 WHERE f1=5;
--#
-- source: t/foreign_key_binlog.test:98
DROP TABLE t3, t2, t1;
--#
-- source: t/foreign_key_binlog.test:124
CREATE TABLE logtable (action VARCHAR(128), oldval INT, newval INT);
--#
-- source: t/foreign_key_cascade.test:10
CALL mtr.add_suppression("Cannot delete/update rows with cascading foreign key constraints that exceed max depth of 15. Please drop excessive foreign constraints and try again");
--#
-- source: t/foreign_key_cascade.test:13
CREATE TABLE t2 (f1 INT UNIQUE KEY,
  FOREIGN KEY (f1) REFERENCES t1 (f1) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_cascade.test:16
CREATE TABLE t3 (f1 INT UNIQUE KEY,
  FOREIGN KEY (f1) REFERENCES t2 (f1) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_cascade.test:18
INSERT INTO t3 VALUES (1), (2);
--#
-- source: t/foreign_key_cascade.test:19
CREATE TABLE t4 (f1 INT UNIQUE KEY,
  FOREIGN KEY (f1) REFERENCES t3 (f1) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_cascade.test:21
INSERT INTO t4 VALUES (1), (2);
--#
-- source: t/foreign_key_cascade.test:22
CREATE TABLE t5 (f1 INT UNIQUE KEY,
  FOREIGN KEY (f1) REFERENCES t4 (f1) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_cascade.test:24
INSERT INTO t5 VALUES (1), (2);
--#
-- source: t/foreign_key_cascade.test:25
CREATE TABLE t6 (f1 INT UNIQUE KEY,
  FOREIGN KEY (f1) REFERENCES t5 (f1) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_cascade.test:27
INSERT INTO t6 VALUES (1), (2);
--#
-- source: t/foreign_key_cascade.test:28
CREATE TABLE t7 (f1 INT UNIQUE KEY,
  FOREIGN KEY (f1) REFERENCES t6 (f1) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_cascade.test:30
INSERT INTO t7 VALUES (1), (2);
--#
-- source: t/foreign_key_cascade.test:31
CREATE TABLE t8 (f1 INT UNIQUE KEY,
  FOREIGN KEY (f1) REFERENCES t7 (f1) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_cascade.test:33
INSERT INTO t8 VALUES (1), (2);
--#
-- source: t/foreign_key_cascade.test:34
CREATE TABLE t9 (f1 INT UNIQUE KEY,
  FOREIGN KEY (f1) REFERENCES t8 (f1) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_cascade.test:36
INSERT INTO t9 VALUES (1), (2);
--#
-- source: t/foreign_key_cascade.test:37
CREATE TABLE t10 (f1 INT UNIQUE KEY,
  FOREIGN KEY (f1) REFERENCES t9 (f1) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_cascade.test:39
INSERT INTO t10 VALUES (1), (2);
--#
-- source: t/foreign_key_cascade.test:40
CREATE TABLE t11 (f1 INT UNIQUE KEY,
  FOREIGN KEY (f1) REFERENCES t10 (f1) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_cascade.test:42
INSERT INTO t11 VALUES (1), (2);
--#
-- source: t/foreign_key_cascade.test:43
CREATE TABLE t12 (f1 INT UNIQUE KEY,
  FOREIGN KEY (f1) REFERENCES t11 (f1) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_cascade.test:45
INSERT INTO t12 VALUES (1), (2);
--#
-- source: t/foreign_key_cascade.test:46
CREATE TABLE t13 (f1 INT UNIQUE KEY,
  FOREIGN KEY (f1) REFERENCES t12 (f1) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_cascade.test:48
INSERT INTO t13 VALUES (1), (2);
--#
-- source: t/foreign_key_cascade.test:49
CREATE TABLE t14 (f1 INT UNIQUE KEY,
  FOREIGN KEY (f1) REFERENCES t13 (f1) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_cascade.test:51
INSERT INTO t14 VALUES (1), (2);
--#
-- source: t/foreign_key_cascade.test:52
CREATE TABLE t15 (f1 INT UNIQUE KEY,
  FOREIGN KEY (f1) REFERENCES t14 (f1) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_cascade.test:54
INSERT INTO t15 VALUES (1), (2);
--#
-- source: t/foreign_key_cascade.test:55
CREATE TABLE t16 (f1 INT UNIQUE KEY,
  FOREIGN KEY (f1) REFERENCES t15 (f1) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_cascade.test:57
INSERT INTO t16 VALUES (1), (2);
--#
-- source: t/foreign_key_cascade.test:58
CREATE TABLE t17 (f1 INT UNIQUE KEY,
  FOREIGN KEY (f1) REFERENCES t16 (f1) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_cascade.test:60
INSERT INTO t17 VALUES (1), (2);
--#
-- source: t/foreign_key_cascade.test:62
UPDATE t1 SET f1=5 where f1=2;
--#
-- source: t/foreign_key_cascade.test:64
DELETE FROM t1 where f1=1;
--#
-- source: t/foreign_key_cascade.test:65
SELECT * from t1 ORDER BY f1;
--#
-- source: t/foreign_key_cascade.test:66
DELETE FROM t16;
--#
-- source: t/foreign_key_cascade.test:70
DROP TABLE t17, t16, t15, t14, t13, t12, t11, t10, t9, t8, t7, t6, t5, t4, t3, t2, t1;
--#
-- source: t/foreign_key_cascade.test:80
drop database if exists test1;
--#
-- source: t/foreign_key_cascade.test:81
create database test1;
--#
-- source: t/foreign_key_cascade.test:85
CREATE TABLE p1 ( c1_p1 INT PRIMARY KEY ) ENGINE = InnoDB;
--#
-- source: t/foreign_key_cascade.test:86
CREATE TABLE q1 ( c1 INT , c2 VARCHAR(10), c3 NUMERIC(4,1) , c4 DATETIME,c5 VARCHAR(20), PRIMARY KEY (c1,c2,c3)) ENGINE = InnoDB;
--#
-- source: t/foreign_key_cascade.test:91
CREATE PROCEDURE create_table(IN i INT,IN max_table_num INT)
BEGIN
  WHILE (i <= max_table_num) DO
    SET @GetName1 = CONCAT('CREATE TABLE p',i, '(c1_p',i,' INT,',' CONSTRAINT FOREIGN KEY (`c1_p',i,'`) REFERENCES p',i-1,'(`c1_p',i-1,'`)', ' ON DELETE SET NULL ON UPDATE SET NULL ) ENGINE = InnoDB;' );
    SET @GetName2 = CONCAT('CREATE TABLE q',i,'(c1 INT , c2 VARCHAR(10), c3 numeric(4,1) , c4 DATETIME,c5 VARCHAR(20),CONSTRAINT FOREIGN  KEY (c1,c2,c3) REFERENCES q',i-1,'(c1,c2,c3) ON DELETE SET NULL ON UPDATE SET NULL , index(c1,c2) ) ENGINE = InnoDB;');
    PREPARE stmt_1 FROM @GetName1;
    EXECUTE stmt_1;
    PREPARE stmt_2 FROM @GetName2;
    EXECUTE stmt_2;
    SET i = i + 1;
  END WHILE;
END|
DELIMITER ;|
SET restrict_fk_on_non_standard_key=OFF;
CALL create_table(2,15);
SET restrict_fk_on_non_standard_key=ON;

DELIMITER;
--#
-- source: t/foreign_key_cascade.test:109
CREATE PROCEDURE insert_table_rows(IN tablename CHAR(10), IN i INT,IN j INT,IN table_type INT)
BEGIN
  WHILE (i <= j) DO
    IF(table_type < 2) THEN
       SET @GetName1 = CONCAT('INSERT INTO ', tableName, ' VALUES (',i,');');
    ELSE
       SET @GetName1 = CONCAT('INSERT INTO ', tableName, ' VALUES (',i,',REPEAT("a",10),',i+0.5,',now(),REPEAT("b",10));');
    END IF;
    PREPARE stmt_3 FROM @GetName1;
    EXECUTE stmt_3;
    SET i = i + 1;
  END WHILE;
END|
DELIMITER ;|

DELIMITER;
--#
-- source: t/foreign_key_cascade.test:125
CREATE PROCEDURE populate_tables(IN i INT,IN max_table_num INT,IN start_row INT , IN end_row INT)
BEGIN
  WHILE (i <= max_table_num) DO
    SET @GetName1 = CONCAT("CALL insert_table_rows ('p", i,"'",",",start_row,",",end_row,",1);");
    SET @GetName2 = CONCAT("CALL insert_table_rows ('q", i,"'",",",start_row,",",end_row,",2);");
    PREPARE stmt5 FROM @GetName1;
    EXECUTE stmt5;
    PREPARE stmt6 FROM @GetName2;
    EXECUTE stmt6;
    SET i = i + 1;
  END WHILE;
END|
DELIMITER ;|
CALL populate_tables(1,15,1,10);

DELIMITER;
--#
-- source: t/foreign_key_cascade.test:141
CREATE PROCEDURE count_nulls_in_p(IN i INT,IN max_table_num INT)
BEGIN
  WHILE (i <= max_table_num) DO
    SET @GetName1 = CONCAT("SELECT COUNT(*) AS 'p",i," NULL count' FROM p",i," WHERE c1_p",i," IS NULL;");
    PREPARE stmt7 FROM @GetName1;
    EXECUTE stmt7;
    SET i = i + 1;
  END WHILE;
END|
DELIMITER ;|

DELIMITER;
--#
-- source: t/foreign_key_cascade.test:153
CREATE PROCEDURE count_nulls_in_q(IN i INT,IN max_table_num INT)
BEGIN
  WHILE (i <= max_table_num) DO
    SET @GetName1 = CONCAT("SELECT COUNT(*) AS 'q",i," NULL count' FROM q",i," WHERE c1 IS NULL OR c2 IS NULL OR c3 IS NULL;");
    PREPARE stmt8 FROM @GetName1;
    EXECUTE stmt8;
    SET i = i + 1;
  END WHILE;
END|
DELIMITER ;|

DELIMITER;
--#
-- source: t/foreign_key_cascade.test:165
CREATE PROCEDURE delete_from_tables(IN i INT,IN min_table_num INT)
BEGIN
  WHILE (i >= min_table_num) DO
    SET @GetName1 = CONCAT("DELETE FROM p",i,";");
    SET @GetName2 = CONCAT("DELETE FROM q",i,";");
    PREPARE stmt9 FROM @GetName1;
    EXECUTE stmt9;
    PREPARE stmt10 FROM @GetName2;
    EXECUTE stmt10;
    SET i = i - 1;
  END WHILE;
END|
DELIMITER ;|

--enable_query_log


SELECT * FROM p1;
SELECT * FROM p15;
CALL count_nulls_in_p(2,14);

UPDATE p1 SET c1_p1 = 55 where c1_p1 = 5;
SELECT * FROM p1;
SELECT * FROM p15 order by c1_p15;
CALL count_nulls_in_p(2,14);

SELECT c1,c2,c3,c5 FROM q1;
SELECT c1,c2,c3,c5 FROM q15;
CALL count_nulls_in_q(2,14);

UPDATE q1 SET c2 = 'bb' where c1 = 7;

SELECT c1,c2,c3,c5 FROM q1;
SELECT c1,c2,c3,c5 FROM q15;
CALL count_nulls_in_q(2,14);


DELETE FROM p1 where c1_p1 = 2;
SELECT * FROM p1;
SELECT * FROM p15 order by c1_p15;
CALL count_nulls_in_p(2,14);

DELETE FROM q1 WHERE c1=3;
SELECT c1,c2,c3,c5 FROM q1;
SELECT c1,c2,c3,c5 FROM q15;
CALL count_nulls_in_q(2,14);

--echo 
--echo 
--echo 
CALL mtr.add_suppression("Cannot delete/update rows with cascading foreign key constraints that exceed max depth of 15. Please drop excessive foreign constraints and try again");

CALL delete_from_tables(15,1);
SET restrict_fk_on_non_standard_key=OFF;
CALL create_table(16,16);
SET restrict_fk_on_non_standard_key=ON;

CALL populate_tables(1,16,1,10);

--error ER_FK_DEPTH_EXCEEDED
UPDATE p1 SET c1_p1 = 55 WHERE c1_p1 = 5;
SELECT * FROM p1;
SELECT * FROM p16;
CALL count_nulls_in_p(2,15);

--error ER_FK_DEPTH_EXCEEDED
UPDATE q1 SET c2 = 'bb' WHERE c1 = 7;
SELECT c1,c2,c3,c5 FROM q1;
SELECT c1,c2,c3,c5 FROM q16;
CALL count_nulls_in_q(2,15);



--error ER_FK_DEPTH_EXCEEDED
DELETE FROM p1 WHERE c1_p1 = 2;
SELECT * FROM p1;
SELECT * FROM p16;
CALL count_nulls_in_p(2,15);

--error ER_FK_DEPTH_EXCEEDED
DELETE FROM q1 WHERE c1 = 9;
SELECT c1,c2,c3,c5 FROM q1;
SELECT c1,c2,c3,c5 FROM q16;
CALL count_nulls_in_q(2,15);


DROP DATABASE test1;
use test;

--echo 
--echo 
--echo 
--echo 
--echo 
CREATE TABLE t1 (f1 INT PRIMARY KEY, f2 INT);
INSERT INTO t1 VALUES (1,1), (2,2), (3,3);
CREATE TABLE t2 (f1 INT PRIMARY KEY, f2 INT);
INSERT INTO t2 VALUES (1,1), (2,2), (3,3);
CREATE TABLE t3 (f1 INT, f2 INT, f3 INT, f4 INT,
  FOREIGN KEY (f1) REFERENCES t1 (f1) ON DELETE CASCADE ON UPDATE CASCADE,
  FOREIGN KEY (f2) REFERENCES t2 (f1) ON DELETE CASCADE ON UPDATE CASCADE);
INSERT INTO t3 VALUES (1,1,1,1);
INSERT INTO t3 VALUES (2,2,2,2);
INSERT INTO t3 VALUES (3,3,3,3);
DELETE FROM t1 WHERE f1=1;
UPDATE t2 set f1=5 where f1=2;
SELECT * FROM t1;
SELECT * FROM t2;
SELECT * FROM t3;
DROP TABLE t1, t2, t3;

--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
CREATE TABLE t1 (f1 INT PRIMARY KEY, f2 INT);
INSERT INTO t1 VALUES (1,1), (2,2);
CREATE TABLE t2 (f1 INT PRIMARY KEY, f2 INT,
  FOREIGN KEY (f1) REFERENCES t1 (f1) ON DELETE CASCADE ON UPDATE CASCADE);
INSERT INTO t2 VALUES (1,1), (2,2);
CREATE TABLE t3 (f1 INT PRIMARY KEY, f2 INT,
  FOREIGN KEY (f1) REFERENCES t2 (f1) ON DELETE CASCADE ON UPDATE CASCADE);
INSERT INTO t3 VALUES (1,1), (2,2);
CREATE TABLE t4 (f1 INT PRIMARY KEY, f2 INT,
  FOREIGN KEY (f1) REFERENCES t3 (f1) ON DELETE RESTRICT ON UPDATE RESTRICT);
INSERT INTO t4 VALUES (1,1), (2,2);

--error ER_ROW_IS_REFERENCED_2
DELETE FROM t1 WHERE f1=1;

--error ER_ROW_IS_REFERENCED_2
UPDATE t1 set f1=3 where f1=2;

SELECT * FROM t1;
SELECT * FROM t4;
DROP TABLE t4, t3, t2, t1;

--echo 
--echo 
--echo 
--echo 
--echo 
CREATE TABLE t1(s1 INT PRIMARY KEY);
CREATE TABLE t2(s1 INT, FOREIGN KEY (s1) REFERENCES t1(s1) ON DELETE CASCADE);
SET restrict_fk_on_non_standard_key=OFF;
CREATE TABLE t3(s1 INT, FOREIGN KEY (s1) REFERENCES t2(s1) ON DELETE SET NULL);
SET restrict_fk_on_non_standard_key=ON;

INSERT INTO t1 VALUES (1),(2),(3);
INSERT INTO t2 VALUES (1),(2),(3);
INSERT INTO t3 VALUES (1),(2),(3);
SELECT * FROM t1;
SELECT * FROM t2;
SELECT * FROM t3;

DELETE FROM t1 WHERE s1=2;
SELECT * FROM t1 ORDER BY s1;
SELECT * FROM t2 ORDER BY s1;
SELECT * FROM t3 ORDER BY s1;

DROP TABLE t3, t2, t1;

--echo 
--echo 
--echo 
--echo 
CREATE TABLE country(countryid INT PRIMARY KEY);
CREATE TABLE state(stateid INT, countryid INT, PRIMARY KEY(stateid),
  FOREIGN KEY (countryid) REFERENCES country(countryid) ON UPDATE CASCADE ON DELETE CASCADE);
CREATE TABLE city(cityid INT, stateid INT, PRIMARY KEY(cityid),
  FOREIGN KEY (stateid) REFERENCES state(stateid) ON UPDATE CASCADE ON DELETE CASCADE);
INSERT INTO country VALUES (1);
INSERT INTO country VALUES (2);
INSERT INTO state VALUES (10, 1);
INSERT INTO state VALUES (20, 2);
INSERT INTO city VALUES (100, 10);
INSERT INTO city VALUES (200, 20);

DELETE FROM country where countryid=2;
SELECT * FROM city;

DROP TABLE city, state, country;

--echo 
--echo 
--echo 
--echo 
CREATE TABLE parent(f1 INT PRIMARY KEY);
CREATE TABLE child (f1 INT, UNIQUE KEY(f1),
FOREIGN KEY(f1) REFERENCES parent(f1) ON UPDATE CASCADE);
CREATE TABLE grandchild (f1 INT, UNIQUE KEY(f1),
FOREIGN KEY(f1) REFERENCES parent(f1) ON UPDATE CASCADE);
INSERT INTO parent (f1) VALUES (1),(2);
INSERT INTO child (f1) VALUES (1),(2);
INSERT INTO grandchild (f1) VALUES (1),(2);
UPDATE parent SET f1=f1+100 WHERE f1=1;
SELECT * FROM parent;
SELECT * FROM child;
SELECT * FROM grandchild;
DROP TABLE parent, child, grandchild;

--echo 
--echo 
--echo 
--echo 
CREATE TABLE parent (idp INT NOT NULL PRIMARY KEY, namep CHAR(20) UNIQUE);

CREATE TABLE child (idc INT NOT NULL PRIMARY KEY, namec CHAR(20),
FOREIGN KEY (namec) REFERENCES parent(namep) ON UPDATE CASCADE);

INSERT INTO parent (idp, namep) VALUE (1,'one'), (2,'two'), (3,'three');
INSERT INTO child (idc, namec) VALUE (1,'one'), (11,'one'), (2,'two'),
  (22,'two'), (3,'three'), (33,'three');

UPDATE parent SET idp = 4,namep = 'four' WHERE idp = 3;

SELECT * FROM parent ORDER BY idp;
SELECT * FROM child ORDER BY idc;

UPDATE parent SET namep = NULL WHERE idp = 4;

SELECT idp, namep, ISNULL(namep) FROM parent ORDER BY idp;
SELECT idc, namec, ISNULL(namec) FROM child ORDER BY idc;

DROP TABLE child;
DROP TABLE parent;

--echo 
--echo 
--echo 
--echo 
--echo 
CREATE TABLE parent(
  id INT AUTO_INCREMENT PRIMARY KEY,
  f1 INT, UNIQUE INDEX (f1));
CREATE TABLE child(
  id INT AUTO_INCREMENT PRIMARY KEY,
  f2 INT NOT NULL,
  FOREIGN KEY (f2) REFERENCES parent(f1) ON UPDATE CASCADE
);

INSERT INTO parent (f1) VALUE (2),(4),(8);
INSERT INTO child (f2) VALUE (2),(4),(8);

--error ER_ROW_IS_REFERENCED_2
UPDATE parent SET f1=NULL WHERE id=1;

DROP TABLE child;
DROP TABLE parent;

--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
CREATE TABLE parent(
  id INT AUTO_INCREMENT PRIMARY KEY,
  p1 INT, p2 INT, p3 INT,
  UNIQUE INDEX (p1,p2,p3));
CREATE TABLE child(
  id INT AUTO_INCREMENT PRIMARY KEY,
  c1 INT, c2 INT NOT NULL, c3 INT,
  FOREIGN KEY (c1,c2,c3) REFERENCES parent(p1,p2,p3) ON UPDATE CASCADE
);

INSERT INTO parent (p1,p2,p3) VALUE (1,2,3),(4,5,6),(7,8,9);
INSERT INTO child  (c1,c2,c3) VALUE (1,2,3),(4,5,6),(7,8,9);
SELECT * FROM parent;
SELECT * FROM child;
UPDATE parent SET p2=42 WHERE id=2;
SELECT * FROM parent;
SELECT * FROM child;
UPDATE parent SET p1=NULL WHERE id=1;
SELECT * FROM parent;
SELECT * FROM child;
--error ER_ROW_IS_REFERENCED_2
UPDATE parent SET p2=NULL WHERE id=3;

DROP TABLE child;
DROP TABLE parent;

--echo 
--echo 
--echo 
--echo 
CREATE TABLE parent (
  idp INT NOT NULL PRIMARY KEY,
  tsp TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP UNIQUE
);

CREATE TABLE child (
  idc INT NOT NULL PRIMARY KEY,
  tsc TIMESTAMP,
  FOREIGN KEY (tsc) REFERENCES parent(tsp) ON UPDATE CASCADE
);

INSERT INTO parent (idp) VALUE (1);
INSERT INTO child (idc, tsc) SELECT * FROM parent;



--error ER_ROW_IS_REFERENCED_2
DELETE FROM parent WHERE idp = 1;

UPDATE parent SET tsp = NULL WHERE idp = 1;

SELECT * FROM parent;
SELECT * FROM child;



UPDATE parent SET tsp = '2025-02-11 11:26:49' WHERE idp = 1;
SELECT * FROM parent;
SELECT * FROM child;

--error ER_NO_REFERENCED_ROW_2
UPDATE child SET tsc = '2025-02-11 11:00:00' WHERE idc = 1;

UPDATE child SET tsc = '2025-02-11 11:26:49' WHERE idc = 1;

DROP TABLE child;
DROP TABLE parent;
--#
-- source: t/foreign_key_debug.test:23
CREATE TABLE t2(a INT PRIMARY KEY);
--#
-- source: t/foreign_key_debug.test:24
CREATE TABLE t3(a INT PRIMARY KEY, b INT, c INT);
--#
-- source: t/foreign_key_debug.test:26
ALTER TABLE t3 ADD FOREIGN KEY (b) REFERENCES t1(a);
--#
-- source: t/foreign_key_debug.test:31
SELECT fk.name FROM mysql.foreign_keys AS fk, mysql.tables AS t
WHERE fk.table_id = t.id AND t.name = 't3';
--#
-- source: t/foreign_key_debug.test:34
ALTER TABLE t3 ADD FOREIGN KEY (c) REFERENCES t1(a);
--#
-- source: t/foreign_key_debug.test:50
ALTER TABLE t3 DROP FOREIGN KEY t3_ibfk_1;
--#
-- source: t/foreign_key_debug.test:69
CREATE TABLE name567890123456789012345678901234567890123456789012345678901234(a INT PRIMARY KEY, b INT);
--#
-- source: t/foreign_key_debug.test:72
ALTER TABLE name567890123456789012345678901234567890123456789012345678901234
ADD FOREIGN KEY(b) REFERENCES t1(a);
--#
-- source: t/foreign_key_debug.test:75
DROP TABLE name567890123456789012345678901234567890123456789012345678901234, t1;
--#
-- source: t/foreign_key_debug.test:86
CREATE TABLE parent(pk INTEGER PRIMARY KEY, j INTEGER,
  UNIQUE KEY my_key (j));
--#
-- source: t/foreign_key_debug.test:88
CREATE TABLE child(pk INTEGER PRIMARY KEY, fk INTEGER,
  FOREIGN KEY (fk) REFERENCES parent(j));
--#
-- source: t/foreign_key_debug.test:90
SELECT unique_constraint_name FROM mysql.foreign_keys
  WHERE referenced_table_name LIKE 'parent';
--#
-- source: t/foreign_key_debug.test:105
SELECT name FROM mysql.indexes
  WHERE table_id = (SELECT id from mysql.tables WHERE name LIKE 'child');
--#
-- source: t/foreign_key_debug.test:131
CREATE TABLE child_copy LIKE child;
--#
-- source: t/foreign_key_debug.test:138
SELECT name FROM mysql.indexes
  WHERE table_id = (SELECT id from mysql.tables WHERE name LIKE 'child_copy');
--#
-- source: t/foreign_key_debug.test:157
SELECT name FROM mysql.indexes
  WHERE table_id = (SELECT id from mysql.tables WHERE name LIKE 'parent');
--#
-- source: t/foreign_key_debug.test:162
CREATE TABLE parent_base(pk INTEGER PRIMARY KEY, j INTEGER,
  UNIQUE KEY my_key (j));
--#
-- source: t/foreign_key_debug.test:164
CREATE TABLE parent LIKE parent_base;
--#
-- source: t/foreign_key_debug.test:171
DROP TABLE child, parent_base, parent;
--#
-- source: t/foreign_key_debug.test:177
CREATE TABLE source(pk INTEGER PRIMARY KEY, j INTEGER);
--#
-- source: t/foreign_key_debug.test:178
INSERT INTO source VALUES (1, 1);
--#
-- source: t/foreign_key_debug.test:180
CREATE TABLE parent(pk INTEGER PRIMARY KEY, j INTEGER,
  UNIQUE KEY my_key(j));
--#
-- source: t/foreign_key_debug.test:182
INSERT INTO parent VALUES (2, 1);
--#
-- source: t/foreign_key_debug.test:234
CREATE TABLE parent(pk INTEGER PRIMARY KEY, j INTEGER,
  UNIQUE KEY parent_key(j));
--#
-- source: t/foreign_key_debug.test:237
CREATE TABLE child(pk INTEGER PRIMARY KEY, k INTEGER, fk INTEGER,
  FOREIGN KEY (fk) REFERENCES parent(j), UNIQUE KEY child_key(k));
--#
-- source: t/foreign_key_debug.test:241
INSERT INTO child VALUES (1, 2, 3);
--#
-- source: t/foreign_key_debug.test:243
CREATE TABLE grandchild(pk INTEGER PRIMARY KEY, fk INTEGER,
  FOREIGN KEY (fk) REFERENCES child(k));
--#
-- source: t/foreign_key_debug.test:247
INSERT INTO grandchild VALUES (1, 2);
--#
-- source: t/foreign_key_debug.test:250
CREATE TABLE orphan_grandchild(pk INTEGER PRIMARY KEY, fk INTEGER,
  FOREIGN KEY (fk) REFERENCES siebling(k));
--#
-- source: t/foreign_key_debug.test:257
SELECT name, unique_constraint_name, referenced_table_schema, referenced_table_name
  FROM mysql.foreign_keys
  WHERE referenced_table_schema LIKE 'test';
--#
-- source: t/foreign_key_debug.test:261
RENAME TABLE child TO siebling;
--#
-- source: t/foreign_key_debug.test:274
INSERT INTO siebling VALUES (1, 2, 3);
--#
-- source: t/foreign_key_debug.test:282
INSERT INTO orphan_grandchild VALUES (1, 2);
--#
-- source: t/foreign_key_debug.test:284
DROP TABLE grandchild;
--#
-- source: t/foreign_key_debug.test:285
DROP TABLE orphan_grandchild;
--#
-- source: t/foreign_key_debug.test:286
DROP TABLE siebling;
--#
-- source: t/foreign_key_debug.test:296
CREATE TABLE child(pk INTEGER PRIMARY KEY, fk INTEGER,
  FOREIGN KEY (fk) REFERENCES parent(j) ON DELETE CASCADE);
--#
-- source: t/foreign_key_debug.test:305
SELECT OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME, COLUMN_NAME,
  LOCK_TYPE FROM performance_schema.metadata_locks
  WHERE OBJECT_NAME LIKE 'child'
  ORDER BY OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME, COLUMN_NAME, LOCK_TYPE;
--#
-- source: t/foreign_key_debug.test:314
INSERT INTO child VALUES (1, 1);
--#
-- source: t/foreign_key_debug.test:322
SELECT LOCK_TYPE FROM performance_schema.metadata_locks
  WHERE OBJECT_NAME LIKE 'child';
--#
-- source: t/foreign_key_debug.test:339
PREPARE stmt FROM 'DELETE FROM parent WHERE pk = ?';
--#
-- source: t/foreign_key_debug.test:341
SELECT COUNT_REPREPARE, COUNT_EXECUTE
  FROM performance_schema.prepared_statements_instances
  WHERE STATEMENT_NAME LIKE 'stmt';
--#
-- source: t/foreign_key_debug.test:345
SET @a= 1;
--#
-- source: t/foreign_key_debug.test:346
EXECUTE stmt USING @a;
--#
-- source: t/foreign_key_debug.test:380
CREATE TABLE parent(pk INTEGER PRIMARY KEY, i INTEGER, j INTEGER,
  UNIQUE KEY parent_i_key(i), UNIQUE KEY parent_j_key(j));
--#
-- source: t/foreign_key_debug.test:383
CREATE TABLE child(pk INTEGER PRIMARY KEY, fk_i INTEGER, fk_j INTEGER,
  FOREIGN KEY (fk_i) REFERENCES parent(i),
  FOREIGN KEY (fk_j) REFERENCES parent(j));
--#
-- source: t/foreign_key_debug.test:387
ALTER TABLE child RENAME TO siebling;
--#
-- source: t/foreign_key_debug.test:395
CREATE TABLE parent(pk INTEGER PRIMARY KEY, i INTEGER,
  UNIQUE KEY parent_key(i));
--#
-- source: t/foreign_key_debug.test:401
RENAME TABLE parent TO mother, mother TO father;
--#
-- source: t/foreign_key_debug.test:408
RENAME TABLE child TO sister, sister TO brother;
--#
-- source: t/foreign_key_debug.test:415
RENAME TABLE father TO mother, brother TO sister, mother TO parent, sister TO child;
--#
-- source: t/foreign_key_debug.test:430
CREATE TABLE child(pk INTEGER PRIMARY KEY, fk_i INTEGER,
  FOREIGN KEY (fk_i) REFERENCES mother(i));
--#
-- source: t/foreign_key_debug.test:468
RENAME TABLE parent TO mother;
--#
-- source: t/foreign_key_debug.test:482
CREATE TABLE self (pk INT PRIMARY KEY, fk INT, FOREIGN KEY(fk) REFERENCES self(pk));
--#
-- source: t/foreign_key_debug.test:487
ALTER TABLE self RENAME TO self2;
--#
-- source: t/foreign_key_debug.test:492
ALTER TABLE self2 RENAME TO self3, ADD COLUMN i INT;
--#
-- source: t/foreign_key_debug.test:497
DROP TABLE self3;
--#
-- source: t/foreign_key_debug.test:508
CREATE TABLE grandchild(pk INTEGER PRIMARY KEY, fk_i INTEGER,
  FOREIGN KEY (fk_i) REFERENCES s1.child(i));
--#
-- source: t/foreign_key_debug.test:513
SELECT name, unique_constraint_name, referenced_table_schema, referenced_table_name
  FROM mysql.foreign_keys
  WHERE referenced_table_schema LIKE 's1';
--#
-- source: t/foreign_key_debug.test:518
CREATE TABLE s1.child(pk INTEGER PRIMARY KEY, i INTEGER, fk_i INTEGER,
  UNIQUE KEY child_i_key(i),
  FOREIGN KEY (fk_i) REFERENCES test.parent(i));
--#
-- source: t/foreign_key_debug.test:551
CREATE TABLE s1.child(pk INTEGER PRIMARY KEY, i INTEGER,
  UNIQUE KEY child_i_key(i));
--#
-- source: t/foreign_key_debug.test:575
CREATE TABLE s1.child(pk INTEGER PRIMARY KEY, fk_i INTEGER);
--#
-- source: t/foreign_key_debug.test:583
ALTER TABLE s1.child ADD FOREIGN KEY (fk_i) REFERENCES test.parent(i);
--#
-- source: t/foreign_key_debug.test:610
SET @@session.debug= '+d,fail_while_invalidating_fk_parents';
--#
-- source: t/foreign_key_debug.test:612
SET @@session.debug= '-d,fail_while_invalidating_fk_parents';
--#
-- source: t/foreign_key_debug.test:619
DROP TABLE siebling, parent;
--#
-- source: t/foreign_key_debug.test:625
CREATE TABLE parent (i INT, j INT, PRIMARY KEY (i), UNIQUE u(i,j));
--#
-- source: t/foreign_key_debug.test:626
CREATE TABLE child (i INT, j INT, FOREIGN KEY (i, j) REFERENCES parent (i, j));
--#
-- source: t/foreign_key_debug.test:631
ALTER TABLE parent RENAME KEY u TO u1;
--#
-- source: t/foreign_key_debug.test:636
DROP TABLE child, parent;
--#
-- source: t/foreign_key_debug.test:638
CREATE TABLE parent (i INT, j INT, k INT, PRIMARY KEY (i), UNIQUE u(j), UNIQUE u1(i,j), UNIQUE u2(i,j,k));
--#
-- source: t/foreign_key_debug.test:639
CREATE TABLE child (i INT, j INT, k INT, FOREIGN KEY (i, j, k) REFERENCES parent (i, j, k));
--#
-- source: t/foreign_key_debug.test:644
ALTER TABLE parent RENAME KEY u2 TO u3;
--#
-- source: t/foreign_key_debug.test:652
CREATE TABLE parent (i INT, j INT,
                     d INT GENERATED ALWAYS AS (i) VIRTUAL,
                     e INT GENERATED ALWAYS AS (j) VIRTUAL,
                     PRIMARY KEY (i), UNIQUE u(i,d), UNIQUE u1(i,j,e));
--#
-- source: t/foreign_key_debug.test:661
ALTER TABLE parent RENAME KEY u1 TO u2;
--#
-- source: t/foreign_key_debug.test:668
CREATE TABLE parent (i INT, a VARCHAR(10), b VARCHAR(10),
                     PRIMARY KEY (i), UNIQUE u(i,a(5)), UNIQUE u1(i,a,b(5)));
--#
-- source: t/foreign_key_debug.test:670
CREATE TABLE child (i INT, a VARCHAR(10), FOREIGN KEY (i, a) REFERENCES parent (i, a));
--#
-- source: t/foreign_key_debug.test:683
CREATE TABLE self (i INT, j INT, i2 INT, j2 INT, PRIMARY KEY (i), UNIQUE u(i,j),
                   FOREIGN KEY (i2, j2) REFERENCES self (i, j));
--#
-- source: t/foreign_key_debug.test:689
ALTER TABLE self RENAME KEY u TO u1;
--#
-- source: t/foreign_key_debug.test:694
DROP TABLE self;
--#
-- source: t/foreign_key_debug.test:696
CREATE TABLE self (i INT, j INT, k INT, i2 INT, j2 INT, k2 INT,
                   PRIMARY KEY (i), UNIQUE u(j), UNIQUE u1(i,j), UNIQUE u2(i,j,k),
                   FOREIGN KEY (i2, j2, k2) REFERENCES self (i, j, k));
--#
-- source: t/foreign_key_debug.test:703
ALTER TABLE self RENAME KEY u2 TO u3;
--#
-- source: t/foreign_key_debug.test:711
CREATE TABLE self (i INT, j INT, i2 INT, j2 INT,
                   d INT GENERATED ALWAYS AS (i) VIRTUAL,
                   e INT GENERATED ALWAYS AS (j) VIRTUAL,
                     PRIMARY KEY (i), UNIQUE u(i,d), UNIQUE u1(i,j,e),
                     FOREIGN KEY (i2, j2) REFERENCES self (i, j));
--#
-- source: t/foreign_key_debug.test:720
ALTER TABLE self RENAME KEY u1 TO u2;
--#
-- source: t/foreign_key_debug.test:727
CREATE TABLE self (i INT, a VARCHAR(10), b VARCHAR(10), i2 INT, a2 VARCHAR(10),
                   PRIMARY KEY (i), UNIQUE u(i,a(5)), UNIQUE u1(i,a,b(5)),
                   FOREIGN KEY (i2, a2) REFERENCES self (i, a));
--#
-- source: t/foreign_key_debug.test:767
SET DEBUG_SYNC="alter_table_inplace_after_lock_downgrade SIGNAL reached WAIT_FOR go";
--#
-- source: t/foreign_key_debug.test:772
SET DEBUG_SYNC="now WAIT_FOR reached";
--#
-- source: t/foreign_key_debug.test:784
SET DEBUG_SYNC="now SIGNAL go";
--#
-- source: t/foreign_key_debug.test:799
SET DEBUG_SYNC="alter_table_copy_after_lock_upgrade SIGNAL reached WAIT_FOR go";
--#
-- source: t/foreign_key_debug.test:806
INSERT INTO parent VALUES (2);
--#
-- source: t/foreign_key_debug.test:821
SET DEBUG_SYNC="RESET";
--#
-- source: t/foreign_key_debug.test:828
SET DEBUG_SYNC="alter_after_copy_table SIGNAL reached WAIT_FOR go";
--#
-- source: t/foreign_key_debug.test:861
CREATE TABLE t1 (p INT PRIMARY KEY);
--#
-- source: t/foreign_key_debug.test:862
CREATE TABLE t2 (c INT, INDEX(c), CONSTRAINT fk_t2_c FOREIGN KEY (c) REFERENCES t1(p) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_debug.test:864
SET DEBUG="+d,force_innodb_fk,fk";
--#
-- source: t/foreign_key_debug.test:865
SHOW VARIABLES LIKE 'innodb_native_foreign_keys';
--#
-- source: t/foreign_key_debug.test:870
UPDATE t2 SET c = 3 where c = 2;
--#
-- source: t/foreign_key_debug.test:871
UPDATE t1 SET p = 4 where p = 3;
--#
-- source: t/foreign_key_debug.test:872
DELETE FROM t1 WHERE p=1;
--#
-- source: t/foreign_key_debug.test:873
SET DEBUG="-d,force_innodb_fk,fk";
--#
-- source: t/foreign_key_debug_myisam.test:35
CREATE TABLE non_atomic_t1(pk INTEGER) ENGINE= MyISAM;
--#
-- source: t/foreign_key_debug_myisam.test:42
RENAME TABLE non_atomic_t1 TO non_atomic_t2, child TO siebling;
--#
-- source: t/foreign_key_debug_myisam.test:56
DROP TABLE non_atomic_t2;
--#
-- source: t/foreign_key_debug_myisam.test:79
CREATE TABLE non_atomic_t1(pk INTEGER) ENGINE= InnoDB;
--#
-- source: t/foreign_key_debug_myisam.test:80
CREATE TABLE non_atomic_t2(pk INTEGER) ENGINE= InnoDB;
--#
-- source: t/foreign_key_debug_myisam.test:88
RENAME TABLE child TO siebling,
 non_atomic_t1 TO non_atomic_t3,
 non_atomic_t3 TO non_atomic_t2;
--#
-- source: t/foreign_key_debug_myisam.test:102
DROP TABLE non_atomic_t1;
--#
-- source: t/foreign_key_debug_myisam.test:126
ALTER TABLE t2 ADD FOREIGN KEY (fk) REFERENCES t1(pk), ENGINE=InnoDB;
--#
-- source: t/foreign_key_fkc.test:3
CREATE TABLE parent(id INT PRIMARY KEY, value INT);
--#
-- source: t/foreign_key_fkc.test:4
CREATE TABLE child(id INT PRIMARY KEY, pid INT,
FOREIGN KEY (pid) REFERENCES parent(id) ON UPDATE CASCADE ON DELETE CASCADE);
--#
-- source: t/foreign_key_fkc.test:7
INSERT INTO parent VALUES (1, 100), (2, 200), (3, 300);
--#
-- source: t/foreign_key_fkc.test:8
INSERT INTO child  VALUES (10, 1), (11, 2);
--#
-- source: t/foreign_key_fkc.test:12
INSERT INTO child VALUES (12, 999);
--#
-- source: t/foreign_key_fkc.test:15
SET SESSION foreign_key_checks = 0;
--#
-- source: t/foreign_key_fkc.test:19
SELECT * FROM child ORDER BY id;
--#
-- source: t/foreign_key_fkc.test:22
UPDATE child SET pid = 888 WHERE id = 12;
--#
-- source: t/foreign_key_fkc.test:23
SELECT * FROM child WHERE id=12;
--#
-- source: t/foreign_key_fkc.test:26
DELETE FROM parent WHERE id = 1;
--#
-- source: t/foreign_key_fkc.test:27
SELECT * FROM parent ORDER BY id;
--#
-- source: t/foreign_key_fkc.test:31
UPDATE parent SET id = 200 WHERE id = 2;
--#
-- source: t/foreign_key_fkc.test:34
SELECT * FROM child WHERE id=11;
--#
-- source: t/foreign_key_fkc.test:37
SET SESSION foreign_key_checks = 1;
--#
-- source: t/foreign_key_fkc.test:41
INSERT INTO child VALUES (13, 777);
--#
-- source: t/foreign_key_fkc.test:44
UPDATE child SET pid = 777 WHERE id = 12;
--#
-- source: t/foreign_key_fkc.test:47
INSERT INTO child VALUES (20, 3);
--#
-- source: t/foreign_key_fkc.test:48
DELETE FROM parent WHERE id = 3;
--#
-- source: t/foreign_key_locks_cascade.test:7
SET SESSION innodb_lock_wait_timeout = 1;
--#
-- source: t/foreign_key_myisam.test:9
create table t1 (
        a int not null references t2,
        b int not null references t2 (c),
        primary key (a,b),
        foreign key (a) references t3 match full,
        foreign key (a) references t3 match partial,
        foreign key (a,b) references t3 (c,d) on delete no action
          on update no action,
        foreign key (a,b) references t3 (c,d) on update cascade,
        foreign key (a,b) references t3 (c,d) on delete set default,
        foreign key (a,b) references t3 (c,d) on update set null) engine=myisam;
--#
-- source: t/foreign_key_myisam.test:22
create table t1 (
        a int not null,
        b int not null references t2 (c),
        primary key (a,b),
        foreign key (a,b) references t3 (c,d) on delete no action
          on update no action,
        foreign key (a,b) references t3 (c,d) on update cascade,
        foreign key (a,b) references t3 (c,d) on delete set default,
        foreign key (a,b) references t3 (c,d) on update set null) engine=myisam;
--#
-- source: t/foreign_key_myisam.test:32
create index a on t1 (a);
--#
-- source: t/foreign_key_myisam.test:33
create unique index a_b on t1 (a,b);
--#
-- source: t/foreign_key_myisam.test:46
CREATE TABLE bad_parent (pk INT PRIMARY KEY) ENGINE=MyISAM;
--#
-- source: t/foreign_key_myisam.test:48
CREATE TABLE child (fk INT, FOREIGN KEY (fk) REFERENCES bad_parent(pk)) ENGINE=InnoDB;
--#
-- source: t/foreign_key_myisam.test:50
CREATE TABLE child (fk INT) ENGINE=InnoDB;
--#
-- source: t/foreign_key_myisam.test:52
ALTER TABLE child ADD FOREIGN KEY (fk) REFERENCES bad_parent(pk);
--#
-- source: t/foreign_key_myisam.test:58
SET FOREIGN_KEY_CHECKS = 0;
--#
-- source: t/foreign_key_myisam.test:61
CREATE TABLE child (fk INT, FOREIGN KEY (fk) REFERENCES bad_parent(pk));
--#
-- source: t/foreign_key_myisam.test:62
SET FOREIGN_KEY_CHECKS = 1;
--#
-- source: t/foreign_key_myisam.test:64
DROP TABLE bad_parent;
--#
-- source: t/foreign_key_myisam.test:70
CREATE TABLE parent (pk INT PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: t/foreign_key_myisam.test:71
CREATE TABLE child (fk INT, FOREIGN KEY (fk) REFERENCES parent(pk)) ENGINE=InnoDB;
--#
-- source: t/foreign_key_myisam.test:73
ALTER TABLE child ENGINE=MyISAM;
--#
-- source: t/foreign_key_myisam.test:75
ALTER TABLE parent ENGINE=MyISAM;
--#
-- source: t/foreign_key_myisam.test:86
ALTER TABLE bad_parent DROP COLUMN pk, ADD COLUMN i INT;
--#
-- source: t/foreign_key_myisam.test:100
CREATE TABLE child (fk CHAR(10), FOREIGN KEY (fk) REFERENCES parent(pk)) ENGINE=InnoDB;
--#
-- source: t/foreign_key_myisam.test:103
CREATE TABLE parent0 (pk INT PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: t/foreign_key_myisam.test:105
ALTER TABLE parent0 RENAME TO parent;
--#
-- source: t/foreign_key_myisam.test:107
ALTER TABLE parent0 RENAME TO parent, ADD COLUMN j INT;
--#
-- source: t/foreign_key_myisam.test:109
RENAME TABLE parent0 TO parent;
--#
-- source: t/foreign_key_myisam.test:111
CREATE TABLE parent (pk INT PRIMARY KEY) ENGINE=MyISAM;
--#
-- source: t/foreign_key_myisam.test:112
ALTER TABLE parent ENGINE=InnoDB;
--#
-- source: t/foreign_key_myisam.test:127
SET restrict_fk_on_non_standard_key = OFF;
--#
-- source: t/foreign_key_myisam.test:128
CREATE TABLE child (fk INT, FOREIGN KEY(fk) REFERENCES parent (pk)) ENGINE=InnoDB;
--#
-- source: t/foreign_key_myisam.test:129
CREATE TABLE parent (pk INT) ENGINE=MyISAM;
--#
-- source: t/foreign_key_myisam.test:133
CREATE TABLE parent (a INT) ENGINE=MyISAM;
--#
-- source: t/foreign_key_myisam.test:137
CREATE TABLE parent (pk BIGINT PRIMARY KEY) ENGINE=MyISAM;
--#
-- source: t/foreign_key_myisam.test:145
CREATE TABLE parent0 (pk INT) ENGINE=MyISAM;
--#
-- source: t/foreign_key_myisam.test:147
ALTER TABLE parent0 ENGINE=InnoDB, RENAME TO parent;
--#
-- source: t/foreign_key_myisam.test:148
DROP TABLE parent0;
--#
-- source: t/foreign_key_myisam.test:158
ALTER TABLE parent ENGINE=InnoDB, RENAME TO parent0;
--#
-- source: t/foreign_key_myisam.test:160
SET restrict_fk_on_non_standard_key = ON;
--#
-- source: t/foreign_key_myisam.test:165
CREATE TABLE parent (pk INT, UNIQUE u(pk)) ENGINE=MyISAM;
--#
-- source: t/foreign_key_myisam.test:166
SELECT referenced_table_name, unique_constraint_name FROM
  information_schema.referential_constraints WHERE table_name = 'child';
--#
-- source: t/foreign_key_myisam.test:195
LOCK TABLES child READ, parent WRITE;
--#
-- source: t/foreign_key_myisam.test:215
CREATE TABLE child (fk1 INT, b INT, CONSTRAINT c FOREIGN KEY (fk1) REFERENCES parent (pk));
--#
-- source: t/foreign_key_myisam.test:216
CREATE TABLE myisam_table (fk INT) ENGINE=MyISAM;
--#
-- source: t/foreign_key_myisam.test:217
ALTER TABLE myisam_table DROP FOREIGN KEY no_such_fk;
--#
-- source: t/foreign_key_myisam.test:218
ALTER TABLE myisam_table DROP FOREIGN KEY c;
--#
-- source: t/foreign_key_rpl_upgrade.test:32
SELECT table_name, rows_updated FROM sys.schema_table_statistics
  WHERE table_schema='test' ORDER BY table_name;
--#
-- source: t/foreign_key_sql.test:7
CREATE TABLE referenced(id1 INT PRIMARY KEY, id2 INT);
--#
-- source: t/foreign_key_sql.test:8
CREATE TABLE referencing(idd1 INT, idd2 INT, FOREIGN KEY (idd1) REFERENCES referenced(id1));
--#
-- source: t/foreign_key_sql.test:9
INSERT INTO referenced VALUES (10, 10);
--#
-- source: t/foreign_key_sql.test:11
INSERT INTO referencing VALUES (1, 1);
--#
-- source: t/foreign_key_sql.test:13
INSERT INTO referencing VALUES (1, 10);
--#
-- source: t/foreign_key_sql.test:14
INSERT INTO referencing VALUES (10, 1);
--#
-- source: t/foreign_key_sql.test:15
INSERT INTO referencing VALUES (10, 10);
--#
-- source: t/foreign_key_sql.test:16
DROP TABLE referencing, referenced;
--#
-- source: t/foreign_key_sql.test:23
CREATE TABLE referenced(id1 INT, id2 VARCHAR(20), id3 INT, UNIQUE KEY(id1), unique key(id2), unique key(id3)) engine=innodb;
--#
-- source: t/foreign_key_sql.test:24
CREATE TABLE referencing(idd1 INT, idd2 VARCHAR(20), FOREIGN KEY(idd2) REFERENCES referenced(id2));
--#
-- source: t/foreign_key_sql.test:25
INSERT INTO referenced VALUES (1, 'SomeValue', 10);
--#
-- source: t/foreign_key_sql.test:27
INSERT INTO referencing VALUES (1, 'NoValue') ;
--#
-- source: t/foreign_key_sql.test:28
INSERT INTO referencing VALUES (5, 'SomeValue');
--#
-- source: t/foreign_key_sql.test:36
CREATE TABLE referenced1(id11 INT, UNIQUE KEY(id11)) engine=innodb;
--#
-- source: t/foreign_key_sql.test:37
CREATE TABLE referenced2(id12 INT, UNIQUE KEY(id12)) engine=innodb;
--#
-- source: t/foreign_key_sql.test:38
CREATE TABLE referenced3(id13 INT, UNIQUE KEY(id13)) engine=innodb;
--#
-- source: t/foreign_key_sql.test:39
CREATE TABLE referencing(idd1 INT, idd2 INT, idd3 INT,
  FOREIGN KEY(idd1) REFERENCES referenced1(id11),
  FOREIGN KEY(idd2) REFERENCES referenced2(id12),
  FOREIGN KEY(idd3) REFERENCES referenced3(id13));
--#
-- source: t/foreign_key_sql.test:44
insert INTO referenced1 VALUES (1);
--#
-- source: t/foreign_key_sql.test:45
insert INTO referenced2 VALUES (2);
--#
-- source: t/foreign_key_sql.test:46
insert INTO referenced3 VALUES (3);
--#
-- source: t/foreign_key_sql.test:49
insert INTO referencing VALUES (1,1,1);
--#
-- source: t/foreign_key_sql.test:50
insert INTO referencing VALUES (1,2,3);
--#
-- source: t/foreign_key_sql.test:52
insert INTO referencing VALUES (1,2,1);
--#
-- source: t/foreign_key_sql.test:53
DROP TABLE referencing, referenced1, referenced2, referenced3;
--#
-- source: t/foreign_key_sql.test:60
CREATE TABLE t1(f1 INT PRIMARY KEY);
--#
-- source: t/foreign_key_sql.test:61
CREATE TABLE t2(f1 INT PRIMARY KEY);
--#
-- source: t/foreign_key_sql.test:62
CREATE TABLE t3(f1 INT PRIMARY KEY, FOREIGN KEY (f1) REFERENCES t1(f1), FOREIGN KEY(f1) REFERENCES t2(f1));
--#
-- source: t/foreign_key_sql.test:64
INSERT INTO t1 VALUES (2);
--#
-- source: t/foreign_key_sql.test:65
INSERT INTO t2 VALUES (1);
--#
-- source: t/foreign_key_sql.test:66
INSERT INTO t2 VALUES (3);
--#
-- source: t/foreign_key_sql.test:69
INSERT INTO t3 VALUES (2);
--#
-- source: t/foreign_key_sql.test:71
INSERT INTO t3 VALUES (3);
--#
-- source: t/foreign_key_sql.test:79
CREATE TABLE t1 (f1 INT PRIMARY KEY, f2 CHAR(6)) ENGINE=InnoDB;
--#
-- source: t/foreign_key_sql.test:80
CREATE TABLE t2 (f1 INT AUTO_INCREMENT, f2 INT, FOREIGN KEY(f1) REFERENCES t1(f1) ON DELETE CASCADE) ENGINE=InnoDB;
--#
-- source: t/foreign_key_sql.test:81
INSERT INTO t1 VALUES (1, 'one'), (2, 'two'), (3, 'three');
--#
-- source: t/foreign_key_sql.test:82
INSERT INTO t2 VALUES (NULL, 1);
--#
-- source: t/foreign_key_sql.test:83
SELECT LAST_INSERT_ID();
--#
-- source: t/foreign_key_sql.test:84
INSERT INTO t2 VALUES (2, 2);
--#
-- source: t/foreign_key_sql.test:85
INSERT INTO t2 VALUES (NULL, 3);
--#
-- source: t/foreign_key_sql.test:97
INSERT INTO referenced VALUES (20, 20);
--#
-- source: t/foreign_key_sql.test:99
UPDATE referencing set idd2 = 30 WHERE idd2 = 10;
--#
-- source: t/foreign_key_sql.test:101
UPDATE referencing set idd1 = 30 WHERE idd1 = 10;
--#
-- source: t/foreign_key_sql.test:102
UPDATE referencing set idd1 = 20 WHERE idd1 = 10;
--#
-- source: t/foreign_key_sql.test:103
SELECT * FROM referencing;
--#
-- source: t/foreign_key_sql.test:113
CREATE TABLE referencing(idd1 INT, idd2 INT, FOREIGN KEY (idd1) REFERENCES referenced(id1) ON DELETE RESTRICT);
--#
-- source: t/foreign_key_sql.test:117
DELETE FROM referenced WHERE id1 = 20;
--#
-- source: t/foreign_key_sql.test:119
DELETE FROM referenced WHERE id1 = 10;
--#
-- source: t/foreign_key_sql.test:123
CREATE TABLE referenced(id1 INT, id2 INT, UNIQUE KEY(id1));
--#
-- source: t/foreign_key_sql.test:124
CREATE TABLE referencing(idd1 INT, idd2 INT, UNIQUE KEY(idd1, idd2), 
  FOREIGN KEY (idd1) REFERENCES referenced(id1) ON DELETE NO ACTION);
--#
-- source: t/foreign_key_sql.test:142
CREATE TABLE referencing(idd1 INT, idd2 INT, FOREIGN KEY (idd1) REFERENCES referenced(id1) ON UPDATE RESTRICT);
--#
-- source: t/foreign_key_sql.test:145
INSERT INTO referenced VALUES (30, 30);
--#
-- source: t/foreign_key_sql.test:147
INSERT INTO referencing VALUES (20, 20);
--#
-- source: t/foreign_key_sql.test:148
UPDATE referenced set id2 = 40 WHERE id2 = 30;
--#
-- source: t/foreign_key_sql.test:149
UPDATE referenced set id1 = 40 WHERE id1 = 30;
--#
-- source: t/foreign_key_sql.test:151
UPDATE referenced set id1 = 20 WHERE id1 = 10;
--#
-- source: t/foreign_key_sql.test:152
SELECT * from referenced;
--#
-- source: t/foreign_key_sql.test:153
SELECT * from referencing;
--#
-- source: t/foreign_key_sql.test:162
CREATE TABLE referencing(idd1 INT, idd2 INT, FOREIGN KEY (idd1) REFERENCES referenced(id1) ON DELETE CASCADE);
--#
-- source: t/foreign_key_sql.test:167
INSERT INTO referencing VALUES (10, 20);
--#
-- source: t/foreign_key_sql.test:168
INSERT INTO referencing VALUES (20, 10);
--#
-- source: t/foreign_key_sql.test:170
DELETE FROM referenced WHERE id1 = 30;
--#
-- source: t/foreign_key_sql.test:173
SELECT * FROM referenced;
--#
-- source: t/foreign_key_sql.test:174
SELECT table_name, rows_updated, rows_deleted FROM sys.schema_table_statistics
  WHERE table_schema='test' ORDER BY table_name;
--#
-- source: t/foreign_key_sql.test:176
SELECT table_name, rows_updated, rows_deleted FROM sys.schema_index_statistics
  WHERE table_schema='test' ORDER BY table_name;
--#
-- source: t/foreign_key_sql.test:186
CREATE TABLE referencing(idd1 INT, idd2 INT, FOREIGN KEY (idd1) REFERENCES referenced(id1) ON DELETE SET NULL);
--#
-- source: t/foreign_key_sql.test:210
CREATE TABLE referencing(idd1 INT, idd2 INT, FOREIGN KEY (idd1) REFERENCES referenced(id1) ON UPDATE CASCADE);
--#
-- source: t/foreign_key_sql.test:216
INSERT INTO referencing VALUES (30, 30);
--#
-- source: t/foreign_key_sql.test:234
CREATE TABLE referencing(idd1 INT, idd2 INT, FOREIGN KEY (idd1) REFERENCES referenced(id1) ON UPDATE SET NULL);
--#
-- source: t/foreign_key_sql.test:253
CREATE TABLE parent(fname CHAR(64), lname CHAR(64), fullname VARCHAR(128)
GENERATED ALWAYS AS (CONCAT(fname, ' ', lname))STORED);
--#
-- source: t/foreign_key_sql.test:255
CREATE UNIQUE INDEX parentidx_fullname ON parent(fullname);
--#
-- source: t/foreign_key_sql.test:256
CREATE TABLE child(fullname CHAR(128) REFERENCES parent(fullname) ON UPDATE CASCADE);
--#
-- source: t/foreign_key_sql.test:257
INSERT INTO parent (fname, lname) VALUES ('fname', 'lname');
--#
-- source: t/foreign_key_sql.test:258
INSERT INTO child (fullname) VALUES ('fname lname');
--#
-- source: t/foreign_key_sql.test:260
UPDATE parent SET fname='newname' WHERE fname='fname';
--#
-- source: t/foreign_key_sql.test:263
DROP TABLE parent, child;
--#
-- source: t/foreign_key_sql.test:266
CREATE TABLE parent(fname CHAR(64), lname CHAR(64), fullname VARCHAR(128)
GENERATED ALWAYS AS (CONCAT(fname, ' ', lname)) STORED, UNIQUE(fname));
--#
-- source: t/foreign_key_sql.test:268
CREATE TABLE child(fname CHAR(128) REFERENCES parent(fname) ON UPDATE CASCADE);
--#
-- source: t/foreign_key_sql.test:270
INSERT INTO child (fname) VALUES ('fname');
--#
-- source: t/foreign_key_sql.test:277
CREATE TABLE parent(fname VARCHAR(64) PRIMARY KEY);
--#
-- source: t/foreign_key_sql.test:278
CREATE TABLE child (fname VARCHAR(64) REFERENCES parent(fname) ON UPDATE CASCADE, lname CHAR(64),
fullname VARCHAR(128) GENERATED ALWAYS AS (CONCAT(fname, ' ', lname)) VIRTUAL);
--#
-- source: t/foreign_key_sql.test:280
INSERT INTO parent (fname) VALUES ('fname');
--#
-- source: t/foreign_key_sql.test:281
INSERT INTO child (fname, lname) VALUES ('fname', 'lname');
--#
-- source: t/foreign_key_sql.test:288
CREATE TABLE author (author_id INT, author_gcol INT AS (author_id*2) STORED, PRIMARY KEY(author_gcol),
first_name VARCHAR(50) NOT NULL, last_name VARCHAR(50) NOT NULL);
--#
-- source: t/foreign_key_sql.test:290
INSERT INTO author(author_id, first_name, last_name) VALUES('1', 'Jules', 'Verne');
--#
-- source: t/foreign_key_sql.test:291
INSERT INTO author(author_id, first_name, last_name) VALUES('3', 'Sidney', 'Sheldon');
--#
-- source: t/foreign_key_sql.test:293
CREATE TABLE book (book_id INT PRIMARY KEY AUTO_INCREMENT, title VARCHAR(200) NOT NULL, pub_year INT,
author_id INT, FOREIGN KEY (author_id) REFERENCES author(author_gcol) ON UPDATE CASCADE);
--#
-- source: t/foreign_key_sql.test:295
INSERT INTO book VALUES('1', 'Master of the Game', 1982, 6);
--#
-- source: t/foreign_key_sql.test:297
UPDATE author SET author_id = 4 WHERE author_id = 3;
--#
-- source: t/foreign_key_sql.test:299
SELECT * FROM author;
--#
-- source: t/foreign_key_sql.test:300
SELECT * FROM book;
--#
-- source: t/foreign_key_sql.test:301
DROP TABLE author, book;
--#
-- source: t/foreign_key_sql.test:309
CREATE TABLE referenced(id1 INT, id2 INT, id3 INT, UNIQUE KEY(id1, id2), UNIQUE KEY(id2, id3), UNIQUE KEY(id1, id3));
--#
-- source: t/foreign_key_sql.test:310
CREATE TABLE referencing(idd1 INT, idd2 INT, FOREIGN KEY (idd1, idd2) REFERENCES referenced(id1, id2));
--#
-- source: t/foreign_key_sql.test:311
INSERT INTO referenced VALUES (10, 20, 30);
--#
-- source: t/foreign_key_sql.test:316
INSERT INTO referencing VALUES (10, 30);
--#
-- source: t/foreign_key_sql.test:324
CREATE TABLE t2 (f1 int not null, f2 varchar(10), f3 char(4), f4 BINARY(3),
f5 VARBINARY(2), f6 INT,CONSTRAINT t2_t1_fk FOREIGN KEY (f1,f2,f3,f4,f5,f6)
REFERENCES t1(f1,f2,f3,f4,f5,f6) ON UPDATE CASCADE ON DELETE CASCADE)
ENGINE=InnoDB;
--#
-- source: t/foreign_key_sql.test:329
INSERT INTO t1 VALUES (1, 'aa', 'bb', 0x123456, 0x55, -1),
(2, 'cc', 'dd  ', 0x123400, 0x55, -2),(3, 'ee', 'f', 0x123456, 0x55, -2);
--#
-- source: t/foreign_key_sql.test:331
INSERT INTO t2 VALUES (1, 'aa', 'bb', 0x123456, 0x55, -1),
(2, 'cc', 'dd', 0x1234, 0x55, -2),(3, 'ee', 'f   ', 0x123456, 0x55, -2);
--#
-- source: t/foreign_key_sql.test:335
SELECT * FROM t2 order by f1,f2,f3,f4,f5,f6;
--#
-- source: t/foreign_key_sql.test:337
UPDATE t1 SET f2='modified' WHERE f6=-2;
--#
-- source: t/foreign_key_sql.test:341
DELETE FROM t1 WHERE f1 = 1;
--#
-- source: t/foreign_key_sql.test:345
INSERT INTO t2 VALUES (2, 'cc', 'dd', 0x1234, 0x55, -2);
--#
-- source: t/foreign_key_sql.test:347
ALTER TABLE t2 DROP CONSTRAINT t2_t1_fk;
--#
-- source: t/foreign_key_sql.test:348
ALTER TABLE t2 ADD CONSTRAINT t2_t1_fk FOREIGN KEY (f1,f2,f3,f4,f5,f6)
REFERENCES t1(f1,f2,f3,f4,f5,f6);
--#
-- source: t/foreign_key_sql.test:365
CREATE TABLE referenced(id1 INT UNIQUE KEY, id2 INT);
--#
-- source: t/foreign_key_sql.test:376
CREATE TABLE referencing(idd1 INT UNIQUE, idd2 INT, FOREIGN KEY (idd1) REFERENCES referenced(id1));
--#
-- source: t/foreign_key_sql.test:380
UPDATE referenced SET id1 = 100 WHERE id1 = 10;
--#
-- source: t/foreign_key_sql.test:389
CREATE TABLE referenced(id1 INT, id2 INT, KEY(id1));
--#
-- source: t/foreign_key_sql.test:394
INSERT INTO referenced VALUES (40, 40);
--#
-- source: t/foreign_key_sql.test:399
UPDATE referencing SET idd1 = 40 where idd2 = 1;
--#
-- source: t/foreign_key_sql.test:421
CREATE TABLE referenced(id1 INT, id2 INT, KEY(id1, id2));
--#
-- source: t/foreign_key_sql.test:431
UPDATE referencing SET idd1 = 40 where idd1 = 10;
--#
-- source: t/foreign_key_sql.test:438
CREATE TABLE referencing(idd1 INT, idd2 INT, UNIQUE(idd1, idd2),
FOREIGN KEY (idd1) REFERENCES referenced(id1));
--#
-- source: t/foreign_key_sql.test:458
CREATE TABLE referenced(id1 INT, id2 INT, UNIQUE KEY(id1, id2));
--#
-- source: t/foreign_key_sql.test:462
INSERT INTO referenced VALUES (15, 15);
--#
-- source: t/foreign_key_sql.test:464
INSERT INTO referenced VALUES (30, 35);
--#
-- source: t/foreign_key_sql.test:467
INSERT INTO referencing VALUES (15, 15);
--#
-- source: t/foreign_key_sql.test:473
INSERT INTO referencing VALUES (NULL, 20);
--#
-- source: t/foreign_key_sql.test:474
INSERT INTO referencing VALUES (20, NULL);
--#
-- source: t/foreign_key_sql.test:475
UPDATE referencing SET idd1 = NULL, idd2=50  where idd1 = 10;
--#
-- source: t/foreign_key_sql.test:476
UPDATE referencing SET idd1 = 150, idd2=NULL  where idd1 = 15;
--#
-- source: t/foreign_key_sql.test:478
UPDATE referencing SET idd1 = 40,  idd2=50  where idd1 = 30;
--#
-- source: t/foreign_key_sql.test:479
SELECT * FROM referencing ORDER BY idd1, idd2;
--#
-- source: t/foreign_key_sql.test:480
INSERT INTO referencing VALUES (30, 35);
--#
-- source: t/foreign_key_sql.test:481
DELETE FROM referenced where id1=30 and id2=NULL;
--#
-- source: t/foreign_key_sql.test:493
CREATE TABLE author (author_id INT, first_name VARCHAR(50), last_name VARCHAR(50), UNIQUE KEY(author_id, first_name));
--#
-- source: t/foreign_key_sql.test:494
INSERT INTO author(author_id, first_name, last_name) VALUES('1', NULL, 'Verne');
--#
-- source: t/foreign_key_sql.test:495
INSERT INTO author(author_id, first_name, last_name) VALUES('3', NULL, 'Sheldon');
--#
-- source: t/foreign_key_sql.test:497
CREATE TABLE book (book_id INT PRIMARY KEY AUTO_INCREMENT, title VARCHAR(200) NOT NULL, pub_year INT, author_id INT, first_name VARCHAR(50),
FOREIGN KEY (author_id, first_name) REFERENCES author(author_id, first_name) ON DELETE RESTRICT ON UPDATE RESTRICT);
--#
-- source: t/foreign_key_sql.test:499
INSERT INTO book VALUES('1', 'Master of the Game', 1982, 3, NULL);
--#
-- source: t/foreign_key_sql.test:501
UPDATE author SET author_id = 4 where author_id = 3;
--#
-- source: t/foreign_key_sql.test:513
CREATE TABLE book ( book_id INT PRIMARY KEY AUTO_INCREMENT, title VARCHAR(200) NOT NULL, pub_year INT, author_id INT, first_name VARCHAR(50),
FOREIGN KEY (author_id, first_name) REFERENCES author(author_id, first_name) ON DELETE RESTRICT ON UPDATE RESTRICT);
--#
-- source: t/foreign_key_sql.test:517
DELETE FROM author WHERE author_id = 3;
--#
-- source: t/foreign_key_sql.test:529
CREATE TABLE book (book_id INT PRIMARY KEY AUTO_INCREMENT, title VARCHAR(200) NOT NULL, pub_year INT, author_id INT, first_name VARCHAR(50),
FOREIGN KEY (author_id, first_name) REFERENCES author(author_id, first_name) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_sql.test:561
CREATE TABLE book (book_id INT PRIMARY KEY AUTO_INCREMENT, title VARCHAR(200) NOT NULL, pub_year INT, author_id INT, first_name VARCHAR(50),
FOREIGN KEY (author_id, first_name) REFERENCES author(author_id, first_name) ON DELETE SET NULL ON UPDATE SET NULL);
--#
-- source: t/foreign_key_sql.test:593
CREATE TABLE t1(f1 INT PRIMARY KEY, f2 INT);
--#
-- source: t/foreign_key_sql.test:594
CREATE TABLE t2(f1 INT PRIMARY KEY, f2 INT, FOREIGN KEY (f2) REFERENCES t1(f1) ON UPDATE CASCADE ON DELETE CASCADE);
--#
-- source: t/foreign_key_sql.test:595
REPLACE INTO t1 VALUES (1, 1);
--#
-- source: t/foreign_key_sql.test:596
REPLACE INTO t1 VALUES (2, 2);
--#
-- source: t/foreign_key_sql.test:597
REPLACE INTO t2 VALUES (1, 1);
--#
-- source: t/foreign_key_sql.test:599
REPLACE INTO t2 VALUES (1, 5);
--#
-- source: t/foreign_key_sql.test:600
REPLACE INTO t2 VALUES (1, 2);
--#
-- source: t/foreign_key_sql.test:601
REPLACE INTO t1 VALUES (1, 10);
--#
-- source: t/foreign_key_sql.test:602
SELECT * FROM t1 order by f1;
--#
-- source: t/foreign_key_sql.test:603
SELECT * FROM t2 order by f1;
--#
-- source: t/foreign_key_sql.test:607
CREATE TABLE t1(f1 INT PRIMARY KEY, f2 INT, UNIQUE(f2));
--#
-- source: t/foreign_key_sql.test:608
CREATE TABLE t2(f1 INT PRIMARY KEY, f2 INT, FOREIGN KEY (f2) REFERENCES t1(f2) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_sql.test:613
REPLACE INTO t1 VALUES (1, 5);
--#
-- source: t/foreign_key_sql.test:626
CREATE TABLE t2(f1 INT PRIMARY KEY, f2 INT, FOREIGN KEY (f2) REFERENCES t1(f1) ON UPDATE CASCADE);
--#
-- source: t/foreign_key_sql.test:628
INSERT INTO t1 VALUES (2, 2);
--#
-- source: t/foreign_key_sql.test:629
INSERT INTO t2 VALUES (1, 1);
--#
-- source: t/foreign_key_sql.test:631
INSERT INTO t2 values (1, 1) ON DUPLICATE KEY UPDATE f2=5;
--#
-- source: t/foreign_key_sql.test:632
INSERT INTO t2 values (1, 1) ON DUPLICATE KEY UPDATE f2=2;
--#
-- source: t/foreign_key_sql.test:643
INSERT INTO t1 values (1, 1) ON DUPLICATE KEY UPDATE f2=5;
--#
-- source: t/foreign_key_sql.test:653
CREATE TABLE parent (id INT PRIMARY KEY, val INT);
--#
-- source: t/foreign_key_sql.test:654
CREATE TABLE child (id INT PRIMARY KEY, pid INT,
FOREIGN KEY (pid) REFERENCES parent(id) ON UPDATE CASCADE ON DELETE CASCADE);
--#
-- source: t/foreign_key_sql.test:659
CREATE TABLE backup_parent AS SELECT * FROM parent;
--#
-- source: t/foreign_key_sql.test:660
CREATE TABLE backup_child  AS SELECT * FROM child;
--#
-- source: t/foreign_key_sql.test:661
SELECT * FROM backup_parent ORDER BY id;
--#
-- source: t/foreign_key_sql.test:662
SELECT * FROM backup_child  ORDER BY id;
--#
-- source: t/foreign_key_sql.test:664
DELETE FROM backup_parent WHERE id=2;
--#
-- source: t/foreign_key_sql.test:665
DROP TABLE backup_child;
--#
-- source: t/foreign_key_sql.test:673
INSERT INTO child (id, pid) SELECT 12, 3;
--#
-- source: t/foreign_key_sql.test:678
INSERT INTO child (id, pid) SELECT 13, 99;
--#
-- source: t/foreign_key_sql.test:680
SELECT * from parent;
--#
-- source: t/foreign_key_sql.test:682
INSERT INTO child (id, pid) SELECT val, id FROM parent WHERE id IN (1,2);
--#
-- source: t/foreign_key_sql.test:698
FIELDS TERMINATED BY ',' LINES TERMINATED BY '\n' (id, pid);
--#
-- source: t/foreign_key_sql.test:723
DROP TABLE backup_parent;
--#
-- source: t/foreign_key_sql.test:731
CREATE TABLE referencing(idd1 INT, idd2 INT,
FOREIGN KEY (idd1) REFERENCES referenced(id1) ON UPDATE CASCADE ON DELETE CASCADE);
--#
-- source: t/foreign_key_sql.test:733
INSERT INTO referenced VALUES (10, 10),(20, 20), (30, 30);
--#
-- source: t/foreign_key_sql.test:734
INSERT INTO referencing VALUES (10, 10), (10, 20), (20, 10), (20,20);
--#
-- source: t/foreign_key_sql.test:736
SELECT table_name, rows_inserted, rows_updated, rows_deleted FROM sys.schema_table_statistics
  WHERE table_schema='test' ORDER BY table_name;
--#
-- source: t/foreign_key_sql.test:738
SELECT table_name, rows_inserted, rows_updated, rows_deleted FROM sys.schema_index_statistics
  WHERE table_schema='test' ORDER BY table_name;
--#
-- source: t/foreign_key_sql.test:741
UPDATE referenced SET id1 = 50 WHERE id1 = 30;
--#
-- source: t/foreign_key_sql.test:754
CREATE TABLE author (author_id INT PRIMARY KEY,
first_name VARCHAR(50) NOT NULL, last_name VARCHAR(50) NOT NULL);
--#
-- source: t/foreign_key_sql.test:757
CREATE TABLE book (book_id INT PRIMARY KEY AUTO_INCREMENT,
title VARCHAR(200) NOT NULL, pub_year INT, author_id INT DEFAULT 1,
FOREIGN KEY (author_id) REFERENCES author(author_id) ON UPDATE SET DEFAULT ON DELETE SET DEFAULT);
--#
-- source: t/foreign_key_sql.test:761
INSERT INTO author VALUES(1, 'Jules', 'Verne');
--#
-- source: t/foreign_key_sql.test:762
INSERT INTO author VALUES(3, 'Sidney', 'Sheldon');
--#
-- source: t/foreign_key_sql.test:763
INSERT INTO book VALUES(1, 'Master of the Game', 1982, 3);
--#
-- source: t/foreign_key_sql.test:766
UPDATE author SET author_id = 2 WHERE author_id = 3;
--#
-- source: t/foreign_key_sql.test:776
CREATE TABLE t2 (c INT, INDEX(c), CONSTRAINT fk_t2_c FOREIGN KEY (c) REFERENCES t1(p) ON DELETE RESTRICT);
--#
-- source: t/foreign_key_sql.test:786
LOCK TABLES t2 WRITE;
--#
-- source: t/foreign_key_sql.test:797
CREATE TABLE t2(f1 INT REFERENCES t1(f1));
--#
-- source: t/foreign_key_sql.test:798
INSERT INTO t2 VALUES(1);
--#
-- source: t/foreign_key_sql.test:800
INSERT INTO t2 VALUES(5);
--#
-- source: t/foreign_key_sql.test:802
INSERT INTO t2 VALUES(2);
--#
-- source: t/foreign_key_sql_child_trig.test:11
SET ENABLE_CASCADE_TRIGGERS = ON;
--#
-- source: t/foreign_key_sql_child_trig.test:13
CREATE TABLE parent(id1 INT PRIMARY KEY, id2 INT);
--#
-- source: t/foreign_key_sql_child_trig.test:14
CREATE TABLE child(idd1 INT PRIMARY KEY, idd2 INT,
  FOREIGN KEY (idd2) REFERENCES parent(id1) ON UPDATE CASCADE ON DELETE CASCADE);
--#
-- source: t/foreign_key_sql_child_trig.test:16
CREATE TABLE childn(idd1 INT PRIMARY KEY, idd2 INT,
  FOREIGN KEY (idd2) REFERENCES parent(id1) ON UPDATE SET NULL ON DELETE SET NULL);
--#
-- source: t/foreign_key_sql_child_trig.test:18
INSERT INTO parent VALUES (10, 10), (20, 20), (30, 30);
--#
-- source: t/foreign_key_sql_child_trig.test:19
INSERT INTO child VALUES (10, 10), (20, 20), (30, 30);
--#
-- source: t/foreign_key_sql_child_trig.test:20
INSERT INTO childn VALUES (10, 10), (20, 20), (30, 30);
--#
-- source: t/foreign_key_sql_child_trig.test:23
CREATE TRIGGER trg1 BEFORE DELETE ON child
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES("child-BEFORE-DELETE", OLD.idd2, 0);
END//

CREATE TRIGGER trg2 AFTER DELETE ON child
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES("child-AFTER-DELETE", OLD.idd2, 0);
END//

CREATE TRIGGER trg3 BEFORE UPDATE ON child
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES("child-BEFORE-UPDATE", OLD.idd2, NEW.idd2);
END//

CREATE TRIGGER trg4 AFTER UPDATE ON child
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES("child-AFTER-UPDATE", OLD.idd2, NEW.idd2);
END//

CREATE TRIGGER trg11 BEFORE DELETE ON childn
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES("childn-BEFORE-DELETE", OLD.idd2, 0);
END//

CREATE TRIGGER trg21 AFTER DELETE ON childn
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES("childn-AFTER-DELETE", OLD.idd2, 0);
END//

CREATE TRIGGER trg31 BEFORE UPDATE ON childn
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES("childn-BEFORE-UPDATE", OLD.idd2, NEW.idd2);
END//

CREATE TRIGGER trg41 AFTER UPDATE ON childn
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES("childn-AFTER-UPDATE", OLD.idd2, NEW.idd2);
END//
delimiter ;//

--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
DELETE FROM parent WHERE id1=20;
SELECT * FROM logtable;
DELETE FROM logtable;

--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
UPDATE parent SET id1 = 40 where id1 = 10;
SELECT * FROM logtable;

SELECT * FROM parent;
SELECT * FROM child order by idd1;
SELECT * FROM childn;
DROP TABLE child, childn, parent, logtable;

--echo 
--echo 
--echo 
--echo 

CREATE TABLE logtable (id INT PRIMARY KEY AUTO_INCREMENT, tbl_name VARCHAR(16));
CREATE TABLE t1 (f1 INT PRIMARY KEY);
CREATE TABLE t2 (f1 INT UNIQUE REFERENCES t1(f1) ON DELETE CASCADE);
INSERT INTO t1 VALUES (1), (2), (3), (4), (5);
INSERT INTO t2 VALUES (1), (2), (3), (4), (5);
CREATE TRIGGER t2_trig1 BEFORE DELETE ON t2
    FOR EACH ROW INSERT INTO logtable(tbl_name)
    VALUES ('t2_trig1_before');
CREATE TRIGGER t2_trig2 BEFORE DELETE ON t2
    FOR EACH ROW INSERT INTO logtable(tbl_name)
    VALUES ('t2_trig2-before');
CREATE TRIGGER t2_trig3 AFTER DELETE ON t2
    FOR EACH ROW INSERT INTO logtable(tbl_name)
    VALUES ('t2_trig3_after');
CREATE TRIGGER t2_trig4 AFTER DELETE ON t2
    FOR EACH ROW INSERT INTO logtable(tbl_name)
    VALUES ('t2_trig4-after');

DELETE FROM t1 WHERE f1 = 1;
SELECT * FROM logtable;

DROP TABLE logtable, t1, t2;

--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 

CREATE TABLE logtable (action VARCHAR(128), oldval INT, newval INT);
CREATE TABLE parent(id1 INT PRIMARY KEY, id2 INT);
CREATE TABLE child(idd1 INT PRIMARY KEY, idd2 INT, UNIQUE(idd2),
  FOREIGN KEY (idd2) REFERENCES parent(id1) ON UPDATE CASCADE ON DELETE CASCADE);
CREATE TABLE gchild(idd1 INT PRIMARY KEY, idd2 INT, UNIQUE(idd2),
  FOREIGN KEY (idd2) REFERENCES child(idd2) ON UPDATE CASCADE ON DELETE CASCADE);
CREATE TABLE ggchild(idd1 INT PRIMARY KEY, idd2 INT, UNIQUE(idd2),
  FOREIGN KEY (idd2) REFERENCES gchild(idd2) ON UPDATE CASCADE ON DELETE CASCADE);
INSERT INTO parent VALUES (10, 10), (20, 20), (30, 30);
INSERT INTO child VALUES (10, 10), (20, 20), (30, 30);
INSERT INTO gchild VALUES (10, 10), (20, 20), (30, 30);
INSERT INTO ggchild VALUES (10, 10), (20, 20), (30, 30);
delimiter;
--#
-- source: t/foreign_key_sql_child_trig.test:139
CREATE TRIGGER trg1 BEFORE DELETE ON child
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES("child-BEFORE-DELETE", OLD.idd2, 0);
END//

CREATE TRIGGER trg2 AFTER DELETE ON child
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES("child-AFTER-DELETE", OLD.idd2, 0);
END//

CREATE TRIGGER trg3 BEFORE UPDATE ON child
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES("child-BEFORE-UPDATE", OLD.idd2, NEW.idd2);
END//

CREATE TRIGGER trg4 AFTER UPDATE ON child
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES("child-AFTER-UPDATE", OLD.idd2, NEW.idd2);
END//

CREATE TRIGGER trg5 BEFORE DELETE ON gchild
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES("gchild-BEFORE-DELETE", OLD.idd2, 0);
END//

CREATE TRIGGER trg6 AFTER DELETE ON gchild
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES("gchild-AFTER-DELETE", OLD.idd2, 0);
END//

CREATE TRIGGER trg7 BEFORE UPDATE ON gchild
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES("gchild-BEFORE-UPDATE", OLD.idd2, NEW.idd2);
END//

CREATE TRIGGER trg8 AFTER UPDATE ON gchild
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES("gchild-AFTER-UPDATE", OLD.idd2, NEW.idd2);
END//

CREATE TRIGGER trg9 BEFORE DELETE ON ggchild
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES("ggchild-BEFORE-DELETE", OLD.idd2, 0);
END//

CREATE TRIGGER trg10 AFTER DELETE ON ggchild
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES("ggchild-AFTER-DELETE", OLD.idd2, 0);
END//

CREATE TRIGGER trg11 BEFORE UPDATE ON ggchild
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES("ggchild-BEFORE-UPDATE", OLD.idd2, NEW.idd2);
END//

CREATE TRIGGER trg12 AFTER UPDATE ON ggchild
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES("ggchild-AFTER-UPDATE", OLD.idd2, NEW.idd2);
END//

CREATE TRIGGER trg13 BEFORE DELETE ON parent
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES("parent-BEFORE-DELETE", OLD.id1, 0);
END//

CREATE TRIGGER trg14 AFTER DELETE ON parent
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES("parent-AFTER-DELETE", OLD.id1, 0);
END//

CREATE TRIGGER trg15 BEFORE UPDATE ON parent
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES("parent-BEFORE-UPDATE", OLD.id1, NEW.id1);
END//

CREATE TRIGGER trg16 AFTER UPDATE ON parent
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES("parent-AFTER-UPDATE", OLD.id1, NEW.id1);
END//

delimiter ;//

--echo Inspecting trigger firing sequence for DELETE CASCADE
DELETE FROM parent WHERE id1=20;
SELECT * FROM logtable;
SELECT * FROM parent;
SELECT * FROM child order by idd1;
SELECT * FROM gchild order by idd1;
SELECT * FROM ggchild order by idd1;

DELETE FROM logtable;
--echo Inspecting trigger firing sequence for UPDATE CASCADE
UPDATE parent SET id1 = 40 where id1 = 10;
SELECT * FROM logtable;
SELECT * FROM parent;
SELECT * FROM child order by idd1;
SELECT * FROM gchild order by idd1;
SELECT * FROM ggchild order by idd1;

DELETE FROM parent;
DELETE FROM logtable;
--echo 
--echo Create utable to generate duplicate key error in trigger definition
CREATE TABLE utable(f1 INT PRIMARY KEY);
INSERT INTO utable VALUES(1);
--echo Reinsert records into tables
INSERT INTO parent VALUES (10, 10), (20, 20), (30, 30);
INSERT INTO child VALUES (10, 10), (20, 20), (30, 30);
INSERT INTO gchild VALUES (10, 10), (20, 20), (30, 30);
INSERT INTO ggchild VALUES (10, 10), (20, 20), (30, 30);

delimiter;
--#
-- source: t/foreign_key_sql_child_trig.test:251
CREATE TRIGGER trg21 BEFORE DELETE ON gchild
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES("gchild-BEFORE-DELETE", OLD.idd2, 0);
    INSERT INTO utable VALUES(1);
END//

CREATE TRIGGER trg22 AFTER UPDATE ON ggchild
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES("ggchild-BEFORE-UPDATE", OLD.idd2, 0);
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Forced Failure on ggchild';
END//

delimiter ;//

--echo 
--echo 
--echo 
--error ER_SIGNAL_EXCEPTION
UPDATE parent SET id1 = 40 where id1 = 10;
SELECT * FROM logtable;
SELECT * FROM child;
SELECT * FROM ggchild;

--echo 
--echo 
--error ER_DUP_ENTRY
DELETE FROM parent WHERE id1=20;
SELECT * FROM logtable;
SELECT * FROM child;
SELECT * FROM ggchild;

DROP TRIGGER trg21;
delimiter;
--#
-- source: t/foreign_key_sql_child_trig.test:284
CREATE TRIGGER trg21 BEFORE DELETE ON gchild
FOR EACH ROW BEGIN
    DECLARE CONTINUE HANDLER FOR 1062
      INSERT INTO logtable VALUES("gchild-BEFORE-DELETE-DUPLICATE", 0, 0);
      INSERT INTO logtable VALUES("gchild-BEFORE-DELETE", OLD.idd2, 0);
      INSERT INTO utable VALUES(1);
END//

delimiter ;//
--echo 
DELETE FROM parent WHERE id1=20;
SELECT * FROM logtable;
SELECT * FROM child;
SELECT * FROM ggchild;

DROP TABLE child, gchild, ggchild, parent, logtable, utable;

--echo 
--echo 
--echo 
CREATE TABLE self (pk INT PRIMARY KEY, fk1 INT, FOREIGN KEY (fk1) REFERENCES self (pk) ON DELETE CASCADE);
CREATE TABLE logtable (id INT PRIMARY KEY AUTO_INCREMENT, action VARCHAR(128), oldval INT, newval INT);
INSERT INTO self VALUES (1, NULL), (2, 1), (3, 2);
delimiter;
--#
-- source: t/foreign_key_sql_child_trig.test:308
CREATE TRIGGER trg1 BEFORE DELETE ON self
FOR EACH ROW BEGIN
    INSERT INTO logtable(action, oldval) VALUES("self-BEFORE-DELETE", OLD.pk);
END//

CREATE TRIGGER trg2 AFTER DELETE ON self
FOR EACH ROW BEGIN
    INSERT INTO logtable(action, oldval) VALUES("self-AFTER-DELETE", OLD.pk);
END//
delimiter ;//
DELETE FROM self WHERE pk = 1;
SELECT * FROM self;
SELECT * FROM logtable;
DROP TABLE self, logtable;

--echo 
--echo 
--echo 
CREATE TABLE self (pk INT PRIMARY KEY, fk1 INT, FOREIGN KEY (fk1) REFERENCES self (pk) ON DELETE SET NULL);
CREATE TABLE logtable (id INT PRIMARY KEY AUTO_INCREMENT, action VARCHAR(128), oldval INT, newval INT);
INSERT INTO self VALUES (1, NULL), (2, 1), (3, 2);
delimiter;
--#
-- source: t/foreign_key_sql_child_trig.test:330
CREATE TRIGGER trg1 BEFORE DELETE ON self
FOR EACH ROW BEGIN
    INSERT INTO logtable(action, oldval) VALUES("self-BEFORE-DELETE", OLD.pk);
END//

CREATE TRIGGER trg11 BEFORE UPDATE ON self
FOR EACH ROW BEGIN
    INSERT INTO logtable(action, oldval, newval) VALUES("self-BEFORE-UPDATE", OLD.fk1, NEW.fk1);
END//

CREATE TRIGGER trg22 AFTER UPDATE ON self
FOR EACH ROW BEGIN
    INSERT INTO logtable(action, oldval, newval) VALUES("self-AFTER-UPDATE", OLD.fk1, NEW.fk1);
END//

CREATE TRIGGER trg2 AFTER DELETE ON self
FOR EACH ROW BEGIN
    INSERT INTO logtable(action, oldval) VALUES("self-AFTER-DELETE", OLD.pk);
END//
delimiter ;//
DELETE FROM self WHERE pk = 1;
SELECT * FROM self;
SELECT * FROM logtable;
DROP TABLE self, logtable;

--echo 
--echo 
--echo 
CREATE TABLE self (pk INT PRIMARY KEY, fk1 INT, FOREIGN KEY (fk1) REFERENCES self (pk) ON DELETE CASCADE);
CREATE TABLE logtable (id INT PRIMARY KEY AUTO_INCREMENT, action VARCHAR(128), oldval INT, newval INT);
INSERT INTO self VALUES (1, NULL), (2, 1), (3, 2);
delimiter;
--#
-- source: t/foreign_key_sql_child_trig.test:362
CREATE TRIGGER trg1 BEFORE DELETE ON self
FOR EACH ROW BEGIN
    INSERT INTO logtable(action, oldval) VALUES("self-BEFORE-DELETE", OLD.pk);
END//

CREATE TRIGGER trg11 BEFORE UPDATE ON self
FOR EACH ROW BEGIN
    INSERT INTO logtable(action, oldval, newval) VALUES("self-BEFORE-UPDATE", OLD.fk1, NEW.fk1);
END//

CREATE TRIGGER trg22 AFTER UPDATE ON self
FOR EACH ROW BEGIN
    INSERT INTO logtable(action, oldval, newval) VALUES("self-AFTER-UPDATE", OLD.fk1, NEW.fk1);
END//

CREATE TRIGGER trg2 AFTER DELETE ON self
FOR EACH ROW BEGIN
    INSERT INTO logtable(action, oldval) VALUES("self-AFTER-DELETE", OLD.pk);
END//
delimiter ;//
DELETE FROM self WHERE pk = 1;
SELECT * FROM self;
SELECT * FROM logtable;
DROP TABLE self, logtable;

--echo 
--echo 
SET FOREIGN_KEY_CHECKS=0;
CREATE TABLE t1(cid INT PRIMARY KEY,  eid INT, FOREIGN KEY (eid) REFERENCES t2(eid) ON DELETE CASCADE ON UPDATE CASCADE);
CREATE TABLE t2(eid INT PRIMARY KEY, cid INT, FOREIGN KEY (cid) REFERENCES t1(cid) ON DELETE CASCADE ON UPDATE CASCADE);
CREATE TABLE logtable (id INT PRIMARY KEY AUTO_INCREMENT, action VARCHAR(128), oldval INT, newval INT);
INSERT INTO t1 VALUES (1, 10), (2, 20);
INSERT INTO t2 VALUES (10, 1), (20, 2);
delimiter;
--#
-- source: t/foreign_key_sql_child_trig.test:396
CREATE TRIGGER trg1 BEFORE DELETE ON t1
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES(NULL, "t1-BEFORE-DELETE", OLD.cid, 0);
END//

CREATE TRIGGER trg2 AFTER DELETE ON t1
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES(NULL, "t1-AFTER-DELETE", OLD.cid, 0);
END//

CREATE TRIGGER trg3 BEFORE DELETE ON t2
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES(NULL, "t2-BEFORE-DELETE", OLD.cid, 0);
END//

CREATE TRIGGER trg4 AFTER DELETE ON t2
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES(NULL, "t2-AFTER-DELETE", OLD.cid, 0);
END//

CREATE TRIGGER trg5 BEFORE UPDATE ON t1
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES(NULL, "t1-BEFORE-UPDATE", OLD.cid, NEW.cid);
END//

CREATE TRIGGER trg6 BEFORE UPDATE ON t2
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES(NULL, "t2-BEFORE-UPDATE", OLD.cid, NEW.cid);
END//

CREATE TRIGGER trg7 AFTER UPDATE ON t1
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES(NULL, "t1-AFTER-UPDATE", OLD.cid, NEW.cid);
END//

CREATE TRIGGER trg8 AFTER UPDATE ON t2
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES(NULL, "t2-AFTER-UPDATE", OLD.cid, NEW.cid);
END//

delimiter ;//

SET FOREIGN_KEY_CHECKS=1;
DELETE FROM logtable;
DELETE FROM t1 WHERE cid=1;
SELECT * FROM t1;
SELECT * FROM t2;
SELECT * FROM logtable;
DELETE FROM logtable;
UPDATE t1 SET cid=3 WHERE cid=2;
SELECT * FROM t1;
SELECT * FROM t2;
SELECT * FROM logtable;
DROP TABLE t1, t2, logtable;

--echo 
--echo 
--echo 
CREATE TABLE emp (id INT PRIMARY KEY, mgr_id INT, name VARCHAR(20),
log VARCHAR(100), FOREIGN KEY (mgr_id) REFERENCES emp(id) ON DELETE CASCADE);

delimiter;
--#
-- source: t/foreign_key_sql_child_trig.test:458
CREATE TRIGGER emp_delete AFTER DELETE ON emp
FOR EACH ROW
BEGIN
INSERT INTO emp (id, name, mgr_id, log) VALUES (-(OLD.id), "deleted", NULL, CONCAT("Deleted by trigger: ", OLD.id));
END//
delimiter ;//

INSERT INTO emp VALUES (1, NULL, 'CEO', NULL);
INSERT INTO emp VALUES (2, 1, 'Direct1', NULL);

--error ER_CANT_UPDATE_USED_TABLE_IN_SF_OR_TRG
DELETE FROM emp WHERE id = 1;
SELECT * FROM emp;
DROP TABLE emp;

--echo 
--echo 
CREATE TABLE logtable (action VARCHAR(128), oldval INT, newval INT);
CREATE TABLE parent(f1 INT PRIMARY KEY);
CREATE TABLE child(f1 INT PRIMARY KEY, f2 INT,
  FOREIGN KEY (f2) REFERENCES parent(f1) ON UPDATE CASCADE ON DELETE CASCADE);
INSERT INTO parent VALUES (10), (20), (30);
INSERT INTO child VALUES (10, 10);
INSERT INTO child VALUES (20, 20);
INSERT INTO child VALUES (30, 30);

delimiter;
--#
-- source: t/foreign_key_sql_child_trig.test:485
CREATE TRIGGER trg1 AFTER DELETE ON parent
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES("parent-AFTER-DELETE", OLD.f1, 0);
    DELETE FROM child where f2=OLD.f1;
END//

CREATE TRIGGER trg2 AFTER UPDATE ON parent
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES("parent-AFTER-UPDATE", OLD.f1, NEW.f1);
    UPDATE child SET f2=NEW.f1 where f2=OLD.f1;
END//

CREATE TRIGGER trg3 AFTER UPDATE ON child
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES("child-AFTER-UPDATE", OLD.f2, NEW.f2);
END//

CREATE TRIGGER trg4 AFTER DELETE ON child
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES("child-AFTER-DELETE", OLD.f2, 0);
END//
delimiter ;//

--echo invoking delete trigger with child table containing FK cascade
--error ER_CANT_UPDATE_USED_TABLE_IN_SF_OR_TRG
DELETE FROM parent where f1 = 10;
--error ER_CANT_UPDATE_USED_TABLE_IN_SF_OR_TRG
UPDATE parent SET f1 = 40 where f1 = 20;
SELECT * FROM parent;
SELECT * FROM child;
SELECT * FROM logtable;
DROP TABLE logtable, parent, child;

--echo 
--echo 
CREATE TABLE logtable (action VARCHAR(128), oldval INT, newval INT);
CREATE TABLE parent(f1 INT PRIMARY KEY);
CREATE TABLE child(f1 INT PRIMARY KEY, f2 INT,
  FOREIGN KEY (f2) REFERENCES parent(f1) ON UPDATE CASCADE ON DELETE CASCADE);
INSERT INTO parent VALUES (10), (20), (30);
INSERT INTO child VALUES (10, 10), (20, 20), (30, 30);

delimiter;
--#
-- source: t/foreign_key_sql_child_trig.test:528
CREATE TRIGGER trg1 AFTER DELETE ON parent
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES("parent-AFTER-DELETE", OLD.f1, 0);
END//

CREATE TRIGGER trg2 AFTER UPDATE ON parent
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES("parent-AFTER-UPDATE", OLD.f1, NEW.f1);
END//

CREATE TRIGGER trg3 AFTER UPDATE ON child
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES("child-AFTER-UPDATE", OLD.f2, NEW.f2);
    UPDATE parent SET f1=NEW.f2 where f1=OLD.f2;
END//

CREATE TRIGGER trg4 AFTER DELETE ON child
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES("child-AFTER-DELETE", OLD.f2, 0);
    DELETE FROM parent where f1=OLD.f2;
END//
delimiter ;//

--echo invoking delete trigger with table containing fk cascade
--error ER_CANT_UPDATE_USED_TABLE_IN_SF_OR_TRG
DELETE FROM parent where f1 = 10;

--error ER_CANT_UPDATE_USED_TABLE_IN_SF_OR_TRG
UPDATE parent SET f1 = 40 where f1 = 20;


DROP TRIGGER trg3;
UPDATE parent SET f1 = f1 + 1;



delimiter;
--#
-- source: t/foreign_key_sql_child_trig.test:565
CREATE TRIGGER trg5 BEFORE UPDATE ON child
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES("child-BEFORE-UPDATE", OLD.f2, NEW.f2);
    INSERT INTO parent VALUES(100);
END//
delimiter ;//

--error ER_CANT_UPDATE_USED_TABLE_IN_SF_OR_TRG
UPDATE parent SET f1 = f1 + 1;

--error ER_CANT_UPDATE_USED_TABLE_IN_FK_CASCADE
DELETE FROM child where f2 = 11;

SELECT * FROM parent;
SELECT * FROM child;
SELECT * FROM logtable;
DROP TABLE logtable, parent, child;


--echo 
--echo 
--echo 
CALL mtr.add_suppression(
    "Cannot delete/update rows with cascading foreign key constraints that exceed max depth of 15. "
    "Please drop excessive foreign constraints and try again"
);

CREATE TABLE logtable (id INT PRIMARY KEY AUTO_INCREMENT, tbl_name VARCHAR(16), operation VARCHAR(16));
CREATE TABLE t1 (f1 INT PRIMARY KEY);
CREATE TABLE t2 (f1 INT UNIQUE REFERENCES t1(f1) ON DELETE CASCADE);
CREATE TABLE t3 (f1 INT UNIQUE REFERENCES t2(f1) ON DELETE CASCADE);
CREATE TABLE t4 (f1 INT UNIQUE REFERENCES t3(f1) ON DELETE CASCADE);
CREATE TABLE t5 (f1 INT UNIQUE REFERENCES t4(f1) ON DELETE CASCADE);
CREATE TABLE t6 (f1 INT UNIQUE REFERENCES t5(f1) ON DELETE CASCADE);
CREATE TABLE t7 (f1 INT UNIQUE REFERENCES t6(f1) ON DELETE CASCADE);
CREATE TABLE t8 (f1 INT UNIQUE REFERENCES t7(f1) ON DELETE CASCADE);
CREATE TABLE t9 (f1 INT UNIQUE REFERENCES t8(f1) ON DELETE CASCADE);
CREATE TABLE t10 (f1 INT UNIQUE REFERENCES t9(f1) ON DELETE CASCADE);
CREATE TABLE t11 (f1 INT UNIQUE REFERENCES t10(f1) ON DELETE CASCADE);
CREATE TABLE t12 (f1 INT UNIQUE REFERENCES t11(f1) ON DELETE CASCADE);
CREATE TABLE t13 (f1 INT UNIQUE REFERENCES t12(f1) ON DELETE CASCADE);
CREATE TABLE t14 (f1 INT UNIQUE REFERENCES t13(f1) ON DELETE CASCADE);
CREATE TABLE t15 (f1 INT UNIQUE REFERENCES t14(f1) ON DELETE CASCADE);
CREATE TABLE t16 (f1 INT UNIQUE REFERENCES t15(f1) ON DELETE CASCADE);
CREATE TABLE t17 (f1 INT UNIQUE REFERENCES t16(f1) ON DELETE CASCADE);
INSERT INTO t1 VALUES (1), (2);
INSERT INTO t2 VALUES (1), (2);
INSERT INTO t3 VALUES (1), (2);
INSERT INTO t4 VALUES (1), (2);
INSERT INTO t5 VALUES (1), (2);
INSERT INTO t6 VALUES (1), (2);
INSERT INTO t7 VALUES (1), (2);
INSERT INTO t8 VALUES (1), (2);
INSERT INTO t9 VALUES (1), (2);
INSERT INTO t10 VALUES (1), (2);
INSERT INTO t11 VALUES (1), (2);
INSERT INTO t12 VALUES (1), (2);
INSERT INTO t13 VALUES (1), (2);
INSERT INTO t14 VALUES (1), (2);
INSERT INTO t15 VALUES (1), (2);
INSERT INTO t16 VALUES (1), (2);
INSERT INTO t17 VALUES (1), (2);

CREATE TRIGGER t1_ad AFTER DELETE ON t1
    FOR EACH ROW INSERT INTO logtable(tbl_name,operation)
    VALUES ('t1','DELETE');
CREATE TRIGGER t2_ad AFTER DELETE ON t2
    FOR EACH ROW INSERT INTO logtable(tbl_name,operation)
    VALUES ('t2','DELETE');
CREATE TRIGGER t5_ad AFTER DELETE ON t5
    FOR EACH ROW INSERT INTO logtable(tbl_name,operation)
    VALUES ('t5','DELETE');
CREATE TRIGGER t10_ad AFTER DELETE ON t10
    FOR EACH ROW INSERT INTO logtable(tbl_name,operation)
    VALUES ('t10','DELETE');
CREATE TRIGGER t15_ad AFTER DELETE ON t15
    FOR EACH ROW INSERT INTO logtable(tbl_name,operation)
    VALUES ('t15','DELETE');

--error ER_FK_DEPTH_EXCEEDED
DELETE FROM t1 WHERE f1=1;

--echo 
SELECT * FROM logtable ORDER BY id;

--echo 
DELETE FROM t16;

--echo 
DELETE FROM t1 WHERE f1=1;
SELECT * FROM t1 ORDER BY f1;
SELECT * FROM logtable ORDER BY id;

DELETE FROM logtable;

--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 

CREATE TABLE t111 (f1 INT PRIMARY KEY);
CREATE TABLE t112 (f1 INT UNIQUE REFERENCES t111(f1) ON DELETE CASCADE);
CREATE TABLE t113 (f1 INT UNIQUE REFERENCES t112(f1) ON DELETE CASCADE);
CREATE TABLE t114 (f1 INT UNIQUE REFERENCES t113(f1) ON DELETE CASCADE);
CREATE TABLE t115 (f1 INT UNIQUE REFERENCES t114(f1) ON DELETE CASCADE);
CREATE TABLE t116 (f1 INT UNIQUE REFERENCES t115(f1) ON DELETE CASCADE);
CREATE TABLE t117 (f1 INT UNIQUE REFERENCES t116(f1) ON DELETE CASCADE);
CREATE TABLE t118 (f1 INT UNIQUE REFERENCES t117(f1) ON DELETE CASCADE);
CREATE TABLE t119 (f1 INT UNIQUE REFERENCES t118(f1) ON DELETE CASCADE);
CREATE TABLE t120 (f1 INT UNIQUE REFERENCES t119(f1) ON DELETE CASCADE);
CREATE TABLE t121 (f1 INT UNIQUE REFERENCES t120(f1) ON DELETE CASCADE);
CREATE TABLE t122 (f1 INT UNIQUE REFERENCES t121(f1) ON DELETE CASCADE);
CREATE TABLE t123 (f1 INT UNIQUE REFERENCES t122(f1) ON DELETE CASCADE);
CREATE TABLE t124 (f1 INT UNIQUE REFERENCES t123(f1) ON DELETE CASCADE);
CREATE TABLE t125 (f1 INT UNIQUE REFERENCES t124(f1) ON DELETE CASCADE);
INSERT INTO t111 VALUES (1), (2);
INSERT INTO t112 VALUES (1), (2);
INSERT INTO t113 VALUES (1), (2);
INSERT INTO t114 VALUES (1), (2);
INSERT INTO t115 VALUES (1), (2);
INSERT INTO t116 VALUES (1), (2);
INSERT INTO t117 VALUES (1), (2);
INSERT INTO t118 VALUES (1), (2);
INSERT INTO t119 VALUES (1), (2);
INSERT INTO t120 VALUES (1), (2);
INSERT INTO t121 VALUES (1), (2);
INSERT INTO t122 VALUES (1), (2);
INSERT INTO t123 VALUES (1), (2);
INSERT INTO t124 VALUES (1), (2);
INSERT INTO t125 VALUES (1), (2);
DROP TRIGGER t15_ad;
CREATE TRIGGER t15_ad_cascade AFTER DELETE ON t15
    FOR EACH ROW DELETE FROM t111 WHERE f1 = OLD.f1;

CREATE TRIGGER t125_ad AFTER DELETE ON t125
    FOR EACH ROW DELETE FROM t211 WHERE f1 = OLD.f1;

CREATE TABLE t211 (f1 INT PRIMARY KEY);
CREATE TABLE t212 (f1 INT UNIQUE REFERENCES t211(f1) ON DELETE CASCADE);
CREATE TABLE t213 (f1 INT UNIQUE REFERENCES t212(f1) ON DELETE CASCADE);
INSERT INTO t211 VALUES (1), (2);
INSERT INTO t212 VALUES (1), (2);
INSERT INTO t213 VALUES (1), (2);
--echo 
--error ER_FK_MAX_TABLES_IN_CASCADE_CHAIN_EXCEEDED
DELETE FROM t1 WHERE f1=2;
SELECT * FROM t1 ORDER BY f1;
SELECT * FROM logtable ORDER BY id;
DROP TABLE logtable;
DROP TABLE t17, t16, t15, t14, t13, t12, t11, t10, t9,  t8,  t7,  t6,  t5,  t4,  t3,  t2, t1;
DROP TABLE t125, t124, t123, t122, t121, t120, t119,  t118,  t117,  t116,  t115,  t114,  t113,  t112, t111;
DROP TABLE t213,  t212, t211;

--echo 
--echo 
CREATE TABLE logtable (id INT PRIMARY KEY AUTO_INCREMENT, action VARCHAR(128), val INT);
CREATE TABLE parent(f1 INT PRIMARY KEY);
CREATE TABLE parent1(f1 INT PRIMARY KEY);
CREATE TABLE child(f1 INT PRIMARY KEY, f2 INT,
  FOREIGN KEY (f2) REFERENCES parent(f1) ON DELETE CASCADE);
CREATE TABLE child1(f1 INT PRIMARY KEY, f2 INT,
  FOREIGN KEY (f2) REFERENCES parent1(f1) ON DELETE CASCADE);
INSERT INTO parent VALUES (10), (20), (30);
INSERT INTO parent1 VALUES (10), (20), (30);
INSERT INTO child VALUES (10, 10), (20, 20), (30, 30);
INSERT INTO child1 VALUES (10, 10), (20, 20), (30, 30);

delimiter;
--#
-- source: t/foreign_key_sql_child_trig.test:737
CREATE TRIGGER trg1 AFTER DELETE ON parent
FOR EACH ROW BEGIN
    INSERT INTO logtable(action, val) VALUES("parent-AFTER-DELETE", OLD.f1);
END//

CREATE TRIGGER trg2 AFTER DELETE ON parent1
FOR EACH ROW BEGIN
    INSERT INTO logtable(action, val) VALUES("parent1-AFTER-DELETE", OLD.f1);
END//


CREATE TRIGGER trg3 AFTER DELETE ON child
FOR EACH ROW BEGIN
    INSERT INTO logtable(action, val) VALUES("child-AFTER-DELETE", OLD.f2);
    DELETE FROM parent1 where f1=OLD.f2;
END//

CREATE TRIGGER trg4 AFTER DELETE ON child1
FOR EACH ROW BEGIN
    INSERT INTO logtable(action, val) VALUES("child1-AFTER-DELETE", OLD.f2);
END//
delimiter ;//

--echo invoking delete trigger with table containing fk cascade
DELETE FROM parent where f1 = 10;

SELECT * FROM parent;
SELECT * FROM child;
--echo 
SELECT * FROM logtable order by id;
DROP TABLE logtable, parent, child, parent1, child1;

--echo 
--echo 
--echo 
--echo 
--echo 
CREATE TABLE logtable (action VARCHAR(128), oldval INT, newval INT);
CREATE TABLE parent(f1 INT PRIMARY KEY, f2 INT, UNIQUE(f2));
CREATE TABLE child(f1 INT PRIMARY KEY, f2 INT, FOREIGN KEY (f2) REFERENCES parent(f2) ON UPDATE CASCADE ON DELETE CASCADE);
delimiter;
--#
-- source: t/foreign_key_sql_child_trig.test:778
CREATE TRIGGER trg1 BEFORE INSERT ON parent
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES("parent-BEFORE-INSERT", 0, NEW.f2);
END//

CREATE TRIGGER trg2 BEFORE UPDATE ON parent
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES("parent-BEFORE-UPDATE", OLD.f2, NEW.f2);
END//

CREATE TRIGGER trg3 BEFORE DELETE ON parent
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES("parent-BEFORE-DELETE", OLD.f2, 0);
END//

CREATE TRIGGER trg4 BEFORE INSERT ON child
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES("child-BEFORE-INSERT", 0, NEW.f2);
END//

CREATE TRIGGER trg5 BEFORE UPDATE ON child
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES("child-BEFORE-UPDATE", OLD.f2, NEW.f2);
END//

CREATE TRIGGER trg6 BEFORE DELETE ON child
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES("child-BEFORE-DELETE", OLD.f2, 0);
END//
delimiter ;//

REPLACE INTO parent VALUES (1, 1), (2,2);
REPLACE INTO child VALUES (1, 1), (2,2);
REPLACE INTO parent VALUES (1, 5);
SELECT * FROM logtable;
SELECT * FROM parent order by f1;
SELECT * FROM child;
DELETE FROM logtable;

--echo 
--echo 
INSERT INTO parent VALUES (2, 20) ON DUPLICATE KEY UPDATE f2=50;
SELECT * FROM logtable;
SELECT * FROM parent order by f1;
SELECT * FROM child;
DROP TABLE parent, child, logtable;

--echo 
--echo 
--echo 
--echo 
CREATE TABLE parent(id INT PRIMARY KEY);
CREATE TABLE child(id INT PRIMARY KEY REFERENCES parent(id) ON DELETE CASCADE);
CREATE TABLE logtable (action VARCHAR(128), oldval INT, newval INT);
INSERT INTO parent VALUES (100);
INSERT INTO child VALUES (100);
delimiter;
--#
-- source: t/foreign_key_sql_child_trig.test:835
CREATE TRIGGER trg1 AFTER DELETE ON parent
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES("parent-AFTER-DELETE", OLD.id, 0);
END//

CREATE TRIGGER trg2 AFTER DELETE ON child
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES("child-AFTER-DELETE", OLD.id, 0);
END//

delimiter ;//

SET FOREIGN_KEY_CHECKS=0;
DELETE FROM parent WHERE id=100;
SET FOREIGN_KEY_CHECKS=1;

SELECT * FROM parent;
SELECT * FROM child;
SELECT * FROM logtable;
DROP TABLE parent, child, logtable;

--echo 
--echo 
CREATE TABLE parent(id INT PRIMARY KEY);
CREATE TABLE child(id INT PRIMARY KEY REFERENCES parent(id) ON DELETE CASCADE);
CREATE TABLE logtable (action VARCHAR(128), oldval INT, newval INT);
INSERT INTO parent VALUES (100);
INSERT INTO child VALUES (100);

delimiter;
--#
-- source: t/foreign_key_sql_child_trig.test:865
CREATE TRIGGER trg1 AFTER DELETE ON parent
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES("parent-AFTER-DELETE", OLD.id, 0);
END//

CREATE TRIGGER trg2 AFTER DELETE ON child
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES("child-AFTER-DELETE", OLD.id, 0);
END//

delimiter ;//

LOCK TABLES parent WRITE;
DELETE FROM parent WHERE id=100;
UNLOCK TABLES;

SELECT * FROM parent;
SELECT * FROM child;
SELECT * FROM logtable;
DROP TABLE parent, child, logtable;

--echo 
--echo 
CREATE TABLE parent (id INT PRIMARY KEY AUTO_INCREMENT, name VARCHAR(20));
CREATE TABLE child (id INT PRIMARY KEY AUTO_INCREMENT, parent_id INT,
data VARCHAR(20), FOREIGN KEY (parent_id) REFERENCES parent(id) ON DELETE CASCADE);

DELIMITER |;
CREATE FUNCTION get_parent_count() RETURNS INT DETERMINISTIC READS SQL DATA
BEGIN
  DECLARE cnt INT;
  SELECT COUNT(*) INTO cnt FROM parent;
  RETURN cnt;
END|

CREATE FUNCTION insert_parent() RETURNS INT DETERMINISTIC MODIFIES SQL DATA
BEGIN
  INSERT INTO parent(name) VALUES('IN FUNC');
  RETURN 0;
END|

CREATE TRIGGER child_after_delete AFTER DELETE ON child
FOR EACH ROW
BEGIN
  SET @parent_count = get_parent_count();
  DO insert_parent();
END|
DELIMITER ;|

INSERT INTO parent(name) VALUES ('A'), ('B');
INSERT INTO child(parent_id, data) VALUES (1, 'foo');
SELECT get_parent_count();
--error ER_CANT_UPDATE_USED_TABLE_IN_SF_OR_TRG
DELETE FROM parent where id = 1;
SELECT @parent_count;
SELECT * FROM parent;
DROP TRIGGER child_after_delete;
DROP FUNCTION get_parent_count;
DROP FUNCTION insert_parent;
DROP TABLE child;
DROP TABLE parent;

--echo 
CREATE TABLE author (author_id INT, first_name VARCHAR(50) NOT NULL,
last_name VARCHAR(50) NOT NULL, PRIMARY KEY(author_id)) ;
INSERT INTO author(author_id, first_name, last_name) VALUES('1', 'Jules', 'Verne');
INSERT INTO author(author_id, first_name, last_name) VALUES('3', 'Sidney', 'Sheldon');

CREATE TABLE book (book_id INT PRIMARY KEY AUTO_INCREMENT, title VARCHAR(200) NOT NULL, pub_year INT,
author_id INT, FOREIGN KEY (author_id) REFERENCES author(author_id) ON DELETE SET NULL  ON UPDATE SET NULL);
INSERT INTO book VALUES('1', 'Master of the Game', 1982, 3);

CREATE TRIGGER trig1 BEFORE UPDATE ON book FOR EACH ROW SET NEW.author_id = 4;
--error ER_FK_CASCADE_TRIGGER_UPDATING_FK_COLUMNS_NOT_SUPPORTED
UPDATE author SET author_id=2 WHERE author_id=3;
SELECT * FROM author;
SELECT * FROM book;
DROP TRIGGER trig1;
--echo 
CREATE TRIGGER trig1 BEFORE UPDATE ON book FOR EACH ROW SET NEW.pub_year = 1970;
UPDATE author SET author_id=2 WHERE author_id=3;
SELECT * FROM author;
SELECT * FROM book;
DROP TABLE book, author;

--echo 
CREATE TABLE author (author_id INT, first_name VARCHAR(50) NOT NULL,
last_name VARCHAR(50) NOT NULL, PRIMARY KEY(author_id)) ;
INSERT INTO author(author_id, first_name, last_name) VALUES('1', 'Jules', 'Verne');
INSERT INTO author(author_id, first_name, last_name) VALUES('3', 'Sidney', 'Sheldon');

CREATE TABLE book (book_id INT PRIMARY KEY AUTO_INCREMENT, title VARCHAR(200) NOT NULL, pub_year INT,
author_id INT, FOREIGN KEY (author_id) REFERENCES author(author_id) ON UPDATE CASCADE);
INSERT INTO book VALUES('1', 'Master of the Game', 1982, 3);

CREATE TRIGGER trig1 BEFORE UPDATE ON book FOR EACH ROW SET NEW.author_id = 4;
--error ER_FK_CASCADE_TRIGGER_UPDATING_FK_COLUMNS_NOT_SUPPORTED
UPDATE author SET author_id=2 WHERE author_id=3;
SELECT * FROM author;
SELECT * FROM book;
DROP TRIGGER trig1;
CREATE TRIGGER trig1 BEFORE UPDATE ON book FOR EACH ROW SET NEW.pub_year = 1970;
--echo 
UPDATE author SET author_id=2 WHERE author_id=3;
SELECT * FROM author;
SELECT * FROM book;
DROP TABLE book, author;

--echo 
CREATE TABLE author (author_id INT, first_name VARCHAR(50) NOT NULL,
last_name VARCHAR(50) NOT NULL, PRIMARY KEY(author_id)) ;
INSERT INTO author(author_id, first_name, last_name) VALUES('1', 'Jules', 'Verne');
INSERT INTO author(author_id, first_name, last_name) VALUES('3', 'Sidney', 'Sheldon');

CREATE TABLE book (book_id INT PRIMARY KEY AUTO_INCREMENT, title VARCHAR(200) NOT NULL, pub_year INT,
author_id INT, FOREIGN KEY (author_id) REFERENCES author(author_id) ON DELETE SET NULL);
INSERT INTO book VALUES('1', 'Master of the Game', 1982, 3);

CREATE TRIGGER trig1 BEFORE UPDATE ON book FOR EACH ROW UPDATE book SET title = 'No Author' WHERE author_id = OLD.author_id;

SELECT * FROM author;
SELECT * FROM book;
DROP TABLE book, author;

--echo 
CREATE TABLE parent (id INT PRIMARY KEY);
CREATE TABLE pparent (id INT PRIMARY KEY);
CREATE TABLE child (id INT PRIMARY KEY, parent_id INT, pparent_id INT,
CONSTRAINT fk_1 FOREIGN KEY (parent_id) REFERENCES parent(id) ON UPDATE CASCADE,
CONSTRAINT fk_2 FOREIGN KEY (pparent_id) REFERENCES pparent(id) ON UPDATE CASCADE);

DELIMITER |;
CREATE TRIGGER bt_child BEFORE UPDATE ON child
FOR EACH ROW
BEGIN
    
    IF NEW.parent_id != OLD.parent_id THEN
        SET NEW.pparent_id = 10;
    END IF;
END|
DELIMITER ;|

INSERT INTO parent VALUES (1);
INSERT INTO pparent VALUES (1);
INSERT INTO child VALUES (100, 1, 1);
--error ER_NO_REFERENCED_ROW_2
UPDATE parent SET id = 5 WHERE id = 1;

DROP TABLE parent, pparent, child;

--echo 
CREATE TABLE parent (id INT PRIMARY KEY);
CREATE TABLE child (id INT PRIMARY KEY, parent_id INT,
CONSTRAINT fk_1 FOREIGN KEY (parent_id) REFERENCES parent(id) ON UPDATE CASCADE);
CREATE TABLE gchild (id INT PRIMARY KEY, pparent_id INT,
CONSTRAINT fk_2 FOREIGN KEY (pparent_id) REFERENCES child(id));

DELIMITER |;
CREATE TRIGGER bt_child BEFORE UPDATE ON child
FOR EACH ROW
BEGIN
    
    IF NEW.parent_id != OLD.parent_id THEN
        SET NEW.id = 20;
    END IF;
END|
DELIMITER ;|

INSERT INTO parent VALUES (1);
INSERT INTO child VALUES (10, 1);
INSERT INTO gchild VALUES (100, 10);
--error ER_ROW_IS_REFERENCED_2
UPDATE parent SET id = 5 WHERE id = 1;

DROP TABLE parent, child, gchild;

--echo 
CREATE TABLE parent (id INT PRIMARY KEY);
CREATE TABLE child (id INT PRIMARY KEY, parent_id INT, dt DATE,
CONSTRAINT fk_1 FOREIGN KEY (parent_id) REFERENCES parent(id) ON UPDATE CASCADE);

DELIMITER |;
CREATE TRIGGER bt_child BEFORE UPDATE ON child
FOR EACH ROW
BEGIN
    
    IF NEW.parent_id != OLD.parent_id THEN
        SET NEW.dt = CURRENT_TIMESTAMP;
    END IF;
END|
DELIMITER ;|

INSERT INTO parent VALUES (1);
INSERT INTO child VALUES (10, 1, '2000-01-01');

UPDATE parent SET id = 5 WHERE id = 1;
SELECT (dt <> DATE '2000-01-01') AS dt_changed FROM child;

DROP TABLE parent, child;

--echo 
CREATE TABLE gen_parent (id INT PRIMARY KEY);
CREATE TABLE gen_child (id INT PRIMARY KEY, pid INT, x INT,
  gcol INT GENERATED ALWAYS AS (x + 1) STORED NOT NULL,
  CONSTRAINT fk_g1 FOREIGN KEY (pid) REFERENCES gen_parent(id) ON UPDATE CASCADE);

INSERT INTO gen_parent VALUES (1);
INSERT INTO gen_child (id, pid, x) VALUES (100, 1, 10);

DELIMITER |;
CREATE TRIGGER gen_gcol BEFORE UPDATE ON gen_child
FOR EACH ROW
BEGIN
  
  IF NEW.pid != OLD.pid THEN SET NEW.x = NULL; END IF;
END|
DELIMITER ;|

--error ER_BAD_NULL_ERROR
UPDATE gen_parent SET id=2 WHERE id=1;

DROP TRIGGER gen_gcol;
--echo 
DELIMITER |;
CREATE TRIGGER gen_gcol BEFORE UPDATE ON gen_child
FOR EACH ROW
BEGIN
  IF NEW.pid != OLD.pid THEN SET NEW.x = 100; END IF;
END|
DELIMITER ;|
--echo must succeed as generated column is recomputed correctly
UPDATE gen_parent SET id=3 WHERE id=1;
SELECT * FROM gen_child;
DROP TABLE gen_parent, gen_child;

--echo 
CREATE TABLE parent (id INT PRIMARY KEY, val INT);
CREATE TABLE child (id INT PRIMARY KEY, parent_id INT, notnull_col INT NOT NULL,
    CONSTRAINT fk FOREIGN KEY (parent_id) REFERENCES parent(id) ON UPDATE CASCADE);

DELIMITER |;
CREATE TRIGGER bt_child BEFORE UPDATE ON child
FOR EACH ROW
BEGIN
    
    IF NEW.parent_id != OLD.parent_id THEN
        SET NEW.notnull_col = NULL;
    END IF;
END|
DELIMITER ;|

INSERT INTO parent VALUES (1, 10);
INSERT INTO child VALUES (100, 1, 123);

--error ER_BAD_NULL_ERROR
UPDATE parent SET id=2 WHERE id=1;

--echo 
--error ER_BAD_NULL_ERROR
UPDATE child SET notnull_col = NULL WHERE id=100;

--echo 
ALTER TABLE child MODIFY notnull_col INT NOT NULL CHECK (notnull_col >= 100);
INSERT INTO parent VALUES (3, 20);
INSERT INTO child VALUES (200, 3, 2000);

DELIMITER |;
CREATE TRIGGER bt_child2 BEFORE UPDATE ON child
FOR EACH ROW
BEGIN
    IF NEW.parent_id != OLD.parent_id THEN
        SET NEW.notnull_col = 5;
    END IF;
END|
DELIMITER ;|

--error ER_CHECK_CONSTRAINT_VIOLATED
UPDATE parent SET id=4 WHERE id=3;

--echo 
--error ER_CHECK_CONSTRAINT_VIOLATED
UPDATE child SET notnull_col = 5 WHERE id = 200;

--echo 
UPDATE child SET notnull_col = 1500 WHERE id=200;
UPDATE parent SET id=5 WHERE id=4;

DROP TABLE parent, child;

--echo 
CREATE TABLE t1 (id INT NOT NULL, col1 char(50), PRIMARY KEY (id));
CREATE TABLE t2 (id INT PRIMARY KEY, f_id INT, INDEX par_ind (f_id), col1 char(50),
FOREIGN KEY (f_id) REFERENCES t1(id) ON DELETE SET NULL);
CREATE TRIGGER tr_t2 AFTER UPDATE ON t2 FOR EACH ROW SET @counter=@counter+1;
INSERT INTO t1 values (1,'Department A');
INSERT INTO t1 VALUES (2,'Department B');
INSERT INTO t1 VALUES (3,'Department C');
INSERT INTO t2 VALUES (1,2,'Emp 1');
INSERT INTO t2 VALUES (2,2,'Emp 2');
INSERT INTO t2 VALUES (3,2,'Emp 3');
INSERT INTO t2 VALUES (4,2,'Emp 4');
INSERT INTO t2 VALUES (5,2,'Emp 5');
SET @counter=0;
SELECT * FROM t1;
SELECT * FROM t2;
SELECT @counter;

DELETE FROM t1 where id=2;
SELECT * FROM t1;
SELECT * FROM t2;
SELECT @counter;

DROP TABLE t1, t2;

--echo 
--echo 
CREATE TABLE employees (employee_id INT UNIQUE KEY, employee_name VARCHAR(100),
manager_id INT, FOREIGN KEY (manager_id) REFERENCES employees(employee_id) ON DELETE SET NULL);

INSERT INTO employees values(1, 'Emp1', NULL);
INSERT INTO employees values(2, 'Emp2', 1);
INSERT INTO employees values(3, 'Emp3', 1);

CREATE TRIGGER trig2 BEFORE UPDATE ON employees FOR EACH ROW UPDATE employees SET employee_name=NULL;

--error ER_CANT_UPDATE_USED_TABLE_IN_SF_OR_TRG
DELETE FROM employees WHERE employee_id=1;

DROP TABLE employees;

--echo 
--echo 
CREATE TABLE employees (employee_id INT PRIMARY KEY, name VARCHAR(100));
INSERT INTO employees VALUES(1, 'Deepa');
INSERT INTO employees VALUES(2, 'Kushal');

CREATE TABLE departments (department_id INT PRIMARY KEY, dept_name VARCHAR(100));
INSERT INTO departments VALUES(1, 'Science');
INSERT INTO departments VALUES(2, 'English');

CREATE TABLE projects (project_id INT PRIMARY KEY, project_name VARCHAR(100));
INSERT INTO projects VALUES(1, 'Project1');
INSERT INTO projects VALUES(2, 'Project2');

CREATE TABLE assignments (
    assignment_id INT PRIMARY KEY, employee_id INT, department_id INT,
    project_id INT, assignment_date DATE,
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id) ON UPDATE CASCADE ON DELETE SET NULL,
    FOREIGN KEY (department_id) REFERENCES departments(department_id) ON UPDATE SET DEFAULT ON DELETE CASCADE,
    FOREIGN KEY (project_id) REFERENCES projects(project_id) ON UPDATE SET NULL ON DELETE SET DEFAULT);
INSERT INTO assignments VALUES(1, 1, 1, 1, '2025-01-01');
INSERT INTO assignments VALUES(2, 2, 2, 2, '2025-02-02');

CREATE TABLE triggered(v VARCHAR(25));
CREATE TRIGGER trig1 BEFORE DELETE on assignments FOR EACH ROW INSERT INTO triggered VALUES ('BEFORE-DELETE');
CREATE TRIGGER trig2 BEFORE UPDATE on assignments FOR EACH ROW DELETE FROM departments WHERE department_id=1;

--error ER_CANT_UPDATE_USED_TABLE_IN_FK_CASCADE
UPDATE employees SET employee_id=3 WHERE employee_id=1;
DROP TABLE employees, assignments, projects, departments, triggered;
SET ENABLE_CASCADE_TRIGGERS = DEFAULT;
--#
-- source: t/foreign_key_sql_self.test:5
CREATE TABLE self (pk INT PRIMARY KEY, fk1 INT, FOREIGN KEY (fk1) REFERENCES self (pk) ON UPDATE CASCADE ON DELETE CASCADE);
--#
-- source: t/foreign_key_sql_self.test:6
INSERT INTO self VALUES (1, NULL), (2, 1), (3, 2);
--#
-- source: t/foreign_key_sql_self.test:7
DELETE FROM self WHERE pk = 1;
--#
-- source: t/foreign_key_sql_self.test:18
UPDATE self SET pk=4 WHERE pk=3;
--#
-- source: t/foreign_key_sql_self.test:23
UPDATE self SET pk=5 WHERE pk=1;
--#
-- source: t/foreign_key_sql_self.test:25
SELECT * FROM self ORDER BY pk;
--#
-- source: t/foreign_key_sql_self.test:31
CREATE TABLE self (pk INT, fk1 INT, fk2 int, UNIQUE KEY(pk),
FOREIGN KEY (fk1) REFERENCES self (pk) ON UPDATE CASCADE ON DELETE CASCADE,
FOREIGN KEY (fk2) REFERENCES self (pk) ON UPDATE CASCADE ON DELETE CASCADE);
--#
-- source: t/foreign_key_sql_self.test:35
INSERT INTO self VALUES (1, NULL, NULL), (2, 1, NULL), (3, 2, 1);
--#
-- source: t/foreign_key_sql_self.test:37
INSERT INTO self VALUES (6, 1, 5);
--#
-- source: t/foreign_key_sql_self.test:39
INSERT INTO self VALUES (7, 5, 1);
--#
-- source: t/foreign_key_sql_self.test:41
DELETE FROM self WHERE pk=1;
--#
-- source: t/foreign_key_sql_self.test:46
CREATE TABLE self (pk INT, pfk1 INT, fk2 int, UNIQUE KEY(pk), UNIQUE KEY(pfk1),
FOREIGN KEY (pfk1) REFERENCES self (pk) ON UPDATE CASCADE ON DELETE CASCADE,
FOREIGN KEY (fk2) REFERENCES self (pfk1) ON UPDATE CASCADE ON DELETE CASCADE);
--#
-- source: t/foreign_key_sql_self.test:52
SELECT * FROM self;
--#
-- source: t/foreign_key_sql_self.test:56
CREATE TABLE self (pk INT, fk int, UNIQUE KEY(pk),
FOREIGN KEY (fk) REFERENCES self (pk) ON UPDATE CASCADE ON DELETE CASCADE);
--#
-- source: t/foreign_key_sql_self.test:59
INSERT INTO self VALUES (1, 1), (2, 2);
--#
-- source: t/foreign_key_sql_self.test:60
DELETE FROM self where pk = 1;
--#
-- source: t/foreign_key_sql_self.test:69
LOCK TABLES self WRITE;
--#
-- source: t/foreign_key_sql_self.test:75
CREATE TABLE self (pk INT PRIMARY KEY, fk1 INT, FOREIGN KEY (fk1) REFERENCES self (pk) ON DELETE SET NULL);
--#
-- source: t/foreign_key_sql_self.test:97
CREATE TABLE employees (eid INT PRIMARY KEY, name VARCHAR(64), dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES dept(dept_id) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_sql_self.test:99
CREATE TABLE dept (dept_id INT PRIMARY KEY, name VARCHAR(64), mgr_id INT,
    FOREIGN KEY (mgr_id) REFERENCES employees(eid) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_sql_self.test:101
INSERT INTO employees VALUES (1, 'name1', 10);
--#
-- source: t/foreign_key_sql_self.test:102
INSERT INTO employees VALUES (11, 'name11', 10);
--#
-- source: t/foreign_key_sql_self.test:103
INSERT INTO employees VALUES (2, 'name2', 20);
--#
-- source: t/foreign_key_sql_self.test:104
INSERT INTO employees VALUES (3, 'name3', 30);
--#
-- source: t/foreign_key_sql_self.test:105
INSERT INTO dept VALUES (10, 'dept10', 1);
--#
-- source: t/foreign_key_sql_self.test:106
INSERT INTO dept VALUES (20, 'dept20', 2);
--#
-- source: t/foreign_key_sql_self.test:107
INSERT INTO dept VALUES (30, 'dept30', 3);
--#
-- source: t/foreign_key_sql_self.test:109
DELETE FROM dept WHERE dept_id = 10;
--#
-- source: t/foreign_key_sql_self.test:110
UPDATE employees SET eid = 6 WHERE eid = 2;
--#
-- source: t/foreign_key_sql_self.test:111
SELECT * FROM dept;
--#
-- source: t/foreign_key_sql_self.test:112
SELECT * FROM employees;
--#
-- source: t/foreign_key_sql_self.test:113
DROP TABLE dept, employees;
--#
-- source: t/foreign_key_sql_self.test:119
CREATE TABLE t1(f1 INT, UNIQUE KEY(f1), FOREIGN KEY (f1) REFERENCES t2(f1) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_sql_self.test:120
CREATE TABLE t2(f1 INT, UNIQUE KEY(f1), FOREIGN KEY (f1) REFERENCES t1(f1) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_sql_self.test:124
DELETE FROM t1 WHERE f1=1;
--#
-- source: t/foreign_key_sql_self.test:127
UPDATE t1 SET f1=3 WHERE f1=2;
--#
-- source: t/foreign_key_sql_self.test:137
CREATE TABLE t1(f1 INT, UNIQUE KEY(f1), FOREIGN KEY (f1) REFERENCES t3(f1) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_sql_self.test:139
CREATE TABLE t3(f1 INT, UNIQUE KEY(f1), FOREIGN KEY (f1) REFERENCES t2(f1) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_sql_self.test:158
CREATE TABLE t1(f1 INT, UNIQUE KEY(f1));
--#
-- source: t/foreign_key_sql_self.test:159
CREATE TABLE t21(f1 INT, UNIQUE KEY(f1), FOREIGN KEY (f1) REFERENCES t1(f1) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_sql_self.test:160
CREATE TABLE t22(f1 INT, UNIQUE KEY(f1), FOREIGN KEY (f1) REFERENCES t1(f1) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_sql_self.test:161
CREATE TABLE t3(f1 INT, UNIQUE KEY(f1),
FOREIGN KEY (f1) REFERENCES t21(f1) ON DELETE CASCADE ON UPDATE CASCADE,
FOREIGN KEY (f1) REFERENCES t22(f1) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_sql_self.test:165
INSERT INTO t21 VALUES (1), (2);
--#
-- source: t/foreign_key_sql_self.test:166
INSERT INTO t22 VALUES (1), (2);
--#
-- source: t/foreign_key_sql_self.test:171
SELECT * FROM t21;
--#
-- source: t/foreign_key_sql_self.test:172
SELECT * FROM t22;
--#
-- source: t/foreign_key_sql_self.test:180
DROP TABLE t1, t21, t22, t3;
--#
-- source: t/foreign_key_sql_self.test:189
CREATE TABLE t3(f1 INT, f2 INT, UNIQUE KEY(f1), UNIQUE KEY(f2),
FOREIGN KEY (f1) REFERENCES t21(f1) ON DELETE CASCADE ON UPDATE CASCADE,
FOREIGN KEY (f2) REFERENCES t22(f1) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_sql_self.test:195
INSERT INTO t3 VALUES (1, 1), (2, 2);
--#
-- source: t/foreign_key_sql_self.test:212
CREATE TABLE t1(f1 int NOT NULL, f2 int NOT NULL, PRIMARY KEY (f1),
  FOREIGN KEY (f2) REFERENCES t2(f1) ON UPDATE CASCADE);
--#
-- source: t/foreign_key_sql_self.test:214
CREATE TABLE t2 (
  f1 int NOT NULL, f2 int NOT NULL, PRIMARY KEY (f1),
  FOREIGN KEY (f1) REFERENCES t1 (f1) ON UPDATE CASCADE);
--#
-- source: t/foreign_key_sql_self.test:217
INSERT INTO t1 values (1, 1);
--#
-- source: t/foreign_key_sql_self.test:218
INSERT INTO t2 values (1, 2);
--#
-- source: t/foreign_key_sql_self.test:221
UPDATE t1 SET f1=100 WHERE f1=1;
--#
-- source: t/foreign_key_sql_self.test:230
CREATE TABLE t1(f1 int NOT NULL, f2 int NOT NULL, f3 int DEFAULT NULL,
  PRIMARY KEY (f1, f2), UNIQUE KEY (f3),
  FOREIGN KEY (f3) REFERENCES t2(f2) ON UPDATE CASCADE);
--#
-- source: t/foreign_key_sql_self.test:233
CREATE TABLE t2 (
  f1 int NOT NULL, f2 int NOT NULL, f3 int DEFAULT NULL,
  PRIMARY KEY (f1, f2), UNIQUE KEY f2 (f2),
  FOREIGN KEY (f1, f2) REFERENCES t1 (f1, f2) ON UPDATE CASCADE);
--#
-- source: t/foreign_key_sql_self.test:237
INSERT INTO t1 values (1, 2, 2);
--#
-- source: t/foreign_key_sql_self.test:238
INSERT INTO t2 values (1, 2, 3);
--#
-- source: t/foreign_key_sql_self.test:241
UPDATE t1 SET f1=100, f2=101 WHERE f1=1 and f2=2;
--#
-- source: t/foreign_key_sql_trig.test:5
CREATE TABLE trg_event(id1 INT);
--#
-- source: t/foreign_key_sql_trig.test:7
CREATE TABLE child(idd1 INT, idd2 INT, FOREIGN KEY (idd1) REFERENCES parent(id1) ON DELETE CASCADE);
--#
-- source: t/foreign_key_sql_trig.test:11
CREATE TRIGGER trg1 BEFORE DELETE ON child
FOR EACH ROW BEGIN
    INSERT INTO trg_event VALUES (1);
END//

CREATE TRIGGER trg2 AFTER DELETE ON child
FOR EACH ROW BEGIN
    INSERT INTO trg_event VALUES (2);
END//
delimiter ;//

INSERT INTO parent VALUES (10, 10);
INSERT INTO parent VALUES (20, 20);
INSERT INTO parent VALUES (30, 30);
INSERT INTO child VALUES (10, 10);
INSERT INTO child VALUES (10, 20);
INSERT INTO child VALUES (20, 10);
INSERT INTO child VALUES (20, 20);
DELETE FROM parent WHERE id1 = 30;

--echo 
DELETE FROM parent WHERE id1 = 10;
SELECT * FROM child;
SELECT * FROM parent;
SELECT * FROM trg_event;
DROP TABLE trg_event;
DROP TABLE child, parent;

--echo 
CREATE TABLE parent(id1 INT PRIMARY KEY, id2 INT);
CREATE TABLE child(idd1 INT PRIMARY KEY, idd2 INT,
  FOREIGN KEY (idd2) REFERENCES parent(id1) ON UPDATE CASCADE ON DELETE CASCADE);
INSERT INTO parent VALUES (10, 10);
INSERT INTO parent VALUES (20, 20);
INSERT INTO parent VALUES (30, 30);
INSERT INTO child VALUES (10, 10);
INSERT INTO child VALUES (15, 10);
INSERT INTO child VALUES (20, 20);
INSERT INTO child VALUES (30, 30);

--echo 
delimiter;
--#
-- source: t/foreign_key_sql_trig.test:53
CREATE TRIGGER trg1 BEFORE DELETE ON parent
FOR EACH ROW BEGIN
    DELETE FROM child where idd1=OLD.id1;
END//

CREATE TRIGGER trg2 BEFORE UPDATE ON parent
FOR EACH ROW BEGIN
    UPDATE child SET idd1=NEW.id1+10 where idd1=OLD.id1;
END//
delimiter ;//

--echo 
DELETE FROM parent where id1 = 10;
UPDATE parent SET id1 = 40 where id1 = 20;
SELECT * FROM parent;
SELECT * FROM child;

DROP TABLE child, parent;

--echo 
CREATE TABLE parent(id1 INT PRIMARY KEY, id2 INT);
CREATE TABLE child(idd1 INT PRIMARY KEY, idd2 INT,
  FOREIGN KEY (idd2) REFERENCES parent(id1) ON UPDATE CASCADE ON DELETE CASCADE);
INSERT INTO parent VALUES (10, 10);
INSERT INTO parent VALUES (20, 20);
INSERT INTO parent VALUES (30, 30);
INSERT INTO parent VALUES (40, 40);
INSERT INTO child VALUES (10, 10);
INSERT INTO child VALUES (20, 20);

--echo 
delimiter;
--#
-- source: t/foreign_key_sql_trig.test:85
CREATE TRIGGER trg1 BEFORE INSERT ON child
FOR EACH ROW BEGIN
    INSERT INTO parent VALUES(NEW.idd1+100, NEW.idd2+100);
END//

CREATE TRIGGER trg2 BEFORE DELETE ON child
FOR EACH ROW BEGIN
    DELETE FROM parent where id1=OLD.idd2;
END//

CREATE TRIGGER trg3 BEFORE UPDATE ON child
FOR EACH ROW BEGIN
    UPDATE parent SET id1=NEW.idd2+100 where id1=OLD.idd2+10;
END//
delimiter ;//

INSERT INTO child values (30, 30);

--echo 
DELETE FROM child where idd2 = 10;
--echo 
UPDATE child SET idd2 = 40 where idd2 = 20;
SELECT * FROM parent;
SELECT * FROM child;

DROP TABLE child, parent;

--echo 
SET restrict_fk_on_non_standard_key = OFF;
CREATE TABLE trg_table(id1 INT);
CREATE TABLE parent(id1 INT PRIMARY KEY, id2 INT);
CREATE TABLE child(idd1 INT, idd2 INT,
  FOREIGN KEY (idd1) REFERENCES parent(id1) ON UPDATE CASCADE ON DELETE CASCADE);
CREATE TABLE grandchild(idd1 INT, idd2 INT,
  FOREIGN KEY (idd1) REFERENCES child(idd1) ON UPDATE CASCADE ON DELETE CASCADE);
SET restrict_fk_on_non_standard_key = ON;
INSERT INTO parent VALUES (10, 10);
INSERT INTO parent VALUES (20, 20);
INSERT INTO parent VALUES (30, 30);
INSERT INTO child VALUES (10, 10);
INSERT INTO child VALUES (20, 10);
INSERT INTO child VALUES (30, 10);
INSERT INTO grandchild VALUES (10, 10);
INSERT INTO grandchild VALUES (20, 10);
INSERT INTO grandchild VALUES (30, 10);
INSERT INTO trg_table VALUES (10);

delimiter;
--#
-- source: t/foreign_key_sql_trig.test:133
CREATE TRIGGER trg1 BEFORE DELETE ON trg_table
FOR EACH ROW BEGIN
    DELETE FROM parent where id1=20;
END//

CREATE TRIGGER trg2 AFTER DELETE ON trg_table
FOR EACH ROW BEGIN
    UPDATE parent SET id1=40 where id1=10;
END//
delimiter ;//

--echo 
--echo 

CREATE PROCEDURE test_proc_fk()
  DELETE FROM parent where id1=30;

--echo 
DELETE FROM trg_table where id1=10;
SELECT * FROM parent;
SELECT * FROM child;
SELECT * FROM grandchild;

--echo 
CALL test_proc_fk();
SELECT * FROM parent;
SELECT * FROM child;
SELECT * FROM grandchild;

DROP PROCEDURE test_proc_fk;
DROP TABLE trg_table;
DROP TABLE grandchild, child, parent;
--#
-- source: t/foreign_key_variable.test:24
SELECT @@SESSION.innodb_native_foreign_keys;
--#
-- source: t/foreign_key_variable.test:25
SELECT @@GLOBAL.innodb_native_foreign_keys;
--#
-- source: t/foreign_key_variable.test:38
CREATE TABLE t1 (f1 INT PRIMARY KEY, f2 INT);
--#
-- source: t/foreign_key_variable.test:39
CREATE TABLE t2 (f1 INT, f2 INT,
  FOREIGN KEY (f1) REFERENCES t1 (f1) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_variable.test:42
INSERT INTO t2 VALUES (1,1), (2,2), (3,3);
--#
-- source: t/foreign_key_variable.test:45
SELECT table_name, rows_deleted FROM sys.schema_table_statistics
  WHERE table_schema='test' ORDER BY table_name;
--#
-- source: t/foreign_key_variable.test:107
CREATE TABLE logtable (id INT PRIMARY KEY AUTO_INCREMENT, tbl_name VARCHAR(16), operation VARCHAR(16), val int);
--#
-- source: t/foreign_key_variable.test:109
CREATE TABLE t2 (f1 INT UNIQUE REFERENCES t1(f1) ON DELETE CASCADE);
--#
-- source: t/foreign_key_variable.test:111
INSERT INTO t2 VALUES (1), (2), (3), (4), (5);
--#
-- source: t/foreign_key_variable.test:112
CREATE TRIGGER t2_ad AFTER DELETE ON t2
    FOR EACH ROW INSERT INTO logtable(tbl_name, operation, val)
    VALUES ('t2', 'DELETE', OLD.f1);
--#
-- source: t/foreign_key_variable.test:126
SET enable_cascade_triggers = OFF;
--#
-- source: t/foreign_key_variable.test:128
SELECT * FROM logtable;
--#
-- source: t/foreign_key_variable.test:129
DELETE FROM logtable;
--#
-- source: t/foreign_key_variable.test:131
SET enable_cascade_triggers = ON;
--#
-- source: t/foreign_key_variable.test:132
DELETE FROM t1 WHERE f1 = 2;
--#
-- source: t/foreign_key_variable.test:147
DELETE FROM t1 WHERE f1 = 3;
--#
-- source: t/foreign_key_variable.test:157
DELETE FROM t1 WHERE f1 = 4;
--#
-- source: t/foreign_key_variable.test:161
DROP TABLE logtable, t1, t2;
--#
-- source: t/foreign_key_variable_myisam.test:9
CREATE TABLE t1(f1 INT PRIMARY KEY) ENGINE=MyISAM;
--#
-- source: t/foreign_key_variable_myisam.test:10
CREATE TABLE t2(f1 INT, f2 INT, FOREIGN KEY (f2) REFERENCES t1(f1) ON UPDATE CASCADE ON DELETE CASCADE) ENGINE=MyISAM;
--#
-- source: t/foreign_key_variable_myisam.test:13
INSERT INTO t2 VALUES (1, 999);
--#
-- source: t/foreign_key_variable_myisam.test:17
INSERT INTO t2 VALUES (10, 10);
--#
-- source: t/foreign_key_variable_myisam.test:18
UPDATE t1 SET f1 = 20 WHERE f1 = 10;
--#
-- source: t/foreign_key_variable_myisam.test:21
DELETE FROM t1 WHERE f1 = 20;
--#
-- source: t/fulltext.test:17
CREATE TABLE t1 (a VARCHAR(200), b TEXT, FULLTEXT (a,b)) charset utf8mb4;
--#
-- source: t/fulltext.test:18
INSERT INTO t1 VALUES('MySQL has now support', 'for full-text search'),
                       ('Full-text indexes', 'are called collections'),
                          ('Only MyISAM tables','support collections'),
             ('Function MATCH ... AGAINST()','is used to do a search'),
        ('Full-text search in MySQL', 'implements vector space model');
--#
-- source: t/fulltext.test:50
select * from t1 where MATCH(a,b) AGAINST ("indexes" IN BOOLEAN MODE WITH QUERY EXPANSION);
--#
-- source: t/fulltext.test:109
delete from t1 where a like "MySQL%";
--#
-- source: t/fulltext.test:118
create table t1 (a varchar(200) not null, fulltext (a));
--#
-- source: t/fulltext.test:119
insert t1 values ("aaa10 bbb20"), ("aaa20 bbb15"), ("aaa30 bbb10");
--#
-- source: t/fulltext.test:136
CREATE TABLE t1 (
  id int(11),
  ticket int(11),
  KEY ti (id),
  KEY tit (ticket)
) charset utf8mb4;
--#
-- source: t/fulltext.test:142
INSERT INTO t1 VALUES (2,3),(1,2);
--#
-- source: t/fulltext.test:144
CREATE TABLE t2 (
  ticket int(11),
  inhalt text,
  KEY tig (ticket),
  fulltext index tix (inhalt)
) charset utf8mb4;
--#
-- source: t/fulltext.test:150
INSERT INTO t2 VALUES (1,'foo'),(2,'bar'),(3,'foobar');
--#
-- source: t/fulltext.test:169
show keys from t2;
--#
-- source: t/fulltext.test:186
CREATE TABLE t3 (t int(11),i text,fulltext tix (t,i));
--#
-- source: t/fulltext.test:188
CREATE TABLE t3 (t int(11),i text,
                 j varchar(200) CHARACTER SET latin2,
                 fulltext tix (i,j));
--#
-- source: t/fulltext.test:192
CREATE TABLE t3 (
  ticket int(11),
  inhalt text,
  KEY tig (ticket),
  fulltext index tix (inhalt)
);
--#
-- source: t/fulltext.test:212
CREATE TABLE t1 (
  id int(11)  auto_increment,
  title varchar(100)  default '',
  PRIMARY KEY  (id),
  KEY ind5 (title)
) ENGINE=MyISAM;
--#
-- source: t/fulltext.test:219
CREATE FULLTEXT INDEX ft1 ON t1(title);
--#
-- source: t/fulltext.test:220
insert into t1 (title) values ('this is a test');
--#
-- source: t/fulltext.test:222
update t1 set title='this is A test' where id=1;
--#
-- source: t/fulltext.test:224
update t1 set title='this test once revealed a bug' where id=1;
--#
-- source: t/fulltext.test:226
update t1 set title=NULL where id=1;
--#
-- source: t/fulltext.test:232
CREATE TABLE t1 (a int(11), b text, FULLTEXT KEY (b)) ENGINE=MyISAM;
--#
-- source: t/fulltext.test:233
insert into t1 values (1,"I wonder why the fulltext index doesnt work?");
--#
-- source: t/fulltext.test:236
insert into t1 values (2,"fullaaa fullzzz");
--#
-- source: t/fulltext.test:241
CREATE TABLE t1 ( id int(11) NOT NULL auto_increment primary key, mytext text NOT NULL, FULLTEXT KEY mytext (mytext)) ENGINE=MyISAM;
--#
-- source: t/fulltext.test:242
INSERT INTO t1 VALUES (1,'my small mouse'),(2,'la-la-la'),(3,'It is so funny'),(4,'MySQL Tutorial');
--#
-- source: t/fulltext.test:243
select 8 from t1;
--#
-- source: t/fulltext.test:251
create table t1 (a text, fulltext key (a));
--#
-- source: t/fulltext.test:252
insert into t1 values ('aaaa');
--#
-- source: t/fulltext.test:262
create table t1 ( ref_mag text not null, fulltext (ref_mag));
--#
-- source: t/fulltext.test:265
alter table t1 change ref_mag ref_mag char (255) not null;
--#
-- source: t/fulltext.test:273
create table t1 (t1_id int(11) primary key, name varchar(32));
--#
-- source: t/fulltext.test:274
insert into t1 values (1, 'data1');
--#
-- source: t/fulltext.test:275
insert into t1 values (2, 'data2');
--#
-- source: t/fulltext.test:276
create table t2 (t2_id int(11) primary key, t1_id int(11), name varchar(32));
--#
-- source: t/fulltext.test:277
insert into t2 values (1, 1, 'xxfoo');
--#
-- source: t/fulltext.test:278
insert into t2 values (2, 1, 'xxbar');
--#
-- source: t/fulltext.test:279
insert into t2 values (3, 1, 'xxbuz');
--#
-- source: t/fulltext.test:293
insert into t1 select "xxxx yyyy zzzz";
--#
-- source: t/fulltext.test:301
CREATE TABLE t1 (t text character set utf8mb3 not null, fulltext(t));
--#
-- source: t/fulltext.test:318
alter table t1 modify t varchar(200) collate latin1_german2_ci not null;
--#
-- source: t/fulltext.test:328
CREATE TABLE t1 (s varchar(255), FULLTEXT (s)) DEFAULT CHARSET=utf8mb3;
--#
-- source: t/fulltext.test:338
CREATE TABLE t1 (h text, FULLTEXT (h));
--#
-- source: t/fulltext.test:339
INSERT INTO t1 VALUES ('Jesses Hasse Ling and his syncopators of Swing');
--#
-- source: t/fulltext.test:348
CREATE TABLE t1 ( a TEXT, FULLTEXT (a) );
--#
-- source: t/fulltext.test:349
INSERT INTO t1 VALUES ('testing ft_nlq_find_relevance');
--#
-- source: t/fulltext.test:358
create table t1 (a int primary key, b text, fulltext(b));
--#
-- source: t/fulltext.test:359
create table t2 (a int, b text);
--#
-- source: t/fulltext.test:360
insert t1 values (1, "aaaa"), (2, "bbbb");
--#
-- source: t/fulltext.test:361
insert t2 values (10, "aaaa"), (2, "cccc");
--#
-- source: t/fulltext.test:362
replace t1 select * from t2;
--#
-- source: t/fulltext.test:368
CREATE TABLE t1 (t VARCHAR(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci, FULLTEXT (t));
--#
-- source: t/fulltext.test:378
CREATE TABLE t1 (a VARCHAR(30), FULLTEXT(a));
--#
-- source: t/fulltext.test:379
INSERT INTO t1 VALUES('bbbbbbbbbbbbbbbbbbbbbbbbbbbbbb');
--#
-- source: t/fulltext.test:385
INSERT INTO t1 VALUES('testword\'\'');
--#
-- source: t/fulltext.test:392
INSERT INTO t1 VALUES('test\'s');
--#
-- source: t/fulltext.test:400
CREATE TABLE t1 (a VARCHAR(10000), FULLTEXT(a)) charset utf8mb4;
--#
-- source: t/fulltext.test:408
CREATE TABLE t1 (a TEXT, FULLTEXT KEY(a));
--#
-- source: t/fulltext.test:409
INSERT INTO t1 VALUES('test'),('test1'),('test');
--#
-- source: t/fulltext.test:410
PREPARE stmt from "SELECT a, FORMAT(MATCH(a) AGAINST('test1 test'),6) FROM t1 WHERE MATCH(a) AGAINST('test1 test')";
--#
-- source: t/fulltext.test:419
CREATE TABLE t1 (a VARCHAR(255), FULLTEXT(a));
--#
-- source: t/fulltext.test:429
CREATE TABLE t1(a TEXT);
--#
-- source: t/fulltext.test:430
INSERT INTO t1 VALUES(' aaaaa aaaa');
--#
-- source: t/fulltext.test:437
CREATE TABLE t1(a VARCHAR(20), FULLTEXT(a));
--#
-- source: t/fulltext.test:438
INSERT INTO t1 VALUES('Offside'),('City Of God');
--#
-- source: t/fulltext.test:449
create table t1(a text,b date,fulltext index(a))engine=myisam;
--#
-- source: t/fulltext.test:450
insert into t1 set a='water',b='2008-08-04';
--#
-- source: t/fulltext.test:458
CREATE TABLE t1 (a VARCHAR(255), b INT, FULLTEXT(a), KEY(b));
--#
-- source: t/fulltext.test:459
INSERT INTO t1 VALUES('test', 1),('test', 1),('test', 1),('test', 1),
                     ('test', 1),('test', 2),('test', 3),('test', 4);
--#
-- source: t/fulltext.test:485
CREATE TABLE t1(a CHAR(10));
--#
-- source: t/fulltext.test:486
INSERT INTO t1 VALUES('aaa15');
--#
-- source: t/fulltext.test:503
CREATE TABLE t1(a VARCHAR(64), FULLTEXT(a));
--#
-- source: t/fulltext.test:504
INSERT INTO t1 VALUES('awrd bwrd cwrd'),('awrd bwrd cwrd'),('awrd bwrd cwrd');
--#
-- source: t/fulltext.test:511
CREATE TABLE t1 (col text, FULLTEXT KEY full_text (col));
--#
-- source: t/fulltext.test:513
PREPARE s FROM 
  "SELECT MATCH (col) AGAINST('findme') FROM t1 ORDER BY MATCH (col) AGAINST('findme')"
  ;
--#
-- source: t/fulltext.test:530
CREATE TABLE t2(col1 TEXT);
--#
-- source: t/fulltext.test:550
CREATE TABLE t2 (a int, b2 char(10), FULLTEXT KEY b2 (b2));
--#
-- source: t/fulltext.test:551
INSERT INTO t2 VALUES (1,'Scargill');
--#
-- source: t/fulltext.test:553
CREATE TABLE t3 (a int, b int);
--#
-- source: t/fulltext.test:554
INSERT INTO t3 VALUES (1,1), (2,1);
--#
-- source: t/fulltext.test:583
CREATE TABLE t1 (a VARCHAR(4), FULLTEXT(a));
--#
-- source: t/fulltext.test:584
INSERT INTO t1 VALUES
('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),
('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),
('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),
('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),
('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),
('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),
('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),
('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),
('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),
('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),
('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),
('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),
('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),('cwrd'),('awrd'),('cwrd'),
('awrd');
--#
-- source: t/fulltext.test:607
CREATE TABLE t1(a CHAR(1),FULLTEXT(a));
--#
-- source: t/fulltext.test:614
CREATE TABLE t1(a CHAR(4), FULLTEXT(a));
--#
-- source: t/fulltext.test:615
INSERT INTO t1 VALUES('aaaa');
--#
-- source: t/fulltext.test:616
SET myisam_sort_buffer_size=4;
--#
-- source: t/fulltext.test:618
SET myisam_sort_buffer_size=@@global.myisam_sort_buffer_size;
--#
-- source: t/fulltext.test:625
CREATE TABLE t1(f1 VARCHAR(6) NOT NULL, FULLTEXT KEY(f1), UNIQUE(f1));
--#
-- source: t/fulltext.test:633
PREPARE stmt FROM
'SELECT 1 FROM t1 WHERE 1 >
 ALL((SELECT 1 FROM t1 RIGHT OUTER JOIN t1 a
 ON (MATCH(t1.f1) against (""))
 WHERE t1.f1 GROUP BY t1.f1)) xor f1';
--#
-- source: t/fulltext.test:644
PREPARE stmt FROM
'SELECT 1 FROM t1 WHERE 1 >
 ALL((SELECT 1 FROM t1 JOIN t1 a
 ON (MATCH(t1.f1) against (""))
 WHERE t1.f1 GROUP BY t1.f1))';
--#
-- source: t/fulltext.test:662
CREATE TABLE z(a INTEGER) engine=innodb;
--#
-- source: t/fulltext.test:672
DROP TABLE z, q;
--#
-- source: t/fulltext.test:682
CREATE TABLE t1(id INT, c CHAR(100) , FULLTEXT KEY `msg_idx` (`c`))
ENGINE INNODB;
--#
-- source: t/fulltext.test:751
INSERT INTO t1 VALUES ('abCD'),('ABCD');
--#
-- source: t/fulltext.test:789
CREATE TABLE t(x VARCHAR(10), FULLTEXT KEY (x));
--#
-- source: t/fulltext.test:799
INSERT INTO t VALUES (1);
--#
-- source: t/fulltext2.test:20
CREATE TABLE t1 (
  i int(10) unsigned not null auto_increment primary key,
  a varchar(255) not null,
  FULLTEXT KEY (a)
) ENGINE=MyISAM;
--#
-- source: t/fulltext2.test:53
repair table t1 quick;
--#
-- source: t/fulltext2.test:55
optimize table t1;
--#
-- source: t/fulltext2.test:73
insert t1 (a) values ('aaaxxx'),('aaayyy');
--#
-- source: t/fulltext2.test:75
insert t1 (a) values ('aaazzz'),('aaazzz'),('aaazzz'),('aaazzz'),('aaazzz');
--#
-- source: t/fulltext2.test:81
insert t1 (a) values ('aaaxxx 000000');
--#
-- source: t/fulltext2.test:91
select count(*) from t1 where a = 'aaaxxx';
--#
-- source: t/fulltext2.test:92
select count(*) from t1 where a = 'aaayyy';
--#
-- source: t/fulltext2.test:93
select count(*) from t1 where a = 'aaazzz';
--#
-- source: t/fulltext2.test:101
update t1 set a='aaazzz' where a = 'aaaxxx';
--#
-- source: t/fulltext2.test:102
update t1 set a='aaaxxx' where a = 'aaayyy';
--#
-- source: t/fulltext2.test:201
create table t1(a text,fulltext(a)) collate=utf8mb3_swedish_ci;
--#
-- source: t/fulltext2.test:218
delete from t1 limit 1;
--#
-- source: t/fulltext2.test:225
update t1 set a='ab c d';
--#
-- source: t/fulltext2.test:236
CREATE TABLE t1(a VARCHAR(255), FULLTEXT(a)) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3;
--#
-- source: t/fulltext3.test:20
CREATE TABLE t1(a VARCHAR(255) CHARACTER SET gbk, FULLTEXT(a));
--#
-- source: t/fulltext3.test:22
INSERT INTO t1 VALUES(0xF043616161),(0xBEF361616197C22061616161);
--#
-- source: t/fulltext3.test:24
DELETE FROM t1 LIMIT 1;
--#
-- source: t/fulltext3.test:35
CREATE TABLE t1(a VARCHAR(2) CHARACTER SET big5 COLLATE big5_chinese_ci,
FULLTEXT(a));
--#
-- source: t/fulltext3.test:37
INSERT INTO t1 VALUES(0xA3C2);
--#
-- source: t/fulltext_cache.test:17
CREATE TABLE t1 (
  id int(10) unsigned NOT NULL auto_increment,
  q varchar(255) default NULL,
  PRIMARY KEY (id)
);
--#
-- source: t/fulltext_cache.test:22
INSERT INTO t1 VALUES (1,'aaaaaaaaa dsaass de');
--#
-- source: t/fulltext_cache.test:23
INSERT INTO t1 VALUES (2,'ssde df s fsda sad er');
--#
-- source: t/fulltext_cache.test:24
CREATE TABLE t2 (
  id int(10) unsigned NOT NULL auto_increment,
  id2 int(10) unsigned default NULL,
  item varchar(255) default NULL,
  PRIMARY KEY (id),
  FULLTEXT KEY item(item)
);
--#
-- source: t/fulltext_cache.test:31
INSERT INTO t2 VALUES (1,1,'sushi');
--#
-- source: t/fulltext_cache.test:32
INSERT INTO t2 VALUES (2,1,'Bolo de Chocolate');
--#
-- source: t/fulltext_cache.test:33
INSERT INTO t2 VALUES (3,1,'Feijoada');
--#
-- source: t/fulltext_cache.test:34
INSERT INTO t2 VALUES (4,1,'Mousse de Chocolate');
--#
-- source: t/fulltext_cache.test:35
INSERT INTO t2 VALUES (5,2,'um copo de Vodka');
--#
-- source: t/fulltext_cache.test:36
INSERT INTO t2 VALUES (6,2,'um chocolate Snickers');
--#
-- source: t/fulltext_cache.test:37
INSERT INTO t2 VALUES (7,1,'Bife');
--#
-- source: t/fulltext_cache.test:38
INSERT INTO t2 VALUES (8,1,'Pizza de Salmao');
--#
-- source: t/fulltext_distinct.test:17
CREATE TABLE t1 (
 id mediumint unsigned NOT NULL auto_increment,
 tag char(6) NOT NULL default '',
 value text NOT NULL default '',
 PRIMARY KEY (id),
 KEY kt(tag),
 KEY kv(value(15)),
 FULLTEXT KEY kvf(value)
) ENGINE=MyISAM;
--#
-- source: t/fulltext_distinct.test:26
CREATE TABLE t2 (
 id_t2 mediumint unsigned NOT NULL default '0',
 id_t1 mediumint unsigned NOT NULL default '0',
 field_number tinyint unsigned NOT NULL default '0',
 PRIMARY KEY (id_t2,id_t1,field_number),
 KEY id_t1(id_t1)
) ENGINE=MyISAM;
--#
-- source: t/fulltext_distinct.test:34
INSERT INTO t1 (tag,value) VALUES ('foo123','bar111');
--#
-- source: t/fulltext_distinct.test:35
INSERT INTO t1 (tag,value) VALUES ('foo123','bar222');
--#
-- source: t/fulltext_distinct.test:36
INSERT INTO t1 (tag,value) VALUES ('bar345','baz333 ar');
--#
-- source: t/fulltext_distinct.test:38
INSERT INTO t2 VALUES (2231626,64280,0);
--#
-- source: t/fulltext_distinct.test:39
INSERT INTO t2 VALUES (2231626,64281,0);
--#
-- source: t/fulltext_distinct.test:40
INSERT INTO t2 VALUES (12346, 3, 1);
--#
-- source: t/fulltext_left_join.test:17
CREATE TABLE t1 (
       id           VARCHAR(80) NOT NULL PRIMARY KEY,
       sujet        VARCHAR(80),
       motsclefs    TEXT,
       texte        MEDIUMTEXT,
       FULLTEXT(sujet, motsclefs, texte)
);
--#
-- source: t/fulltext_left_join.test:24
INSERT INTO t1 VALUES('123','toto','essai','test');
--#
-- source: t/fulltext_left_join.test:25
INSERT INTO t1 VALUES('456','droit','penal','lawyer');
--#
-- source: t/fulltext_left_join.test:26
INSERT INTO t1 VALUES('789','aaaaa','bbbbb','cccccc');
--#
-- source: t/fulltext_left_join.test:27
CREATE TABLE t2 (
       id         VARCHAR(255) NOT NULL,
       author     VARCHAR(255) NOT NULL
);
--#
-- source: t/fulltext_left_join.test:31
INSERT INTO t2 VALUES('123', 'moi');
--#
-- source: t/fulltext_left_join.test:32
INSERT INTO t2 VALUES('123', 'lui');
--#
-- source: t/fulltext_left_join.test:33
INSERT INTO t2 VALUES('456', 'lui');
--#
-- source: t/fulltext_left_join.test:46
create table t1 (venue_id int(11) default null, venue_text varchar(255) default null, dt datetime default null) engine=myisam;
--#
-- source: t/fulltext_left_join.test:47
insert into t1 (venue_id, venue_text, dt) values (1, 'a1', '2003-05-23 19:30:00'),(null, 'a2', '2003-05-23 19:30:00');
--#
-- source: t/fulltext_left_join.test:48
create table t2 (name varchar(255) not null default '', entity_id int(11) not null auto_increment, primary key  (entity_id), fulltext key name (name)) engine=myisam;
--#
-- source: t/fulltext_left_join.test:49
insert into t2 (name, entity_id) values ('aberdeen town hall', 1), ('glasgow royal concert hall', 2), ('queen\'s hall, edinburgh', 3);
--#
-- source: t/fulltext_left_join.test:61
create table t1 (id int not null primary key, d char(200) not null, e char(200));
--#
-- source: t/fulltext_left_join.test:62
insert into t1 values (1, 'aword', null), (2, 'aword', 'bword'), (3, 'bword', null), (4, 'bword', 'aword'), (5, 'aword and bword', null);
--#
-- source: t/fulltext_left_join.test:64
create table t2 (m_id int not null, f char(200), key (m_id));
--#
-- source: t/fulltext_left_join.test:65
insert into t2 values (1, 'bword'), (3, 'aword'), (5, '');
--#
-- source: t/fulltext_left_join.test:74
CREATE TABLE t1 (
  id int(10) NOT NULL auto_increment,
  link int(10) default NULL,
  name mediumtext default NULL,
  PRIMARY KEY (id),
  FULLTEXT (name)
);
--#
-- source: t/fulltext_left_join.test:81
INSERT INTO t1 VALUES (1, 1, 'string');
--#
-- source: t/fulltext_left_join.test:82
INSERT INTO t1 VALUES (2, 0, 'string');
--#
-- source: t/fulltext_left_join.test:83
CREATE TABLE t2 (
    id int(10) NOT NULL auto_increment,
    name mediumtext default NULL,
    PRIMARY KEY (id),
    FULLTEXT (name)
);
--#
-- source: t/fulltext_left_join.test:89
INSERT INTO t2 VALUES (1, 'string');
--#
-- source: t/fulltext_left_join.test:104
CREATE TABLE t2 (b INT, c TEXT, KEY(b));
--#
-- source: t/fulltext_left_join.test:106
INSERT INTO t2(b,c) VALUES(2,'castle'),(3,'castle');
--#
-- source: t/fulltext_multi.test:14
CREATE TABLE t1 (
  a int(11) NOT NULL auto_increment,
  b text,
  c varchar(254) default NULL,
  PRIMARY KEY (a),
  FULLTEXT KEY bb(b),
  FULLTEXT KEY cc(c),
  FULLTEXT KEY a(b,c)
);
--#
-- source: t/fulltext_multi.test:24
INSERT INTO t1 VALUES (1,'lala lolo lili','oooo aaaa pppp');
--#
-- source: t/fulltext_multi.test:25
INSERT INTO t1 VALUES (2,'asdf fdsa','lkjh fghj');
--#
-- source: t/fulltext_multi.test:26
INSERT INTO t1 VALUES (3,'qpwoei','zmxnvb');
--#
-- source: t/fulltext_order_by.test:10
DROP TABLE IF EXISTS t1,t2,t3;
--#
-- source: t/fulltext_order_by.test:13
CREATE TABLE t1 (
  a INT AUTO_INCREMENT PRIMARY KEY,
  message CHAR(20),
  FULLTEXT(message)
) comment = 'original testcase by sroussey@network54.com';
--#
-- source: t/fulltext_order_by.test:18
INSERT INTO t1 (message) VALUES ("Testing"),("table"),("testbug"),
        ("steve"),("is"),("cool"),("steve is cool");
--#
-- source: t/fulltext_order_by.test:46
alter table t1 add key m (message);
--#
-- source: t/fulltext_order_by.test:55
CREATE TABLE t1 (
  a INT AUTO_INCREMENT PRIMARY KEY,
  message CHAR(20),
  FULLTEXT(message)
);
--#
-- source: t/fulltext_order_by.test:60
INSERT INTO t1 (message) VALUES ("testbug"),("testbug foobar");
--#
-- source: t/fulltext_order_by.test:66
CREATE TABLE t1 (
  id int(11) NOT NULL auto_increment,
  thread int(11) NOT NULL default '0',
  beitrag longtext NOT NULL,
  PRIMARY KEY  (id),
  KEY thread (thread),
  FULLTEXT KEY beitrag (beitrag)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 AUTO_INCREMENT=7923 ;
--#
-- source: t/fulltext_order_by.test:75
CREATE TABLE t2 (
  id int(11) NOT NULL auto_increment,
  text varchar(100) NOT NULL default '',
  PRIMARY KEY  (id),
  KEY text (text)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 AUTO_INCREMENT=63 ;
--#
-- source: t/fulltext_order_by.test:82
CREATE TABLE t3 (
  id int(11) NOT NULL auto_increment,
  forum int(11) NOT NULL default '0',
  betreff varchar(70) NOT NULL default '',
  PRIMARY KEY  (id),
  KEY forum (forum),
  FULLTEXT KEY betreff (betreff)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 AUTO_INCREMENT=996 ;
--#
-- source: t/fulltext_plugin.test:15
CREATE TABLE t1(a TEXT, b TEXT, FULLTEXT(a) WITH PARSER simple_parser);
--#
-- source: t/fulltext_plugin.test:16
ALTER TABLE t1 ADD FULLTEXT(b) WITH PARSER simple_parser;
--#
-- source: t/fulltext_update.test:13
drop table if exists test;
--#
-- source: t/fulltext_update.test:16
CREATE TABLE test (
  gnr INT(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  url VARCHAR(80) DEFAULT '' NOT NULL,
  shortdesc VARCHAR(200) DEFAULT '' NOT NULL,
  longdesc text DEFAULT '' NOT NULL,
  description VARCHAR(80) DEFAULT '' NOT NULL,
  name VARCHAR(80) DEFAULT '' NOT NULL,
  FULLTEXT(url,description,shortdesc,longdesc),
  PRIMARY KEY(gnr)
);
--#
-- source: t/fulltext_update.test:27
insert into test (url,shortdesc,longdesc,description,name) VALUES 
("http:/test.at", "kurz", "lang","desc", "name");
--#
-- source: t/fulltext_update.test:29
insert into test (url,shortdesc,longdesc,description,name) VALUES 
("http:/test.at", "kurz", "","desc", "name");
--#
-- source: t/fulltext_update.test:31
update test set url='test', description='ddd', name='nam' where gnr=2;
--#
-- source: t/fulltext_update.test:32
update test set url='test', shortdesc='ggg', longdesc='mmm', 
description='ddd', name='nam' where gnr=2;
--#
-- source: t/fulltext_update.test:34
check table test;
--#
-- source: t/fulltext_update.test:35
drop table test;
--#
-- source: t/fulltext_var.test:19
show variables like "ft\_%";
--#
-- source: t/fulltext_var.test:21
create table t1 (b text not null);
--#
-- source: t/fulltext_var.test:22
insert t1 values ('aaaaaa bbbbbb cccccc');
--#
-- source: t/fulltext_var.test:23
insert t1 values ('bbbbbb cccccc');
--#
-- source: t/fulltext_var.test:24
insert t1 values ('aaaaaa cccccc');
--#
-- source: t/fulltext_var.test:27
set ft_boolean_syntax=' +-><()~*:""&|';
--#
-- source: t/func_aes.test:10
SELECT @@block_encryption_mode;
--#
-- source: t/func_aes.test:13
SELECT TO_BASE64(AES_ENCRYPT('a', 'b'));
--#
-- source: t/func_aes.test:16
SELECT LENGTH(AES_ENCRYPT('a', 'b'));
--#
-- source: t/func_aes.test:19
SELECT CHARSET(AES_ENCRYPT('a', 'b'));
--#
-- source: t/func_aes.test:22
SELECT AES_ENCRYPT('a', 'b') = AES_ENCRYPT('a', 'b');
--#
-- source: t/func_aes.test:28
SELECT AES_ENCRYPT('a', NULL);
--#
-- source: t/func_aes.test:29
SELECT AES_ENCRYPT(NULL, 'a');
--#
-- source: t/func_aes.test:30
SELECT AES_ENCRYPT(NULL, NULL);
--#
-- source: t/func_aes.test:33
SELECT TO_BASE64(AES_ENCRYPT('a', 0));
--#
-- source: t/func_aes.test:34
SELECT TO_BASE64(AES_ENCRYPT('a', 12.04));
--#
-- source: t/func_aes.test:35
SELECT TO_BASE64(AES_ENCRYPT(0, 'a'));
--#
-- source: t/func_aes.test:36
SELECT TO_BASE64(AES_ENCRYPT(12.04, 'a'));
--#
-- source: t/func_aes.test:37
SELECT TO_BASE64(AES_ENCRYPT(0, 0));
--#
-- source: t/func_aes.test:38
SELECT TO_BASE64(AES_ENCRYPT(12.04, 12.04));
--#
-- source: t/func_aes.test:44
SELECT AES_ENCRYPT('a', 12.04) = AES_ENCRYPT('a', '12.04');
--#
-- source: t/func_aes.test:45
SELECT AES_ENCRYPT('a', 0) = AES_ENCRYPT('a', '0');
--#
-- source: t/func_aes.test:46
SELECT AES_ENCRYPT(12.04, 'a') = AES_ENCRYPT('12.04', 'a');
--#
-- source: t/func_aes.test:47
SELECT AES_ENCRYPT(0, 'a') = AES_ENCRYPT('0', 'a');
--#
-- source: t/func_aes.test:48
SELECT AES_ENCRYPT('\x0Z', 'a') = AES_ENCRYPT('\x0Z', 'a');
--#
-- source: t/func_aes.test:49
SELECT AES_ENCRYPT('a', '\x0Z') = AES_ENCRYPT('a', '\x0Z');
--#
-- source: t/func_aes.test:52
SELECT AES_ENCRYPT('a', '\x0Y') = AES_ENCRYPT('a', '\x0Z');
--#
-- source: t/func_aes.test:53
SELECT AES_ENCRYPT('\x0Y', 'a') = AES_ENCRYPT('\x0Z', 'a');
--#
-- source: t/func_aes.test:59
SELECT AES_ENCRYPT('a', 'a') = AES_ENCRYPT('b', 'a');
--#
-- source: t/func_aes.test:60
SELECT AES_ENCRYPT('a', 'a') = AES_ENCRYPT('a', 'b');
--#
-- source: t/func_aes.test:61
SELECT AES_ENCRYPT('a', 'a') = AES_ENCRYPT('aa', 'a');
--#
-- source: t/func_aes.test:62
SELECT AES_ENCRYPT('a', 'a') = AES_ENCRYPT('a', 'aa');
--#
-- source: t/func_aes.test:63
SELECT AES_ENCRYPT('a', 'a') = AES_ENCRYPT(REPEAT('a',1000), 'a');
--#
-- source: t/func_aes.test:64
SELECT AES_ENCRYPT('a', 'a') = AES_ENCRYPT('a', REPEAT('a',1000));
--#
-- source: t/func_aes.test:69
CREATE TABLE t1 (a BINARY(16) PRIMARY KEY);
--#
-- source: t/func_aes.test:72
INSERT INTO t1 VALUES (AES_ENCRYPT('a','a'));
--#
-- source: t/func_aes.test:79
INSERT INTO t1 VALUES (AES_ENCRYPT('b','a'));
--#
-- source: t/func_aes.test:82
SELECT COUNT(*) FROM t1 WHERE a = AES_ENCRYPT('a', 'a');
--#
-- source: t/func_aes.test:85
SELECT COUNT(*) FROM t1 WHERE a = AES_ENCRYPT('b', 'a');
--#
-- source: t/func_aes.test:88
SELECT COUNT(*) FROM t1 WHERE a = AES_ENCRYPT('c', 'a');
--#
-- source: t/func_aes.test:89
SELECT COUNT(*) FROM t1 WHERE a = AES_ENCRYPT('a', 'c');
--#
-- source: t/func_aes.test:91
SELECT TO_BASE64(a) FROM t1 ORDER BY a;
--#
-- source: t/func_aes.test:100
SELECT AES_ENCRYPT('a', 'a') = AES_ENCRYPT('a', 'a', REPEAT('a', 16));
--#
-- source: t/func_aes.test:101
SELECT AES_ENCRYPT('a', 'a') = AES_ENCRYPT('a', 'a', REPEAT('b', 16));
--#
-- source: t/func_aes.test:104
SELECT TO_BASE64(AES_ENCRYPT('a', 'a', 'a'));
--#
-- source: t/func_aes.test:107
SELECT TO_BASE64(AES_ENCRYPT('a', 'a', NULL));
--#
-- source: t/func_aes.test:108
SELECT TO_BASE64(AES_ENCRYPT('a', 'a', REPEAT('a', 1024)));
--#
-- source: t/func_aes.test:109
SELECT TO_BASE64(AES_ENCRYPT('a', 'a', RANDOM_BYTES(16)));
--#
-- source: t/func_aes.test:116
SELECT LENGTH(RANDOM_BYTES(1));
--#
-- source: t/func_aes.test:119
SELECT CHARSET(RANDOM_BYTES(1));
--#
-- source: t/func_aes.test:123
SELECT RANDOM_BYTES(1000000000000);
--#
-- source: t/func_aes.test:126
SELECT LENGTH(RANDOM_BYTES(0));
--#
-- source: t/func_aes.test:132
SELECT CHARSET(AES_DECRYPT(AES_ENCRYPT('a', 'a'), 'a'));
--#
-- source: t/func_aes.test:135
SELECT LENGTH(AES_DECRYPT(AES_ENCRYPT('a', 'a'), 'a'));
--#
-- source: t/func_aes.test:138
SELECT AES_DECRYPT(AES_ENCRYPT('a','a'), 'a') = 'a';
--#
-- source: t/func_aes.test:145
SELECT AES_DECRYPT(NULL, 'a');
--#
-- source: t/func_aes.test:146
SELECT AES_DECRYPT('a', NULL);
--#
-- source: t/func_aes.test:147
SELECT AES_DECRYPT(NULL, NULL);
--#
-- source: t/func_aes.test:153
SELECT 'a' = AES_DECRYPT(AES_ENCRYPT('a', 'a'), 'a', NULL);
--#
-- source: t/func_aes.test:154
SELECT 'a' = AES_DECRYPT(AES_ENCRYPT('a', 'a'), 'a', REPEAT('a',16));
--#
-- source: t/func_aes.test:155
SELECT 'a' = AES_DECRYPT(AES_ENCRYPT('a', 'a'), 'a', REPEAT('a',100));
--#
-- source: t/func_aes.test:158
SELECT TO_BASE64(AES_DECRYPT(AES_ENCRYPT('a', 'a'), 'a', 'a'));
--#
-- source: t/func_aes.test:163
CREATE TABLE aes_ecb(a VARBINARY(16), b128 CHAR(16), b192 CHAR(16), b256 CHAR(16)) charset latin1;
--#
-- source: t/func_aes.test:166
SET SESSION block_encryption_mode='aes-128-ecb';
--#
-- source: t/func_aes.test:167
UPDATE aes_ecb SET b128 = AES_ENCRYPT(a, 'a');
--#
-- source: t/func_aes.test:169
SET SESSION block_encryption_mode='aes-192-ecb';
--#
-- source: t/func_aes.test:170
UPDATE aes_ecb SET b192 = AES_ENCRYPT(a, 'a');
--#
-- source: t/func_aes.test:172
SET SESSION block_encryption_mode='aes-256-ecb';
--#
-- source: t/func_aes.test:173
UPDATE aes_ecb SET b256 = AES_ENCRYPT(a, 'a');
--#
-- source: t/func_aes.test:176
SELECT COUNT(*) FROM aes_ecb WHERE b128 = b192 OR B192 = b256 OR b128=b256;
--#
-- source: t/func_aes.test:181
SELECT COUNT(*) FROM aes_ecb WHERE a = AES_DECRYPT(b256, 'a');
--#
-- source: t/func_aes.test:184
SELECT COUNT(*) FROM aes_ecb WHERE a = AES_DECRYPT(b256, 'b');
--#
-- source: t/func_aes.test:189
SELECT COUNT(*) FROM aes_ecb WHERE a = AES_DECRYPT(b192, 'a');
--#
-- source: t/func_aes.test:192
SELECT COUNT(*) FROM aes_ecb WHERE a = AES_DECRYPT(b192, 'b');
--#
-- source: t/func_aes.test:197
SELECT COUNT(*) FROM aes_ecb WHERE a = AES_DECRYPT(b128, 'a');
--#
-- source: t/func_aes.test:200
SELECT COUNT(*) FROM aes_ecb WHERE a = AES_DECRYPT(b128, 'b');
--#
-- source: t/func_aes.test:203
SET SESSION block_encryption_mode=DEFAULT;
--#
-- source: t/func_aes.test:204
DROP TABLE aes_ecb;
--#
-- source: t/func_aes.test:219
SELECT RANDOM_BYTES(2147483647 - 9);
--#
-- source: t/func_aes_cfb1.test:7
SET SESSION block_encryption_mode='aes-128-cfb1';
--#
-- source: t/func_aes_cfb1.test:14
SET SESSION block_encryption_mode=default;
--#
-- source: t/func_aes_cfb128.test:7
SET SESSION block_encryption_mode='aes-128-cfb128';
--#
-- source: t/func_aes_cfb8.test:7
SET SESSION block_encryption_mode='aes-128-cfb8';
--#
-- source: t/func_aes_kdf_hkdf.test:7
SELECT TO_BASE64(AES_ENCRYPT('my_text', 'my_key_string', '', 'hkdf'));
--#
-- source: t/func_aes_kdf_hkdf.test:9
SELECT LENGTH(AES_ENCRYPT('my_text', 'my_key_string', '', 'hkdf'));
--#
-- source: t/func_aes_kdf_hkdf.test:11
SELECT CHARSET(AES_ENCRYPT('my_text', 'my_key_string', '', 'hkdf'));
--#
-- source: t/func_aes_kdf_hkdf.test:13
SELECT AES_ENCRYPT('my_text', 'my_key_string', '', 'hkdf') = AES_ENCRYPT('my_text', 'my_key_string', '', 'hkdf');
--#
-- source: t/func_aes_kdf_hkdf.test:17
SELECT AES_ENCRYPT('my_text', repeat("x",32), '', 'hkdf') = AES_ENCRYPT('my_text', repeat("y",32), '', 'hkdf');
--#
-- source: t/func_aes_kdf_hkdf.test:20
SELECT AES_ENCRYPT('my_text', repeat("x",32), '', 'hkdf') = AES_ENCRYPT('my_text', '\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0', '', 'hkdf');
--#
-- source: t/func_aes_kdf_hkdf.test:23
select TO_BASE64(AES_ENCRYPT('my_text','my_key_string', '', 'hkdf'));
--#
-- source: t/func_aes_kdf_hkdf.test:24
select TO_BASE64(AES_ENCRYPT('my_text','my_key_string', '', 'hkdf', 'salt'));
--#
-- source: t/func_aes_kdf_hkdf.test:25
select TO_BASE64(AES_ENCRYPT('my_text','my_key_string', '', 'hkdf', 'salt', 'info'));
--#
-- source: t/func_aes_kdf_hkdf.test:26
SELECT 'my_text' = AES_DECRYPT(AES_ENCRYPT('my_text', 'my_key_string', '', 'hkdf'), 'my_key_string', '', 'hkdf');
--#
-- source: t/func_aes_kdf_hkdf.test:29
SELECT 'my_text' = AES_DECRYPT(AES_ENCRYPT('my_text','my_key_string', '', 'hkdf', 10001), 'my_key_string', '', 'hkdf', 10001);
--#
-- source: t/func_aes_kdf_hkdf.test:30
SELECT 'my_text' = AES_DECRYPT(AES_ENCRYPT('my_text','my_key_string', '', 'hkdf', 10001, 2000), 'my_key_string', '', 'hkdf', 10001, 2000);
--#
-- source: t/func_aes_kdf_hkdf.test:34
select aes_encrypt("foo",repeat("x",16),NULL,'hKdF');
--#
-- source: t/func_aes_kdf_hkdf.test:37
SET @IV=REPEAT('a', 16);
--#
-- source: t/func_aes_kdf_hkdf.test:39
SELECT @@session.block_encryption_mode INTO @save_block_encryption_mode;
--#
-- source: t/func_aes_kdf_hkdf.test:41
SELECT 'my_text' = AES_DECRYPT(AES_ENCRYPT('my_text', 'my_key_string', @IV, 'hkdf'), 'my_key_string', @IV, 'hkdf');
--#
-- source: t/func_aes_kdf_hkdf.test:42
SELECT 'my_text' = AES_DECRYPT(AES_ENCRYPT('my_text', 'my_key_string', @IV, 'hkdf', 'salt'), 'my_key_string', @IV, 'hkdf', 'salt');
--#
-- source: t/func_aes_kdf_hkdf.test:43
SELECT 'my_text' = AES_DECRYPT(AES_ENCRYPT('my_text', 'my_key_string', @IV, 'hkdf', 'salt', 'info'), 'my_key_string', @IV, 'hkdf', 'salt', 'info');
--#
-- source: t/func_aes_kdf_hkdf.test:44
SET SESSION block_encryption_mode=@save_block_encryption_mode;
--#
-- source: t/func_aes_kdf_pbkdf2_hmac.test:5
SELECT TO_BASE64(AES_ENCRYPT('my_text', 'my_key_string', '', 'pbkdf2_hmac'));
--#
-- source: t/func_aes_kdf_pbkdf2_hmac.test:7
SELECT LENGTH(AES_ENCRYPT('my_text', 'my_key_string', '', 'pbkdf2_hmac'));
--#
-- source: t/func_aes_kdf_pbkdf2_hmac.test:9
SELECT CHARSET(AES_ENCRYPT('my_text', 'my_key_string', '', 'pbkdf2_hmac'));
--#
-- source: t/func_aes_kdf_pbkdf2_hmac.test:11
SELECT AES_ENCRYPT('my_text', 'my_key_string', '', 'pbkdf2_hmac') = AES_ENCRYPT('my_text', 'my_key_string', '', 'pbkdf2_hmac');
--#
-- source: t/func_aes_kdf_pbkdf2_hmac.test:14
select TO_BASE64(AES_ENCRYPT('my_text','my_key_string', '', 'pbkdf2_hmac'));
--#
-- source: t/func_aes_kdf_pbkdf2_hmac.test:15
select TO_BASE64(AES_ENCRYPT('my_text','my_key_string', '', 'pbkdf2_hmac', 'salt'));
--#
-- source: t/func_aes_kdf_pbkdf2_hmac.test:16
select TO_BASE64(AES_ENCRYPT('my_text','my_key_string', '', 'pbkdf2_hmac', 'salt', '10001'));
--#
-- source: t/func_aes_kdf_pbkdf2_hmac.test:17
SELECT 'my_text' = AES_DECRYPT(AES_ENCRYPT('my_text', 'my_key_string', '', 'pbkdf2_hmac'), 'my_key_string', '', 'pbkdf2_hmac');
--#
-- source: t/func_aes_kdf_pbkdf2_hmac.test:22
SELECT AES_ENCRYPT('my_text', repeat("x",32), '') = AES_ENCRYPT('my_text', repeat("y",32), '');
--#
-- source: t/func_aes_kdf_pbkdf2_hmac.test:25
SELECT AES_ENCRYPT('my_text', repeat("x",32), '', 'pbkdf2_hmac') = AES_ENCRYPT('my_text', repeat("y",32), '', 'pbkdf2_hmac');
--#
-- source: t/func_aes_kdf_pbkdf2_hmac.test:28
SELECT AES_ENCRYPT('my_text', repeat("x",32), '', 'pbkdf2_hmac') = AES_ENCRYPT('my_text', '\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0', '', 'pbkdf2_hmac');
--#
-- source: t/func_aes_kdf_pbkdf2_hmac.test:31
SELECT 'my_text' = AES_DECRYPT(AES_ENCRYPT('my_text', 'my_key_string', '', 'pbkdf2_hmac', 4000, '10001'), 'my_key_string', '', 'pbkdf2_hmac',4000, '10001');
--#
-- source: t/func_aes_kdf_pbkdf2_hmac.test:32
SELECT 'my_text' = AES_DECRYPT(AES_ENCRYPT('my_text', 'my_key_string', '', 'pbkdf2_hmac', 4000, 10001), 'my_key_string', '', 'pbkdf2_hmac',4000, 10001);
--#
-- source: t/func_aes_kdf_pbkdf2_hmac.test:38
select AES_ENCRYPT('my_text','my_key_string', '', 'invalid');
--#
-- source: t/func_aes_kdf_pbkdf2_hmac.test:41
select AES_ENCRYPT('my_text', repeat("x",32));
--#
-- source: t/func_aes_kdf_pbkdf2_hmac.test:44
select AES_ENCRYPT('my_text', 'my_key');
--#
-- source: t/func_aes_kdf_pbkdf2_hmac.test:48
select AES_ENCRYPT('my_text','my_key_string', '', 'pbkdf2_hmac', 'salt', '100');
--#
-- source: t/func_aes_kdf_pbkdf2_hmac.test:52
select AES_ENCRYPT('my_text','my_key_string', '', 'pbkdf2_hmac', 'salt', 'aa');
--#
-- source: t/func_aes_kdf_pbkdf2_hmac.test:56
select aes_encrypt("foo",repeat("x",16),NULL,repeat("1",10000000000));
--#
-- source: t/func_aes_kdf_pbkdf2_hmac.test:60
select aes_encrypt("foo",repeat("x",16),NULL,repeat("1",300));
--#
-- source: t/func_aes_kdf_pbkdf2_hmac.test:64
select aes_encrypt("foo",repeat("x",16),NULL,'pbkdf2_HMac');
--#
-- source: t/func_aes_kdf_pbkdf2_hmac.test:75
SELECT 'my_text' = AES_DECRYPT(AES_ENCRYPT('my_text', 'my_key_string', @IV, 'pbkdf2_hmac'), 'my_key_string', @IV, 'pbkdf2_hmac');
--#
-- source: t/func_aes_kdf_pbkdf2_hmac.test:76
SELECT 'my_text' = AES_DECRYPT(AES_ENCRYPT('my_text', 'my_key_string', @IV, 'pbkdf2_hmac', 'salt'), 'my_key_string', @IV, 'pbkdf2_hmac', 'salt');
--#
-- source: t/func_aes_kdf_pbkdf2_hmac.test:77
SELECT 'my_text' = AES_DECRYPT(AES_ENCRYPT('my_text', 'my_key_string', @IV, 'pbkdf2_hmac', 'salt', '10001'), 'my_key_string', @IV, 'pbkdf2_hmac', 'salt', '10001');
--#
-- source: t/func_aes_misc.test:5
SET @IV='abcd1234efgh5678';
--#
-- source: t/func_aes_misc.test:6
SET @KEYS=REPEAT('c', 16);
--#
-- source: t/func_aes_misc.test:7
SET @ENCSTR=REPEAT('d', 256);
--#
-- source: t/func_aes_misc.test:13
SELECT @@global.block_encryption_mode;
--#
-- source: t/func_aes_misc.test:14
SELECT @@session.block_encryption_mode;
--#
-- source: t/func_aes_misc.test:24
CREATE TABLE t1(f1 varchar(256));
--#
-- source: t/func_aes_misc.test:25
INSERT INTO t1 values(@ENCSTR);
--#
-- source: t/func_aes_misc.test:33
CREATE TABLE t1(f1 varchar(256)) engine=InnoDB;
--#
-- source: t/func_aes_misc.test:109
select LENGTH(RANDOM_BYTES(1))=1;
--#
-- source: t/func_aes_misc.test:111
select LENGTH(RANDOM_BYTES(1024))=1024;
--#
-- source: t/func_aes_misc.test:112
SET @KEYS=RANDOM_BYTES(1);
--#
-- source: t/func_aes_misc.test:113
SET @KEYS=RANDOM_BYTES(1024);
--#
-- source: t/func_aes_misc.test:116
select RANDOM_BYTES(0);
--#
-- source: t/func_aes_misc.test:119
select RANDOM_BYTES(1025);
--#
-- source: t/func_aes_misc.test:123
SET @IV='abcdefghijklmnophelloworldworldisgreat';
--#
-- source: t/func_aes_misc.test:124
SET @IV1='abcdefghijklmnopqrstuvwxyz';
--#
-- source: t/func_aes_misc.test:125
SET @KEYS='helloworld';
--#
-- source: t/func_aes_misc.test:126
SET @ENCSTR=REPEAT('K',100);
--#
-- source: t/func_aes_misc.test:127
SET @@session.block_encryption_mode = 'aes-256-cbc';
--#
-- source: t/func_aes_misc.test:134
SET @IV='ijkl8765mnop2345';
--#
-- source: t/func_aes_misc.test:135
SET @KEYS='helloworld1234567890';
--#
-- source: t/func_aes_misc.test:136
SET @ENCSTR=REPEAT('J',255);
--#
-- source: t/func_aes_misc.test:138
SET @@session.block_encryption_mode = 'aes-128-ecb';
--#
-- source: t/func_aes_misc.test:141
CREATE TABLE t1(f1 varchar(256)) charset latin1;
--#
-- source: t/func_aes_misc.test:145
SET @@session.block_encryption_mode = 'aes-192-ecb';
--#
-- source: t/func_aes_misc.test:150
SET @@session.block_encryption_mode = 'aes-256-ecb';
--#
-- source: t/func_aes_misc.test:155
SET @@session.block_encryption_mode = 'aes-128-cbc';
--#
-- source: t/func_aes_misc.test:160
SET @@session.block_encryption_mode = 'aes-192-cbc';
--#
-- source: t/func_aes_misc.test:174
SET @@session.block_encryption_mode = DEFAULT;
--#
-- source: t/func_aes_ofb.test:7
SET SESSION block_encryption_mode='aes-128-ofb';
--#
-- source: t/func_at_time_zone.test:5
SET time_zone = '+01:00';
--#
-- source: t/func_at_time_zone.test:19
CREATE TABLE t1 ( a TIMESTAMP, b DATETIME );
--#
-- source: t/func_at_time_zone.test:21
INSERT INTO t1 VALUES ( '2019-10-10 10:11:12+00:00', '2019-10-10 10:11:12+00:00' );
--#
-- source: t/func_at_time_zone.test:30
SET time_zone = '+12:34';
--#
-- source: t/func_at_time_zone.test:42
SET time_zone = DEFAULT;
--#
-- source: t/func_at_time_zone.test:49
RENAME TABLE mysql.time_zone TO time_zone_backup;
--#
-- source: t/func_at_time_zone.test:51
CREATE TABLE t1 ( a TIMESTAMP );
--#
-- source: t/func_at_time_zone.test:57
RENAME TABLE time_zone_backup TO mysql.time_zone;
--#
-- source: t/func_at_time_zone.test:69
SHOW CREATE TABLE t0;
--#
-- source: t/func_between.test:6
DO 1 BETWEEN TO_BASE64(PERIOD_ADD(1207980960, 2383)) AND 0x43c98093;
--#
-- source: t/func_bitwise_ops.test:4
CREATE TABLE t(id int, vbin1 varbinary(32), vbin2 varbinary(32));
--#
-- source: t/func_bitwise_ops.test:5
INSERT INTO t VALUES
(1, x'59', x'6a'),
(2, x'5939', x'6ac3'),
(3, x'5939a998', x'6ac35d2a'),
(4, x'5939a99861154f35', x'6ac35d2a3ab34bda'),
(5, x'5939a99861154f3587d5440618e9b28b', x'6ac35d2a3ab34bda8ac412ea0141852c'),
(6, x'5939a99861154f3587d5440618e9b28b166181c5ca514ab1b8e9c970ae5e421a', x'6ac35d2a3ab34bda8ac412ea0141852c3c8e38bb19934a7092a40bb19db13a80'),
(7, x'5939a99861154f3587d5440618e9b28b', x'8ac412ea0141852c'),
(8, x'5939a99861154f35', x'6ac35d2a3ab34bda8ac412ea0141852c');
--#
-- source: t/func_bitwise_ops.test:19
SELECT HEX(vbin1 & vbin2), HEX(vbin1 | vbin2), HEX(vbin1 ^ vbin2),
  HEX(~vbin1), HEX(vbin1 << 3), HEX(vbin2 >> 3), BIT_COUNT(vbin1)
FROM t
WHERE id in(1,2,3,4,5,6);
--#
-- source: t/func_bitwise_ops.test:26
SELECT vbin1 & vbin2, vbin1 | vbin2, vbin1 ^ vbin2, ~vbin1, vbin1 << 3, vbin2 >> 3
FROM t
WHERE id in(1,2,3,4,5,6);
--#
-- source: t/func_bitwise_ops.test:31
SELECT (vbin1 & vbin2)=0x4801090820114B1082C40002004180081400008108114A3090A009308C100200, (vbin1 | vbin2)=0x7BFBFDBA7BB74FFF8FD556EE19E9B7AF3EEFB9FFDBD34AF1BAEDCBF1BFFF7A9A, (vbin1 ^ vbin2)=0x33FAF4B25BA604EF0D1156EC19A837A72AEFB97ED3C200C12A4DC2C133EF789A, (~vbin1)=0xA6C656679EEAB0CA782ABBF9E7164D74E99E7E3A35AEB54E4716368F51A1BDE5, (vbin1 << 3)=0xC9CD4CC308AA79AC3EAA2030C74D9458B30C0E2E528A558DC74E4B8572F210D0, (vbin2 >> 3)=0x0D586BA54756697B5158825D402830A58791C7176332694E1254817633B62750
FROM t
WHERE id in(1,2,3,4,5,6);
--#
-- source: t/func_bitwise_ops.test:38
SELECT HEX(vbin1 << 3), HEX(vbin2 << 3) FROM t WHERE id=7;
--#
-- source: t/func_bitwise_ops.test:39
SELECT HEX(vbin1 >> 3), HEX(vbin2 >> 3) FROM t WHERE id=7;
--#
-- source: t/func_bitwise_ops.test:40
SELECT HEX(~vbin1), HEX(~vbin2) FROM t WHERE id=7;
--#
-- source: t/func_bitwise_ops.test:41
SELECT HEX(vbin1 << 3), HEX(vbin2 << 3) FROM t WHERE id=8;
--#
-- source: t/func_bitwise_ops.test:42
SELECT HEX(vbin1 >> 3), HEX(vbin2 >> 3) FROM t WHERE id=8;
--#
-- source: t/func_bitwise_ops.test:43
SELECT HEX(~vbin1), HEX(~vbin2) FROM t WHERE id=8;
--#
-- source: t/func_bitwise_ops.test:46
SELECT HEX(vbin1 & vbin2) FROM t WHERE id=7;
--#
-- source: t/func_bitwise_ops.test:48
SELECT HEX(vbin1 | vbin2) FROM t WHERE id=7;
--#
-- source: t/func_bitwise_ops.test:50
SELECT HEX(vbin1 ^ vbin2) FROM t WHERE id=7;
--#
-- source: t/func_bitwise_ops.test:52
SELECT HEX(vbin1 & vbin2) FROM t WHERE id=8;
--#
-- source: t/func_bitwise_ops.test:54
SELECT HEX(vbin1 | vbin2) FROM t WHERE id=8;
--#
-- source: t/func_bitwise_ops.test:56
SELECT HEX(vbin1 ^ vbin2) FROM t WHERE id=8;
--#
-- source: t/func_bitwise_ops.test:61
CREATE TABLE t0(vbin VARBINARY(6), bin BINARY(6));
--#
-- source: t/func_bitwise_ops.test:62
CREATE TABLE t1  charset utf8mb4
AS SELECT vbin & vbin, vbin & bin, bin & vbin, bin & bin FROM t0;
--#
-- source: t/func_bitwise_ops.test:72
PREPARE s1 FROM
"SELECT HEX(vbin1 & vbin2), HEX(vbin1 | vbin2), HEX(vbin1 ^ vbin2),
  HEX(~vbin1), HEX(vbin1 << 3), HEX(vbin2 >> 3), BIT_COUNT(vbin1)
FROM t
WHERE id in(1, 2, 3, 4, 5, 6)";
--#
-- source: t/func_bitwise_ops.test:81
PREPARE s2 FROM
"SELECT HEX(vbin1 & vbin2), HEX(vbin1 | vbin2), HEX(vbin1 ^ vbin2),
  HEX(~vbin1), HEX(vbin1 << 3), HEX(vbin2 >> 3), BIT_COUNT(vbin1)
FROM t
WHERE id in(7)";
--#
-- source: t/func_bitwise_ops.test:94
CREATE TABLE networks (
  id int(10) unsigned NOT NULL AUTO_INCREMENT,
  start varbinary(16) NOT NULL,
  end varbinary(16) NOT NULL,
  country_code varchar(2) NOT NULL,
  country varchar(255) NOT NULL,
  PRIMARY KEY (id),
  KEY start (start),
  KEY end (end)
);
--#
-- source: t/func_bitwise_ops.test:109
INSERT INTO networks(start, end, country_code, country) VALUES
(INET6_ATON('2c0f:fff0::'),INET6_ATON('2c0f:fff0:ffff:ffff:ffff:ffff:ffff:ffff'),'NG','Nigeria'),
(INET6_ATON('2405:1d00::'),INET6_ATON('2405:1d00:ffff:ffff:ffff:ffff:ffff:ffff'),'GR','Greenland'),
(INET6_ATON('2c0f:ffe8::'),INET6_ATON('2c0f:ffe8:ffff:ffff:ffff:ffff:ffff:ffff'),'NG','Nigeria');
--#
-- source: t/func_bitwise_ops.test:114
SELECT id, HEX(start), HEX(end), country_code, country
FROM networks
WHERE INET6_ATON('2c0f:fff0:1234:5678:9101:1123::') & start = INET6_ATON('2c0f:fff0::');
--#
-- source: t/func_bitwise_ops.test:118
SELECT id, HEX(start), HEX(end), country_code, country
FROM networks
WHERE INET6_ATON('2c0f:ffe8:1234:5678:9101:1123::') & start = INET6_ATON('2c0f:ffe8::');
--#
-- source: t/func_bitwise_ops.test:122
SELECT id, HEX(start), HEX(end), country_code, country
FROM networks
WHERE INET6_ATON('2c0f:fff0::') | start = INET6_ATON('2c0f:fff0::');
--#
-- source: t/func_bitwise_ops.test:126
SELECT id, HEX(start), HEX(end), country_code, country
FROM  networks
WHERE INET6_ATON('2c0f:ffe8::') | start = INET6_ATON('2c0f:ffe8::');
--#
-- source: t/func_bitwise_ops.test:130
SELECT id, HEX(start), HEX(end), country_code, country
FROM networks
WHERE INET6_ATON('2c0f:fff0::') ^ start = INET6_ATON('::');
--#
-- source: t/func_bitwise_ops.test:134
SELECT id, HEX(start), HEX(end), country_code, country
FROM networks
WHERE INET6_ATON('2c0f:ffe8::') ^ start = INET6_ATON('::');
--#
-- source: t/func_bitwise_ops.test:138
DROP TABLE networks;
--#
-- source: t/func_bitwise_ops.test:144
CREATE TABLE at(_bit bit(64),
                _tin tinyint(8),
                _boo bool,
                _sms smallint signed,
                _smu smallint unsigned,
                _mes mediumint signed,
                _meu mediumint unsigned,
                _ins int signed,
                _inu int unsigned,
                _bis bigint signed,
                _biu bigint unsigned,
                _dec decimal (5,2),
                _flo float,
                _dou double,
                _yea year,
                _jsn json,
                _chr char(12),
                _vch varchar(12),
                _bin binary(255),
                _vbn varbinary(255),
                _tbl tinyblob,
                _ttx tinytext,
                _blb blob,
                _txt text,
                _mbb mediumblob,
                _mtx mediumtext,
                _lbb longblob,
                _ltx longtext,
                _pnt point,
                _dat date default '1988-12-15',
                _dtt datetime default '2015-10-24 12:00:00',
                _smp timestamp default '2015-10-24 14:00:00',
                _tim time default' 07:08:09',
                _enu enum('a', 'b', 'c'),
                _set set('a', 'b', 'c')
                );
--#
-- source: t/func_bitwise_ops.test:180
INSERT INTO at (
    _bit,
    _tin,
    _boo,
    _sms,
    _smu,
    _mes,
    _meu,
    _ins,
    _inu,
    _bis,
    _biu,
    _dec,
    _flo,
    _dou,
    _yea,
    _jsn,
    _chr,
    _vch,
    _bin,
    _vbn,
    _tbl,
    _ttx,
    _blb,
    _txt,
    _mbb,
    _mtx,
    _lbb,
    _ltx,
    _pnt,
    _enu,
    _set
) VALUES (
    64,
    64,
    true,
    64,
    64,
    64,
    64,
    64,
    64,
    64,
    64,
    64,
    64,
    64,
    2005,
    cast('{"a": 3}' as json),
    "abcdefghijkl",
    "abcdefghijkl",
    x'CAFEBABE000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000CAFEBABE11111111',
    x'CAFEBABE00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000011111111CAFEBABE',
    x'CAFEBABE000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000CAFE1111CAFE1111',
    "abcdefg",
    x'cafebabe',
    "abcdefg",
    x'cafebabe',
    "abcdefg",
    x'cafebabe',
    "abcdefg",
    st_geomfromtext('point(1 1)'),
    1,
    1
);
--#
-- source: t/func_bitwise_ops.test:250
SELECT _bit | 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:251
SELECT _tin | 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:252
SELECT _boo | 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:253
SELECT _sms | 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:254
SELECT _smu | 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:255
SELECT _mes | 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:256
SELECT _meu | 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:257
SELECT _ins | 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:258
SELECT _inu | 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:259
SELECT _bis | 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:260
SELECT _biu | 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:261
SELECT _dec | 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:262
SELECT _flo | 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:263
SELECT _dou | 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:264
SELECT _yea | 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:265
SELECT _jsn | 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:266
SELECT _chr | 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:267
SELECT _vch | 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:268
SELECT _bin | 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:269
SELECT _vbn | 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:270
SELECT _tbl | 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:271
SELECT _ttx | 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:272
SELECT _blb | 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:273
SELECT _txt | 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:274
SELECT _mbb | 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:275
SELECT _mtx | 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:276
SELECT _lbb | 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:277
SELECT _ltx | 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:279
SELECT _pnt | 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:280
SELECT _dat | 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:281
SELECT _dtt | 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:282
SELECT _smp | 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:283
SELECT _tim | 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:284
SELECT _enu | 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:285
SELECT _set | 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:287
SELECT _bit & 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:288
SELECT _tin & 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:289
SELECT _boo & 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:290
SELECT _sms & 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:291
SELECT _smu & 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:292
SELECT _mes & 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:293
SELECT _meu & 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:294
SELECT _ins & 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:295
SELECT _inu & 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:296
SELECT _bis & 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:297
SELECT _biu & 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:298
SELECT _dec & 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:299
SELECT _flo & 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:300
SELECT _dou & 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:301
SELECT _yea & 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:302
SELECT _jsn & 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:303
SELECT _chr & 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:304
SELECT _vch & 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:305
SELECT _bin & 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:306
SELECT _vbn & 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:307
SELECT _tbl & 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:308
SELECT _ttx & 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:309
SELECT _blb & 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:310
SELECT _txt & 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:311
SELECT _mbb & 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:312
SELECT _mtx & 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:313
SELECT _lbb & 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:314
SELECT _ltx & 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:316
SELECT _pnt & 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:317
SELECT _dat & 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:318
SELECT _dtt & 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:319
SELECT _smp & 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:320
SELECT _tim & 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:321
SELECT _enu & 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:322
SELECT _set & 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:324
SELECT _bit ^ 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:325
SELECT _tin ^ 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:326
SELECT _boo ^ 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:327
SELECT _sms ^ 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:328
SELECT _smu ^ 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:329
SELECT _mes ^ 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:330
SELECT _meu ^ 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:331
SELECT _ins ^ 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:332
SELECT _inu ^ 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:333
SELECT _bis ^ 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:334
SELECT _biu ^ 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:335
SELECT _dec ^ 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:336
SELECT _flo ^ 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:337
SELECT _dou ^ 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:338
SELECT _yea ^ 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:339
SELECT _jsn ^ 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:340
SELECT _chr ^ 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:341
SELECT _vch ^ 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:342
SELECT _bin ^ 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:343
SELECT _vbn ^ 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:344
SELECT _tbl ^ 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:345
SELECT _ttx ^ 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:346
SELECT _blb ^ 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:347
SELECT _txt ^ 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:348
SELECT _mbb ^ 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:349
SELECT _mtx ^ 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:350
SELECT _lbb ^ 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:351
SELECT _ltx ^ 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:353
SELECT _pnt ^ 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:354
SELECT _dat ^ 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:355
SELECT _dtt ^ 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:356
SELECT _smp ^ 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:357
SELECT _tim ^ 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:358
SELECT _enu ^ 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:359
SELECT _set ^ 2147483647 FROM at;
--#
-- source: t/func_bitwise_ops.test:365
SELECT _bit | x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:366
SELECT _tin | x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:367
SELECT _boo | x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:368
SELECT _sms | x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:369
SELECT _smu | x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:370
SELECT _mes | x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:371
SELECT _meu | x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:372
SELECT _ins | x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:373
SELECT _inu | x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:374
SELECT _bis | x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:375
SELECT _biu | x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:376
SELECT _dec | x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:377
SELECT _flo | x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:378
SELECT _dou | x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:379
SELECT _yea | x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:380
SELECT _jsn | x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:381
SELECT _chr | x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:382
SELECT _vch | x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:383
SELECT hex(_bin | x'CAFEBABE000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000CAFE1111CAFE1111') FROM at;
--#
-- source: t/func_bitwise_ops.test:385
SELECT _bin | x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:386
SELECT hex(_vbn | x'CAFEBABE000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000CAFE1111CAFE1111') FROM at;
--#
-- source: t/func_bitwise_ops.test:388
SELECT _vbn | x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:389
SELECT hex(_tbl | x'CAFEBABE000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000CAFE1111CAFE1111') FROM at;
--#
-- source: t/func_bitwise_ops.test:391
SELECT _tbl | x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:392
SELECT _ttx | x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:393
SELECT hex(_blb | x'cafebabe') FROM at;
--#
-- source: t/func_bitwise_ops.test:394
SELECT _txt | x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:395
SELECT hex(_mbb | x'cafebabe') FROM at;
--#
-- source: t/func_bitwise_ops.test:396
SELECT _mtx | x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:397
SELECT hex(_lbb | x'cafebabe') FROM at;
--#
-- source: t/func_bitwise_ops.test:398
SELECT _ltx | x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:400
SELECT _pnt | x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:401
SELECT _dat | x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:402
SELECT _dtt | x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:403
SELECT _smp | x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:404
SELECT _tim | x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:405
SELECT _enu | x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:406
SELECT _set | x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:408
SELECT _bit & x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:409
SELECT _tin & x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:410
SELECT _boo & x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:411
SELECT _sms & x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:412
SELECT _smu & x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:413
SELECT _mes & x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:414
SELECT _meu & x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:415
SELECT _ins & x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:416
SELECT _inu & x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:417
SELECT _bis & x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:418
SELECT _biu & x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:419
SELECT _dec & x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:420
SELECT _flo & x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:421
SELECT _dou & x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:422
SELECT _yea & x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:423
SELECT _jsn & x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:424
SELECT _chr & x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:425
SELECT _vch & x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:426
SELECT hex(_bin & x'CAFEBABE000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000CAFE1111CAFE1111') FROM at;
--#
-- source: t/func_bitwise_ops.test:428
SELECT _bin & x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:429
SELECT hex(_vbn & x'CAFEBABE000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000CAFE1111CAFE1111') FROM at;
--#
-- source: t/func_bitwise_ops.test:431
SELECT _vbn & x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:432
SELECT hex(_tbl & x'CAFEBABE000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000CAFE1111CAFE1111') FROM at;
--#
-- source: t/func_bitwise_ops.test:434
SELECT _tbl & x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:435
SELECT _ttx & x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:436
SELECT hex(_blb & x'cafebabe') FROM at;
--#
-- source: t/func_bitwise_ops.test:437
SELECT _txt & x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:438
SELECT hex(_mbb & x'cafebabe') FROM at;
--#
-- source: t/func_bitwise_ops.test:439
SELECT _mtx & x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:440
SELECT hex(_lbb & x'cafebabe') FROM at;
--#
-- source: t/func_bitwise_ops.test:441
SELECT _ltx & x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:443
SELECT _pnt & x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:444
SELECT _dat & x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:445
SELECT _dtt & x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:446
SELECT _smp & x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:447
SELECT _tim & x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:448
SELECT _enu & x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:449
SELECT _set & x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:451
SELECT _bit ^ x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:452
SELECT _tin ^ x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:453
SELECT _boo ^ x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:454
SELECT _sms ^ x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:455
SELECT _smu ^ x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:456
SELECT _mes ^ x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:457
SELECT _meu ^ x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:458
SELECT _ins ^ x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:459
SELECT _inu ^ x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:460
SELECT _bis ^ x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:461
SELECT _biu ^ x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:462
SELECT _dec ^ x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:463
SELECT _flo ^ x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:464
SELECT _dou ^ x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:465
SELECT _yea ^ x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:466
SELECT _jsn ^ x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:467
SELECT _chr ^ x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:468
SELECT _vch ^ x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:469
SELECT hex(_bin ^ x'CAFEBABE000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000CAFE1111CAFE1111') FROM at;
--#
-- source: t/func_bitwise_ops.test:471
SELECT _bin ^ x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:472
SELECT hex(_vbn ^ x'CAFEBABE000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000CAFE1111CAFE1111') FROM at;
--#
-- source: t/func_bitwise_ops.test:474
SELECT _vbn ^ x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:475
SELECT hex(_tbl ^ x'CAFEBABE000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000CAFE1111CAFE1111') FROM at;
--#
-- source: t/func_bitwise_ops.test:477
SELECT _tbl ^ x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:478
SELECT _ttx ^ x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:479
SELECT hex(_blb ^ x'cafebabe') FROM at;
--#
-- source: t/func_bitwise_ops.test:480
SELECT _txt ^ x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:481
SELECT hex(_mbb ^ x'cafebabe') FROM at;
--#
-- source: t/func_bitwise_ops.test:482
SELECT _mtx ^ x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:483
SELECT hex(_lbb ^ x'cafebabe') FROM at;
--#
-- source: t/func_bitwise_ops.test:484
SELECT _ltx ^ x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:486
SELECT _pnt ^ x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:487
SELECT _dat ^ x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:488
SELECT _dtt ^ x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:489
SELECT _smp ^ x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:490
SELECT _tim ^ x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:491
SELECT _enu ^ x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:492
SELECT _set ^ x'cafebabe' FROM at;
--#
-- source: t/func_bitwise_ops.test:498
SELECT HEX(_bin & _bin), HEX(_bin & _vbn), HEX(_vbn & _bin), HEX(_vbn & _vbn) FROM at;
--#
-- source: t/func_bitwise_ops.test:499
SELECT HEX(_bin | _bin), HEX(_bin | _vbn), HEX(_vbn | _bin), HEX(_vbn | _vbn) FROM at;
--#
-- source: t/func_bitwise_ops.test:500
SELECT HEX(_bin ^ _bin), HEX(_bin ^ _vbn), HEX(_vbn ^ _bin), HEX(_vbn ^ _vbn) FROM at;
--#
-- source: t/func_bitwise_ops.test:501
DROP TABLE at;
--#
-- source: t/func_bitwise_ops.test:507
CREATE TABLE t1 (a int, b VARBINARY(6));
--#
-- source: t/func_bitwise_ops.test:508
INSERT INTO t1 VALUES (1,null);
--#
-- source: t/func_bitwise_ops.test:510
INSERT INTO t1 VALUES (2,null);
--#
-- source: t/func_bitwise_ops.test:511
SELECT a, HEX(BIT_AND(b)), HEX(BIT_OR(b)), HEX(BIT_XOR(b)) FROM t1 GROUP BY a;
--#
-- source: t/func_bitwise_ops.test:512
SELECT HEX(BIT_AND(b)), HEX(BIT_OR(b)), HEX(BIT_XOR(b)) FROM t1;
--#
-- source: t/func_bitwise_ops.test:513
INSERT INTO t1 VALUES (2,0x12345678901);
--#
-- source: t/func_bitwise_ops.test:516
SELECT SQL_BIG_RESULT a, HEX(BIT_AND(b)), HEX(BIT_OR(b)), HEX(BIT_XOR(b)) FROM t1 GROUP BY a;
--#
-- source: t/func_bitwise_ops.test:517
INSERT INTO t1 VALUES (3,0xabcdef);
--#
-- source: t/func_bitwise_ops.test:520
EXPLAIN SELECT SQL_BIG_RESULT a, HEX(BIT_AND(b)), HEX(BIT_OR(b)), HEX(BIT_XOR(b)) FROM t1 GROUP BY a;
--#
-- source: t/func_bitwise_ops.test:521
INSERT INTO t1 VALUES (2,0x11347290158), (3, 0x149032);
--#
-- source: t/func_bitwise_ops.test:526
CREATE TABLE t(a varbinary(10));
--#
-- source: t/func_bitwise_ops.test:527
INSERT INTO t VALUES(0xFF00F0F0), (0xF0F0FF00);
--#
-- source: t/func_bitwise_ops.test:530
SELECT BIT_AND(a) FROM t;
--#
-- source: t/func_bitwise_ops.test:531
SELECT BIT_OR(a) FROM t;
--#
-- source: t/func_bitwise_ops.test:532
SELECT BIT_XOR(a) FROM t;
--#
-- source: t/func_bitwise_ops.test:534
SELECT HEX(BIT_AND(a)) FROM t;
--#
-- source: t/func_bitwise_ops.test:535
SELECT HEX(BIT_OR(a)) FROM t;
--#
-- source: t/func_bitwise_ops.test:536
SELECT HEX(BIT_XOR(a)) FROM t;
--#
-- source: t/func_bitwise_ops.test:537
truncate table t;
--#
-- source: t/func_bitwise_ops.test:540
INSERT INTO t VALUES(NULL);
--#
-- source: t/func_bitwise_ops.test:547
INSERT INTO t VALUES(NULL), (0xFF00F0F0), (0xF0F0FF00);
--#
-- source: t/func_bitwise_ops.test:554
INSERT INTO t VALUES(0xFF00F0F0), (0xF0F0FF00), (NULL);
--#
-- source: t/func_bitwise_ops.test:561
INSERT INTO t VALUES(0xFF00F0F0), (NULL), (0xF0F0FF00);
--#
-- source: t/func_bitwise_ops.test:572
SELECT SQL_BUFFER_RESULT HEX(BIT_AND(a)), HEX(BIT_OR(a)), HEX(BIT_XOR(a)) FROM t;
--#
-- source: t/func_bitwise_ops.test:579
CREATE TABLE t(group_id int, a varbinary(10));
--#
-- source: t/func_bitwise_ops.test:580
INSERT INTO t VALUES(1, 0xFF00F0F0), (1, 0xFF00);
--#
-- source: t/func_bitwise_ops.test:582
SELECT HEX(BIT_AND(lpad(a, 10, 0x00))) FROM t;
--#
-- source: t/func_bitwise_ops.test:591
PREPARE s1 FROM "SELECT group_id, HEX(BIT_AND(a)) FROM t GROUP BY group_id";
--#
-- source: t/func_bitwise_ops.test:595
PREPARE s2 FROM "SELECT group_id, HEX(BIT_OR(a)) FROM t GROUP BY group_id";
--#
-- source: t/func_bitwise_ops.test:599
PREPARE s3 FROM "SELECT group_id, HEX(BIT_XOR(a)) FROM t GROUP BY group_id";
--#
-- source: t/func_bitwise_ops.test:601
EXECUTE s3;
--#
-- source: t/func_bitwise_ops.test:603
PREPARE s4 FROM "SELECT HEX(BIT_AND(a)) FROM t";
--#
-- source: t/func_bitwise_ops.test:605
EXECUTE s4;
--#
-- source: t/func_bitwise_ops.test:607
PREPARE s5 FROM "SELECT HEX(BIT_OR(a)) FROM t";
--#
-- source: t/func_bitwise_ops.test:609
EXECUTE s5;
--#
-- source: t/func_bitwise_ops.test:611
PREPARE s6 FROM "SELECT HEX(BIT_XOR(a)) FROM t";
--#
-- source: t/func_bitwise_ops.test:613
EXECUTE s6;
--#
-- source: t/func_bitwise_ops.test:616
INSERT INTO t VALUES(1, 0xFF00), (1, 0xFF00F0F0);
--#
-- source: t/func_bitwise_ops.test:652
SELECT
HEX(0xABCDEF & 0x123456 & 0x789123),
HEX(0xABCDEF | 0x123456 | 0x789123),
HEX(0xABCDEF ^ 0x123456 ^ 0x789123);
--#
-- source: t/func_bitwise_ops.test:657
INSERT INTO t(group_id, a) VALUES
(1, 0x34567101ABFF00F0F0),
(2, NULL),
(1, 0x34567102ABF0F0F0F0),
(3, 0x34567104ABF0F0F0F0),
(1, 0x34567103ABFF00F0F0),
(5, 0xABCDEF),
(5, 0x123456),
(5, 0x789123),
(1, 0x34567104ABF0F0F0F0),
(4, 0x34567100ABF0F0F0F0),
(4, NULL),
(4, 0x34567101ABFF00F0F0);
--#
-- source: t/func_bitwise_ops.test:676
SELECT group_id, HEX(BIT_AND(a)), HEX(BIT_OR(a)), HEX(BIT_XOR(a))
FROM t
GROUP BY group_id;
--#
-- source: t/func_bitwise_ops.test:681
SELECT SQL_BUFFER_RESULT group_id, HEX(BIT_AND(a)), HEX(BIT_OR(a)), HEX(BIT_XOR(a))
FROM t
GROUP BY group_id;
--#
-- source: t/func_bitwise_ops.test:699
PREPARE s1
FROM "SELECT HEX(BIT_AND(a)),HEX(BIT_OR(a)),HEX(BIT_XOR(a)) FROM t WHERE group_id = 5";
--#
-- source: t/func_bitwise_ops.test:706
PREPARE s2
FROM "SELECT group_id, HEX(BIT_AND(a)), HEX(BIT_OR(a)), HEX (BIT_XOR(a)) FROM t GROUP BY group_id";
--#
-- source: t/func_bitwise_ops.test:713
TRUNCATE TABLE t;
--#
-- source: t/func_bitwise_ops.test:724
SELECT CONCAT("M", (0x39 | 0x39));
--#
-- source: t/func_bitwise_ops.test:726
CREATE TABLE t2(gid int, a int);
--#
-- source: t/func_bitwise_ops.test:728
INSERT INTO t2(gid, a) VALUES (1, 1), (1, 2), (2, 4), (2, 8);
--#
-- source: t/func_bitwise_ops.test:730
SELECT CONCAT("M" ,BIT_OR(a)) FROM t2;
--#
-- source: t/func_bitwise_ops.test:731
SELECT CONCAT("M" ,BIT_OR(a)) FROM t2 GROUP BY gid;
--#
-- source: t/func_bitwise_ops.test:733
SELECT BIT_OR(a) FROM t2;
--#
-- source: t/func_bitwise_ops.test:735
SELECT 1.0 * BIT_OR(a) FROM t2;
--#
-- source: t/func_bitwise_ops.test:736
SELECT gid, BIT_OR(a) FROM t2 GROUP BY gid;
--#
-- source: t/func_bitwise_ops.test:738
SELECT gid, 1.0 * BIT_OR(a) FROM t2 GROUP BY gid;
--#
-- source: t/func_bitwise_ops.test:742
INSERT INTO t(group_id, a) VALUES
(1, NULL),
(1, 0x312E35),
(1, 0x312E35),
(4, 0x312E38),
(4, NULL),
(4, 0x312E38),
(5, 0x31),
(5, 0x31);
--#
-- source: t/func_bitwise_ops.test:753
SELECT
group_id,
1.0 * BIT_AND(a),
1.0 * BIT_OR(a)
FROM t
WHERE group_id != 5
GROUP BY group_id;
--#
-- source: t/func_bitwise_ops.test:762
SELECT
group_id,
0x30 << BIT_AND(a),
0x30 << BIT_OR(a)
FROM t
WHERE group_id = 5
GROUP BY group_id;
--#
-- source: t/func_bitwise_ops.test:771
SELECT
group_id,
CONCAT('My', BIT_AND(a)),
CONCAT('My', BIT_OR(a))
FROM t
GROUP BY group_id;
--#
-- source: t/func_bitwise_ops.test:779
SELECT
group_id,
0x30 << BIT_XOR(a)
FROM t
GROUP BY group_id;
--#
-- source: t/func_bitwise_ops.test:786
SELECT
group_id,
1.0 * BIT_XOR(a)
FROM t
GROUP BY group_id;
--#
-- source: t/func_bitwise_ops.test:794
INSERT INTO t(group_id, a) VALUES
(1, 0x7BAFBF),
(1, 0x4A818A),
(4, 0xFFFEFF),
(4, NULL),
(4, 0xCED0C7),
(5, 0xFB),
(5, 0xCA);
--#
-- source: t/func_bitwise_ops.test:804
SELECT
group_id,
1.0 * BIT_XOR(a),
CONCAT('My', BIT_XOR(a))
FROM t
GROUP BY group_id;
--#
-- source: t/func_bitwise_ops.test:812
SELECT
group_id,
0x30 << BIT_XOR(a)
FROM t
WHERE group_id = 5
GROUP BY group_id;
--#
-- source: t/func_bitwise_ops.test:820
SELECT
group_id,
1.0 * BIT_AND(a)
FROM t
GROUP BY group_id;
--#
-- source: t/func_bitwise_ops.test:827
SELECT
group_id,
0x30 << BIT_AND(a)
FROM t
GROUP BY group_id;
--#
-- source: t/func_bitwise_ops.test:834
SELECT
group_id,
1.0 * BIT_OR(a)
FROM t
GROUP BY group_id;
--#
-- source: t/func_bitwise_ops.test:841
SELECT
group_id,
0x30 << BIT_OR(a)
FROM t
GROUP BY group_id;
--#
-- source: t/func_bitwise_ops.test:863
DROP table t;
--#
-- source: t/func_bitwise_ops.test:865
SET @a:= b'1010010001000010000010000001000000010000000010000000001000000000010000000000010000000000001';
--#
-- source: t/func_bitwise_ops.test:866
SELECT BIT_COUNT(@a);
--#
-- source: t/func_bitwise_ops.test:869
CREATE TABLE t(b BLOB);
--#
-- source: t/func_bitwise_ops.test:872
SELECT BIT_COUNT(BIT_AND(b)) FROM t GROUP BY b;
--#
-- source: t/func_bitwise_ops.test:874
SELECT BIT_COUNT(BIT_AND(CAST(b AS BINARY(500)))) FROM t GROUP BY b;
--#
-- source: t/func_bitwise_ops.test:875
SELECT BIT_COUNT(BIT_AND(SUBSTRING(b,1,500))) FROM t GROUP BY b;
--#
-- source: t/func_bitwise_ops.test:876
INSERT INTO t VALUES(REPEAT(x'0a',1000));
--#
-- source: t/func_bitwise_ops.test:884
SELECT LENGTH(@a), HEX(@a);
--#
-- source: t/func_bitwise_ops.test:890
CREATE TABLE r select 0 as c, HEX(@a << 0) as sl, HEX(@a >> 0) as sr;
--#
-- source: t/func_bitwise_ops.test:901
SELECT * FROM r ORDER by c;
--#
-- source: t/func_bitwise_ops.test:902
DROP TABLE r;
--#
-- source: t/func_bitwise_ops.test:904
CREATE TABLE t (gid int, a varbinary(514));
--#
-- source: t/func_bitwise_ops.test:906
INSERT INTO t VALUES(1, REPEAT('2', 257)), (1, REPEAT('1', 257));
--#
-- source: t/func_bitwise_ops.test:908
SELECT HEX(BIT_OR(a)) FROM t GROUP BY gid;
--#
-- source: t/func_bitwise_ops.test:911
CREATE TABLE t (gid int, a varbinary(511));
--#
-- source: t/func_bitwise_ops.test:913
INSERT INTO t VALUES(1, REPEAT('2', 255)), (1, REPEAT('1', 255));
--#
-- source: t/func_bitwise_ops.test:917
CREATE TABLE t (gid int, a varbinary(65500), b blob);
--#
-- source: t/func_bitwise_ops.test:919
INSERT INTO t VALUES(1, REPEAT('2', 32750), REPEAT('1', 32750));
--#
-- source: t/func_bitwise_ops.test:920
SELECT BIT_COUNT(a & b) FROM t ;
--#
-- source: t/func_bitwise_ops.test:923
CREATE TABLE t(b LONGBLOB);
--#
-- source: t/func_bitwise_ops.test:926
SELECT concat(BIT_COUNT(BIT_AND(b))) FROM t GROUP BY b;
--#
-- source: t/func_bitwise_ops.test:928
SELECT concat("" , BIT_COUNT(BIT_AND(b))) FROM t GROUP BY b;
--#
-- source: t/func_bitwise_ops.test:934
CREATE TABLE t(id int, a varbinary(10));
--#
-- source: t/func_bitwise_ops.test:935
insert into t values(1,''), (1,NULL), (2,NULL), (2, ''),
(3, ''), (3, 'x'), (4, 'x'), (4, '');
--#
-- source: t/func_bitwise_ops.test:938
SELECT id, bit_or(a) FROM t where id=3 GROUP BY id;
--#
-- source: t/func_bitwise_ops.test:940
SELECT id, bit_or(a) FROM t where id=4 GROUP BY id;
--#
-- source: t/func_bitwise_ops.test:941
SELECT id, bit_or(a) FROM t where id in (1,2) GROUP BY id;
--#
-- source: t/func_bitwise_ops.test:947
CREATE TABLE u(a VARBINARY(18), b VARBINARY(18), c VARBINARY(18));
--#
-- source: t/func_bitwise_ops.test:949
INSERT INTO u VALUES(0x6bc7cecf8b98558d7aa6048d0ebcf9fe, 0x7bb1512989ab38a2e91a9b17a268be16, 0xdb502fb16fded188fef1ea604820eb41);
--#
-- source: t/func_bitwise_ops.test:950
SELECT a | b = 0x7bf7dfef8bbb7daffbbe9f9faefcfffe, a | c = 0xfbd7efffefded58dfef7eeed4ebcfbff, b | c = 0xfbf17fb9effff9aafffbfb77ea68ff57 FROM u;
--#
-- source: t/func_bitwise_ops.test:951
SELECT a & b = 0x6b81400989881080680200050228b816, a & c = 0x4b400e810b9851887aa000000820e940, b & c = 0x5b100121098a1080e8108a000020aa00 FROM u;
--#
-- source: t/func_bitwise_ops.test:952
SELECT a ^ b = 0x10769fe602336d2f93bc9f9aacd447e8, a ^ c = 0xb097e17ee44684058457eeed469c12bf, b ^ c = 0xa0e17e98e675e92a17eb7177ea485557 FROM u;
--#
-- source: t/func_bitwise_ops.test:953
SELECT (~a) = 0x943831307467aa728559fb72f1430601, ~b = 0x844eaed67654c75d16e564e85d9741e9, ~c = 0x24afd04e90212e77010e159fb7df14be FROM u;
--#
-- source: t/func_bitwise_ops.test:954
CREATE TABLE t(a VARBINARY(18), id INT);
--#
-- source: t/func_bitwise_ops.test:955
INSERT INTO t VALUES
(0x6BC7CECF8B98558D7AA6048D0EBCF9FE, 1),
(0x7BB1512989AB38A2E91A9B17A268BE16, 1),
(0xDB502FB16FDED188FEF1EA604820EB41, 1),
(0xD78F9D9F1730AB1AF54C091A1D79F3FC, 2),
(0xF762A25313567145D235362F44D17C2C, 2),
(0xB6A05F62DFBDA311FDE3D4C09041D682, 2);
--#
-- source: t/func_bitwise_ops.test:962
SELECT BIT_AND(a) = 0x4b00000109881080680000000020a800, BIT_OR(a) = 0xfbf7ffffeffffdafffffffffeefcffff, BIT_XOR(a) = 0xcb26b0576dedbca76d4d75fae4f4aca9 FROM t WHERE id = 1;
--#
-- source: t/func_bitwise_ops.test:963
SELECT id, HEX(BIT_AND(a)), HEX(BIT_OR(a)), HEX(BIT_XOR(a)) FROM t GROUP BY id;
--#
-- source: t/func_bitwise_ops.test:968
CREATE TABLE u(a BINARY(18), b BINARY(18), c BINARY(18));
--#
-- source: t/func_bitwise_ops.test:971
SELECT a | b = 0x7bf7dfef8bbb7daffbbe9f9faefcfffe0000, a | c = 0xfbd7efffefded58dfef7eeed4ebcfbff0000, b | c = 0xfbf17fb9effff9aafffbfb77ea68ff570000 FROM u;
--#
-- source: t/func_bitwise_ops.test:972
SELECT a & b = 0x6b81400989881080680200050228b8160000, a & c = 0x4b400e810b9851887aa000000820e9400000, b & c = 0x5b100121098a1080e8108a000020aa000000 FROM u;
--#
-- source: t/func_bitwise_ops.test:973
SELECT a ^ b = 0x10769fe602336d2f93bc9f9aacd447e80000, a ^ c = 0xb097e17ee44684058457eeed469c12bf0000, b ^ c = 0xa0e17e98e675e92a17eb7177ea4855570000 FROM u;
--#
-- source: t/func_bitwise_ops.test:974
SELECT (~a) = 0x943831307467aa728559fb72f1430601ffff, ~b = 0x844eaed67654c75d16e564e85d9741e9ffff, ~c = 0x24afd04e90212e77010e159fb7df14beffff FROM u;
--#
-- source: t/func_bitwise_ops.test:975
CREATE TABLE t(a binary(18), id INT);
--#
-- source: t/func_bitwise_ops.test:983
SELECT BIT_AND(a) = 0x4b00000109881080680000000020a8000000, BIT_OR(a) = 0xfbf7ffffeffffdafffffffffeefcffff0000, BIT_XOR(a) = 0xcb26b0576dedbca76d4d75fae4f4aca90000 FROM t WHERE id = 1;
--#
-- source: t/func_bitwise_ops.test:987
SELECT BIT_COUNT(0b1100000010011010000000101000000111100010) = 13;
--#
-- source: t/func_bitwise_ops.test:993
DROP TABLE IF EXISTS t;
--#
-- source: t/func_bitwise_ops.test:994
CREATE TABLE t(
a BINARY(2) NOT NULL,
b BINARY(1) NOT NULL
) engine=innodb;
--#
-- source: t/func_bitwise_ops.test:998
INSERT INTO t VALUES('1',''),('','');
--#
-- source: t/func_bitwise_ops.test:1001
SELECT SQL_BIG_RESULT DISTINCT a&b FROM t;
--#
-- source: t/func_bitwise_ops.test:1008
CREATE TABLE t (a BLOB NOT NULL) ENGINE=INNODB;
--#
-- source: t/func_bitwise_ops.test:1009
INSERT INTO t values(0xfefefefefefe);
--#
-- source: t/func_bitwise_ops.test:1011
SELECT bit_count(a & 0x2438) FROM t;
--#
-- source: t/func_bitwise_ops.test:1013
SELECT 1 FROM t WHERE ~reverse(a & 0x111111);
--#
-- source: t/func_bitwise_ops.test:1015
SELECT 1 FROM t WHERE insert(a & 0x111111,'','','');
--#
-- source: t/func_bitwise_ops.test:1017
SELECT 1 FROM t WHERE rtrim(a & 0x111111);
--#
-- source: t/func_bitwise_ops.test:1019
SELECT (SELECT a & 0xff FROM t);
--#
-- source: t/func_bitwise_ops.test:1021
SELECT bit_count(a & NULL) FROM t;
--#
-- source: t/func_bitwise_ops.test:1022
SELECT 1 FROM t WHERE ~reverse(a & NULL);
--#
-- source: t/func_bitwise_ops.test:1023
SELECT 1 FROM t WHERE insert(a & NULL,'','','');
--#
-- source: t/func_bitwise_ops.test:1024
SELECT 1 FROM t WHERE rtrim(a & NULL);
--#
-- source: t/func_bitwise_ops.test:1025
SELECT (SELECT a & NULL from t);
--#
-- source: t/func_bitwise_ops.test:1033
PREPARE s FROM 'do json_array(1, database(), bit_or(@c:=0xe9))';
--#
-- source: t/func_bitwise_ops.test:1041
SET @s:="do field('1',monthname(now()),bit_and(export_set(1,'',1,0x29,186)))";
--#
-- source: t/func_bitwise_ops.test:1042
PREPARE s FROM @s;
--#
-- source: t/func_bitwise_ops.test:1047
SET @s1:='do length(concat(1,bit_xor(aes_encrypt(1,1,1))));';
--#
-- source: t/func_bitwise_ops.test:1057
CREATE TABLE t0(c0 TEXT);
--#
-- source: t/func_bitwise_ops.test:1058
INSERT INTO t0(c0) VALUES ("a");
--#
-- source: t/func_bitwise_ops.test:1059
SELECT * FROM t0 WHERE GREATEST((-1) & (-1), -t0.c0);
--#
-- source: t/func_bitwise_ops.test:1061
SELECT GREATEST((-1) & (-1), -t0.c0) IS TRUE FROM t0;
--#
-- source: t/func_bitwise_ops.test:1062
SELECT * FROM t0 WHERE GREATEST(18446744073709551615, -t0.c0);
--#
-- source: t/func_bitwise_ops.test:1063
SELECT GREATEST(18446744073709551615, -t0.c0) IS TRUE FROM t0;
--#
-- source: t/func_bitwise_ops.test:1072
CREATE TABLE t0(c0 INT, c1 TEXT);
--#
-- source: t/func_bitwise_ops.test:1073
INSERT INTO t0(c0, c1) VALUES(-1, "a");
--#
-- source: t/func_bitwise_ops.test:1074
SELECT * FROM t0 WHERE t0.c1 < (t0.c0 & t0.c0) AND t0.c0 = -1;
--#
-- source: t/func_bitwise_ops.test:1076
SELECT t0.c1 < (t0.c0 & t0.c0) AND t0.c0 = -1 FROM t0;
--#
-- source: t/func_comparison.test:5
CREATE TABLE t1
(pk INTEGER PRIMARY KEY,
 i1 TINYINT,
 u1 TINYINT UNSIGNED,
 i2 SMALLINT,
 u2 SMALLINT UNSIGNED,
 i3 MEDIUMINT,
 u3 MEDIUMINT UNSIGNED,
 i4 INTEGER,
 u4 INTEGER UNSIGNED,
 i8 BIGINT,
 u8 BIGINT UNSIGNED);
--#
-- source: t/func_comparison.test:18
INSERT INTO t1 VALUES
(0, -128, 0, -32768, 0, -8388608, 0, -2147483648, 0, -9223372036854775808, 0),
(1, -1, 0, -1, 0, -1, 0, -1, 0, -1, 0),
(2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1),
(4, 127, 255, 32767, 65535, 8388607, 16777215, 2147483647, 4294967295,
 9223372036854775807, 18446744073709551615);
--#
-- source: t/func_comparison.test:207
execute s1 using @iv, @iv, @iv, @iv, @iv, @iv, @iv, @iv, @iv, @iv;
--#
-- source: t/func_comparison.test:225
execute s1 using @dv, @dv, @dv, @dv, @dv, @dv, @dv, @dv, @dv, @dv;
--#
-- source: t/func_comparison.test:243
execute s1 using @fv, @fv, @fv, @fv, @fv, @fv, @fv, @fv, @fv, @fv;
--#
-- source: t/func_comparison.test:261
execute s1 using @sv, @sv, @sv, @sv, @sv, @sv, @sv, @sv, @sv, @sv;
--#
-- source: t/func_comparison.test:279
execute s2 using @iv, @iv, @iv, @iv, @iv, @iv, @iv, @iv, @iv, @iv;
--#
-- source: t/func_comparison.test:297
execute s2 using @dv, @dv, @dv, @dv, @dv, @dv, @dv, @dv, @dv, @dv;
--#
-- source: t/func_comparison.test:315
execute s2 using @fv, @fv, @fv, @fv, @fv, @fv, @fv, @fv, @fv, @fv;
--#
-- source: t/func_comparison.test:333
execute s2 using @sv, @sv, @sv, @sv, @sv, @sv, @sv, @sv, @sv, @sv;
--#
-- source: t/func_comparison.test:351
execute s3 using @iv, @iv, @iv, @iv, @iv, @iv, @iv, @iv, @iv, @iv;
--#
-- source: t/func_comparison.test:369
execute s3 using @dv, @dv, @dv, @dv, @dv, @dv, @dv, @dv, @dv, @dv;
--#
-- source: t/func_comparison.test:387
execute s3 using @fv, @fv, @fv, @fv, @fv, @fv, @fv, @fv, @fv, @fv;
