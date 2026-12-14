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
-- source: t/check_constraints.test:1048
CREATE TABLE t1 (id INT CHECK(id = proc()));
--#
-- source: t/check_constraints.test:1049
DROP PROCEDURE proc;
--#
-- source: t/check_constraints.test:1052
SET @v = 10;
--#
-- source: t/check_constraints.test:1054
CREATE TABLE t1 (id INT CHECK (id != @v));
--#
-- source: t/check_constraints.test:1058
CREATE TABLE t1 (id INT CHECK (id != @@global.max_execution_time));
--#
-- source: t/check_constraints.test:1060
CREATE TABLE t1 (id INt CHECK (id != @@session.max_execution_time));
--#
-- source: t/check_constraints.test:1064
CREATE TABLE t1 (id INT CHECK (id != (SELECT 1)));
--#
-- source: t/check_constraints.test:1076
CREATE TABLE t1 (
  c1 BIT(7) CHECK(c1 < B'1111100'),
  c2 BOOLEAN CHECK(c2 > 0),
  c3 TINYINT CHECK(c3 > 10),
  c4 SMALLINT CHECK(c4 > 10),
  c5 MEDIUMINT CHECK(c5 > 10),
  c6 INT CHECK(c6 > 10),
  c7 BIGINT CHECK(c7 > 10),
  c8 DECIMAL(6,2) CHECK(c8 > 10.1),
  c9 FLOAT(6,2) CHECK(c9 > 10.1),
  c10 DOUBLE(6,2) CHECK(c10 > 10.1));
--#
-- source: t/check_constraints.test:1090
INSERT INTO t1(c1) VALUES(B'1111110');
--#
-- source: t/check_constraints.test:1092
INSERT INTO t1(c2) VALUES(0);
--#
-- source: t/check_constraints.test:1094
INSERT INTO t1(c3) VALUES(1);
--#
-- source: t/check_constraints.test:1096
INSERT INTO t1(c4) VALUES(1);
--#
-- source: t/check_constraints.test:1098
INSERT INTO t1(c5) VALUES(1);
--#
-- source: t/check_constraints.test:1100
INSERT INTO t1(c6) VALUES(1);
--#
-- source: t/check_constraints.test:1102
INSERT INTO t1(c7) VALUES(1);
--#
-- source: t/check_constraints.test:1104
INSERT INTO t1(c8) VALUES(10.0);
--#
-- source: t/check_constraints.test:1106
INSERT INTO t1(c9) VALUES(10.0);
--#
-- source: t/check_constraints.test:1108
INSERT INTO t1(c10) VALUES(10.0);
--#
-- source: t/check_constraints.test:1110
INSERT INTO t1(c1,c2,c3,c4,c5,c6,c7,c8,c9,c10)
  VALUES(B'1111000',1,11,11,11,11,11,10.2,10.2,10.2);
--#
-- source: t/check_constraints.test:1119
CREATE TABLE t1(c1 CHAR(1) CHECK(c1 > 'a'),
  c2 VARCHAR(1) CHECK(c2 > 'a'),
  c3 BINARY(1) CHECK(c3 > 'a'),
  c4 VARBINARY(1) CHECK(c4 > 'a'),
  c5 TINYBLOB CHECK(c5 > 'a'),
  c6 TINYTEXT CHECK(c6 > 'a'),
  c7 BLOB CHECK(c7 > 'a'),
  c8 TEXT CHECK(c8 > 'a'),
  c9 MEDIUMBLOB CHECK(c9 > 'a'),
  c10 MEDIUMTEXT CHECK(c10 > 'a'),
  c11 LONGBLOB CHECK(c11 > 'a'),
  c12 LONGTEXT CHECK(c12 > 'a'));
--#
-- source: t/check_constraints.test:1136
INSERT INTO t1(c2) VALUES('a');
--#
-- source: t/check_constraints.test:1138
INSERT INTO t1(c3) VALUES('a');
--#
-- source: t/check_constraints.test:1140
INSERT INTO t1(c4) VALUES('a');
--#
-- source: t/check_constraints.test:1142
INSERT INTO t1(c5) VALUES('a');
--#
-- source: t/check_constraints.test:1144
INSERT INTO t1(c6) VALUES('a');
--#
-- source: t/check_constraints.test:1146
INSERT INTO t1(c7) VALUES('a');
--#
-- source: t/check_constraints.test:1148
INSERT INTO t1(c8) VALUES('a');
--#
-- source: t/check_constraints.test:1150
INSERT INTO t1(c9) VALUES('a');
--#
-- source: t/check_constraints.test:1152
INSERT INTO t1(c10) VALUES('a');
--#
-- source: t/check_constraints.test:1154
INSERT INTO t1(c11) VALUES('a');
--#
-- source: t/check_constraints.test:1156
INSERT INTO t1(c12) VALUES('a');
--#
-- source: t/check_constraints.test:1158
INSERT INTO t1(c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12)
  VALUES('b',"b","b","b","b","b","b","b","b","b","b","b");
--#
-- source: t/check_constraints.test:1167
CREATE TABLE t1 (c1 DATE CHECK(c1 > '2007-01-01'),
  c2 DATETIME CHECK(c2 > '2007-01-01 12:00:01'),
  c3 TIMESTAMP CHECK(c3 > '2007-01-01 00:00:01.000000'),
  c4 TIME CHECK(c4 > '12:00:01.000000'),
  c5 YEAR CHECK(c5 > '2007'));
--#
-- source: t/check_constraints.test:1174
INSERT INTO t1(c1) VALUES('2006-01-01');
--#
-- source: t/check_constraints.test:1176
INSERT INTO t1(c2) VALUES('2007-01-01 11:00:01');
--#
-- source: t/check_constraints.test:1178
INSERT INTO t1(c3) VALUES('2007-01-01 00:00:00.000000');
--#
-- source: t/check_constraints.test:1180
INSERT INTO t1(c4) VALUES('12:00:00.000000');
--#
-- source: t/check_constraints.test:1182
INSERT INTO t1(c5) VALUES('2006');
--#
-- source: t/check_constraints.test:1184
INSERT INTO t1(c1,c2,c3,c4,c5)
  VALUES('2008-01-01','2007-01-01 12:00:02','2007-01-01 00:00:02.000000',
        '12:00:02.000000','2008');
--#
-- source: t/check_constraints.test:1193
CREATE TABLE t1(
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(255),
  browser JSON CHECK( browser->'$.name' = "Chrome" ));
--#
-- source: t/check_constraints.test:1199
INSERT INTO t1(name,browser)
  VALUES('pageview','{ "name": "Safari", "os": "Mac" }');
--#
-- source: t/check_constraints.test:1202
INSERT INTO t1(name,browser)
  VALUES('pageview','{ "name": "Chrome", "os": "Mac" }');
--#
-- source: t/check_constraints.test:1212
CREATE TABLE t1 (c1 ENUM ('a','b') CHECK (c1 IN ('c', 'd')) );
--#
-- source: t/check_constraints.test:1217
INSERT INTO t1 VALUES('b');
--#
-- source: t/check_constraints.test:1219
INSERT INTO t1 VALUES('c');
--#
-- source: t/check_constraints.test:1221
INSERT INTO t1 VALUES('d');
--#
-- source: t/check_constraints.test:1228
CREATE TABLE t1 (c1 SET ('a','b') CHECK (c1 IN ('c', 'd')) );
--#
-- source: t/check_constraints.test:1244
CREATE TABLE t1(
  pt POINT CHECK(ST_Equals(pt, ST_GEOMFROMTEXT('POINT(10 20)')) = TRUE),
  lnstr LINESTRING CHECK(ST_Equals(lnstr, ST_GEOMFROMTEXT('LINESTRING(0 0,5 5,6 6)'))),
  mlnstr MULTILINESTRING CHECK(ST_Equals(mlnstr, ST_GEOMFROMTEXT('MULTILINESTRING((0 0,2 3,4 5),
                                                                  (6 6,8 8,9 9,10 10))'))),
  poly POLYGON CHECK(ST_Equals(poly, ST_GEOMFROMTEXT('POLYGON((0 0,6 7,8 8,3 9,0 0),
                                                     (3 6,4 6,4 7,3 6))'))),
  mpoly MULTIPOLYGON CHECK(ST_Equals(mpoly, ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)),
                                                             ((2 2,4 5,6 2,2 2)))'))));
--#
-- source: t/check_constraints.test:1256
INSERT INTO t1(pt) VALUES (ST_GEOMFROMTEXT('POINT(10 21)'));
--#
-- source: t/check_constraints.test:1258
INSERT INTO t1(lnstr) VALUES (ST_GEOMFROMTEXT('LINESTRING(0 0,5 5,6 7)'));
--#
-- source: t/check_constraints.test:1260
INSERT INTO t1(mlnstr) VALUES (ST_GEOMFROMTEXT('MULTILINESTRING((0 0,2 3,4 5),(6 6,8 8,9 9,10 11))'));
--#
-- source: t/check_constraints.test:1262
INSERT INTO t1(poly) VALUES (ST_GEOMFROMTEXT('POLYGON((0 0,6 7,8 8,3 9,0 0),(3 6,4 6,4 8,3 6))'));
--#
-- source: t/check_constraints.test:1264
INSERT INTO t1(mpoly) VALUES (ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)),((2 2,4 5,6 3,2 2)))'));
--#
-- source: t/check_constraints.test:1266
INSERT INTO t1(pt) VALUES (ST_GEOMFROMTEXT('POINT(10 20)'));
--#
-- source: t/check_constraints.test:1267
INSERT INTO t1(lnstr) VALUES (ST_GEOMFROMTEXT('LINESTRING(0 0,5 5,6 6)'));
--#
-- source: t/check_constraints.test:1268
INSERT INTO t1(mlnstr) VALUES (ST_GEOMFROMTEXT('MULTILINESTRING((0 0,2 3,4 5),(6 6,8 8,9 9,10 10))'));
--#
-- source: t/check_constraints.test:1269
INSERT INTO t1(poly) VALUES (ST_GEOMFROMTEXT('POLYGON((0 0,6 7,8 8,3 9,0 0),(3 6,4 6,4 7,3 6))'));
--#
-- source: t/check_constraints.test:1270
INSERT INTO t1(mpoly) VALUES (ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)),((2 2,4 5,6 2,2 2)))'));
--#
-- source: t/check_constraints.test:1278
CREATE TABLE student
(
   id      	INT,
   stu_code 	VARCHAR(10),
   name    	VARCHAR(14),
   email   	VARCHAR(20),
   scholarship 	INT,
   country 	VARCHAR(20),
   CONSTRAINT ck1 CHECK (id != 0),
   CONSTRAINT ck2 CHECK (stu_code like 'j%'),
   CONSTRAINT ck3 CHECK (lower(name) != "noname"),
   CONSTRAINT ck4 CHECK (REGEXP_LIKE(email,'@')),
   CONSTRAINT ck5 CHECK (scholarship BETWEEN 5000 AND 20000),
   CONSTRAINT ck6 CHECK (country IN ('usa','uk'))
);
--#
-- source: t/check_constraints.test:1293
SHOW CREATE TABLE student;
--#
-- source: t/check_constraints.test:1296
INSERT INTO student VALUES(0,"j001","name1","name1@oracle.com",6000,'usa');
--#
-- source: t/check_constraints.test:1298
INSERT INTO student VALUES(1,"s001","name1","name1@oracle.com",6000,'usa');
--#
-- source: t/check_constraints.test:1300
INSERT INTO student VALUES(1,"j001","NONAME","name1@oracle.com",6000,'usa');
--#
-- source: t/check_constraints.test:1302
INSERT INTO student VALUES(1,"j001","name1","name1oracle.com",6000,'usa');
--#
-- source: t/check_constraints.test:1304
INSERT INTO student VALUES(1,"j001","name1","name1@oracle.com",4000,'usa');
--#
-- source: t/check_constraints.test:1306
INSERT INTO student VALUES(1,"j001","name1","name1@oracle.com",6000,'nocountry');
--#
-- source: t/check_constraints.test:1308
INSERT INTO student VALUES(1,"j001","name1","name1@oracle.com",6000,'usa');
--#
-- source: t/check_constraints.test:1309
SELECT * FROM student;
--#
-- source: t/check_constraints.test:1310
DROP TABLE student;
--#
-- source: t/check_constraints.test:1317
CREATE TABLE t1(c1 INT, c2 VARCHAR(20));
--#
-- source: t/check_constraints.test:1318
ALTER TABLE t1 ADD CONSTRAINT ck1 CHECK ( c1 > c2 );
--#
-- source: t/check_constraints.test:1328
CREATE TABLE t1(c1 INT, CHECK ( c1 IN ( SELECT COALESCE(NULL, 1, 1))));
--#
-- source: t/check_constraints.test:1330
CREATE TABLE t1(c1 INT, CHECK ( c1 < ( SELECT COALESCE(NULL, 1, 1))));
--#
-- source: t/check_constraints.test:1331
CREATE TABLE t1(c1 INT , CHECK ( c1 <=> NULL ));
--#
-- source: t/check_constraints.test:1339
INSERT INTO t1(c2) VALUES(10);
--#
-- source: t/check_constraints.test:1340
INSERT INTO t1(c2) VALUES(11);
--#
-- source: t/check_constraints.test:1344
INSERT INTO t1(c3) VALUES(9);
--#
-- source: t/check_constraints.test:1345
INSERT INTO t1(c3) VALUES(10);
--#
-- source: t/check_constraints.test:1349
INSERT INTO t1(c4) VALUES(10);
--#
-- source: t/check_constraints.test:1350
INSERT INTO t1(c4) VALUES(9);
--#
-- source: t/check_constraints.test:1354
INSERT INTO t1(c5) VALUES(11);
--#
-- source: t/check_constraints.test:1355
INSERT INTO t1(c5) VALUES(10);
--#
-- source: t/check_constraints.test:1359
INSERT INTO t1(c6) VALUES(10);
--#
-- source: t/check_constraints.test:1360
INSERT INTO t1(c6) VALUES(20);
--#
-- source: t/check_constraints.test:1364
INSERT INTO t1(c7) VALUES(10);
--#
-- source: t/check_constraints.test:1365
INSERT INTO t1(c7) VALUES(20);
--#
-- source: t/check_constraints.test:1369
INSERT INTO t1(c8) VALUES(1);
--#
-- source: t/check_constraints.test:1370
INSERT INTO t1(c8) VALUES(3);
--#
-- source: t/check_constraints.test:1374
INSERT INTO t1(c9) VALUES(3);
--#
-- source: t/check_constraints.test:1375
INSERT INTO t1(c9) VALUES(1);
--#
-- source: t/check_constraints.test:1379
INSERT INTO t1(c10) VALUES(1);
--#
-- source: t/check_constraints.test:1381
INSERT INTO t1(c10) VALUES(3);
--#
-- source: t/check_constraints.test:1382
INSERT INTO t1(c10) VALUES(10);
--#
-- source: t/check_constraints.test:1386
INSERT INTO t1(c11) VALUES(2007);
--#
-- source: t/check_constraints.test:1388
INSERT INTO t1(c11) VALUES(2008);
--#
-- source: t/check_constraints.test:1389
INSERT INTO t1(c11) VALUES(2009);
--#
-- source: t/check_constraints.test:1393
INSERT INTO t1(c12) VALUES(15);
--#
-- source: t/check_constraints.test:1394
INSERT INTO t1(c12) VALUES(25);
--#
-- source: t/check_constraints.test:1398
INSERT INTO t1(c13) VALUES(1);
--#
-- source: t/check_constraints.test:1399
INSERT INTO t1(c13) VALUES(15);
--#
-- source: t/check_constraints.test:1403
INSERT INTO t1(c14) VALUES('Good');
--#
-- source: t/check_constraints.test:1404
INSERT INTO t1(c14) VALUES('All');
--#
-- source: t/check_constraints.test:1408
INSERT INTO t1(c15) VALUES(1);
--#
-- source: t/check_constraints.test:1409
INSERT INTO t1(c15) VALUES(0);
--#
-- source: t/check_constraints.test:1421
INSERT INTO t1 VALUES(1,10);
--#
-- source: t/check_constraints.test:1424
INSERT INTO t1 VALUES(15,25);
--#
-- source: t/check_constraints.test:1425
ALTER TABLE t1 DROP CHECK `t1_chk_1`;
--#
-- source: t/check_constraints.test:1426
ALTER TABLE t1 DROP CHECK `t1_chk_2`;
--#
-- source: t/check_constraints.test:1431
INSERT INTO t1 VALUES(5,10);
--#
-- source: t/check_constraints.test:1433
INSERT INTO t1 VALUES(5,25);
--#
-- source: t/check_constraints.test:1440
INSERT INTO t1 VALUES(15,10);
--#
-- source: t/check_constraints.test:1450
CREATE TABLE t1(c1 INT DEFAULT 2 PRIMARY KEY CHECK(c1 > 1 OR c1 IS NOT NULL));
--#
-- source: t/check_constraints.test:1457
CREATE TABLE t1(c1 INT DEFAULT 2 PRIMARY KEY CHECK(c1 > 1 OR c1 > 2));
--#
-- source: t/check_constraints.test:1460
INSERT INTO t1 VALUES(2);
--#
-- source: t/check_constraints.test:1463
CREATE TABLE t1(c1 INT DEFAULT 2 PRIMARY KEY CHECK(c1 > 1 AND c1 IS NOT NULL));
--#
-- source: t/check_constraints.test:1472
CREATE DATABASE test1;
--#
-- source: t/check_constraints.test:1473
CREATE DATABASE test2;
--#
-- source: t/check_constraints.test:1474
USE test1;
--#
-- source: t/check_constraints.test:1475
CREATE TABLE t1(c1 INT, c2 INT CHECK (c2 < 10));
--#
-- source: t/check_constraints.test:1481
ALTER TABLE test1.t1 rename test2.t1;
--#
-- source: t/check_constraints.test:1483
USE test2;
--#
-- source: t/check_constraints.test:1489
DROP DATABASE test2;
--#
-- source: t/check_constraints.test:1490
DROP DATABASE test1;
--#
-- source: t/check_constraints.test:1506
ALTER TABLE test1.t1 rename test2.t2;
--#
-- source: t/check_constraints.test:1513
SELECT * FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS WHERE TABLE_NAME='t2';
--#
-- source: t/check_constraints.test:1522
CREATE TABLE parent(pid INT NOT NULL PRIMARY KEY CHECK(pid > 1));
--#
-- source: t/check_constraints.test:1523
CREATE TABLE child(cid INT CHECK(cid > 1),
  CONSTRAINT fk FOREIGN KEY (cid) REFERENCES parent(pid));
--#
-- source: t/check_constraints.test:1525
SHOW CREATE TABLE parent;
--#
-- source: t/check_constraints.test:1526
SHOW CREATE TABLE child;
--#
-- source: t/check_constraints.test:1527
INSERT INTO parent VALUES(2);
--#
-- source: t/check_constraints.test:1529
INSERT INTO child VALUES(1);
--#
-- source: t/check_constraints.test:1531
INSERT INTO child VALUES(3);
--#
-- source: t/check_constraints.test:1532
INSERT INTO child VALUES(2);
--#
-- source: t/check_constraints.test:1533
SELECT * FROM parent;
--#
-- source: t/check_constraints.test:1534
SELECT * FROM child;
--#
-- source: t/check_constraints.test:1535
DROP TABLE child;
--#
-- source: t/check_constraints.test:1536
DROP TABLE parent;
--#
-- source: t/check_constraints.test:1542
CREATE TABLE parent (a INT PRIMARY KEY);
--#
-- source: t/check_constraints.test:1545
CREATE TABLE child (
                    b INT,
                    c INT CHECK (c < 10),
                    INDEX(b),
                    FOREIGN KEY (b) REFERENCES parent(a) ON DELETE SET NULL,
                    CHECK (b IS NOT NULL)
                   );
--#
-- source: t/check_constraints.test:1552
CREATE TABLE child (
                    b INT,
                    c INT CHECK (c < 10),
                    INDEX(b),
                    FOREIGN KEY (b) REFERENCES parent(a) ON DELETE SET NULL
                   );
--#
-- source: t/check_constraints.test:1560
ALTER TABLE child DROP FOREIGN KEY child_ibfk_1;
--#
-- source: t/check_constraints.test:1568
CREATE TABLE child (
                    b INT,
                    c INT CHECK (c < 10),
                    INDEX(b),
                    FOREIGN KEY (b) REFERENCES parent(a) ON UPDATE SET NULL,
                    CHECK (b IS NOT NULL)
                   );
--#
-- source: t/check_constraints.test:1575
CREATE TABLE child (
                    b INT,
                    c INT CHECK (c < 10),
                    INDEX(b),
                    FOREIGN KEY (b) REFERENCES parent(a) ON UPDATE SET NULL
                   );
--#
-- source: t/check_constraints.test:1591
CREATE TABLE child (
                    b INT,
                    c INT CHECK (c < 10),
                    INDEX(b),
                    FOREIGN KEY (b) REFERENCES parent(a) ON UPDATE CASCADE,
                    CHECK (b IS NOT NULL)
                   );
--#
-- source: t/check_constraints.test:1598
CREATE TABLE child (
                    b INT,
                    c INT CHECK (c < 10),
                    INDEX(b),
                    FOREIGN KEY (b) REFERENCES parent(a) ON UPDATE CASCADE
                   );
--#
-- source: t/check_constraints.test:1618
CREATE TABLE t2(c1 INT, c2 INT);
--#
-- source: t/check_constraints.test:1622
CREATE TRIGGER before_t2_insert
  BEFORE INSERT ON t2
  FOR EACH ROW
  BEGIN
    INSERT INTO t1 VALUES(NEW.c1,NEW.c2);
  END
//
DELIMITER ;//

--error ER_CHECK_CONSTRAINT_VIOLATED
INSERT INTO t2 VALUES(1,20);
SELECT * FROM t1;
SELECT * FROM t2;
DROP TRIGGER before_t2_insert;


DELIMITER;
--#
-- source: t/check_constraints.test:1639
CREATE TRIGGER after_t2_insert
  AFTER INSERT ON t2
  FOR EACH ROW
  BEGIN
    INSERT INTO t1 VALUES(NEW.c1,NEW.c2);
  END
//
DELIMITER ;//

--error ER_CHECK_CONSTRAINT_VIOLATED
INSERT INTO t2 VALUES(1,30);
SELECT * FROM t1;
SELECT * FROM t2;
DROP TRIGGER after_t2_insert;


INSERT INTO t2 VALUES(1,5);
INSERT INTO t1 VALUES(1,5);
DELIMITER;
--#
-- source: t/check_constraints.test:1658
CREATE TRIGGER before_t2_update
  BEFORE UPDATE ON t2
  FOR EACH ROW
  BEGIN
    UPDATE t1 SET c2=NEW.c2 WHERE c1=NEW.c1;
  END
//
DELIMITER ;//

--error ER_CHECK_CONSTRAINT_VIOLATED
UPDATE t2 SET c2=20 WHERE c1=1;
SELECT * FROM t1;
SELECT * FROM t2;
DROP TRIGGER before_t2_update;


DELIMITER;
--#
-- source: t/check_constraints.test:1675
CREATE TRIGGER after_t2_update
  AFTER UPDATE ON t2
  FOR EACH ROW
  BEGIN
    UPDATE t1 SET c2=NEW.c2 WHERE c1=NEW.c1;
  END
//
DELIMITER ;//

--error ER_CHECK_CONSTRAINT_VIOLATED
UPDATE t2 SET c2=20 WHERE c1=1;
SELECT * FROM t1;
SELECT * FROM t2;
DROP TRIGGER after_t2_update;


DELIMITER;
--#
-- source: t/check_constraints.test:1692
CREATE TRIGGER before_t1_insert
  BEFORE INSERT ON t1
  FOR EACH ROW
  BEGIN
    IF (NEW.c2 >= 10) THEN
      SET NEW.c2 = 0;
    END IF;
  END
//


CREATE TRIGGER before_t1_update
  BEFORE UPDATE ON t1
  FOR EACH ROW
  BEGIN
    IF (NEW.c2 >= 10) THEN
      SET NEW.c2 = 0;
    END IF;
  END
//
DELIMITER ;//



INSERT INTO t1 VALUES(1, 11);
UPDATE t1 SET c2 = 11 WHERE c1 = 1;

DROP TRIGGER before_t1_insert;
DROP TRIGGER before_t1_update;
DROP TABLE t1,t2;


--echo 
--echo 
--echo 
CREATE TABLE t1(c1 int CONSTRAINT ck1 CHECK(c1 < 5));

DELIMITER;
--#
-- source: t/check_constraints_debug.test:14
SET DEBUG_SYNC="after_acquiring_lock_on_check_constraints SIGNAL cc_locked WAIT_FOR continue";
--#
-- source: t/check_constraints_debug.test:18
SET DEBUG_SYNC="now WAIT_FOR cc_locked";
--#
-- source: t/check_constraints_debug.test:25
SELECT count(*) = 1 FROM INFORMATION_SCHEMA.PROCESSLIST
  WHERE state = "Waiting for check constraint metadata lock" AND
        info  = "CREATE TABLE t2 (f1 INT, f2 INT, CONSTRAINT t1_ck CHECK(f2 < 10))";
--#
-- source: t/check_constraints_debug.test:29
SET DEBUG_SYNC="now SIGNAL continue";
--#
-- source: t/check_constraints_debug.test:43
SET DEBUG_SYNC="after_acquiring_lock_on_check_constraints_for_rename SIGNAL cc_locked WAIT_FOR continue";
--#
-- source: t/check_constraints_debug.test:55
SELECT count(*) = 1 FROM INFORMATION_SCHEMA.PROCESSLIST
  WHERE state = "Waiting for check constraint metadata lock" AND
        info  = "CREATE TABLE t3 (f1 INT, CONSTRAINT t1_chk_1 CHECK (f1 < 10))";
--#
-- source: t/check_constraints_debug.test:119
SELECT count(*) = 1 FROM INFORMATION_SCHEMA.PROCESSLIST
  WHERE state = "Waiting for check constraint metadata lock" AND
        info  = "CREATE TABLE t2 (f1 INT, CONSTRAINT t1_chk_1 CHECK (f1 < 10))";
--#
-- source: t/check_constraints_debug.test:172
SET @binlog_format_saved = @@binlog_format;
--#
-- source: t/check_constraints_debug.test:173
SET binlog_format = 'STATEMENT';
--#
-- source: t/check_constraints_debug.test:174
CREATE TABLE t2 (f1 INT, f2 INT, f3 INT CONSTRAINT f3_ck CHECK(f3 < 10));
--#
-- source: t/check_constraints_debug.test:176
INSERT INTO t2 VALUES (5, 5, 5);
--#
-- source: t/check_constraints_debug.test:178
SET DEBUG_SYNC="skip_check_constraints_on_unaffected_columns SIGNAL check_proc_state WAIT_FOR continue";
--#
-- source: t/check_constraints_debug.test:185
SET DEBUG_SYNC="now WAIT_FOR check_proc_state";
--#
-- source: t/check_constraints_debug.test:187
SELECT count(*) = 1 FROM INFORMATION_SCHEMA.PROCESSLIST
                      WHERE info = "UPDATE t2 SET f2 = 10 WHERE f1 = 5" AND
                            state LIKE '%skip_check_constraints_on_unaffected_columns%';
--#
-- source: t/check_constraints_debug.test:196
SET binlog_format=@binlog_format_saved;
--#
-- source: t/check_constraints_debug.test:202
SET DEBUG_SYNC='RESET';
--#
-- source: t/check_constraints_debug.test:216
CREATE TABLE t1 (c1 INT, c2 INT CHECK (c2 < 100));
--#
-- source: t/check_constraints_debug.test:217
ALTER TABLE t1 DROP COLUMN c2;
--#
-- source: t/check_constraints_debug.test:221
SET SESSION debug= '-d,info:-O';
--#
-- source: t/check_constraints_myisam.test:8
CREATE TABLE t1(f1 INT CHECK (f1 < 10)) ENGINE = myisam;
--#
-- source: t/check_constraints_myisam.test:10
ALTER TABLE t1 ADD f2 INT, ALGORITHM=copy;
--#
-- source: t/check_constraints_myisam.test:12
ALTER TABLE t1 ALTER f1 SET DEFAULT 10, ALGORITHM=INPLACE;
--#
-- source: t/check_myisam.test:15
SET @@session.default_tmp_storage_engine = MyISAM;
--#
-- source: t/check_myisam.test:17
SELECT @@global.default_tmp_storage_engine;
--#
-- source: t/check_myisam.test:18
SELECT @@session.default_tmp_storage_engine;
--#
-- source: t/check_myisam.test:20
CREATE TEMPORARY TABLE t1(a INT);
--#
-- source: t/check_myisam.test:38
CREATE TABLE t2(i INT) ENGINE=MYISAM;
--#
-- source: t/check_myisam.test:42
CHECK TABLE t2 FOR UPGRADE;
--#
-- source: t/check_myisam.test:47
ALTER TABLE t2 CHANGE COLUMN i j INT, ALGORITHM=INPLACE;
--#
-- source: t/check_myisam.test:53
ALTER TABLE t2 CHANGE COLUMN j k INT, ALGORITHM=COPY;
--#
-- source: t/clear_diag_area.test:3
SELECT @@max_heap_table_size INTO @old_max_heap_table_size;
--#
-- source: t/clear_diag_area.test:10
DROP TABLE no_such_table;
--#
-- source: t/clear_diag_area.test:12
SHOW ERRORS;
--#
-- source: t/clear_diag_area.test:14
SHOW COUNT(*) ERRORS;
--#
-- source: t/clear_diag_area.test:15
SHOW COUNT(*) WARNINGS;
--#
-- source: t/clear_diag_area.test:18
SELECT @n, @err_no, @err_txt;
--#
-- source: t/clear_diag_area.test:39
SELECT @@error_count;
--#
-- source: t/clear_diag_area.test:43
SELECT @@warning_count;
--#
-- source: t/clear_diag_area.test:46
CREATE TABLE IF NOT EXISTS t2 (f1 INT);
--#
-- source: t/clear_diag_area.test:71
GET DIAGNOSTICS;
--#
-- source: t/clear_diag_area.test:95
CREATE PROCEDURE p0_proc_with_warning ()
BEGIN
  SELECT CAST('2001-01-01' AS SIGNED INT);
END|

CREATE PROCEDURE p1_declare_handler_preserves ()
BEGIN
  DECLARE CONTINUE HANDLER FOR NOT FOUND
  BEGIN

     

    DECLARE red CONDITION FOR 1051;
    DECLARE CONTINUE HANDLER FOR red
    BEGIN
      GET DIAGNOSTICS @n0 = NUMBER;
      GET DIAGNOSTICS CONDITION 1 @e0 = MYSQL_ERRNO, @t0 = MESSAGE_TEXT;
    END;

     

    GET DIAGNOSTICS @n1 = NUMBER;
    GET DIAGNOSTICS CONDITION 1 @e1 = MYSQL_ERRNO, @t1 = MESSAGE_TEXT;
  END;

  SET @n1 = 0, @e1 = 0, @t1 = 'handler was not run or GET DIAGNOSTICS failed';

  SIGNAL SQLSTATE '02000' SET MESSAGE_TEXT = 'signal message';

   

  SELECT @n1, @e1, @t1;
END|



CREATE PROCEDURE p2_declare_variable_clears ()
BEGIN
  DECLARE CONTINUE HANDLER FOR NOT FOUND
  BEGIN

     

    DECLARE v1 INT;

    GET DIAGNOSTICS @n2 = NUMBER;
    GET DIAGNOSTICS CONDITION 1 @e2 = MYSQL_ERRNO, @t2 = MESSAGE_TEXT;
  END;

  SET @n2 = 0, @e2 = 0, @t2 = 'handler was not run or GET DIAGNOSTICS failed';

  SIGNAL SQLSTATE '02000' SET MESSAGE_TEXT = 'signal message';

   

  SELECT @n2, @e2, @t2;
END|



CREATE PROCEDURE p6_bubble_warning ()
BEGIN
  DECLARE CONTINUE HANDLER FOR NOT FOUND
  BEGIN

     

    GET DIAGNOSTICS CONDITION 99 @e6 = MYSQL_ERRNO, @t6 = MESSAGE_TEXT;
  END;

  SET @n2 = 0, @e2 = 0, @t2 = 'handler was not run or GET DIAGNOSTICS failed';

  SIGNAL SQLSTATE '02000' SET MESSAGE_TEXT = 'signal message';
END|



CREATE PROCEDURE p5_declare_variable_clears ()
BEGIN
  DECLARE CONTINUE HANDLER FOR NOT FOUND
  BEGIN

     

    DECLARE v1 INT DEFAULT 'meow';

    GET DIAGNOSTICS @n5 = NUMBER;
    GET DIAGNOSTICS CONDITION 1 @e5= MYSQL_ERRNO, @t5 = MESSAGE_TEXT;
  END;

  SET @n5 = 0, @e5 = 0, @t5 = 'handler was not run or GET DIAGNOSTICS failed';

  SIGNAL SQLSTATE '02000' SET MESSAGE_TEXT = 'signal message';

   

  SELECT @n5, @e5, @t5;
  SELECT "still here, we got a warning, not an exception!";
END|



CREATE PROCEDURE p3_non_diagnostics_stmt_clears ()
BEGIN
  DECLARE CONTINUE HANDLER FOR NOT FOUND
  BEGIN

     

    SET @t3 = 'handler was run, but GET DIAGNOSTICS failed';
    SELECT 1 FROM DUAL;

    GET CURRENT DIAGNOSTICS @n3 = NUMBER;
    GET CURRENT DIAGNOSTICS CONDITION 1 @e3 = MYSQL_ERRNO, @t3 = MESSAGE_TEXT;
  END;

  SET @n3 = 0, @e3 = 0, @t3 = 'handler was not run or GET DIAGNOSTICS failed';

  SIGNAL SQLSTATE '02000' SET MESSAGE_TEXT = 'signal message';

   

  SELECT @n3, @e3, @t3;
END|



CREATE PROCEDURE p4_unhandled_exception_returned ()
BEGIN

   

  DROP TABLE no_such_table;
  SELECT "we should never get here";
END|





CREATE PROCEDURE p7_show_warnings ()
BEGIN
  SHOW VARIABLES LIKE 'foo';
  SHOW WARNINGS;
  SELECT "(SHOW WARNINGS does not have to come last)";
END|

CREATE PROCEDURE p8a_empty ()
BEGIN
END|

CREATE PROCEDURE p8b_show_warnings ()
BEGIN
  SHOW WARNINGS;
END|


DELIMITER ;|


--echo
--echo 
--echo 
CALL p0_proc_with_warning;
DROP PROCEDURE p0_proc_with_warning;


--echo
--echo 
--echo 
CALL p1_declare_handler_preserves;
DROP PROCEDURE p1_declare_handler_preserves;


--echo
--echo 
--echo 
CALL p2_declare_variable_clears;
DROP PROCEDURE p2_declare_variable_clears;

--echo
--echo 
--echo 
CALL p5_declare_variable_clears;
DROP PROCEDURE p5_declare_variable_clears;

--echo
--echo 
--echo 
CALL p6_bubble_warning;
DROP PROCEDURE p6_bubble_warning;

--echo
--echo 
--echo 
CALL p3_non_diagnostics_stmt_clears;
DROP PROCEDURE p3_non_diagnostics_stmt_clears;

--echo
--echo 
--echo 
--error ER_BAD_TABLE_ERROR
CALL p4_unhandled_exception_returned;
DROP PROCEDURE p4_unhandled_exception_returned;

--echo
--echo 
--echo 
CALL p7_show_warnings;
DROP PROCEDURE p7_show_warnings;

--echo
--echo 
--echo 
--echo 
--echo 
--error ER_BAD_TABLE_ERROR
DROP TABLE no_such_table;
CALL p8a_empty;
SHOW WARNINGS;
DROP PROCEDURE p8a_empty;

--error ER_BAD_TABLE_ERROR
DROP TABLE no_such_table;
CALL p8b_show_warnings;
DROP PROCEDURE p8b_show_warnings;

--echo
--echo 
--echo 
--echo 

DELIMITER;
--#
-- source: t/clear_diag_area.test:342
CREATE FUNCTION f2_unseen_warnings() RETURNS INT
BEGIN
   
  SET @@max_heap_table_size= 1;
   
  RETURN 1;
END|
DELIMITER ;|


DELIMITER;
--#
-- source: t/clear_diag_area.test:353
CREATE FUNCTION f3_stacking_warnings() RETURNS TEXT
BEGIN
   
  RETURN CAST('2001-01-01' AS SIGNED INT);
END|
DELIMITER ;|



DELIMITER;
--#
-- source: t/clear_diag_area.test:407
CREATE PROCEDURE p10_ps_with_warning ()
BEGIN
  DECLARE CONTINUE HANDLER FOR 1050 SELECT "a warn place";
  EXECUTE stmt1;
END|

DELIMITER ;|

CALL p10_ps_with_warning ();

DROP PROCEDURE p10_ps_with_warning;
DEALLOCATE PREPARE stmt1;
DROP TABLE t1;

--echo 
PREPARE stmt1 FROM 'create table if not exists t1 (f1 year)';
EXECUTE stmt1;
EXECUTE stmt1;
DEALLOCATE PREPARE stmt1;
DROP TABLE t1;



--echo
--echo 
--echo 
--echo 
--echo 
SET @sql1='GET DIAGNOSTICS CONDITION 1 @err_no = MYSQL_ERRNO, @err_txt = MESSAGE_TEXT';
--error ER_UNSUPPORTED_PS
PREPARE stmt1 FROM @sql1;

--echo
--echo 
--error ER_UNSUPPORTED_PS
PREPARE stmt2 FROM 'SHOW WARNINGS';
--error ER_UNSUPPORTED_PS
PREPARE stmt2 FROM 'SHOW ERRORS';
--error ER_UNSUPPORTED_PS
PREPARE stmt2 FROM 'SHOW COUNT(*) WARNINGS';
--error ER_UNSUPPORTED_PS
PREPARE stmt2 FROM 'SHOW COUNT(*) ERRORS';
--error ER_UNSUPPORTED_PS
PREPARE stmt2 FROM 'SELECT @@warning_count';
--error ER_UNSUPPORTED_PS
PREPARE stmt2 FROM 'SELECT @@error_count';



--echo
--echo 
--echo 


SET @@max_heap_table_size= 1;

SELECT 1;
SHOW WARNINGS;
--echo


SET @@max_heap_table_size= 1;

SELECT 1 FROM (SELECT 1) t1;
SHOW WARNINGS;



--echo
--echo 
--echo 

DELIMITER;
--#
-- source: t/clear_diag_area.test:481
CREATE PROCEDURE peter1 ()
BEGIN
  DECLARE v INTEGER DEFAULT 1234;

  DECLARE CONTINUE HANDLER FOR SQLWARNING
  BEGIN
    SHOW WARNINGS;
    SELECT "handler done: ",v;
  END;

  CREATE TABLE gg (smallint_column SMALLINT);
  CALL peter2(v);
END|

CREATE PROCEDURE peter2 (INOUT v INTEGER)
BEGIN
  INSERT INTO gg (smallint_column) VALUES (32769);
  GET DIAGNOSTICS v = ROW_COUNT;
END|

CREATE PROCEDURE peter3(a DECIMAL(2,2))
BEGIN
   DECLARE b DECIMAL(2,2) DEFAULT @var;
END|

DELIMITER ;|

CALL peter1();

DROP PROCEDURE peter2;
DROP PROCEDURE peter1;
DROP TABLE gg;

SET @var="foo";
CALL peter3("bar");
DROP PROCEDURE peter3;


--echo
--echo 
--echo 

DELIMITER;
--#
-- source: t/clear_diag_area.test:525
CREATE TABLE t3 (id INT NOT NULL)|
  
CREATE PROCEDURE bug15231_1()
BEGIN
  DECLARE xid INTEGER;
  DECLARE xdone INTEGER DEFAULT 0;
  DECLARE CONTINUE HANDLER FOR NOT FOUND SET xdone = 1;

  SET xid=NULL;
  CALL bug15231_2a(xid);
  SELECT "1,0", xid, xdone;

  SET xid=NULL;
  CALL bug15231_2b(xid);
  SELECT "NULL, 1", xid, xdone;
END|





CREATE PROCEDURE bug15231_2a(INOUT ioid INTEGER)
BEGIN
  SELECT "Before NOT FOUND condition is triggered" AS '1';
  SELECT id INTO ioid FROM t3 WHERE id=ioid;
  SELECT "After NOT FOUND condtition is triggered" AS '2';

  IF ioid IS NULL THEN
    SET ioid=1;
  END IF;
END|





CREATE PROCEDURE bug15231_2b(INOUT ioid INTEGER)
BEGIN
  SELECT id INTO ioid FROM t3 WHERE id=ioid;
END|

CALL bug15231_1()|

DROP PROCEDURE bug15231_1|
DROP PROCEDURE bug15231_2a|
DROP PROCEDURE bug15231_2b|

--echo 

CREATE PROCEDURE bug15231_3()
BEGIN
  DECLARE EXIT HANDLER FOR SQLWARNING
    SELECT 'Caught it (correct)' AS 'Result';

  CALL bug15231_4();
END|

CREATE PROCEDURE bug15231_4()
BEGIN
  DECLARE x DECIMAL(2,1);

  SET x = 'zap';
  SHOW WARNINGS;
END|

CALL bug15231_3()|

--echo 

CREATE PROCEDURE bug15231_5()
BEGIN
  DECLARE EXIT HANDLER FOR SQLWARNING
    SELECT 'Caught it (wrong)' AS 'Result';

  CALL bug15231_6();
END|

CREATE PROCEDURE bug15231_6()
BEGIN
  DECLARE x DECIMAL(2,1);

  SET x = 'zap';
  SELECT id FROM t3;
END|

CALL bug15231_5()|

--echo 

--echo 

CREATE PROCEDURE bug15231_7()
BEGIN
  DECLARE EXIT HANDLER FOR SQLEXCEPTION
    SELECT 'Caught it (right)' AS 'Result';

  CALL bug15231_8();
END|

CREATE PROCEDURE bug15231_8()
BEGIN
  DROP TABLE no_such_table;
  SELECT 'Caught it (wrong)' AS 'Result';
END|

CALL bug15231_7()|

--echo 

DROP TABLE t3|

DROP PROCEDURE bug15231_3|
DROP PROCEDURE bug15231_4|
DROP PROCEDURE bug15231_5|
DROP PROCEDURE bug15231_6|
DROP PROCEDURE bug15231_7|
DROP PROCEDURE bug15231_8|

DELIMITER ;|

SET sql_mode = 'NO_ENGINE_SUBSTITUTION';

--echo

SET @@max_heap_table_size= @old_max_heap_table_size;

--echo
--echo 
--echo 
--echo 

--echo
--echo 
--echo
--#
-- source: t/client_xml.test:5
set @old_concurrent_insert= @@global.concurrent_insert;
--#
-- source: t/client_xml.test:13
create table t1 (
  `a&b` int,
  `a<b` int,
  `a>b` text
);
--#
-- source: t/client_xml.test:18
insert into t1 values (1, 2, 'a&b a<b a>b');
--#
-- source: t/comment_column.test:5
create table t1 (c1 VARCHAR(10) NOT NULL COMMENT 'Abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcd', c2 INTEGER COMMENT 'aBcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcd',c3 INTEGER COMMENT '012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789', c4 INTEGER, c5 INTEGER, c6 INTEGER, c7 INTEGER, INDEX i1 (c1) COMMENT 'i1 comment',INDEX i2(c2) 
) COMMENT='ABCDEFGHIJabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcd';
--#
-- source: t/comment_column.test:7
SELECT table_comment,char_length(table_comment) FROM information_schema.tables WHERE table_name='t1';
--#
-- source: t/comment_column.test:8
SELECT column_comment,char_length(column_comment) FROM information_schema.columns WHERE table_name='t1' ORDER BY column_comment;
--#
-- source: t/comment_column.test:10
SELECT comment,index_comment,char_length(index_comment) FROM information_schema.statistics WHERE table_name='t1';
--#
-- source: t/comment_column.test:15
ALTER TABLE t1 ADD COLUMN c8 INTEGER COMMENT 'ABCdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcd';
--#
-- source: t/comment_column.test:25
ALTER TABLE t1 ADD COLUMN c9 INTEGER COMMENT 'ABCDefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcd';
--#
-- source: t/comment_column.test:35
ALTER TABLE t1 ADD COLUMN c10 INTEGER COMMENT 'ABCDEfghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcd';
--#
-- source: t/comment_column.test:45
ALTER TABLE t1 MODIFY COLUMN c8 CHAR(10);
--#
-- source: t/comment_column.test:53
ALTER TABLE t1 CHANGE COLUMN c9 c9_1 INTEGER COMMENT '1234567890';
--#
-- source: t/comment_column.test:62
ALTER TABLE t1 DROP COLUMN c1;
--#
-- source: t/comment_column.test:73
ALTER TABLE t1 ADD COLUMN c11 INTEGER COMMENT 'ABCDEfghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdABCDEfghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdABCDEfghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcd';
--#
-- source: t/comment_column.test:83
set sql_mode='TRADITIONAL';
--#
-- source: t/comment_column.test:85
ALTER TABLE t1 ADD COLUMN c12 INTEGER COMMENT 'ABCDEfghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdABCDEfghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdABCDEfghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcd';
--#
-- source: t/comment_column.test:94
set sql_mode='';
--#
-- source: t/comment_column.test:95
ALTER TABLE t1 ADD COLUMN c12 CHAR(100) COMMENT 'ABCDefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcd';
--#
-- source: t/comment_column.test:107
create table t1 (c1 VARCHAR(10) NOT NULL COMMENT 'Abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcd', c2 INTEGER COMMENT 'aBcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdaBcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcd',c3 INTEGER COMMENT '012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789', c4 INTEGER, c5 INTEGER, c6 INTEGER, c7 INTEGER, INDEX i1 (c1) COMMENT 'i1 comment',INDEX i2(c2) 
) COMMENT='ABCDEFGHIJabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcd';
--#
-- source: t/comment_column.test:129
SET sql_mode='';
--#
-- source: t/comment_column.test:130
CREATE TABLE t1_toupg (c1 INT, c2 VARCHAR(10) COMMENT
'01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234')
COMMENT='abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcde';
--#
-- source: t/comment_column.test:134
ALTER TABLE t1_toupg COMMENT='012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012301234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234';
--#
-- source: t/comment_column.test:136
ALTER TABLE t1_toupg ADD c3 TIMESTAMP COMMENT 'abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcde';
--#
-- source: t/comment_column.test:138
ALTER TABLE t1_toupg ADD INDEX i1(c1) COMMENT '01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234';
--#
-- source: t/comment_column.test:140
CREATE INDEX i2 ON t1_toupg(c2) COMMENT '01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234';
--#
-- source: t/comment_column.test:141
drop table t1_toupg;
--#
-- source: t/comment_column2.test:58
SELECT column_comment,char_length(column_comment) FROM information_schema.columns WHERE table_name='t1';
--#
-- source: t/comment_column2.test:61
ALTER TABLE t1 ADD COLUMN c51 INTEGER COMMENT 'abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghij',ADD COLUMN c52 INTEGER COMMENT 'abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghij';
--#
-- source: t/comment_column2.test:66
ALTER TABLE t1 ADD COLUMN c53 INTEGER COMMENT 'abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghij';
--#
-- source: t/comment_column2.test:68
ALTER TABLE t1 ADD COLUMN c54 INTEGER COMMENT 'abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghij';
--#
-- source: t/comment_column2.test:70
ALTER TABLE t1 ADD COLUMN c55 INTEGER COMMENT 'abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghij';
--#
-- source: t/comment_column2.test:72
ALTER TABLE t1 ADD COLUMN c56 INTEGER COMMENT 'abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghij';
--#
-- source: t/comment_column2.test:74
ALTER TABLE t1 ADD COLUMN c57 INTEGER COMMENT 'abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghij';
--#
-- source: t/comment_column2.test:76
ALTER TABLE t1 ADD COLUMN c58 INTEGER COMMENT 'abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghij';
--#
-- source: t/comment_column2.test:78
ALTER TABLE t1 ADD COLUMN c59 INTEGER COMMENT 'abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghij';
--#
-- source: t/comment_column2.test:80
ALTER TABLE t1 ADD COLUMN c60 INTEGER COMMENT 'abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghij';
--#
-- source: t/comment_column2.test:82
ALTER TABLE t1 ADD COLUMN c61 INTEGER COMMENT 'abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghij';
--#
-- source: t/comment_column2.test:84
ALTER TABLE t1 ADD COLUMN c62 INTEGER COMMENT 'abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghij';
--#
-- source: t/comment_column2.test:86
ALTER TABLE t1 ADD COLUMN c63 INTEGER COMMENT 'abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghij';
--#
-- source: t/comment_column2.test:92
ALTER TABLE t1 ADD COLUMN c64 INTEGER COMMENT 'abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghij';
--#
-- source: t/comment_index.test:5
create table t1 (c1 VARCHAR(10) NOT NULL COMMENT 'Abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcd', c2 INTEGER COMMENT 'aBcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcd',c3 INTEGER COMMENT '012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789', c4 INTEGER, c5 INTEGER, c6 INTEGER, c7 INTEGER, c8 VARCHAR(100), c9 CHAR(50), c10 DATETIME, c11 DATETIME, c12 DATETIME,c13 DATETIME, INDEX i1 (c1) COMMENT 'i1 comment',INDEX i2(c2) 
) COMMENT='ABCDEFGHIJabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcd';
--#
-- source: t/comment_index.test:9
SELECT comment,index_comment,char_length(index_comment) FROM information_schema.statistics WHERE table_name='t1' ORDER BY index_comment;
--#
-- source: t/comment_index.test:15
CREATE INDEX i4 ON t1(c4) COMMENT 'abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcd';
--#
-- source: t/comment_index.test:24
ALTER TABLE t1 ADD INDEX (c6) COMMENT 'abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcd';
--#
-- source: t/comment_index.test:33
ALTER TABLE t1 DROP INDEX i2, DROP INDEX i4;
--#
-- source: t/comment_index.test:41
ALTER TABLE t1 ADD INDEX i8(c8) COMMENT 'abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcd', ADD INDEX i10(c10) COMMENT 'abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcd';
--#
-- source: t/comment_index.test:51
CREATE INDEX i1_3 ON t1(c1,c2,c3) COMMENT 'abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcd';
--#
-- source: t/comment_index.test:61
CREATE INDEX i11 ON t1(c11) COMMENT 'abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcd';
--#
-- source: t/comment_index.test:69
ALTER TABLE t1 ADD INDEX (c13) COMMENT 'abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcd';
--#
-- source: t/comment_index.test:82
ALTER TABLE t1 ADD INDEX i12 (c12) COMMENT 'abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcd';
--#
-- source: t/comment_index.test:93
CREATE INDEX i12 ON t1(c12) COMMENT 'abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcd';
--#
-- source: t/comment_table.test:5
create table t1 (c1 VARCHAR(10) NOT NULL COMMENT 'c1 comment', c2 INTEGER,c3 INTEGER COMMENT '012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789', c4 INTEGER, c5 INTEGER, c6 INTEGER, c7 INTEGER, INDEX i1 (c1) COMMENT 'i1 comment',INDEX i2(c2) 
) COMMENT='abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcd';
--#
-- source: t/comment_table.test:17
create table t1 (c1 VARCHAR(10) NOT NULL COMMENT 'c1 comment', c2 INTEGER,c3 INTEGER COMMENT '012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789', c4 INTEGER, c5 INTEGER, c6 INTEGER, c7 INTEGER, INDEX i1 (c1) COMMENT 'i1 comment',INDEX i2(c2) 
) COMMENT='abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcde';
--#
-- source: t/comment_table.test:38
create table t1 (c1 VARCHAR(10) NOT NULL COMMENT 'c1 comment', c2 INTEGER,c3 INTEGER COMMENT '012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789', c4 INTEGER, c5 INTEGER, c6 INTEGER, c7 INTEGER, INDEX i1 (c1) COMMENT 'i1 comment',INDEX i2(c2) 
) COMMENT='abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcd';
--#
-- source: t/comment_table.test:52
create table t1 (c1 VARCHAR(10) NOT NULL COMMENT 'c1 comment', c2 INTEGER,c3 INTEGER COMMENT '012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789', c4 INTEGER, c5 INTEGER, c6 INTEGER, c7 INTEGER, INDEX i1 (c1) COMMENT 'i1 comment',INDEX i2(c2) 
) COMMENT='abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcde';
--#
-- source: t/comment_table.test:59
SET SQL_MODE='TRADITIONAL';
--#
-- source: t/comments.test:6
select 1+2 +3;
--#
-- source: t/comments.test:7
select 1  ;
--#
-- source: t/comments.test:11
select 1 /*!32301 +1 */;
--#
-- source: t/comments.test:12
select 1 /*!999999 +1 */;
--#
-- source: t/comments.test:13
select 1--1;
--#
-- source: t/comments.test:16
select 1 --2
+1;
--#
-- source: t/comments.test:34
select 1/*!999992*/;
--#
-- source: t/comments.test:44
drop table if exists table_28779;
--#
-- source: t/comments.test:47
create table table_28779 (a int);
--#
-- source: t/comments.test:67
drop table table_28779;
--#
-- source: t/comments.test:73
SELECT 1 /*!99999 /* */ */;
--#
-- source: t/comments.test:74
SELECT 2 /*!12345 /* */ */;
--#
-- source: t/comments.test:75
SELECT 3 /*! /* */ */;
--#
-- source: t/comments.test:84
DO 1 /*!80034+1*/;
--#
-- source: t/comments.test:87
DO 1 /*!80034	+1*/;
--#
-- source: t/comments.test:111
SELECT 1 + /*!800001+0 */ + 0 AS should_return_2;
--#
-- source: t/comments.test:114
SELECT 1 /*!080100	+1*/ AS should_return_2;
--#
-- source: t/commit.test:20
SET SESSION TRANSACTION ISOLATION LEVEL REPEATABLE READ;
--#
-- source: t/commit.test:21
CREATE TABLE t1 (s1 INT) ENGINE=InnoDB;
--#
-- source: t/commit.test:22
INSERT INTO t1 VALUES (1),(2);
--#
-- source: t/commit.test:31
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;
--#
-- source: t/commit.test:42
SET @@autocommit=0;
--#
-- source: t/commit.test:44
SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
--#
-- source: t/commit.test:46
SELECT @@transaction_isolation;
--#
-- source: t/commit.test:51
INSERT INTO t1 VALUES (-1);
--#
-- source: t/commit.test:63
SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;
--#
-- source: t/commit.test:68
INSERT INTO t1 VALUES (1000);
--#
-- source: t/commit.test:103
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
--#
-- source: t/commit.test:109
INSERT INTO t1 VALUES (1001);
--#
-- source: t/commit.test:114
SELECT COUNT(*) FROM t1 WHERE s1 = 1001;
--#
-- source: t/commit.test:116
COMMIT AND CHAIN;
--#
-- source: t/commit.test:120
INSERT INTO t1 VALUES (1002);
--#
-- source: t/commit.test:125
SELECT COUNT(*) FROM t1 WHERE s1 = 1002;
--#
-- source: t/commit.test:129
DELETE FROM t1 WHERE s1 >= 1000;
--#
-- source: t/commit.test:150
ROLLBACK AND CHAIN;
--#
-- source: t/commit.test:176
SET @@completion_type=1;
--#
-- source: t/commit.test:191
SELECT * FROM t1 WHERE s1 >= 1000;
--#
-- source: t/commit.test:193
COMMIT AND NO CHAIN;
--#
-- source: t/commit.test:208
INSERT INTO t1 VALUES (1003);
--#
-- source: t/commit.test:220
SET @@completion_type=0;
--#
-- source: t/commit.test:244
ROLLBACK AND NO CHAIN;
--#
-- source: t/commit.test:340
SET @@autocommit=1;
--#
-- source: t/commit.test:362
START TRANSACTION READ ONLY;
--#
-- source: t/commit.test:365
START TRANSACTION READ WRITE;
--#
-- source: t/commit.test:371
START TRANSACTION READ ONLY, WITH CONSISTENT SNAPSHOT;
--#
-- source: t/commit.test:374
START TRANSACTION READ WRITE, WITH CONSISTENT SNAPSHOT;
--#
-- source: t/commit.test:377
START TRANSACTION WITH CONSISTENT SNAPSHOT, READ ONLY;
--#
-- source: t/commit.test:380
START TRANSACTION WITH CONSISTENT SNAPSHOT, READ WRITE;
--#
-- source: t/commit.test:386
SET TRANSACTION READ ONLY;
--#
-- source: t/commit.test:387
SET TRANSACTION READ WRITE;
--#
-- source: t/commit.test:388
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE, READ ONLY;
--#
-- source: t/commit.test:389
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE, READ WRITE;
--#
-- source: t/commit.test:390
SET TRANSACTION READ ONLY, ISOLATION LEVEL READ COMMITTED;
--#
-- source: t/commit.test:391
SET TRANSACTION READ WRITE, ISOLATION LEVEL READ COMMITTED;
--#
-- source: t/commit.test:399
SET SESSION TRANSACTION READ WRITE;
--#
-- source: t/commit.test:400
SELECT @@transaction_read_only;
--#
-- source: t/commit.test:402
SET SESSION TRANSACTION READ ONLY;
--#
-- source: t/commit.test:405
SET SESSION TRANSACTION ISOLATION LEVEL REPEATABLE READ, READ WRITE;
--#
-- source: t/commit.test:408
SET SESSION TRANSACTION READ ONLY, ISOLATION LEVEL REPEATABLE READ;
--#
-- source: t/commit.test:428
CREATE TEMPORARY TABLE temp_t2(a INT);
--#
-- source: t/commit.test:436
ALTER TABLE t1 COMMENT "Test";
--#
-- source: t/commit.test:440
CREATE TEMPORARY TABLE temp_t3(a INT);
--#
-- source: t/commit.test:442
ALTER TABLE temp_t2 COMMENT "Test";
--#
-- source: t/commit.test:447
CREATE FUNCTION f1() RETURNS INT RETURN 1;
--#
-- source: t/commit.test:451
CREATE PROCEDURE p1() BEGIN END;
--#
-- source: t/commit.test:453
DROP PROCEDURE p1;
--#
-- source: t/commit.test:456
CREATE VIEW v1 AS SELECT 1;
--#
-- source: t/commit.test:469
RENAME TABLE temp_t2 TO temp_t3;
--#
-- source: t/commit.test:484
UPDATE t1 SET a= 3;
--#
-- source: t/commit.test:489
INSERT INTO temp_t2 VALUES (1), (2);
--#
-- source: t/commit.test:490
UPDATE temp_t2 SET a= 3;
--#
-- source: t/commit.test:491
DELETE FROM temp_t2;
--#
-- source: t/commit.test:495
SELECT * FROM temp_t2;
--#
-- source: t/commit.test:498
HANDLER t1 READ FIRST;
--#
-- source: t/commit.test:501
HANDLER temp_t2 OPEN;
--#
-- source: t/commit.test:502
HANDLER temp_t2 READ FIRST;
--#
-- source: t/commit.test:503
HANDLER temp_t2 CLOSE;
--#
-- source: t/commit.test:507
PREPARE stmt FROM "DELETE FROM t1";
--#
-- source: t/commit.test:509
PREPARE stmt FROM "DELETE FROM temp_t2";
--#
-- source: t/commit.test:511
DEALLOCATE PREPARE stmt;
--#
-- source: t/commit.test:517
CREATE FUNCTION f1() RETURNS INT
BEGIN
  DELETE FROM t1;
  RETURN 1;
END|

CREATE FUNCTION f2() RETURNS INT
BEGIN
  DELETE FROM temp_t2;
  RETURN 1;
END|
delimiter ;|

CREATE PROCEDURE p1() DELETE FROM t1;
CREATE PROCEDURE p2() DELETE FROM temp_t2;

START TRANSACTION READ ONLY;
--error ER_CANT_EXECUTE_IN_READ_ONLY_TRANSACTION
SELECT f1();
SELECT f2();
--error ER_CANT_EXECUTE_IN_READ_ONLY_TRANSACTION
CALL p1();
CALL p2();
COMMIT;

DROP FUNCTION f1;
DROP FUNCTION f2;
DROP PROCEDURE p1;
DROP PROCEDURE p2;

--echo 
CREATE VIEW v1 AS SELECT a FROM t1;


START TRANSACTION READ ONLY;
--error ER_CANT_EXECUTE_IN_READ_ONLY_TRANSACTION
INSERT INTO v1 VALUES (1), (2);
SELECT * FROM v1;
COMMIT;

DROP VIEW v1;

--echo 
SET SESSION TRANSACTION READ ONLY;
--error ER_CANT_EXECUTE_IN_READ_ONLY_TRANSACTION
LOCK TABLE t1 WRITE;

LOCK TABLE t1 READ;
UNLOCK TABLES;



SET SESSION TRANSACTION READ WRITE;
DROP TABLE temp_t2, t1;

--echo 
--echo 

CREATE TABLE t1(a INT);

SET SESSION TRANSACTION READ ONLY;
START TRANSACTION;
--error ER_CANT_EXECUTE_IN_READ_ONLY_TRANSACTION
DELETE FROM t1;
COMMIT;
START TRANSACTION READ WRITE;
DELETE FROM t1;
COMMIT;

SET SESSION TRANSACTION READ WRITE;
SET TRANSACTION READ ONLY;
START TRANSACTION;
--error ER_CANT_EXECUTE_IN_READ_ONLY_TRANSACTION
DELETE FROM t1;
COMMIT;
START TRANSACTION READ WRITE;
DELETE FROM t1;
COMMIT;

START TRANSACTION READ ONLY;
SELECT * FROM t1;
COMMIT AND CHAIN;
--error ER_CANT_EXECUTE_IN_READ_ONLY_TRANSACTION
DELETE FROM t1;
COMMIT;

START TRANSACTION READ ONLY;
SELECT * FROM t1;
ROLLBACK AND CHAIN;
--error ER_CANT_EXECUTE_IN_READ_ONLY_TRANSACTION
DELETE FROM t1;
COMMIT;

DROP TABLE t1;

--echo 
--echo 
--echo 

SET @only= 1;

CREATE TABLE t1 (only INT);
INSERT INTO t1 (only) values (1);
SELECT only FROM t1 WHERE only = 1;
DROP TABLE t1;

DELIMITER;
--#
-- source: t/commit.test:624
CREATE PROCEDURE p1()
BEGIN
  DECLARE only INT DEFAULT 1;
END|
DELIMITER ;|

CALL p1();

DROP PROCEDURE p1;

--echo 
--echo 

CREATE TABLE t1(a INT);

SET TRANSACTION READ ONLY;
XA START 'test1';
--error ER_CANT_EXECUTE_IN_READ_ONLY_TRANSACTION
INSERT INTO t1 VALUES (1);
--error ER_CANT_EXECUTE_IN_READ_ONLY_TRANSACTION
UPDATE t1 SET a=2;
--error ER_CANT_EXECUTE_IN_READ_ONLY_TRANSACTION
DELETE FROM t1;
XA END 'test1';
XA PREPARE 'test1';
XA COMMIT 'test1';

DROP TABLE t1;

--echo 
--echo 

CREATE PROCEDURE p1() SET SESSION TRANSACTION READ ONLY;
CALL p1();
SELECT @@transaction_read_only;
SET SESSION TRANSACTION READ WRITE;
DROP PROCEDURE p1;

CREATE PROCEDURE p1() SET SESSION TRANSACTION READ ONLY,
                                              ISOLATION LEVEL SERIALIZABLE;
CALL p1();
SELECT @@transaction_read_only;
SET SESSION TRANSACTION READ WRITE, ISOLATION LEVEL REPEATABLE READ;
DROP PROCEDURE p1;

delimiter;
--#
-- source: t/commit.test:670
CREATE FUNCTION f1() RETURNS INT
BEGIN
  SET SESSION TRANSACTION READ ONLY;
  RETURN 1;
END|
delimiter ;|

SELECT f1();
SELECT @@transaction_read_only;
SET SESSION TRANSACTION READ WRITE;
DROP FUNCTION f1;

delimiter;
--#
-- source: t/commit.test:683
CREATE FUNCTION f1() RETURNS INT
BEGIN
  SET SESSION TRANSACTION ISOLATION LEVEL SERIALIZABLE, READ ONLY;
  RETURN 1;
END|
delimiter ;|

SELECT f1();
SELECT @@transaction_read_only;
SET SESSION TRANSACTION ISOLATION LEVEL REPEATABLE READ, READ WRITE;
DROP FUNCTION f1;

--echo 
--echo 

SELECT @@autocommit;
CREATE TABLE t1(a INT) engine=InnoDB;

SET TRANSACTION READ ONLY;
SELECT * FROM t1;
--echo 
INSERT INTO t1 VALUES (1);

DROP TABLE t1;
--#
-- source: t/commit_1innodb.test:6
call mtr.add_suppression("Unsafe statement written to the binary log using statement format since BINLOG_FORMAT = STATEMENT");
--#
-- source: t/compare.test:9
CREATE TABLE t1 (id CHAR(12) not null, PRIMARY KEY (id));
--#
-- source: t/compare.test:10
insert into t1 values ('000000000001'),('000000000002');
--#
-- source: t/compare.test:12
explain select * from t1 where id=000000000001;
--#
-- source: t/compare.test:13
select * from t1 where id=000000000001;
--#
-- source: t/compare.test:14
delete from t1 where id=000000000002;
--#
-- source: t/compare.test:25
SELECT 'a' = 'a ';
--#
-- source: t/compare.test:26
SELECT 'a\0' < 'a';
--#
-- source: t/compare.test:27
SELECT 'a\0' < 'a ';
--#
-- source: t/compare.test:28
SELECT 'a\t' < 'a';
--#
-- source: t/compare.test:29
SELECT 'a\t' < 'a ';
--#
-- source: t/compare.test:31
CREATE TABLE t1 (a char(10) not null) charset latin1;
--#
-- source: t/compare.test:32
INSERT INTO t1 VALUES ('a'),('a\0'),('a\t'),('a ');
--#
-- source: t/compare.test:33
SELECT hex(a),STRCMP(a,'a'), STRCMP(a,'a ') FROM t1;
--#
-- source: t/compare.test:38
SELECT CHAR(31) = '', '' = CHAR(31);
--#
-- source: t/compare.test:40
SELECT CHAR(30) = '', '' = CHAR(30);
--#
-- source: t/compare.test:47
create table t1 (a tinyint(1),b binary(1));
--#
-- source: t/compare.test:48
insert into t1 values (0x01,0x01);
--#
-- source: t/compare.test:49
select * from t1 where a=b;
--#
-- source: t/compare.test:50
select * from t1 where a=b and b=0x01;
--#
-- source: t/compare.test:58
CREATE TABLE  t1 (b int(2) zerofill, c int(2) zerofill);
--#
-- source: t/compare.test:59
INSERT INTO t1 (b,c) VALUES (1,2), (1,1), (2,2);
--#
-- source: t/compare.test:61
SELECT CONCAT(b,c), CONCAT(b,c) = '0101' FROM t1;
--#
-- source: t/compare.test:65
EXPLAIN SELECT b,c FROM t1 WHERE b = 1 AND CONCAT(b,c) = '0101';
--#
-- source: t/compare.test:66
SELECT b,c FROM t1 WHERE b = 1 AND CONCAT(b,c) = '0101';
--#
-- source: t/compare.test:68
CREATE TABLE t2 (a int);
--#
-- source: t/compare.test:69
INSERT INTO t2 VALUES (1),(2);
--#
-- source: t/compare.test:71
SELECT a, 
  (SELECT COUNT(*) FROM t1 
   WHERE b = t2.a AND CONCAT(b,c) = CONCAT('0',t2.a,'01')) x 
FROM t2 ORDER BY a;
--#
-- source: t/compare.test:77
analyze table t2;
--#
-- source: t/compare.test:79
EXPLAIN 
SELECT a, 
  (SELECT COUNT(*) FROM t1 
   WHERE b = t2.a AND CONCAT(b,c) = CONCAT('0',t2.a,'01')) x 
FROM t2 ORDER BY a;
--#
-- source: t/compare.test:91
CREATE TABLE t1 (a TIMESTAMP);
--#
-- source: t/compare.test:92
INSERT INTO t1 VALUES (NOW()),(NOW()),(NOW());
--#
-- source: t/compare.test:93
SELECT * FROM t1 WHERE a > '2008-01-01' AND a = '0000-00-00';
--#
-- source: t/compare.test:102
CREATE TABLE t1(a INT ZEROFILL);
--#
-- source: t/compare.test:103
SELECT 1 FROM t1 WHERE t1.a IN (1, t1.a) AND t1.a=2;
--#
-- source: t/compare.test:111
CREATE TABLE t1(a CHAR(10) CHARACTER SET utf32 COLLATE utf32_bin);
--#
-- source: t/compare.test:112
INSERT INTO t1 VALUES('a'),('b'),('c');
--#
-- source: t/compare.test:113
SELECT ROW('1', '1') > ROW(a, '1') FROM t1;
--#
-- source: t/compare.test:114
SELECT ROW(a, '1') > ROW('1', '1') FROM t1;
--#
-- source: t/compare.test:122
CREATE TABLE t1(
  firstname CHAR(20),
  lastname CHAR(20)
) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
--#
-- source: t/compare.test:127
INSERT INTO t1 VALUES("john","doe"), ("John","Doe");
--#
-- source: t/compare.test:130
SELECT * FROM t1 WHERE firstname = 'john';
--#
-- source: t/compare.test:131
SELECT * FROM t1 WHERE firstname = 'john' COLLATE utf8mb4_0900_ai_ci;
--#
-- source: t/compare.test:133
SELECT * FROM t1 WHERE firstname = 'john' COLLATE utf8mb4_0900_as_cs;
--#
-- source: t/compare.test:134
SELECT * FROM t1
WHERE firstname = 'john' COLLATE utf8mb4_0900_ai_ci AND
      firstname = 'john' COLLATE utf8mb4_0900_as_cs;
--#
-- source: t/compare.test:137
SELECT * FROM t1
WHERE firstname = 'john' COLLATE utf8mb4_0900_as_cs AND
      firstname = 'john' COLLATE utf8mb4_0900_ai_ci;
--#
-- source: t/compare.test:144
CREATE TABLE t(a DECIMAL(30,0));
--#
-- source: t/compare.test:145
INSERT INTO t VALUES(0);
--#
-- source: t/compare.test:147
set @maxint=18446744073709551615;
--#
-- source: t/compare.test:148
SELECT @maxint;
--#
-- source: t/compare.test:151
SELECT * FROM t WHERE a < @maxint;
--#
-- source: t/compare.test:152
SELECT * FROM t WHERE a < 18446744073709551615;
--#
-- source: t/compare.test:153
SELECT * FROM t WHERE 0 < 18446744073709551615;
--#
-- source: t/compare.test:154
SELECT * FROM t WHERE 0 < @maxint;
--#
-- source: t/compare.test:162
CREATE TABLE t(i INT, x VARCHAR(1));
--#
-- source: t/compare.test:166
SELECT t1.i, HEX(t1.x), t2.i, HEX(t2.x) FROM t AS t1, t AS t2
WHERE t1.x = t2.x and t1.i < t2.x;
--#
-- source: t/component-upgrade.test:17
CALL mtr.add_suppression("Table 'mysql.component' doesn't exis");
--#
-- source: t/component-upgrade.test:18
CALL mtr.add_suppression("The mysql.component table is missing or has an incorrect definition.");
--#
-- source: t/component-upgrade.test:21
DROP TABLE mysql.component;
--#
-- source: t/component-upgrade.test:40
SELECT COUNT(*) FROM mysql.component;
--#
-- source: t/component.test:204
CREATE USER mysqltest_u1@localhost;
--#
-- source: t/component.test:214
DROP USER mysqltest_u1@localhost;
--#
-- source: t/component.test:221
SET @@session.insert_id=42949672950;
--#
-- source: t/component.test:229
SET @@session.insert_id=0;
--#
-- source: t/component.test:230
ALTER TABLE mysql.component AUTO_INCREMENT=1;
--#
-- source: t/component_backup_lock_service.test:10
SELECT object_type, object_schema, object_name, lock_type, lock_duration, lock_status
FROM performance_schema.metadata_locks WHERE object_type = 'BACKUP LOCK';
--#
-- source: t/component_backup_lock_service.test:15
SET SESSION lock_wait_timeout=1;
--#
-- source: t/component_backup_lock_service.test:21
SELECT object_schema, object_name, lock_type, lock_duration, lock_status
FROM performance_schema.metadata_locks WHERE object_type = 'BACKUP LOCK';
--#
-- source: t/component_backup_lock_service.test:28
LOCK INSTANCE FOR BACKUP;
--#
-- source: t/component_backup_lock_service.test:30
SELECT lock_type, lock_duration, lock_status
FROM performance_schema.metadata_locks
WHERE object_type = 'BACKUP LOCK' AND lock_type = 'SHARED';
--#
-- source: t/component_backup_lock_service.test:33
UNLOCK INSTANCE;
--#
-- source: t/component_debug.test:10
SET DEBUG_SYNC='before_ha_index_read_idx_map SIGNAL kill_query WAIT_FOR nothing TIMEOUT 10';
--#
-- source: t/component_debug.test:14
SET DEBUG_SYNC='now WAIT_FOR kill_query';
--#
-- source: t/component_file_service.test:5
SELECT test_mysql_file_run_test();
--#
-- source: t/component_init_then_register.test:12
SELECT COUNT(component_urn) FROM mysql.component WHERE component_urn = 'file://component_test_component_init_then_register';
--#
-- source: t/component_init_then_register.test:20
SELECT * from mysql.component;
--#
-- source: t/component_set.test:9
call mtr.add_suppression("Effective value of validate_password_length is changed. New value is");
--#
-- source: t/component_set.test:10
call mtr.add_suppression("option '[^']*': signed value [^ ]* adjusted");
--#
-- source: t/component_set.test:11
call mtr.add_suppression("Unknown suffix '[^']' used for variable '[^']*'");
--#
-- source: t/component_set.test:12
call mtr.add_suppression("Parsing options for variable '[^;]*' failed");
--#
-- source: t/component_set.test:13
call mtr.add_suppression("Error while setting value '[^']*' to '[^']*'");
--#
-- source: t/component_set.test:14
call mtr.add_suppression("variable registration failed");
--#
-- source: t/component_set.test:15
call mtr.add_suppression("boolean value '[^']*' was not recognized. Set to OFF");
--#
-- source: t/component_set.test:42
SELECT @@global.validate_password.length;
--#
-- source: t/component_set.test:51
SET @gizmo = 32;
--#
-- source: t/component_set.test:59
SELECT @@global.validate_password.length = @@global.max_connections;
--#
-- source: t/component_set.test:101
CREATE FUNCTION test_func () RETURNS INT DETERMINISTIC
  RETURN 12 + 3;
--#
-- source: t/component_set.test:105
DROP FUNCTION test_func;
--#
-- source: t/component_set.test:113
SELECT @@global.validate_password.check_user_name;
--#
-- source: t/component_set.test:159
SELECT VARIABLE_VALUE FROM performance_schema.persisted_variables
  WHERE VARIABLE_NAME='validate_password.length';
--#
-- source: t/component_set.test:167
SELECT VARIABLE_VALUE FROM performance_schema.persisted_variables
  WHERE VARIABLE_NAME LIKE 'validate_password.%' ORDER BY 1;
--#
-- source: t/component_set.test:178
SELECT @@global.validate_password.number_count;
--#
-- source: t/component_set.test:194
CREATE USER wl10916@localhost;
--#
-- source: t/component_set.test:195
GRANT INSERT,DELETE,UPDATE ON mysql.component TO wl10916@localhost;
--#
-- source: t/component_set.test:202
DROP USER wl10916@localhost;
--#
-- source: t/component_string_service_charset.test:1
SET character_set_client= 'utf8mb3';
--#
-- source: t/component_string_service_charset.test:2
SET character_set_connection= 'utf8mb3';
--#
-- source: t/component_string_service_charset.test:3
SET character_set_results= 'utf8mb3';
--#
-- source: t/component_string_service_charset.test:5
SET character_set_client= 'latin1';
--#
-- source: t/component_string_service_charset.test:6
SET character_set_connection= 'latin1';
--#
-- source: t/component_string_service_charset.test:7
SET character_set_results= 'latin1';
--#
-- source: t/compress.test:11
SHOW STATUS LIKE 'Compression%';
--#
-- source: t/compression.test:9
CREATE USER wl12475@localhost;
--#
-- source: t/compression.test:11
SELECT @@global.protocol_compression_algorithms;
--#
-- source: t/compression.test:77
select * from performance_schema.session_status where variable_name like 'COMPRESSION%' order by 1;
--#
-- source: t/compression.test:310
CREATE DATABASE wl12475;
--#
-- source: t/compression.test:311
USE wl12475;
--#
-- source: t/compression.test:312
CREATE TABLE t1(a LONGTEXT);
--#
-- source: t/compression.test:313
INSERT INTO t1 VALUES (REPEAT('1',200));
--#
-- source: t/compression.test:314
INSERT INTO t1 VALUES (REPEAT('2', 1800));
--#
-- source: t/compression.test:320
SELECT COUNT(*) FROM wl12475.t1;
--#
-- source: t/compression.test:343
CALL mtr.add_suppression("Option --protocol-compression-algorithms is reset to default value.");
--#
-- source: t/compression.test:356
DROP USER wl12475@localhost;
--#
-- source: t/compression.test:357
DROP DATABASE wl12475;
--#
-- source: t/compression.test:364
CREATE DATABASE wl13292;
--#
-- source: t/compression.test:365
CREATE TABLE wl13292.t1(a INT);
--#
-- source: t/compression.test:366
INSERT INTO wl13292.t1 VALUES (1);
--#
-- source: t/compression.test:377
DROP DATABASE wl13292;
--#
-- source: t/concurrent_innodb_unsafelog.test:19
SET @old_lock_wait_timeout= @@global.innodb_lock_wait_timeout;
--#
-- source: t/condition_filter.test:8
CREATE TABLE t0 (
  i0 INTEGER NOT NULL
);
--#
-- source: t/condition_filter.test:12
INSERT INTO t0 VALUES (0),(1),(2),(3),(4),(5),(6),(7),(8),(9);
--#
-- source: t/condition_filter.test:14
CREATE TABLE t1 (
  pk INTEGER PRIMARY KEY,
  i1 INTEGER NOT NULL,
  i2 INTEGER NOT NULL,
  INDEX k1 (i1)
) ENGINE=InnoDB;
--#
-- source: t/condition_filter.test:21
INSERT INTO t1
SELECT a0.i0 + 10*a1.i0 + 100*a2.i0,
       (a0.i0 + 10*a1.i0 + 100*a2.i0) % 50,
       a0.i0 + 10*a1.i0 + 100*a2.i0
FROM t0 AS a0, t0 AS a1, t0 AS a2;
--#
-- source: t/condition_filter.test:27
CREATE TABLE t2 (
  pk INTEGER PRIMARY KEY,
  i1 INTEGER NOT NULL,
  i2 INTEGER NOT NULL,
  INDEX k1 (i1)
) ENGINE=InnoDB;
--#
-- source: t/condition_filter.test:34
INSERT INTO t2
SELECT a0.i0 + 10*a1.i0 + 100*a2.i0,
       (a0.i0 + 10*a1.i0 + 100*a2.i0) % 500,
       a0.i0 + 10*a1.i0 + 100*a2.i0
FROM t0 AS a0, t0 AS a1, t0 AS a2;
--#
-- source: t/condition_filter.test:40
ANALYZE TABLE t1,t2;
--#
-- source: t/condition_filter.test:43
SELECT *
FROM t1 JOIN t2 ON t1.i1=t2.i1
WHERE t2.i2 > 3
ORDER BY t1.i1 LIMIT 20;
--#
-- source: t/condition_filter.test:57
SHOW STATUS LIKE 'Sort%';
--#
-- source: t/condition_filter.test:59
DROP TABLE t0, t1, t2;
--#
-- source: t/condition_filter.test:67
CREATE TABLE t2(a INT);
--#
-- source: t/condition_filter.test:68
INSERT INTO t1 VALUES (1),(2),(3),(4);
--#
-- source: t/condition_filter.test:70
ANALYZE TABLE t1, t2;
--#
-- source: t/condition_filter.test:75
SELECT t1.a, t2.a FROM t1 JOIN t2
  ON t1.a+t2.a = (SELECT COUNT(*) FROM t1);
--#
-- source: t/condition_filter.test:78
SET optimizer_trace="enabled=on";
--#
-- source: t/condition_filter.test:79
SELECT a + (SELECT SUM(a) + (SELECT COUNT(a) FROM t1) FROM t1) AS cnt
  FROM t2;
--#
-- source: t/condition_filter.test:81
SELECT TRACE NOT RLIKE '"final_filtering_effect": 1' AS OK
  FROM INFORMATION_SCHEMA.OPTIMIZER_TRACE;
--#
-- source: t/condition_filter.test:83
SET optimizer_trace="enabled=off";
--#
-- source: t/condition_filter.test:91
SET @save_optimizer_switch= @@optimizer_switch;
--#
-- source: t/condition_filter.test:92
SET @@optimizer_switch= 'semijoin=off';
--#
-- source: t/condition_filter.test:93
CREATE TABLE t1 (a INT);
--#
-- source: t/condition_filter.test:95
CREATE TABLE t2 (b INT);
--#
-- source: t/condition_filter.test:96
INSERT INTO t2 VALUES (1), (2), (3);
--#
-- source: t/condition_filter.test:98
SELECT * FROM t1 WHERE a IN (SELECT * FROM (
    SELECT b FROM t2 ORDER BY b LIMIT 2) x where b > 1);
--#
-- source: t/condition_filter.test:102
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE a IN (SELECT * FROM (
                  SELECT b FROM t2 ORDER BY b LIMIT 2) x where b > 1);
--#
-- source: t/condition_filter.test:105
SET @@optimizer_switch= @save_optimizer_switch;
--#
-- source: t/conflicting_variables_plugin.test:3
CALL mtr.add_suppression('\\[ERROR] \\[MY-\\d+] \\[Server] Duplicate variable name ''sql_mode''\.');
--#
-- source: t/conflicting_variables_plugin.test:4
CALL mtr.add_suppression('\\[ERROR] \\[MY-\\d+] \\[Server] Plugin ''sql'' has conflicting system variables');
--#
-- source: t/conflicting_variables_plugin.test:9
SHOW VARIABLES LIKE 'sql_mode%';
--#
-- source: t/conflicting_variables_plugin.test:14
SELECT @@sql_mode2;
--#
-- source: t/connect.test:21
show tables where Tables_in_mysql != 'ndb_binlog_index';
--#
-- source: t/connect.test:23
show tables;
--#
-- source: t/connect.test:37
create user test@localhost identified by "gambling";
--#
-- source: t/connect.test:38
grant ALL on *.* to test@localhost;
--#
-- source: t/connect.test:81
drop user test@localhost;
--#
-- source: t/connect.test:90
create table t1 (id integer not null auto_increment primary key);
--#
-- source: t/connect.test:91
create temporary table t2(id integer not null auto_increment primary key);
--#
-- source: t/connect.test:92
set @id := 1;
--#
-- source: t/connect.test:93
delete from t1 where id like @id;
--#
-- source: t/connect.test:101
SELECT COUNT(*) = 0
  FROM information_schema.processlist
  WHERE  id = '$connection_id';
--#
-- source: t/connect.test:128
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE user = 'event_scheduler' AND command = 'Daemon';
--#
-- source: t/connect.test:184
SELECT user FROM information_schema.processlist ORDER BY id;
--#
-- source: t/connect.test:204
SELECT COUNT(*) = 1
  FROM information_schema.processlist
  WHERE db = 'test';
--#
-- source: t/connect.test:224
SHOW STATUS LIKE 'max_used_connections';
--#
-- source: t/connect.test:264
CREATE USER must_change@localhost IDENTIFIED BY 'aha';
--#
-- source: t/connect.test:265
SELECT password_expired FROM mysql.user 
  WHERE user='must_change' and host = 'localhost';
--#
-- source: t/connect.test:269
CREATE TABLE t1 (A INT);
--#
-- source: t/connect.test:270
CREATE PROCEDURE TEST_t1(new_a INT) INSERT INTO t1 VALUES (new_a);
--#
-- source: t/connect.test:271
CREATE FUNCTION last_t1() RETURNS INT RETURN (SELECT MAX(A) FROM t1);
--#
-- source: t/connect.test:273
CALL test_t1(1);
--#
-- source: t/connect.test:275
UPDATE mysql.user SET password_expired='Y'
  WHERE user='must_change' and host = 'localhost';
--#
-- source: t/connect.test:284
SELECT last_t1();
--#
-- source: t/connect.test:286
CALL test_t1(last_t1() + 1);
--#
-- source: t/connect.test:313
ALTER USER must_change@localhost IDENTIFIED BY 'aha2';
--#
-- source: t/connect.test:343
ALTER USER must_change@localhost IDENTIFIED BY 'aha3';
--#
-- source: t/connect.test:360
ALTER USER must_change@localhost PASSWORD EXPIRE;
--#
-- source: t/connect.test:369
ALTER USER must_change@localhost IDENTIFIED BY 'aha4';
--#
-- source: t/connect.test:377
ALTER USER
  invalid_user@localhost,
  must_change@localhost PASSWORD EXPIRE;
--#
-- source: t/connect.test:400
ALTER USER must_change@localhost IDENTIFIED BY 'aha5';
--#
-- source: t/connect.test:414
DROP PROCEDURE test_t1;
--#
-- source: t/connect.test:415
DROP FUNCTION last_t1;
--#
-- source: t/connect.test:417
DROP USER must_change@localhost;
--#
-- source: t/connect.test:424
CREATE USER wl6587@localhost IDENTIFIED BY 'wl6587';
--#
-- source: t/connect.test:425
ALTER USER wl6587@localhost PASSWORD EXPIRE;
--#
-- source: t/connect.test:439
DROP USER wl6587@localhost;
--#
-- source: t/connect.test:458
SHOW STATUS LIKE 'Aborted_connects';
--#
-- source: t/connect.test:481
CREATE USER 'new1'@'localhost';
--#
-- source: t/connect.test:503
DROP USER 'new1'@'localhost';
--#
-- source: t/connection_compression_zstd.test:19
CREATE TABLE t1 (
 id int,
 c2 int,
 c3 varchar(20),
 c4 varchar(20),
 c5 int,
 c6 int,
 c7 varchar(20),
 c8 varchar(20),
 c9 varchar(20),
 c10 int,
 c11 double,
 c12 varchar(20),
 c13 varchar(20),
 c14 double,
 c15 varchar(20),
 c16 int,
 c17 varchar(20)
) ENGINE = InnoDB;
--#
-- source: t/consistent_snapshot.test:20
CREATE TABLE t1 (a INT) ENGINE=innodb;
--#
-- source: t/consistent_snapshot.test:21
START TRANSACTION WITH CONSISTENT SNAPSHOT;
--#
-- source: t/consistent_snapshot.test:56
COMMIT WORK AND CHAIN;
--#
-- source: t/const_folding.test:325
CREATE TABLE t(u TINYINT UNSIGNED);
--#
-- source: t/const_folding.test:326
INSERT INTO t VALUES (0), (3), (255), (NULL);
--#
-- source: t/const_folding.test:327
ANALYZE TABLE t;
--#
-- source: t/const_folding.test:329
SELECT * FROM t WHERE u=256 IS NOT NULL;
--#
-- source: t/const_folding.test:330
SELECT * FROM t WHERE u=256 IS NULL;
--#
-- source: t/const_folding.test:331
SELECT * FROM t WHERE u=256 IS UNKNOWN;
--#
-- source: t/const_folding.test:332
SELECT * FROM t WHERE ABS(u=256)=0;
--#
-- source: t/const_folding.test:333
SELECT * FROM t WHERE u=256;
--#
-- source: t/const_folding.test:335
EXPLAIN SELECT * FROM t WHERE u=256 IS NOT NULL;
--#
-- source: t/const_folding.test:336
EXPLAIN SELECT * FROM t WHERE u=256 IS NULL;
--#
-- source: t/const_folding.test:337
EXPLAIN SELECT * FROM t WHERE u=256 IS UNKNOWN;
--#
-- source: t/const_folding.test:338
EXPLAIN SELECT * FROM t WHERE ABS(u=256)=0;
--#
-- source: t/const_folding.test:339
EXPLAIN SELECT * FROM t WHERE u=256;
--#
-- source: t/const_folding.test:342
CREATE TABLE t(u TINYINT UNSIGNED NOT NULL);
--#
-- source: t/const_folding.test:343
INSERT INTO t VALUES (0), (3), (255);
--#
-- source: t/const_folding.test:364
CREATE TABLE t1(i TINYINT);
--#
-- source: t/const_folding.test:365
CREATE TABLE t2(i INT);
--#
-- source: t/const_folding.test:366
CREATE TABLE t3(i INT);
--#
-- source: t/const_folding.test:369
INSERT INTO t2 VALUES (128);
--#
-- source: t/const_folding.test:370
INSERT INTO t3 VALUES (128);
--#
-- source: t/const_folding.test:374
ANALYZE TABLE t3;
--#
-- source: t/const_folding.test:383
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=t2.i AND t1.i=t3.i AND t1.i=128;
--#
-- source: t/const_folding.test:384
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=t2.i AND t1.i=t3.i AND t2.i=128;
--#
-- source: t/const_folding.test:385
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=t2.i AND t1.i=t3.i AND t3.i=128;
--#
-- source: t/const_folding.test:386
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=128 AND t1.i=t2.i AND t1.i=t3.i;
--#
-- source: t/const_folding.test:387
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=128 AND t1.i=t2.i AND t1.i=t3.i;
--#
-- source: t/const_folding.test:388
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t3.i=128 AND t1.i=t2.i AND t1.i=t3.i;
--#
-- source: t/const_folding.test:397
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=t1.i AND t1.i=t3.i AND t1.i=128;
--#
-- source: t/const_folding.test:398
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=t1.i AND t1.i=t3.i AND t2.i=128;
--#
-- source: t/const_folding.test:399
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=t1.i AND t1.i=t3.i AND t3.i=128;
--#
-- source: t/const_folding.test:400
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=128 AND t2.i=t1.i AND t1.i=t3.i;
--#
-- source: t/const_folding.test:401
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=128 AND t2.i=t1.i AND t1.i=t3.i;
--#
-- source: t/const_folding.test:402
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t3.i=128 AND t2.i=t1.i AND t1.i=t3.i;
--#
-- source: t/const_folding.test:411
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=t2.i AND t3.i=t1.i AND t1.i=128;
--#
-- source: t/const_folding.test:412
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=t2.i AND t3.i=t1.i AND t2.i=128;
--#
-- source: t/const_folding.test:413
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=t2.i AND t3.i=t1.i AND t3.i=128;
--#
-- source: t/const_folding.test:414
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=128 AND t1.i=t2.i AND t3.i=t1.i;
--#
-- source: t/const_folding.test:415
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=128 AND t1.i=t2.i AND t3.i=t1.i;
--#
-- source: t/const_folding.test:416
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t3.i=128 AND t1.i=t2.i AND t3.i=t1.i;
--#
-- source: t/const_folding.test:425
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=t1.i AND t3.i=t1.i AND t1.i=128;
--#
-- source: t/const_folding.test:426
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=t1.i AND t3.i=t1.i AND t2.i=128;
--#
-- source: t/const_folding.test:427
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=t1.i AND t3.i=t1.i AND t3.i=128;
--#
-- source: t/const_folding.test:428
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=128 AND t2.i=t1.i AND t3.i=t1.i;
--#
-- source: t/const_folding.test:429
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=128 AND t2.i=t1.i AND t3.i=t1.i;
--#
-- source: t/const_folding.test:430
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t3.i=128 AND t2.i=t1.i AND t3.i=t1.i;
--#
-- source: t/const_folding.test:439
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=t3.i AND t2.i=t3.i AND t1.i=128;
--#
-- source: t/const_folding.test:440
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=t3.i AND t2.i=t3.i AND t2.i=128;
--#
-- source: t/const_folding.test:441
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=t3.i AND t2.i=t3.i AND t3.i=128;
--#
-- source: t/const_folding.test:442
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=128 AND t1.i=t3.i AND t2.i=t3.i;
--#
-- source: t/const_folding.test:443
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=128 AND t1.i=t3.i AND t2.i=t3.i;
--#
-- source: t/const_folding.test:444
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t3.i=128 AND t1.i=t3.i AND t2.i=t3.i;
--#
-- source: t/const_folding.test:453
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=t3.i AND t3.i=t2.i AND t1.i=128;
--#
-- source: t/const_folding.test:454
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=t3.i AND t3.i=t2.i AND t2.i=128;
--#
-- source: t/const_folding.test:455
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=t3.i AND t3.i=t2.i AND t3.i=128;
--#
-- source: t/const_folding.test:456
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=128 AND t1.i=t3.i AND t3.i=t2.i;
--#
-- source: t/const_folding.test:457
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=128 AND t1.i=t3.i AND t3.i=t2.i;
--#
-- source: t/const_folding.test:458
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t3.i=128 AND t1.i=t3.i AND t3.i=t2.i;
--#
-- source: t/const_folding.test:467
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t3.i=t1.i AND t2.i=t3.i AND t1.i=128;
--#
-- source: t/const_folding.test:468
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t3.i=t1.i AND t2.i=t3.i AND t2.i=128;
--#
-- source: t/const_folding.test:469
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t3.i=t1.i AND t2.i=t3.i AND t3.i=128;
--#
-- source: t/const_folding.test:470
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=128 AND t3.i=t1.i AND t2.i=t3.i;
--#
-- source: t/const_folding.test:471
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=128 AND t3.i=t1.i AND t2.i=t3.i;
--#
-- source: t/const_folding.test:472
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t3.i=128 AND t3.i=t1.i AND t2.i=t3.i;
--#
-- source: t/const_folding.test:481
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t3.i=t1.i AND t3.i=t2.i AND t1.i=128;
--#
-- source: t/const_folding.test:482
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t3.i=t1.i AND t3.i=t2.i AND t2.i=128;
--#
-- source: t/const_folding.test:483
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t3.i=t1.i AND t3.i=t2.i AND t3.i=128;
--#
-- source: t/const_folding.test:484
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=128 AND t3.i=t1.i AND t3.i=t2.i;
--#
-- source: t/const_folding.test:485
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=128 AND t3.i=t1.i AND t3.i=t2.i;
--#
-- source: t/const_folding.test:486
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t3.i=128 AND t3.i=t1.i AND t3.i=t2.i;
--#
-- source: t/const_folding.test:495
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=t2.i AND t3.i=t2.i AND t1.i=128;
--#
-- source: t/const_folding.test:496
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=t2.i AND t3.i=t2.i AND t2.i=128;
--#
-- source: t/const_folding.test:497
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=t2.i AND t3.i=t2.i AND t3.i=128;
--#
-- source: t/const_folding.test:498
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=128 AND t1.i=t2.i AND t3.i=t2.i;
--#
-- source: t/const_folding.test:499
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=128 AND t1.i=t2.i AND t3.i=t2.i;
--#
-- source: t/const_folding.test:500
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t3.i=128 AND t1.i=t2.i AND t3.i=t2.i;
--#
-- source: t/const_folding.test:509
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=t1.i AND t3.i=t2.i AND t1.i=128;
--#
-- source: t/const_folding.test:510
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=t1.i AND t3.i=t2.i AND t2.i=128;
--#
-- source: t/const_folding.test:511
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=t1.i AND t3.i=t2.i AND t3.i=128;
--#
-- source: t/const_folding.test:512
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=128 AND t2.i=t1.i AND t3.i=t2.i;
--#
-- source: t/const_folding.test:513
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=128 AND t2.i=t1.i AND t3.i=t2.i;
--#
-- source: t/const_folding.test:514
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t3.i=128 AND t2.i=t1.i AND t3.i=t2.i;
--#
-- source: t/const_folding.test:523
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=t1.i AND t2.i=t3.i AND t1.i=128;
--#
-- source: t/const_folding.test:524
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=t1.i AND t2.i=t3.i AND t2.i=128;
--#
-- source: t/const_folding.test:525
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=t1.i AND t2.i=t3.i AND t3.i=128;
--#
-- source: t/const_folding.test:526
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=128 AND t2.i=t1.i AND t2.i=t3.i;
--#
-- source: t/const_folding.test:527
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=128 AND t2.i=t1.i AND t2.i=t3.i;
--#
-- source: t/const_folding.test:528
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t3.i=128 AND t2.i=t1.i AND t2.i=t3.i;
--#
-- source: t/const_folding.test:537
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=t2.i AND t2.i=t3.i AND t1.i=128;
--#
-- source: t/const_folding.test:538
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=t2.i AND t2.i=t3.i AND t2.i=128;
--#
-- source: t/const_folding.test:539
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=t2.i AND t2.i=t3.i AND t3.i=128;
--#
-- source: t/const_folding.test:540
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=128 AND t1.i=t2.i AND t2.i=t3.i;
--#
-- source: t/const_folding.test:541
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=128 AND t1.i=t2.i AND t2.i=t3.i;
--#
-- source: t/const_folding.test:542
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t3.i=128 AND t1.i=t2.i AND t2.i=t3.i;
--#
-- source: t/const_folding.test:548
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=t2.i AND t1.i=t3.i;
--#
-- source: t/const_folding.test:549
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=t1.i AND t2.i=t3.i AND t1.i <> 4294967296;
--#
-- source: t/const_folding.test:550
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=t1.i AND t2.i=t3.i AND t2.i <> 4294967296;
--#
-- source: t/const_folding.test:551
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=t1.i AND t2.i=t3.i AND t3.i <> 4294967296;
--#
-- source: t/const_folding.test:587
CREATE TABLE t(i INT NOT NULL);
--#
-- source: t/const_folding.test:588
EXPLAIN SELECT * FROM t WHERE i IS NOT NULL;
--#
-- source: t/const_folding.test:589
SELECT * FROM t WHERE i IS NOT NULL;
--#
-- source: t/const_folding.test:591
INSERT INTO t VALUES (3), (4);
--#
-- source: t/const_folding.test:595
EXPLAIN SELECT * FROM t WHERE ABS(i IS NOT NULL);
--#
-- source: t/const_folding.test:603
CREATE TABLE t(i TINYINT NOT NULL);
--#
-- source: t/const_folding.test:605
INSERT INTO t VALUES (10),(100),(1),(0);
--#
-- source: t/const_folding.test:612
CREATE TABLE t(i TINYINT);
--#
-- source: t/const_folding.test:613
INSERT INTO t VALUES (10),(100),(1),(0),(NULL);
--#
-- source: t/const_folding.test:633
CREATE TABLE t(d DECIMAL(65,0));
--#
-- source: t/const_folding.test:634
EXPLAIN SELECT d FROM t WHERE d <  45.34e306;
--#
-- source: t/const_folding.test:635
EXPLAIN SELECT d FROM t WHERE d =  45.34e306;
--#
-- source: t/const_folding.test:636
EXPLAIN SELECT d FROM t WHERE d != 45.34e306;
--#
-- source: t/const_folding.test:637
EXPLAIN SELECT d FROM t WHERE d >  45.34e306;
--#
-- source: t/const_folding.test:638
EXPLAIN SELECT d FROM t WHERE d <  -45.34e306;
--#
-- source: t/const_folding.test:639
EXPLAIN SELECT d FROM t WHERE d =  -45.34e306;
--#
-- source: t/const_folding.test:640
EXPLAIN SELECT d FROM t WHERE d != -45.34e306;
--#
-- source: t/const_folding.test:641
EXPLAIN SELECT d FROM t WHERE d >  -45.34e306;
--#
-- source: t/const_folding.test:642
EXPLAIN SELECT d FROM t WHERE d <  45.34e-306;
--#
-- source: t/const_folding.test:643
EXPLAIN SELECT d FROM t WHERE d =  45.34e-306;
--#
-- source: t/const_folding.test:644
EXPLAIN SELECT d FROM t WHERE d != 45.34e-306;
--#
-- source: t/const_folding.test:645
EXPLAIN SELECT d FROM t WHERE d >  45.34e-306;
--#
-- source: t/const_folding.test:646
EXPLAIN SELECT d FROM t WHERE d <  -45.34e-306;
--#
-- source: t/const_folding.test:647
EXPLAIN SELECT d FROM t WHERE d =  -45.34e-306;
--#
-- source: t/const_folding.test:648
EXPLAIN SELECT d FROM t WHERE d != -45.34e-306;
--#
-- source: t/const_folding.test:649
EXPLAIN SELECT d FROM t WHERE d >  -45.34e-306;
--#
-- source: t/const_folding.test:1039
CREATE TABLE t(t TIME);
--#
-- source: t/const_folding.test:1040
INSERT INTO t VALUES ('18:00:00');
--#
-- source: t/const_folding.test:1042
SELECT * FROM t WHERE t = '18:00:00';
--#
-- source: t/const_folding.test:1043
SELECT * FROM t WHERE t = '18:00:00.001';
--#
-- source: t/const_folding.test:1044
SELECT * FROM t WHERE t = 180000;
--#
-- source: t/const_folding.test:1045
SELECT * FROM t WHERE t = 180000.001;
--#
-- source: t/const_folding.test:1046
SELECT * FROM t WHERE t = 'abra cadabra';
--#
-- source: t/const_folding.test:1050
EXPLAIN SELECT * FROM t WHERE t = '18:00:00';
--#
-- source: t/const_folding.test:1051
EXPLAIN SELECT * FROM t WHERE t = '18:00:00.001';
--#
-- source: t/const_folding.test:1052
EXPLAIN SELECT * FROM t WHERE t = 180000;
--#
-- source: t/const_folding.test:1053
EXPLAIN SELECT * FROM t WHERE t = 180000.001;
--#
-- source: t/const_folding.test:1055
EXPLAIN SELECT * FROM t WHERE t = 'abra cadabra';
--#
-- source: t/const_folding.test:1059
EXPLAIN SELECT * FROM t WHERE t = 3.14E44;
--#
-- source: t/const_folding.test:1060
EXPLAIN SELECT * FROM t WHERE t = 30000000000000000.3567;
--#
-- source: t/const_folding.test:1067
CREATE TABLE t(i TINYINT NOT NULL, j TINYINT NOT NULL);
--#
-- source: t/const_folding.test:1068
INSERT INTO t VALUES (1,1), (1,2), (2,1), (2,2);
--#
-- source: t/const_folding.test:1071
SELECT SUM(i) s, j FROM t WHERE j != 128 GROUP BY j;
--#
-- source: t/const_folding.test:1072
EXPLAIN SELECT SUM(i) s, j FROM t WHERE j != 128 GROUP BY j;
--#
-- source: t/const_folding.test:1073
SELECT SUM(i) s, j FROM t  WHERE j != 128 GROUP BY j WITH ROLLUP;
--#
-- source: t/const_folding.test:1074
EXPLAIN SELECT SUM(i) s, j FROM t  WHERE j != 128 GROUP BY j WITH ROLLUP;
--#
-- source: t/const_folding.test:1075
SELECT SUM(i) s, j FROM t GROUP BY j HAVING j != 128;
--#
-- source: t/const_folding.test:1076
EXPLAIN SELECT SUM(i) s, j FROM t GROUP BY j HAVING j != 128;
--#
-- source: t/const_folding.test:1079
SELECT SUM(i) s, j FROM t GROUP BY j WITH ROLLUP HAVING j != 128;
--#
-- source: t/const_folding.test:1080
EXPLAIN SELECT SUM(i) s, j FROM t GROUP BY j WITH ROLLUP HAVING j != 128;
--#
-- source: t/const_folding.test:1081
SELECT SUM(i) s, j FROM t GROUP BY j WITH ROLLUP HAVING j IS NOT NULL;
--#
-- source: t/const_folding.test:1082
EXPLAIN SELECT SUM(i) s, j FROM t GROUP BY j WITH ROLLUP HAVING j IS NOT NULL;
--#
-- source: t/const_folding.test:1089
CREATE TABLE a(col_int INT, col_date DATE);
--#
-- source: t/const_folding.test:1090
SELECT col_date FROM a WHERE
   (NULL, NULL) IN (SELECT col_date, col_date FROM a) OR
   (col_int <> 'C') ;
--#
-- source: t/const_folding.test:1093
DROP TABLE a;
--#
-- source: t/const_folding.test:1098
CREATE TABLE t11 (col_time TIME);
--#
-- source: t/const_folding.test:1099
INSERT INTO t11 VALUES('11:00:00');
--#
-- source: t/const_folding.test:1115
DROP TABLE t11;
--#
-- source: t/const_folding.test:1120
CREATE TABLE t1(d DOUBLE);
--#
-- source: t/const_folding.test:1121
INSERT INTO t1 VALUES (3.3);
--#
-- source: t/const_folding.test:1122
CREATE TABLE t2 (ts TIMESTAMP);
--#
-- source: t/const_folding.test:1123
INSERT INTO t2 VALUES ('2018-09-15 11:00:25.00');
--#
-- source: t/const_folding.test:1126
WITH RECURSIVE
  cte1 AS ( SELECT ts AS a1 FROM t2 ),
  cte2 AS ( SELECT LAST_DAY(18446744073709551615+1) AS a2 FROM t1 )
SELECT * FROM cte1, cte2 WHERE cte1.a1 <> cte2.a2;
--#
-- source: t/const_folding.test:1136
CREATE TABLE t(c DECIMAL(9,3));
--#
-- source: t/const_folding.test:1137
SELECT * FROM t WHERE c <=> 8106.000000;
--#
-- source: t/const_folding.test:1138
EXPLAIN SELECT * from t WHERE c <=> 8106.000000;
--#
-- source: t/const_folding.test:1144
CREATE TABLE t0(c0 TINYINT);
--#
-- source: t/const_folding.test:1145
INSERT INTO t0(c0) VALUES(NULL);
--#
-- source: t/const_folding.test:1146
SELECT * FROM t0 WHERE NOT(t0.c0 <=> 2035382037);
--#
-- source: t/const_folding.test:1147
SELECT * FROM t0 WHERE t0.c0 <=> 2035382037;
--#
-- source: t/const_folding.test:1153
CREATE TABLE t0(c0 INT);
--#
-- source: t/const_folding.test:1154
INSERT INTO t0(c0) VALUES (0);
--#
-- source: t/const_folding.test:1155
SELECT * FROM t0 WHERE 0.9 > t0.c0;
--#
-- source: t/const_folding.test:1161
CREATE TABLE t0 (c0 BIGINT);
--#
-- source: t/const_folding.test:1182
CREATE TABLE t0(c0 DECIMAL);
--#
-- source: t/const_folding.test:1183
INSERT INTO t0 VALUES (0);
--#
-- source: t/const_folding.test:1186
SELECT t0.c0 FROM t0 WHERE t0.c0 <= -0.8;
--#
-- source: t/const_folding.test:1191
SELECT (t0.c0 <= -0.8) AS flag FROM t0;
--#
-- source: t/const_folding.test:1199
CREATE TABLE decimal_test (id BIGINT AUTO_INCREMENT NOT NULL PRIMARY KEY,
                           decval DECIMAL (12, 2) NOT NULL);
--#
-- source: t/const_folding.test:1201
INSERT INTO decimal_test (decval) VALUES (0), (-0.01), (-0.02), (-0.03);
--#
-- source: t/const_folding.test:1202
SELECT * FROM decimal_test WHERE decval < -0.001;
--#
-- source: t/const_folding.test:1203
DROP TABLE decimal_test;
--#
-- source: t/constraints.test:12
create table t1 (a int check (a>0));
--#
-- source: t/constraints.test:17
create table t1 (a int, b int, check (a>b));
--#
-- source: t/constraints.test:18
insert into t1 values (1,0);
--#
-- source: t/constraints.test:20
insert into t1 values (0,1);
--#
-- source: t/constraints.test:22
create table t1 (a int ,b int, constraint abc check (a>b));
--#
-- source: t/constraints.test:27
create table t1 (a int null);
--#
-- source: t/constraints.test:28
insert into t1 values (1),(NULL);
--#
-- source: t/constraints.test:31
alter table t1 add constraint constraint_1 unique (a);
--#
-- source: t/constraints.test:33
alter table t1 add constraint constraint_2 unique key_2(a);
--#
-- source: t/constraints.test:47
drop table if exists t_illegal;
--#
-- source: t/constraints.test:51
create table t_illegal (a int, b int, check a>b);
--#
-- source: t/constraints.test:54
create table t_illegal (a int, b int, constraint abc check a>b);
--#
-- source: t/constraints.test:64
drop table if exists t_11714;
--#
-- source: t/constraints.test:67
create table t_11714(a int, b int);
--#
-- source: t/constraints.test:70
alter table t_11714 add constraint cons1;
--#
-- source: t/constraints.test:72
drop table t_11714;
--#
-- source: t/constraints.test:78
CREATE TABLE t_illegal (col_1 INT CHECK something (whatever));
--#
-- source: t/constraints.test:81
CREATE TABLE t_illegal (col_1 INT CHECK something);
--#
-- source: t/constraints.test:89
CREATE TABLE t1 (f1 INT, f2 INT);
--#
-- source: t/constraints.test:90
CREATE TABLE t2 (f1 INT PRIMARY KEY);
--#
-- source: t/constraints.test:96
ALTER TABLE t1 DROP CONSTRAINT;
--#
-- source: t/constraints.test:103
ALTER TABLE t1 DROP CONSTRAINT unknown;
--#
-- source: t/constraints.test:104
ALTER TABLE t1 ADD CONSTRAINT f2_check CHECK (f2 > 0);
--#
-- source: t/constraints.test:107
ALTER TABLE t1 DROP CONSTRAINT f2_check;
--#
-- source: t/constraints.test:118
ALTER TABLE t1 DROP CONSTRAINT fk;
--#
-- source: t/constraints.test:119
ALTER TABLE t1 DROP CONSTRAINT `primary`;
--#
-- source: t/constraints.test:120
ALTER TABLE t1 DROP CONSTRAINT f2_unique;
--#
-- source: t/constraints.test:129
ALTER TABLE t1 DROP CONSTRAINT `primary`,
	       DROP CONSTRAINT f2_unique,
	       DROP CONSTRAINT fk,
	       DROP CONSTRAINT f2_check;
--#
-- source: t/constraints.test:148
ALTER TABLE t1 DROP CONSTRAINT name2;
--#
-- source: t/constraints.test:150
ALTER TABLE t1 DROP PRIMARY KEY,
               DROP INDEX name2,
               DROP FOREIGN KEY `primary`,
               DROP CHECK name2;
--#
-- source: t/constraints.test:166
ALTER TABLE t1 DROP CONSTRAINT `primary`,
               DROP FOREIGN KEY fk,
	       DROP CONSTRAINT f2_unique,
	       DROP CHECK f2_check;
--#
-- source: t/constraints.test:189
ALTER TABLE t1 DROP CONSTRAINT `primary`,
               DROP CONSTRAINT fk,
               DROP CONSTRAINT f2_unique,
               DROP CONSTRAINT f2_check,
               DROP COLUMN f3;
--#
-- source: t/constraints.test:201
SET SESSION sql_require_primary_key = true;
--#
-- source: t/constraints.test:210
SET SESSION sql_require_primary_key = default;
--#
-- source: t/constraints.test:217
CREATE TABLE t3 (col1 INT, col2 INT GENERATED ALWAYS AS (col1) STORED);
--#
-- source: t/constraints.test:218
ALTER TABLE t3 ADD UNIQUE INDEX idx (((COS( col2 ))) DESC);
--#
-- source: t/constraints.test:219
ALTER TABLE t3 DROP CONSTRAINT idx;
--#
-- source: t/constraints.test:222
ALTER TABLE t3 ADD UNIQUE INDEX idx (((COS( col1 ))) DESC);
--#
-- source: t/constraints.test:232
SHOW CREATE TABLE tmp;
--#
-- source: t/constraints.test:233
ALTER TABLE tmp DROP CONSTRAINT `primary`,
                DROP CONSTRAINT f2_check,
                DROP CONSTRAINT f2_unique;
--#
-- source: t/constraints.test:237
DROP TABLE tmp;
--#
-- source: t/constraints.test:242
CREATE PROCEDURE drop_constraint_proc()
  ALTER TABLE t1 DROP CONSTRAINT `primary`,
                 DROP CONSTRAINT f2_unique,
                 DROP CONSTRAINT fk,
                 DROP CONSTRAINT f2_check;
--#
-- source: t/constraints.test:254
CALL drop_constraint_proc();
--#
-- source: t/constraints.test:267
DROP PROCEDURE drop_constraint_proc;
--#
-- source: t/constraints.test:272
ALTER TABLE t1 ADD COLUMN f3 INT GENERATED ALWAYS AS (f1) STORED;
--#
-- source: t/constraints.test:274
CREATE PROCEDURE drop_constraint_proc()
  ALTER TABLE t1 DROP CONSTRAINT constraint_name;
--#
-- source: t/constraints.test:278
CREATE PROCEDURE test_drop_constraint()
BEGIN
  ALTER TABLE t1 ADD CONSTRAINT constraint_name UNIQUE(f2);
  call drop_constraint_proc();

  ALTER TABLE t1 ADD UNIQUE INDEX constraint_name (((COS(f3))) DESC);
  call drop_constraint_proc();

  ALTER TABLE t1 ADD CONSTRAINT constraint_name CHECK (f2 > 0);
  call drop_constraint_proc();

  ALTER TABLE t1 ADD CONSTRAINT constraint_name FOREIGN KEY (f1) REFERENCES t2(f1);
  call drop_constraint_proc();
END$
DELIMITER ;$

--echo 
--echo 
CALL test_drop_constraint();

DROP PROCEDURE drop_constraint_proc;
DROP PROCEDURE test_drop_constraint;
ALTER TABLE t1 DROP COLUMN f3;

--echo 
--echo 
--echo 
PREPARE drop_constraint_stmt FROM
  'ALTER TABLE t1 DROP CONSTRAINT `primary`,
                  DROP CONSTRAINT f2_unique,
                  DROP CONSTRAINT fk,
                  DROP CONSTRAINT f2_check';

ALTER TABLE t1 ADD CONSTRAINT PRIMARY KEY (f1),
               ADD CONSTRAINT f2_unique UNIQUE(f2),
               ADD CONSTRAINT fk FOREIGN KEY (f1) REFERENCES t2(f1),
               ADD CONSTRAINT f2_check CHECK (f2 > 0);
SHOW CREATE TABLE t1;

EXECUTE drop_constraint_stmt;

ALTER TABLE t1 ADD CONSTRAINT PRIMARY KEY (f1),
               ADD CONSTRAINT f2_check UNIQUE(f2),
               ADD CONSTRAINT fk FOREIGN KEY (f1) REFERENCES t2(f1),
               ADD CONSTRAINT f2_unique CHECK (f2 > 0);
SHOW CREATE TABLE t1;

--echo 
--echo 
EXECUTE drop_constraint_stmt;

SHOW CREATE TABLE t1;
DROP PREPARE drop_constraint_stmt;


--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--error ER_PARSE_ERROR
ALTER TABLE t1 ALTER CONSTRAINT;
--error ER_PARSE_ERROR
ALTER TABLE t1 ALTER CONSTRAINT unknown NOT;

--echo 
--echo 
--echo 
--echo 
--error ER_CONSTRAINT_NOT_FOUND
ALTER TABLE t1 ALTER CONSTRAINT unknown ENFORCED;
ALTER TABLE t1 ADD CONSTRAINT f2_check CHECK (f2 > 0);
--error ER_CONSTRAINT_NOT_FOUND
ALTER TABLE t1 ALTER CONSTRAINT unknown ENFORCED;
ALTER TABLE t1 ALTER CONSTRAINT f2_check NOT ENFORCED;
ALTER TABLE t1 DROP CONSTRAINT f2_check;

--echo 
--echo 
--echo 
ALTER TABLE t1 ADD CONSTRAINT PRIMARY KEY (f1),
               ADD CONSTRAINT name2 UNIQUE (f1),
               ADD CONSTRAINT `primary` FOREIGN KEY (f1) REFERENCES t2(f1),
               ADD CONSTRAINT name2 CHECK (f2 > 0);
SHOW CREATE TABLE t1;

--error ER_MULTIPLE_CONSTRAINTS_WITH_SAME_NAME
ALTER TABLE t1 ALTER CONSTRAINT name2 NOT ENFORCED;

ALTER TABLE t1 DROP PRIMARY KEY,
               DROP INDEX name2,
               DROP FOREIGN KEY `primary`,
               DROP CHECK name2;
SHOW CREATE TABLE t1;

--echo 
--echo 
--echo 
ALTER TABLE t1 ADD CONSTRAINT PRIMARY KEY (f1),
               ADD CONSTRAINT f2_unique UNIQUE (f2),
               ADD CONSTRAINT fk FOREIGN KEY (f1) REFERENCES t2(f1),
               ADD CONSTRAINT f2_check CHECK (f2 > 0);
SHOW CREATE TABLE t1;

--error ER_ALTER_CONSTRAINT_ENFORCEMENT_NOT_SUPPORTED
ALTER TABLE t1 ALTER CONSTRAINT `primary` NOT ENFORCED;

--error ER_ALTER_CONSTRAINT_ENFORCEMENT_NOT_SUPPORTED
ALTER TABLE t1 ALTER CONSTRAINT f2_unique NOT ENFORCED;

--error ER_ALTER_CONSTRAINT_ENFORCEMENT_NOT_SUPPORTED
ALTER TABLE t1 ALTER CONSTRAINT fk NOT ENFORCED;

--echo 
--echo 
--echo 
ALTER TABLE t1 ALTER CONSTRAINT f2_check NOT ENFORCED;
SHOW CREATE TABLE t1;

ALTER TABLE t1 DROP CONSTRAINT `primary`,
	       DROP CONSTRAINT f2_unique,
	       DROP CONSTRAINT fk,
	       DROP CONSTRAINT f2_check;
SHOW CREATE TABLE t1;

--echo 
--echo 
--echo 
--echo 
ALTER TABLE t1 ADD CONSTRAINT f2_check CHECK (f2 > 0);
SHOW CREATE TABLE t1;

ALTER TABLE t1 ALTER CHECK f2_check NOT ENFORCED, ALTER CHECK f2_check ENFORCED;
SHOW CREATE TABLE t1;

ALTER TABLE t1 ALTER CONSTRAINT f2_check NOT ENFORCED, ALTER CONSTRAINT f2_check ENFORCED;
SHOW CREATE TABLE t1;

ALTER TABLE t1 ALTER CHECK f2_check NOT ENFORCED, ALTER CONSTRAINT f2_check ENFORCED;
SHOW CREATE TABLE t1;

--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--error ER_CHECK_CONSTRAINT_NOT_FOUND
ALTER TABLE t1 DROP CONSTRAINT f2_check, ALTER CONSTRAINT f2_check NOT ENFORCED;
ALTER TABLE t1 DROP CONSTRAINT f2_check;

--echo 
--echo 
--echo 
--echo 
CREATE PROCEDURE drop_constraint_proc()
  ALTER TABLE t1 DROP CONSTRAINT `primary`,
                 DROP CONSTRAINT f2_unique,
                 DROP CONSTRAINT fk,
                 DROP CONSTRAINT f2_check;

CREATE PROCEDURE alter_constraint_proc()
  ALTER TABLE t1 ALTER CONSTRAINT f2_check NOT ENFORCED;

ALTER TABLE t1 ADD CONSTRAINT PRIMARY KEY (f1),
               ADD CONSTRAINT f2_unique UNIQUE(f2),
               ADD CONSTRAINT fk FOREIGN KEY (f1) REFERENCES t2(f1),
               ADD CONSTRAINT f2_check CHECK (f2 > 0);
SHOW CREATE TABLE t1;

CALL alter_constraint_proc();
CALL drop_constraint_proc();

ALTER TABLE t1 ADD CONSTRAINT PRIMARY KEY (f1),
               ADD CONSTRAINT f2_check UNIQUE(f2),
               ADD CONSTRAINT fk FOREIGN KEY (f1) REFERENCES t2(f1),
               ADD CONSTRAINT f2_unique CHECK (f2 > 0);
SHOW CREATE TABLE t1;

--echo 
--echo 
--error ER_ALTER_CONSTRAINT_ENFORCEMENT_NOT_SUPPORTED
CALL alter_constraint_proc();
CALL drop_constraint_proc();

SHOW CREATE TABLE t1;
DROP PROCEDURE alter_constraint_proc;
DROP PROCEDURE drop_constraint_proc;

--echo 
--echo 
--echo 
ALTER TABLE t1 ADD COLUMN f3 INT GENERATED ALWAYS AS (f1) STORED;

CREATE PROCEDURE alter_constraint_proc()
  ALTER TABLE t1 ALTER CONSTRAINT constraint_name NOT ENFORCED;

DELIMITER;
--#
-- source: t/constraints.test:479
CREATE PROCEDURE test_alter_constraint()
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
    SELECT "Error ER_ALTER_CONSTRAINT_ENFORCEMENT_NOT_SUPPORTED is reported."
    AS error_message;

  ALTER TABLE t1 ADD CONSTRAINT constraint_name UNIQUE(f2);
  call alter_constraint_proc();

  ALTER TABLE t1 DROP CONSTRAINT constraint_name,
                 ADD UNIQUE INDEX constraint_name (((COS(f3))) DESC);
  call alter_constraint_proc();

  ALTER TABLE t1 DROP CONSTRAINT constraint_name,
                 ADD CONSTRAINT constraint_name FOREIGN KEY (f1) REFERENCES t2(f1);
  call alter_constraint_proc();

  ALTER TABLE t1 DROP CONSTRAINT constraint_name,
                 ADD CONSTRAINT constraint_name CHECK (f2 > 0);
  call alter_constraint_proc();

  ALTER TABLE t1 DROP CONSTRAINT constraint_name;
END;
$
DELIMITER ;$

--echo 
--echo 
CALL test_alter_constraint();

DROP PROCEDURE alter_constraint_proc;
DROP PROCEDURE test_alter_constraint;
ALTER TABLE t1 DROP COLUMN f3;

--echo 
--echo 
--echo 
--echo 
PREPARE drop_constraint_stmt FROM
  'ALTER TABLE t1 DROP CONSTRAINT `primary`,
                  DROP CONSTRAINT f2_unique,
                  DROP CONSTRAINT fk,
                  DROP CONSTRAINT f2_check';

PREPARE alter_constraint_stmt FROM
  'ALTER TABLE t1 ALTER CONSTRAINT f2_check NOT ENFORCED';

ALTER TABLE t1 ADD CONSTRAINT PRIMARY KEY (f1),
               ADD CONSTRAINT f2_unique UNIQUE(f2),
               ADD CONSTRAINT fk FOREIGN KEY (f1) REFERENCES t2(f1),
               ADD CONSTRAINT f2_check CHECK (f2 > 0);
SHOW CREATE TABLE t1;

EXECUTE alter_constraint_stmt;
EXECUTE drop_constraint_stmt;

ALTER TABLE t1 ADD CONSTRAINT PRIMARY KEY (f1),
               ADD CONSTRAINT f2_check UNIQUE(f2),
               ADD CONSTRAINT fk FOREIGN KEY (f1) REFERENCES t2(f1),
               ADD CONSTRAINT f2_unique CHECK (f2 > 0);
SHOW CREATE TABLE t1;

--echo 
--echo 
--error ER_ALTER_CONSTRAINT_ENFORCEMENT_NOT_SUPPORTED
EXECUTE alter_constraint_stmt;
EXECUTE drop_constraint_stmt;

SHOW CREATE TABLE t1;
DROP PREPARE alter_constraint_stmt;
DROP PREPARE drop_constraint_stmt;

--echo 
--echo 
--echo 
CREATE TEMPORARY TABLE tmp (f1 INT, f2 INT,
                            CONSTRAINT PRIMARY KEY (f1),
                            CONSTRAINT f2_unique UNIQUE(f2),
                            CONSTRAINT f2_check CHECK (f2 > 0));
SHOW CREATE TABLE tmp;
ALTER TABLE tmp ALTER CONSTRAINT f2_check NOT ENFORCED;
SHOW CREATE TABLE tmp;
DROP TABLE tmp;


DROP TABLE t1, t2;
--#
-- source: t/count_distinct.test:9
create table t1 (libname varchar(21) not null, city text, primary key (libname));
--#
-- source: t/count_distinct.test:10
create table t2 (isbn varchar(21) not null, author text, title text, primary key (isbn));
--#
-- source: t/count_distinct.test:11
create table t3 (isbn varchar(21) not null, libname varchar(21) not null, quantity int ,primary key (isbn,libname));
--#
-- source: t/count_distinct.test:12
insert into t2 values ('001','Daffy','A duck''s life');
--#
-- source: t/count_distinct.test:13
insert into t2 values ('002','Bugs','A rabbit\'s life');
--#
-- source: t/count_distinct.test:14
insert into t2 values ('003','Cowboy','Life on the range');
--#
-- source: t/count_distinct.test:15
insert into t2 values ('000','Anonymous','Wanna buy this book?');
--#
-- source: t/count_distinct.test:16
insert into t2 values ('004','Best Seller','One Heckuva book');
--#
-- source: t/count_distinct.test:17
insert into t2 values ('005','EveryoneBuys','This very book');
--#
-- source: t/count_distinct.test:18
insert into t2 values ('006','San Fran','It is a san fran lifestyle');
--#
-- source: t/count_distinct.test:19
insert into t2 values ('007','BerkAuthor','Cool.Berkley.the.book');
--#
-- source: t/count_distinct.test:20
insert into t3 values('000','New York Public Libra','1');
--#
-- source: t/count_distinct.test:21
insert into t3 values('001','New York Public Libra','2');
--#
-- source: t/count_distinct.test:22
insert into t3 values('002','New York Public Libra','3');
--#
-- source: t/count_distinct.test:23
insert into t3 values('003','New York Public Libra','4');
--#
-- source: t/count_distinct.test:24
insert into t3 values('004','New York Public Libra','5');
--#
-- source: t/count_distinct.test:25
insert into t3 values('005','New York Public Libra','6');
--#
-- source: t/count_distinct.test:26
insert into t3 values('006','San Fransisco Public','5');
--#
-- source: t/count_distinct.test:27
insert into t3 values('007','Berkeley Public1','3');
--#
-- source: t/count_distinct.test:28
insert into t3 values('007','Berkeley Public2','3');
--#
-- source: t/count_distinct.test:29
insert into t3 values('001','NYC Lib','8');
--#
-- source: t/count_distinct.test:30
insert into t1 values ('New York Public Libra','New York');
--#
-- source: t/count_distinct.test:31
insert into t1 values ('San Fransisco Public','San Fran');
--#
-- source: t/count_distinct.test:32
insert into t1 values ('Berkeley Public1','Berkeley');
--#
-- source: t/count_distinct.test:33
insert into t1 values ('Berkeley Public2','Berkeley');
--#
-- source: t/count_distinct.test:34
insert into t1 values ('NYC Lib','New York');
--#
-- source: t/count_distinct.test:38
select t2.isbn,city,t1.libname,count(t1.libname) as a from t3 left join t1 on t3.libname=t1.libname left join t2 on t3.isbn=t2.isbn group by city,t1.libname;
--#
-- source: t/count_distinct.test:40
select t2.isbn,city,t1.libname,count(distinct t1.libname) as a from t3 left join t1 on t3.libname=t1.libname left join t2 on t3.isbn=t2.isbn group by city having count(distinct t1.libname) > 1;
--#
-- source: t/count_distinct.test:42
select t2.isbn,city,t1.libname,count(distinct t1.libname) as a from t3 left join t1 on t3.libname=t1.libname left join t2 on t3.isbn=t2.isbn group by city having count(distinct concat(t1.libname,'a')) > 1;
--#
-- source: t/count_distinct.test:44
select t2.isbn,city,@bar:=t1.libname,count(distinct t1.libname) as a
       from t3 left join t1 on t3.libname=t1.libname left join t2
       on t3.isbn=t2.isbn group by city having count(distinct
       t1.libname) > 1;
--#
-- source: t/count_distinct.test:53
SELECT @bar;
--#
-- source: t/count_distinct.test:55
select t2.isbn,city,concat(@bar:=t1.libname),count(distinct t1.libname) as a
       from t3 left join t1 on t3.libname=t1.libname left join t2
       on t3.isbn=t2.isbn group by city having count(distinct
       t1.libname) > 1;
--#
-- source: t/count_distinct.test:66
drop table t1, t2, t3;
--#
-- source: t/count_distinct.test:72
create table t1 (f1 int);
--#
-- source: t/count_distinct.test:74
create table t2 (f1 int,f2 int);
--#
-- source: t/count_distinct.test:75
select t1.f1,count(distinct t2.f2),count(distinct 1,NULL) from t1 left join t2 on t1.f1=t2.f1 group by t1.f1;
--#
-- source: t/count_distinct.test:82
create table t1 (f int);
--#
-- source: t/count_distinct.test:83
select count(distinct f) from t1;
--#
-- source: t/count_distinct.test:92
create table t1 (a char(3), b char(20), primary key (a, b));
--#
-- source: t/count_distinct.test:93
insert into t1 values ('ABW', 'Dutch'), ('ABW', 'English');
--#
-- source: t/count_distinct.test:94
select count(distinct a) from t1 group by b;
--#
-- source: t/count_distinct.test:103
create table t1 (f1 int, f2 int);
--#
-- source: t/count_distinct.test:104
insert into t1 values (0,1),(1,2);
--#
-- source: t/count_distinct.test:105
select count(distinct if(f1,3,f2)) from t1;
--#
-- source: t/count_distinct.test:114
insert into t1 values (0), (1);
--#
-- source: t/count_distinct.test:115
create view v1 as select * from t1;
--#
-- source: t/count_distinct.test:116
select count(distinct i) from v1;
--#
-- source: t/count_distinct.test:124
CREATE TABLE t1 (a INT PRIMARY KEY);
--#
-- source: t/count_distinct.test:126
SET @big_tables_save= @@big_tables;
--#
-- source: t/count_distinct.test:127
SET SESSION big_tables=0;
--#
-- source: t/count_distinct.test:128
SELECT COUNT(DISTINCT t1.a) FROM t1,t1 t2 WHERE t1.a = 1;
--#
-- source: t/count_distinct.test:129
SET SESSION big_tables=1;
--#
-- source: t/count_distinct.test:133
CREATE TABLE t1 (a BLOB ,PRIMARY KEY(a(10)));
--#
-- source: t/count_distinct.test:137
SELECT COUNT(DISTINCT t1.a) FROM t1,t1 t2 WHERE t1.a = '1';
--#
-- source: t/count_distinct.test:143
CREATE TABLE t1 (a CHAR PRIMARY KEY);
--#
-- source: t/count_distinct.test:151
SET SESSION big_tables= @big_tables_save;
--#
-- source: t/count_distinct.test:159
CREATE TABLE t (a INT)ENGINE=INNODB;
--#
-- source: t/count_distinct.test:160
INSERT t VALUES(1);
--#
-- source: t/count_distinct.test:161
SELECT '' FROM t GROUP BY 1 WITH ROLLUP HAVING GROUP_CONCAT('');
--#
-- source: t/count_distinct.test:169
CREATE TABLE t1 ( i INT );
--#
-- source: t/count_distinct.test:171
SELECT GROUP_CONCAT(i,'foo') AS f1 FROM t1 GROUP BY 'a' WITH ROLLUP;
--#
-- source: t/count_distinct.test:179
CREATE TABLE t (x char(3));
--#
-- source: t/count_distinct.test:180
INSERT INTO t VALUES ('foo'), ('bar');
--#
-- source: t/count_distinct.test:181
CREATE VIEW v AS SELECT 'x' AS x FROM t;
--#
-- source: t/count_distinct.test:183
SELECT DISTINCT x FROM v;
--#
-- source: t/count_distinct.test:193
CREATE TABLE t1 (
a int(11) DEFAULT NULL,
b int(11) DEFAULT NULL,
c int(11) DEFAULT NULL
) ENGINE=InnoDB;
--#
-- source: t/count_distinct.test:199
INSERT INTO t1
VALUES (1,1,1),(1,2,1),(1,3,0),
       (1,4,0),(2,1,1),(2,2,1),(2,3,0),(2,4,0);
--#
-- source: t/count_distinct.test:204
SET @optimizer_switch_saved= @@optimizer_switch;
--#
-- source: t/count_distinct.test:205
SET @@optimizer_switch="derived_merge=off";
--#
-- source: t/count_distinct.test:208
SELECT DISTINCT a, b
FROM (SELECT * FROM t1 ORDER BY a, b) AS f
GROUP BY a,c;
--#
-- source: t/count_distinct.test:212
SELECT DISTINCT a, b, 0
FROM (SELECT * FROM t1 ORDER BY a, b) AS f
GROUP BY a,c;
--#
-- source: t/count_distinct.test:215
SET @@optimizer_switch=@optimizer_switch_saved;
--#
-- source: t/count_distinct.test:225
CREATE TABLE t1 (
pk INT NOT NULL,
col_varchar_key VARCHAR(1),
col_varchar_nokey VARCHAR(1),
PRIMARY KEY (pk),
KEY col_varchar_key (col_varchar_key)
);
--#
-- source: t/count_distinct.test:233
INSERT INTO t1 VALUES (10,'x','x');
--#
-- source: t/count_distinct.test:234
INSERT INTO t1 VALUES (11,'d','d');
--#
-- source: t/count_distinct.test:235
INSERT INTO t1 VALUES (12,'r','r');
--#
-- source: t/count_distinct.test:236
INSERT INTO t1 VALUES (13,'f','f');
--#
-- source: t/count_distinct.test:237
INSERT INTO t1 VALUES (14,'y','y');
--#
-- source: t/count_distinct.test:239
CREATE TABLE t2 (
pk INT NOT NULL,
col_int_nokey INT,
col_varchar_key VARCHAR(1),
PRIMARY KEY (pk),
KEY col_varchar_key (col_varchar_key)
);
--#
-- source: t/count_distinct.test:247
INSERT INTO t2 VALUES (1,7,'x');
--#
-- source: t/count_distinct.test:249
SELECT COUNT( DISTINCT table1.col_varchar_key )
FROM t2 AS table1
JOIN (SELECT * FROM t1) AS table2
ON ( table2.pk = table1.col_int_nokey )
WHERE table1.pk = 1;
--#
-- source: t/count_distinct.test:255
SELECT COUNT( DISTINCT table1.col_varchar_key )
FROM t2 AS table1
JOIN t1 AS table2
ON ( table2.pk = table1.col_int_nokey )
WHERE table1.pk = 1;
--#
-- source: t/count_distinct.test:261
SELECT COUNT( table1.col_varchar_key )
FROM t2 AS table1
JOIN (SELECT * FROM t1) AS table2
ON ( table2.pk = table1.col_int_nokey )
WHERE table1.pk = 1;
--#
-- source: t/count_distinct2.test:6
SET @big_tables_save=@@big_tables;
--#
-- source: t/count_distinct2.test:8
create table t1(n1 int, n2 int, s char(20), vs varchar(20), t text);
--#
-- source: t/count_distinct2.test:9
insert into t1 values (1,11, 'one','eleven', 'eleven'),
 (1,11, 'one','eleven', 'eleven'),
 (2,11, 'two','eleven', 'eleven'),
 (2,12, 'two','twevle', 'twelve'),
 (2,13, 'two','thirteen', 'foo'),
 (2,13, 'two','thirteen', 'foo'),
 (2,13, 'two','thirteen', 'bar'),
 (NULL,13, 'two','thirteen', 'bar'),
 (2,NULL, 'two','thirteen', 'bar'),
 (2,13, NULL,'thirteen', 'bar'),
 (2,13, 'two',NULL, 'bar'),
 (2,13, 'two','thirteen', NULL);
--#
-- source: t/count_distinct2.test:23
select distinct n1 from t1;
--#
-- source: t/count_distinct2.test:24
select count(distinct n1) from t1;
--#
-- source: t/count_distinct2.test:27
select distinct n2 from t1;
--#
-- source: t/count_distinct2.test:28
select count(distinct n2) from t1;
--#
-- source: t/count_distinct2.test:31
select distinct s from t1;
--#
-- source: t/count_distinct2.test:32
select count(distinct s) from t1;
--#
-- source: t/count_distinct2.test:35
select distinct vs from t1;
--#
-- source: t/count_distinct2.test:36
select count(distinct vs) from t1;
--#
-- source: t/count_distinct2.test:39
select distinct t from t1;
--#
-- source: t/count_distinct2.test:40
select count(distinct t) from t1;
--#
-- source: t/count_distinct2.test:43
select distinct n1,n2 from t1;
--#
-- source: t/count_distinct2.test:44
select count(distinct n1,n2) from t1;
--#
-- source: t/count_distinct2.test:47
select distinct n1,s from t1;
--#
-- source: t/count_distinct2.test:48
select count(distinct n1,s) from t1;
--#
-- source: t/count_distinct2.test:51
select distinct s,n1,vs from t1;
--#
-- source: t/count_distinct2.test:52
select count(distinct s,n1,vs) from t1;
--#
-- source: t/count_distinct2.test:55
select distinct s,t from t1;
--#
-- source: t/count_distinct2.test:56
select count(distinct s,t) from t1;
--#
-- source: t/count_distinct2.test:58
select count(distinct n1), count(distinct n2) from t1;
--#
-- source: t/count_distinct2.test:60
select count(distinct n2), n1 from t1 group by n1;
--#
-- source: t/count_distinct2.test:64
create table t1 (n int default NULL);
--#
-- source: t/count_distinct2.test:74
flush status;
--#
-- source: t/count_distinct2.test:76
show status like 'Created_tmp_disk_tables';
--#
-- source: t/count_distinct2.test:81
create table t1 (s text);
--#
-- source: t/count_distinct2.test:94
SET SESSION big_tables=@big_tables_save;
--#
-- source: t/count_distinct3.test:16
CREATE TABLE t1 (id INTEGER, grp TINYINT, id_rev INTEGER);
--#
-- source: t/count_distinct3.test:19
SET @rnd_max= 2147483647;
--#
-- source: t/count_distinct3.test:23
SET @rnd= RAND();
--#
-- source: t/count_distinct3.test:24
SET @id = CAST(@rnd * @rnd_max AS UNSIGNED);
--#
-- source: t/count_distinct3.test:25
SET @id_rev= @rnd_max - @id;
--#
-- source: t/count_distinct3.test:26
SET @grp= CAST(127.0 * @rnd AS UNSIGNED);
--#
-- source: t/count_distinct3.test:27
INSERT INTO t1 (id, grp, id_rev) VALUES (@id, @grp, @id_rev);
--#
-- source: t/count_distinct3.test:32
SET @orig_myisam_sort_buffer_size = @@session.myisam_sort_buffer_size;
--#
-- source: t/count_distinct3.test:33
SET session myisam_sort_buffer_size=20000000;
--#
-- source: t/count_distinct3.test:34
INSERT INTO t1
SELECT A.id, A.grp, A.id_rev
FROM 
  t1 A,
  (SELECT * FROM t1 B LIMIT 100) B,
  (SELECT * FROM t1 Z LIMIT 42) Z;
--#
-- source: t/count_distinct3.test:42
SELECT COUNT(*) FROM t1;
--#
-- source: t/count_distinct3.test:48
SELECT COUNT(DISTINCT id) FROM t1 GROUP BY grp;
--#
-- source: t/count_distinct3.test:52
SET session myisam_sort_buffer_size = @orig_myisam_sort_buffer_size;
--#
-- source: t/create-big.test:26
drop table if exists t1,t2,t3,t4,t5;
--#
-- source: t/create-big.test:40
set debug_sync='create_table_select_before_create SIGNAL parked WAIT_FOR go';
--#
-- source: t/create-big.test:47
select count(*) = 1 from information_schema.processlist
    where state = "Waiting for table metadata lock" and
          info = "create table t1 (j char(5))";
--#
-- source: t/create-big.test:70
select count(*) = 1 from information_schema.processlist
    where state = "Waiting for table metadata lock" and
          info = "create table t1 select 'Test' as j";
--#
-- source: t/create-big.test:85
create table t3 (j char(5));
--#
-- source: t/create-big.test:94
select count(*) = 1 from information_schema.processlist
    where state = "Waiting for table metadata lock" and
          info = "create table t1 like t3";
--#
-- source: t/create-big.test:117
select count(*) = 1 from information_schema.processlist
    where state = "Waiting for table metadata lock" and
          info = "rename table t3 to t1";
--#
-- source: t/create-big.test:140
select count(*) = 1 from information_schema.processlist
    where state = "Waiting for table metadata lock" and
          info = "alter table t3 rename to t1";
--#
-- source: t/create-big.test:163
select count(*) = 1 from information_schema.processlist
    where state = "Waiting for table metadata lock" and
          info = "alter table t3 rename to t1, add k int";
--#
-- source: t/create-big.test:175
drop table t1,t3;
--#
-- source: t/create-big.test:179
set debug_sync='create_table_select_before_open SIGNAL parked WAIT_FOR go';
--#
-- source: t/create-big.test:191
select count(*) = 1 from information_schema.processlist
    where state = "Waiting for table metadata lock" and
          info = "drop table t1";
--#
-- source: t/create-big.test:232
select count(*) = 1 from information_schema.processlist
    where state = "Waiting for table metadata lock" and
          info = "select * from t1";
--#
-- source: t/create-big.test:253
select count(*) = 1 from information_schema.processlist
    where state = "Waiting for table metadata lock" and
          info = "insert into t1 values (2)";
--#
-- source: t/create-big.test:267
set @a:=0;
--#
-- source: t/create-big.test:276
select count(*) = 1 from information_schema.processlist
    where state = "Waiting for table metadata lock" and
          info = "create trigger t1_bi before insert on t1 for each row set @a:=1";
--#
-- source: t/create-big.test:286
select @a;
--#
-- source: t/create-big.test:290
set debug_sync='create_table_select_before_lock SIGNAL parked WAIT_FOR go';
--#
-- source: t/create-big.test:421
set debug_sync='create_table_select_before_check_if_exists SIGNAL parked WAIT_FOR go';
--#
-- source: t/create-big.test:424
create trigger t1_bi before insert on t1 for each row set @a:=1;
--#
-- source: t/create-big.test:450
set debug_sync='create_table_like_after_open SIGNAL parked WAIT_FOR go';
--#
-- source: t/create-big.test:479
set debug_sync='create_table_like_before_binlog SIGNAL parked WAIT_FOR go';
--#
-- source: t/create-big.test:487
select count(*) = 1 from information_schema.processlist
    where state = "Waiting for table metadata lock" and
          info = "insert into t2 values (1)";
--#
-- source: t/create-big.test:506
select count(*) = 1 from information_schema.processlist
    where state = "Waiting for table metadata lock" and
          info = "drop table t2";
--#
-- source: t/create-big.test:560
ALTER TABLE t1 ADD COLUMN too_much int;
--#
-- source: t/create-big.test:586
ALTER TABLE t1 ADD COLUMN too_much ENUM('a9999');
--#
-- source: t/create-big.test:605
ALTER TABLE t1 ADD COLUMN too_much SET('a9999');
--#
-- source: t/create-big.test:624
INSERT INTO t1 values ('a0'), ('a1'), ('a2');
--#
-- source: t/create.test:11
drop database if exists mysqltest;
--#
-- source: t/create.test:15
create table t1 (b char(0));
--#
-- source: t/create.test:16
insert into t1 values (""),(null);
--#
-- source: t/create.test:20
create table t1 (b char(0) not null);
--#
-- source: t/create.test:21
create table if not exists t1 (b char(0) not null);
--#
-- source: t/create.test:26
create table t1 (a int not null auto_increment,primary key (a)) engine=heap;
--#
-- source: t/create.test:34
create table t2 engine=heap select * from t1;
--#
-- source: t/create.test:36
create table t2 select auto+1 from t1;
--#
-- source: t/create.test:39
create table t1 (b char(0) not null, index(b));
--#
-- source: t/create.test:41
create table t1 (a int not null,b text) engine=heap;
--#
-- source: t/create.test:45
create table t1 (ordid int(8) not null auto_increment, ord  varchar(50) not null, primary key (ord,ordid)) engine=heap;
--#
-- source: t/create.test:48
create table not_existing_database.test (a int);
--#
-- source: t/create.test:50
create temporary table not_existing_database.test (a int);
--#
-- source: t/create.test:51
create table `a/a` (a int);
--#
-- source: t/create.test:52
show create table `a/a`;
--#
-- source: t/create.test:53
create table t1 like `a/a`;
--#
-- source: t/create.test:54
drop table `a/a`;
--#
-- source: t/create.test:55
drop table `t1`;
--#
-- source: t/create.test:57
create table `aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa` (aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa int);
--#
-- source: t/create.test:59
create table a (`aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa` int);
--#
-- source: t/create.test:65
create table t1 (a int default 100 auto_increment);
--#
-- source: t/create.test:67
create table t1 (a tinyint default 1000);
--#
-- source: t/create.test:69
create table t1 (a varchar(5) default 'abcdef');
--#
-- source: t/create.test:71
create table t1 (a varchar(5) default 'abcde');
--#
-- source: t/create.test:75
alter table t1 alter column a set default 'abcdef';
--#
-- source: t/create.test:82
create table 1ea10 (1a20 int,1e int);
--#
-- source: t/create.test:83
insert into 1ea10 values(1,1);
--#
-- source: t/create.test:85
drop table 1ea10;
--#
-- source: t/create.test:86
create table t1 (`index` int);
--#
-- source: t/create.test:91
create table mysqltest.`$test1` (a$1 int, `$b` int, c$ int);
--#
-- source: t/create.test:92
insert into mysqltest.`$test1` values (1,2,3);
--#
-- source: t/create.test:93
select a$1, `$b`, c$ from mysqltest.`$test1`;
--#
-- source: t/create.test:94
create table mysqltest.test2$ (a int);
--#
-- source: t/create.test:95
drop table mysqltest.test2$;
--#
-- source: t/create.test:99
create table `` (a int);
--#
-- source: t/create.test:101
drop table if exists ``;
--#
-- source: t/create.test:103
create table t1 (`` int);
--#
-- source: t/create.test:105
create table t1 (i int, index `` (i));
--#
-- source: t/create.test:114
lock tables t1 read;
--#
-- source: t/create.test:116
create table t2 (j int);
--#
-- source: t/create.test:118
create temporary table t2 (j int);
--#
-- source: t/create.test:127
create table t1 (a int auto_increment not null primary key, B CHAR(20));
--#
-- source: t/create.test:128
insert into t1 (b) values ("hello"),("my"),("world");
--#
-- source: t/create.test:130
explain select * from t2 where b="world";
--#
-- source: t/create.test:131
select * from t2 where b="world";
--#
-- source: t/create.test:138
create table t1(x varchar(50) );
--#
-- source: t/create.test:139
create table t2 select x from t1 where 1=2;
--#
-- source: t/create.test:141
describe t2;
--#
-- source: t/create.test:143
create table t2 select now() as a , curtime() as b, curdate() as c , 1+1 as d , 1.0 + 1 as e , 33333333333333333 + 3 as f;
--#
-- source: t/create.test:146
create table t2 select CAST("2001-12-29" AS DATE) as d, CAST("20:45:11" AS TIME) as t, CAST("2001-12-29  20:45:11" AS DATETIME) as dt;
--#
-- source: t/create.test:154
create table t1 (a tinyint);
--#
-- source: t/create.test:173
CREATE TABLE t1 (a int not null);
--#
-- source: t/create.test:174
INSERT INTO t1 values (1),(2),(1);
--#
-- source: t/create.test:178
SELECT * from t2;
--#
-- source: t/create.test:180
DROP TABLE IF EXISTS t2;
--#
-- source: t/create.test:186
create table t1 (a int not null, b int, primary key(a), key (b), key (b), key (b), key (b), key (b), key (b), key (b), key (b), key (b), key (b), key (b), key (b), key (b), key (b), key (b), key (b), key (b), key (b), key (b), key (b), key (b), key (b), key (b), key (b), key (b), key (b), key (b), key (b), key (b), key (b), key (b));
--#
-- source: t/create.test:189
create table t1 select if(1,'1','0'), month("2002-08-02");
--#
-- source: t/create.test:191
create table t1 select if('2002'='2002','Y','N');
--#
-- source: t/create.test:198
SET SESSION default_storage_engine="heap";
--#
-- source: t/create.test:199
SELECT @@default_storage_engine;
--#
-- source: t/create.test:204
SET SESSION default_storage_engine="gemini";
--#
-- source: t/create.test:208
SET SESSION default_storage_engine=default;
--#
-- source: t/create.test:215
create table t1 ( k1 varchar(2), k2 int, primary key(k1,k2));
--#
-- source: t/create.test:216
insert into t1 values ("a", 1), ("b", 2);
--#
-- source: t/create.test:218
insert into t1 values ("c", NULL);
--#
-- source: t/create.test:220
insert into t1 values (NULL, 3);
--#
-- source: t/create.test:222
insert into t1 values (NULL, NULL);
--#
-- source: t/create.test:229
create table t1 select x'4132';
--#
-- source: t/create.test:236
create table t1 select 1,2,3;
--#
-- source: t/create.test:237
create table if not exists t1 select 1,2;
--#
-- source: t/create.test:238
create table if not exists t1 select 1,2,3,4;
--#
-- source: t/create.test:239
create table if not exists t1 select 1;
--#
-- source: t/create.test:248
create table t1 (a int not null, b int, primary key (a));
--#
-- source: t/create.test:249
insert into t1 values (1,1);
--#
-- source: t/create.test:250
create table if not exists t1 select 2;
--#
-- source: t/create.test:252
create table if not exists t1 select 3 as 'a',4 as 'b';
--#
-- source: t/create.test:253
show warnings;
--#
-- source: t/create.test:254
show status like "Opened_tables";
--#
-- source: t/create.test:264
create table `t1 `(a int);
--#
-- source: t/create.test:266
create database `db1 `;
--#
-- source: t/create.test:268
create table t1(`a ` int);
--#
-- source: t/create.test:276
create table t1 (a int,);
--#
-- source: t/create.test:278
create table t1 (a int,,b int);
--#
-- source: t/create.test:280
create table t1 (,b int);
--#
-- source: t/create.test:286
create table t1 (a int, key(a));
--#
-- source: t/create.test:287
create table t2 (b int, foreign key(b) references t1(a), key(b));
--#
-- source: t/create.test:288
drop table if exists t2,t1;
--#
-- source: t/create.test:295
create table t1(id int not null, name char(20));
--#
-- source: t/create.test:296
insert into t1 values(10,'mysql'),(20,'monty- the creator');
--#
-- source: t/create.test:297
create table t2(id int not null);
--#
-- source: t/create.test:298
insert into t2 values(10),(20);
--#
-- source: t/create.test:299
create table t3 like t1;
--#
-- source: t/create.test:300
show create table t3;
--#
-- source: t/create.test:303
create table if not exists t3 like t1;
--#
-- source: t/create.test:308
select @@warning_count;
--#
-- source: t/create.test:310
create temporary table t3 like t2;
--#
-- source: t/create.test:317
drop table t2, t3;
--#
-- source: t/create.test:319
create table mysqltest.t3 like t1;
--#
-- source: t/create.test:320
create temporary table t3 like mysqltest.t3;
--#
-- source: t/create.test:323
create table t2 like t3;
--#
-- source: t/create.test:328
create table t3 like mysqltest.t3;
--#
-- source: t/create.test:330
create table non_existing_database.t1 like t1;
--#
-- source: t/create.test:332
create table t3 like non_existing_table;
--#
-- source: t/create.test:334
create temporary table t3 like t1;
--#
-- source: t/create.test:379
create table t1(a int,b int,c int unsigned,d date,e char,f datetime,g time,h blob);
--#
-- source: t/create.test:380
insert into t1(a)values(1);
--#
-- source: t/create.test:381
insert into t1(a,b,c,d,e,f,g,h)
values(2,-2,2,'1825-12-14','a','2003-1-1 3:2:1','4:3:2','binary data');
--#
-- source: t/create.test:384
select a, 
    ifnull(b,cast(-7 as signed)) as b, 
    ifnull(c,cast(7 as unsigned)) as c, 
    ifnull(d,cast('2000-01-01' as date)) as d, 
    ifnull(e,cast('b' as char)) as e,
    ifnull(f,cast('2000-01-01' as datetime)) as f, 
    ifnull(g,cast('5:4:3' as time)) as g,
    ifnull(h,cast('yet another binary data' as binary)) as h,
    addtime(cast('1:0:0' as time),cast('1:0:0' as time)) as dd 
from t1;
--#
-- source: t/create.test:395
create table t2
select
    a, 
    ifnull(b,cast(-7                        as signed))   as b,
    ifnull(c,cast(7                         as unsigned)) as c,
    ifnull(d,cast('2000-01-01'              as date))     as d,
    ifnull(e,cast('b'                       as char))     as e,
    ifnull(f,cast('2000-01-01'              as datetime)) as f,
    ifnull(g,cast('5:4:3'                   as time))     as g,
    ifnull(h,cast('yet another binary data' as binary))   as h,
    addtime(cast('1:0:0' as time),cast('1:0:0' as time))  as dd
from t1;
--#
-- source: t/create.test:407
explain t2;
--#
-- source: t/create.test:411
create table t1 (a tinyint, b smallint, c mediumint, d int, e bigint, f float(3,2), g double(4,3), h decimal(5,4), i year, j date, k timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP, l datetime, m enum('a','b'), n set('a','b'), o char(10));
--#
-- source: t/create.test:412
create table t2 select ifnull(a,a), ifnull(b,b), ifnull(c,c), ifnull(d,d), ifnull(e,e), ifnull(f,f), ifnull(g,g), ifnull(h,h), ifnull(i,i), ifnull(j,j), ifnull(k,k), ifnull(l,l), ifnull(m,m), ifnull(n,n), ifnull(o,o) from t1;
--#
-- source: t/create.test:419
create table t1(str varchar(10) default 'def',strnull varchar(10),intg int default '10',rel double default '3.14');
--#
-- source: t/create.test:420
insert into t1 values ('','',0,0.0);
--#
-- source: t/create.test:430
create table t1(name varchar(10), age smallint default -1);
--#
-- source: t/create.test:432
create table t2(name varchar(10), age smallint default - 1);
--#
-- source: t/create.test:440
create table t1(cenum enum('a'), cset set('b'));
--#
-- source: t/create.test:441
create table t2(cenum enum('a','a'), cset set('b','b'));
--#
-- source: t/create.test:442
create table t3(cenum enum('a','A','a','c','c'), cset set('b','B','b','d','d'));
--#
-- source: t/create.test:451
select database();
--#
-- source: t/create.test:456
create user mysqltest_1;
--#
-- source: t/create.test:459
select database(), user();
--#
-- source: t/create.test:462
drop user mysqltest_1;
--#
-- source: t/create.test:470
create table t1 (a int, index `primary` (a));
--#
-- source: t/create.test:472
create table t1 (a int, index `PRIMARY` (a));
--#
-- source: t/create.test:474
create table t1 (`primary` int, index(`primary`));
--#
-- source: t/create.test:476
create table t2 (`PRIMARY` int, index(`PRIMARY`));
--#
-- source: t/create.test:479
create table t3 (a int);
--#
-- source: t/create.test:481
alter table t3 add index `primary` (a);
--#
-- source: t/create.test:483
alter table t3 add index `PRIMARY` (a);
--#
-- source: t/create.test:485
create table t4 (`primary` int);
--#
-- source: t/create.test:486
alter table t4 add index(`primary`);
--#
-- source: t/create.test:487
show create table t4;
--#
-- source: t/create.test:488
create table t5 (`PRIMARY` int);
--#
-- source: t/create.test:489
alter table t5 add index(`PRIMARY`);
--#
-- source: t/create.test:490
show create table t5;
--#
-- source: t/create.test:492
drop table t1, t2, t3, t4, t5;
--#
-- source: t/create.test:498
CREATE TABLE t1(id varchar(10) NOT NULL PRIMARY KEY, dsc longtext);
--#
-- source: t/create.test:499
INSERT INTO t1 VALUES ('5000000001', NULL),('5000000003', 'Test'),('5000000004', NULL);
--#
-- source: t/create.test:500
CREATE TABLE t2(id varchar(15) NOT NULL, proc varchar(100) NOT NULL, runID varchar(16) NOT NULL, start datetime NOT NULL, PRIMARY KEY  (id,proc,runID,start));
--#
-- source: t/create.test:502
INSERT INTO t2 VALUES ('5000000001', 'proc01', '20031029090650', '2003-10-29 13:38:40'),('5000000001', 'proc02', '20031029090650', '2003-10-29 13:38:51'),('5000000001', 'proc03', '20031029090650', '2003-10-29 13:38:11'),('5000000002', 'proc09', '20031024013310', '2003-10-24 01:33:11'),('5000000002', 'proc09', '20031024153537', '2003-10-24 15:36:04'),('5000000004', 'proc01', '20031024013641', '2003-10-24 01:37:29'),('5000000004', 'proc02', '20031024013641', '2003-10-24 01:37:39');
--#
-- source: t/create.test:504
CREATE TABLE t3  SELECT t1.dsc,COUNT(DISTINCT t2.id) AS countOfRuns  FROM t1 LEFT JOIN t2 ON (t1.id=t2.id) GROUP BY t1.id;
--#
-- source: t/create.test:511
create table t1 (b bool not null default false);
--#
-- source: t/create.test:512
create table t2 (b bool not null default true);
--#
-- source: t/create.test:527
create table t1 select * from t1;
--#
-- source: t/create.test:530
flush tables with read lock;
--#
-- source: t/create.test:538
create table t1(column.name int);
--#
-- source: t/create.test:540
create table t1(test.column.name int);
--#
-- source: t/create.test:542
create table t1(xyz.t1.name int);
--#
-- source: t/create.test:544
create table t1(t1.name int);
--#
-- source: t/create.test:546
create table t2(test.t2.name int);
--#
-- source: t/create.test:551
CREATE TABLE t1 (f1 VARCHAR(255) CHARACTER SET utf8mb3);
--#
-- source: t/create.test:552
CREATE TABLE t2 AS SELECT LEFT(f1,171) AS f2 FROM t1 UNION SELECT LEFT(f1,171) AS f2 FROM t1;
--#
-- source: t/create.test:553
DESC t2;
--#
-- source: t/create.test:560
SELECT * FROM t12913;
--#
-- source: t/create.test:561
DROP TABLE t12913;
--#
-- source: t/create.test:570
create table test.t1 like x;
--#
-- source: t/create.test:572
drop table if exists test.t1;
--#
-- source: t/create.test:580
create view v1 as select 'foo' from dual;
--#
-- source: t/create.test:582
create table t1 like v1;
--#
-- source: t/create.test:589
create database if not exists mysqltest character set latin2;
--#
-- source: t/create.test:590
show create database mysqltest;
--#
-- source: t/create.test:594
create table if not exists t1 (a int);
--#
-- source: t/create.test:610
CREATE TABLE t2 (
  a int(11) default NULL
);
--#
-- source: t/create.test:613
insert into t2 values(111);
--#
-- source: t/create.test:655
create table t1 ( 
  a1 int not null,
  a2 int, a3 int, a4 int, a5 int, a6 int, a7 int, a8 int, a9 int
);
--#
-- source: t/create.test:659
insert into t1 values (1,1,1, 1,1,1, 1,1,1);
--#
-- source: t/create.test:677
create table t1 ( 
  a1 int, a2 int, a3 int, a4 int, a5 int, a6 int, a7 int, a8 int, a9 int
);
--#
-- source: t/create.test:702
create table t1(a set("a,b","c,d") not null);
--#
-- source: t/create.test:715
create table t1 select * from t2;
--#
-- source: t/create.test:721
create table t1 select coalesce(_latin1 'a' collate latin1_swedish_ci,_latin1 'b' collate latin1_bin);
--#
-- source: t/create.test:727
create table if not exists t1 select 1 as a, 2 as b;
--#
-- source: t/create.test:735
create table t1 select 1 as i;
--#
-- source: t/create.test:736
create table if not exists t1 select 1 as i;
--#
-- source: t/create.test:739
create table if not exists t1 select * from t1;
--#
-- source: t/create.test:754
create temporary table t1 (j int);
--#
-- source: t/create.test:771
insert into t1 values (1), (2);
--#
-- source: t/create.test:774
create table t2 select * from t1;
--#
-- source: t/create.test:776
create table if not exists t2 select * from t1;
--#
-- source: t/create.test:804
create temporary table t2 select * from t1;
--#
-- source: t/create.test:805
create temporary table if not exists t2 select * from t1;
--#
-- source: t/create.test:814
create table t1 (upgrade int);
--#
-- source: t/create.test:832
create table t1(a int not null, b int not null, primary key (a, b));
--#
-- source: t/create.test:834
create table t2(a int not null, b int not null, c int not null, primary key (a),
                constraint fk_bug26104 foreign key (b,c) references t1(a));
--#
-- source: t/create.test:845
create table t1(f1 int,f2 int);
--#
-- source: t/create.test:848
create table t2 select sql_big_result f1,count(f2) from t1 group by f1;
--#
-- source: t/create.test:849
show status like 'handler_read%';
--#
-- source: t/create.test:858
CREATE TABLE t1(c1 VARCHAR(33), KEY USING BTREE (c1));
--#
-- source: t/create.test:862
CREATE TABLE t1(c1 VARCHAR(33), KEY (c1) USING BTREE);
--#
-- source: t/create.test:868
CREATE TABLE t1(c1 VARCHAR(33), KEY USING BTREE (c1) USING HASH) ENGINE=MEMORY;
--#
-- source: t/create.test:872
CREATE TABLE t1(c1 VARCHAR(33), KEY USING HASH (c1) USING BTREE) ENGINE=MEMORY;
--#
-- source: t/create.test:880
create user mysqltest_1@'test@test';
--#
-- source: t/create.test:885
CREATE TABLE t1 (a INTEGER AUTO_INCREMENT PRIMARY KEY, b INTEGER NOT NULL);
--#
-- source: t/create.test:886
INSERT IGNORE INTO t1 (b) VALUES (5);
--#
-- source: t/create.test:903
CREATE TABLE t2 (a INT);
--#
-- source: t/create.test:905
INSERT INTO t1 VALUES (1),(2),(3);
--#
-- source: t/create.test:906
INSERT INTO t2 VALUES (1),(2),(3);
--#
-- source: t/create.test:908
CREATE VIEW v1 AS SELECT t1.a FROM t1, t2;
--#
-- source: t/create.test:910
CREATE TABLE v1 AS SELECT * FROM t1;
--#
-- source: t/create.test:921
CREATE TABLE t1 (a int, b int);
--#
-- source: t/create.test:922
insert into t1 values (1,1),(1,2);
--#
-- source: t/create.test:931
CREATE TABLE t2 (a int, b int, primary key (a));
--#
-- source: t/create.test:933
INSERT INTO t2 select * from t1;
--#
-- source: t/create.test:935
TRUNCATE table t2;
--#
-- source: t/create.test:941
CREATE TEMPORARY TABLE t2 (a int, b int, primary key (a)) ENGINE=InnoDB;
--#
-- source: t/create.test:953
CREATE DATABASE aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa;
--#
-- source: t/create.test:955
DROP DATABASE aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa;
--#
-- source: t/create.test:968
USE aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa;
--#
-- source: t/create.test:970
SHOW CREATE DATABASE aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa;
--#
-- source: t/create.test:974
set names utf8mb3;
--#
-- source: t/create.test:998
select TABLE_NAME from information_schema.tables where
table_schema='test' order by TABLE_NAME;
--#
-- source: t/create.test:1001
select COLUMN_NAME from information_schema.columns where
table_schema='test' order by COLUMN_NAME;
--#
-- source: t/create.test:1004
select INDEX_NAME from information_schema.statistics where
table_schema='test' order by INDEX_NAME;
--#
-- source: t/create.test:1007
select TABLE_NAME from information_schema.views where
table_schema='test' order by TABLE_NAME;
--#
-- source: t/create.test:1015
select TRIGGER_NAME from information_schema.triggers where
trigger_schema='test';
--#
-- source: t/create.test:1028
select ROUTINE_NAME from information_schema.routines where
routine_schema='test';
--#
-- source: t/create.test:1057
drop function if exists f1;
--#
-- source: t/create.test:1070
create table t1 as select 1;
--#
-- source: t/create.test:1071
create table t2 as select f1() from t1;
--#
-- source: t/create.test:1073
drop function f1;
--#
-- source: t/create.test:1078
create table t1 like information_schema.processlist;
--#
-- source: t/create.test:1082
create temporary table t1 like information_schema.processlist;
--#
-- source: t/create.test:1088
create table t1 as select * from information_schema.character_sets;
--#
-- source: t/create.test:1109
CREATE TABLE t1(
  c1 INT DEFAULT 12 COMMENT 'column1',
  c2 INT NULL COMMENT 'column2',
  c3 INT NOT NULL COMMENT 'column3',
  c4 VARCHAR(255) CHARACTER SET utf8mb3 NOT NULL DEFAULT 'a',
  c5 VARCHAR(255) COLLATE utf8mb3_unicode_ci NULL DEFAULT 'b',
  c6 VARCHAR(255))
  COLLATE latin1_bin;
--#
-- source: t/create.test:1124
CREATE TABLE t2 AS SELECT * FROM t1;
--#
-- source: t/create.test:1149
DROP TABLE IF EXISTS t3;
--#
-- source: t/create.test:1154
CREATE TABLE t1(c1 TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP, c2 TIMESTAMP NOT NULL DEFAULT '0000-00-00 00:00:00');
--#
-- source: t/create.test:1158
SET sql_mode = 'NO_ZERO_DATE';
--#
-- source: t/create.test:1161
CREATE TABLE t2(c1 TIMESTAMP, c2 TIMESTAMP DEFAULT 0);
--#
-- source: t/create.test:1167
CREATE TABLE t2(c1 TIMESTAMP NULL);
--#
-- source: t/create.test:1171
ALTER TABLE t1 ADD INDEX(c1);
--#
-- source: t/create.test:1175
SET sql_mode = '';
--#
-- source: t/create.test:1200
CREATE TABLE t1(c1 YEAR DEFAULT 2008, c2 YEAR DEFAULT 0);
--#
-- source: t/create.test:1212
ALTER TABLE t1 MODIFY c1 YEAR DEFAULT 0;
--#
-- source: t/create.test:1234
create table `me:i`(id int);
--#
-- source: t/create.test:1235
drop table `me:i`;
--#
-- source: t/create.test:1253
create table t1 (a int) transactional=0;
--#
-- source: t/create.test:1255
create table t2 (a int) page_checksum=1;
--#
-- source: t/create.test:1275
CREATE TABLE B (
  pk INTEGER AUTO_INCREMENT,
  int_key INTEGER NOT NULL,
  PRIMARY KEY (pk),
  KEY (int_key)
);
--#
-- source: t/create.test:1282
INSERT IGNORE INTO B VALUES ('9', '9');
--#
-- source: t/create.test:1292
CREATE TRIGGER f BEFORE INSERT ON t1 FOR EACH ROW 
BEGIN 
  INSERT INTO t1 ( `int` ) VALUES (4 ),( 8 ),( 2 ) ; 
END ;;
--#
-- source: t/create.test:1299
INSERT INTO t1 (pk, int_key) SELECT `pk` , `int_key` FROM B ;
--#
-- source: t/create.test:1303
CREATE TRIGGER f BEFORE INSERT ON t1 FOR EACH ROW 
BEGIN 
  UPDATE A SET `pk`=1 WHERE `pk`=0 ; 
END ;;
--#
-- source: t/create.test:1311
DROP TABLE B;
--#
-- source: t/create.test:1322
CREATE TABLE t1(f1 integer);
--#
-- source: t/create.test:1326
HANDLER t1 OPEN AS A;
--#
-- source: t/create.test:1328
CREATE TABLE t1 SELECT 1 AS f2;
--#
-- source: t/create.test:1334
CREATE TABLE t2(f1 integer);
--#
-- source: t/create.test:1337
CREATE TABLE t1 LIKE t2;
--#
-- source: t/create.test:1347
CREATE TEMPORARY TABLE t1 (a INT);
--#
-- source: t/create.test:1350
CREATE TEMPORARY TABLE t2 (a INT);
--#
-- source: t/create.test:1351
CREATE VIEW t2 AS SELECT 1;
--#
-- source: t/create.test:1353
CREATE TABLE t3 (a INT);
--#
-- source: t/create.test:1354
CREATE TEMPORARY TABLE t3 SELECT 1;
--#
-- source: t/create.test:1356
CREATE TEMPORARY TABLE t4 (a INT);
--#
-- source: t/create.test:1357
CREATE TABLE t4 AS SELECT 1;
--#
-- source: t/create.test:1360
DROP TABLE t1, t3, t4;
--#
-- source: t/create.test:1361
DROP VIEW t2;
--#
-- source: t/create.test:1368
CREATE TEMPORARY TABLE t2 (ID INT);
--#
-- source: t/create.test:1372
CREATE TEMPORARY TABLE t1 (ID INT);
--#
-- source: t/create.test:1373
CREATE TABLE IF NOT EXISTS t1 (ID INT);
--#
-- source: t/create.test:1385
CREATE TABLE IF NOT EXISTS t1 SELECT * FROM t2;
--#
-- source: t/create.test:1395
CREATE TABLE t1 SELECT * FROM t2;
--#
-- source: t/create.test:1417
create table t1 (dt datetime default '2008-02-31 00:00:00');
--#
-- source: t/create.test:1418
set @old_mode= @@sql_mode;
--#
-- source: t/create.test:1419
set @@sql_mode='ALLOW_INVALID_DATES';
--#
-- source: t/create.test:1422
set @@sql_mode= @old_mode;
--#
-- source: t/create.test:1426
create table t2 like t1;
--#
-- source: t/create.test:1441
CREATE TABLE t2 (id int);
--#
-- source: t/create.test:1443
INSERT INTO t2 VALUES (2), (2);
--#
-- source: t/create.test:1445
CREATE VIEW v1 AS SELECT id FROM t2;
--#
-- source: t/create.test:1447
SHOW CREATE TABLE v1;
--#
-- source: t/create.test:1452
CREATE TEMPORARY TABLE tt1 AS SELECT id FROM t2;
--#
-- source: t/create.test:1455
SELECT * FROM tt1;
--#
-- source: t/create.test:1502
create view v1 as select a from t1;
--#
-- source: t/create.test:1507
select * from v1;
--#
-- source: t/create.test:1522
create temporary table if not exists t1 select 2 as a;
--#
-- source: t/create.test:1525
create temporary table if not exists t1 select 3 as a;
--#
-- source: t/create.test:1534
create table t2 (a int unique);
--#
-- source: t/create.test:1535
create view t1 as select a from t2;
--#
-- source: t/create.test:1536
insert into t1 (a) values (1);
--#
-- source: t/create.test:1560
drop view t1;
--#
-- source: t/create.test:1561
create view t1 as select a + 5 as a from t2;
--#
-- source: t/create.test:1565
update t1 set a=3 where a=2;
--#
-- source: t/create.test:1592
create view t1 as select 1 as a;
--#
-- source: t/create.test:1649
set @@session.sql_mode=default;
--#
-- source: t/create_if_not_exists.test:15
CREATE PROCEDURE sp1() BEGIN END;
--#
-- source: t/create_if_not_exists.test:27
CREATE FUNCTION sf1() RETURNS INT DETERMINISTIC return 0;
--#
-- source: t/create_if_not_exists.test:28
DROP FUNCTION sf1;
--#
-- source: t/create_if_not_exists.test:31
DROP FUNCTION abs;
--#
-- source: t/create_if_not_exists.test:36
DROP FUNCTION metaphon;
--#
-- source: t/create_if_not_exists.test:37
DROP FUNCTION test.metaphon;
--#
-- source: t/create_if_not_exists.test:79
CREATE TRIGGER trg1 BEFORE INSERT ON t1 FOR EACH ROW BEGIN END;
--#
-- source: t/create_if_not_exists.test:98
CREATE VIEW v1 (v1_a) AS SELECT a FROM t1;
--#
-- source: t/create_if_not_exists.test:105
CREATE OR REPLACE VIEW IF NOT EXISTS v1 (t2_b) AS SELECT b FROM t2;
--#
-- source: t/create_if_not_exists.test:109
ALTER VIEW IF NOT EXISTS v1 (t2_b) AS SELECT b FROM t2;
--#
-- source: t/create_if_not_exists.test:113
CREATE VIEW t1 AS SELECT b from t2;
--#
-- source: t/create_if_not_exists.test:117
CREATE TABLE v1 (c INT);
--#
-- source: t/create_if_not_exists.test:121
CREATE VIEW v1 AS SELECT * FROM invalid_table_name;
--#
-- source: t/create_if_not_exists.test:123
CREATE VIEW v1 AS SELECT invalid_column_name FROM t1;
--#
-- source: t/create_myisam.test:13
create table t1 (i int) engine=myisam max_rows=100000000000;
--#
-- source: t/create_myisam.test:17
alter table t1 max_rows=100000000000;
--#
-- source: t/create_myisam.test:27
CREATE TABLE t3(c1 DATETIME NOT NULL) ENGINE=MYISAM;
--#
-- source: t/create_myisam.test:28
INSERT INTO t3 VALUES (0);
--#
-- source: t/create_myisam.test:31
SET sql_mode = TRADITIONAL;
--#
-- source: t/create_myisam.test:35
ALTER TABLE t3 ADD INDEX(c1);
--#
-- source: t/create_not_windows.test:13
drop table if exists `about:text`;
--#
-- source: t/create_not_windows.test:15
create table `about:text` ( 
_id int not null auto_increment,
`about:text` varchar(255) not null default '',
primary key (_id)
);
--#
-- source: t/create_not_windows.test:24
show create table `about:text`;
--#
-- source: t/create_not_windows.test:25
drop table `about:text`;
--#
-- source: t/create_ps_protocol.test:15
CREATE TABLE t2 SELECT SQL_BIG_RESULT f1, COUNT(f2) FROM t1 GROUP BY f1;
--#
-- source: t/create_ps_protocol.test:16
SHOW STATUS LIKE 'handler_read%';
--#
-- source: t/create_select_atomic.test:99
CREATE TABLE t0 (f1 INT PRIMARY KEY);
--#
-- source: t/create_select_atomic.test:100
INSERT INTO t0 VALUES (1),(2),(3),(4);
--#
-- source: t/create_select_atomic.test:111
CREATE TABLE t1 AS SELECT * FROM t0;
--#
-- source: t/create_select_foreign_key.test:66
SET @saved_sql_log_bin = @@SESSION.sql_log_bin;
--#
-- source: t/create_select_foreign_key.test:84
SHOW CREATE TABLE myisam_table1;
--#
-- source: t/create_select_foreign_key.test:87
SHOW CREATE TABLE myisam_table2;
--#
-- source: t/create_select_foreign_key.test:89
DROP TABLE myisam_table1;
--#
-- source: t/create_select_foreign_key.test:90
DROP TABLE myisam_table2;
--#
-- source: t/create_select_foreign_key.test:96
SET sql_log_bin = OFF;
--#
-- source: t/create_select_foreign_key.test:102
CREATE TABLE innodb_table2 as SELECT m, 4 FROM innodb_table1;
--#
-- source: t/create_select_foreign_key.test:103
SHOW CREATE TABLE innodb_table1;
--#
-- source: t/create_select_foreign_key.test:104
SHOW CREATE TABLE innodb_table2;
--#
-- source: t/create_select_foreign_key.test:105
DROP TABLE innodb_table1;
--#
-- source: t/create_select_foreign_key.test:106
DROP TABLE innodb_table2;
--#
-- source: t/create_select_foreign_key.test:112
SET sql_log_bin = ON;
--#
-- source: t/create_select_foreign_key.test:113
SET @@SESSION.binlog_format=STATEMENT;
--#
-- source: t/create_select_foreign_key.test:126
SET @@SESSION.binlog_format=MIXED;
--#
-- source: t/create_select_foreign_key.test:158
CREATE TABLE parent (f1 INT PRIMARY KEY);
--#
-- source: t/create_select_foreign_key.test:159
CREATE TABLE child (f1 INT PRIMARY KEY, f2 INT,
                    FOREIGN KEY (f2) REFERENCES parent(f1));
--#
-- source: t/create_select_foreign_key.test:161
INSERT INTO parent VALUES (1), (2);
--#
-- source: t/create_select_foreign_key.test:162
INSERT Into child VALUES (1,1);
--#
-- source: t/create_select_foreign_key.test:163
SET foreign_key_checks=OFF;
--#
-- source: t/create_select_foreign_key.test:164
INSERT Into child VALUES (3,3);
--#
-- source: t/create_select_foreign_key.test:165
SET foreign_key_checks=ON;
--#
-- source: t/create_select_foreign_key.test:179
DELETE FROM t0 WHERE f1 = 1;
--#
-- source: t/create_select_foreign_key.test:187
INSERT INTO self_referencing_table VALUES (2,1), (3, NULL), (4,3);
--#
-- source: t/create_select_foreign_key.test:190
DELETE FROM self_referencing_table WHERE pk=1;
--#
-- source: t/create_select_foreign_key.test:191
SELECT pk, fk FROM self_referencing_table ORDER BY pk;
--#
-- source: t/create_select_foreign_key.test:193
DELETE FROM self_referencing_table WHERE pk=3;
--#
-- source: t/create_select_foreign_key.test:194
DELETE FROM self_referencing_table WHERE pk=4;
--#
-- source: t/create_select_foreign_key.test:199
DROP TABLE self_referencing_table;
--#
-- source: t/create_select_foreign_key.test:200
SET sql_log_bin = @saved_sql_log_bin;
--#
-- source: t/create_select_tmp.test:15
CREATE TABLE t1 ( a int );
--#
-- source: t/create_select_tmp.test:16
INSERT INTO t1 VALUES (1),(2),(1);
--#
-- source: t/create_w_max_indexes_64.test:12
create table t1 (
  c1 int, c2 int, c3 int, c4 int, c5 int, c6 int, c7 int, c8 int,
  c9 int, c10 int, c11 int, c12 int, c13 int, c14 int, c15 int, c16 int,

 key a001_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a002_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a003_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a004_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a005_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a006_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a007_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a008_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a009_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),

 key a010_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a011_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a012_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a013_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a014_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a015_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a016_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a017_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a018_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a019_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),

 key a020_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a021_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a022_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a023_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a024_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a025_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a026_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a027_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a028_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a029_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),

 key a030_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a031_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a032_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a033_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a034_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a035_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a036_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a037_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a038_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a039_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),

 key a040_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a041_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a042_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a043_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a044_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a045_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a046_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a047_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a048_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a049_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),

 key a050_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a051_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a052_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a053_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a054_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a055_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a056_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a057_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a058_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a059_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),

 key a060_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a061_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a062_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a063_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a064_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16)
);
--#
-- source: t/create_w_max_indexes_64.test:160
create table t1 (c1 int, c2 int, c3 int, c4 int, c5 int, c6 int, c7 int, 
c8 int, c9 int, c10 int, c11 int, c12 int, c13 int, c14 int, c15 int, c16 int);
--#
-- source: t/create_w_max_indexes_64.test:163
alter table t1

 add key a001_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a002_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a003_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a004_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a005_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a006_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a007_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a008_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a009_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),

 add key a010_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a011_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a012_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a013_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a014_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a015_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a016_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a017_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a018_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a019_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),

 add key a020_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a021_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a022_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a023_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a024_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a025_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a026_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a027_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a028_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a029_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),

 add key a030_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a031_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a032_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a033_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a034_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a035_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a036_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a037_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a038_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a039_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),

 add key a040_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a041_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a042_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a043_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a044_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a045_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a046_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a047_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a048_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a049_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),

 add key a050_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a051_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a052_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a053_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a054_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a055_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a056_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a057_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a058_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a059_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),

 add key a060_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a061_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a062_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a063_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 add key a064_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16);
--#
-- source: t/create_w_max_indexes_64.test:309
alter table t1 add key 
 a065_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16);
--#
-- source: t/create_w_max_indexes_64.test:317
create table t1 (c1 int, c2 int, c3 int, c4 int, c5 int, c6 int, c7 int, 
c8 int, c9 int, c10 int, c11 int, c12 int, c13 int, c14 int, c15 int, 
c16 int, c17 int);
--#
-- source: t/create_w_max_indexes_64.test:323
alter table t1 add key i1 (
 c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16, c17);
--#
-- source: t/create_w_max_indexes_64.test:328
alter table t1 add key 
 a001_long_123456789_123456789_123456789_123456789_123456789_12345 (c1);
--#
-- source: t/csv.test:11
drop table if exists t1,t2,t3,t4;
--#
-- source: t/csv.test:14
CREATE TABLE t1 (
  Period smallint(4) unsigned zerofill DEFAULT '0000' NOT NULL,
  Varor_period smallint(4) unsigned DEFAULT '0' NOT NULL
) ENGINE = CSV;
--#
-- source: t/csv.test:21
select period from t1;
--#
-- source: t/csv.test:29
CREATE TABLE t2 (
  auto int not null,
  fld1 int(6) unsigned zerofill DEFAULT '000000' NOT NULL,
  companynr tinyint(2) unsigned zerofill DEFAULT '00' NOT NULL,
  fld3 char(30) DEFAULT '' NOT NULL,
  fld4 char(35) DEFAULT '' NOT NULL,
  fld5 char(35) DEFAULT '' NOT NULL,
  fld6 char(4) DEFAULT '' NOT NULL
) ENGINE = CSV;
--#
-- source: t/csv.test:1249
select t2.fld3 from t2 where companynr = 58 and fld3 like "%imaginable%";
--#
-- source: t/csv.test:1250
select fld3 from t2 where fld3 like "%cultivation" ;
--#
-- source: t/csv.test:1256
select t2.fld3,companynr from t2 where companynr = 57+1 order by fld3;
--#
-- source: t/csv.test:1257
select fld3,companynr from t2 where companynr = 58 order by fld3;
--#
-- source: t/csv.test:1259
select fld3 from t2 order by fld3 desc limit 10;
--#
-- source: t/csv.test:1260
select fld3 from t2 order by fld3 desc limit 5;
--#
-- source: t/csv.test:1261
select fld3 from t2 order by fld3 desc limit 5,5;
--#
-- source: t/csv.test:1267
UPDATE t2 SET fld3="foo" WHERE fld3="b%";
--#
-- source: t/csv.test:1268
select fld3 from t2;
--#
-- source: t/csv.test:1275
UPDATE t2 SET fld3="bar" WHERE fld3="s%";
--#
-- source: t/csv.test:1282
DELETE FROM t2 WHERE fld3="r%";
--#
-- source: t/csv.test:1283
SELECT fld3 FROM t2;
--#
-- source: t/csv.test:1289
DELETE FROM t2 WHERE fld3="d%" ORDER BY RAND();
--#
-- source: t/csv.test:1297
ALTER TABLE t2 RENAME t1;
--#
-- source: t/csv.test:1321
DROP TABLE IF EXISTS bug13894;
--#
-- source: t/csv.test:1324
CREATE TABLE bug13894 ( val integer not null ) ENGINE = CSV;
--#
-- source: t/csv.test:1325
INSERT INTO bug13894 VALUES (5);
--#
-- source: t/csv.test:1326
INSERT INTO bug13894 VALUES (10);
--#
-- source: t/csv.test:1327
INSERT INTO bug13894 VALUES (11);
--#
-- source: t/csv.test:1329
SELECT * FROM bug13894;
--#
-- source: t/csv.test:1330
UPDATE  bug13894 SET val=6 WHERE val=10;
--#
-- source: t/csv.test:1332
DROP TABLE bug13894;
--#
-- source: t/csv.test:1339
DROP TABLE IF EXISTS bug14672;
--#
-- source: t/csv.test:1342
CREATE TABLE bug14672 (c1 integer not null) engine = CSV;
--#
-- source: t/csv.test:1343
INSERT INTO bug14672 VALUES (1), (2), (3);
--#
-- source: t/csv.test:1344
SELECT * FROM bug14672;
--#
-- source: t/csv.test:1345
DELETE FROM bug14672 WHERE c1 = 2;
--#
-- source: t/csv.test:1347
INSERT INTO bug14672 VALUES (4);
--#
-- source: t/csv.test:1349
INSERT INTO bug14672 VALUES (5);
--#
-- source: t/csv.test:1351
DROP TABLE bug14672;
--#
-- source: t/csv.test:1359
CREATE TABLE test_concurrent_insert ( val integer not null ) ENGINE = CSV;
--#
-- source: t/csv.test:1366
LOCK TABLES test_concurrent_insert READ LOCAL;
--#
-- source: t/csv.test:1370
INSERT INTO test_concurrent_insert VALUES (1);
--#
-- source: t/csv.test:1371
SELECT * FROM test_concurrent_insert;
--#
-- source: t/csv.test:1381
LOCK TABLES test_concurrent_insert WRITE;
--#
-- source: t/csv.test:1382
INSERT INTO test_concurrent_insert VALUES (2);
--#
-- source: t/csv.test:1387
DROP TABLE test_concurrent_insert;
--#
-- source: t/csv.test:1398
CREATE TABLE test_repair_table ( val integer not null ) ENGINE = CSV;
--#
-- source: t/csv.test:1400
CHECK TABLE test_repair_table;
--#
-- source: t/csv.test:1401
REPAIR TABLE test_repair_table;
--#
-- source: t/csv.test:1403
DROP TABLE test_repair_table;
--#
-- source: t/csv.test:1410
CREATE TABLE test_repair_table2 ( val integer not null ) ENGINE = CSV;
--#
-- source: t/csv.test:1418
SELECT * from test_repair_table2;
--#
-- source: t/csv.test:1424
CHECK TABLE test_repair_table2;
--#
-- source: t/csv.test:1425
DROP TABLE test_repair_table2;
--#
-- source: t/csv.test:1429
CREATE TABLE test_repair_table3 ( val integer not null ) ENGINE = CSV;
--#
-- source: t/csv.test:1436
CHECK TABLE test_repair_table3;
--#
-- source: t/csv.test:1437
REPAIR TABLE test_repair_table3;
--#
-- source: t/csv.test:1438
SELECT * FROM test_repair_table3;
--#
-- source: t/csv.test:1439
DROP TABLE test_repair_table3;
--#
-- source: t/csv.test:1443
CREATE TABLE test_repair_table4 (
  num int not null,
  magic_no int(4) unsigned zerofill DEFAULT '0000' NOT NULL,
  company_name char(30) DEFAULT '' NOT NULL,
  founded char(4) DEFAULT '' NOT NULL
) ENGINE = CSV;
--#
-- source: t/csv.test:1452
SELECT * FROM test_repair_table4;
--#
-- source: t/csv.test:1455
CHECK TABLE test_repair_table4;
--#
-- source: t/csv.test:1457
INSERT INTO test_repair_table4 VALUES (2,101,'SAP','1972');
--#
-- source: t/csv.test:1458
INSERT INTO test_repair_table4 VALUES (1,101,'Microsoft','1978');
--#
-- source: t/csv.test:1459
INSERT INTO test_repair_table4 VALUES (2,101,'MySQL','1995');
--#
-- source: t/csv.test:1464
REPAIR TABLE test_repair_table4;
--#
-- source: t/csv.test:1471
DROP TABLE test_repair_table4;
--#
-- source: t/csv.test:1475
CREATE TABLE test_repair_table5 (
  num int not null,
  magic_no int(4) unsigned zerofill DEFAULT '0000' NOT NULL,
  company_name char(30) DEFAULT '' NOT NULL,
  founded char(4) DEFAULT '' NOT NULL
) ENGINE = CSV;
--#
-- source: t/csv.test:1488
CHECK TABLE test_repair_table5;
--#
-- source: t/csv.test:1489
REPAIR TABLE test_repair_table5;
--#
-- source: t/csv.test:1490
SELECT * FROM test_repair_table5;
--#
-- source: t/csv.test:1491
INSERT INTO test_repair_table5 VALUES (1, 102, "CORRECT", 1876);
--#
-- source: t/csv.test:1499
FLUSH TABLES;
--#
-- source: t/csv.test:1504
INSERT INTO test_repair_table5 VALUES (1, 102, "CORRECT2", 1876);
--#
-- source: t/csv.test:1517
DROP TABLE test_repair_table5;
--#
-- source: t/csv.test:1523
create table t1 (a int not null) engine=csv;
--#
-- source: t/csv.test:1524
insert t1 values (1);
--#
-- source: t/csv.test:1529
insert t1 values (1),(2);
--#
-- source: t/csv.test:1532
insert t1 values (1),(2),(3);
--#
-- source: t/csv.test:1536
insert t1 values (1),(2),(3),(4);
--#
-- source: t/csv.test:1538
select count(*) from t1;
--#
-- source: t/csv.test:1541
insert t1 values (1),(2),(3),(4),(5);
--#
-- source: t/csv.test:1551
create table t1 (v varchar(32) not null) engine=csv;
--#
-- source: t/csv.test:1555
alter table t1 change v v2 varchar(32) not null;
--#
-- source: t/csv.test:1558
alter table t1 change v2 v varchar(64) not null;
--#
-- source: t/csv.test:1563
alter table t1 add i int not null first;
--#
-- source: t/csv.test:1565
update t1 set i=3 where v = 'abc';
--#
-- source: t/csv.test:1567
alter table t1 change i i bigint not null;
--#
-- source: t/csv.test:1569
select * from t1 where i between 2 and 4 and v in ('def','3r4f','abc');
--#
-- source: t/csv.test:1584
create table bug15205 (val int(11) not null) engine=csv;
--#
-- source: t/csv.test:1585
create table bug15205_2 (val int(11) not null) engine=csv;
--#
-- source: t/csv.test:1590
select * from bug15205;
--#
-- source: t/csv.test:1591
select * from bug15205_2;
--#
-- source: t/csv.test:1596
drop table bug15205;
--#
-- source: t/csv.test:1597
drop table bug15205_2;
--#
-- source: t/csv.test:1604
create table t1 (
  c varchar(1) not null,
  name varchar(64) not null
) character set latin1 engine=csv;
--#
-- source: t/csv.test:1608
insert into t1 values (0xC0,'LATIN CAPITAL LETTER A WITH GRAVE');
--#
-- source: t/csv.test:1609
insert into t1 values (0xE0,'LATIN SMALL LETTER A WITH GRAVE');
--#
-- source: t/csv.test:1610
insert into t1 values (0xEE,'LATIN SMALL LETTER I WITH CIRCUMFLEX');
--#
-- source: t/csv.test:1611
insert into t1 values (0xFE,'LATIN SMALL LETTER THORN');
--#
-- source: t/csv.test:1612
insert into t1 values (0xF7,'DIVISION SIGN');
--#
-- source: t/csv.test:1613
insert into t1 values (0xFF,'LATIN SMALL LETTER Y WITH DIAERESIS');
--#
-- source: t/csv.test:1614
select hex(c), c, name from t1 order by 1;
--#
-- source: t/csv.test:1624
create table bug22080_1 (id int not null,string varchar(64) not null) Engine=CSV;
--#
-- source: t/csv.test:1625
create table bug22080_2 (id int not null,string varchar(64) not null) Engine=CSV;
--#
-- source: t/csv.test:1626
create table bug22080_3 (id int not null,string varchar(64) not null) Engine=CSV;
--#
-- source: t/csv.test:1627
insert into bug22080_1 values(1,'string');
--#
-- source: t/csv.test:1628
insert into bug22080_1 values(2,'string');
--#
-- source: t/csv.test:1629
insert into bug22080_1 values(3,'string');
--#
-- source: t/csv.test:1647
check table bug22080_2;
--#
-- source: t/csv.test:1649
check table bug22080_3;
--#
-- source: t/csv.test:1656
create table float_test (id float not null,string varchar(64) not null) Engine=CSV;
--#
-- source: t/csv.test:1657
insert into float_test values(1.0,'string');
--#
-- source: t/csv.test:1658
insert into float_test values(2.23,'serg.g');
--#
-- source: t/csv.test:1659
insert into float_test values(0.03,'string');
--#
-- source: t/csv.test:1660
insert into float_test values(0.19,'string');
--#
-- source: t/csv.test:1661
insert into float_test values(.67,'string');
--#
-- source: t/csv.test:1662
insert into float_test values(9.67,'string');
--#
-- source: t/csv.test:1663
select * from float_test;
--#
-- source: t/csv.test:1665
drop table float_test;
--#
-- source: t/csv.test:1670
create table t1(a blob not null, b int not null) engine=csv;
--#
-- source: t/csv.test:1671
insert into t1 values('a', 1);
--#
-- source: t/csv.test:1673
update t1 set b=2;
--#
-- source: t/csv.test:1680
create table t1(a int not null) engine=csv;
--#
-- source: t/csv.test:1681
insert into t1 values(-1), (-123.34), (2), (-23);
--#
-- source: t/csv.test:1686
create table t1(a int not null, b int not null) engine=csv;
--#
-- source: t/csv.test:1695
repair table t1;
--#
-- source: t/csv.test:1705
insert into t1 values (0), (1), (2);
--#
-- source: t/csv.test:1706
delete from t1 limit 2;
--#
-- source: t/csv.test:1718
create table t1(a datetime not null) engine=csv;
--#
-- source: t/csv.test:1722
create table t1(a set('foo','bar') not null) engine=csv;
--#
-- source: t/csv.test:1726
create table t1(a varchar(32) not null) engine=csv;
--#
-- source: t/csv.test:1734
create table t1(a blob not null) engine=csv;
--#
-- source: t/csv.test:1738
create table t1(a bit(1) not null) engine=csv;
--#
-- source: t/csv.test:1740
select BIN(a) from t1;
--#
-- source: t/csv.test:1744
create table t1(a enum('foo','bar') default null) engine=csv;
--#
-- source: t/csv.test:1746
create table t1(a enum('foo','bar') default 'foo') engine=csv;
--#
-- source: t/csv.test:1748
create table t1(a enum('foo','bar') default 'foo' not null) engine=csv;
--#
-- source: t/csv.test:1758
CREATE TABLE t1(a INT) ENGINE=CSV;
--#
-- source: t/csv.test:1764
create table t1 (c1 tinyblob not null) engine=csv;
--#
-- source: t/csv.test:1765
insert into t1 values("This");
--#
-- source: t/csv.test:1767
update t1 set c1="That" where c1="This";
--#
-- source: t/csv.test:1793
CREATE TABLE t1 (e enum('foo','bar') NOT NULL) ENGINE = CSV;
--#
-- source: t/csv.test:1796
INSERT IGNORE INTO t1 VALUES(0);
--#
-- source: t/csv.test:1797
INSERT IGNORE INTO t1 VALUES(3);
--#
-- source: t/csv.test:1798
INSERT IGNORE INTO t1 VALUES(-1);
--#
-- source: t/csv.test:1815
CREATE TABLE t1(c1 INT NOT NULL, c2 VARCHAR(50) NOT NULL) ENGINE=csv;
--#
-- source: t/csv.test:1888
CREATE TABLE t(j JSON NOT NULL) ENGINE = CSV;
--#
-- source: t/csv.test:1889
INSERT INTO t VALUES ('{"a": 1, "b": 2}');
--#
-- source: t/csv_alter_table.test:22
CREATE TABLE t1 (a int NOT NULL) ENGINE = CSV;
--#
-- source: t/csv_alter_table.test:23
ALTER TABLE t1 ADD COLUMN b CHAR(5) NOT NULL;
--#
-- source: t/csv_alter_table.test:24
DESC t1;
--#
-- source: t/csv_alter_table.test:25
ALTER TABLE t1 DROP COLUMN b;
--#
-- source: t/csv_alter_table.test:27
ALTER TABLE t1 MODIFY a BIGINT NOT NULL;
--#
-- source: t/csv_alter_table.test:29
ALTER TABLE t1 CHANGE a a INT NOT NULL;
--#
-- source: t/csv_alter_table.test:45
ALTER TABLE t1 ADD COLUMN b CHAR(5);
--#
-- source: t/csv_alter_table.test:48
ALTER TABLE t1 MODIFY a BIGINT;
--#
-- source: t/csv_alter_table.test:51
ALTER TABLE t1 CHANGE a a INT;
--#
-- source: t/csv_myisam.test:14
CREATE TABLE `bug21328` (
  `col1` int(11) NOT NULL,
  `col2` int(11) NOT NULL,
  `col3` int(11) NOT NULL
) ENGINE=CSV;
--#
-- source: t/csv_myisam.test:19
insert into bug21328 values (1,0,0);
--#
-- source: t/csv_myisam.test:20
alter table bug21328 engine=myisam;
--#
-- source: t/csv_myisam.test:21
drop table bug21328;
--#
-- source: t/csv_not_null.test:25
CREATE TABLE t1 (a int) ENGINE = CSV;
--#
-- source: t/csv_not_null.test:32
CREATE TABLE t2 (a int NOT NULL, b char(20)) ENGINE = CSV;
--#
-- source: t/csv_not_null.test:46
CREATE TABLE t1 (a int NOT NULL, b blob NOT NULL, c CHAR(20) NOT NULL, 
d VARCHAR(20) NOT NULL, e enum('foo','bar') NOT NULL,f DATE NOT NULL) 
ENGINE = CSV;
--#
-- source: t/csv_not_null.test:61
INSERT INTO t1 VALUES(0,'abc','def','ghi','bar','1999-12-31');
--#
-- source: t/csv_not_null.test:65
INSERT INTO t1 VALUES(NULL,'ab','a','b','foo','2007-01-01');
--#
-- source: t/csv_not_null.test:83
CREATE TABLE t1 (a int NOT NULL, b char(10) NOT NULL) ENGINE = CSV;
--#
-- source: t/csv_not_null.test:89
UPDATE t1 set b = 'new_value' where a = 0;
--#
-- source: t/csv_not_null.test:92
UPDATE t1 set b = NULL where b = 'new_value';
--#
-- source: t/ctype_ascii.test:5
set names ascii;
--#
-- source: t/ctype_ascii.test:6
select 'e'='`';
--#
-- source: t/ctype_ascii.test:7
select 'y'='~';
--#
-- source: t/ctype_ascii.test:8
create table t1 (a char(1) character set ascii);
--#
-- source: t/ctype_ascii.test:9
insert into t1 (a) values (' '), ('a'), ('b'), ('c'), ('d'), ('e'), ('f'), ('g'), ('h'), ('i'), ('j'), ('k'), ('l'), ('m'), ('n'), ('o'), ('p'), ('q'), ('r'), ('s'), ('t'), ('u'), ('v'), ('w'), ('x'), ('y'), ('z'), ('A'), ('B'), ('C'), ('D'), ('E'), ('F'), ('G'), ('H'), ('I'), ('J'), ('K'), ('L'), ('M'), ('N'), ('O'), ('P'), ('Q'), ('R'), ('S'), ('T'), ('U'), ('V'), ('W'), ('X'), ('Y'), ('Z'), ('!'), ('@'), ('#'), ('$'), ('%'), ('^'), ('&'), ('*'), ('('), (')'), ('_'), ('+'), ('`'), ('~'), ('1'), ('2'), ('3'), ('4'), ('5'), ('6'), ('7'), ('8'), ('9'), ('0'), ('['), (']'), ('\\'), ('|'), ('}'), ('{'), ('"'), (':'), (''''), (';'), ('/'), ('.'), (','), ('?'), ('>'), ('<'), ('\n'), ('\t'), ('\a'), ('\f'), ('\v');
--#
-- source: t/ctype_ascii.test:22
SET NAMES ascii;
--#
-- source: t/ctype_ascii.test:29
CREATE TABLE t1 (v VARCHAR(10) CHARACTER SET ASCII);
--#
-- source: t/ctype_ascii.test:32
INSERT INTO t1 VALUES(0xe5);
--#
-- source: t/ctype_ascii.test:33
SELECT HEX(v) FROM t1;
--#
-- source: t/ctype_big5.test:13
SET @test_character_set= 'big5';
--#
-- source: t/ctype_big5.test:14
SET @test_collation= 'big5_chinese_ci';
--#
-- source: t/ctype_big5.test:17
SET NAMES big5;
--#
-- source: t/ctype_big5.test:20
SET collation_connection='big5_chinese_ci';
--#
-- source: t/ctype_big5.test:26
SET collation_connection='big5_bin';
--#
-- source: t/ctype_big5.test:36
CREATE TABLE t1 (a text) character set big5;
--#
-- source: t/ctype_big5.test:44
CREATE TABLE t1 (a CHAR(50) CHARACTER SET big5 NOT NULL, FULLTEXT(a));
--#
-- source: t/ctype_big5.test:45
INSERT INTO t1 VALUES(0xA741ADCCA66EB6DC20A7DAADCCABDCA66E);
--#
-- source: t/ctype_big5.test:52
set names big5;
--#
-- source: t/ctype_big5.test:53
create table t1 (a char character set big5);
--#
-- source: t/ctype_big5.test:54
insert into t1 values (0xF9D6),(0xF9D7),(0xF9D8),(0xF9D9);
--#
-- source: t/ctype_big5.test:55
insert into t1 values (0xF9DA),(0xF9DB),(0xF9DC);
--#
-- source: t/ctype_big5.test:81
create table t1 (a blob);
--#
-- source: t/ctype_big5.test:82
insert into t1 values (0xEE00);
--#
-- source: t/ctype_big5.test:109
SET collation_connection=big5_chinese_ci;
--#
-- source: t/ctype_big5.test:110
CREATE TABLE t1 (b VARCHAR(2));
--#
-- source: t/ctype_big5.test:111
INSERT INTO t1 VALUES ('0'),('1'),('2'),('3'),('4'),('5'),('6'),('7');
--#
-- source: t/ctype_big5.test:112
INSERT INTO t1 VALUES ('8'),('9'),('A'),('B'),('C'),('D'),('E'),('F');
--#
-- source: t/ctype_big5.test:116
CREATE TEMPORARY TABLE head AS SELECT concat(b1.b, b2.b) AS head FROM t1 b1, t1 b2;
--#
-- source: t/ctype_big5.test:117
CREATE TEMPORARY TABLE tail AS SELECT concat(b1.b, b2.b) AS tail FROM t1 b1, t1 b2;
--#
-- source: t/ctype_big5.test:123
CREATE TABLE t1 AS
SELECT concat(head, tail) AS code, ' ' AS a
FROM head, tail
WHERE (head BETWEEN '80' AND 'FF') AND (tail BETWEEN '20' AND 'FF')
ORDER BY head, tail;
--#
-- source: t/ctype_big5.test:136
SET @@session.max_error_count = 64;
--#
-- source: t/ctype_big5.test:137
UPDATE IGNORE t1 SET a=unhex(code) ORDER BY code;
--#
-- source: t/ctype_big5.test:138
SET @@session.max_error_count = DEFAULT;
--#
-- source: t/ctype_big5.test:139
SELECT COUNT(*) FROM t1 WHERE a<>'';
--#
-- source: t/ctype_big5.test:143
SELECT code, hex(a), hex(upper(a)), hex(lower(a))
FROM t1
WHERE hex(a)<>hex(upper(a)) OR hex(a)<>hex(lower(a));
--#
-- source: t/ctype_big5.test:151
SELECT code, HEX(a) FROM t1
WHERE HEX(CAST(LOWER(a) AS CHAR CHARACTER SET utf8mb3)) <>
      HEX(LOWER(CAST(a AS CHAR CHARACTER SET utf8mb3))) ORDER BY code;
--#
-- source: t/ctype_big5.test:158
SELECT code, HEX(a) FROM t1
WHERE HEX(CAST(UPPER(a) AS CHAR CHARACTER SET utf8mb3)) <>
      HEX(UPPER(CAST(a AS CHAR CHARACTER SET utf8mb3))) ORDER BY code;
--#
-- source: t/ctype_big5.test:180
set collation_connection=big5_bin;
--#
-- source: t/ctype_binary.test:3
set names binary;
--#
-- source: t/ctype_binary.test:24
SET NAMES binary;
--#
-- source: t/ctype_binary_myisam.test:16
SELECT @@collation_connection;
--#
-- source: t/ctype_binary_myisam.test:19
CREATE TABLE t1 (a MEDIUMINT NULL) ENGINE=MYISAM;
--#
-- source: t/ctype_binary_myisam.test:20
INSERT INTO t1 VALUES (1234567);
--#
-- source: t/ctype_binary_myisam.test:21
SELECT GROUP_CONCAT(IFNULL(a,'')) FROM t1;
--#
-- source: t/ctype_binary_myisam.test:22
SELECT GROUP_CONCAT(IF(a,a,'')) FROM t1;
--#
-- source: t/ctype_binary_myisam.test:23
SELECT GROUP_CONCAT(CASE WHEN a THEN a ELSE '' END) FROM t1;
--#
-- source: t/ctype_binary_myisam.test:25
SELECT COALESCE(a,'') FROM t1 GROUP BY 1;
--#
-- source: t/ctype_binary_myisam.test:29
CREATE TABLE t2 AS
SELECT
  CONCAT(a),
  IFNULL(a,''),
  IF(a,a,''),
  CASE WHEN a THEN a ELSE '' END,
  COALESCE(a,'')
FROM t1;
--#
-- source: t/ctype_binary_myisam.test:43
CREATE TABLE t2 AS SELECT CONCAT_WS(1,2,3) FROM t1;
--#
-- source: t/ctype_binary_myisam.test:47
CREATE TABLE t2 AS SELECT INSERT(1133,3,0,22) FROM t1;
--#
-- source: t/ctype_binary_myisam.test:51
CREATE TABLE t2 AS SELECT LCASE(a) FROM t1;
--#
-- source: t/ctype_binary_myisam.test:55
CREATE TABLE t2 AS SELECT UCASE(a) FROM t1;
--#
-- source: t/ctype_binary_myisam.test:59
CREATE TABLE t2 AS SELECT REPEAT(1,2) FROM t1;
--#
-- source: t/ctype_binary_myisam.test:63
CREATE TABLE t2 AS SELECT LEFT(123,2) FROM t1;
--#
-- source: t/ctype_binary_myisam.test:67
CREATE TABLE t2 AS SELECT RIGHT(123,2) FROM t1;
--#
-- source: t/ctype_binary_myisam.test:71
CREATE TABLE t2 AS SELECT LTRIM(123) FROM t1;
--#
-- source: t/ctype_binary_myisam.test:75
CREATE TABLE t2 AS SELECT RTRIM(123) FROM t1;
--#
-- source: t/ctype_binary_myisam.test:79
CREATE TABLE t2 AS SELECT ELT(1,111,222,333) FROM t1;
--#
-- source: t/ctype_binary_myisam.test:83
CREATE TABLE t2 AS SELECT REPLACE(111,2,3) FROM t1;
--#
-- source: t/ctype_binary_myisam.test:87
CREATE TABLE t2 AS SELECT SUBSTRING_INDEX(111,111,1) FROM t1;
--#
-- source: t/ctype_binary_myisam.test:91
CREATE TABLE t2 AS SELECT MAKE_SET(111,222,3) FROM t1;
--#
-- source: t/ctype_binary_myisam.test:95
CREATE TABLE t2 AS SELECT SOUNDEX(1) FROM t1;
--#
-- source: t/ctype_binary_myisam.test:99
CREATE TABLE t2 AS SELECT EXPORT_SET(1,'ST_Y','N','',8);
--#
-- source: t/ctype_collate.test:10
CREATE TABLE t1 (
  latin1_f CHAR(32) NOT NULL
) charset latin1;
--#
-- source: t/ctype_collate.test:15
CREATE TABLE t2 (
  latin1_f CHAR(32) CHARACTER SET latin1 COLLATE koi8r_general_ci NOT NULL
);
--#
-- source: t/ctype_collate.test:20
CREATE TABLE t2 (
  latin1_f CHAR(32) CHARACTER SET latin1 COLLATE some_non_existing_col NOT NULL
);
--#
-- source: t/ctype_collate.test:25
INSERT INTO t1 (latin1_f) VALUES (_latin1'A');
--#
-- source: t/ctype_collate.test:26
INSERT INTO t1 (latin1_f) VALUES (_latin1'a');
--#
-- source: t/ctype_collate.test:28
INSERT INTO t1 (latin1_f) VALUES (_latin1'AD');
--#
-- source: t/ctype_collate.test:29
INSERT INTO t1 (latin1_f) VALUES (_latin1'ad');
--#
-- source: t/ctype_collate.test:31
INSERT INTO t1 (latin1_f) VALUES (_latin1'AE');
--#
-- source: t/ctype_collate.test:32
INSERT INTO t1 (latin1_f) VALUES (_latin1'ae');
--#
-- source: t/ctype_collate.test:34
INSERT INTO t1 (latin1_f) VALUES (_latin1'AF');
--#
-- source: t/ctype_collate.test:35
INSERT INTO t1 (latin1_f) VALUES (_latin1'af');
--#
-- source: t/ctype_collate.test:43
INSERT INTO t1 (latin1_f) VALUES (_latin1'B');
--#
-- source: t/ctype_collate.test:44
INSERT INTO t1 (latin1_f) VALUES (_latin1'b');
--#
-- source: t/ctype_collate.test:46
INSERT INTO t1 (latin1_f) VALUES (_latin1'U');
--#
-- source: t/ctype_collate.test:47
INSERT INTO t1 (latin1_f) VALUES (_latin1'u');
--#
-- source: t/ctype_collate.test:49
INSERT INTO t1 (latin1_f) VALUES (_latin1'UE');
--#
-- source: t/ctype_collate.test:50
INSERT INTO t1 (latin1_f) VALUES (_latin1'ue');
--#
-- source: t/ctype_collate.test:55
INSERT INTO t1 (latin1_f) VALUES (_latin1'SS');
--#
-- source: t/ctype_collate.test:56
INSERT INTO t1 (latin1_f) VALUES (_latin1'ss');
--#
-- source: t/ctype_collate.test:59
INSERT INTO t1 (latin1_f) VALUES (_latin1'Y');
--#
-- source: t/ctype_collate.test:60
INSERT INTO t1 (latin1_f) VALUES (_latin1'y');
--#
-- source: t/ctype_collate.test:62
INSERT INTO t1 (latin1_f) VALUES (_latin1'Z');
--#
-- source: t/ctype_collate.test:63
INSERT INTO t1 (latin1_f) VALUES (_latin1'z');
--#
-- source: t/ctype_collate.test:68
SELECT latin1_f FROM t1 ORDER BY latin1_f, hex(latin1_f);
--#
-- source: t/ctype_collate.test:69
SELECT latin1_f FROM t1 ORDER BY latin1_f COLLATE latin1_swedish_ci, hex(latin1_f);
--#
-- source: t/ctype_collate.test:70
SELECT latin1_f FROM t1 ORDER BY latin1_f COLLATE latin1_german2_ci, hex(latin1_f);
--#
-- source: t/ctype_collate.test:71
SELECT latin1_f FROM t1 ORDER BY latin1_f COLLATE latin1_general_ci, hex(latin1_f);
--#
-- source: t/ctype_collate.test:72
SELECT latin1_f FROM t1 ORDER BY latin1_f COLLATE latin1_bin;
--#
-- source: t/ctype_collate.test:74
SELECT latin1_f FROM t1 ORDER BY latin1_f COLLATE koi8r_general_ci;
--#
-- source: t/ctype_collate.test:79
SELECT latin1_f COLLATE latin1_swedish_ci AS latin1_f_as FROM t1 ORDER BY latin1_f_as, hex(latin1_f_as);
--#
-- source: t/ctype_collate.test:80
SELECT latin1_f COLLATE latin1_german2_ci AS latin1_f_as FROM t1 ORDER BY latin1_f_as, hex(latin1_f_as);
--#
-- source: t/ctype_collate.test:81
SELECT latin1_f COLLATE latin1_general_ci AS latin1_f_as FROM t1 ORDER BY latin1_f_as, hex(latin1_f_as);
--#
-- source: t/ctype_collate.test:82
SELECT latin1_f COLLATE latin1_bin        AS latin1_f_as FROM t1 ORDER BY latin1_f_as;
--#
-- source: t/ctype_collate.test:84
SELECT latin1_f COLLATE koi8r_general_ci  AS latin1_f_as FROM t1 ORDER BY latin1_f_as;
--#
-- source: t/ctype_collate.test:90
SELECT latin1_f,count(*) FROM t1 GROUP BY latin1_f ORDER BY latin1_f;
--#
-- source: t/ctype_collate.test:93
SELECT latin1_f,count(*) FROM t1 GROUP BY latin1_f COLLATE latin1_swedish_ci ORDER BY latin1_f COLLATE latin1_swedish_ci;
--#
-- source: t/ctype_collate.test:95
SELECT latin1_f,count(*) FROM t1 GROUP BY latin1_f COLLATE latin1_german2_ci ORDER BY latin1_f COLLATE latin1_german2_ci;
--#
-- source: t/ctype_collate.test:97
SELECT latin1_f,count(*) FROM t1 GROUP BY latin1_f COLLATE latin1_general_ci ORDER BY latin1_f COLLATE latin1_general_ci;
--#
-- source: t/ctype_collate.test:98
SELECT latin1_f,count(*) FROM t1 GROUP BY latin1_f COLLATE latin1_bin ORDER BY latin1_f COLLATE latin1_bin;
--#
-- source: t/ctype_collate.test:100
SELECT latin1_f,count(*) FROM t1 GROUP BY latin1_f COLLATE koi8r_general_ci;
--#
-- source: t/ctype_collate.test:107
SELECT DISTINCT latin1_f                           FROM t1;
--#
-- source: t/ctype_collate.test:110
SELECT DISTINCT latin1_f COLLATE latin1_swedish_ci FROM t1;
--#
-- source: t/ctype_collate.test:113
SELECT DISTINCT latin1_f COLLATE latin1_german2_ci FROM t1;
--#
-- source: t/ctype_collate.test:116
SELECT DISTINCT latin1_f COLLATE latin1_general_ci FROM t1;
--#
-- source: t/ctype_collate.test:119
SELECT DISTINCT latin1_f COLLATE latin1_bin        FROM t1;
--#
-- source: t/ctype_collate.test:121
SELECT DISTINCT latin1_f COLLATE koi8r             FROM t1;
--#
-- source: t/ctype_collate.test:127
SELECT MAX(k COLLATE latin1_german2_ci)
FROM t1
WHERE
SELECT *
FROM t1 
WHERE (_latin1'Mu"ller' COLLATE latin1_german2_ci) = k 
HAVING
SELECT *
FROM t1 
HAVING (_latin1'Mu"ller' COLLATE latin1_german2_ci) = k;
--#
-- source: t/ctype_collate.test:147
SHOW FIELDS FROM  t1;
--#
-- source: t/ctype_collate.test:148
ALTER TABLE t1 CHANGE latin1_f 
latin1_f CHAR(32) CHARACTER SET latin1 COLLATE latin1_bin;
--#
-- source: t/ctype_collate.test:155
ALTER TABLE t1 CHARACTER SET latin1 COLLATE latin1_bin;
--#
-- source: t/ctype_collate.test:167
SHOW VARIABLES LIKE 'character_set_client';
--#
-- source: t/ctype_collate.test:168
SELECT charset(_latin1 'a'),collation(_latin1 'a'),coercibility('a'),'a'='A';
--#
-- source: t/ctype_collate.test:169
explain SELECT charset('a'),collation('a'),coercibility('a'),'a'='A';
--#
-- source: t/ctype_collate.test:171
SET CHARACTER SET koi8r;
--#
-- source: t/ctype_collate.test:172
SHOW VARIABLES LIKE 'collation_client';
--#
-- source: t/ctype_collate.test:180
CREATE TABLE t1 
(s1 CHAR(5) COLLATE latin1_german1_ci,
 s2 CHAR(5) COLLATE latin1_swedish_ci);
--#
-- source: t/ctype_collate.test:184
SELECT * FROM t1 WHERE s1 = s2;
--#
-- source: t/ctype_collate.test:188
CREATE TABLE t1
(s1 CHAR(5) COLLATE latin1_german1_ci,
 s2 CHAR(5) COLLATE latin1_swedish_ci,
 s3 CHAR(5) COLLATE latin1_bin);
--#
-- source: t/ctype_collate.test:192
INSERT INTO t1 VALUES ('a','A','A');
--#
-- source: t/ctype_collate.test:195
SELECT * FROM t1 WHERE s1 = s3;
--#
-- source: t/ctype_collate.test:196
SELECT * FROM t1 WHERE s2 = s3;
--#
-- source: t/ctype_collate.test:206
create table t1 (a varchar(1) character set latin1 collate latin1_general_ci);
--#
-- source: t/ctype_collate.test:207
insert into t1 values ('A'),('a'),('B'),('b'),('C'),('c');
--#
-- source: t/ctype_collate.test:208
select * from t1 where a > _latin1 'B' collate latin1_bin;
--#
-- source: t/ctype_collate.test:209
select * from t1 where a <> _latin1 'B' collate latin1_bin;
--#
-- source: t/ctype_collate.test:210
create index i on t1 (a);
--#
-- source: t/ctype_collate.test:216
CREATE TABLE t1 
(s1 char(10) COLLATE latin1_german1_ci,
 s2 char(10) COLLATE latin1_swedish_ci,
 KEY(s1),
 KEY(s2));
--#
-- source: t/ctype_collate.test:222
INSERT INTO t1 VALUES ('a','a');
--#
-- source: t/ctype_collate.test:223
INSERT INTO t1 VALUES ('b','b');
--#
-- source: t/ctype_collate.test:224
INSERT INTO t1 VALUES ('c','c');
--#
-- source: t/ctype_collate.test:225
INSERT INTO t1 VALUES ('d','d');
--#
-- source: t/ctype_collate.test:226
INSERT INTO t1 VALUES ('e','e');
--#
-- source: t/ctype_collate.test:227
INSERT INTO t1 VALUES ('f','f');
--#
-- source: t/ctype_collate.test:228
INSERT INTO t1 VALUES ('g','g');
--#
-- source: t/ctype_collate.test:229
INSERT INTO t1 VALUES ('h','h');
--#
-- source: t/ctype_collate.test:230
INSERT INTO t1 VALUES ('i','i');
--#
-- source: t/ctype_collate.test:231
INSERT INTO t1 VALUES ('j','j');
--#
-- source: t/ctype_collate.test:234
EXPLAIN SELECT * FROM t1 WHERE s1='a';
--#
-- source: t/ctype_collate.test:235
EXPLAIN SELECT * FROM t1 WHERE s2='a';
--#
-- source: t/ctype_collate.test:236
EXPLAIN SELECT * FROM t1 WHERE s1='a' COLLATE latin1_german1_ci;
--#
-- source: t/ctype_collate.test:238
EXPLAIN SELECT * FROM t1 WHERE s2='a' COLLATE latin1_german1_ci;
--#
-- source: t/ctype_collate.test:240
EXPLAIN SELECT * FROM t1 WHERE s1 BETWEEN 'a' AND 'b' COLLATE latin1_german1_ci;
--#
-- source: t/ctype_collate.test:242
EXPLAIN SELECT * FROM t1 WHERE s2 BETWEEN 'a' AND 'b' COLLATE latin1_german1_ci;
--#
-- source: t/ctype_collate.test:244
EXPLAIN SELECT * FROM t1 WHERE s1 IN  ('a','b' COLLATE latin1_german1_ci);
--#
-- source: t/ctype_collate.test:246
EXPLAIN SELECT * FROM t1 WHERE s2 IN  ('a','b' COLLATE latin1_german1_ci);
--#
-- source: t/ctype_collate.test:248
EXPLAIN SELECT * FROM t1 WHERE s1 LIKE 'a' COLLATE latin1_german1_ci;
--#
-- source: t/ctype_collate.test:250
EXPLAIN SELECT * FROM t1 WHERE s2 LIKE 'a' COLLATE latin1_german1_ci;
--#
-- source: t/ctype_collate.test:260
create table t1(f1 varchar(10) character set latin2 collate latin2_hungarian_ci, key(f1));
--#
-- source: t/ctype_collate.test:261
insert into t1 set f1=0x3F3F9DC73F;
--#
-- source: t/ctype_collate.test:262
insert into t1 set f1=0x3F3F1E563F;
--#
-- source: t/ctype_collate.test:263
insert into t1 set f1=0x3F3F;
--#
-- source: t/ctype_collate.test:271
create table t1 (a varchar(2) character set latin7 collate latin7_general_ci,key(a));
--#
-- source: t/ctype_collate.test:272
insert into t1 set a=0x4c20;
--#
-- source: t/ctype_collate.test:273
insert into t1 set a=0x6c;
--#
-- source: t/ctype_collate.test:274
insert into t1 set a=0x4c98;
--#
-- source: t/ctype_collate.test:282
select least(_latin1'a',_latin2'b',_latin5'c' collate latin5_turkish_ci);
--#
-- source: t/ctype_collate.test:283
create table t1 charset latin1
select least(_latin1'a',_latin2'b',_latin5'c' collate latin5_turkish_ci) as f1;
--#
-- source: t/ctype_collate.test:291
select case _latin1'a' when _latin2'b' then 1 when _latin5'c' collate
latin5_turkish_ci then 2 else 3 end;
--#
-- source: t/ctype_collate.test:294
select concat(_latin1'a',_latin2'b',_latin5'c' collate latin5_turkish_ci);
--#
-- source: t/ctype_collate.test:301
SET NAMES latin1 COLLATE latin1_german2_ci;
--#
-- source: t/ctype_collate.test:302
CREATE DATABASE test1 DEFAULT CHARACTER SET latin1 COLLATE latin1_german2_ci;
--#
-- source: t/ctype_collate.test:308
CREATE FUNCTION `getText`() RETURNS varchar(20) CHARSET latin1
BEGIN
  RETURN "Testtext";
END;//
DELIMITER ;//
SELECT getText(), CHARSET(getText()), COLLATION(getText()), COERCIBILITY(getText());
--error ER_CANT_AGGREGATE_NCOLLATIONS
CREATE TABLE t1 AS SELECT ' - ' AS a UNION SELECT getText();
DROP FUNCTION getText;
--echo 
--echo 
--echo 
DELIMITER;
--#
-- source: t/ctype_cp1250_ch.test:10
SHOW COLLATION LIKE 'cp1250_czech_cs';
--#
-- source: t/ctype_cp1250_ch.test:12
SET @test_character_set= 'cp1250';
--#
-- source: t/ctype_cp1250_ch.test:13
SET @test_collation= 'cp1250_general_ci';
--#
-- source: t/ctype_cp1250_ch.test:17
SET @test_collation= 'cp1250_czech_cs';
--#
-- source: t/ctype_cp1250_ch.test:26
CREATE TABLE t1 (a char(16)) character set cp1250 collate cp1250_czech_cs;
--#
-- source: t/ctype_cp1250_ch.test:27
INSERT INTO t1 VALUES ('');
--#
-- source: t/ctype_cp1250_ch.test:28
SELECT a, length(a), a='', a=' ', a='  ' FROM t1;
--#
-- source: t/ctype_cp1250_ch.test:34
CREATE TABLE t1 (
  popisek varchar(30) collate cp1250_general_ci NOT NULL default '',
 PRIMARY KEY  (`popisek`)
);
--#
-- source: t/ctype_cp1250_ch.test:38
INSERT INTO t1 VALUES ('2005-01-1');
--#
-- source: t/ctype_cp1250_ch.test:39
SELECT * FROM t1 WHERE popisek = '2005-01-1';
--#
-- source: t/ctype_cp1250_ch.test:40
SELECT * FROM t1 WHERE popisek LIKE '2005-01-1';
--#
-- source: t/ctype_cp1250_ch.test:46
set names cp1250;
--#
-- source: t/ctype_cp1250_ch.test:47
CREATE TABLE t1
(
 id  INT AUTO_INCREMENT PRIMARY KEY,
 str VARCHAR(32)  CHARACTER SET cp1250 COLLATE cp1250_czech_cs NOT NULL default '',
 UNIQUE KEY (str)
);
--#
-- source: t/ctype_cp1250_ch.test:54
INSERT INTO t1 VALUES (NULL, 'a');
--#
-- source: t/ctype_cp1250_ch.test:55
INSERT INTO t1 VALUES (NULL, 'aa');
--#
-- source: t/ctype_cp1250_ch.test:56
INSERT INTO t1 VALUES (NULL, 'aaa');
--#
-- source: t/ctype_cp1250_ch.test:57
INSERT INTO t1 VALUES (NULL, 'aaaa');
--#
-- source: t/ctype_cp1250_ch.test:58
INSERT INTO t1 VALUES (NULL, 'aaaaa');
--#
-- source: t/ctype_cp1250_ch.test:59
INSERT INTO t1 VALUES (NULL, 'aaaaaa');
--#
-- source: t/ctype_cp1250_ch.test:60
INSERT INTO t1 VALUES (NULL, 'aaaaaaa');
--#
-- source: t/ctype_cp1250_ch.test:61
select * from t1 where str like 'aa%';
--#
-- source: t/ctype_cp1250_ch.test:68
create table t1 (a varchar(15) collate cp1250_czech_cs NOT NULL, primary key(a));
--#
-- source: t/ctype_cp1250_ch.test:74
set names cp1250 collate cp1250_czech_cs;
--#
-- source: t/ctype_cp1250_ch.test:114
SET NAMES cp1250;
--#
-- source: t/ctype_cp1251.test:9
SET NAMES cp1251;
--#
-- source: t/ctype_cp1251.test:16
create table t1 (a varchar(10) not null) character set cp1251;
--#
-- source: t/ctype_cp1251.test:17
insert into t1 values ("a"),("ab"),("abc");
--#
-- source: t/ctype_cp1251.test:19
select a, left(a,1) as b from t1;
--#
-- source: t/ctype_cp1251.test:20
select a, left(a,1) as b from t1 group by a;
--#
-- source: t/ctype_cp1251.test:21
SELECT DISTINCT RIGHT(a,1) from t1;
--#
-- source: t/ctype_cp1251.test:27
create table t1 (a char(3) binary, b binary(3)) character set cp1251;
--#
-- source: t/ctype_cp1251.test:40
create table t1 (
 a varchar(16) character set cp1251 collate cp1251_bin not null,
 b int(10) default null,
 primary key(a)
) charset=cp1251;
--#
-- source: t/ctype_cp1251.test:45
insert into t1 (a) values ('air'),
  ('we'),('g'),('we_toshko'), ('s0urce'),('we_ivo'),('we_iliyan'),
  ('we_martin'),('vw_grado'),('vw_vasko'),('tn_vili'),('tn_kalina'),
  ('tn_fakira'),('vw_silvia'),('vw_starshi'),('vw_geo'),('vw_b0x1');
--#
-- source: t/ctype_cp1251.test:50
SELECT * FROM t1 WHERE a LIKE 'we_%' ORDER BY a;
--#
-- source: t/ctype_cp1251.test:82
CREATE TABLE t1 (test1 INT, test2 VARCHAR(255));
--#
-- source: t/ctype_cp1251.test:84
SELECT COALESCE(IF(test1=1, 1, NULL), test2) FROM t1;
--#
-- source: t/ctype_cp1251.test:85
SELECT COALESCE(IF(test1=1, NULL, 1), test2) FROM t1;
--#
-- source: t/ctype_cp932.test:6
SET @old_character_set_client= @@character_set_client;
--#
-- source: t/ctype_cp932.test:7
SET @old_character_set_connection= @@character_set_connection;
--#
-- source: t/ctype_cp932.test:8
SET @old_character_set_results= @@character_set_results;
--#
-- source: t/ctype_cp932.test:13
CREATE TABLE t1 (a VARCHAR(10) COLLATE cp932_bin);
--#
-- source: t/ctype_cp932.test:19
ALTER TABLE t1 MODIFY a VARCHAR(100) COLLATE sjis_bin;
--#
-- source: t/ctype_cp932.test:26
SET @@character_set_client= @old_character_set_client;
--#
-- source: t/ctype_cp932.test:27
SET @@character_set_connection= @old_character_set_connection;
--#
-- source: t/ctype_cp932.test:28
SET @@character_set_results= @old_character_set_results;
--#
-- source: t/ctype_cp932_binlog_stm.test:18
CREATE TABLE t4 (s1 CHAR(50) CHARACTER SET latin1,
                 s2 CHAR(50) CHARACTER SET cp932,
                 d DECIMAL(10,2));
--#
-- source: t/ctype_cp932_binlog_stm.test:21
CREATE PROCEDURE bug18293 (IN ins1 CHAR(50),
                           IN ins2 CHAR(50) CHARACTER SET cp932,
                           IN ind DECIMAL(10,2))
  BEGIN
    INSERT INTO t4 VALUES (ins1, ins2, ind);
  END;
--#
-- source: t/ctype_cp932_binlog_stm.test:29
SELECT HEX(s1),HEX(s2),d FROM t4;
--#
-- source: t/ctype_cp932_binlog_stm.test:30
DROP PROCEDURE bug18293;
--#
-- source: t/ctype_cp932_binlog_stm.test:37
CREATE TABLE t1 (a varchar(16)) character set cp932;
--#
-- source: t/ctype_cp932_binlog_stm.test:38
INSERT INTO t1 VALUES (0x8372835E),(0x8352835E);
--#
-- source: t/ctype_cp932_binlog_stm.test:39
SELECT hex(a), hex(lower(a)), hex(upper(a)) FROM t1 ORDER BY binary(a);
--#
-- source: t/ctype_cp932_binlog_stm.test:56
SET collation_connection=cp932_japanese_ci;
--#
-- source: t/ctype_cp932_binlog_stm.test:74
CREATE TABLE t1 AS
SELECT concat(head, tail) AS code, ' ' AS a
FROM head, tail
WHERE (head BETWEEN '80' AND 'FF') AND (head NOT BETWEEN 'A1' AND 'DF')
AND (tail BETWEEN '20' AND 'FF')
ORDER BY head, tail;
--#
-- source: t/ctype_cp932_binlog_stm.test:84
INSERT t1 (code) SELECT head FROM head
WHERE (head BETWEEN 'A1' AND 'DF')
ORDER BY head;
--#
-- source: t/ctype_cp932_binlog_stm.test:94
SET @@session.max_error_count = default;
--#
-- source: t/ctype_cp932_binlog_stm.test:96
SELECT COUNT(*) FROM t1 WHERE a<>'' AND OCTET_LENGTH(a)=1;
--#
-- source: t/ctype_cp932_binlog_stm.test:97
SELECT COUNT(*) FROM t1 WHERE a<>'' AND OCTET_LENGTH(a)=2;
--#
-- source: t/ctype_cp932_binlog_stm.test:101
SELECT code, hex(upper(a)), hex(lower(a)),a, upper(a), lower(a) FROM t1
WHERE hex(a)<>hex(upper(a)) OR hex(a)<>hex(lower(a))
ORDER BY code;
--#
-- source: t/ctype_cp932_binlog_stm.test:109
SELECT * FROM t1
WHERE HEX(CAST(LOWER(a) AS CHAR CHARACTER SET utf8mb3)) <>
      HEX(LOWER(CAST(a AS CHAR CHARACTER SET utf8mb3))) ORDER BY code;
--#
-- source: t/ctype_cp932_binlog_stm.test:115
SELECT * FROM t1
WHERE HEX(CAST(UPPER(a) AS CHAR CHARACTER SET utf8mb3)) <>
      HEX(UPPER(CAST(a AS CHAR CHARACTER SET utf8mb3))) ORDER BY code;
--#
-- source: t/ctype_cp932_binlog_stm.test:152
set names cp932;
--#
-- source: t/ctype_cp932_binlog_stm.test:156
set collation_connection=cp932_bin;
--#
-- source: t/ctype_create.test:19
SET @@character_set_server=latin5;
--#
-- source: t/ctype_create.test:20
CREATE DATABASE mysqltest1 DEFAULT CHARACTER SET cp1251;
--#
-- source: t/ctype_create.test:21
USE mysqltest1;
--#
-- source: t/ctype_create.test:22
CREATE DATABASE mysqltest2;
--#
-- source: t/ctype_create.test:27
SHOW CREATE DATABASE mysqltest1;
--#
-- source: t/ctype_create.test:35
SHOW CREATE DATABASE mysqltest2;
--#
-- source: t/ctype_create.test:36
CREATE TABLE mysqltest2.t1 (a char(10));
--#
-- source: t/ctype_create.test:40
SHOW CREATE TABLE mysqltest2.t1;
--#
-- source: t/ctype_create.test:41
DROP TABLE mysqltest2.t1;
--#
-- source: t/ctype_create.test:47
ALTER DATABASE mysqltest2 DEFAULT CHARACTER SET latin7;
--#
-- source: t/ctype_create.test:53
DROP DATABASE mysqltest2;
--#
-- source: t/ctype_create.test:59
CREATE DATABASE mysqltest2 CHARACTER SET latin2;
--#
-- source: t/ctype_create.test:71
CREATE TABLE t1 (a char(10));
--#
-- source: t/ctype_create.test:81
CREATE TABLE t1 (a char(10)) DEFAULT CHARACTER SET latin1;
--#
-- source: t/ctype_create.test:87
CREATE TABLE t1 (a char(10)) 
DEFAULT CHARACTER SET latin1 COLLATE latin1_german1_ci;
--#
-- source: t/ctype_create.test:100
create table t1 (a char) character set latin1 character set latin2;
--#
-- source: t/ctype_create.test:102
create table t1 (a char) character set latin1 collate latin2_bin;
--#
-- source: t/ctype_create.test:104
create database d1 default character set latin1 character set latin2;
--#
-- source: t/ctype_create.test:106
create database d1 default character set latin1 collate latin2_bin;
--#
-- source: t/ctype_create.test:110
DROP DATABASE mysqltest1;
--#
-- source: t/ctype_create.test:116
CREATE DATABASE mysqltest2 DEFAULT CHARACTER SET latin7;
--#
-- source: t/ctype_create.test:117
use mysqltest2;
--#
-- source: t/ctype_create.test:118
ALTER DATABASE DEFAULT CHARACTER SET latin2;
--#
-- source: t/ctype_create.test:119
show create database mysqltest2;
--#
-- source: t/ctype_create.test:120
drop database mysqltest2;
--#
-- source: t/ctype_create.test:127
ALTER DATABASE aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa DEFAULT CHARACTER SET latin2;
--#
-- source: t/ctype_create.test:129
ALTER DATABASE `` DEFAULT CHARACTER SET latin2;
--#
-- source: t/ctype_errors.test:7
CREATE TABLE t1(f1 INT);
--#
-- source: t/ctype_errors.test:10
SET lc_messages=ru_RU;
--#
-- source: t/ctype_errors.test:11
SHOW VARIABLES LIKE 'lc_messages';
--#
-- source: t/ctype_errors.test:22
SHOW GLOBAL VARIABLES LIKE 'lc_messages';
--#
-- source: t/ctype_errors.test:41
SET lc_messages=cs_CZ;
--#
-- source: t/ctype_errors.test:44
USE nonexistant;
--#
-- source: t/ctype_eucjpms.test:10
drop table if exists t3;
--#
-- source: t/ctype_eucjpms.test:11
drop table if exists t4;
--#
-- source: t/ctype_eucjpms.test:14
set names eucjpms;
--#
-- source: t/ctype_eucjpms.test:15
set character_set_database = eucjpms;
--#
-- source: t/ctype_eucjpms.test:17
CREATE TABLE t1(c1 CHAR(1)) DEFAULT CHARACTER SET = eucjpms;
--#
-- source: t/ctype_eucjpms.test:20
INSERT INTO t1 VALUES
(0x5C),(0x7E),(0xA1B1),(0xA1BD),(0xA1C0),(0xA1C1),(0xA1C2),(0xA1DD),(0xA1F1),(0xA1F2),(0xA1EF),(0xA2CC),(0x8FA2B7),(0x8FA2C3);
--#
-- source: t/ctype_eucjpms.test:24
INSERT INTO t1 VALUES
(0xADA1),(0xADA2),(0xADA3),(0xADA4),(0xADA5),(0xADA6),(0xADA7),(0xADA8),
(0xADA9),(0xADAA),(0xADAB),(0xADAC),(0xADAD),(0xADAE),(0xADAF),(0xADB0),
(0xADB1),(0xADB2),(0xADB3),(0xADB4),(0xADB5),(0xADB6),(0xADB7),(0xADB8),
(0xADB9),(0xADBA),(0xADBB),(0xADBC),(0xADBD),(0xADBE),(0xADC0),(0xADC1),
(0xADC2),(0xADC3),(0xADC4),(0xADC5),(0xADC6),(0xADC7),(0xADC8),(0xADC9),
(0xADCA),(0xADCB),(0xADCC),(0xADCD),(0xADCE),(0xADCF),(0xADD0),(0xADD1),
(0xADD2),(0xADD3),(0xADD4),(0xADD5),(0xADD6),(0xADDF),(0xADE0),(0xADE1),
(0xADE2),(0xADE3),(0xADE4),(0xADE5),(0xADE6),(0xADE7),(0xADE8),(0xADE9),
(0xADEA),(0xADEB),(0xADEC),(0xADED),(0xADEE),(0xADEF),(0xADF0),(0xADF1),
(0xADF2),(0xADF3),(0xADF4),(0xADF5),(0xADF6),(0xADF7),(0xADF8),(0xADF9),
(0xADFA),(0xADFB),(0xADFC);
--#
-- source: t/ctype_eucjpms.test:38
INSERT INTO t1 VALUES
(0x8FF3F3),(0x8FF3F4),(0x8FF3F5),(0x8FF3F6),(0x8FF3F7),(0x8FF3F8),(0x8FF3F9),(0x8FF3FA),
(0x8FF3FB),(0x8FF3FC),(0x8FF3FD),(0x8FF3FE),(0x8FF4A1),(0x8FF4A2),(0x8FF4A3),(0x8FF4A4),
(0x8FF4A5),(0x8FF4A6),(0x8FF4A7),(0x8FF4A8),(0xA2CC),(0x8FA2C3),(0x8FF4A9),(0x8FF4AA),
(0x8FF4AB),(0x8FF4AC),(0x8FF4AD),(0xA2E8),(0x8FD4E3),(0x8FDCDF),(0x8FE4E9),(0x8FE3F8),
(0x8FD9A1),(0x8FB1BB),(0x8FF4AE),(0x8FC2AD),(0x8FC3FC),(0x8FE4D0),(0x8FC2BF),(0x8FBCF4),
(0x8FB0A9),(0x8FB0C8),(0x8FF4AF),(0x8FB0D2),(0x8FB0D4),(0x8FB0E3),(0x8FB0EE),(0x8FB1A7),
(0x8FB1A3),(0x8FB1AC),(0x8FB1A9),(0x8FB1BE),(0x8FB1DF),(0x8FB1D8),(0x8FB1C8),(0x8FB1D7),
(0x8FB1E3),(0x8FB1F4),(0x8FB1E1),(0x8FB2A3),(0x8FF4B0),(0x8FB2BB),(0x8FB2E6),(0x8FB2ED),
(0x8FB2F5),(0x8FB2FC),(0x8FF4B1),(0x8FB3B5),(0x8FB3D8),(0x8FB3DB),(0x8FB3E5),(0x8FB3EE),
(0x8FB3FB),(0x8FF4B2),(0x8FF4B3),(0x8FB4C0),(0x8FB4C7),(0x8FB4D0),(0x8FB4DE),(0x8FF4B4),
(0x8FB5AA),(0x8FF4B5),(0x8FB5AF),(0x8FB5C4),(0x8FB5E8),(0x8FF4B6),(0x8FB7C2),(0x8FB7E4),
(0x8FB7E8),(0x8FB7E7),(0x8FF4B7),(0x8FF4B8),(0x8FF4B9),(0x8FB8CE),(0x8FB8E1),(0x8FB8F5),
(0x8FB8F7),(0x8FB8F8),(0x8FB8FC),(0x8FB9AF),(0x8FB9B7),(0x8FBABE),(0x8FBADB),(0x8FCDAA),
(0x8FBAE1),(0x8FF4BA),(0x8FBAEB),(0x8FBBB3),(0x8FBBB8),(0x8FF4BB),(0x8FBBCA),(0x8FF4BC),
(0x8FF4BD),(0x8FBBD0),(0x8FBBDE),(0x8FBBF4),(0x8FBBF5),(0x8FBBF9),(0x8FBCE4),(0x8FBCED),
(0x8FBCFE),(0x8FF4BE),(0x8FBDC2),(0x8FBDE7),(0x8FF4BF),(0x8FBDF0),(0x8FBEB0),(0x8FBEAC),
(0x8FF4C0),(0x8FBEB3),(0x8FBEBD),(0x8FBECD),(0x8FBEC9),(0x8FBEE4),(0x8FBFA8),(0x8FBFC9),
(0x8FC0C4),(0x8FC0E4),(0x8FC0F4),(0x8FC1A6),(0x8FF4C1),(0x8FC1F5),(0x8FC1FC),(0x8FF4C2),
(0x8FC1F8),(0x8FC2AB),(0x8FC2A1),(0x8FC2A5),(0x8FF4C3),(0x8FC2B8),(0x8FC2BA),(0x8FF4C4),
(0x8FC2C4),(0x8FC2D2),(0x8FC2D7),(0x8FC2DB),(0x8FC2DE),(0x8FC2ED),(0x8FC2F0),(0x8FF4C5),
(0x8FC3A1),(0x8FC3B5),(0x8FC3C9),(0x8FC3B9),(0x8FF4C6),(0x8FC3D8),(0x8FC3FE),(0x8FF4C7),
(0x8FC4CC),(0x8FF4C8),(0x8FC4D9),(0x8FC4EA),(0x8FC4FD),(0x8FF4C9),(0x8FC5A7),(0x8FC5B5),
(0x8FC5B6),(0x8FF4CA),(0x8FC5D5),(0x8FC6B8),(0x8FC6D7),(0x8FC6E0),(0x8FC6EA),(0x8FC6E3),
(0x8FC7A1),(0x8FC7AB),(0x8FC7C7),(0x8FC7C3),(0x8FC7CB),(0x8FC7CF),(0x8FC7D9),(0x8FF4CB),
(0x8FF4CC),(0x8FC7E6),(0x8FC7EE),(0x8FC7FC),(0x8FC7EB),(0x8FC7F0),(0x8FC8B1),(0x8FC8E5),
(0x8FC8F8),(0x8FC9A6),(0x8FC9AB),(0x8FC9AD),(0x8FF4CD),(0x8FC9CA),(0x8FC9D3),(0x8FC9E9),
(0x8FC9E3),(0x8FC9FC),(0x8FC9F4),(0x8FC9F5),(0x8FF4CE),(0x8FCAB3),(0x8FCABD),(0x8FCAEF),
(0x8FCAF1),(0x8FCBAE),(0x8FF4CF),(0x8FCBCA),(0x8FCBE6),(0x8FCBEA),(0x8FCBF0),(0x8FCBF4),
(0x8FCBEE),(0x8FCCA5),(0x8FCBF9),(0x8FCCAB),(0x8FCCAE),(0x8FCCAD),(0x8FCCB2),(0x8FCCC2),
(0x8FCCD0),(0x8FCCD9),(0x8FF4D0),(0x8FCDBB),(0x8FF4D1),(0x8FCEBB),(0x8FF4D2),(0x8FCEBA),
(0x8FCEC3),(0x8FF4D3),(0x8FCEF2),(0x8FB3DD),(0x8FCFD5),(0x8FCFE2),(0x8FCFE9),(0x8FCFED),
(0x8FF4D4),(0x8FF4D5),(0x8FF4D6),(0x8FF4D7),(0x8FD0E5),(0x8FF4D8),(0x8FD0E9),(0x8FD1E8),
(0x8FF4D9),(0x8FF4DA),(0x8FD1EC),(0x8FD2BB),(0x8FF4DB),(0x8FD3E1),(0x8FD3E8),(0x8FD4A7),
(0x8FF4DC),(0x8FF4DD),(0x8FD4D4),(0x8FD4F2),(0x8FD5AE),(0x8FF4DE),(0x8FD7DE),(0x8FF4DF),
(0x8FD8A2),(0x8FD8B7),(0x8FD8C1),(0x8FD8D1),(0x8FD8F4),(0x8FD9C6),(0x8FD9C8),(0x8FD9D1),
(0x8FF4E0),(0x8FF4E1),(0x8FF4E2),(0x8FF4E3),(0x8FF4E4),(0x8FDCD3),(0x8FDDC8),(0x8FDDD4),
(0x8FDDEA),(0x8FDDFA),(0x8FDEA4),(0x8FDEB0),(0x8FF4E5),(0x8FDEB5),(0x8FDECB),(0x8FF4E6),
(0x8FDFB9),(0x8FF4E7),(0x8FDFC3),(0x8FF4E8),(0x8FF4E9),(0x8FE0D9),(0x8FF4EA),(0x8FF4EB),
(0x8FE1E2),(0x8FF4EC),(0x8FF4ED),(0x8FF4EE),(0x8FE2C7),(0x8FE3A8),(0x8FE3A6),(0x8FE3A9),
(0x8FE3AF),(0x8FE3B0),(0x8FE3AA),(0x8FE3AB),(0x8FE3BC),(0x8FE3C1),(0x8FE3BF),(0x8FE3D5),
(0x8FE3D8),(0x8FE3D6),(0x8FE3DF),(0x8FE3E3),(0x8FE3E1),(0x8FE3D4),(0x8FE3E9),(0x8FE4A6),
(0x8FE3F1),(0x8FE3F2),(0x8FE4CB),(0x8FE4C1),(0x8FE4C3),(0x8FE4BE),(0x8FF4EF),(0x8FE4C0),
(0x8FE4C7),(0x8FE4BF),(0x8FE4E0),(0x8FE4DE),(0x8FE4D1),(0x8FF4F0),(0x8FE4DC),(0x8FE4D2),
(0x8FE4DB),(0x8FE4D4),(0x8FE4FA),(0x8FE4EF),(0x8FE5B3),(0x8FE5BF),(0x8FE5C9),(0x8FE5D0),
(0x8FE5E2),(0x8FE5EA),(0x8FE5EB),(0x8FF4F1),(0x8FF4F2),(0x8FF4F3),(0x8FE6E8),(0x8FE6EF),
(0x8FE7AC),(0x8FF4F4),(0x8FE7AE),(0x8FF4F5),(0x8FE7B1),(0x8FF4F6),(0x8FE7B2),(0x8FE8B1),
(0x8FE8B6),(0x8FF4F7),(0x8FF4F8),(0x8FE8DD),(0x8FF4F9),(0x8FF4FA),(0x8FE9D1),(0x8FF4FB),
(0x8FE9ED),(0x8FEACD),(0x8FF4FC),(0x8FEADB),(0x8FEAE6),(0x8FEAEA),(0x8FEBA5),(0x8FEBFB),
(0x8FEBFA),(0x8FF4FD),(0x8FECD6),(0x8FF4FE);
--#
-- source: t/ctype_eucjpms.test:333
SELECT HEX(c1) FROM t1;
--#
-- source: t/ctype_eucjpms.test:337
SELECT HEX(c1) FROM t2;
--#
-- source: t/ctype_eucjpms.test:341
SELECT HEX(c1) FROM t3;
--#
-- source: t/ctype_eucjpms.test:345
SELECT HEX(c1) FROM t4;
--#
-- source: t/ctype_eucjpms.test:353
CREATE TABLE t1(c1 varchar(10)) default character set = eucjpms;
--#
-- source: t/ctype_eucjpms.test:365
SET collation_connection='eucjpms_japanese_ci';
--#
-- source: t/ctype_eucjpms.test:368
SET collation_connection='eucjpms_bin';
--#
-- source: t/ctype_eucjpms.test:409
SET collation_connection=eucjpms_japanese_ci;
--#
-- source: t/ctype_eucjpms.test:422
CREATE TABLE t1 AS SELECT 'XXXXXX' AS code, ' ' AS a LIMIT 0;
--#
-- source: t/ctype_eucjpms.test:427
INSERT INTO t1 (code) SELECT concat('8E', head) FROM head
WHERE (head BETWEEN 'A1' AND 'DF') ORDER BY head;
--#
-- source: t/ctype_eucjpms.test:433
INSERT INTO t1 (code) SELECT concat(head, tail)
FROM head, tail
WHERE (head BETWEEN '80' AND 'FF') AND (head NOT BETWEEN '8E' AND '8F')
AND (tail BETWEEN '20' AND 'FF')
ORDER BY head, tail;
--#
-- source: t/ctype_eucjpms.test:442
INSERT INTO t1 (code) SELECT concat('8F', head, tail)
FROM head, tail
WHERE (head BETWEEN '80' AND 'FF') AND (tail BETWEEN '20' AND 'FF')
ORDER BY head, tail;
--#
-- source: t/ctype_eucjpms.test:459
SELECT * FROM t1 WHERE CHAR_LENGTH(a)=2;
--#
-- source: t/ctype_eucjpms.test:460
SELECT COUNT(*) FROM t1 WHERE a<>'' AND OCTET_LENGTH(a)=3;
--#
-- source: t/ctype_eucjpms.test:521
set collation_connection=eucjpms_bin;
--#
-- source: t/ctype_eucjpms.test:532
SET NAMES eucjpms;
--#
-- source: t/ctype_euckr.test:10
SET @test_character_set= 'euckr';
--#
-- source: t/ctype_euckr.test:11
SET @test_collation= 'euckr_korean_ci';
--#
-- source: t/ctype_euckr.test:14
SET NAMES euckr;
--#
-- source: t/ctype_euckr.test:15
SET collation_connection='euckr_korean_ci';
--#
-- source: t/ctype_euckr.test:20
SET collation_connection='euckr_bin';
--#
-- source: t/ctype_euckr.test:30
CREATE TABLE t1 (a text) character set euckr;
--#
-- source: t/ctype_euckr.test:31
INSERT INTO t1 VALUES (0xA2E6),(0xFEF7);
--#
-- source: t/ctype_euckr.test:32
SELECT hex(a) FROM t1 ORDER BY a;
--#
-- source: t/ctype_euckr.test:41
create table t1 (s1 varchar(5) character set euckr);
--#
-- source: t/ctype_euckr.test:43
insert into t1 values (0xA141);
--#
-- source: t/ctype_euckr.test:44
insert into t1 values (0xA15A);
--#
-- source: t/ctype_euckr.test:45
insert into t1 values (0xA161);
--#
-- source: t/ctype_euckr.test:46
insert into t1 values (0xA17A);
--#
-- source: t/ctype_euckr.test:47
insert into t1 values (0xA181);
--#
-- source: t/ctype_euckr.test:48
insert into t1 values (0xA1FE);
--#
-- source: t/ctype_euckr.test:50
insert into t1 values (0xA140);
--#
-- source: t/ctype_euckr.test:51
insert into t1 values (0xA15B);
--#
-- source: t/ctype_euckr.test:52
insert into t1 values (0xA160);
--#
-- source: t/ctype_euckr.test:53
insert into t1 values (0xA17B);
--#
-- source: t/ctype_euckr.test:54
insert into t1 values (0xA180);
--#
-- source: t/ctype_euckr.test:55
insert into t1 values (0xA1FF);
--#
-- source: t/ctype_euckr.test:68
CREATE TABLE t1 (a varchar(10) character set euckr);
--#
-- source: t/ctype_euckr.test:69
INSERT INTO t1 VALUES (0xA2E6), (0xA2E7);
--#
-- source: t/ctype_euckr.test:78
CREATE TABLE t1 (a binary(1), key(a));
--#
-- source: t/ctype_euckr.test:88
CREATE TABLE t2 (s VARCHAR(4), a VARCHAR(1) CHARACTER SET euckr);
--#
-- source: t/ctype_euckr.test:90
INSERT INTO t2
SELECT hex(concat(t11.a, t12.a)), concat(t11.a, t12.a)
FROM t1 t11, t1 t12
WHERE t11.a >= 0x81 AND t11.a <= 0xFE
AND   t12.a >= 0x41 AND t12.a <= 0xFE
ORDER BY t11.a, t12.a;
--#
-- source: t/ctype_euckr.test:97
SELECT s as bad_code FROM t2 WHERE a='' ORDER BY s;
--#
-- source: t/ctype_euckr.test:98
DELETE FROM t2 WHERE a='';
--#
-- source: t/ctype_euckr.test:99
ALTER TABLE t2 ADD u VARCHAR(1) CHARACTER SET utf8mb3, ADD a2 VARCHAR(1) CHARACTER SET euckr;
--#
-- source: t/ctype_euckr.test:101
UPDATE t2 SET u=a, a2=u;
--#
-- source: t/ctype_euckr.test:103
SELECT s as unassigned_code FROM t2 WHERE u='?';
--#
-- source: t/ctype_euckr.test:104
DELETE FROM t2 WHERE u='?';
--#
-- source: t/ctype_euckr.test:106
SELECT count(*) as roundtrip_problem_chars FROM t2 WHERE hex(a) <> hex(a2);
--#
-- source: t/ctype_euckr.test:107
SELECT s, hex(a), hex(u), hex(a2) FROM t2 ORDER BY s;
--#
-- source: t/ctype_euckr.test:126
SET collation_connection=euckr_korean_ci;
--#
-- source: t/ctype_euckr.test:149
UPDATE t1 SET a=unhex(code) ORDER BY code;
--#
-- source: t/ctype_euckr.test:155
SELECT code, hex(upper(a)), hex(lower(a)),a, upper(a), lower(a) FROM t1 WHERE hex(a)<>hex(upper(a)) OR hex(a)<>hex(lower(a));
--#
-- source: t/ctype_euckr.test:189
set names euckr;
--#
-- source: t/ctype_euckr.test:193
set collation_connection=euckr_bin;
--#
-- source: t/ctype_filename.test:3
drop table if exists con, aux, nul, lpt1, com1, `clock$`;
--#
-- source: t/ctype_filename.test:6
create table con (a int);
--#
-- source: t/ctype_filename.test:7
drop table con;
--#
-- source: t/ctype_filename.test:9
create table aux (a int);
--#
-- source: t/ctype_filename.test:10
drop table aux;
--#
-- source: t/ctype_filename.test:12
create table nul (a int);
--#
-- source: t/ctype_filename.test:13
drop table nul;
--#
-- source: t/ctype_filename.test:15
create table lpt1 (a int);
--#
-- source: t/ctype_filename.test:16
drop table lpt1;
--#
-- source: t/ctype_filename.test:18
create table com1 (a int);
--#
-- source: t/ctype_filename.test:19
drop table com1;
--#
-- source: t/ctype_filename.test:21
create table `clock$` (a int);
--#
-- source: t/ctype_filename.test:22
drop table `clock$`;
--#
-- source: t/ctype_filesystem.test:1
SET CHARACTER SET utf8mb3;
--#
-- source: t/ctype_filesystem.test:3
SHOW VARIABLES like 'character_sets_dir';
--#
-- source: t/ctype_filesystem.test:4
SHOW VARIABLES like 'character_set_filesystem';
--#
-- source: t/ctype_filesystem.test:5
SHOW VARIABLES like 'character_set_client';
--#
-- source: t/ctype_filesystem.test:6
SET CHARACTER SET default;
--#
-- source: t/ctype_gb18030.test:7
SET @test_character_set= 'gb18030';
--#
-- source: t/ctype_gb18030.test:8
SET @test_collation= 'gb18030_chinese_ci';
--#
-- source: t/ctype_gb18030.test:12
SET collation_connection='gb18030_chinese_ci';
--#
-- source: t/ctype_gb18030.test:18
SET collation_connection='gb18030_bin';
--#
-- source: t/ctype_gb18030.test:55
CREATE TABLE t1 (c1 TEXT not null, c2 TEXT not null) CHARACTER SET gb18030;
--#
-- source: t/ctype_gb18030.test:56
ALTER TABLE t1 CHANGE c1 c1 MEDIUMTEXT CHARACTER SET gb18030 NOT NULL;
--#
-- source: t/ctype_gb18030.test:66
CREATE TABLE t1(a MEDIUMTEXT CHARACTER SET gb18030,
                b MEDIUMTEXT CHARACTER SET big5);
--#
-- source: t/ctype_gb18030.test:68
INSERT INTO t1 VALUES
  (REPEAT(0x1125,200000), REPEAT(0x1125,200000)), ('', ''), ('', '');
--#
-- source: t/ctype_gb18030.test:71
SELECT a FROM t1 GROUP BY 1 LIMIT 1 INTO @nullll;
--#
-- source: t/ctype_gb18030.test:72
SELECT b FROM t1 GROUP BY 1 LIMIT 1 INTO @nullll;
--#
-- source: t/ctype_gb18030.test:79
SET collation_connection=gb18030_chinese_ci;
--#
-- source: t/ctype_gb18030.test:86
SET collation_connection=gb18030_bin;
--#
-- source: t/ctype_gb18030.test:103
SET collation_connection=gb18030_unicode_520_ci;
--#
-- source: t/ctype_gb18030.test:106
SET NAMES gb18030 COLLATE gb18030_unicode_520_ci;
--#
-- source: t/ctype_gb18030.test:107
SELECT 1 gb18030_unicode_520_ci;
--#
-- source: t/ctype_gb18030.test:111
CREATE DATABASE gb18030 CHARSET=GB18030;
--#
-- source: t/ctype_gb18030.test:116
CREATE TABLE t1(C VARCHAR(100) CHARACTER SET gb18030, KEY(c(20)));
--#
-- source: t/ctype_gb18030.test:119
INSERT INTO t1 VALUES(0xC4EEC5ABBDBFA1A4B3E0B1DABBB3B9C520A1A4CBD5B6ABC6C2);
--#
-- source: t/ctype_gb18030.test:120
INSERT INTO t1 VALUES(0xB4F3BDADB6ABC8A5A3ACC0CBCCD4BEA1A1A2C7A7B9C5B7E7C1F7C8CBCEEFA1A3);
--#
-- source: t/ctype_gb18030.test:121
INSERT INTO t1 VALUES(0xB9CAC0DDCEF7B1DFA3ACC8CBB5C0CAC7A1A2C8FDB9FAD6DCC0C9B3E0B1DAA1A3);
--#
-- source: t/ctype_gb18030.test:122
INSERT INTO t1 VALUES(0xC2D2CAAFB1C0D4C6A3ACBEAACCCEC1D1B0B6A3ACBEEDC6F0C7A7B6D1D1A9A1A3);
--#
-- source: t/ctype_gb18030.test:123
INSERT INTO t1 VALUES(0xBDADC9BDC8E7BBADA3ACD2BBCAB1B6E0C9D9BAC0BDDCA3A1);
--#
-- source: t/ctype_gb18030.test:124
INSERT INTO t1 VALUES(0xD2A3CFEBB9ABE8AAB5B1C4EAA3ACD0A1C7C7B3F5BCDEC1CBA3ACD0DBD7CBD3A2B7A2A1A3);
--#
-- source: t/ctype_gb18030.test:125
INSERT INTO t1 VALUES(0xD3F0C9C8C2DABDEDA3ACCCB8D0A6BCE4A1A2E9C9E9D6BBD2B7C9D1CCC3F0A1A3);
--#
-- source: t/ctype_gb18030.test:126
INSERT INTO t1 VALUES(0xB9CAB9FAC9F1D3CEA3ACB6E0C7E9D3A6D0A6CED2A1A2D4E7C9FABBAAB7A2A1A3);
--#
-- source: t/ctype_gb18030.test:127
INSERT INTO t1 VALUES(0xC8CBBCE4C8E7C3CEA3ACD2BBE9D7BBB9F5AABDADD4C2A1A3);
--#
-- source: t/ctype_gb18030.test:137
INSERT INTO t1 VALUES(0x5373547483329330);
--#
-- source: t/ctype_gb18030.test:138
INSERT INTO t1 VALUES(0x8239AB318239AB358239AF3583308132833087348335EB39);
--#
-- source: t/ctype_gb18030.test:139
INSERT INTO t1 VALUES(0x97339631973396339733A6359831C0359831C536);
--#
-- source: t/ctype_gb18030.test:140
INSERT INTO t1 VALUES(0x9835CF329835CE359835F336);
--#
-- source: t/ctype_gb18030.test:141
INSERT INTO t1 VALUES(0x833988318339883283398539);
--#
-- source: t/ctype_gb18030.test:142
INSERT INTO t1 VALUES(0x823398318233973582339A3882348A32);
--#
-- source: t/ctype_gb18030.test:143
INSERT INTO t1 VALUES(0x8134D5318134D6328134D832);
--#
-- source: t/ctype_gb18030.test:144
INSERT INTO t1 VALUES(0x4A7320204B82339A35646566);
--#
-- source: t/ctype_gb18030.test:145
INSERT INTO t1 VALUES(0x8130883281308833);
--#
-- source: t/ctype_gb18030.test:146
INSERT INTO t1 VALUES(0xE05FE06A777682339230);
--#
-- source: t/ctype_gb18030.test:147
INSERT INTO t1 VALUES(0x814081418139FE30);
--#
-- source: t/ctype_gb18030.test:148
INSERT INTO t1 VALUES(0x81308130FEFE);
--#
-- source: t/ctype_gb18030.test:149
INSERT INTO t1 VALUES(0xE3329A35E3329A34);
--#
-- source: t/ctype_gb18030.test:150
INSERT INTO t1 VALUES(0xFE39FE39FE38FE38);
--#
-- source: t/ctype_gb18030.test:151
INSERT INTO t1 VALUES(0xFE39FE38A976);
--#
-- source: t/ctype_gb18030.test:160
INSERT INTO t1 VALUES(0x8139818F);
--#
-- source: t/ctype_gb18030.test:161
INSERT INTO t1 VALUES(0x8431A530);
--#
-- source: t/ctype_gb18030.test:162
INSERT INTO t1 VALUES(0x9030813089398130);
--#
-- source: t/ctype_gb18030.test:163
INSERT INTO t1 VALUES(0xE3329A36);
--#
-- source: t/ctype_gb18030.test:164
INSERT INTO t1 VALUES(0xA6A78586E3329A38);
--#
-- source: t/ctype_gb18030.test:165
INSERT INTO t1 VALUES(0xA69C8041);
--#
-- source: t/ctype_gb18030.test:166
INSERT INTO t1 VALUES(0xA9C6FEFF);
--#
-- source: t/ctype_gb18030.test:167
INSERT INTO t1 VALUES(0xFFFF);
--#
-- source: t/ctype_gb18030.test:168
INSERT INTO t1 VALUES(0x81408139);
--#
-- source: t/ctype_gb18030.test:169
INSERT INTO t1 VALUES(0x962B);
--#
-- source: t/ctype_gb18030.test:170
INSERT INTO t1 VALUES(0x9F37823881308156);
--#
-- source: t/ctype_gb18030.test:171
INSERT INTO t1 VALUES(0xFE35FF30);
--#
-- source: t/ctype_gb18030.test:172
INSERT INTO t1 VALUES(0x814281309CA4);
--#
-- source: t/ctype_gb18030.test:174
INSERT INTO t1 VALUES(0xFE39FE39FE39FE38);
--#
-- source: t/ctype_gb18030.test:177
UPDATE t1 SET c=0x81308130;
--#
-- source: t/ctype_gb18030.test:178
SELECT COUNT(*) FROM t1 WHERE c <> 0x81308130;
--#
-- source: t/ctype_gb18030.test:193
SELECT c, HEX(c) FROM t1 ORDER BY c;
--#
-- source: t/ctype_gb18030.test:194
SELECT c, HEX(c) FROM t1 WHERE c >= 0x8483 and c < 0xE2C4 ORDER BY c;
--#
-- source: t/ctype_gb18030.test:195
SELECT c, HEX(c) FROM t1 WHERE c LIKE 0xB0FE;
--#
-- source: t/ctype_gb18030.test:200
INSERT INTO t1 VALUES('A'), ('a'), ('1'), ('2');
--#
-- source: t/ctype_gb18030.test:211
CREATE TABLE t1 (c CHAR(1) CHARACTER SET gb18030, v VARCHAR(100) CHARACTER SET gb18030);
--#
-- source: t/ctype_gb18030.test:213
INSERT INTO t1 VALUES(0x8140, 0x81308132A6C9A6A985328338);
--#
-- source: t/ctype_gb18030.test:214
SELECT HEX(c), c, HEX(v), v FROM t1;
--#
-- source: t/ctype_gb18030.test:215
ALTER TABLE t1 ADD COLUMN t TEXT CHARACTER SET gb18030;
--#
-- source: t/ctype_gb18030.test:216
INSERT INTO t1 VALUES(0xBC81, 0x82358132FE39FE3940414281308135, 0x84678578);
--#
-- source: t/ctype_gb18030.test:217
SELECT HEX(c), c, HEX(v), v, HEX(t), t FROM t1;
--#
-- source: t/ctype_gb18030.test:222
CREATE TABLE t1 (c VARCHAR(10) CHARACTER SET gb18030);
--#
-- source: t/ctype_gb18030.test:224
INSERT INTO t1 VALUES(0x81308A3181308A3181308A3181308A3181308732);
--#
-- source: t/ctype_gb18030.test:225
INSERT INTO t1 VALUES(0x81308A3181308A318130873281308A31);
--#
-- source: t/ctype_gb18030.test:226
INSERT INTO t1 VALUES(0x81308A318130873281309636);
--#
-- source: t/ctype_gb18030.test:227
INSERT INTO t1 VALUES(0x81308A318130873281309637);
--#
-- source: t/ctype_gb18030.test:228
INSERT INTO t1 VALUES(0x81308A31813087328130963781309636);
--#
-- source: t/ctype_gb18030.test:229
INSERT INTO t1 VALUES(0x8130963681308A31);
--#
-- source: t/ctype_gb18030.test:230
INSERT INTO t1 VALUES(0xA8A581308D35);
--#
-- source: t/ctype_gb18030.test:231
INSERT INTO t1 VALUES(0x81308D35A8A5);
--#
-- source: t/ctype_gb18030.test:232
INSERT INTO t1 VALUES(0x81308D35A8A5A8A5);
--#
-- source: t/ctype_gb18030.test:234
SELECT HEX(c) FROM t1;
--#
-- source: t/ctype_gb18030.test:256
SELECT ANY_VALUE(HEX(c)), COUNT(c) FROM t1 GROUP BY c COLLATE gb18030_chinese_ci;
--#
-- source: t/ctype_gb18030.test:260
CREATE TABLE t1 (a int) ENGINE=InnoDB;
--#
-- source: t/ctype_gb18030.test:265
DROP DATABASE gb18030;
--#
-- source: t/ctype_gb18030_binlog.test:7
SET NAMES gb18030;
--#
-- source: t/ctype_gb18030_binlog.test:10
CREATE TABLE t1 (
  f1 BLOB
) DEFAULT CHARSET=gb18030;
--#
-- source: t/ctype_gb18030_conversion.test:15
INSERT INTO t1 VALUES ('0'), ('1'), ('2'), ('3'), ('4'), ('5'), ('6'), ('7');
--#
-- source: t/ctype_gb18030_conversion.test:16
INSERT INTO t1 VALUES ('8'), ('9'), ('A'), ('B'), ('C'), ('D'), ('E'), ('F');
--#
-- source: t/ctype_gb18030_conversion.test:22
CREATE TABLE t1 (code char(1)) CHARACTER SET UCS2 ENGINE=INNODB;
--#
-- source: t/ctype_gb18030_conversion.test:23
INSERT INTO t1 SELECT UNHEX(CONCAT(head, tail)) FROM head, tail ORDER BY
head, tail;
--#
-- source: t/ctype_gb18030_conversion.test:31
CREATE TABLE t2 (b VARCHAR(2));
--#
-- source: t/ctype_gb18030_conversion.test:32
INSERT INTO t2 VALUES ('0'), ('1'), ('2'), ('3'), ('4'), ('5'), ('6'), ('7');
--#
-- source: t/ctype_gb18030_conversion.test:33
INSERT INTO t2 VALUES ('8'), ('9'), ('A'), ('B'), ('C'), ('D'), ('E'), ('F');
--#
-- source: t/ctype_gb18030_conversion.test:34
CREATE TEMPORARY TABLE ch1 AS SELECT concat(b1.b, b2.b) AS ch FROM t2 b1, t2 b2;
--#
-- source: t/ctype_gb18030_conversion.test:35
CREATE TEMPORARY TABLE ch2 AS SELECT concat(b1.b, b2.b) AS ch FROM t2 b1, t2 b2;
--#
-- source: t/ctype_gb18030_conversion.test:36
CREATE TEMPORARY TABLE ch3 AS SELECT concat(b1.b, b2.b) AS ch FROM t2 b1, t2 b2;
--#
-- source: t/ctype_gb18030_conversion.test:39
CREATE TABLE t2 (code char(1)) CHARACTER SET UTF32 ENGINE=INNODB;
--#
-- source: t/ctype_gb18030_conversion.test:40
INSERT INTO t2 SELECT UNHEX(CONCAT(ch1.ch, ch2.ch, ch3.ch)) FROM ch1, ch2, ch3
WHERE (ch1.ch BETWEEN '01' AND '02') AND (ch2.ch BETWEEN '00' AND 'FF')
AND (ch3.ch BETWEEN '00' AND 'FF')
ORDER BY ch1.ch, ch2.ch, ch3.ch;
--#
-- source: t/ctype_gb18030_conversion.test:49
SET sql_mode='PAD_CHAR_TO_FULL_LENGTH';
--#
-- source: t/ctype_gb18030_conversion.test:108
SELECT COUNT(*) FROM t2;
--#
-- source: t/ctype_gb18030_conversion.test:129
CREATE TABLE t3(c CHAR(1) CHARACTER SET gb18030);
--#
-- source: t/ctype_gb18030_conversion.test:130
INSERT INTO t3 SELECT CAST(code AS CHAR CHARACTER SET gb18030) FROM t1 WHERE
code >= 0x2E80 AND code <= 0x9FC3;
--#
-- source: t/ctype_gb18030_conversion.test:132
INSERT INTO t3 SELECT CAST(code AS CHAR CHARACTER SET gb18030) FROM t2 WHERE
code >=0x20000  AND code <= 0x2B6F8;
--#
-- source: t/ctype_gb18030_conversion.test:137
SELECT COUNT(*) FROM t3 WHERE c <= 0xC981 AND c >= 0xB0A2 ORDER BY c;
--#
-- source: t/ctype_gb18030_encoding_cn.test:10
SET CHARACTER_SET_DATABASE = gb18030;
--#
-- source: t/ctype_gb18030_encoding_cn.test:15
SELECT schema_name, HEX(schema_name)
  FROM information_schema.schemata
  WHERE schema_name NOT IN ('mtr', 'sys')
  ORDER BY schema_name;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:3
SET CHARACTER_SET_DATABASE = utf8mb4;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:220
CREATE TABLE t1a (c CHAR(1) PRIMARY KEY) DEFAULT CHARSET = utf8mb4;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:221
CREATE TABLE t1b (c CHAR(1) PRIMARY KEY) DEFAULT CHARSET = utf8mb4;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:223
CREATE TABLE t2a (c CHAR(1) PRIMARY KEY) DEFAULT CHARSET = utf8mb4;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:224
CREATE TABLE t2b (c CHAR(1) PRIMARY KEY) DEFAULT CHARSET = utf8mb4;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:232
SELECT c FROM t1a WHERE c IN (SELECT c FROM t1b);
--#
-- source: t/ctype_gb18030_encoding_utf8.test:233
SELECT c FROM t1a WHERE EXISTS (SELECT c FROM t1b WHERE t1a.c = t1b.c);
--#
-- source: t/ctype_gb18030_encoding_utf8.test:234
SELECT c FROM t1a WHERE NOT EXISTS (SELECT c FROM t1b WHERE t1a.c = t1b.c);
--#
-- source: t/ctype_gb18030_encoding_utf8.test:236
SELECT c FROM t2a WHERE c IN (SELECT c FROM t2b);
--#
-- source: t/ctype_gb18030_encoding_utf8.test:237
SELECT c FROM t2a WHERE EXISTS (SELECT c FROM t2b WHERE t2a.c = t2b.c);
--#
-- source: t/ctype_gb18030_encoding_utf8.test:238
SELECT c FROM t2a WHERE NOT EXISTS (SELECT c FROM t2b WHERE t2a.c = t2b.c);
--#
-- source: t/ctype_gb18030_encoding_utf8.test:242
SELECT * FROM t1a JOIN t1b;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:244
SELECT * FROM t1a INNER JOIN t1b;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:246
SELECT * FROM t1a JOIN t1b USING (c);
--#
-- source: t/ctype_gb18030_encoding_utf8.test:248
SELECT * FROM t1a INNER JOIN t1b USING (c);
--#
-- source: t/ctype_gb18030_encoding_utf8.test:250
SELECT * FROM t1a CROSS JOIN t1b;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:252
SELECT * FROM t1a LEFT JOIN t1b USING (c);
--#
-- source: t/ctype_gb18030_encoding_utf8.test:254
SELECT * FROM t1a LEFT JOIN t1b ON (t1a.c = t1b.c);
--#
-- source: t/ctype_gb18030_encoding_utf8.test:256
SELECT * FROM t1b RIGHT JOIN t1a USING (c);
--#
-- source: t/ctype_gb18030_encoding_utf8.test:258
SELECT * FROM t1b RIGHT JOIN t1a ON (t1a.c = t1b.c);
--#
-- source: t/ctype_gb18030_encoding_utf8.test:261
SELECT * FROM t2a JOIN t2b;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:263
SELECT * FROM t2a INNER JOIN t2b;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:265
SELECT * FROM t2a JOIN t2b USING (c);
--#
-- source: t/ctype_gb18030_encoding_utf8.test:267
SELECT * FROM t2a INNER JOIN t2b USING (c);
--#
-- source: t/ctype_gb18030_encoding_utf8.test:269
SELECT * FROM t2a CROSS JOIN t2b;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:271
SELECT * FROM t2a LEFT JOIN t2b USING (c);
--#
-- source: t/ctype_gb18030_encoding_utf8.test:273
SELECT * FROM t2a LEFT JOIN t2b ON (t2a.c = t2b.c);
--#
-- source: t/ctype_gb18030_encoding_utf8.test:275
SELECT * FROM t2b RIGHT JOIN t2a USING (c);
--#
-- source: t/ctype_gb18030_encoding_utf8.test:277
SELECT * FROM t2b RIGHT JOIN t2a ON (t2a.c = t2b.c);
--#
-- source: t/ctype_gb18030_encoding_utf8.test:279
DROP TABLE t1a, t1b, t2a, t2b;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:358
CREATE TABLE t1 (c VARCHAR(10)) DEFAULT CHARSET = utf8mb4;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:361
SELECT c, COUNT(c) FROM t1 GROUP BY c;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:366
CREATE TABLE t1 (c1 CHAR(3)) DEFAULT CHARSET = utf8mb4;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:367
CREATE TABLE t2 (c1 CHAR(3)) DEFAULT CHARSET = utf8mb4;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:369
CREATE TABLE t4 (c1 CHAR(3)) DEFAULT CHARSET = utf8mb4;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:371
INSERT INTO t1 VALUES ('xxx');
--#
-- source: t/ctype_gb18030_encoding_utf8.test:373
INSERT INTO t3 VALUES ('x', 'x', 'x'), ('x', 'x', 'x'), ('y', 'y', 'y'), ('y', 'y', 'y'), ('z', 'z', 'z'), ('z', 'z', 'z');
--#
-- source: t/ctype_gb18030_encoding_utf8.test:378
PREPARE stmt1 FROM 'SELECT ? FROM t3';
--#
-- source: t/ctype_gb18030_encoding_utf8.test:379
PREPARE stmt2 FROM 'SELECT * FROM t3 ORDER BY ?';
--#
-- source: t/ctype_gb18030_encoding_utf8.test:380
PREPARE stmt3 FROM 'SELECT COUNT(*) FROM t3 GROUP BY ?';
--#
-- source: t/ctype_gb18030_encoding_utf8.test:382
PREPARE stmt4 FROM 'SELECT CHAR_LENGTH(?)';
--#
-- source: t/ctype_gb18030_encoding_utf8.test:383
PREPARE stmt5 FROM 'SELECT CHARSET(?)';
--#
-- source: t/ctype_gb18030_encoding_utf8.test:384
PREPARE stmt6 FROM 'SELECT INSERT(c1,1,1,?) FROM t1';
--#
-- source: t/ctype_gb18030_encoding_utf8.test:385
PREPARE stmt7 FROM 'SELECT INSTR(c1,?) FROM t2';
--#
-- source: t/ctype_gb18030_encoding_utf8.test:386
PREPARE stmt8 FROM 'SELECT LOCATE(?,c1) FROM t2';
--#
-- source: t/ctype_gb18030_encoding_utf8.test:387
PREPARE stmt9 FROM 'SELECT LPAD(c1,9,?) FROM t1';
--#
-- source: t/ctype_gb18030_encoding_utf8.test:388
PREPARE stmt10 FROM 'SELECT REPLACE(c1,?,\'x\') FROM t2';
--#
-- source: t/ctype_gb18030_encoding_utf8.test:389
PREPARE stmt11 FROM 'SELECT REPLACE(c1,\'x\',?) FROM t1';
--#
-- source: t/ctype_gb18030_encoding_utf8.test:390
PREPARE stmt12 FROM 'SELECT RPAD(c1,9,?) FROM t1';
--#
-- source: t/ctype_gb18030_encoding_utf8.test:392
PREPARE stmt13 FROM 'UPDATE t4 SET c1=\'x\' WHERE c1=?';
--#
-- source: t/ctype_gb18030_encoding_utf8.test:393
PREPARE stmt14 FROM 'UPDATE t4 SET c1=? WHERE c1=\'x\'';
--#
-- source: t/ctype_gb18030_encoding_utf8.test:397
EXECUTE stmt1 USING @arg;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:399
EXECUTE stmt2 USING @arg;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:401
EXECUTE stmt3 USING @arg;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:403
EXECUTE stmt4 USING @arg;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:405
EXECUTE stmt5 USING @arg;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:407
EXECUTE stmt6 USING @arg;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:409
EXECUTE stmt7 USING @arg;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:411
EXECUTE stmt8 USING @arg;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:413
EXECUTE stmt9 USING @arg;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:415
EXECUTE stmt10 USING @arg;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:417
EXECUTE stmt11 USING @arg;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:419
EXECUTE stmt12 USING @arg;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:421
EXECUTE stmt13 USING @arg;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:425
EXECUTE stmt14 USING @arg;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:500
DEALLOCATE PREPARE stmt1;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:501
DEALLOCATE PREPARE stmt2;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:502
DEALLOCATE PREPARE stmt3;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:503
DEALLOCATE PREPARE stmt4;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:504
DEALLOCATE PREPARE stmt5;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:505
DEALLOCATE PREPARE stmt6;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:506
DEALLOCATE PREPARE stmt7;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:507
DEALLOCATE PREPARE stmt8;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:508
DEALLOCATE PREPARE stmt9;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:509
DEALLOCATE PREPARE stmt10;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:510
DEALLOCATE PREPARE stmt11;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:511
DEALLOCATE PREPARE stmt12;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:512
DEALLOCATE PREPARE stmt13;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:513
DEALLOCATE PREPARE stmt14;
--#
-- source: t/ctype_gb18030_ligatures.test:2
SET collation_connection='gb18030_unicode_520_ci';
--#
-- source: t/ctype_gb18030_ligatures.test:5
CREATE TABLE t1(C CHAR(10) CHARACTER SET gb18030 COLLATE gb18030_unicode_520_ci, UNIQUE KEY(c));
--#
-- source: t/ctype_gb18030_ligatures.test:352
CREATE TABLE t1 (c1 CHAR(20), c2 CHAR(20)) CHARACTER SET gb18030 COLLATE gb18030_unicode_520_ci;
--#
-- source: t/ctype_gb18030_ligatures.test:355
SELECT * FROM t1 WHERE c1 = c2;
--#
-- source: t/ctype_gb18030_ligatures.test:360
CREATE TABLE t1 (c CHAR(10), KEY(c)) CHARACTER SET gb18030 COLLATE gb18030_unicode_520_ci;
--#
-- source: t/ctype_gb18030_ligatures.test:383
SELECT c, hex(c) FROM t1 ORDER BY c, hex(c) ASC;
--#
-- source: t/ctype_gb18030_ligatures.test:384
SELECT c, hex(c) FROM t1 ORDER BY c, hex(c) DESC;
--#
-- source: t/ctype_gb18030_ligatures.test:387
SELECT c, hex(c) FROM t1 WHERE c = 'FFI';
--#
-- source: t/ctype_gb18030_ligatures.test:389
SELECT c, hex(c) FROM t1 WHERE c > 'FFI';
--#
-- source: t/ctype_gb18030_ligatures.test:391
SELECT c, hex(c) FROM t1 WHERE c > 'FF';
--#
-- source: t/ctype_gb18030_ligatures.test:393
SELECT c, hex(c) FROM t1 WHERE c <= 'FFL' AND c > 'FF';
--#
-- source: t/ctype_gb18030_ligatures.test:395
SELECT c, hex(c) FROM t1 WHERE c LIKE 'FF%';
--#
-- source: t/ctype_gb18030_ligatures.test:397
SELECT c, hex(c) FROM t1 WHERE c LIKE '%L';
--#
-- source: t/ctype_gb2312.test:10
SET @test_character_set= 'gb2312';
--#
-- source: t/ctype_gb2312.test:11
SET @test_collation= 'gb2312_chinese_ci';
--#
-- source: t/ctype_gb2312.test:14
SET NAMES gb2312;
--#
-- source: t/ctype_gb2312.test:15
SET collation_connection='gb2312_chinese_ci';
--#
-- source: t/ctype_gb2312.test:21
SET collation_connection='gb2312_bin';
--#
-- source: t/ctype_gb2312.test:31
CREATE TABLE t1 (a text) character set gb2312;
--#
-- source: t/ctype_gb2312.test:32
INSERT INTO t1 VALUES (0xA2A1),(0xD7FE);
--#
-- source: t/ctype_gb2312.test:50
SET collation_connection=gb2312_chinese_ci;
--#
-- source: t/ctype_gb2312.test:146
set names gb2312;
--#
-- source: t/ctype_gb2312.test:150
set collation_connection=gb2312_bin;
--#
-- source: t/ctype_gbk.test:13
SET @test_character_set= 'gbk';
--#
-- source: t/ctype_gbk.test:14
SET @test_collation= 'gbk_chinese_ci';
--#
-- source: t/ctype_gbk.test:17
SET NAMES gbk;
--#
-- source: t/ctype_gbk.test:18
SET collation_connection='gbk_chinese_ci';
--#
-- source: t/ctype_gbk.test:24
SET collation_connection='gbk_bin';
--#
-- source: t/ctype_gbk.test:35
CREATE TABLE t1 (a text) character set gbk;
--#
-- source: t/ctype_gbk.test:36
INSERT INTO t1 VALUES (0xA3A0),(0xA1A1);
--#
-- source: t/ctype_gbk.test:55
create table t1 (c1 text not null, c2 text not null) character set gbk;
--#
-- source: t/ctype_gbk.test:56
alter table t1 change c1 c1 mediumtext  character set gbk not null;
--#
-- source: t/ctype_gbk.test:68
CREATE TABLE t1(a MEDIUMTEXT CHARACTER SET gbk,
                b MEDIUMTEXT CHARACTER SET big5);
--#
-- source: t/ctype_gbk.test:92
SET collation_connection=gbk_chinese_ci;
--#
-- source: t/ctype_gbk.test:187
set names gbk;
--#
-- source: t/ctype_gbk.test:193
set collation_connection=gbk_bin;
--#
-- source: t/ctype_gbk_binlog.test:8
CREATE TABLE t1 (
  f1 BLOB
) DEFAULT CHARSET=gbk;
--#
-- source: t/ctype_hebrew.test:10
SET NAMES hebrew;
--#
-- source: t/ctype_hebrew.test:11
CREATE TABLE t1 (a char(1)) DEFAULT CHARSET=hebrew;
--#
-- source: t/ctype_hebrew.test:12
INSERT INTO t1 VALUES (0xFD),(0xFE);
--#
-- source: t/ctype_hebrew.test:13
ALTER TABLE t1 CONVERT TO CHARACTER SET utf8mb3;
--#
-- source: t/ctype_hebrew.test:14
SELECT HEX(a) FROM t1;
--#
-- source: t/ctype_latin1.test:18
CREATE TABLE t1 (a char(1) character set latin1);
--#
-- source: t/ctype_latin1.test:19
INSERT INTO t1 VALUES (0x00),(0x01),(0x02),(0x03),(0x04),(0x05),(0x06),(0x07);
--#
-- source: t/ctype_latin1.test:20
INSERT INTO t1 VALUES (0x08),(0x09),(0x0A),(0x0B),(0x0C),(0x0D),(0x0E),(0x0F);
--#
-- source: t/ctype_latin1.test:21
INSERT INTO t1 VALUES (0x10),(0x11),(0x12),(0x13),(0x14),(0x15),(0x16),(0x17);
--#
-- source: t/ctype_latin1.test:22
INSERT INTO t1 VALUES (0x18),(0x19),(0x1A),(0x1B),(0x1C),(0x1D),(0x1E),(0x1F);
--#
-- source: t/ctype_latin1.test:23
INSERT INTO t1 VALUES (0x20),(0x21),(0x22),(0x23),(0x24),(0x25),(0x26),(0x27);
--#
-- source: t/ctype_latin1.test:24
INSERT INTO t1 VALUES (0x28),(0x29),(0x2A),(0x2B),(0x2C),(0x2D),(0x2E),(0x2F);
--#
-- source: t/ctype_latin1.test:25
INSERT INTO t1 VALUES (0x30),(0x31),(0x32),(0x33),(0x34),(0x35),(0x36),(0x37);
--#
-- source: t/ctype_latin1.test:26
INSERT INTO t1 VALUES (0x38),(0x39),(0x3A),(0x3B),(0x3C),(0x3D),(0x3E),(0x3F);
