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
-- source: t/partition_innodb.test:379
SET autocommit = 0;
--#
-- source: t/partition_innodb.test:381
UPDATE t1 SET DATA = data*2 WHERE id = 3;
--#
-- source: t/partition_innodb.test:390
UPDATE t1 SET data = data*2 WHERE data = 2;
--#
-- source: t/partition_innodb.test:399
SET @@session.transaction_isolation = @old_transaction_isolation;
--#
-- source: t/partition_innodb.test:400
SET autocommit = default;
--#
-- source: t/partition_innodb.test:408
CREATE TABLE t1 (
  a INT,
  b INT,
  PRIMARY KEY (a),
  INDEX (b))
ENGINE InnoDB
PARTITION BY HASH(a)
PARTITIONS 3;
--#
-- source: t/partition_innodb.test:417
INSERT INTO t1 VALUES (0,0),(4,0),(2,0);
--#
-- source: t/partition_innodb.test:418
SELECT a FROM t1 WHERE b = 0 ORDER BY a ASC;
--#
-- source: t/partition_innodb.test:419
SELECT a FROM t1 WHERE b = 0 ORDER BY a DESC;
--#
-- source: t/partition_innodb.test:424
CREATE TABLE t1 (
  a VARCHAR(600),
  b VARCHAR(600),
  PRIMARY KEY (a),
  INDEX (b))
ENGINE InnoDB
PARTITION BY KEY(a)
PARTITIONS 3;
--#
-- source: t/partition_innodb.test:433
INSERT INTO t1 VALUES (concat(repeat('MySQL',100),'1'),repeat('0',257));
--#
-- source: t/partition_innodb.test:434
INSERT INTO t1 VALUES (concat(repeat('MySQL',100),'3'),repeat('0',257));
--#
-- source: t/partition_innodb.test:435
INSERT INTO t1 VALUES (concat(repeat('MySQL',100),'2'),repeat('0',257));
--#
-- source: t/partition_innodb.test:436
SELECT right(a,1) FROM t1 WHERE b = repeat('0',257) ORDER BY a ASC;
--#
-- source: t/partition_innodb.test:437
SELECT right(a,1) FROM t1 WHERE b = repeat('0',257) ORDER BY a DESC;
--#
-- source: t/partition_innodb.test:446
create table t1 (a int) engine=innodb partition by hash(a) ;
--#
-- source: t/partition_innodb.test:458
create table t1 (a int)
engine = innodb
partition by key (a);
--#
-- source: t/partition_innodb.test:476
create table t1 (a int auto_increment primary key)
engine = innodb
partition by key (a);
--#
-- source: t/partition_innodb.test:485
insert into t1 values (NULL), (NULL), (NULL), (NULL);
--#
-- source: t/partition_innodb.test:508
alter table t1 rebuild partition p1;
--#
-- source: t/partition_innodb.test:525
explain select * from t1
where a between '2006-01-01' and '2007-06-01';
--#
-- source: t/partition_innodb.test:533
create table t1 (a int)
engine = x
partition by key (a);
--#
-- source: t/partition_innodb.test:543
alter table t1 engine = x;
--#
-- source: t/partition_innodb.test:564
insert into t1 (time, first_name, last_name) values ('2007-02-07', 'Q', 'Robert'),
('2007-02-07', 'Mark', 'Nate'), ('2007-02-07', 'Nate', 'Oscar'),
('2007-02-07', 'Zack', 'Alice'), ('2007-02-07', 'Jack', 'Kathy'),
('2007-02-06', 'Alice', 'Alice'), ('2007-02-06', 'Brian', 'Charles'),
('2007-02-06', 'Charles', 'David'), ('2007-02-06', 'David', 'Eric'),
('2007-02-07', 'Hector', 'Isaac'), ('2007-02-07', 'Oscar', 'Patricia'),
('2007-02-07', 'Patricia', 'Q'), ('2007-02-07', 'X', 'Yuri'),
('2007-02-07', 'Robert', 'Shawn'), ('2007-02-07', 'Kathy', 'Lois'),
('2007-02-07', 'Eric', 'Francis'), ('2007-02-06', 'Shawn', 'Theron'),
('2007-02-06', 'U', 'Vincent'), ('2007-02-06', 'Francis', 'George'),
('2007-02-06', 'George', 'Hector'), ('2007-02-06', 'Vincent', 'Walter'),
('2007-02-06', 'Walter', 'X'), ('2007-02-07', 'Lois', 'Mark'),
('2007-02-07', 'Yuri', 'Zack'), ('2007-02-07', 'Isaac', 'Jack'),
('2007-02-07', 'Sharon', 'Mark'), ('2007-02-07', 'Michael', 'Michelle'),
('2007-02-07', 'Derick', 'Nathan'), ('2007-02-07', 'Peter', 'Xavier'),
('2007-02-07', 'Fred', 'Harold'), ('2007-02-07', 'Katherine', 'Lisa'),
('2007-02-07', 'Tom', 'Rina'), ('2007-02-07', 'Jerry', 'Victor'),
('2007-02-07', 'Alexander', 'Terry'), ('2007-02-07', 'Justin', 'John'),
('2007-02-07', 'Greg', 'Ernest'), ('2007-02-07', 'Robert', 'Q'),
('2007-02-07', 'Nate', 'Mark'), ('2007-02-07', 'Oscar', 'Nate'),
('2007-02-07', 'Alice', 'Zack'), ('2007-02-07', 'Kathy', 'Jack'),
('2007-02-06', 'Alice', 'Alice'), ('2007-02-06', 'Charles', 'Brian'),
('2007-02-06', 'David', 'Charles'), ('2007-02-06', 'Eric', 'David'),
('2007-02-07', 'Isaac', 'Hector'), ('2007-02-07', 'Patricia', 'Oscar'),
('2007-02-07', 'Q', 'Patricia'), ('2007-02-07', 'Yuri', 'X'),
('2007-02-07', 'Shawn', 'Robert'), ('2007-02-07', 'Lois', 'Kathy'),
('2007-02-07', 'Francis', 'Eric'), ('2007-02-06', 'Theron', 'Shawn'),
('2007-02-06', 'Vincent', 'U'), ('2007-02-06', 'George', 'Francis'),
('2007-02-06', 'Hector', 'George'), ('2007-02-06', 'Walter', 'Vincent'),
('2007-02-06', 'X', 'Walter'), ('2007-02-07', 'Mark', 'Lois'),
('2007-02-07', 'Zack', 'Yuri'), ('2007-02-07', 'Jack', 'Isaac'),
('2007-02-07', 'Mark', 'Sharon'), ('2007-02-07', 'Michelle', 'Michael'),
('2007-02-07', 'Nathan', 'Derick'), ('2007-02-07', 'Xavier', 'Peter'),
('2007-02-07', 'Harold', 'Fred'), ('2007-02-07', 'Lisa', 'Katherine'),
('2007-02-07', 'Rina', 'Tom'), ('2007-02-07', 'Victor', 'Jerry'),
('2007-02-07', 'Terry', 'Alexander'), ('2007-02-07', 'John', 'Justin'),
('2007-02-07', 'Ernest', 'Greg');
--#
-- source: t/partition_innodb.test:602
SELECT * FROM t1 WHERE first_name='Andy' OR last_name='Jake';
--#
-- source: t/partition_innodb.test:609
CREATE TABLE t1 (a DOUBLE NOT NULL, KEY(a)) ENGINE=InnoDB
PARTITION BY KEY(a) PARTITIONS 10;
--#
-- source: t/partition_innodb.test:621
CREATE INDEX i1 ON t1 (a);
--#
-- source: t/partition_innodb.test:641
INSERT INTO t1 VALUES (1, '2001-01-01'), (2, '2002-02-02'), (3, '2003-03-03');
--#
-- source: t/partition_innodb.test:649
ALTER TABLE t1 REORGANIZE PARTITION pMAX INTO
(PARTITION p3 VALUES LESS THAN (3),
 PARTITION pMAX VALUES LESS THAN MAXVALUE);
--#
-- source: t/partition_innodb.test:673
CREATE TABLE t1 (i1 int NOT NULL primary key, f1 int) ENGINE = InnoDB
    PARTITION BY HASH(i1) PARTITIONS 2;
--#
-- source: t/partition_innodb.test:678
SELECT * FROM t1 WHERE i1 = ( SELECT i1 FROM t1 WHERE f1=0 LIMIT 1 );
--#
-- source: t/partition_innodb.test:692
CREATE TABLE t1 (a INT, b TIMESTAMP DEFAULT '0000-00-00 00:00:00')
  ENGINE=INNODB PARTITION BY LINEAR HASH (a) PARTITIONS 1;
--#
-- source: t/partition_innodb.test:694
SET @old_mode = @@sql_mode;
--#
-- source: t/partition_innodb.test:697
SET SESSION sql_mode = @old_mode;
--#
-- source: t/partition_innodb.test:708
CREATE TABLE t1 (a bigint not null, b int not null, PRIMARY KEY (a))
  ENGINE = InnoDB PARTITION BY KEY(a) PARTITIONS 2;
--#
-- source: t/partition_innodb.test:710
INSERT INTO t1 values (0,1), (1,2);
--#
-- source: t/partition_innodb.test:714
ALTER TABLE t1 ADD UNIQUE KEY (b);
--#
-- source: t/partition_innodb.test:724
CREATE TABLE t1 (a int, PRIMARY KEY (a)) ENGINE=InnoDB
PARTITION BY HASH (a) PARTITIONS 2;
--#
-- source: t/partition_innodb.test:760
CREATE TABLE t1
(a INT,
 b INT,
 PRIMARY KEY (a))
ENGINE = InnoDB
PARTITION BY HASH (a) PARTITIONS 3;
--#
-- source: t/partition_innodb.test:769
ALTER TABLE t1 ADD INDEX idx1 (b);
--#
-- source: t/partition_innodb.test:774
SELECT b FROM t1 WHERE b = 0;
--#
-- source: t/partition_innodb.test:785
CREATE TABLE t1
(a INT,
 b INT,
 PRIMARY KEY (a))
ENGINE = InnoDB;
--#
-- source: t/partition_innodb.test:811
CREATE TABLE t1 (
f1 INT(11) NOT NULL,
f2 INT(11) NOT NULL
)
ENGINE=InnoDB
PARTITION BY KEY (f1,f2) PARTITIONS 2;
--#
-- source: t/partition_innodb.test:817
INSERT INTO t1 VALUES (9585,5);
--#
-- source: t/partition_innodb.test:819
ALTER TABLE t1 CHANGE f1 f1 INT AFTER f2, ALGORITHM=INPLACE;
--#
-- source: t/partition_innodb.test:822
CREATE TABLE t2 (
f1 INT(11) NOT NULL,
f2 INT(11) NOT NULL,
f3 INT(11) NOT NULL,
f4 INT(11) NOT NULL
)
ENGINE=InnoDB
PARTITION BY KEY (f2,f3) PARTITIONS 2;
--#
-- source: t/partition_innodb.test:830
INSERT INTO t2 VALUES (10,9585,5,20);
--#
-- source: t/partition_innodb.test:832
ALTER TABLE t2 CHANGE f3 f3 INT AFTER f4, ALGORITHM=INPLACE;
--#
-- source: t/partition_innodb.test:837
ALTER TABLE t2 CHANGE f3 f3 INT AFTER f1, ALGORITHM=INPLACE;
--#
-- source: t/partition_innodb.test:840
ALTER TABLE t2 CHANGE f4 f4 INT AFTER f3, ALGORITHM=INPLACE;
--#
-- source: t/partition_innodb.test:844
ALTER TABLE t2 CHANGE f1 f1 INT AFTER f4, ALGORITHM=INPLACE;
--#
-- source: t/partition_innodb.test:848
ALTER TABLE t2 CHANGE f1 f1 INT AFTER f2, ALGORITHM=INPLACE;
--#
-- source: t/partition_innodb.test:853
ALTER TABLE t2 CHANGE f2 f2 INT AFTER f4, ALGORITHM=INPLACE;
--#
-- source: t/partition_innodb.test:863
insert into t3 values (90,120);
--#
-- source: t/partition_innodb.test:864
insert into t3 values (120,300);
--#
-- source: t/partition_innodb.test:865
ALTER TABLE t3 CHANGE f1 f1 int AFTER f2, ALGORITHM=INPLACE;
--#
-- source: t/partition_innodb.test:866
CHECK TABLE t3;
--#
-- source: t/partition_innodb.test:869
CREATE TABLE t4 (
f1 INT(11) NOT NULL,
f2 INT(11) NOT NULL
)
ENGINE=InnoDB
PARTITION BY HASH (MOD(f1,f2)) PARTITIONS 2;
--#
-- source: t/partition_innodb.test:875
INSERT INTO t4 VALUES (9585,5);
--#
-- source: t/partition_innodb.test:876
ALTER TABLE t4 CHANGE f1 f1 INT AFTER f2, ALGORITHM=INPLACE;
--#
-- source: t/partition_innodb.test:877
CHECK TABLE t4;
--#
-- source: t/partition_innodb.test:890
INSERT INTO t5 VALUES (1,20000);
--#
-- source: t/partition_innodb.test:891
ALTER TABLE t5 CHANGE f1 f1 INT AFTER f2, ALGORITHM=INPLACE;
--#
-- source: t/partition_innodb.test:906
INSERT INTO t6 VALUES (9585,5);
--#
-- source: t/partition_innodb.test:909
ALTER TABLE t6 CHANGE a a INT AFTER b, ALGORITHM=INPLACE;
--#
-- source: t/partition_innodb.test:912
CREATE TABLE t7 (
f1 INT(11) NOT NULL,
f2 INT(11) NOT NULL,
f3 INT(11) NOT NULL,
f4 INT(11) NOT NULL,
f5 INT(11) NOT NULL

)
ENGINE=InnoDB
PARTITION BY KEY (f1,f5) PARTITIONS 2;
--#
-- source: t/partition_innodb.test:922
INSERT INTO t7 VALUES (9585,10,20,10,5);
--#
-- source: t/partition_innodb.test:924
ALTER TABLE t7 CHANGE f5 f5 INT AFTER f3, ALGORITHM=INPLACE;
--#
-- source: t/partition_innodb.test:925
CHECK TABLE t7;
--#
-- source: t/partition_innodb.test:927
ALTER TABLE t7 CHANGE f5 f5 INT AFTER f2, ALGORITHM=INPLACE;
--#
-- source: t/partition_innodb.test:931
ALTER TABLE t7 CHANGE f1 f1 INT AFTER f4, ALGORITHM=INPLACE;
--#
-- source: t/partition_innodb.test:933
DROP TABLE t1,t2,t3,t4,t5,t6,t7;
--#
-- source: t/partition_innodb.test:940
CREATE TABLE t1 (a int, b int, primary key (a), key (b))
ENGINE = InnoDB
PARTITION BY HASH (a) PARTITIONS 3;
--#
-- source: t/partition_innodb.test:943
INSERT INTO t1 VALUES (1,1),(2,1),(3,3),(4,1),(5,3),(6,1),(7,1),(8,1),(9,4),
(10,1),(11,3),(12,1),(13,3),(14,1),(15,1),(16,3),(17,1),(18,1),(19,1),(20,3);
--#
-- source: t/partition_innodb.test:945
EXPLAIN SELECT * FROM t1 WHERE b = 4;
--#
-- source: t/partition_innodb.test:947
INSERT INTO t1 VALUES (21,1),(22,1),(23,3),(24,1);
--#
-- source: t/partition_innodb.test:956
CREATE TABLE t1
(a int NOT NULL,
 b int NOT NULL,
 c varchar(10) NOT NULL,
 INDEX(a),
 UNIQUE KEY  (c(5), a, b)
)
ENGINE=InnoDB
PARTITION BY HASH (b) PARTITIONS 2;
--#
-- source: t/partition_innodb.test:965
SELECT * FROM t1 WHERE a = '92' AND c = '0.73';
--#
-- source: t/partition_innodb.test:966
SELECT * FROM t1 WHERE a = '1224';
--#
-- source: t/partition_innodb.test:972
CREATE TABLE t1
(
  a int NOT NULL,
  b int NOT NULL DEFAULT 2,
  c int NOT NULL DEFAULT 3,
  PRIMARY KEY (a),
  INDEX i2(b),
  INDEX i3(c)
)
ENGINE = InnoDB
PARTITION BY HASH (a) PARTITIONS 3;
--#
-- source: t/partition_innodb.test:985
INSERT INTO t1 (a) SELECT a+8 FROM t1;
--#
-- source: t/partition_innodb.test:987
UPDATE t1 SET b=a,c=a;
--#
-- source: t/partition_innodb.test:992
EXPLAIN SELECT * FROM t1 WHERE a=3 OR b=4;
--#
-- source: t/partition_innodb.test:994
SELECT * FROM t1 WHERE a=3 OR b=4;
--#
-- source: t/partition_innodb.test:1000
CREATE TABLE t1 (a int)
PARTITION BY LINEAR HASH (a) PARTITIONS 8;
--#
-- source: t/partition_innodb.test:1003
ALTER TABLE t1 COALESCE PARTITION 2;
--#
-- source: t/partition_innodb.test:1019
SELECT COUNT(*) FROM INFORMATION_SCHEMA.TABLES WHERE
CREATE_TIME IS NOT NULL AND TABLE_NAME='t1';
--#
-- source: t/partition_innodb.test:1028
SELECT COUNT(*) FROM INFORMATION_SCHEMA.TABLES WHERE
CREATE_TIME IS NOT NULL AND UPDATE_TIME IS NOT NULL
AND TABLE_NAME='t1' OR FALSE;
--#
-- source: t/partition_innodb.test:1084
ALTER TABLE t1 REBUILD PARTITION ALL;
--#
-- source: t/partition_innodb.test:1093
ALTER TABLE t1 ADD extracol VARCHAR(32) NULL;
--#
-- source: t/partition_innodb.test:1208
call mtr.add_suppression("Missing .ibd file for table");
--#
-- source: t/partition_innodb.test:1211
CREATE TABLE t1(c1 INT,c2 CHAR (1),c3 DATE) ENGINE=InnoDB PARTITION BY HASH
(TO_DAYS(c3)) PARTITIONS 12;
--#
-- source: t/partition_innodb.test:1216
SELECT COUNT(*)FROM t1,t1 AS b WHERE t1.c1=''AND t1.c2=b.c1;
--#
-- source: t/partition_innodb.test:1229
SELECT COUNT(*)FROM t2,t2 AS b WHERE t2.c1=''AND t2.c2=b.c1;
--#
-- source: t/partition_innodb.test:1239
SELECT * FROM t1 WHERE (a = 1 and b = 1 and c = 'b') OR (a > 2) ORDER BY a DESC;
--#
-- source: t/partition_innodb.test:1245
SELECT * FROM t WHERE dttm > '2017-01-19' ORDER BY id DESC;
--#
-- source: t/partition_innodb.test:1247
DROP TABLE t,t1;
--#
-- source: t/partition_innodb.test:1277
insert into test12 values('Tom1',20,1,'2017-08-25 12:12:12',1),
('Tom2',21,1,'2017-08-25 12:12:12',1),
('Tom3',23,1,'2017-08-25 12:12:12',1),
('Tom4',24,1,'2017-08-25 12:11:12',1),
('Tom5',25,1,'2017-08-25 11:12:12',1),
('Tom6',26,1,'2017-08-25 12:12:11',1),
('Tom7',27,1,'2017-08-25 12:13:11',1);
--#
-- source: t/partition_innodb.test:1284
ANALYZE TABLE test12;
--#
-- source: t/partition_innodb.test:1286
update test12 set grade=3,date=now()  where age>22 and age<24 and
partition_id=1;
--#
-- source: t/partition_innodb.test:1290
update test12 set grade=1,date=now()  where age=21 and
partition_id=1;
--#
-- source: t/partition_innodb.test:1294
update test12 set grade=0,date=now()  where age=20 and
partition_id=1;
--#
-- source: t/partition_innodb.test:1301
drop table test12;
--#
-- source: t/partition_innodb.test:1316
INSERT INTO t1 VALUES('11', '11111', '1984-11-16',
'2008-11-16'), ('12', '11112', '1985-11-16', '2008-11-16'),
('13', '11113', '1986-11-16', '2008-11-16');
--#
-- source: t/partition_innodb.test:1321
SELECT TABLE_NAME, COUNT(UPDATE_TIME) FROM INFORMATION_SCHEMA.PARTITIONS
WHERE TABLE_SCHEMA = 'test' AND TABLE_NAME = 't1' ORDER BY
PARTITION_ORDINAL_POSITION;
--#
-- source: t/partition_innodb.test:1335
UPDATE t1 SET fld2 = 71000 WHERE fld1 = 12 AND fld3 = '1985-11-16';
--#
-- source: t/partition_innodb.test:1365
INSERT INTO t1 VALUES (1, '2018-04-25 10:18:00', '1');
--#
-- source: t/partition_innodb.test:1366
INSERT INTO t1 VALUES (2, '2018-04-25 10:18:01', '2');
--#
-- source: t/partition_innodb.test:1367
INSERT INTO t1 VALUES (3, '2018-04-25 10:18:02', '3');
--#
-- source: t/partition_innodb.test:1368
INSERT INTO t1 VALUES (4, '2018-04-25 10:18:03', '1');
--#
-- source: t/partition_innodb.test:1369
INSERT INTO t1 VALUES (5, '2018-04-25 10:18:04', '1');
--#
-- source: t/partition_innodb.test:1370
INSERT INTO t1 VALUES (6, '2018-04-25 10:18:05', '1');
--#
-- source: t/partition_innodb.test:1376
UPDATE t1 SET data = '11' WHERE id = 1;
--#
-- source: t/partition_innodb.test:1380
UPDATE t1 SET data = '22' WHERE id = 2;
--#
-- source: t/partition_innodb.test:1393
CREATE TABLE t1
(a VARCHAR(10),
 b VARCHAR(10),
 PRIMARY KEY (a DESC, b DESC),
 KEY ab_asc (a ASC, b ASC),
 KEY a_asc_b_desc (a ASC, b DESC),
 key a_desc_b_asc (a DESC, b ASC))
ENGINE = InnoDB
PARTITION BY KEY (a, b) PARTITIONS 3;
--#
-- source: t/partition_innodb.test:1402
INSERT INTO t1 VALUES ("0", "0"), ("1", "1"), ("2", "2"), ("3", "3"),
("4", "4"), ("55", "55"), ("54", "54"), ("1", "2"), ("1", "4"), ("1", "3"),
("55", "54"), ("0", "1");
--#
-- source: t/partition_innodb.test:1410
SELECT * FROM t1 FORCE INDEX (`PRIMARY`);
--#
-- source: t/partition_innodb.test:1412
SHOW STATUS WHERE Variable_name LIKE 'Handler%' AND Value >0;
--#
-- source: t/partition_innodb.test:1415
SELECT * FROM t1 FORCE INDEX (`ab_asc`);
--#
-- source: t/partition_innodb.test:1419
SELECT * FROM t1 FORCE INDEX (`a_asc_b_desc`);
--#
-- source: t/partition_innodb.test:1423
SELECT * FROM t1 FORCE INDEX (`a_desc_b_asc`);
--#
-- source: t/partition_innodb.test:1428
SELECT * FROM t1 ORDER BY a DESC, b DESC;
--#
-- source: t/partition_innodb.test:1431
SELECT * FROM t1 ORDER BY a, b;
--#
-- source: t/partition_innodb.test:1435
SELECT * FROM t1 ORDER BY a, b DESC;
--#
-- source: t/partition_innodb.test:1438
SELECT * FROM t1 ORDER BY a DESC, b;
--#
-- source: t/partition_innodb.test:1444
EXPLAIN FORMAT=JSON SELECT * FROM t1 ORDER BY a DESC, b DESC;
--#
-- source: t/partition_innodb.test:1447
EXPLAIN FORMAT=JSON SELECT * FROM t1 ORDER BY a, b;
--#
-- source: t/partition_innodb.test:1450
EXPLAIN FORMAT=JSON SELECT * FROM t1 ORDER BY a, b DESC;
--#
-- source: t/partition_innodb.test:1453
EXPLAIN FORMAT=JSON SELECT * FROM t1 ORDER BY a DESC, b;
--#
-- source: t/partition_innodb.test:1457
SELECT * FROM t1 FORCE INDEX (`PRIMARY`) ORDER BY a, b;
--#
-- source: t/partition_innodb.test:1460
SELECT * FROM t1 FORCE INDEX (`PRIMARY`) ORDER BY a DESC, b;
--#
-- source: t/partition_innodb.test:1464
SELECT * FROM t1 FORCE INDEX (`PRIMARY`) ORDER BY a, b DESC;
--#
-- source: t/partition_innodb.test:1473
EXPLAIN FORMAT=JSON SELECT * FROM t1 FORCE INDEX (`PRIMARY`) ORDER BY a, b;
--#
-- source: t/partition_innodb.test:1476
EXPLAIN FORMAT=JSON SELECT * FROM t1 FORCE INDEX (`PRIMARY`) ORDER BY a DESC, b;
--#
-- source: t/partition_innodb.test:1479
EXPLAIN FORMAT=JSON SELECT * FROM t1 FORCE INDEX (`PRIMARY`) ORDER BY a, b DESC;
--#
-- source: t/partition_innodb.test:1486
HANDLER t1 READ `PRIMARY` FIRST;
--#
-- source: t/partition_innodb.test:1491
HANDLER t1 READ `PRIMARY` LAST;
--#
-- source: t/partition_innodb.test:1495
HANDLER t1 READ ab_asc FIRST;
--#
-- source: t/partition_innodb.test:1496
HANDLER t1 READ ab_asc NEXT;
--#
-- source: t/partition_innodb.test:1500
HANDLER t1 READ ab_asc LAST;
--#
-- source: t/partition_innodb.test:1501
HANDLER t1 READ ab_asc PREV;
--#
-- source: t/partition_innodb_plugin.test:24
INSERT INTO t1 (time,id2) VALUES ('2011-07-24',1);
--#
-- source: t/partition_innodb_plugin.test:25
INSERT INTO t1 (time,id2) VALUES ('2011-07-25',1);
--#
-- source: t/partition_innodb_plugin.test:29
CREATE UNIQUE INDEX uk_time_id2 on t1(time,id2);
--#
-- source: t/partition_innodb_plugin.test:36
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* Table `test`.`t1` .* Partition.* InnoDB internal");
--#
-- source: t/partition_innodb_plugin.test:44
CREATE TABLE t1 (id INT NOT NULL
PRIMARY KEY,
user_num CHAR(10)
) ENGINE = InnoDB
KEY_BLOCK_SIZE=4
PARTITION BY HASH(id) PARTITIONS 1;
--#
-- source: t/partition_innodb_plugin.test:73
SET innodb_strict_mode = OFF;
--#
-- source: t/partition_innodb_plugin.test:80
ALTER TABLE t1 REBUILD PARTITION p0;
--#
-- source: t/partition_innodb_plugin.test:108
INSERT INTO `t``\""e` VALUES (0), (2), (6), (10), (14), (18), (22);
--#
-- source: t/partition_innodb_plugin.test:116
UPDATE `t``\""e` SET a = 16 WHERE a = 0;
--#
-- source: t/partition_innodb_plugin.test:119
UPDATE `t``\""e` SET a = 8 WHERE a = 22;
--#
-- source: t/partition_innodb_plugin.test:122
UPDATE `t``\""e` SET a = 12 WHERE a = 0;
--#
-- source: t/partition_innodb_plugin.test:132
SELECT lock_table, COUNT(*) FROM INFORMATION_SCHEMA.INNODB_LOCKS
GROUP BY lock_table;
--#
-- source: t/partition_innodb_plugin.test:134
set @old_sql_mode = @@sql_mode;
--#
-- source: t/partition_innodb_plugin.test:135
set sql_mode = 'ANSI_QUOTES';
--#
-- source: t/partition_innodb_plugin.test:139
set @@sql_mode = @old_sql_mode;
--#
-- source: t/partition_innodb_plugin.test:141
UPDATE `t``\""e` SET a = 4 WHERE a = 22;
--#
-- source: t/partition_innodb_plugin.test:150
SHOW ENGINE InnoDB STATUS;
--#
-- source: t/partition_innodb_plugin.test:163
DROP TABLE `t``\""e`;
--#
-- source: t/partition_innodb_semi_consistent.test:14
set binlog_format=mixed;
--#
-- source: t/partition_innodb_semi_consistent.test:15
set session transaction isolation level repeatable read;
--#
-- source: t/partition_innodb_semi_consistent.test:23
set autocommit=0;
--#
-- source: t/partition_innodb_semi_consistent.test:25
select * from t1 where a=3 lock in share mode;
--#
-- source: t/partition_innodb_semi_consistent.test:31
update t1 set a=10 where a=5;
--#
-- source: t/partition_innodb_semi_consistent.test:38
set session transaction isolation level read committed;
--#
-- source: t/partition_innodb_semi_consistent.test:42
select * from t1 where a=2 for update;
--#
-- source: t/partition_innodb_semi_consistent.test:44
select * from t1 where a=2 limit 1 for update;
--#
-- source: t/partition_innodb_semi_consistent.test:47
update t1 set a=11 where a=6;
--#
-- source: t/partition_innodb_semi_consistent.test:49
update t1 set a=12 where a=2;
--#
-- source: t/partition_innodb_semi_consistent.test:51
update t1 set a=13 where a=1;
--#
-- source: t/partition_innodb_semi_consistent.test:55
update t1 set a=14 where a=1;
--#
-- source: t/partition_innodb_semi_consistent.test:73
SET SESSION AUTOCOMMIT = 0;
--#
-- source: t/partition_innodb_semi_consistent.test:91
UPDATE t1 SET b = 12 WHERE a = 1;
--#
-- source: t/partition_innodb_semi_consistent.test:101
UPDATE t1 SET b = 21 WHERE a = 1;
--#
-- source: t/partition_innodb_semi_consistent.test:115
INSERT INTO t1 VALUES (1,'init');
--#
-- source: t/partition_innodb_stmt.test:32
INSERT INTO t1 VALUES(7);
--#
-- source: t/partition_innodb_stmt.test:52
INSERT INTO t1 VALUES(9);
--#
-- source: t/partition_innodb_tablespace.test:6
SET default_storage_engine=InnoDB;
--#
-- source: t/partition_innodb_tablespace.test:26
SET SESSION innodb_strict_mode = ON;
--#
-- source: t/partition_innodb_tablespace.test:76
INSERT INTO t1 VALUES (1, "red");
--#
-- source: t/partition_innodb_tablespace.test:77
INSERT INTO t1 VALUES (2, "green");
--#
-- source: t/partition_innodb_tablespace.test:78
INSERT INTO t1 VALUES (3, "blue");
--#
-- source: t/partition_innodb_tablespace.test:91
RENAME TABLE t1 TO t11;
--#
-- source: t/partition_innodb_tablespace.test:93
SHOW CREATE TABLE t11;
--#
-- source: t/partition_list.test:27
ALTER TABLE t1 ADD PARTITION
(PARTITION p2 VALUES IN (21,22,23,24,25,26,27,28,29,30,
                         31,32,33,34,35,36,37,38,39,40));
--#
-- source: t/partition_list.test:60
ALTER TABLE t1 ADD PARTITION
(PARTITION p1_a VALUES IN
((1, "a0"), (1, "a1"), (1, "a2"), (1, "a3"), (1, "a4"), (1, "a5"), (1, "a6"),
 (1, "a7"), (1, "a8"), (1, "a9"), (1, "aa"), (1, "ab"), (1, "ac"), (1, "ad"),
 (1, "ae"), (1, "af"), (1, "ag"), (1, "ah"), (1, "ai"), (1, "aj"), (1, "ak"),
 (1, "al")));
--#
-- source: t/partition_list.test:69
ALTER TABLE t1 ADD PARTITION
(PARTITION p2_a VALUES IN
(((1 + 1), "a0"), (2, "a1"), (2, "a2"), (2, "a3"), (2, "a4"), (2, "a5"),
 (2, "a6"), (2, "a7"), (2, "a8"), (2, "a9"), (2, "aa"), (2, "ab"), (2, "ac"),
 (2, "ad"), (2, "ae"), (2, "af"), (2, "ag"), (2, "ah"), (2, "ai"), (2, "aj"),
 (2, "ak"), (2, "al")));
--#
-- source: t/partition_list.test:82
ALTER TABLE t1 ADD PARTITION
(PARTITION p3_a VALUES IN (1 + 1 + 1, "a0"));
--#
-- source: t/partition_list.test:87
ALTER TABLE t1 ADD PARTITION
(PARTITION p3_a VALUES IN ((3, "a1", 0), (3, "a2", 0)));
--#
-- source: t/partition_list.test:89
ALTER TABLE t1 ADD PARTITION
(PARTITION p3_a VALUES IN ((1 + 1 + 1, "a0")));
--#
-- source: t/partition_list.test:100
ALTER TABLE t1 ADD PARTITION
(PARTITION part_2 VALUES IN (21 ,22, 23, 24, 25, 26, 27, 28, 29, 30,
                             31 ,32, 33, 34, 35, 36, 37, 38, 39, 40));
--#
-- source: t/partition_list.test:116
insert into t1 values (null),(0),(1),(2);
--#
-- source: t/partition_list.test:117
select * from t1 where a < 2;
--#
-- source: t/partition_list.test:118
select * from t1 where a <= 0;
--#
-- source: t/partition_list.test:119
select * from t1 where a < 1;
--#
-- source: t/partition_list.test:120
select * from t1 where a > 0;
--#
-- source: t/partition_list.test:121
select * from t1 where a > 1;
--#
-- source: t/partition_list.test:122
select * from t1 where a >= 0;
--#
-- source: t/partition_list.test:123
select * from t1 where a >= 1;
--#
-- source: t/partition_list.test:126
select * from t1 where a is null or a > 0;
--#
-- source: t/partition_list.test:140
insert into t1 values (0,0),(0,1),(1,0),(1,1),(null,0),(null,1);
--#
-- source: t/partition_list.test:141
insert into t1 values (2,0),(2,1),(3,0),(3,1);
--#
-- source: t/partition_list.test:146
explain select * from t1 where a = 2;
--#
-- source: t/partition_list.test:149
select * from t1 where a < 3;
--#
-- source: t/partition_list.test:150
select * from t1 where a >= 1 or a is null;
--#
-- source: t/partition_list.test:165
INSERT into t1 VALUES (1,1,1);
--#
-- source: t/partition_list.test:167
INSERT into t1 VALUES (2,1,1);
--#
-- source: t/partition_list.test:169
INSERT into t1 VALUES (3,1,1);
--#
-- source: t/partition_list.test:170
INSERT into t1 VALUES (4,1,1);
--#
-- source: t/partition_list.test:171
INSERT into t1 VALUES (5,1,1);
--#
-- source: t/partition_list.test:172
INSERT into t1 VALUES (6,1,1);
--#
-- source: t/partition_list.test:173
INSERT into t1 VALUES (7,1,1);
--#
-- source: t/partition_list.test:174
INSERT into t1 VALUES (8,1,1);
--#
-- source: t/partition_list.test:176
INSERT into t1 VALUES (9,1,1);
--#
-- source: t/partition_list.test:177
INSERT into t1 VALUES (1,2,1);
--#
-- source: t/partition_list.test:178
INSERT into t1 VALUES (1,3,1);
--#
-- source: t/partition_list.test:179
INSERT into t1 VALUES (1,4,1);
--#
-- source: t/partition_list.test:180
INSERT into t1 VALUES (7,2,1);
--#
-- source: t/partition_list.test:181
INSERT into t1 VALUES (7,3,1);
--#
-- source: t/partition_list.test:182
INSERT into t1 VALUES (7,4,1);
--#
-- source: t/partition_list.test:185
SELECT * from t1 WHERE a=1;
--#
-- source: t/partition_list.test:186
SELECT * from t1 WHERE a=7;
--#
-- source: t/partition_list.test:187
SELECT * from t1 WHERE b=2;
--#
-- source: t/partition_list.test:189
UPDATE t1 SET a=8 WHERE a=7 AND b=3;
--#
-- source: t/partition_list.test:191
UPDATE t1 SET a=8 WHERE a=5 AND b=1;
--#
-- source: t/partition_list.test:194
DELETE from t1 WHERE a=8;
--#
-- source: t/partition_list.test:196
DELETE from t1 WHERE a=2;
--#
-- source: t/partition_list.test:198
DELETE from t1 WHERE a=5 OR a=6;
--#
-- source: t/partition_list.test:207
INSERT into t1 VALUES (6,2,1);
--#
-- source: t/partition_list.test:209
INSERT into t1 VALUES (2,2,1);
--#
-- source: t/partition_list.test:235
UPDATE t1 SET a=5 WHERE a=1;
--#
-- source: t/partition_list.test:237
UPDATE t1 SET a=6 WHERE a=4;
--#
-- source: t/partition_list.test:239
DELETE from t1 WHERE a=6;
--#
-- source: t/partition_list.test:266
SELECT COUNT(*) FROM t1 WHERE s1 < 3;
--#
-- source: t/partition_list.test:276
create index inx on t1 (a);
--#
-- source: t/partition_list.test:288
SET innodb_strict_mode=OFF;
--#
-- source: t/partition_list.test:303
PARTITION BY LIST(YEAR(adate))
(
  PARTITION p1999 VALUES IN (1995, 1999, 2003)
    DATA DIRECTORY = '$MYSQLTEST_VARDIR/tmp/tc_partition_list_directory/p1999/data'
    INDEX DIRECTORY = '$MYSQLTEST_VARDIR/tmp/tc_partition_list_directory/p1999/idx',
  PARTITION p2000 VALUES IN (1996, 2000, 2004)
    DATA DIRECTORY = '$MYSQLTEST_VARDIR/tmp/tc_partition_list_directory/p2000/data'
    INDEX DIRECTORY = '$MYSQLTEST_VARDIR/tmp/tc_partition_list_directory/p2000/idx',
  PARTITION p2001 VALUES IN (1997, 2001, 2005)
    DATA DIRECTORY = '$MYSQLTEST_VARDIR/tmp/tc_partition_list_directory/p2001/data'
    INDEX DIRECTORY = '$MYSQLTEST_VARDIR/tmp/tc_partition_list_directory/p2001/idx'
);
--#
-- source: t/partition_list.test:317
INSERT INTO t1 VALUES(1,'abc','1994-01-01');
--#
-- source: t/partition_list.test:318
INSERT INTO t1 VALUES(2,'abc','1995-01-01');
--#
-- source: t/partition_list.test:319
INSERT INTO t1 VALUES(3,'abc','1996-01-01');
--#
-- source: t/partition_list.test:320
INSERT INTO t1 VALUES(4,'abc','1997-01-01');
--#
-- source: t/partition_list.test:322
INSERT INTO t1 VALUES(5,'abc','1998-01-01');
--#
-- source: t/partition_list.test:323
INSERT INTO t1 VALUES(6,'abc','1999-01-01');
--#
-- source: t/partition_list.test:324
INSERT INTO t1 VALUES(7,'abc','2000-01-01');
--#
-- source: t/partition_list.test:325
INSERT INTO t1 VALUES(8,'abc','2001-01-01');
--#
-- source: t/partition_list.test:327
INSERT INTO t1 VALUES(9,'abc','2002-01-01');
--#
-- source: t/partition_list.test:328
INSERT INTO t1 VALUES(10,'abc','2003-01-01');
--#
-- source: t/partition_list.test:329
INSERT INTO t1 VALUES(11,'abc','2004-01-01');
--#
-- source: t/partition_list.test:330
INSERT INTO t1 VALUES(12,'abc','2005-01-01');
--#
-- source: t/partition_list.test:332
INSERT INTO t1 VALUES(13,'abc','2006-01-01');
--#
-- source: t/partition_list.test:347
SELECT TABLE_NAME, PARTITION_DESCRIPTION FROM information_schema.partitions WHERE table_name = 't1';
--#
-- source: t/partition_list.test:354
SELECT TABLE_NAME, PARTITION_DESCRIPTION FROM information_schema.partitions WHERE table_name = 't2';
--#
-- source: t/partition_list.test:366
INSERT INTO t1 VALUES (0x98000);
--#
-- source: t/partition_list.test:367
INSERT INTO t2 VALUES (0x24212b2b);
--#
-- source: t/partition_list.test:369
INSERT INTO t3 VALUES (0x24212b2b);
--#
-- source: t/partition_locking.test:11
SET @old_innodb_stats_persistent= @@global.innodb_stats_persistent;
--#
-- source: t/partition_locking.test:39
CREATE TABLE t1 (a int PRIMARY KEY, b varchar(128), KEY (b))
ENGINE = InnoDB
PARTITION BY HASH (a) PARTITIONS 13;
--#
-- source: t/partition_locking.test:43
CREATE TABLE t2 (a int PRIMARY KEY AUTO_INCREMENT, b varchar(128))
ENGINE = InnoDB
PARTITION BY HASH (a) PARTITIONS 13;
--#
-- source: t/partition_locking.test:56
INSERT INTO t1 VALUES (1, 'First row, p1');
--#
-- source: t/partition_locking.test:65
INSERT INTO t1 VALUES (1, 'First row, duplicate');
--#
-- source: t/partition_locking.test:73
INSERT INTO t1 VALUES (0, 'First row, p0'), (2, 'First row, p2'),
                      (3, 'First row, p3'), (4, 'First row, p4');
--#
-- source: t/partition_locking.test:82
INSERT INTO t1 VALUES (1 * 13, 'Second row, p0'), (2 * 13, 'Third row, p0'),
                      (3 * 13, 'Fourth row, p0'), (4 * 13, 'Fifth row, p0');
--#
-- source: t/partition_locking.test:95
INSERT INTO t2 VALUES (NULL, 'First auto-inc row');
--#
-- source: t/partition_locking.test:105
INSERT INTO t2 (b) VALUES ('Second auto-inc row');
--#
-- source: t/partition_locking.test:115
INSERT INTO t2 VALUES (10, "First row, p10");
--#
-- source: t/partition_locking.test:129
UPDATE t2 SET b = CONCAT(b, ", UPDATED") WHERE a = 10;
--#
-- source: t/partition_locking.test:140
CREATE TABLE t3 (a INT, b CHAR(10)) PARTITION BY HASH (a) PARTITIONS 2;
--#
-- source: t/partition_locking.test:143
INSERT INTO t3 VALUES (1, "Test 1");
--#
-- source: t/partition_locking.test:150
INSERT INTO t3 VALUES (2, "Test 2"), (3, "Test 3"), (4, "Test 4");
--#
-- source: t/partition_locking.test:157
INSERT INTO t3 VALUES (6, "Test 6"), (8, "Test 8"), (10, "Test 10");
--#
-- source: t/partition_locking.test:164
INSERT INTO t3 VALUES (5, "Test 5"), (7, "Test 7"), (9, "Test 9");
--#
-- source: t/partition_locking.test:171
INSERT INTO t3 VALUES (0, "Test 0");
--#
-- source: t/partition_locking.test:178
INSERT INTO t3 (a, b) VALUES (1, "Test 1");
--#
-- source: t/partition_locking.test:185
INSERT INTO t3 (a, b) VALUES (2, "Test 2"), (3, "Test 3"), (4, "Test 4");
--#
-- source: t/partition_locking.test:192
INSERT INTO t3 (a, b) VALUES (6, "Test 6"), (8, "Test 8"), (10, "Test 10");
--#
-- source: t/partition_locking.test:199
INSERT INTO t3 (a, b) VALUES (5, "Test 5"), (7, "Test 7"), (9, "Test 9");
--#
-- source: t/partition_locking.test:206
INSERT INTO t3 (a, b) VALUES (0, "Test 0");
--#
-- source: t/partition_locking.test:218
INSERT INTO t3 (a) VALUES (1);
--#
-- source: t/partition_locking.test:225
INSERT INTO t3 (a) VALUES (2), (3), (4);
--#
-- source: t/partition_locking.test:232
INSERT INTO t3 (a) VALUES (6), (8), (10);
--#
-- source: t/partition_locking.test:239
INSERT INTO t3 (a) VALUES (5), (7), (9);
--#
-- source: t/partition_locking.test:246
INSERT INTO t3 (b) VALUES ("Only b 1");
--#
-- source: t/partition_locking.test:253
INSERT INTO t3 (b) VALUES ("Only b 2"), ("Only b 3");
--#
-- source: t/partition_locking.test:259
SELECT * FROM t3 ORDER BY a, b;
--#
-- source: t/partition_locking.test:331
INSERT INTO t3 (a, b) VALUES (1, "Part expr fulfilled"),
                             (10, "Part expr fulfilled");
--#
-- source: t/partition_locking.test:339
INSERT INTO t3 (d) VALUES (1), (2);
--#
-- source: t/partition_locking.test:346
INSERT INTO t3 (c, d) VALUES ("Subpart expr fulfilled", 1);
--#
-- source: t/partition_locking.test:353
INSERT INTO t3 (a, b, d) VALUES (10, "Full part, half subpart", 1),
                                (12, "Full part, half subpart", 1),
                                (12, "Full part, half subpart", 2),
                                (12, "Full part, half subpart", 3),
                                (12, "Full part, half subpart", 4),
                                (12, "Full part, half subpart", 0);
--#
-- source: t/partition_locking.test:366
INSERT INTO t3 (a, b, c) VALUES (1, "Full part", "Half subpart");
--#
-- source: t/partition_locking.test:374
INSERT INTO t3 (a, c, d) VALUES (12, "Half part, full subpart", 1),
                                (12, "Half part, full subpartDefault", 1),
                                (12, "Half part, full subpart Default", 1);
--#
-- source: t/partition_locking.test:384
INSERT INTO t3 (b, c, d) VALUES ("Half part", "Full subpart", 1);
--#
-- source: t/partition_locking.test:395
INSERT INTO t3 (a, b, c, d) VALUES (1, "Full part", "Full subpart", 1);
--#
-- source: t/partition_locking.test:406
DELETE FROM t3 WHERE a = 10 AND b = 'Default' AND c = 'Default' AND D = 9;
--#
-- source: t/partition_locking.test:421
SELECT d, c FROM t3 PARTITION(`p11-100sp0`);
--#
-- source: t/partition_locking.test:423
SELECT d, c FROM t3 PARTITION(`p11-100sp1`);
--#
-- source: t/partition_locking.test:425
SELECT d, c FROM t3 PARTITION(`p11-100sp2`);
--#
-- source: t/partition_locking.test:427
SELECT d, c FROM t3 PARTITION(`p11-100sp3`);
--#
-- source: t/partition_locking.test:433
LOCK TABLES t3 PARTITION (`p11-100sp0`) WRITE;
--#
-- source: t/partition_locking.test:435
LOCK TABLES t3 WRITE;
--#
-- source: t/partition_locking.test:461
DELETE FROM t3
WHERE a = 10 AND b = "Default" AND c = "Default" AND d = 9;
--#
-- source: t/partition_locking.test:480
UPDATE t3
SET e = CONCAT(e, ", updated")
WHERE a = 10 AND b = "Default" AND c = "Default" AND d = 9;
--#
-- source: t/partition_locking.test:493
UPDATE t3
SET a = DEFAULT, b = "Not DEFAULT!", e = CONCAT(e, ", updated2")
WHERE a = 10 AND b = "Default" AND c = "Default" AND d = 9;
--#
-- source: t/partition_locking.test:506
REPLACE INTO t3 (e) VALUES ("New default row");
--#
-- source: t/partition_locking.test:513
SELECT * FROM t3
WHERE a = 10 AND b = "Default" AND c = "Default" AND d = 9;
--#
-- source: t/partition_locking.test:522
EXPLAIN SELECT * FROM t3
WHERE a = 10 AND b = "Default" AND c = "Default" AND d = 9;
--#
-- source: t/partition_locking.test:534
REPLACE INTO t3 (e) VALUES ("Newest default row");
--#
-- source: t/partition_locking.test:546
SELECT * FROM t3 PARTITION (p10);
--#
-- source: t/partition_locking.test:554
EXPLAIN SELECT * FROM t3 PARTITION (p10);
--#
-- source: t/partition_locking.test:577
SELECT UNIX_TIMESTAMP('2011-01-01 00:00:00') as time_t,
       UNIX_TIMESTAMP('2011-01-01 00:00:00') % 3 as part,
       1234567890 % 3 as part2;
--#
-- source: t/partition_locking.test:581
CREATE TABLE t3
(a timestamp DEFAULT 0,
 b char(10),
 PRIMARY KEY (a))
PARTITION BY HASH (UNIX_TIMESTAMP(a)) PARTITIONS 3;
--#
-- source: t/partition_locking.test:594
CREATE TABLE t3
(a timestamp DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
 b char(10),
 PRIMARY KEY (a))
PARTITION BY HASH (UNIX_TIMESTAMP(a)) PARTITIONS 3;
--#
-- source: t/partition_locking.test:607
CREATE TABLE t3
(a timestamp DEFAULT 0 ON UPDATE CURRENT_TIMESTAMP,
 b char(10),
 PRIMARY KEY (a))
PARTITION BY HASH (UNIX_TIMESTAMP(a)) PARTITIONS 3;
--#
-- source: t/partition_locking.test:620
CREATE TABLE t3
(a timestamp DEFAULT CURRENT_TIMESTAMP,
 b char(10),
 PRIMARY KEY (a))
PARTITION BY HASH (UNIX_TIMESTAMP(a)) PARTITIONS 3;
--#
-- source: t/partition_locking.test:633
CREATE TABLE t3
(a DATETIME DEFAULT 0,
 b char(10),
 PRIMARY KEY (a))
PARTITION BY KEY (a) PARTITIONS 3;
--#
-- source: t/partition_locking.test:646
CREATE TABLE t3
(a DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
 b char(10),
 PRIMARY KEY (a))
PARTITION BY KEY (a) PARTITIONS 3;
--#
-- source: t/partition_locking.test:659
CREATE TABLE t3
(a DATETIME DEFAULT 0 ON UPDATE CURRENT_TIMESTAMP,
 b char(10),
 PRIMARY KEY (a))
PARTITION BY KEY (a) PARTITIONS 3;
--#
-- source: t/partition_locking.test:672
CREATE TABLE t3
(a DATETIME DEFAULT CURRENT_TIMESTAMP,
 b char(10),
 PRIMARY KEY (a))
PARTITION BY KEY (a) PARTITIONS 3;
--#
-- source: t/partition_locking.test:696
INSERT INTO t2 SELECT a, b FROM t1 WHERE a IN (1,4);
--#
-- source: t/partition_locking.test:711
ALTER TABLE t2 TRUNCATE PARTITION p1;
--#
-- source: t/partition_locking.test:727
INSERT INTO t2 SELECT a, b FROM t1 WHERE a = 1;
--#
-- source: t/partition_locking.test:738
INSERT INTO t1 VALUES (65, "No duplicate")
ON DUPLICATE KEY UPDATE b = CONCAT(b, ", INSERT_DUP_KEY_UPDATE");
--#
-- source: t/partition_locking.test:759
INSERT INTO t1 VALUES (78, "No duplicate")
ON DUPLICATE KEY UPDATE a = a + 13, b = CONCAT(b, ", INSERT_DUP_KEY_UPDATE");
--#
-- source: t/partition_locking.test:786
INSERT INTO t1 VALUES (78, "No duplicate")
ON DUPLICATE KEY UPDATE a = a + 13,
                        b = CONCAT(b, ", INSERT_DUP_KEY_UPDATE third");
--#
-- source: t/partition_locking.test:798
INSERT INTO t1 VALUES (78, "No duplicate")
ON DUPLICATE KEY UPDATE a = a + 13,
                        b = CONCAT(b, ", INSERT_DUP_KEY_UPDATE fail?");
--#
-- source: t/partition_locking.test:815
INSERT INTO t1 VALUES (104, "No duplicate")
ON DUPLICATE KEY UPDATE a = a + 1;
--#
-- source: t/partition_locking.test:839
INSERT INTO t1 VALUES (104, "No duplicate 104")
ON DUPLICATE KEY UPDATE a = a + 1;
--#
-- source: t/partition_locking.test:856
INSERT INTO t1 VALUES (104, "No duplicate 104 + 1")
ON DUPLICATE KEY UPDATE a = a + 1;
--#
-- source: t/partition_locking.test:872
REPLACE INTO t1 VALUES (5, "REPLACE first");
--#
-- source: t/partition_locking.test:881
REPLACE INTO t1 VALUES (5, "REPLACE second");
--#
-- source: t/partition_locking.test:906
SELECT * FROM t1 WHERE a IN (0, 1, 4, 13, 26) ORDER BY a;
--#
-- source: t/partition_locking.test:916
SELECT * FROM t1 WHERE a IN (13, 26, 39, 52);
--#
-- source: t/partition_locking.test:926
SELECT * FROM t1 WHERE a = 3;
--#
-- source: t/partition_locking.test:934
SELECT * FROM t1 WHERE b LIKE 'First%' ORDER BY a;
--#
-- source: t/partition_locking.test:948
EXPLAIN SELECT * FROM t1;
--#
-- source: t/partition_locking.test:956
EXPLAIN SELECT * FROM t1 WHERE a IN (0, 1, 4, 13, 26) ORDER BY a;
--#
-- source: t/partition_locking.test:964
EXPLAIN SELECT * FROM t1 WHERE a IN (13, 26, 39, 52);
--#
-- source: t/partition_locking.test:972
EXPLAIN SELECT * FROM t1 WHERE a = 3;
--#
-- source: t/partition_locking.test:980
EXPLAIN SELECT * FROM t1 WHERE b LIKE 'First%' ORDER BY a;
--#
-- source: t/partition_locking.test:995
SELECT * FROM t1 WHERE a = (SELECT a FROM t3);
--#
-- source: t/partition_locking.test:1005
SELECT t1.a FROM t1 INNER JOIN t3 ON t1.a = t3.a;
--#
-- source: t/partition_locking.test:1015
EXPLAIN SELECT t1.a, t1.b FROM t1 INNER JOIN t3 ON t1.a = t3.a;
--#
-- source: t/partition_locking.test:1023
EXPLAIN SELECT * FROM t1 WHERE a = (SELECT a FROM t3);
--#
-- source: t/partition_locking.test:1030
SELECT * FROM t1 WHERE a = 1;
--#
-- source: t/partition_locking.test:1038
SELECT * FROM t1 WHERE a = (SELECT COUNT(*) FROM t3);
--#
-- source: t/partition_locking.test:1049
CREATE TABLE t4 SELECT a, b FROM t1;
--#
-- source: t/partition_locking.test:1050
ALTER TABLE t4 PARTITION BY HASH (a) PARTITIONS 5;
--#
-- source: t/partition_locking.test:1053
SELECT * FROM t4 WHERE a = (SELECT a FROM t3);
--#
-- source: t/partition_locking.test:1062
EXPLAIN SELECT * FROM t4 WHERE a = (SELECT a FROM t3);
--#
-- source: t/partition_locking.test:1074
EXPLAIN SELECT * FROM t4 WHERE a = (SELECT a FROM t3 LIMIT 1);
--#
-- source: t/partition_locking.test:1076
EXPLAIN SELECT * FROM t4 WHERE a = (SELECT MAX(a) FROM t3);
--#
-- source: t/partition_locking.test:1089
SELECT * FROM (SELECT * FROM t1 WHERE a IN (0,2,3,13,26)) t3;
--#
-- source: t/partition_locking.test:1100
SELECT * FROM (SELECT * FROM (SELECT * FROM t1 WHERE a IN (0,2,3,13,26)) t3) t4;
--#
-- source: t/partition_locking.test:1116
EXPLAIN SELECT * FROM (SELECT * FROM t1 WHERE a IN (0,2,3,13,26)) t3;
--#
-- source: t/partition_locking.test:1124
EXPLAIN SELECT * FROM (SELECT * FROM (SELECT * FROM t1 WHERE a IN (0,2,3,13,26)) t3) t4;
--#
-- source: t/partition_locking.test:1137
SELECT * FROM t1 UNION SELECT * FROM t2;
--#
-- source: t/partition_locking.test:1145
SELECT * FROM t1 WHERE a IN (0, 1, 13, 4, 26) UNION SELECT * FROM t2;
--#
-- source: t/partition_locking.test:1153
SELECT * FROM (SELECT * FROM t1 WHERE a IN (0, 1, 13, 4, 26)) t3 UNION SELECT * FROM t2;
--#
-- source: t/partition_locking.test:1161
SELECT * FROM (SELECT * FROM (SELECT * FROM t1 WHERE a IN (0, 1, 13, 4, 26) UNION SELECT * FROM t2) t3) t4;
--#
-- source: t/partition_locking.test:1169
SELECT * FROM (SELECT * FROM (SELECT * FROM t1 WHERE a IN (0, 1, 13, 4, 26)) t3 UNION SELECT * FROM t2) t4;
--#
-- source: t/partition_locking.test:1177
SELECT * FROM (SELECT * FROM (SELECT * FROM t1 WHERE a IN (0, 1, 13, 4, 26)) t3) t4 UNION SELECT * FROM t2;
--#
-- source: t/partition_locking.test:1185
SELECT * FROM (SELECT * FROM (SELECT * FROM t1 WHERE a IN (0, 1, 13, 4, 26)) t3 UNION SELECT * FROM t2 WHERE a = 1) t4;
--#
-- source: t/partition_locking.test:1198
EXPLAIN SELECT * FROM t1 UNION SELECT * FROM t2;
--#
-- source: t/partition_locking.test:1207
EXPLAIN SELECT * FROM t1 WHERE a IN (0, 1, 13, 4, 26) UNION SELECT * FROM t2;
--#
-- source: t/partition_locking.test:1216
EXPLAIN SELECT * FROM (SELECT * FROM t1 WHERE a IN (0, 1, 13, 4, 26)) t3 UNION SELECT * FROM t2;
--#
-- source: t/partition_locking.test:1225
EXPLAIN SELECT * FROM (SELECT * FROM (SELECT * FROM t1 WHERE a IN (0, 1, 13, 4, 26) UNION SELECT * FROM t2) t3) t4;
--#
-- source: t/partition_locking.test:1234
EXPLAIN SELECT * FROM (SELECT * FROM (SELECT * FROM t1 WHERE a IN (0, 1, 13, 4, 26)) t3 UNION SELECT * FROM t2) t4;
--#
-- source: t/partition_locking.test:1243
EXPLAIN SELECT * FROM (SELECT * FROM (SELECT * FROM t1 WHERE a IN (0, 1, 13, 4, 26)) t3) t4 UNION SELECT * FROM t2;
--#
-- source: t/partition_locking.test:1252
EXPLAIN SELECT * FROM (SELECT * FROM (SELECT * FROM t1 WHERE a IN (0, 1, 13, 4, 26)) t3 UNION SELECT * FROM t2 WHERE a = 1) t4;
--#
-- source: t/partition_locking.test:1267
UPDATE t1 SET b = CONCAT(b, ", updated 1") WHERE a IN (13, 26, 39, 52);
--#
-- source: t/partition_locking.test:1283
UPDATE t1 SET a = 99, b = CONCAT(b, ", updated 2 -> p8") WHERE a = 13;
--#
-- source: t/partition_locking.test:1296
UPDATE t1 SET a = 13 + 99, b = CONCAT(b, ", updated 3") WHERE a = 99;
--#
-- source: t/partition_locking.test:1311
UPDATE t1 SET a = a + 1, b = CONCAT(b, ", updated 4 -> p9") WHERE a = 112;
--#
-- source: t/partition_locking.test:1322
UPDATE t1 SET b = CONCAT(b, ", same as min(a) + 2 in t2") WHERE a = (SELECT MIN(a) + 2 FROM t2);
--#
-- source: t/partition_locking.test:1329
UPDATE t1 SET b = CONCAT(b, ", max(a) in t2: ", (SELECT MAX(a) FROM t2)) WHERE a = 5;
--#
-- source: t/partition_locking.test:1343
EXPLAIN UPDATE t1, t2
SET t1.b = CONCAT(t1.b, ", t2.b:", t2.b),
    t2.b = CONCAT(t2.b, ", t1.b:", t1.b)
WHERE t2.b = t1.b and t2.a = 4;
--#
-- source: t/partition_locking.test:1364
UPDATE t1, t2
SET t1.b = CONCAT(t1.b, ", t2.b:", t2.b),
    t2.b = CONCAT(t2.b, ", t1.b:", t1.b)
WHERE t2.b = t1.b and t2.a = 4;
--#
-- source: t/partition_locking.test:1382
CREATE VIEW v1_25 AS SELECT a, b FROM t1 PARTITION (p2, p5);
--#
-- source: t/partition_locking.test:1398
CREATE VIEW v1_9 AS SELECT a, b FROM t1 WHERE a = 9;
--#
-- source: t/partition_locking.test:1406
CREATE VIEW v1_9_check AS SELECT a, b FROM t1 WHERE a = 9 WITH CHECK OPTION;
--#
-- source: t/partition_locking.test:1414
CREATE VIEW v1_all AS SELECT a, b FROM t1;
--#
-- source: t/partition_locking.test:1422
SELECT TABLE_NAME, CHECK_OPTION, IS_UPDATABLE, VIEW_DEFINITION
FROM INFORMATION_SCHEMA.VIEWS
WHERE TABLE_SCHEMA = 'test' AND TABLE_NAME LIKE 'v1_%';
--#
-- source: t/partition_locking.test:1426
SHOW CREATE VIEW v1_all;
--#
-- source: t/partition_locking.test:1428
INSERT INTO v1_all VALUES (23, "Insert in v1_all");
--#
-- source: t/partition_locking.test:1435
SHOW CREATE VIEW v1_25;
--#
-- source: t/partition_locking.test:1437
INSERT INTO v1_25 VALUES (18, "Insert in v1_25");
--#
-- source: t/partition_locking.test:1446
INSERT INTO v1_25 VALUES (17, "Insert in v1_25 fail");
--#
-- source: t/partition_locking.test:1454
INSERT IGNORE INTO v1_25 VALUES (17, "Insert ignore in v1_25");
--#
-- source: t/partition_locking.test:1461
SHOW CREATE VIEW v1_25_check;
--#
-- source: t/partition_locking.test:1463
INSERT INTO v1_25_check VALUES (31, "Insert in v1_25_check");
--#
-- source: t/partition_locking.test:1472
INSERT INTO v1_25_check VALUES (30, "Insert in v1_25_check fail");
--#
-- source: t/partition_locking.test:1480
INSERT IGNORE INTO v1_25_check VALUES (30, "Insert ignore in v1_25_check");
--#
-- source: t/partition_locking.test:1487
SHOW CREATE VIEW v1_9;
--#
-- source: t/partition_locking.test:1489
INSERT INTO v1_9 VALUES (9, "Insert in v1_9");
--#
-- source: t/partition_locking.test:1497
INSERT INTO v1_9 VALUES (8, "Insert in v1_9 NO CHECK!");
--#
-- source: t/partition_locking.test:1504
SELECT * FROM t1 WHERE a = 8;
--#
-- source: t/partition_locking.test:1506
SHOW CREATE VIEW v1_9_check;
--#
-- source: t/partition_locking.test:1508
DELETE FROM v1_9_check WHERE a = 8;
--#
-- source: t/partition_locking.test:1516
EXPLAIN DELETE FROM v1_9_check WHERE a = 8;
--#
-- source: t/partition_locking.test:1518
EXPLAIN SELECT * FROM v1_9_check WHERE a = 8;
--#
-- source: t/partition_locking.test:1523
INSERT INTO v1_9_check VALUES (10, "Insert in v1_9_check fail");
--#
-- source: t/partition_locking.test:1530
SELECT * FROM t1 WHERE a = 9;
--#
-- source: t/partition_locking.test:1532
DELETE FROM v1_9_check WHERE a = 9;
--#
-- source: t/partition_locking.test:1540
INSERT INTO v1_9_check VALUES (9, "Insert in v1_9_check");
--#
-- source: t/partition_locking.test:1549
SELECT * FROM v1_9;
--#
-- source: t/partition_locking.test:1558
SELECT * FROM v1_25;
--#
-- source: t/partition_locking.test:1567
SELECT * FROM v1_all;
--#
-- source: t/partition_locking.test:1573
DROP VIEW v1_all;
--#
-- source: t/partition_locking.test:1574
DROP VIEW v1_9, v1_9_check;
--#
-- source: t/partition_locking.test:1575
DROP VIEW v1_25, v1_25_check;
--#
-- source: t/partition_locking.test:1584
CREATE TABLE t3 SELECT a, b FROM t1 WHERE a IN (0, 1, 13, 113, 26);
--#
-- source: t/partition_locking.test:1593
CREATE TABLE t3 SELECT a, b FROM t1 WHERE b LIKE 'First%';
--#
-- source: t/partition_locking.test:1606
CREATE PROCEDURE sp_insert(a INT, b CHAR(16))
  INSERT INTO test.t1 VALUES (a, b);
--#
-- source: t/partition_locking.test:1610
CREATE PROCEDURE sp_insert_partition(p CHAR(16), a INT, b CHAR(16))
BEGIN
  SET @str = CONCAT("INSERT INTO test.t1 PARTITION(", p, ") VALUES (?, ?)");
  SET @x = a, @y = b;
  PREPARE stmt FROM @str;
  EXECUTE stmt USING @x, @y;
  DEALLOCATE PREPARE stmt;
END|
delimiter ;|

CREATE PROCEDURE sp_select_all()
  SELECT * FROM test.t1;

CREATE PROCEDURE sp_select_exact(x INT)
  SELECT * FROM test.t1 WHERE a = x;

delimiter;
--#
-- source: t/partition_locking_4.test:2
SET @old_autocommit = @@global.autocommit;
--#
-- source: t/partition_locking_4.test:4
SET @old_lock_wait_timeout= @@global.lock_wait_timeout;
--#
-- source: t/partition_locking_4.test:6
SET @old_innodb_lock_wait_timeout= @@global.innodb_lock_wait_timeout;
--#
-- source: t/partition_locking_4.test:11
CREATE USER 'mysqltest1'@'localhost';
--#
-- source: t/partition_locking_4.test:12
CREATE USER 'mysqltest2'@'localhost';
--#
-- source: t/partition_locking_4.test:13
GRANT ALL PRIVILEGES ON test.* TO 'mysqltest1'@'localhost';
--#
-- source: t/partition_locking_4.test:14
GRANT ALL PRIVILEGES ON test.* TO 'mysqltest2'@'localhost';
--#
-- source: t/partition_locking_4.test:20
INSERT INTO t1 VALUES (11, 'First row, p11');
--#
-- source: t/partition_locking_4.test:21
INSERT INTO t1 VALUES (12, 'First row, p12');
--#
-- source: t/partition_locking_4.test:28
INSERT INTO t1 VALUES (13+11, 'Second row, p11');
--#
-- source: t/partition_locking_4.test:29
INSERT INTO t1 VALUES (13+12, 'Second row, p12');
--#
-- source: t/partition_locking_4.test:46
DROP USER 'mysqltest1'@'localhost';
--#
-- source: t/partition_locking_4.test:47
DROP USER 'mysqltest2'@'localhost';
--#
-- source: t/partition_locking_ps_protocol.test:17
CREATE TABLE t1 (a int PRIMARY KEY, b varchar(128), KEY(b))
ENGINE = InnoDB
PARTITION BY HASH(a) PARTITIONS 13;
--#
-- source: t/partition_locking_ps_protocol.test:29
SHOW CREATE TABLE performance_schema.session_status;
--#
-- source: t/partition_locking_ps_protocol.test:32
CREATE TABLE t2 SELECT a, b FROM t1 WHERE a in (0, 1, 13, 113);
--#
-- source: t/partition_locking_ps_protocol.test:34
SELECT * FROM t2 ORDER by a;
--#
-- source: t/partition_locking_ps_protocol.test:38
CREATE TABLE t2 SELECT a, b FROM t1 WHERE b LIKE 'First%';
--#
-- source: t/partition_locking_ps_protocol.test:45
INSERT INTO t1 VALUES (1), (3), (9), (2), (8), (7);
--#
-- source: t/partition_locking_ps_protocol.test:48
CREATE TABLE t2 SELECT * FROM t1 PARTITION (p1, p2);
--#
-- source: t/partition_locking_ps_protocol.test:55
CREATE TABLE t2 SELECT * FROM t1 WHERE a IN (1, 3, 9);
--#
-- source: t/partition_mgm.test:8
CREATE TABLE t1
(a INT)
PARTITION BY KEY(a) PARTITIONS 3;
--#
-- source: t/partition_mgm.test:11
ALTER TABLE t1 REPAIR PARTITION p2,p3,p1;
--#
-- source: t/partition_mgm.test:12
ALTER TABLE t1 ORDER BY a;
--#
-- source: t/partition_mgm.test:19
CREATE TABLE t1 (a INT PRIMARY KEY)
PARTITION BY HASH (a)
PARTITIONS 1;
--#
-- source: t/partition_mgm.test:22
INSERT INTO t1 VALUES (1), (2), (3), (4), (5), (6), (7), (8), (9), (10), (11);
--#
-- source: t/partition_mgm.test:23
INSERT INTO t1 VALUES (12), (13), (14), (15), (16), (17), (18), (19), (20);
--#
-- source: t/partition_mgm.test:25
ALTER TABLE t1 REORGANIZE PARTITION p0 INTO (PARTITION pHidden);
--#
-- source: t/partition_mgm.test:28
ALTER TABLE t1 ADD PARTITION
(PARTITION pNamed1);
--#
-- source: t/partition_mgm.test:30
ALTER TABLE t1 ADD PARTITION
(PARTITION pNamed2);
--#
-- source: t/partition_mgm.test:32
ALTER TABLE t1 ADD PARTITION
(PARTITION p5);
--#
-- source: t/partition_mgm.test:37
ALTER TABLE t1 REBUILD PARTITION all;
--#
-- source: t/partition_mgm.test:38
ALTER TABLE t1 REBUILD PARTITION pNamed1,p5;
--#
-- source: t/partition_mgm.test:39
ALTER TABLE t1 COALESCE PARTITION 1;
--#
-- source: t/partition_mgm.test:70
CREATE TABLE t1 (f_date DATE, f_varchar VARCHAR(30))
PARTITION BY HASH(YEAR(f_date)) PARTITIONS 2;
--#
-- source: t/partition_mgm.test:89
alter table t1 REORGANIZE partition p11, p12 INTO
(partition p1 values in (1,2,3,4));
--#
-- source: t/partition_mgm.test:92
alter table t1 REORGANIZE partition p1 INTO
(partition p11 values in (1,2),
 partition p12 values in (3,4));
--#
-- source: t/partition_mgm.test:100
CREATE TABLE t1 (a INT)
/*!50100 PARTITION BY HASH (a)
/* Test
   of multi-line
   comment */
PARTITIONS 5 */;
--#
-- source: t/partition_mgm.test:108
CREATE TABLE t1 (a INT)
/*!50100 PARTITION BY HASH (a)
-- with a single line comment embedded
PARTITIONS 5 */;
--#
-- source: t/partition_mgm.test:114
CREATE TABLE t1 (a INT)
/*!50100 PARTITION BY HASH (a)
PARTITIONS 5 */;
--#
-- source: t/partition_mgm_err.test:30
ALTER TABLE t1 REORGANIZE PARTITION x0,x1 INTO
(PARTITION x01 VALUES LESS THAN (2),
 PARTITION x11 VALUES LESS THAN (5));
--#
-- source: t/partition_mgm_err.test:35
ALTER TABLE t1 DROP PARTITION x0, x1, x2, x3, x3;
--#
-- source: t/partition_mgm_err.test:38
ALTER TABLE t1 DROP PARTITION x0, x1, x2, x10;
--#
-- source: t/partition_mgm_err.test:41
ALTER TABLE t1 DROP PARTITION x10, x1, x2, x1;
--#
-- source: t/partition_mgm_err.test:44
ALTER TABLE t1 DROP PARTITION x10, x1, x2, x3;
--#
-- source: t/partition_mgm_err.test:47
ALTER TABLE t1 REORGANIZE PARTITION x0,x1,x2,x3,x4,x5,x6,x7,x8,x9,x10 INTO
(PARTITION x11 VALUES LESS THAN (22));
--#
-- source: t/partition_mgm_err.test:51
ALTER TABLE t1 REORGANIZE PARTITION x0,x1,x2 INTO
(PARTITION x3 VALUES LESS THAN (6));
--#
-- source: t/partition_mgm_err.test:55
ALTER TABLE t1 REORGANIZE PARTITION x0, x2 INTO
(PARTITION x11 VALUES LESS THAN (2));
--#
-- source: t/partition_mgm_err.test:59
ALTER TABLE t1 REORGANIZE PARTITION x0, x1, x1 INTO
(PARTITION x11 VALUES LESS THAN (4));
--#
-- source: t/partition_mgm_err.test:63
ALTER TABLE t1 REORGANIZE PARTITION x0,x1 INTO
(PARTITION x01 VALUES LESS THAN (5));
--#
-- source: t/partition_mgm_err.test:67
ALTER TABLE t1 REORGANIZE PARTITION x0,x1 INTO
(PARTITION x01 VALUES LESS THAN (4),
 PARTITION x11 VALUES LESS THAN (2));
--#
-- source: t/partition_mgm_err.test:72
ALTER TABLE t1 REORGANIZE PARTITION x0,x1 INTO
(PARTITION x01 VALUES LESS THAN (6),
 PARTITION x11 VALUES LESS THAN (4));
--#
-- source: t/partition_mgm_err.test:78
CREATE TABLE t1 (a int)
PARTITION BY KEY (a)
PARTITIONS 2;
--#
-- source: t/partition_mgm_err.test:83
ALTER TABLE t1 ADD PARTITION (PARTITION p1);
--#
-- source: t/partition_mgm_err.test:115
ALTER TABLE t1 ADD PARTITION (PARTITION x2 VALUES IN (3,4));
--#
-- source: t/partition_mgm_err.test:125
ALTER TABLE t1 DROP PARTITION x1;
--#
-- source: t/partition_mgm_err.test:151
ALTER TABLE t1 DROP PARTITION x0;
--#
-- source: t/partition_mgm_err.test:169
ALTER TABLE t1 DROP PARTITION x2;
--#
-- source: t/partition_mgm_err.test:193
ALTER TABLE t1 ADD PARTITION (
  PARTITION p5 VALUES LESS THAN (2010),
  PARTITION p6 VALUES LESS THAN MAXVALUE);
--#
-- source: t/partition_mgm_err.test:206
ALTER TABLE t1 PARTITION BY KEY(a) PARTITIONS 2;
--#
-- source: t/partition_mgm_err.test:238
create procedure `p1`()
begin
 declare `c`  cursor for select 1 ;
 declare continue handler for sqlexception begin select 1; end ;
 alter table t1 check partition a;
 open `c`;
end $

delimiter ;$

--echo 
call p1();
--echo 
call p1();

drop procedure p1;
drop table t1;
--#
-- source: t/partition_myisam.test:10
TRUNCATE TABLE general_log;
--#
-- source: t/partition_myisam.test:44
CREATE TABLE  `t1`(`a` INT)ENGINE=myisam;
--#
-- source: t/partition_myisam.test:45
ALTER TABLE `t1` ADD COLUMN `b` INT;
--#
-- source: t/partition_myisam.test:46
CREATE UNIQUE INDEX `i1` ON `t1`(`b`);
--#
-- source: t/partition_myisam.test:47
CREATE UNIQUE INDEX `i2` ON `t1`(`a`);
--#
-- source: t/partition_myisam.test:48
ALTER TABLE `t1` ADD PRIMARY KEY  (`a`);
--#
-- source: t/partition_myisam.test:51
ALTER TABLE `t1` REMOVE PARTITIONING;
--#
-- source: t/partition_myisam.test:52
CHECK TABLE `t1` EXTENDED;
--#
-- source: t/partition_not_supported.test:63
ALTER TABLE t1
  PARTITION BY HASH (i) PARTITIONS 2;
--#
-- source: t/partition_not_supported.test:91
CREATE TABLE t1 (i INTEGER NOT NULL)
  ENGINE InnoDB;
--#
-- source: t/partition_not_supported.test:96
PARTITION BY HASH (i) PARTITIONS 2;
--#
-- source: t/partition_not_windows.test:5
CALL mtr.add_suppression("\\[ERROR\\].* Operating system error number");
--#
-- source: t/partition_not_windows.test:6
CALL mtr.add_suppression("\\[ERROR\\].* The error means mysqld does not have the access");
--#
-- source: t/partition_not_windows.test:7
CALL mtr.add_suppression("\\[ERROR\\].* Cannot create a tablespace for table .* because the directory is not a valid location. The DATA DIRECTORY location must be in a known directory");
--#
-- source: t/partition_not_windows.test:9
CALL mtr.add_suppression("\\[ERROR\\].* Error number 30 means 'Read-only file system'");
--#
-- source: t/partition_not_windows.test:10
CALL mtr.add_suppression("\\[ERROR\\].* 'mkdir' returned OS error 130");
--#
-- source: t/partition_not_windows.test:32
CREATE DATABASE
MC5NOGLQ9OFY7YM76Z1T758ZTPTJ6IPLVSLDHMSEXT63MLVHCPEW4DNU2OPQDRRE;
--#
-- source: t/partition_not_windows.test:34
USE MC5NOGLQ9OFY7YM76Z1T758ZTPTJ6IPLVSLDHMSEXT63MLVHCPEW4DNU2OPQDRRE;
--#
-- source: t/partition_not_windows.test:53
DROP DATABASE MC5NOGLQ9OFY7YM76Z1T758ZTPTJ6IPLVSLDHMSEXT63MLVHCPEW4DNU2OPQDRRE;
--#
-- source: t/partition_order.test:25
INSERT into t1 values (1, 1);
--#
-- source: t/partition_order.test:26
INSERT into t1 values (2, 5);
--#
-- source: t/partition_order.test:27
INSERT into t1 values (30, 4);
--#
-- source: t/partition_order.test:28
INSERT into t1 values (35, 2);
--#
-- source: t/partition_order.test:32
select * from t1 force index (b) where b > 0 order by b;
--#
-- source: t/partition_order.test:437
INSERT into t1 values (1, '1');
--#
-- source: t/partition_order.test:438
INSERT into t1 values (2, '5');
--#
-- source: t/partition_order.test:439
INSERT into t1 values (30, '4');
--#
-- source: t/partition_order.test:440
INSERT into t1 values (35, '2');
--#
-- source: t/partition_order.test:465
select * from t1 force index (b) where b > '0' order by b;
--#
-- source: t/partition_order.test:622
select * from t1 force index (b) where b >= '1' order by b;
--#
-- source: t/partition_order.test:661
INSERT into t1 values (1, '2001-01-01');
--#
-- source: t/partition_order.test:662
INSERT into t1 values (2, '2005-01-01');
--#
-- source: t/partition_order.test:663
INSERT into t1 values (30, '2004-01-01');
--#
-- source: t/partition_order.test:664
INSERT into t1 values (35, '2002-01-01');
--#
-- source: t/partition_order.test:666
select * from t1 force index (b) where b > '2000-01-01' order by b;
--#
-- source: t/partition_order.test:683
INSERT into t1 values (1, '2001-01-01 00:00:00');
--#
-- source: t/partition_order.test:684
INSERT into t1 values (2, '2005-01-01 00:00:00');
--#
-- source: t/partition_order.test:685
INSERT into t1 values (30, '2004-01-01 00:00:00');
--#
-- source: t/partition_order.test:686
INSERT into t1 values (35, '2002-01-01 00:00:00');
--#
-- source: t/partition_order.test:688
select * from t1 force index (b) where b > '2000-01-01 00:00:00' order by b;
--#
-- source: t/partition_order.test:727
INSERT into t1 values (1, '01:00:00');
--#
-- source: t/partition_order.test:728
INSERT into t1 values (2, '05:00:00');
--#
-- source: t/partition_order.test:729
INSERT into t1 values (30, '04:00:00');
--#
-- source: t/partition_order.test:730
INSERT into t1 values (35, '02:00:00');
--#
-- source: t/partition_order.test:732
select * from t1 force index (b) where b > '00:00:00' order by b;
--#
-- source: t/partition_order.test:749
INSERT into t1 values (1, 2001);
--#
-- source: t/partition_order.test:750
INSERT into t1 values (2, 2005);
--#
-- source: t/partition_order.test:751
INSERT into t1 values (30, 2004);
--#
-- source: t/partition_order.test:752
INSERT into t1 values (35, 2002);
--#
-- source: t/partition_order.test:754
select * from t1 force index (b) where b > 2000 order by b;
--#
-- source: t/partition_order.test:772
INSERT into t1 values (1, b'00001', NULL);
--#
-- source: t/partition_order.test:773
INSERT into t1 values (2, b'00101', 2);
--#
-- source: t/partition_order.test:774
INSERT into t1 values (30, b'00100', 2);
--#
-- source: t/partition_order.test:775
INSERT into t1 values (35, b'00010', NULL);
--#
-- source: t/partition_order.test:777
select a from t1 force index (b) where b > b'00000' order by b;
--#
-- source: t/partition_order.test:795
INSERT into t1 values (1,  b'000000000000001', NULL);
--#
-- source: t/partition_order.test:796
INSERT into t1 values (2,  b'001010000000101', 2);
--#
-- source: t/partition_order.test:797
INSERT into t1 values (30, b'001000000000100', 2);
--#
-- source: t/partition_order.test:798
INSERT into t1 values (35, b'000100000000010', NULL);
--#
-- source: t/partition_order.test:800
select a from t1 force index (b) where b > b'000000000000000' order by b;
--#
-- source: t/partition_order.test:819
INSERT into t1 values (5, NULL);
--#
-- source: t/partition_order.test:820
INSERT into t1 values (2, 4);
--#
-- source: t/partition_order.test:821
INSERT into t1 values (3, 3);
--#
-- source: t/partition_order.test:822
INSERT into t1 values (4, 5);
--#
-- source: t/partition_order.test:823
INSERT into t1 values (7, 1);
--#
-- source: t/partition_order.test:824
INSERT into t1 values (6, 6);
--#
-- source: t/partition_order.test:827
INSERT into t1 values (40, NULL);
--#
-- source: t/partition_order.test:830
select b,a from t1 force index (b) where b < 10 OR b IS NULL order by b;
--#
-- source: t/partition_order.test:832
select b,a from t1 force index (b) where b < 10 ORDER BY b;
--#
-- source: t/partition_order.test:834
select b,a from t1 force index (b) where b < 10 ORDER BY b DESC;
--#
-- source: t/partition_order.test:841
INSERT into t1 values (1,1,'1'),(2,2,'2'),(1,3,'3'),(2,4,'4'),(1,5,'5');
--#
-- source: t/partition_order.test:842
INSERT into t1 values (2,6,'6'),(1,7,'7'),(2,8,'8'),(1,9,'9');
--#
-- source: t/partition_order.test:843
INSERT into t1 values (1, NULL, NULL), (2, NULL, '10');
--#
-- source: t/partition_order.test:844
select * from t1 where a = 1 order by a desc, b desc;
--#
-- source: t/partition_order.test:845
select * from t1 where a = 1 order by b desc;
--#
-- source: t/partition_pruning.test:32
INSERT INTO t1 VALUES (-1),(0),(1),(2),(3),(4),(5),(6),(7),(8);
--#
-- source: t/partition_pruning.test:36
EXPLAIN SELECT * FROM t1 WHERE a <= 1;
--#
-- source: t/partition_pruning.test:38
EXPLAIN SELECT * FROM t1 WHERE a < 7;
--#
-- source: t/partition_pruning.test:63
SELECT * FROM t1 WHERE a < 1;
--#
-- source: t/partition_pruning.test:65
EXPLAIN SELECT * FROM t1 WHERE a < 1;
--#
-- source: t/partition_pruning.test:66
SELECT * FROM t1 WHERE a < 2;
--#
-- source: t/partition_pruning.test:68
EXPLAIN SELECT * FROM t1 WHERE a < 2;
--#
-- source: t/partition_pruning.test:69
SELECT * FROM t1 WHERE a < 3;
--#
-- source: t/partition_pruning.test:71
EXPLAIN SELECT * FROM t1 WHERE a < 3;
--#
-- source: t/partition_pruning.test:72
SELECT * FROM t1 WHERE a < 4;
--#
-- source: t/partition_pruning.test:74
EXPLAIN SELECT * FROM t1 WHERE a < 4;
--#
-- source: t/partition_pruning.test:75
SELECT * FROM t1 WHERE a < 5;
--#
-- source: t/partition_pruning.test:77
EXPLAIN SELECT * FROM t1 WHERE a < 5;
--#
-- source: t/partition_pruning.test:78
SELECT * FROM t1 WHERE a < 6;
--#
-- source: t/partition_pruning.test:80
EXPLAIN SELECT * FROM t1 WHERE a < 6;
--#
-- source: t/partition_pruning.test:81
SELECT * FROM t1 WHERE a < 7;
--#
-- source: t/partition_pruning.test:84
SELECT * FROM t1 WHERE a <= 1;
--#
-- source: t/partition_pruning.test:87
SELECT * FROM t1 WHERE a <= 2;
--#
-- source: t/partition_pruning.test:89
EXPLAIN SELECT * FROM t1 WHERE a <= 2;
--#
-- source: t/partition_pruning.test:90
SELECT * FROM t1 WHERE a <= 3;
--#
-- source: t/partition_pruning.test:92
EXPLAIN SELECT * FROM t1 WHERE a <= 3;
--#
-- source: t/partition_pruning.test:93
SELECT * FROM t1 WHERE a <= 4;
--#
-- source: t/partition_pruning.test:95
EXPLAIN SELECT * FROM t1 WHERE a <= 4;
--#
-- source: t/partition_pruning.test:96
SELECT * FROM t1 WHERE a <= 5;
--#
-- source: t/partition_pruning.test:98
EXPLAIN SELECT * FROM t1 WHERE a <= 5;
--#
-- source: t/partition_pruning.test:99
SELECT * FROM t1 WHERE a <= 6;
--#
-- source: t/partition_pruning.test:101
EXPLAIN SELECT * FROM t1 WHERE a <= 6;
--#
-- source: t/partition_pruning.test:102
SELECT * FROM t1 WHERE a <= 7;
--#
-- source: t/partition_pruning.test:104
EXPLAIN SELECT * FROM t1 WHERE a <= 7;
--#
-- source: t/partition_pruning.test:107
EXPLAIN SELECT * FROM t1 WHERE a = 1;
--#
-- source: t/partition_pruning.test:108
SELECT * FROM t1 WHERE a = 2;
--#
-- source: t/partition_pruning.test:110
EXPLAIN SELECT * FROM t1 WHERE a = 2;
--#
-- source: t/partition_pruning.test:114
SELECT * FROM t1 WHERE a = 4;
--#
-- source: t/partition_pruning.test:116
EXPLAIN SELECT * FROM t1 WHERE a = 4;
--#
-- source: t/partition_pruning.test:117
SELECT * FROM t1 WHERE a = 5;
--#
-- source: t/partition_pruning.test:119
EXPLAIN SELECT * FROM t1 WHERE a = 5;
--#
-- source: t/partition_pruning.test:120
SELECT * FROM t1 WHERE a = 6;
--#
-- source: t/partition_pruning.test:122
EXPLAIN SELECT * FROM t1 WHERE a = 6;
--#
-- source: t/partition_pruning.test:123
SELECT * FROM t1 WHERE a = 7;
--#
-- source: t/partition_pruning.test:125
EXPLAIN SELECT * FROM t1 WHERE a = 7;
--#
-- source: t/partition_pruning.test:126
SELECT * FROM t1 WHERE a >= 1;
--#
-- source: t/partition_pruning.test:128
EXPLAIN SELECT * FROM t1 WHERE a >= 1;
--#
-- source: t/partition_pruning.test:129
SELECT * FROM t1 WHERE a >= 2;
--#
-- source: t/partition_pruning.test:131
EXPLAIN SELECT * FROM t1 WHERE a >= 2;
--#
-- source: t/partition_pruning.test:132
SELECT * FROM t1 WHERE a >= 3;
--#
-- source: t/partition_pruning.test:134
EXPLAIN SELECT * FROM t1 WHERE a >= 3;
--#
-- source: t/partition_pruning.test:135
SELECT * FROM t1 WHERE a >= 4;
--#
-- source: t/partition_pruning.test:137
EXPLAIN SELECT * FROM t1 WHERE a >= 4;
--#
-- source: t/partition_pruning.test:138
SELECT * FROM t1 WHERE a >= 5;
--#
-- source: t/partition_pruning.test:140
EXPLAIN SELECT * FROM t1 WHERE a >= 5;
--#
-- source: t/partition_pruning.test:141
SELECT * FROM t1 WHERE a >= 6;
--#
-- source: t/partition_pruning.test:143
EXPLAIN SELECT * FROM t1 WHERE a >= 6;
--#
-- source: t/partition_pruning.test:144
SELECT * FROM t1 WHERE a >= 7;
--#
-- source: t/partition_pruning.test:146
EXPLAIN SELECT * FROM t1 WHERE a >= 7;
--#
-- source: t/partition_pruning.test:147
SELECT * FROM t1 WHERE a > 1;
--#
-- source: t/partition_pruning.test:149
EXPLAIN SELECT * FROM t1 WHERE a > 1;
--#
-- source: t/partition_pruning.test:150
SELECT * FROM t1 WHERE a > 2;
--#
-- source: t/partition_pruning.test:152
EXPLAIN SELECT * FROM t1 WHERE a > 2;
--#
-- source: t/partition_pruning.test:153
SELECT * FROM t1 WHERE a > 3;
--#
-- source: t/partition_pruning.test:155
EXPLAIN SELECT * FROM t1 WHERE a > 3;
--#
-- source: t/partition_pruning.test:156
SELECT * FROM t1 WHERE a > 4;
--#
-- source: t/partition_pruning.test:158
EXPLAIN SELECT * FROM t1 WHERE a > 4;
--#
-- source: t/partition_pruning.test:159
SELECT * FROM t1 WHERE a > 5;
--#
-- source: t/partition_pruning.test:161
EXPLAIN SELECT * FROM t1 WHERE a > 5;
--#
-- source: t/partition_pruning.test:162
SELECT * FROM t1 WHERE a > 6;
--#
-- source: t/partition_pruning.test:164
EXPLAIN SELECT * FROM t1 WHERE a > 6;
--#
-- source: t/partition_pruning.test:165
SELECT * FROM t1 WHERE a > 7;
--#
-- source: t/partition_pruning.test:167
EXPLAIN SELECT * FROM t1 WHERE a > 7;
--#
-- source: t/partition_pruning.test:183
INSERT INTO t1 VALUES (-1),(0),(1),(2),(3),(4),(5),(6),(7);
--#
-- source: t/partition_pruning.test:295
INSERT INTO t1 VALUES ('0000-00-00'), ('0000-01-02'), ('0001-01-01'),
      ('1001-00-00'), ('1001-01-01'), ('1002-00-00'), ('2001-01-01');
--#
-- source: t/partition_pruning.test:300
ALTER TABLE t1 DROP KEY a;
--#
-- source: t/partition_pruning.test:370
INSERT INTO t1 VALUES (1, '2009-01-01'), (1, '2009-04-01'), (2, '2009-04-01'),
  (1, '2009-04-02'), (2, '2009-04-02'), (1, '2009-04-02 23:59:59'),
  (1, '2009-04-03'), (2, '2009-04-03'), (1, '2009-04-04'), (2, '2009-04-04'),
  (1, '2009-04-05'), (1, '2009-04-06'), (1, '2009-04-07');
--#
-- source: t/partition_pruning.test:376
EXPLAIN SELECT * FROM t1 WHERE b < CAST('2009-04-03' AS DATETIME);
--#
-- source: t/partition_pruning.test:378
EXPLAIN SELECT * FROM t1 WHERE b <= CAST('2009-04-03' AS DATETIME);
--#
-- source: t/partition_pruning.test:380
EXPLAIN SELECT * FROM t1 WHERE b = CAST('2009-04-03' AS DATETIME);
--#
-- source: t/partition_pruning.test:382
EXPLAIN SELECT * FROM t1 WHERE b >= CAST('2009-04-03' AS DATETIME);
--#
-- source: t/partition_pruning.test:384
EXPLAIN SELECT * FROM t1 WHERE b > CAST('2009-04-03' AS DATETIME);
--#
-- source: t/partition_pruning.test:386
EXPLAIN SELECT * FROM t1
  WHERE b < CAST('2009-04-02 23:59:59' AS DATETIME);
--#
-- source: t/partition_pruning.test:389
EXPLAIN SELECT * FROM t1
  WHERE b <= CAST('2009-04-02 23:59:59' AS DATETIME);
--#
-- source: t/partition_pruning.test:392
EXPLAIN SELECT * FROM t1
  WHERE b = CAST('2009-04-02 23:59:59' AS DATETIME);
--#
-- source: t/partition_pruning.test:395
EXPLAIN SELECT * FROM t1
  WHERE b >= CAST('2009-04-02 23:59:59' AS DATETIME);
--#
-- source: t/partition_pruning.test:398
EXPLAIN SELECT * FROM t1
  WHERE b > CAST('2009-04-02 23:59:59' AS DATETIME);
--#
-- source: t/partition_pruning.test:401
EXPLAIN SELECT * FROM t1 WHERE b < CAST('2009-04-03' AS DATE);
--#
-- source: t/partition_pruning.test:403
EXPLAIN SELECT * FROM t1 WHERE b <= CAST('2009-04-03' AS DATE);
--#
-- source: t/partition_pruning.test:405
EXPLAIN SELECT * FROM t1 WHERE b = CAST('2009-04-03' AS DATE);
--#
-- source: t/partition_pruning.test:407
EXPLAIN SELECT * FROM t1 WHERE b >= CAST('2009-04-03' AS DATE);
--#
-- source: t/partition_pruning.test:409
EXPLAIN SELECT * FROM t1 WHERE b > CAST('2009-04-03' AS DATE);
--#
-- source: t/partition_pruning.test:411
EXPLAIN SELECT * FROM t1 WHERE b < '2009-04-03 00:00:00';
--#
-- source: t/partition_pruning.test:413
EXPLAIN SELECT * FROM t1 WHERE b <= '2009-04-03 00:00:00';
--#
-- source: t/partition_pruning.test:415
EXPLAIN SELECT * FROM t1 WHERE b = '2009-04-03 00:00:00';
--#
-- source: t/partition_pruning.test:417
EXPLAIN SELECT * FROM t1 WHERE b >= '2009-04-03 00:00:00';
--#
-- source: t/partition_pruning.test:419
EXPLAIN SELECT * FROM t1 WHERE b > '2009-04-03 00:00:00';
--#
-- source: t/partition_pruning.test:421
EXPLAIN SELECT * FROM t1 WHERE b < '2009-04-02 23:59:59';
--#
-- source: t/partition_pruning.test:423
EXPLAIN SELECT * FROM t1 WHERE b <= '2009-04-02 23:59:59';
--#
-- source: t/partition_pruning.test:425
EXPLAIN SELECT * FROM t1 WHERE b = '2009-04-02 23:59:59';
--#
-- source: t/partition_pruning.test:427
EXPLAIN SELECT * FROM t1 WHERE b >= '2009-04-02 23:59:59';
--#
-- source: t/partition_pruning.test:429
EXPLAIN SELECT * FROM t1 WHERE b > '2009-04-02 23:59:59';
--#
-- source: t/partition_pruning.test:431
EXPLAIN SELECT * FROM t1 WHERE b < '2009-04-03';
--#
-- source: t/partition_pruning.test:433
EXPLAIN SELECT * FROM t1 WHERE b <= '2009-04-03';
--#
-- source: t/partition_pruning.test:435
EXPLAIN SELECT * FROM t1 WHERE b = '2009-04-03';
--#
-- source: t/partition_pruning.test:437
EXPLAIN SELECT * FROM t1 WHERE b >= '2009-04-03';
--#
-- source: t/partition_pruning.test:439
EXPLAIN SELECT * FROM t1 WHERE b > '2009-04-03';
--#
-- source: t/partition_pruning.test:441
EXPLAIN SELECT * FROM t1
  WHERE b < CAST('2009-04-03 00:00:01' AS DATETIME);
--#
-- source: t/partition_pruning.test:444
EXPLAIN SELECT * FROM t1
  WHERE b <= CAST('2009-04-03 00:00:01' AS DATETIME);
--#
-- source: t/partition_pruning.test:447
EXPLAIN SELECT * FROM t1
  WHERE b = CAST('2009-04-03 00:00:01' AS DATETIME);
--#
-- source: t/partition_pruning.test:450
EXPLAIN SELECT * FROM t1
  WHERE b >= CAST('2009-04-03 00:00:01' AS DATETIME);
--#
-- source: t/partition_pruning.test:453
EXPLAIN SELECT * FROM t1
  WHERE b > CAST('2009-04-03 00:00:01' AS DATETIME);
--#
-- source: t/partition_pruning.test:456
EXPLAIN SELECT * FROM t1
  WHERE b < CAST('2009-04-02 23:59:58' AS DATETIME);
--#
-- source: t/partition_pruning.test:459
EXPLAIN SELECT * FROM t1
  WHERE b <= CAST('2009-04-02 23:59:58' AS DATETIME);
--#
-- source: t/partition_pruning.test:462
EXPLAIN SELECT * FROM t1
  WHERE b = CAST('2009-04-02 23:59:58' AS DATETIME);
--#
-- source: t/partition_pruning.test:465
EXPLAIN SELECT * FROM t1
  WHERE b >= CAST('2009-04-02 23:59:58' AS DATETIME);
--#
-- source: t/partition_pruning.test:468
EXPLAIN SELECT * FROM t1
  WHERE b > CAST('2009-04-02 23:59:58' AS DATETIME);
--#
-- source: t/partition_pruning.test:487
INSERT INTO t1 VALUES (1, '2009-01-01'), (1, '2009-04-01'), (2, '2009-04-01'),
  (1, '2009-04-02'), (2, '2009-04-02'), (1, '2009-04-03'), (2, '2009-04-03'),
  (1, '2009-04-04'), (2, '2009-04-04'), (1, '2009-04-05'), (1, '2009-04-06'),
  (1, '2009-04-07');
--#
-- source: t/partition_pruning.test:835
INSERT INTO t1 VALUES (1, '2009-01-01'), (2, NULL);
--#
-- source: t/partition_pruning.test:839
EXPLAIN SELECT * FROM t1 WHERE b < CAST('2009-04-99' AS DATETIME);
--#
-- source: t/partition_pruning.test:862
SELECT a,b FROM t1 WHERE b >= '2008-12-01' AND b < '2009-12-00';
--#
-- source: t/partition_pruning.test:868
create table t1 ( a int not null) partition by hash(a) partitions 2;
--#
-- source: t/partition_pruning.test:876
explain select * from t1 where a=5 and a=6;
--#
-- source: t/partition_pruning.test:880
create table t1 (
  a int(11) not null
) partition by hash (a) partitions 2;
--#
-- source: t/partition_pruning.test:895
explain select * from t1 where a=1 or a=2;
--#
-- source: t/partition_pruning.test:898
create table t2 (
  a int not null,
  b int not null
) partition by key(a,b) partitions 2;
--#
-- source: t/partition_pruning.test:910
explain select * from t2 where a=1;
--#
-- source: t/partition_pruning.test:912
explain select * from t2 where b=1;
--#
-- source: t/partition_pruning.test:915
explain select * from t2 where a=1 and b=1;
--#
-- source: t/partition_pruning.test:927
ALTER TABLE t3 REMOVE PARTITIONING;
--#
-- source: t/partition_pruning.test:929
insert into t3 values (5),(15);
--#
-- source: t/partition_pruning.test:933
explain select * from t3 where a=11;
--#
-- source: t/partition_pruning.test:935
explain select * from t3 where a=10;
--#
-- source: t/partition_pruning.test:937
explain select * from t3 where a=20;
--#
-- source: t/partition_pruning.test:939
explain select * from t3 where a=30;
--#
-- source: t/partition_pruning.test:948
ALTER TABLE t4 REMOVE PARTITIONING;
--#
-- source: t/partition_pruning.test:950
insert into t4 values (10,2), (10,4);
--#
-- source: t/partition_pruning.test:955
explain select * from t4 where (a=10 and b=1) or (a=10 and b=2);
--#
-- source: t/partition_pruning.test:959
explain select * from t4
  where (a=10 and b=1) or (a=10 and b=2) or (a=10 and b = 3);
--#
-- source: t/partition_pruning.test:964
explain select * from t4 where (a=10 and b=2) or (a=10 and b=3)
  or (a=10 and b = 4);
--#
-- source: t/partition_pruning.test:969
explain select * from t4 where (a=10 and b=1) or a=11;
--#
-- source: t/partition_pruning.test:973
explain select * from t4 where (a=10 and b=2) or a=11;
--#
-- source: t/partition_pruning.test:975
drop table t1, t2, t3, t4;
--#
-- source: t/partition_pruning.test:987
ALTER TABLE t5 REMOVE PARTITIONING;
--#
-- source: t/partition_pruning.test:990
insert into t5 values (10,2,0,0), (10,4,0,0), (10,2,0,1), (10,4,0,1);
--#
-- source: t/partition_pruning.test:993
explain select * from t5;
--#
-- source: t/partition_pruning.test:997
explain select * from t5
  where (a=10 and b=1) or (a=10 and b=2) or (a=10 and b = 3);
--#
-- source: t/partition_pruning.test:1002
explain select * from t5 where (a=10 and b=2) or (a=10 and b=3)
  or (a=10 and b = 4);
--#
-- source: t/partition_pruning.test:1007
explain select * from t5 where (c=1 and d=1);
--#
-- source: t/partition_pruning.test:1009
explain select * from t5 where (c=2 and d=1);
--#
-- source: t/partition_pruning.test:1013
explain select * from t5 where (a=10 and b=2 and c=1 and d=1) or
(c=2 and d=1);
--#
-- source: t/partition_pruning.test:1018
explain select * from t5 where (a=10 and b=2 and c=1 and d=1) or
(b=2 and c=2 and d=1);
--#
-- source: t/partition_pruning.test:1031
ALTER TABLE t6 REMOVE PARTITIONING;
--#
-- source: t/partition_pruning.test:1033
insert into t6 values (1),(3),(5);
--#
-- source: t/partition_pruning.test:1037
explain select * from t6 where a <  1;
--#
-- source: t/partition_pruning.test:1039
explain select * from t6 where a <= 1;
--#
-- source: t/partition_pruning.test:1041
explain select * from t6 where a >  9;
--#
-- source: t/partition_pruning.test:1043
explain select * from t6 where a >= 9;
--#
-- source: t/partition_pruning.test:1046
explain select * from t6 where a > 0 and a < 5;
--#
-- source: t/partition_pruning.test:1048
explain select * from t6 where a > 5 and a < 12;
--#
-- source: t/partition_pruning.test:1050
explain select * from t6 where a > 3 and a < 8 ;
--#
-- source: t/partition_pruning.test:1053
explain select * from t6 where a >= 0 and a <= 5;
--#
-- source: t/partition_pruning.test:1055
explain select * from t6 where a >= 5 and a <= 12;
--#
-- source: t/partition_pruning.test:1057
explain select * from t6 where a >= 3 and a <= 8;
--#
-- source: t/partition_pruning.test:1060
explain select * from t6 where a > 3 and a < 5;
--#
-- source: t/partition_pruning.test:1114
ALTER TABLE t7 REMOVE PARTITIONING;
--#
-- source: t/partition_pruning.test:1116
insert into t7 values (10),(30),(50);
--#
-- source: t/partition_pruning.test:1117
ANALYZE TABLE t7;
--#
-- source: t/partition_pruning.test:1121
explain select * from t7 where a < 5;
--#
-- source: t/partition_pruning.test:1123
explain select * from t7 where a < 9;
--#
-- source: t/partition_pruning.test:1125
explain select * from t7 where a <= 9;
--#
-- source: t/partition_pruning.test:1127
explain select * from t7 where a = 9;
--#
-- source: t/partition_pruning.test:1129
explain select * from t7 where a >= 9;
--#
-- source: t/partition_pruning.test:1131
explain select * from t7 where a > 9;
--#
-- source: t/partition_pruning.test:1133
explain select * from t7 where a < 10;
--#
-- source: t/partition_pruning.test:1135
explain select * from t7 where a <= 10;
--#
-- source: t/partition_pruning.test:1137
explain select * from t7 where a = 10;
--#
-- source: t/partition_pruning.test:1139
explain select * from t7 where a >= 10;
--#
-- source: t/partition_pruning.test:1141
explain select * from t7 where a > 10;
--#
-- source: t/partition_pruning.test:1145
explain select * from t7 where a < 89;
--#
-- source: t/partition_pruning.test:1147
explain select * from t7 where a <= 89;
--#
-- source: t/partition_pruning.test:1149
explain select * from t7 where a = 89;
--#
-- source: t/partition_pruning.test:1151
explain select * from t7 where a > 89;
--#
-- source: t/partition_pruning.test:1153
explain select * from t7 where a >= 89;
--#
-- source: t/partition_pruning.test:1155
explain select * from t7 where a < 90;
--#
-- source: t/partition_pruning.test:1157
explain select * from t7 where a <= 90;
--#
-- source: t/partition_pruning.test:1159
explain select * from t7 where a = 90;
--#
-- source: t/partition_pruning.test:1161
explain select * from t7 where a > 90;
--#
-- source: t/partition_pruning.test:1163
explain select * from t7 where a >= 90;
--#
-- source: t/partition_pruning.test:1165
explain select * from t7 where a > 91;
--#
-- source: t/partition_pruning.test:1169
explain select * from t7 where a > 11 and a < 29;
--#
-- source: t/partition_pruning.test:1247
ALTER TABLE t8 REMOVE PARTITIONING;
--#
-- source: t/partition_pruning.test:1249
insert into t8 values ('1985-05-05'),('1995-05-05');
--#
-- source: t/partition_pruning.test:1250
ANALYZE TABLE t8;
--#
-- source: t/partition_pruning.test:1253
explain select * from t8 where a < '1980-02-02';
--#
-- source: t/partition_pruning.test:1263
ALTER TABLE t9 REMOVE PARTITIONING;
--#
-- source: t/partition_pruning.test:1265
insert into t9 values ('2005-05-05'), ('2005-04-04');
--#
-- source: t/partition_pruning.test:1266
ANALYZE TABLE t9;
--#
-- source: t/partition_pruning.test:1269
explain select * from t9 where a <  '2004-12-19';
--#
-- source: t/partition_pruning.test:1271
explain select * from t9 where a <= '2004-12-19';
--#
-- source: t/partition_pruning.test:1273
drop table t5,t6,t7,t8,t9;
--#
-- source: t/partition_pruning.test:1303
explain select * from t1 where a1 > 3;
--#
-- source: t/partition_pruning.test:1305
explain select * from t1 where a1 >= 3;
--#
-- source: t/partition_pruning.test:1308
explain select * from t1 where a1 < 3 and a1 > 3;
--#
-- source: t/partition_pruning.test:1323
insert into t3 values (1,1),(2,2),(3,3);
--#
-- source: t/partition_pruning.test:1327
explain select * from t3 where a=2 or b=1;
--#
-- source: t/partition_pruning.test:1329
explain select * from t3 where a=4 or b=2;
--#
-- source: t/partition_pruning.test:1331
explain select * from t3 where (a=2 or b=1) and (a=4 or b=2) ;
--#
-- source: t/partition_pruning.test:1335
create table t1 (a int) partition by hash(a) partitions 2;
--#
-- source: t/partition_pruning.test:1351
create table t1 (a int not null, b int not null, key(a), key(b))
  partition by hash(a) partitions 4;
--#
-- source: t/partition_pruning.test:1357
insert into t1 values (1,1),(2,2),(3,3),(4,4);
--#
-- source: t/partition_pruning.test:1361
explain
select * from t1 x, t1 y
where x.b = y.b and (x.a=1 or x.a=2) and (y.a=2 or y.a=3);
--#
-- source: t/partition_pruning.test:1366
explain
select * from t1 x, t1 y where x.a = y.a and (x.a=1 or x.a=2);
--#
-- source: t/partition_pruning.test:1372
create table t1 (a int) partition by hash(a) partitions 20;
--#
-- source: t/partition_pruning.test:1380
explain select * from t1 where a >  1 and a < 3;
--#
-- source: t/partition_pruning.test:1384
explain select * from t1 where a >  1 and a <= 3;
--#
-- source: t/partition_pruning.test:1386
explain select * from t1 where a >= 1 and a <= 3;
--#
-- source: t/partition_pruning.test:1405
explain select * from t1 where b >  1 and b < 3;
--#
-- source: t/partition_pruning.test:1407
explain select * from t1 where b >  1 and b < 3 and (a =1 or a =2);
--#
-- source: t/partition_pruning.test:1423
insert into t1 values (1),(1),(2),(2),(3),(4),(3),(4);
--#
-- source: t/partition_pruning.test:1434
show status like 'Handler_read_rnd_next';
--#
-- source: t/partition_pruning.test:1435
show status like 'Handler_external_lock';
--#
-- source: t/partition_pruning.test:1564
CREATE TABLE `t1` (
  `a` int(11) default NULL
);
--#
-- source: t/partition_pruning.test:1569
CREATE TABLE `t2` (
  `a` int(11) default NULL,
  KEY `a` (`a`)
) ;
--#
-- source: t/partition_pruning.test:1574
insert into t2 select A.a + 10*(B.a + 10* C.a) from t1 A, t1 B, t1 C ;
--#
-- source: t/partition_pruning.test:1575
insert into t1 select a from t2;
--#
-- source: t/partition_pruning.test:1594
CREATE TABLE `t3` (
  `a` int(11) default NULL,
  `b` int(11) default NULL
);
--#
-- source: t/partition_pruning.test:1600
explain insert into t2 select a,1 from t1 where a < 200;
--#
-- source: t/partition_pruning.test:1601
insert into t2 select a,1 from t1 where a < 200;
--#
-- source: t/partition_pruning.test:1602
insert into t2 select a,2 from t1 where a >= 200 and a < 400;
--#
-- source: t/partition_pruning.test:1603
insert into t2 select a,3 from t1 where a >= 400 and a < 600;
--#
-- source: t/partition_pruning.test:1604
insert into t2 select a,4 from t1 where a >= 600 and a < 800;
--#
-- source: t/partition_pruning.test:1605
insert into t2 select a,5 from t1 where a >= 800 and a < 1001;
--#
-- source: t/partition_pruning.test:1705
insert into t2 select a,1 from t1 where a < 100;
--#
-- source: t/partition_pruning.test:1706
insert into t2 select a,2 from t1 where a >= 200 and a < 300;
--#
-- source: t/partition_pruning.test:1707
insert into t2 select a,3 from t1 where a >= 300 and a < 400;
--#
-- source: t/partition_pruning.test:1708
insert into t2 select a,4 from t1 where a >= 400 and a < 500;
--#
-- source: t/partition_pruning.test:1709
insert into t2 select a,5 from t1 where a >= 500 and a < 600;
--#
-- source: t/partition_pruning.test:1710
insert into t2 select a,6 from t1 where a >= 600 and a < 700;
--#
-- source: t/partition_pruning.test:1711
insert into t2 select a,7 from t1 where a >= 700 and a < 800;
--#
-- source: t/partition_pruning.test:1712
insert into t2 select a,8 from t1 where a >= 800 and a < 900;
--#
-- source: t/partition_pruning.test:1713
insert into t2 select a,9 from t1 where a >= 900 and a < 1001;
--#
-- source: t/partition_pruning.test:1717
explain select * from t2;
--#
-- source: t/partition_pruning.test:1720
explain select * from t2 where a = 101;
--#
-- source: t/partition_pruning.test:1722
explain select * from t2 where a = 550;
--#
-- source: t/partition_pruning.test:1724
explain select * from t2 where a = 833;
--#
-- source: t/partition_pruning.test:1726
explain select * from t2 where (a = 100 OR a = 900);
--#
-- source: t/partition_pruning.test:1728
explain select * from t2 where (a > 100 AND a < 600);
--#
-- source: t/partition_pruning.test:1730
explain select * from t2 where b = 4;
--#
-- source: t/partition_pruning.test:1733
explain select * from t2 where b = 6;
--#
-- source: t/partition_pruning.test:1738
explain select * from t2 where b in (1,3,5);
--#
-- source: t/partition_pruning.test:1743
explain select * from t2 where b in (2,4,6);
--#
-- source: t/partition_pruning.test:1748
explain select * from t2 where b in (7,8,9);
--#
-- source: t/partition_pruning.test:1753
explain select * from t2 where b > 5;
--#
-- source: t/partition_pruning.test:1758
explain select * from t2 where b > 5 and b < 9;
--#
-- source: t/partition_pruning.test:1763
explain select * from t2 where b > 5 and b < 7;
--#
-- source: t/partition_pruning.test:1768
explain select * from t2 where b > 0 and b < 5;
--#
-- source: t/partition_pruning.test:1780
show status like 'Handler_read_key';
--#
-- source: t/partition_pruning.test:1794
SET @@optimizer_trace="enabled=on";
--#
-- source: t/partition_pruning.test:1800
SELECT * FROM INFORMATION_SCHEMA.OPTIMIZER_TRACE;
--#
-- source: t/partition_pruning.test:1801
SET @@optimizer_trace="enabled=off";
--#
-- source: t/partition_pruning.test:1833
show status like 'Handler_read_prev';
--#
-- source: t/partition_pruning.test:1834
show status like 'Handler_read_next';
--#
-- source: t/partition_pruning.test:1864
insert into t1 values (9, 9), (8, 8), (7, 7), (6, 6), (5, 5),
                      (4, 4), (3, 3), (2, 2), (1, 1);
--#
-- source: t/partition_pruning.test:1866
select * from t1 where f_int1 between 5 and 15 order by f_int1;
--#
-- source: t/partition_pruning.test:1896
insert into t1 set f_int1 = null;
--#
-- source: t/partition_pruning.test:1899
select * from t1 where f_int1 is null;
--#
-- source: t/partition_pruning.test:1901
explain select * from t1 where f_int1 is null;
--#
-- source: t/partition_pruning.test:1919
insert into t1 values (1,1),(1,2),(1,3),(1,4),
  (2,1),(2,2),(2,3),(2,4);
--#
-- source: t/partition_pruning.test:1923
explain select * from t1 where a=1 AND (b=1 OR b=2);
--#
-- source: t/partition_pruning.test:1939
insert into t1 values (1,1),(1,2),(1,3),(1,4),
  (2,1),(2,2),(2,3),(2,4), (NULL,1);
--#
-- source: t/partition_pruning.test:1944
explain select * from t1 where a IS NULL AND (b=1 OR b=2);
--#
-- source: t/partition_pruning.test:1947
explain select * from t1 where (a IS NULL or a < 1) AND (b=1 OR b=2);
--#
-- source: t/partition_pruning.test:1949
explain select * from t1 where (a IS NULL or a < 2) AND (b=1 OR b=2);
--#
-- source: t/partition_pruning.test:1951
explain select * from t1 where (a IS NULL or a <= 1) AND (b=1 OR b=2);
--#
-- source: t/partition_pruning.test:1965
insert into t1 values (NULL), (0),(1),(2),(3),(4),(5),(6);
--#
-- source: t/partition_pruning.test:1968
explain select * from t1 where a is null or a < 2;
--#
-- source: t/partition_pruning.test:1981
insert into t1 values (0),(1),(null);
--#
-- source: t/partition_pruning.test:1984
select count(*) from t1 where s1 < 0 or s1 is null;
--#
-- source: t/partition_pruning.test:1986
explain select count(*) from t1 where s1 < 0 or s1 is null;
--#
-- source: t/partition_pruning.test:2002
insert into t1 values ('na');
--#
-- source: t/partition_pruning.test:2004
select * from t1 where a like 'n%';
--#
-- source: t/partition_pruning.test:2009
create table t1 (s1 varchar(15)) partition by key (s1);
--#
-- source: t/partition_pruning.test:2014
select * from t1 where s1 = 0 or s1 is null;
--#
-- source: t/partition_pruning.test:2015
insert into t1 values ('aa'),('bb'),('0');
--#
-- source: t/partition_pruning.test:2018
explain select * from t1 where s1 = 0 or s1 is null;
--#
-- source: t/partition_pruning.test:2034
insert into t2 values (1,1),(2,2);
--#
-- source: t/partition_pruning.test:2047
explain select 1 from t1 union all select 2;
--#
-- source: t/partition_pruning.test:2063
insert into t1 values (5),(15),(105),(1005);
--#
-- source: t/partition_pruning.test:2064
insert into t1 values (18446744073709551000+1);
--#
-- source: t/partition_pruning.test:2065
insert into t1 values (18446744073709551614-1);
--#
-- source: t/partition_pruning.test:2069
explain select * from t1 where a < 10;
--#
-- source: t/partition_pruning.test:2071
explain select * from t1
  where a >= 18446744073709551000-1 and a <= 18446744073709551000+1;
--#
-- source: t/partition_pruning.test:2075
explain select * from t1
  where a between 18446744073709551001 and 18446744073709551002;
--#
-- source: t/partition_pruning.test:2079
explain select * from t1 where a = 18446744073709551000;
--#
-- source: t/partition_pruning.test:2081
explain select * from t1 where a = 18446744073709551613;
--#
-- source: t/partition_pruning.test:2083
explain select * from t1 where a = 18446744073709551614;
--#
-- source: t/partition_pruning.test:2117
insert into t1 values (0x20), (0x20), (0x41), (0x41), (0xFE), (0xFE);
--#
-- source: t/partition_pruning.test:2119
insert into t2 values (0x20), (0x20), (0x41), (0x41), (0xFE), (0xFE);
--#
-- source: t/partition_pruning.test:2122
explain select * from t1 where a=0;
--#
-- source: t/partition_pruning.test:2124
explain select * from t2 where a=0;
--#
-- source: t/partition_pruning.test:2126
explain select * from t1 where a=0xFE;
--#
-- source: t/partition_pruning.test:2128
explain select * from t2 where a=0xFE;
--#
-- source: t/partition_pruning.test:2130
explain select * from t1 where a > 0xFE AND a <= 0xFF;
--#
-- source: t/partition_pruning.test:2132
explain select * from t2 where a > 0xFE AND a <= 0xFF;
--#
-- source: t/partition_pruning.test:2134
explain select * from t1 where a >= 0xFE AND a <= 0xFF;
--#
-- source: t/partition_pruning.test:2136
explain select * from t2 where a >= 0xFE AND a <= 0xFF;
--#
-- source: t/partition_pruning.test:2138
explain select * from t1 where a < 64 AND a >= 63;
--#
-- source: t/partition_pruning.test:2140
explain select * from t2 where a < 64 AND a >= 63;
--#
-- source: t/partition_pruning.test:2142
explain select * from t1 where a <= 64 AND a >= 63;
--#
-- source: t/partition_pruning.test:2144
explain select * from t2 where a <= 64 AND a >= 63;
--#
-- source: t/partition_pruning.test:2159
insert into t1 values (9),(19),(0xFFFF0000FFFF000-1), (0xFFFF0000FFFFFFF-1);
--#
-- source: t/partition_pruning.test:2164
explain select * from t1 where
  a >= 2305561538531885056-10 and a <= 2305561538531885056-8;
--#
-- source: t/partition_pruning.test:2168
explain select * from t1 where
  a > 0xFFFFFFFFFFFFFFEC and a < 0xFFFFFFFFFFFFFFEE;
--#
-- source: t/partition_pruning.test:2172
explain select * from t1 where a>=0 and a <= 0xFFFFFFFFFFFFFFFF;
--#
-- source: t/partition_pruning.test:2185
insert into t1 values (-15),(-5),(5),(15),(-15),(-5),(5),(15);
--#
-- source: t/partition_pruning.test:2188
explain select * from t1 where a>-2 and a <=0;
--#
-- source: t/partition_pruning.test:2205
INSERT INTO t1 VALUES ('2007-03-01 12:00:00');
--#
-- source: t/partition_pruning.test:2206
INSERT INTO t1 VALUES ('2007-03-07 12:00:00');
--#
-- source: t/partition_pruning.test:2207
INSERT INTO t1 VALUES ('2007-03-08 12:00:00');
--#
-- source: t/partition_pruning.test:2208
INSERT INTO t1 VALUES ('2007-03-15 12:00:00');
--#
-- source: t/partition_pruning.test:2212
explain select * from t1 where recdate < '2007-03-08 00:00:00';
--#
-- source: t/partition_pruning.test:2224
INSERT INTO t1 VALUES ('2005-03-01 12:00:00');
--#
-- source: t/partition_pruning.test:2226
INSERT INTO t1 VALUES ('2006-03-01 12:00:00');
--#
-- source: t/partition_pruning.test:2232
explain select * from t1 where recdate < '2006-01-01 00:00:00';
--#
-- source: t/partition_pruning.test:2239
insert into t0 values (0),(1),(2),(3),(4),(5),(6),(7),(8),(9);
--#
-- source: t/partition_pruning.test:2248
ALTER TABLE t0 REMOVE PARTITIONING;
--#
-- source: t/partition_pruning.test:2250
insert into t1 select A.a + 10*B.a from t0 A, t0 B;
--#
-- source: t/partition_pruning.test:2255
explain select * from t1 where a between 10 and 13;
--#
-- source: t/partition_pruning.test:2257
explain select * from t1 where a between 10 and 10+33;
--#
-- source: t/partition_pruning.test:2273
INSERT INTO t1 VALUES (1, 1, 1, 1), (2, 3, 1, 1);
--#
-- source: t/partition_pruning.test:2274
INSERT INTO t1 VALUES (1, 2, 1, 1), (2, 4, 1, 1);
--#
-- source: t/partition_pruning.test:2276
SELECT * FROM t1 WHERE c1 = 1 AND c2 < 1;
--#
-- source: t/partition_pruning.test:2277
SELECT * FROM t1 WHERE c1 = 1 AND c2 <= 1;
--#
-- source: t/partition_pruning.test:2278
SELECT * FROM t1 WHERE c1 = 1 AND c2 = 1;
--#
-- source: t/partition_pruning.test:2279
SELECT * FROM t1 WHERE c1 = 1 AND c2 >= 1;
--#
-- source: t/partition_pruning.test:2280
SELECT * FROM t1 WHERE c1 = 1 AND c2 > 1;
--#
-- source: t/partition_pruning.test:2281
SELECT * FROM t1 WHERE c1 = 1 AND c2 < 3;
--#
-- source: t/partition_pruning.test:2282
SELECT * FROM t1 WHERE c1 = 1 AND c2 <= 3;
--#
-- source: t/partition_pruning.test:2283
SELECT * FROM t1 WHERE c1 = 2 AND c2 <= 3;
--#
-- source: t/partition_pruning.test:2284
SELECT * FROM t1 WHERE c1 = 2 AND c2 = 3;
--#
-- source: t/partition_pruning.test:2285
SELECT * FROM t1 WHERE c1 = 2 AND c2 >= 3;
--#
-- source: t/partition_pruning.test:2286
SELECT * FROM t1 WHERE c1 = 2 AND c2 > 3;
--#
-- source: t/partition_pruning.test:2287
SELECT * FROM t1 WHERE c1 = 2 AND c2 < 4;
--#
-- source: t/partition_pruning.test:2288
SELECT * FROM t1 WHERE c1 = 2 AND c2 <= 4;
--#
-- source: t/partition_pruning.test:2289
SELECT * FROM t1 WHERE c1 = 2 AND c2 = 4;
--#
-- source: t/partition_pruning.test:2290
SELECT * FROM t1 WHERE c1 = 2 AND c2 >= 4;
--#
-- source: t/partition_pruning.test:2291
SELECT * FROM t1 WHERE c1 = 2 AND c2 > 4;
--#
-- source: t/partition_pruning.test:2293
EXPLAIN SELECT * FROM t1 WHERE c1 = 1 AND c2 < 1;
--#
-- source: t/partition_pruning.test:2295
EXPLAIN SELECT * FROM t1 WHERE c1 = 1 AND c2 <= 1;
--#
-- source: t/partition_pruning.test:2297
EXPLAIN SELECT * FROM t1 WHERE c1 = 1 AND c2 = 1;
--#
-- source: t/partition_pruning.test:2299
EXPLAIN SELECT * FROM t1 WHERE c1 = 1 AND c2 >= 1;
--#
-- source: t/partition_pruning.test:2301
EXPLAIN SELECT * FROM t1 WHERE c1 = 1 AND c2 > 1;
--#
-- source: t/partition_pruning.test:2303
EXPLAIN SELECT * FROM t1 WHERE c1 = 1 AND c2 < 3;
--#
-- source: t/partition_pruning.test:2305
EXPLAIN SELECT * FROM t1 WHERE c1 = 1 AND c2 <= 3;
--#
-- source: t/partition_pruning.test:2307
EXPLAIN SELECT * FROM t1 WHERE c1 = 2 AND c2 <= 3;
--#
-- source: t/partition_pruning.test:2309
EXPLAIN SELECT * FROM t1 WHERE c1 = 2 AND c2 = 3;
--#
-- source: t/partition_pruning.test:2311
EXPLAIN SELECT * FROM t1 WHERE c1 = 2 AND c2 >= 3;
--#
-- source: t/partition_pruning.test:2313
EXPLAIN SELECT * FROM t1 WHERE c1 = 2 AND c2 > 3;
--#
-- source: t/partition_pruning.test:2315
EXPLAIN SELECT * FROM t1 WHERE c1 = 2 AND c2 < 4;
--#
-- source: t/partition_pruning.test:2317
EXPLAIN SELECT * FROM t1 WHERE c1 = 2 AND c2 <= 4;
--#
-- source: t/partition_pruning.test:2319
EXPLAIN SELECT * FROM t1 WHERE c1 = 2 AND c2 = 4;
--#
-- source: t/partition_pruning.test:2321
EXPLAIN SELECT * FROM t1 WHERE c1 = 2 AND c2 >= 4;
--#
-- source: t/partition_pruning.test:2323
EXPLAIN SELECT * FROM t1 WHERE c1 = 2 AND c2 > 4;
--#
-- source: t/partition_pruning.test:2342
SET time_zone = '+00:00';
--#
-- source: t/partition_pruning.test:2345
INSERT INTO tp VALUES (1, '2020-01-01');
--#
-- source: t/partition_pruning.test:2346
INSERT INTO tp VALUES (1, '2020-02-01');
--#
-- source: t/partition_pruning.test:2348
SELECT COUNT(*) FROM tp PARTITION(p1);
--#
-- source: t/partition_pruning.test:2349
SELECT COUNT(*) FROM tp PARTITION(p2);
--#
-- source: t/partition_pruning.test:2351
SELECT * FROM tp WHERE ts >= '2020-01-01 00:00:00+00:00' AND ts <='2020-02-01 00:00:00+00:00';
--#
-- source: t/partition_pruning.test:2361
DROP TABLE tp;
--#
-- source: t/partition_pruning.test:2376
CREATE TABLE t2 ( pk INT PRIMARY KEY AUTO_INCREMENT, c INT);
--#
-- source: t/partition_pruning.test:2385
CREATE TABLE t4 ( pk INT PRIMARY KEY AUTO_INCREMENT, c INT);
--#
-- source: t/partition_pruning.test:2386
CREATE TABLE t5 ( pk INT PRIMARY KEY AUTO_INCREMENT, c INT);
--#
-- source: t/partition_pruning.test:2393
INSERT INTO t1(c) VALUES (1),  (2),  (3),  (4),  (5),  (6),  (7),  (8),  (9),  (10);
--#
-- source: t/partition_pruning.test:2394
INSERT INTO t1(c) VALUES (11), (12), (13), (14), (15), (16), (17), (18), (19), (20);
--#
-- source: t/partition_pruning.test:2395
INSERT INTO t2(c) VALUES (21), (22), (23), (24), (25), (26), (27), (28), (29), (30);
--#
-- source: t/partition_pruning.test:2396
INSERT INTO t3(c) VALUES (31), (32), (33), (34), (35), (36), (37), (38), (39), (40);
--#
-- source: t/partition_pruning.test:2397
INSERT INTO t4(c) VALUES (41), (42), (43), (44), (45), (46), (47), (48), (49), (50);
--#
-- source: t/partition_pruning.test:2398
INSERT INTO t5(c) VALUES (51), (52), (53), (54), (55), (56), (57), (58), (59), (60);
--#
-- source: t/partition_pruning.test:2507
CREATE TABLE t1 (c0 int);
--#
-- source: t/partition_pruning.test:2508
CREATE TABLE t2 (c1 int, c2 int) PARTITION BY KEY (c1) PARTITIONS 4;
--#
-- source: t/partition_pruning.test:2510
SELECT * from t2 WHERE c2 IN ((SELECT c0 FROM t1 LIMIT 1),null);
--#
-- source: t/partition_pruning.test:2511
SELECT * from t2 WHERE c2 NOT IN ((SELECT c0 FROM t1 LIMIT 1),null);
--#
-- source: t/partition_pruning.test:2534
EXPLAIN INSERT INTO t1 (f1,f2,f3) VALUES (now(),10001,'1976-11-31');
--#
-- source: t/partition_pruning.test:2535
SET TIMESTAMP=UNIX_TIMESTAMP('1975-03-11 12:00:00');
--#
-- source: t/partition_pruning.test:2536
EXPLAIN INSERT INTO t1 (f1,f2,f3) VALUES (now(),10001,'2000-11-31');
--#
-- source: t/partition_pruning.test:2550
set @a=1,@b=22;
--#
-- source: t/partition_pruning.test:2551
EXPLAIN INSERT INTO t1(a,b) VALUES (@a,@b);
--#
-- source: t/partition_pruning.test:2552
EXPLAIN INSERT INTO t1 VALUES (@a, 1), (@b, 2);
--#
-- source: t/partition_pruning.test:2554
set @a=11,@b=22;
--#
-- source: t/partition_pruning.test:2558
PREPARE s from "EXPLAIN INSERT INTO t1(a,b) VALUES (?,?)";
--#
-- source: t/partition_pruning.test:2560
EXECUTE s USING @a,@b;
--#
-- source: t/partition_pruning.test:2565
PREPARE p from "EXPLAIN INSERT INTO t1(a,b) VALUES (?,1), (?,2)";
--#
-- source: t/partition_pruning.test:2567
EXECUTE p USING @a,@b;
--#
-- source: t/partition_pruning.test:2586
EXPLAIN INSERT INTO t1 (id, f1) VALUES (1,RAND());
--#
-- source: t/partition_pruning.test:2587
EXPLAIN INSERT INTO t1  VALUES (20,RAND());
--#
-- source: t/partition_range.test:13
CREATE TABLE t1 (
 a INT,
 b INT,
 KEY a (a,b)
)
PARTITION BY HASH (a) PARTITIONS 1;
--#
-- source: t/partition_range.test:21
INSERT INTO t1 VALUES (0, 580092), (3, 894076), (4, 805483), (4, 913540), (6, 611137), (8, 171602), (9, 599495), (9, 746305), (10, 272829), (10, 847519), (12, 258869), (12, 929028), (13, 288970), (15, 20971), (15, 105839), (16, 788272), (17, 76914), (18, 827274), (19, 802258), (20, 123677), (20, 587729), (22, 701449), (25, 31565), (25, 230782), (25, 442887), (25, 733139), (25, 851020);
--#
-- source: t/partition_range.test:25
EXPLAIN SELECT a, MAX(b) FROM t1 WHERE a IN (10, 100, 3) GROUP BY a;
--#
-- source: t/partition_range.test:54
INSERT INTO t1 VALUES ('2007-03-01 12:00:00'), ('2007-03-07 12:00:00');
--#
-- source: t/partition_range.test:55
INSERT INTO t1 VALUES ('2007-03-08 12:00:00'), ('2007-03-15 12:00:00');
--#
-- source: t/partition_range.test:57
explain select * from t1 where a < '2007-03-08 00:00:00';
--#
-- source: t/partition_range.test:58
explain select * from t1 where a < '2007-03-08 00:00:01';
--#
-- source: t/partition_range.test:59
explain select * from t1 where a <= '2007-03-08 00:00:00';
--#
-- source: t/partition_range.test:60
explain select * from t1 where a <= '2007-03-07 23:59:59';
--#
-- source: t/partition_range.test:61
explain select * from t1 where a < '2007-03-07 23:59:59';
--#
-- source: t/partition_range.test:71
insert into t1 values ('2003-12-30'),('2004-12-31');
--#
-- source: t/partition_range.test:74
explain select * from t1 where a <= '2003-12-31';
--#
-- source: t/partition_range.test:75
select * from t1 where a <= '2003-12-31';
--#
-- source: t/partition_range.test:76
explain select * from t1 where a <= '2005-01-01';
--#
-- source: t/partition_range.test:77
select * from t1 where a <= '2005-01-01';
--#
-- source: t/partition_range.test:85
insert into t1 values ('2004-01-01 11:59:29'),('2005-01-01 11:59:59');
--#
-- source: t/partition_range.test:88
explain select * from t1 where a <= '2004-01-01 11:59.59';
--#
-- source: t/partition_range.test:89
select * from t1 where a <= '2004-01-01 11:59:59';
--#
-- source: t/partition_range.test:125
alter table t1 add partition (partition p1 values less than (100000));
--#
-- source: t/partition_rename_longfilename.test:25
RENAME TABLE t1 TO `t2_............................end`;
--#
-- source: t/partition_rename_longfilename.test:37
SELECT * FROM `t2_............................end`;
--#
-- source: t/partition_rename_longfilename.test:38
RENAME TABLE `t2_............................end` to t1;
--#
-- source: t/partition_sync.test:45
DROP TABLE IF EXISTS tbl_with_partitions;
--#
-- source: t/partition_sync.test:48
CREATE TABLE tbl_with_partitions ( i INT ) 
	PARTITION BY HASH(i);
--#
-- source: t/partition_sync.test:50
INSERT INTO tbl_with_partitions VALUES (1);
--#
-- source: t/partition_sync.test:62
SET AUTOCOMMIT = 0;
--#
-- source: t/partition_sync.test:63
SELECT * FROM tbl_with_partitions;
--#
-- source: t/partition_sync.test:68
set session debug="+d,abort_copy_table";
--#
-- source: t/partition_sync.test:70
ALTER TABLE tbl_with_partitions ADD COLUMN f INT, ALGORITHM=COPY;
--#
-- source: t/partition_sync.test:87
DROP TABLE tbl_with_partitions;
--#
-- source: t/partition_truncate.test:5
drop table if exists t1, t2, t3, t4;
--#
-- source: t/partition_truncate.test:11
alter table t1 truncate partition p1,p1;
--#
-- source: t/partition_truncate.test:13
alter table t1 truncate partition p0;
--#
-- source: t/partition_truncate.test:22
alter table t1 truncate partition sp1;
--#
-- source: t/partition_truncate.test:26
insert into t1 values (1), (3), (8);
--#
-- source: t/partition_truncate.test:37
call mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* Missing .ibd file for table `test`\.`t1` .* ");
--#
-- source: t/partition_utf8.test:36
insert into t1 values ('czz'),('chi'),('ci'),('cg');
--#
-- source: t/partition_utf8.test:37
select * from t1 where a between 'cg' AND 'ci';
--#
-- source: t/per_thread_connection_handler.test:5
call mtr.add_suppression("Can't create thread to");
--#
-- source: t/per_thread_connection_handler.test:11
SET @old_debug= @@GLOBAL.debug;
--#
-- source: t/per_thread_connection_handler.test:12
SET @orig_max_connections= @@global.max_connections;
--#
-- source: t/per_thread_connection_handler.test:56
call mtr.add_suppression("Out of memory");
--#
-- source: t/persisted_variables.test:10
SET @@persist.max_execution_time=60000;
--#
-- source: t/persisted_variables.test:12
SET @@persist.max_user_connections=10, PERSIST max_allowed_packet=8388608;
--#
-- source: t/persisted_variables.test:13
SET @@persist.max_user_connections=10, @@persist.max_allowed_packet=8388608;
--#
-- source: t/persisted_variables.test:18
SET @@persist.autocommit=0, @@global.max_user_connections=10;
--#
-- source: t/persisted_variables.test:24
SET @@persist.autocommit=0, @@session.auto_increment_offset=10;
--#
-- source: t/persisted_variables.test:25
SET SESSION auto_increment_offset=20, PERSIST max_user_connections=10;
--#
-- source: t/persisted_variables.test:26
SET @@session.auto_increment_offset=20, @@persist.max_user_connections=10;
--#
-- source: t/persisted_variables.test:28
SET autocommit=0, PERSIST auto_increment_offset=10;
--#
-- source: t/persisted_variables.test:32
SET SESSION autocommit=0, GLOBAL auto_increment_offset=10, PERSIST max_allowed_packet=8388608;
--#
-- source: t/persisted_variables.test:34
SET @@persist.autocommit=0, @@session.auto_increment_offset=10, @@global.max_allowed_packet=8388608;
--#
-- source: t/persisted_variables.test:35
SET @@session.autocommit=0, @@global.auto_increment_offset=10, @@persist.max_allowed_packet=8388608;
--#
-- source: t/persisted_variables.test:49
SELECT @@global.max_connections;
--#
-- source: t/persisted_variables.test:63
SELECT @@global.sort_buffer_size;
--#
-- source: t/persisted_variables.test:64
SELECT @@global.max_heap_table_size;
--#
-- source: t/persisted_variables.test:65
SELECT @@global.replica_net_timeout;
--#
-- source: t/persisted_variables.test:87
SELECT @@global.long_query_time;
--#
-- source: t/persisted_variables.test:88
SELECT @@global.sql_require_primary_key;
--#
-- source: t/persisted_variables.test:89
SELECT @@global.default_table_encryption;
--#
-- source: t/persisted_variables.test:90
SELECT @@global.table_encryption_privilege_check;
--#
-- source: t/persisted_variables.test:117
SELECT @@global.max_user_connections;
--#
-- source: t/persisted_variables.test:118
SELECT @@global.max_execution_time;
--#
-- source: t/persisted_variables.test:127
SET @@persist.max_execution_time=44000, @@persist.max_user_connections=30;
--#
-- source: t/persisted_variables.test:170
SELECT @@global.server_id;
--#
-- source: t/persisted_variables.test:171
SELECT @@global.general_log;
--#
-- source: t/persisted_variables.test:172
SELECT @@global.concurrent_insert;
--#
-- source: t/persisted_variables.test:218
SELECT @@global.session_track_system_variables;
--#
-- source: t/persisted_variables.test:221
SELECT * FROM performance_schema.persisted_variables ORDER BY 1;
--#
-- source: t/persisted_variables.test:242
SET @@persist.sql_log_bin=0;
--#
-- source: t/persisted_variables.test:247
SELECT @@global.persisted_globals_load;
--#
-- source: t/persisted_variables.test:255
SET SESSION persisted_globals_load=1;
--#
-- source: t/persisted_variables.test:278
SELECT @@global.foreign_key_checks;
--#
-- source: t/persisted_variables.test:297
SELECT @@global.flush_time;
--#
-- source: t/persisted_variables.test:320
call mtr.add_suppression("\\[Warning\\] \\[[^]]*\\] \\[[^]]*\\] option 'persisted_globals_load': boolean value 'NULL' was not recognized. Set to OFF.");
--#
-- source: t/persisted_variables.test:321
call mtr.add_suppression("\\[Warning\\] option 'persisted_globals_load': boolean value 'NULL' was not recognized. Set to OFF.");
--#
-- source: t/persisted_variables.test:353
SELECT @@global.general_log, @@global.autocommit,
       @@global.innodb_deadlock_detect, @@global.enforce_gtid_consistency;
--#
-- source: t/persisted_variables.test:371
SELECT @@global.innodb_buffer_pool_size;
--#
-- source: t/persisted_variables.test:392
SELECT @@gtid_mode;
--#
-- source: t/persisted_variables.test:426
call mtr.add_suppression("Duplicate variable name 'test_component.int_sys_var'");
--#
-- source: t/persisted_variables.test:435
SELECT @@global.test_component.str_sys_var;
--#
-- source: t/persisted_variables.test:438
call mtr.add_suppression("Currently unknown variable 'test_component.str_sys_var' was read from the persisted config file");
--#
-- source: t/persisted_variables_bugs.test:27
CREATE DATABASE bug27374791;
--#
-- source: t/persisted_variables_bugs.test:28
USE bug27374791;
--#
-- source: t/persisted_variables_bugs.test:29
CREATE TABLE T( i int);
--#
-- source: t/persisted_variables_bugs.test:36
INSERT INTO T values (9);
--#
-- source: t/persisted_variables_bugs.test:46
DROP DATABASE bug27374791;
--#
-- source: t/persisted_variables_bugs.test:53
SELECT @@max_binlog_cache_size;
--#
-- source: t/persisted_variables_bugs.test:55
SELECT * FROM performance_schema.persisted_variables WHERE
  VARIABLE_NAME= 'max_binlog_cache_size';
--#
-- source: t/persisted_variables_bugs.test:62
SET @a=cast(@@max_binlog_cache_size as char);
--#
-- source: t/persisted_variables_bugs.test:76
SELECT @@global.optimizer_trace_offset, @@global.activate_all_roles_on_login,
       @@global.auto_increment_increment, @@global.auto_increment_offset,
       @@global.binlog_error_action, @@global.binlog_format,
       @@global.cte_max_recursion_depth, @@global.eq_range_index_dive_limit,
       @@global.innodb_monitor_disable, @@global.histogram_generation_max_mem_size,
       @@global.innodb_max_dirty_pages_pct, @@global.init_connect,
       @@global.max_join_size;
--#
-- source: t/persisted_variables_bugs.test:105
SELECT @@global.optimizer_trace_offset, @@global.activate_all_roles_on_login,
       @@global.auto_increment_increment, @@global.auto_increment_offset,
       @@global.binlog_error_action, @@global.binlog_format,
       @@global.cte_max_recursion_depth, @@global.eq_range_index_dive_limit,
       @@global.innodb_monitor_disable,
       @@global.innodb_max_dirty_pages_pct, @@global.init_connect,
       @@global.max_join_size;
--#
-- source: t/persisted_variables_bugs.test:154
SELECT COUNT(DISTINCT MICROSECOND(set_time)) FROM performance_schema.variables_info
  WHERE variable_name IN ('max_join_size', 'init_connect');
--#
-- source: t/persisted_variables_bugs.test:165
SELECT @@global.binlog_cache_size;
--#
-- source: t/persisted_variables_bugs.test:166
SELECT @@global.collation_database;
--#
-- source: t/persisted_variables_bugs.test:168
SELECT @@global.optimizer_trace_offset;
--#
-- source: t/persisted_variables_bugs.test:171
SELECT @@global.optimizer_switch;
--#
-- source: t/persisted_variables_bugs.test:173
SELECT @@global.enforce_gtid_consistency;
--#
-- source: t/persisted_variables_bugs.test:175
SELECT @@global.sql_mode;
--#
-- source: t/persisted_variables_bugs.test:180
SET @@persist_only.binlog_cache_size= default,
    @@persist_only.collation_database= default,
    @@persist_only.optimizer_trace_offset= default,
    @@persist_only.optimizer_switch= default,
    @@persist_only.enforce_gtid_consistency= default,
    @@persist_only.sql_mode= default;
--#
-- source: t/persisted_variables_bugs.test:226
CREATE DATABASE bug27903874;
--#
-- source: t/persisted_variables_bugs.test:227
USE bug27903874;
--#
-- source: t/persisted_variables_bugs.test:228
SET @@autocommit=FALSE;
--#
-- source: t/persisted_variables_bugs.test:229
CREATE TABLE t(a CHAR (1))ENGINE=InnoDB;
--#
-- source: t/persisted_variables_bugs.test:233
SELECT JSON_OBJECTAGG(id,x) FROM t;
--#
-- source: t/persisted_variables_bugs.test:236
DROP DATABASE bug27903874;
--#
-- source: t/persisted_variables_bugs.test:243
SELECT @@global.innodb_tmpdir;
--#
-- source: t/persisted_variables_bugs.test:245
SELECT @@global.innodb_ft_user_stopword_table;
--#
-- source: t/persisted_variables_bugs.test:249
SELECT variable_name FROM performance_schema.variables_info WHERE variable_source='PERSISTED';
--#
-- source: t/persisted_variables_bugs.test:250
SELECT @@global.innodb_tmpdir, @@global.innodb_ft_user_stopword_table;
--#
-- source: t/persisted_variables_bugs.test:287
REVOKE SUPER ON *.* FROM u1;
--#
-- source: t/persisted_variables_bugs.test:288
GRANT SYSTEM_VARIABLES_ADMIN ON *.* TO u1;
--#
-- source: t/persisted_variables_bugs.test:301
REVOKE SYSTEM_VARIABLES_ADMIN ON *.* FROM u1;
--#
-- source: t/persisted_variables_bugs.test:328
SELECT * FROM performance_schema.persisted_variables;
--#
-- source: t/persisted_variables_bugs.test:340
SELECT @@global.innodb_strict_mode, @@global.innodb_lock_wait_timeout;
--#
-- source: t/persisted_variables_bugs.test:341
SELECT @@global.myisam_sort_buffer_size;
--#
-- source: t/persisted_variables_bugs.test:343
SELECT @@global.myisam_stats_method;
--#
-- source: t/persisted_variables_bugs.test:346
SELECT @@global.innodb_lock_wait_timeout;
--#
-- source: t/persisted_variables_bugs.test:355
SELECT @@global.innodb_strict_mode;
--#
-- source: t/persisted_variables_bugs.test:395
SELECT @@global.skip_name_resolve;
--#
-- source: t/persisted_variables_bugs.test:396
CREATE USER 'bug28749668'@'%';
--#
-- source: t/persisted_variables_bugs.test:397
GRANT ALL ON *.* TO 'bug28749668'@'%';
--#
-- source: t/persisted_variables_bugs.test:413
DROP USER 'bug28749668'@'%';
--#
-- source: t/persisted_variables_bugs.test:460
SELECT * FROM performance_schema.persisted_variables
  WHERE variable_name='replica_exec_mode';
--#
-- source: t/persisted_variables_bugs.test:472
SELECT VARIABLE_NAME, VARIABLE_SOURCE FROM performance_schema.variables_info
  WHERE variable_name LIKE 'skip_%_start' ORDER BY 1;
--#
-- source: t/persisted_variables_bugs.test:553
SHOW VARIABLES LIKE 'test_component.bool_sys_var';
--#
-- source: t/persisted_variables_bugs.test:555
SHOW VARIABLES LIKE 'test_component.bool_ro_sys_var';
--#
-- source: t/persisted_variables_bugs.test:584
call mtr.add_suppression("Configuring persisted options failed: \"Variable 'disconnect_on_expired_password' is a read only variable\".");
--#
-- source: t/persisted_variables_bugs.test:611
SELECT @@global.net_buffer_length;
--#
-- source: t/persisted_variables_bugs.test:681
SELECT VARIABLE_VALUE FROM performance_schema.persisted_variables;
--#
-- source: t/persisted_variables_bugs_debug.test:10
SET @@debug='+d,check_intern_find_sys_var_lock';
--#
-- source: t/persisted_variables_bugs_debug.test:16
SET @@debug='-d,check_intern_find_sys_var_lock';
--#
-- source: t/persisted_variables_bugs_debug.test:26
SET @@debug='+d,crash_after_open_persist_file';
--#
-- source: t/persisted_variables_bugs_debug.test:33
SELECT @@max_connections, @@max_heap_table_size, @@replica_net_timeout;
--#
-- source: t/persisted_variables_bugs_debug.test:36
SET @@debug='-d,crash_after_open_persist_file';
--#
-- source: t/persisted_variables_bugs_debug.test:37
SET @@debug='+d,crash_after_write_persist_file';
--#
-- source: t/persisted_variables_bugs_debug.test:46
SET @@debug='-d,crash_after_write_persist_file';
--#
-- source: t/persisted_variables_bugs_debug.test:47
SET @@debug='+d,crash_after_close_persist_file';
--#
-- source: t/persisted_variables_bugs_debug.test:57
SET @@debug='-d,crash_after_close_persist_file';
--#
-- source: t/persisted_variables_bugs_debug.test:58
SET @@debug='+d,crash_after_rename_persist_file';
--#
-- source: t/persisted_variables_bugs_debug.test:67
SET @@debug='-d,crash_after_rename_persist_file';
--#
-- source: t/persisted_variables_extended.test:10
CALL mtr.add_suppression("Failed to set up SSL because of the following *");
--#
-- source: t/persisted_variables_extended.test:11
CALL mtr.add_suppression("One can only use the --user switch.*");
--#
-- source: t/persisted_variables_extended.test:16
SET @@persist.event_scheduler=0;
--#
-- source: t/persisted_variables_extended.test:27
SET @@persist.@@replica_compressed_protocol=1;
--#
-- source: t/persisted_variables_extended.test:30
SET SESSION auto_increment_increment=3;
--#
-- source: t/persisted_variables_extended.test:31
SELECT VARIABLE_NAME, VARIABLE_SOURCE
  FROM performance_schema.variables_info
  WHERE VARIABLE_NAME = 'auto_increment_increment';
--#
-- source: t/persisted_variables_extended.test:66
SELECT @@global.innodb_fast_shutdown;
--#
-- source: t/persisted_variables_extended.test:67
SELECT @@global.innodb_default_row_format;
--#
-- source: t/persisted_variables_extended.test:69
SELECT @@global.innodb_flush_log_at_trx_commit;
--#
-- source: t/persisted_variables_extended.test:70
SELECT @@global.join_buffer_size;
--#
-- source: t/persisted_variables_extended.test:71
SELECT @@global.innodb_checksum_algorithm;
--#
-- source: t/persisted_variables_extended.test:73
SELECT VARIABLE_NAME, VARIABLE_SOURCE
  FROM performance_schema.variables_info
  WHERE VARIABLE_SOURCE = 'PERSISTED'
  ORDER BY VARIABLE_NAME;
--#
-- source: t/persisted_variables_extended.test:126
SELECT @@global.max_digest_length;
--#
-- source: t/persisted_variables_extended.test:130
SELECT VARIABLE_NAME,VARIABLE_SOURCE,MIN_VALUE,MAX_VALUE
  FROM performance_schema.variables_info
  WHERE VARIABLE_NAME IN ('innodb_fast_shutdown','sql_mode',
  'innodb_default_row_format','max_digest_length',
  'innodb_flush_log_at_trx_commit',
  'disconnect_on_expired_password',
  'innodb_checksum_algorithm')
  ORDER BY VARIABLE_NAME;
--#
-- source: t/persisted_variables_extended.test:146
SELECT VARIABLE_NAME, VARIABLE_SOURCE
  FROM performance_schema.variables_info
  WHERE VARIABLE_NAME = 'max_connections';
--#
-- source: t/persisted_variables_extended.test:150
SELECT VARIABLE_NAME, VARIABLE_SOURCE
  FROM performance_schema.variables_info
  WHERE VARIABLE_NAME IN ('max_connections','autocommit');
--#
-- source: t/persisted_variables_extended.test:190
SELECT @@global.ft_boolean_syntax;
--#
-- source: t/persisted_variables_extended.test:193
SELECT @@global.innodb_max_dirty_pages_pct;
--#
-- source: t/persisted_variables_extended.test:194
SELECT VARIABLE_NAME, VARIABLE_SOURCE, MIN_VALUE, MAX_VALUE
  FROM performance_schema.variables_info
  WHERE VARIABLE_NAME IN ('block_encryption_mode',
  'ft_boolean_syntax','log_error_services','innodb_max_dirty_pages_pct')
  ORDER BY VARIABLE_NAME;
--#
-- source: t/persisted_variables_extended.test:208
SELECT @@global.innodb_flush_sync;
--#
-- source: t/persisted_variables_extended.test:209
SELECT @@global.autocommit;
--#
-- source: t/persisted_variables_extended.test:210
SELECT @@session.autocommit;
--#
-- source: t/persisted_variables_extended.test:212
SELECT VARIABLE_NAME, VARIABLE_SOURCE, MIN_VALUE, MAX_VALUE
  FROM performance_schema.variables_info
  WHERE VARIABLE_NAME IN ('innodb_fast_shutdown','sql_mode',
  'innodb_default_row_format','max_digest_length','max_connections',
  'innodb_flush_log_at_trx_commit','innodb_flush_sync',
  'autocommit','innodb_checksum_algorithm')
  ORDER BY VARIABLE_NAME;
--#
-- source: t/persisted_variables_extended.test:221
SELECT VARIABLE_NAME,VARIABLE_SOURCE
  FROM performance_schema.variables_info
  WHERE VARIABLE_SOURCE = 'LOGIN';
--#
-- source: t/persisted_variables_extended.test:253
SELECT VARIABLE_NAME, VARIABLE_SOURCE
  FROM performance_schema.variables_info
  WHERE VARIABLE_NAME IN('innodb_io_capacity','innodb_flush_sync');
--#
-- source: t/persisted_variables_extended.test:263
SELECT argument FROM mysql.general_log WHERE argument LIKE 'SET PERSIST %';
--#
-- source: t/persisted_variables_extended.test:292
show create table performance_schema.variables_info;
--#
-- source: t/persisted_variables_extended.test:301
CREATE USER 'user1'@'localhost' IDENTIFIED BY 'pass1';
--#
-- source: t/persisted_variables_extended.test:302
GRANT ALL ON *.* TO 'user1'@'localhost';
--#
-- source: t/persisted_variables_extended.test:308
SET @@persist.event_scheduler=DEFAULT;
--#
-- source: t/persisted_variables_extended.test:313
SELECT VARIABLE_NAME, VARIABLE_SOURCE, SET_USER, SET_HOST
FROM performance_schema.variables_info
WHERE VARIABLE_NAME IN ('max_connections','event_scheduler',
'auto_increment_increment','innodb_checksum_algorithm');
--#
-- source: t/persisted_variables_extended.test:325
SELECT VARIABLE_NAME, VARIABLE_SOURCE, SET_USER, SET_HOST
FROM performance_schema.variables_info
WHERE VARIABLE_NAME IN ('auto_increment_increment',
'innodb_checksum_algorithm');
--#
-- source: t/persisted_variables_extended.test:331
select @@global.max_connections into @saved_max_connections;
--#
-- source: t/persisted_variables_extended.test:332
select @@global.autocommit into @saved_autocommit;
--#
-- source: t/persisted_variables_extended.test:335
CREATE USER 'internal_proxied'@'%' IDENTIFIED BY 'proxy_password';
--#
-- source: t/persisted_variables_extended.test:338
CREATE USER 'external_u1'@'%' IDENTIFIED WITH test_plugin_server AS 'internal_proxied';
--#
-- source: t/persisted_variables_extended.test:341
CREATE USER 'external_u2'@'%' IDENTIFIED WITH test_plugin_server AS 'internal_proxied';
--#
-- source: t/persisted_variables_extended.test:343
GRANT PROXY ON 'internal_proxied'@'%' TO 'external_u1'@'%','external_u2'@'%';
--#
-- source: t/persisted_variables_extended.test:344
GRANT ALL ON *.* TO 'internal_proxied'@'%';
--#
-- source: t/persisted_variables_extended.test:357
SELECT VARIABLE_NAME, SET_USER, SET_HOST, SET_TIME from
performance_schema.variables_info where variable_name='max_connections' or
variable_name='autocommit';
--#
-- source: t/persisted_variables_extended.test:364
drop USER 'user1'@'localhost';
--#
-- source: t/persisted_variables_extended.test:365
drop USER 'internal_proxied'@'%';
--#
-- source: t/persisted_variables_extended.test:366
drop USER 'external_u1'@'%';
--#
-- source: t/persisted_variables_extended.test:367
drop USER 'external_u2'@'%';
--#
-- source: t/persisted_variables_extended.test:379
SELECT VARIABLE_NAME, VARIABLE_SOURCE
  FROM performance_schema.variables_info WHERE VARIABLE_NAME IN
  ('sort_buffer_size', 'max_connections', 'max_digest_length',
   'innodb_fast_shutdown', 'innodb_default_row_format', 'innodb_flush_log_at_trx_commit');
--#
-- source: t/persisted_variables_extended.test:384
SELECT @@sort_buffer_size, @@max_connections, @@max_digest_length;
--#
-- source: t/persisted_variables_extended.test:385
SELECT @@innodb_fast_shutdown, @@innodb_default_row_format, @@innodb_flush_log_at_trx_commit;
--#
-- source: t/persisted_variables_extended.test:508
set @a=repeat('A',2000);
--#
-- source: t/persisted_variables_extended.test:510
set @b=repeat('A',24000);
--#
-- source: t/persisted_variables_extended.test:524
CREATE USER bug25677422;
--#
-- source: t/persisted_variables_extended.test:525
GRANT ALL ON *.* TO bug25677422;
--#
-- source: t/persisted_variables_extended.test:533
SELECT VARIABLE_NAME, VARIABLE_SOURCE, SET_USER
  FROM performance_schema.variables_info WHERE VARIABLE_NAME IN
  ('sort_buffer_size', 'max_heap_table_size', 'replica_net_timeout',
   'long_query_time', 'innodb_read_io_threads', 'innodb_redo_log_capacity',
   'ft_query_expansion_limit');
--#
-- source: t/persisted_variables_extended.test:550
SELECT VARIABLE_NAME FROM performance_schema.variables_info WHERE
  VARIABLE_SOURCE = 'PERSISTED';
--#
-- source: t/persisted_variables_extended.test:567
DROP USER bug25677422;
--#
-- source: t/persisted_variables_extended.test:575
SELECT 'END OF TEST';
--#
-- source: t/persisted_variables_for_component.test:14
call mtr.add_suppression("Dictionary file not specified");
--#
-- source: t/persisted_variables_for_component.test:19
SELECT @@global.validate_password.policy, @@global.validate_password.length;
--#
-- source: t/persisted_variables_for_component.test:35
SELECT @@global.validate_password.policy;
--#
-- source: t/persisted_variables_for_component.test:41
CALL mtr.add_suppression("currently unknown variable 'validate_password*");
--#
-- source: t/persisted_variables_for_component.test:93
SET @@persist.validate_password.length=10;
--#
-- source: t/persisted_variables_for_component.test:94
SET @@persist.validate_password.check_user_name=OFF;
--#
-- source: t/persisted_variables_for_component.test:96
SELECT COUNT(*) FROM performance_schema.persisted_variables;
--#
-- source: t/persisted_variables_for_component.test:100
SELECT COUNT(*) FROM performance_schema.error_log WHERE ERROR_CODE = "MY-013185";
--#
-- source: t/persisted_variables_for_plugin.test:21
SELECT @@global.validate_password_policy, @@global.validate_password_length;
--#
-- source: t/persisted_variables_for_plugin.test:37
SELECT @@global.validate_password_policy;
--#
-- source: t/persisted_variables_for_plugin.test:38
SELECT @@global.validate_password_length;
--#
-- source: t/persisted_variables_for_plugin.test:43
CALL mtr.add_suppression("currently unknown variable 'validate_password_*");
--#
-- source: t/persisted_variables_for_plugin.test:98
SET @@persist.validate_password_length= 15;
--#
-- source: t/persisted_variables_for_plugin.test:104
SELECT @@GLOBAL.validate_password_length;
--#
-- source: t/persisted_variables_for_plugin.test:117
SET @@persist.validate_password_length= 11;
--#
-- source: t/persisted_variables_replication.test:24
SELECT * FROM performance_schema.persisted_variables WHERE
  VARIABLE_NAME IN ('enforce_gtid_consistency', 'gtid_mode');
--#
-- source: t/plugin.test:10
SET SESSION binlog_format= STATEMENT;
--#
-- source: t/plugin.test:39
CREATE TABLE t1 (a int PRIMARY KEY) ENGINE=EXAMPLE;
--#
-- source: t/plugin.test:41
CREATE TABLE t1 (a int, KEY (a)) ENGINE=EXAMPLE;
--#
-- source: t/plugin.test:53
SELECT * FROM t1 WHERE a = 0;
--#
-- source: t/plugin.test:56
UPDATE t1 SET a = 1 WHERE a = 0;
--#
-- source: t/plugin.test:59
DELETE FROM t1 WHERE a = 0;
--#
-- source: t/plugin.test:82
select * from performance_schema.global_status where variable_name like 'example%' order by variable_name;
--#
-- source: t/plugin.test:85
show variables like 'example%';
--#
-- source: t/plugin.test:117
select @@session.sql_mode into @old_sql_mode;
--#
-- source: t/plugin.test:122
select @@global.example_ulong_var;
--#
-- source: t/plugin.test:128
set session sql_mode='STRICT_ALL_TABLES';
--#
-- source: t/plugin.test:136
set session sql_mode=@old_sql_mode;
--#
-- source: t/plugin.test:141
set session core_file=bla;
--#
-- source: t/plugin.test:154
SELECT @@GLOBAL.example_double_var;
--#
-- source: t/plugin.test:174
SET SESSION example_double_thdvar = -0.1;
--#
-- source: t/plugin.test:175
SELECT @@SESSION.example_double_thdvar;
--#
-- source: t/plugin.test:177
SET SESSION example_double_thdvar = 0.000001;
--#
-- source: t/plugin.test:180
SET SESSION example_double_thdvar = 0.4;
--#
-- source: t/plugin.test:183
SET SESSION example_double_thdvar = 123.456789;
--#
-- source: t/plugin.test:186
SET SESSION example_double_thdvar = 500;
--#
-- source: t/plugin.test:189
SET SESSION example_double_thdvar = 999.999999;
--#
-- source: t/plugin.test:192
SET SESSION example_double_thdvar = 1000.51;
--#
-- source: t/plugin.test:213
SET SESSION example_create_count_thdvar = 0;
--#
-- source: t/plugin.test:214
SET SESSION example_last_create_thdvar = '';
--#
-- source: t/plugin.test:216
CREATE TABLE t10(a INT) ENGINE=EXAMPLE;
--#
-- source: t/plugin.test:217
SELECT @@SESSION.example_create_count_thdvar;
--#
-- source: t/plugin.test:219
SELECT @@SESSION.example_last_create_thdvar;
--#
-- source: t/plugin.test:221
CREATE TABLE t20(a INT) ENGINE=EXAMPLE;
--#
-- source: t/plugin.test:226
DROP TABLE t10, t20;
--#
-- source: t/plugin.test:239
SET DEBUG_SYNC='before_store_plugin_name SIGNAL uninstall_plugin WAIT_FOR plugin_uninstalled';
--#
-- source: t/plugin.test:243
SET DEBUG_SYNC='now WAIT_FOR uninstall_plugin';
--#
-- source: t/plugin.test:245
SET DEBUG_SYNC='now SIGNAL plugin_uninstalled';
--#
-- source: t/plugin.test:260
CREATE USER bug51770@localhost;
--#
-- source: t/plugin.test:261
GRANT INSERT ON mysql.plugin TO bug51770@localhost;
--#
-- source: t/plugin.test:268
GRANT DELETE ON mysql.plugin TO bug51770@localhost;
--#
-- source: t/plugin.test:273
DROP USER bug51770@localhost;
--#
-- source: t/plugin.test:303
SELECT * FROM performance_schema.global_status WHERE variable_name LIKE 'example_func_example' ORDER BY variable_name;
--#
-- source: t/plugin.test:306
SHOW VARIABLES LIKE 'example_signed_int_var';
--#
-- source: t/plugin.test:307
SELECT @@GLOBAL.example_signed_int_var;
--#
-- source: t/plugin.test:331
SHOW SESSION VARIABLES LIKE 'example_signed_int_thdvar';
--#
-- source: t/plugin.test:332
SELECT @@SESSION.example_signed_int_thdvar;
--#
-- source: t/plugin.test:334
SET SESSION example_signed_int_thdvar = -2147483648;
--#
-- source: t/plugin.test:337
SET SESSION example_signed_int_thdvar = -100;
--#
-- source: t/plugin.test:340
SET SESSION example_signed_int_thdvar = 0;
--#
-- source: t/plugin.test:343
SET SESSION example_signed_int_thdvar = 100;
--#
-- source: t/plugin.test:346
SET SESSION example_signed_int_thdvar = 2147483647;
--#
-- source: t/plugin.test:349
SET SESSION example_signed_int_thdvar = -2147483649;
--#
-- source: t/plugin.test:352
SET SESSION example_signed_int_thdvar = 2147483648;
--#
-- source: t/plugin.test:356
SHOW VARIABLES LIKE 'example_signed_long_var';
--#
-- source: t/plugin.test:357
SELECT @@GLOBAL.example_signed_long_var;
--#
-- source: t/plugin.test:362
SELECT @@GLOBAL.example_signed_long_var IN (-2147483648, -9223372036854775808);
--#
-- source: t/plugin.test:374
SELECT @@GLOBAL.example_signed_long_var IN (2147483647, 9223372036854775807);
--#
-- source: t/plugin.test:384
SHOW SESSION VARIABLES LIKE 'example_signed_long_thdvar';
--#
-- source: t/plugin.test:385
SELECT @@SESSION.example_signed_long_thdvar;
--#
-- source: t/plugin.test:387
SET SESSION example_signed_long_thdvar = -9223372036854775808;
--#
-- source: t/plugin.test:388
SELECT @@SESSION.example_signed_long_thdvar IN (-2147483648, -9223372036854775808);
--#
-- source: t/plugin.test:390
SET SESSION example_signed_long_thdvar = -100;
--#
-- source: t/plugin.test:393
SET SESSION example_signed_long_thdvar = 0;
--#
-- source: t/plugin.test:396
SET SESSION example_signed_long_thdvar = 100;
--#
-- source: t/plugin.test:399
SET SESSION example_signed_long_thdvar = 9223372036854775807;
--#
-- source: t/plugin.test:400
SELECT @@SESSION.example_signed_long_thdvar IN (2147483647, 9223372036854775807);
--#
-- source: t/plugin.test:403
SET SESSION example_signed_long_thdvar = -9223372036854775809;
--#
-- source: t/plugin.test:406
SET SESSION example_signed_long_thdvar = 9223372036854775808;
--#
-- source: t/plugin.test:412
SHOW VARIABLES LIKE 'example_signed_longlong_var';
--#
-- source: t/plugin.test:413
SELECT @@GLOBAL.example_signed_longlong_var;
--#
-- source: t/plugin.test:438
SHOW SESSION VARIABLES LIKE 'example_signed_longlong_thdvar';
--#
-- source: t/plugin.test:439
SELECT @@SESSION.example_signed_longlong_thdvar;
--#
-- source: t/plugin.test:441
SET SESSION example_signed_longlong_thdvar = -9223372036854775808;
--#
-- source: t/plugin.test:444
SET SESSION example_signed_longlong_thdvar = -100;
--#
-- source: t/plugin.test:447
SET SESSION example_signed_longlong_thdvar = 0;
--#
-- source: t/plugin.test:450
SET SESSION example_signed_longlong_thdvar = 100;
--#
-- source: t/plugin.test:453
SET SESSION example_signed_longlong_thdvar = 9223372036854775807;
--#
-- source: t/plugin.test:457
SET SESSION example_signed_longlong_thdvar = -9223372036854775809;
--#
-- source: t/plugin.test:460
SET SESSION example_signed_longlong_thdvar = 9223372036854775808;
--#
-- source: t/plugin_auth.test:6
CALL mtr.add_suppression("Plugin test_plugin_server reported: 'Wrong password supplied for plug_dest'");
--#
-- source: t/plugin_auth.test:23
CREATE USER plug_dest IDENTIFIED BY 'plug_dest_passwd';
--#
-- source: t/plugin_auth.test:24
SELECT plugin,authentication_string FROM mysql.user WHERE User='plug';
--#
-- source: t/plugin_auth.test:32
GRANT PROXY ON plug_dest TO plug;
--#
-- source: t/plugin_auth.test:35
SELECT * FROM mysql.proxies_priv WHERE user !='root';
--#
-- source: t/plugin_auth.test:37
SHOW CREATE TABLE mysql.proxies_priv;
--#
-- source: t/plugin_auth.test:42
select USER(),CURRENT_USER();
--#
-- source: t/plugin_auth.test:88
CREATE DATABASE test_grant_db;
--#
-- source: t/plugin_auth.test:91
REVOKE SELECT on test_grant_db.* FROM joro
  INDENTIFIED WITH 'test_plugin_server' AS 'plug_dest';
--#
-- source: t/plugin_auth.test:95
REVOKE SELECT on test_grant_db.* FROM joro
  INDENTIFIED BY 'plug_dest_passwd';
--#
-- source: t/plugin_auth.test:99
REVOKE SELECT on test_grant_db.* FROM joro
  INDENTIFIED BY PASSWORD 'plug_dest_passwd';
--#
-- source: t/plugin_auth.test:102
DROP DATABASE test_grant_db;
--#
-- source: t/plugin_auth.test:107
SELECT @@global.check_proxy_users;
--#
-- source: t/plugin_auth.test:108
SELECT @@global.sha256_password_proxy_users;
--#
-- source: t/plugin_auth.test:116
CREATE USER grant_plug_dest IDENTIFIED BY 'grant_plug_dest_passwd';
--#
-- source: t/plugin_auth.test:117
CREATE USER grant_plug_dest2 IDENTIFIED BY 'grant_plug_dest_passwd2';
--#
-- source: t/plugin_auth.test:120
GRANT ALL PRIVILEGES ON *.* TO grant_plug;
--#
-- source: t/plugin_auth.test:121
REVOKE SYSTEM_USER ON *.* FROM grant_plug;
--#
-- source: t/plugin_auth.test:138
REVOKE PROXY ON grant_plug_dest FROM grant_plug;
--#
-- source: t/plugin_auth.test:147
GRANT PROXY ON ''@'' TO grant_plug;
--#
-- source: t/plugin_auth.test:151
GRANT PROXY ON grant_plug TO grant_plug_dest;
--#
-- source: t/plugin_auth.test:163
GRANT PROXY ON grant_plug_dest TO grant_plug;
--#
-- source: t/plugin_auth.test:167
GRANT PROXY ON grant_plug_dest TO grant_plug_dest2;
--#
-- source: t/plugin_auth.test:168
REVOKE PROXY ON grant_plug_dest FROM grant_plug_dest2;
--#
-- source: t/plugin_auth.test:174
GRANT PROXY ON grant_plug_dest@localhost TO grant_plug WITH GRANT OPTION;
--#
-- source: t/plugin_auth.test:177
REVOKE PROXY ON grant_plug_dest@localhost FROM grant_plug;
--#
-- source: t/plugin_auth.test:181
GRANT PROXY ON grant_plug_dest TO grant_plug@localhost;
--#
-- source: t/plugin_auth.test:191
REVOKE PROXY ON ''@'' FROM grant_plug;
--#
-- source: t/plugin_auth.test:194
CREATE USER proxy_admin IDENTIFIED BY 'test';
--#
-- source: t/plugin_auth.test:195
GRANT PROXY ON ''@'' TO proxy_admin WITH GRANT OPTION;
--#
-- source: t/plugin_auth.test:198
GRANT USAGE on *.* TO proxy_admin;
--#
-- source: t/plugin_auth.test:205
GRANT PROXY ON future_user TO grant_plug;
--#
-- source: t/plugin_auth.test:211
GRANT SYSTEM_USER ON *.* TO grant_plug;
--#
-- source: t/plugin_auth.test:215
REVOKE PROXY ON future_user FROM grant_plug;
--#
-- source: t/plugin_auth.test:219
CREATE USER test_drop@localhost;
--#
-- source: t/plugin_auth.test:220
GRANT PROXY ON future_user TO test_drop@localhost;
--#
-- source: t/plugin_auth.test:221
SHOW GRANTS FOR test_drop@localhost;
--#
-- source: t/plugin_auth.test:222
DROP USER test_drop@localhost;
--#
-- source: t/plugin_auth.test:223
SELECT * FROM mysql.proxies_priv WHERE Host = 'test_drop' AND User = 'localhost';
--#
-- source: t/plugin_auth.test:225
DROP USER proxy_admin;
--#
-- source: t/plugin_auth.test:227
DROP USER grant_plug,grant_plug_dest,grant_plug_dest2;
--#
-- source: t/plugin_auth.test:232
DROP USER plug;
--#
-- source: t/plugin_auth.test:233
DROP USER plug_dest;
--#
-- source: t/plugin_auth.test:240
SELECT USER(),CURRENT_USER(),@@LOCAL.proxy_user;
--#
-- source: t/plugin_auth.test:243
SELECT @@GLOBAL.proxy_user;
--#
-- source: t/plugin_auth.test:244
SELECT @@LOCAL.proxy_user;
--#
-- source: t/plugin_auth.test:249
SET LOCAL proxy_user = 'test';
--#
-- source: t/plugin_auth.test:272
SELECT USER(),CURRENT_USER(),@@LOCAL.external_user;
--#
-- source: t/plugin_auth.test:275
SELECT @@GLOBAL.external_user;
--#
-- source: t/plugin_auth.test:276
SELECT @@LOCAL.external_user;
--#
-- source: t/plugin_auth.test:281
SET LOCAL external_user = 'test';
--#
-- source: t/plugin_auth.test:293
SELECT argument FROM mysql.general_log WHERE argument LIKE CONCAT('CREATE USER %') AND
                                             command_type NOT LIKE 'Prepare';
--#
-- source: t/plugin_auth.test:311
GRANT ALL PRIVILEGES ON *.* TO power_user;
--#
-- source: t/plugin_auth.test:313
GRANT USAGE ON anonymous_db.* TO ''@'';
--#
-- source: t/plugin_auth.test:314
GRANT PROXY ON power_user TO ''@'';
--#
-- source: t/plugin_auth.test:315
CREATE DATABASE confidential_db;
--#
-- source: t/plugin_auth.test:318
SELECT user(),current_user(),@@proxy_user;
--#
-- source: t/plugin_auth.test:323
DROP USER power_user;
--#
-- source: t/plugin_auth.test:325
DROP DATABASE confidential_db;
--#
-- source: t/plugin_auth.test:330
CREATE USER standard_user;
--#
-- source: t/plugin_auth.test:331
CREATE DATABASE shared;
--#
-- source: t/plugin_auth.test:332
GRANT ALL PRIVILEGES ON shared.* TO standard_user;
--#
-- source: t/plugin_auth.test:333
GRANT PROXY ON standard_user TO ''@'';
--#
-- source: t/plugin_auth.test:338
DROP USER standard_user;
--#
-- source: t/plugin_auth.test:339
DROP DATABASE shared;
--#
-- source: t/plugin_auth.test:384
INSERT INTO mysql.user(
  Host,
  User,
  Select_priv,
  Insert_priv,
  Update_priv,
  Delete_priv,
  Create_priv,
  Drop_priv,
  Reload_priv,
  Shutdown_priv,
  Process_priv,
  File_priv,
  Grant_priv,
  References_priv,
  Index_priv,
  Alter_priv,
  Show_db_priv,
  Super_priv,
  Create_tmp_table_priv,
  Lock_tables_priv,
  Execute_priv,
  Repl_slave_priv,
  Repl_client_priv,
  /*!50001
  Create_view_priv,
  Show_view_priv,
  Create_routine_priv,
  Alter_routine_priv,
  Create_user_priv,
  */
  ssl_type,
  ssl_cipher,
  x509_issuer,
  x509_subject,
  max_questions,
  max_updates,
  max_connections)
VALUES (
  'localhost',
  'inserttest',
  'Y', 'Y', 'Y', 'Y', 'Y', 'Y', 'Y', 'Y', 'Y', 'Y', 'Y', 'Y',
  'Y', 'Y',  'Y', 'Y', 'Y', 'Y', 'Y', 'Y', 'Y',
  /*!50001 'Y', 'Y', 'Y', 'Y', 'Y', */'', '', '', '', '0', '0', '0');
--#
-- source: t/plugin_auth.test:429
DROP USER inserttest@localhost;
--#
-- source: t/plugin_auth.test:430
SELECT IS_NULLABLE, COLUMN_NAME FROM INFORMATION_SCHEMA.COLUMNS WHERE
  COLUMN_NAME IN ('authentication_string', 'plugin') AND
  TABLE_NAME='user' AND
  TABLE_SCHEMA='mysql'
ORDER BY COLUMN_NAME;
--#
-- source: t/plugin_auth.test:442
SELECT IS_NULLABLE, COLUMN_NAME FROM INFORMATION_SCHEMA.COLUMNS
  WHERE TABLE_SCHEMA= 'mysql' AND TABLE_NAME= 'user' AND
    COLUMN_NAME IN ('plugin', 'authentication_string')
  ORDER BY COLUMN_NAME;
--#
-- source: t/plugin_auth.test:446
ALTER TABLE mysql.user MODIFY plugin char(64) DEFAULT '' NOT NULL;
--#
-- source: t/plugin_auth.test:447
ALTER TABLE mysql.user MODIFY authentication_string TEXT NOT NULL;
--#
-- source: t/plugin_auth.test:466
CREATE USER bug12610784@localhost;
--#
-- source: t/plugin_auth.test:475
DROP USER bug12610784@localhost;
--#
-- source: t/plugin_auth.test:496
CREATE USER bug12818542_dest@localhost
  IDENTIFIED BY 'bug12818542_dest_passwd';
--#
-- source: t/plugin_auth.test:498
GRANT PROXY ON bug12818542_dest@localhost TO bug12818542@localhost;
--#
-- source: t/plugin_auth.test:502
SELECT USER(),CURRENT_USER();
--#
-- source: t/plugin_auth.test:517
DROP USER bug12818542@localhost;
--#
-- source: t/plugin_auth.test:518
DROP USER bug12818542_dest@localhost;
--#
-- source: t/plugin_auth.test:533
CREATE USER 'empl_external'@'localhost' IDENTIFIED WITH test_plugin_server AS 'employee';
--#
-- source: t/plugin_auth.test:534
CREATE USER 'employee'@'localhost' IDENTIFIED BY 'passkey';
--#
-- source: t/plugin_auth.test:535
GRANT PROXY ON 'employee'@'localhost' TO 'empl_external'@'localhost';
--#
-- source: t/plugin_auth.test:538
ALTER USER employee@localhost PASSWORD EXPIRE;
--#
-- source: t/plugin_auth.test:550
DROP USER 'empl_external'@'localhost', 'employee'@'localhost';
--#
-- source: t/plugin_auth.test:568
DROP USER bug20537246@localhost;
--#
-- source: t/plugin_auth.test:577
GRANT ALL ON *.* TO 'employee'@'localhost';
--#
-- source: t/plugin_auth.test:581
SELECT USER(), CURRENT_USER, @@PROXY_USER;
--#
-- source: t/plugin_auth.test:582
ALTER USER 'employee'@'localhost' PASSWORD EXPIRE;
--#
-- source: t/plugin_auth.test:596
DROP USER 'employee'@'localhost', 'empl_external'@'localhost';
--#
-- source: t/plugin_auth.test:605
CREATE USER user_name_len_22_0dest IDENTIFIED BY 'plug_dest_passwd';
--#
-- source: t/plugin_auth.test:614
GRANT PROXY ON user_name_len_22_0dest TO user_name_len_22_01234;
--#
-- source: t/plugin_auth.test:658
DROP USER user_name_len_22_01234;
--#
-- source: t/plugin_auth.test:659
DROP USER user_name_len_22_0dest;
--#
-- source: t/plugin_auth.test:672
DROP USER user_name_len_22_01234@localhost;
--#
-- source: t/plugin_auth.test:680
DROP USER user_name_len_32_012345678901234@localhost;
--#
-- source: t/plugin_auth_expire.test:7
CREATE USER b22551523@localhost;
--#
-- source: t/plugin_auth_expire.test:9
SELECT password_expired from mysql.user where user='b22551523' and host = 'localhost';
--#
-- source: t/plugin_auth_expire.test:19
DROP USER b22551523@localhost;
--#
-- source: t/plugin_auth_password_history.test:7
SHOW CREATE USER pwd_history_plugin@localhost;
--#
-- source: t/plugin_auth_password_history.test:10
SELECT COUNT(*) FROM mysql.password_history WHERE
  User='pwd_history_plugin' AND Host='localhost';
--#
-- source: t/plugin_auth_password_history.test:23
DROP USER pwd_history_plugin@localhost;
--#
-- source: t/plugin_auth_password_history.test:25
CREATE USER mohit@localhost IDENTIFIED BY 'mohit_native' PASSWORD HISTORY 1;
--#
-- source: t/plugin_auth_password_history.test:28
SELECT COUNT(*) FROM mysql.password_history WHERE
  User='mohit' AND Host='localhost';
--#
-- source: t/plugin_auth_password_history.test:34
SHOW CREATE USER mohit@localhost;
--#
-- source: t/plugin_auth_password_history.test:40
DROP USER mohit@localhost;
--#
-- source: t/plugin_auth_qa.test:5
CREATE DATABASE test_user_db;
--#
-- source: t/plugin_auth_qa.test:10
CREATE USER plug IDENTIFIED WITH test_plugin_server;
--#
-- source: t/plugin_auth_qa.test:13
CREATE USER plug IDENTIFIED WITH test_plugin_server BY '123';
--#
-- source: t/plugin_auth_qa.test:14
GRANT ALL PRIVILEGES ON test_user_db.* TO plug;
--#
-- source: t/plugin_auth_qa.test:16
REVOKE ALL PRIVILEGES ON test_user_db.* FROM plug;
--#
-- source: t/plugin_auth_qa.test:28
CREATE USER plug IDENTIFIED WITH test_plugin_server AS '';
--#
-- source: t/plugin_auth_qa.test:33
CREATE USER plug IDENTIFIED WITH 'test_plugin_server' AS ;
--#
-- source: t/plugin_auth_qa.test:36
CREATE USER plug IDENTIFIED WITH test_plugin_server AS plug_dest;
--#
-- source: t/plugin_auth_qa.test:40
CREATE USER plug IDENTIFIED WITH AS plug_dest;
--#
-- source: t/plugin_auth_qa.test:43
CREATE USER plug IDENTIFIED WITH;
--#
-- source: t/plugin_auth_qa.test:46
CREATE USER plug IDENTIFIED AS '';
--#
-- source: t/plugin_auth_qa.test:49
CREATE USER plug IDENTIFIED WITH 'test_plugin_server' IDENTIFIED WITH 'test_plugin_server';
--#
-- source: t/plugin_auth_qa.test:52
CREATE USER plug IDENTIFIED WITH 'test_plugin_server' AS '' AS 'plug_dest';
--#
-- source: t/plugin_auth_qa.test:55
CREATE USER plug IDENTIFIED WITH 'test_plugin_server' AS '' 
                 IDENTIFIED WITH test_plugin_server   AS 'plug_dest';
--#
-- source: t/plugin_auth_qa.test:59
CREATE USER plug_dest IDENTIFIED BY 'plug_dest_passwd' 
                      IDENTIFIED WITH 'test_plugin_server' AS 'plug_dest';
--#
-- source: t/plugin_auth_qa.test:63
CREATE USER plug IDENTIFIED WITH 'test_plugin_server' AS 'plug_dest' 
       USER plug_dest IDENTIFIED by 'plug_dest_pwd';
--#
-- source: t/plugin_auth_qa.test:67
CREATE USER plug IDENTIFIED WITH 'test_plugin_server' AS 'plug_dest' 
       plug_dest IDENTIFIED by 'plug_dest_pwd';
--#
-- source: t/plugin_auth_qa.test:71
CREATE USER plug IDENTIFIED WITH 'test_plugin_server' AS 'plug_dest' 
       IDENTIFIED by 'plug_dest_pwd';
--#
-- source: t/plugin_auth_qa.test:81
DROP USER plug, plug_dest;
--#
-- source: t/plugin_auth_qa.test:90
CREATE USER plug IDENTIFIED WITH test_plugin_server AS 'plug_dest';
--#
-- source: t/plugin_auth_qa.test:109
DROP USER plug,plug_dest;
--#
-- source: t/plugin_auth_qa.test:138
DROP USER 'plug';
--#
-- source: t/plugin_auth_qa.test:163
SET @auth_name= 'test_plugin_server';
--#
-- source: t/plugin_auth_qa.test:165
CREATE USER plug IDENTIFIED WITH @auth_name AS 'plug_dest';
--#
-- source: t/plugin_auth_qa.test:167
SET @auth_string= 'plug_dest';
--#
-- source: t/plugin_auth_qa.test:169
CREATE USER plug IDENTIFIED WITH test_plugin_server AS @auth_string;
--#
-- source: t/plugin_auth_qa.test:179
CREATE USER 'hh''s_plug_dest' IDENTIFIED BY 'plug_dest_passwd';
--#
-- source: t/plugin_auth_qa.test:181
DROP USER 'hh''s_plug_dest';
--#
-- source: t/plugin_auth_qa.test:186
CREATE USER plug IDENTIFIED WITH hh''s_test_plugin_server AS 'plug_dest';
--#
-- source: t/plugin_auth_qa.test:188
DROP DATABASE test_user_db;
--#
-- source: t/plugin_auth_qa_1.test:5
CALL mtr.add_suppression("The plugin 'new_plugin_server' used to authenticate user 'new_user'@'%' is not loaded. Nobody can currently login using this account.");
--#
-- source: t/plugin_auth_qa_1.test:18
CREATE USER plug_user
  IDENTIFIED WITH test_plugin_server AS 'plug_dest';
--#
-- source: t/plugin_auth_qa_1.test:23
GRANT PROXY ON plug_dest TO plug_user;
--#
-- source: t/plugin_auth_qa_1.test:26
RENAME USER plug_dest TO new_dest;
--#
-- source: t/plugin_auth_qa_1.test:29
GRANT PROXY ON new_dest TO plug_user;
--#
-- source: t/plugin_auth_qa_1.test:33
DROP USER plug_user,new_dest;
--#
-- source: t/plugin_auth_qa_1.test:46
RENAME USER plug_user TO new_user;
--#
-- source: t/plugin_auth_qa_1.test:55
UPDATE mysql.user SET user='plug_user' WHERE user='new_user';
--#
-- source: t/plugin_auth_qa_1.test:58
DROP USER plug_dest,plug_user;
--#
-- source: t/plugin_auth_qa_1.test:74
UPDATE mysql.user SET user='new_user' WHERE user='plug_user';
--#
-- source: t/plugin_auth_qa_1.test:77
UPDATE mysql.user SET authentication_string='new_dest' WHERE user='new_user';
--#
-- source: t/plugin_auth_qa_1.test:80
UPDATE mysql.user SET plugin='new_plugin_server' WHERE user='new_user';
--#
-- source: t/plugin_auth_qa_1.test:88
UPDATE mysql.user SET plugin='test_plugin_server' WHERE user='new_user';
--#
-- source: t/plugin_auth_qa_1.test:89
UPDATE mysql.user SET USER='new_dest' WHERE user='plug_dest';
--#
-- source: t/plugin_auth_qa_1.test:91
GRANT PROXY ON new_dest TO new_user;
--#
-- source: t/plugin_auth_qa_1.test:100
UPDATE mysql.user SET USER='plug_dest' WHERE user='new_dest';
--#
-- source: t/plugin_auth_qa_1.test:102
CREATE USER new_dest IDENTIFIED BY 'new_dest_passwd';
--#
-- source: t/plugin_auth_qa_1.test:104
GRANT ALL PRIVILEGES ON test.* TO new_user;
--#
-- source: t/plugin_auth_qa_1.test:112
DROP USER plug_user, new_user,new_dest,plug_dest;
--#
-- source: t/plugin_auth_qa_1.test:116
CREATE USER ''@'' IDENTIFIED WITH test_plugin_server AS 'proxied_user';
--#
-- source: t/plugin_auth_qa_1.test:117
CREATE USER proxied_user IDENTIFIED BY 'proxied_user_passwd';
--#
-- source: t/plugin_auth_qa_1.test:123
SELECT @@proxy_user;
--#
-- source: t/plugin_auth_qa_1.test:134
GRANT PROXY ON proxied_user TO ''@'';
--#
-- source: t/plugin_auth_qa_1.test:151
DROP USER ''@'',proxied_user;
--#
-- source: t/plugin_auth_qa_1.test:154
GRANT ALL PRIVILEGES ON test_user_db.* TO ''@'';
--#
-- source: t/plugin_auth_qa_1.test:190
CREATE USER proxied_user_1 IDENTIFIED BY 'proxied_user_1_pwd';
--#
-- source: t/plugin_auth_qa_1.test:191
CREATE USER proxied_user_2 IDENTIFIED BY 'proxied_user_2_pwd';
--#
-- source: t/plugin_auth_qa_1.test:192
CREATE USER proxied_user_3 IDENTIFIED BY 'proxied_user_3_pwd';
--#
-- source: t/plugin_auth_qa_1.test:193
CREATE USER proxied_user_4 IDENTIFIED BY 'proxied_user_4_pwd';
--#
-- source: t/plugin_auth_qa_1.test:194
CREATE USER proxied_user_5 IDENTIFIED BY 'proxied_user_5_pwd';
--#
-- source: t/plugin_auth_qa_1.test:195
GRANT PROXY ON proxied_user_1 TO ''@'';
--#
-- source: t/plugin_auth_qa_1.test:196
GRANT PROXY ON proxied_user_2 TO ''@'';
--#
-- source: t/plugin_auth_qa_1.test:197
GRANT PROXY ON proxied_user_3 TO ''@'';
--#
-- source: t/plugin_auth_qa_1.test:198
GRANT PROXY ON proxied_user_4 TO ''@'';
--#
-- source: t/plugin_auth_qa_1.test:199
GRANT PROXY ON proxied_user_5 TO ''@'';
--#
-- source: t/plugin_auth_qa_1.test:243
DROP USER ''@'',proxied_user_1,proxied_user_2,proxied_user_3,proxied_user_4,proxied_user_5;
--#
-- source: t/plugin_auth_qa_2.test:17
CREATE USER qa_test_1_user IDENTIFIED WITH qa_auth_interface AS 'qa_test_1_dest';
--#
-- source: t/plugin_auth_qa_2.test:18
CREATE USER qa_test_1_dest IDENTIFIED BY 'dest_passwd';
--#
-- source: t/plugin_auth_qa_2.test:19
GRANT ALL PRIVILEGES ON test_user_db.* TO qa_test_1_dest;
--#
-- source: t/plugin_auth_qa_2.test:20
GRANT PROXY ON qa_test_1_dest TO qa_test_1_user;
--#
-- source: t/plugin_auth_qa_2.test:21
GRANT ALL PRIVILEGES ON test_user_db.* TO qa_test_1_user;
--#
-- source: t/plugin_auth_qa_2.test:23
SELECT user,plugin FROM mysql.user WHERE user != 'root';
--#
-- source: t/plugin_auth_qa_2.test:25
SELECT @@external_user;
--#
-- source: t/plugin_auth_qa_2.test:31
DROP USER qa_test_1_user;
--#
-- source: t/plugin_auth_qa_2.test:32
DROP USER qa_test_1_dest;
--#
-- source: t/plugin_auth_qa_2.test:36
CREATE USER qa_test_2_user IDENTIFIED WITH qa_auth_interface AS 'qa_test_2_dest';
--#
-- source: t/plugin_auth_qa_2.test:37
CREATE USER qa_test_2_dest IDENTIFIED BY 'dest_passwd';
--#
-- source: t/plugin_auth_qa_2.test:38
CREATE USER authenticated_as IDENTIFIED BY 'dest_passwd';
--#
-- source: t/plugin_auth_qa_2.test:39
GRANT ALL PRIVILEGES ON test_user_db.* TO qa_test_2_dest;
--#
-- source: t/plugin_auth_qa_2.test:40
GRANT ALL PRIVILEGES ON test_user_db.* TO authenticated_as;
--#
-- source: t/plugin_auth_qa_2.test:41
GRANT PROXY ON qa_test_2_dest TO qa_test_2_user;
--#
-- source: t/plugin_auth_qa_2.test:42
GRANT PROXY ON authenticated_as TO qa_test_2_user;
--#
-- source: t/plugin_auth_qa_2.test:52
DROP USER qa_test_2_user;
--#
-- source: t/plugin_auth_qa_2.test:53
DROP USER qa_test_2_dest;
--#
-- source: t/plugin_auth_qa_2.test:54
DROP USER authenticated_as;
--#
-- source: t/plugin_auth_qa_2.test:58
CREATE USER qa_test_3_user IDENTIFIED WITH qa_auth_interface AS 'qa_test_3_dest';
--#
-- source: t/plugin_auth_qa_2.test:59
CREATE USER qa_test_3_dest IDENTIFIED BY 'dest_passwd';
--#
-- source: t/plugin_auth_qa_2.test:60
GRANT ALL PRIVILEGES ON test_user_db.* TO qa_test_3_dest;
--#
-- source: t/plugin_auth_qa_2.test:61
GRANT PROXY ON qa_test_3_dest TO qa_test_3_user;
--#
-- source: t/plugin_auth_qa_2.test:66
DROP USER qa_test_3_user;
--#
-- source: t/plugin_auth_qa_2.test:67
DROP USER qa_test_3_dest;
--#
-- source: t/plugin_auth_qa_2.test:71
CREATE USER qa_test_4_user IDENTIFIED WITH qa_auth_interface AS 'qa_test_4_dest';
--#
-- source: t/plugin_auth_qa_2.test:72
CREATE USER qa_test_4_dest IDENTIFIED BY 'dest_passwd';
--#
-- source: t/plugin_auth_qa_2.test:73
GRANT ALL PRIVILEGES ON test_user_db.* TO qa_test_4_dest;
--#
-- source: t/plugin_auth_qa_2.test:74
GRANT PROXY ON qa_test_4_dest TO qa_test_4_user;
--#
-- source: t/plugin_auth_qa_2.test:79
DROP USER qa_test_4_user;
--#
-- source: t/plugin_auth_qa_2.test:80
DROP USER qa_test_4_dest;
--#
-- source: t/plugin_auth_qa_2.test:84
CREATE USER qa_test_5_user IDENTIFIED WITH qa_auth_interface AS 'qa_test_5_dest';
--#
-- source: t/plugin_auth_qa_2.test:85
CREATE USER qa_test_5_dest IDENTIFIED BY 'dest_passwd';
--#
-- source: t/plugin_auth_qa_2.test:86
CREATE USER ''@'localhost' IDENTIFIED BY 'dest_passwd';
--#
-- source: t/plugin_auth_qa_2.test:87
GRANT ALL PRIVILEGES ON test_user_db.* TO qa_test_5_dest;
--#
-- source: t/plugin_auth_qa_2.test:88
GRANT ALL PRIVILEGES ON test_user_db.* TO ''@'localhost';
--#
-- source: t/plugin_auth_qa_2.test:89
GRANT PROXY ON qa_test_5_dest TO qa_test_5_user;
--#
-- source: t/plugin_auth_qa_2.test:90
GRANT PROXY ON qa_test_5_dest TO ''@'localhost';
--#
-- source: t/plugin_auth_qa_2.test:98
DROP USER qa_test_5_user;
--#
-- source: t/plugin_auth_qa_2.test:99
DROP USER qa_test_5_dest;
--#
-- source: t/plugin_auth_qa_2.test:100
DROP USER ''@'localhost';
--#
-- source: t/plugin_auth_qa_2.test:104
CREATE USER qa_test_6_user IDENTIFIED WITH qa_auth_interface AS 'qa_test_6_dest';
--#
-- source: t/plugin_auth_qa_2.test:105
CREATE USER qa_test_6_dest IDENTIFIED BY 'dest_passwd';
--#
-- source: t/plugin_auth_qa_2.test:106
GRANT ALL PRIVILEGES ON test_user_db.* TO qa_test_6_dest;
--#
-- source: t/plugin_auth_qa_2.test:107
GRANT PROXY ON qa_test_6_dest TO qa_test_6_user;
--#
-- source: t/plugin_auth_qa_2.test:115
CREATE USER root IDENTIFIED WITH qa_auth_interface AS 'qa_test_6_dest';
--#
-- source: t/plugin_auth_qa_2.test:116
GRANT PROXY ON qa_test_6_dest TO root;
--#
-- source: t/plugin_auth_qa_2.test:123
REVOKE PROXY ON qa_test_6_dest FROM root;
--#
-- source: t/plugin_auth_qa_2.test:130
DROP USER qa_test_6_user;
--#
-- source: t/plugin_auth_qa_2.test:131
DROP USER qa_test_6_dest;
--#
-- source: t/plugin_auth_qa_2.test:132
DROP USER 'root'@'%';
--#
-- source: t/plugin_auth_qa_2.test:138
CREATE USER qa_test_11_user IDENTIFIED WITH qa_auth_interface AS 'qa_test_11_dest';
--#
-- source: t/plugin_auth_qa_2.test:139
CREATE USER qa_test_11_dest IDENTIFIED BY 'dest_passwd';
--#
-- source: t/plugin_auth_qa_2.test:140
GRANT ALL PRIVILEGES ON test_user_db.* TO qa_test_11_dest;
--#
-- source: t/plugin_auth_qa_2.test:141
GRANT PROXY ON qa_test_11_dest TO qa_test_11_user;
--#
-- source: t/plugin_auth_qa_2.test:147
DROP USER qa_test_11_user, qa_test_11_dest;
--#
-- source: t/plugin_auth_qa_3.test:16
CREATE USER qa_test_11_user IDENTIFIED WITH qa_auth_server AS 'qa_test_11_dest';
--#
-- source: t/plugin_auth_qa_3.test:17
CREATE USER qa_test_11_dest identified by 'dest_passwd';
--#
-- source: t/plugin_auth_sha256.test:8
call mtr.add_suppression(".*Password salt for user.*");
--#
-- source: t/plugin_auth_sha256.test:9
call mtr.add_suppression("Found invalid password for user:*");
--#
-- source: t/plugin_auth_sha256.test:13
ALTER USER 'kristofer' IDENTIFIED BY 'secret';
--#
-- source: t/plugin_auth_sha256.test:14
SELECT user, plugin FROM mysql.user ORDER BY user;
--#
-- source: t/plugin_auth_sha256.test:22
DROP USER 'kristofer';
--#
-- source: t/plugin_auth_sha256.test:26
ALTER USER 'kristofer'@'localhost' IDENTIFIED BY 'secret2';
--#
-- source: t/plugin_auth_sha256.test:27
ALTER USER 'kristofer2'@'localhost' IDENTIFIED BY 'secret2';
--#
-- source: t/plugin_auth_sha256.test:36
SHOW CREATE USER 'kristofer'@'localhost';
--#
-- source: t/plugin_auth_sha256.test:50
DROP USER 'kristofer'@'localhost';
--#
-- source: t/plugin_auth_sha256.test:51
DROP USER 'kristofer2'@'localhost';
--#
-- source: t/plugin_auth_sha256.test:54
ALTER USER 'kristofer'@'localhost' IDENTIFIED BY '';
--#
-- source: t/plugin_auth_sha256.test:69
ALTER USER 'kristofer'@'33.33.33.33' IDENTIFIED BY '';
--#
-- source: t/plugin_auth_sha256.test:76
DROP USER 'kristofer'@'33.33.33.33';
--#
-- source: t/plugin_auth_sha256.test:91
UPDATE mysql.user SET authentication_string= '$' WHERE user='kristofer';
--#
-- source: t/plugin_auth_sha256.test:93
SELECT user,authentication_string,plugin FROM mysql.user WHERE user='kristofer';
--#
-- source: t/plugin_auth_sha256.test:99
UPDATE mysql.user SET authentication_string= '$5$asd' WHERE user='kristofer';
--#
-- source: t/plugin_auth_sha256.test:106
DROP USER kristofer;
--#
-- source: t/plugin_auth_sha256_2.test:3
CREATE USER 'kristofer' IDENTIFIED BY 'secret';
--#
-- source: t/plugin_auth_sha256_2.test:4
SELECT user FROM mysql.user ORDER BY user;
--#
-- source: t/plugin_auth_sha256_2.test:10
CREATE USER 'kristofer'@'localhost' IDENTIFIED BY 'secret2';
--#
-- source: t/plugin_auth_sha256_2.test:14
SHOW GRANTS FOR 'kristofer'@'localhost';
--#
-- source: t/plugin_auth_sha256_2.test:17
CREATE USER 'kristofer'@'localhost' IDENTIFIED BY '123';
--#
-- source: t/plugin_auth_sha256_2.test:24
CREATE USER 'kristofer'@'33.33.33.33' IDENTIFIED BY '123';
--#
-- source: t/plugin_auth_sha256_server_default.test:3
CREATE USER 'kristofer';
--#
-- source: t/plugin_auth_sha256_server_default.test:37
CREATE USER 'kristofer'@'localhost';
--#
-- source: t/plugin_auth_sha256_server_default.test:46
CREATE USER 'kristofer'@'33.33.33.33';
--#
-- source: t/plugin_auth_sha256_server_default.test:56
CREATE USER 'kristofer'@'localhost' IDENTIFIED BY 'awesomeness';
--#
-- source: t/plugin_auth_sha256_server_default.test:63
ALTER USER 'kristofer'@'localhost' IDENTIFIED BY 'error';
--#
-- source: t/plugin_auth_sha256_tls.test:47
ALTER USER 'u1'@'localhost' IDENTIFIED BY 'pass';
--#
-- source: t/plugin_auth_sha256_tls.test:48
ALTER USER 'u1'@'localhost' PASSWORD EXPIRE;
--#
-- source: t/plugin_auth_sha256_tls.test:53
ALTER USER 'u1'@'localhost' IDENTIFIED BY 'pass2';
--#
-- source: t/plugin_auth_sha256_tls.test:60
DROP USER 'u1'@'localhost';
--#
-- source: t/plugin_auth_user_lock.test:13
ALTER USER employee@localhost ACCOUNT LOCK;
--#
-- source: t/plugin_auth_user_lock.test:20
ALTER USER empl_external@localhost ACCOUNT LOCK;
--#
-- source: t/plugin_auth_user_lock.test:27
ALTER USER employee@localhost ACCOUNT UNLOCK;
--#
-- source: t/plugin_is_dying.test:11
SHOW PLUGINS;
--#
-- source: t/plugin_is_dying.test:14
SELECT PLUGIN_NAME, PLUGIN_STATUS, LOAD_OPTION from INFORMATION_SCHEMA.PLUGINS
  WHERE PLUGIN_NAME like 'pfs_example%';
--#
-- source: t/plugin_is_dying.test:19
SET DEBUG_SYNC='in_plugin_initialize WAIT_FOR go_init';
--#
-- source: t/plugin_is_dying.test:42
SET DEBUG_SYNC='now SIGNAL go_init';
--#
-- source: t/plugin_is_dying.test:66
SET DEBUG_SYNC='in_plugin_check_uninstall WAIT_FOR go_deinit';
--#
-- source: t/plugin_is_dying.test:87
SET DEBUG_SYNC='now SIGNAL go_deinit';
--#
-- source: t/plugin_load.test:3
SELECT @@global.example_enum_var = 'e2';
--#
-- source: t/plugin_load_early.test:5
call mtr.add_suppression("Plugin .* is not to be used as an .early. plugin");
--#
-- source: t/plugin_load_early.test:6
call mtr.add_suppression("Couldn't load plugin named .* with soname ");
--#
-- source: t/plugin_load_option.test:6
SELECT PLUGIN_NAME, PLUGIN_STATUS, LOAD_OPTION FROM INFORMATION_SCHEMA.PLUGINS
WHERE PLUGIN_NAME IN ('MyISAM', 'EXAMPLE');
--#
-- source: t/point_select_hypergraph.test:8
CREATE TABLE t1 ( pk INTEGER NOT NULL, a INTEGER, PRIMARY KEY ( pk ) );
--#
-- source: t/point_select_hypergraph.test:9
INSERT INTO t1 VALUES (1,10), (2,20), (3,30), (4,40), (5,50), (6,60), (7,70), (8,80), (9,90), (10,100);
--#
-- source: t/point_select_hypergraph.test:12
PREPARE q FROM 'EXPLAIN FORMAT=tree SELECT * FROM t1 WHERE pk = ?';
--#
-- source: t/point_select_hypergraph.test:13
SET @v = 2;
--#
-- source: t/point_select_hypergraph.test:15
EXECUTE q USING @v;
--#
-- source: t/populate_charsets.test:19
CREATE TABLE t1 (pk INTEGER) COLLATE utf8mb3_phone_ci;
--#
-- source: t/preload.test:17
create table t1 (
  a int not null auto_increment,
  b char(16) not null,
  primary key (a),
  key (b)
);
--#
-- source: t/preload.test:24
create table t2(
  a int not null auto_increment,
  b char(16) not null,
  primary key (a),
  key (b)
);
--#
-- source: t/preload.test:31
insert into t1(b) values 
  ('test0'),
  ('test1'),
  ('test2'),
  ('test3'),
  ('test4'),
  ('test5'),
  ('test6'),
  ('test7');
--#
-- source: t/preload.test:41
insert into t2(b) select b from t1;
--#
-- source: t/preload.test:42
insert into t1(b) select b from t2;
--#
-- source: t/preload.test:64
show status like "key_read%";
--#
-- source: t/preload.test:66
select count(*) from t1 where b = 'test1';
--#
-- source: t/preload.test:72
select @@preload_buffer_size;
--#
-- source: t/preload.test:73
load index into cache t1;
--#
-- source: t/preload.test:80
set session preload_buffer_size=256*1024;
--#
-- source: t/preload.test:82
load index into cache t1 ignore leaves;
--#
-- source: t/preload.test:89
set session preload_buffer_size=1*1024;
--#
-- source: t/preload.test:91
load index into cache t1, t2 key (primary,b) ignore leaves;
--#
-- source: t/preload.test:94
select count(*) from t2 where b = 'test1';
--#
-- source: t/preload.test:99
load index into cache t3, t2 key (primary,b) ;
--#
-- source: t/preload.test:104
load index into cache t3 key (b), t2 key (c) ;
--#
-- source: t/print_stacktrace.test:9
SELECT CONCAT("Please inspect mysqld server log,",
              " look for print_stacktrace.\n") as Hello;
--#
-- source: t/profiling.test:6
show profiles;
--#
-- source: t/profiling.test:7
show profile all;
--#
-- source: t/profiling.test:11
show session variables like 'profil%';
--#
-- source: t/profiling.test:13
select @@profiling;
--#
-- source: t/profiling.test:18
set @start_value= @@global.profiling_history_size;
--#
-- source: t/profiling.test:21
show global variables like 'profil%';
--#
-- source: t/profiling.test:25
set session profiling = ON;
--#
-- source: t/profiling.test:26
set session profiling_history_size=30;
--#
-- source: t/profiling.test:44
create table t1 (
  a int,
  b int
);
--#
-- source: t/profiling.test:48
insert into t1 values (1,1), (2,null), (3, 4);
--#
-- source: t/profiling.test:49
insert into t1 values (5,1), (6,null), (7, 4);
--#
-- source: t/profiling.test:52
select max(x) from (select sum(a) as x from t1 group by b) as teeone;
--#
-- source: t/profiling.test:64
select sum(a) from t1;
--#
-- source: t/profiling.test:66
select sum(a) from t1 group by b;
--#
-- source: t/profiling.test:68
select sum(a) + sum(b) from t1 group by b;
--#
-- source: t/profiling.test:70
select '012345678900123456789001234567890012345678900123456789001234567890012345678900123456789001234567890012345678900123456789001234567890012345678900123456789001234567890012345678900123456789001234567890012345678900123456789001234567890012345678900123456789001234567890012345678900123456789001234567890012345678900123456789001234567890012345678900123456789001234567890012345678900123456789001234567890012345678900123456789001234567890012345678900123456789001234567890012345678900123456789001234567890012345678900123456789001234567890012345678900123456789001234567890012345678900123456789001234567890012345678900123456789001234567890012345678900123456789001234567890' as big_string;
--#
-- source: t/profiling.test:80
show profile for query 15;
--#
-- source: t/profiling.test:82
show profile cpu for query 15;
--#
-- source: t/profiling.test:84
show profile cpu, block io for query 15;
--#
-- source: t/profiling.test:86
show profile cpu for query 9 limit 2 offset 2;
--#
-- source: t/profiling.test:87
show profile cpu for query 10 limit 0;
--#
-- source: t/profiling.test:89
show profile cpu for query 65534;
--#
-- source: t/profiling.test:91
show profile memory;
--#
-- source: t/profiling.test:93
show profile block io;
--#
-- source: t/profiling.test:95
show profile context switches;
--#
-- source: t/profiling.test:97
show profile page faults;
--#
-- source: t/profiling.test:99
show profile ipc;
--#
-- source: t/profiling.test:101
show profile swaps limit 1 offset 2;
--#
-- source: t/profiling.test:103
show profile source;
--#
-- source: t/profiling.test:104
show profile all for query 0 limit 0;
--#
-- source: t/profiling.test:106
show profile all for query 15;
--#
-- source: t/profiling.test:109
select * from information_schema.profiling;
--#
-- source: t/profiling.test:110
select query_id, state, duration from information_schema.profiling;
--#
-- source: t/profiling.test:111
select query_id, sum(duration) from information_schema.profiling group by query_id;
--#
-- source: t/profiling.test:112
select query_id, count(*) from information_schema.profiling group by query_id;
--#
-- source: t/profiling.test:113
select sum(duration) from information_schema.profiling;
--#
-- source: t/profiling.test:116
select query_id, count(*), sum(duration) from information_schema.profiling group by query_id;
--#
-- source: t/profiling.test:117
select CPU_user, CPU_system, Context_voluntary, Context_involuntary, Block_ops_in, Block_ops_out, Messages_sent, Messages_received, Page_faults_major, Page_faults_minor, Swaps, Source_function, Source_file, Source_line from information_schema.profiling;
--#
-- source: t/profiling.test:122
create table t1 (id int );
--#
-- source: t/profiling.test:123
create table t2 (id int not null);
--#
-- source: t/profiling.test:124
create table t3 (id int not null primary key);
--#
-- source: t/profiling.test:126
insert into t2 values (1), (2), (3);
--#
-- source: t/profiling.test:147
set session profiling = OFF;
--#
-- source: t/profiling.test:148
select sum(id) from t1;
--#
-- source: t/profiling.test:160
create function f1() returns varchar(50) return 'hello';
--#
-- source: t/profiling.test:164
select * from t1 where id <> f1();
--#
-- source: t/profiling.test:172
drop table if exists profile_log;
--#
-- source: t/profiling.test:173
create table profile_log (how_many int);
--#
-- source: t/profiling.test:181
create procedure p1 () 
  modifies sql data 
begin 
  set profiling = ON; 
  select 'This p1 should show up in profiling'; 
  insert into profile_log select count(*) from information_schema.profiling; 
end//
create procedure p2() 
  deterministic 
begin 
  set profiling = ON; 
  call p1(); 
  select 'This p2 should show up in profiling'; 
end//
create procedure p3 () 
  reads sql data 
begin 
  set profiling = ON; 
  select 'This p3 should show up in profiling'; 
  show profile; 
end//
delimiter ;//
--enable_warnings

--disable_result_log
--echo first call to p1
call p1;
select * from profile_log;
--echo second call to p1
call p1;
select * from profile_log;
--echo third call to p1
call p1;
select * from profile_log;
set session profiling = OFF;
call p2;
set session profiling = OFF;
call p3;

--replace_column 1 
show profiles;
--enable_result_log

drop procedure if exists p1;
drop procedure if exists p2;
drop procedure if exists p3;
drop table if exists profile_log;


--disable_warnings
set session profiling = ON;
--enable_warnings
drop table if exists t2;
create table t2 (id int not null);
create trigger t2_bi before insert on t2 for each row set @x=0;
--disable_warnings
select @@profiling;
--enable_warnings
insert into t2 values (1), (2), (3);
--disable_warnings
select @@profiling;
--enable_warnings


--disable_warnings
set session profiling = ON;
--enable_warnings
drop table if exists t1, t2;
create table t1 (id int not null primary key);
create table t2 (id int not null primary key, id1 int not null);
--disable_warnings
select @@profiling;
--enable_warnings
alter table t2 add foreign key (id1) references t1 (id) on delete cascade;
--disable_warnings
select @@profiling;
--enable_warnings


lock table t1 write; 
--disable_warnings
select @@profiling;
--enable_warnings
unlock table; 
--disable_warnings
select @@profiling;
--enable_warnings


set autocommit=0;
--disable_warnings
select @@profiling, @@autocommit;
--enable_warnings
begin;
--disable_warnings
select @@profiling;
--enable_warnings
insert into t1 values (1);
insert into t2 values (1,1);
--echo testing referential integrity cascade
delete from t1 where id = 1;
--disable_warnings
select @@profiling;
--enable_warnings
--echo testing rollback
--disable_warnings
rollback;
select @@profiling;
--enable_warnings
--echo testing commit
begin;
--disable_warnings
select @@profiling;
--enable_warnings
commit;
--disable_warnings
select @@profiling;
--enable_warnings

drop table if exists t2, t1, t3;
drop view if exists v1;
drop function if exists f1;






--echo End of 5.0 tests


--echo 
--echo 
--echo 
--echo 

SET profiling= 1;
PREPARE s FROM 'DO 1';
EXECUTE s;
DEALLOCATE PREPARE s;



--disable_warnings
set session profiling = OFF;
set global profiling_history_size= @start_value;
--enable_warnings
--#
-- source: t/ps.test:6
call mtr.add_suppression('Unsafe statement written to the binary log using statement format since BINLOG_FORMAT = STATEMENT.');
--#
-- source: t/ps.test:20
create table t1
(
  a int primary key,
  b char(10)
);
--#
-- source: t/ps.test:27
insert into t1 values (3,'three');
--#
-- source: t/ps.test:28
insert into t1 values (4,'four');
--#
-- source: t/ps.test:31
set @a=2;
--#
-- source: t/ps.test:32
prepare stmt1 from 'select * from t1 where a <= ?';
--#
-- source: t/ps.test:39
deallocate prepare no_such_statement;
--#
-- source: t/ps.test:46
prepare stmt2 from 'prepare nested_stmt from "select 1"';
--#
-- source: t/ps.test:49
prepare stmt2 from 'execute stmt1';
--#
-- source: t/ps.test:52
prepare stmt2 from 'deallocate prepare z';
--#
-- source: t/ps.test:55
prepare stmt3 from 'insert into t1 values (?,?)';
--#
-- source: t/ps.test:56
set @arg1=5, @arg2='five';
--#
-- source: t/ps.test:57
execute stmt3 using @arg1, @arg2;
--#
-- source: t/ps.test:58
select * from t1 where a>3;
--#
-- source: t/ps.test:61
prepare stmt4 from 'update t1 set a=? where b=?';
--#
-- source: t/ps.test:62
set @arg1=55, @arg2='five';
--#
-- source: t/ps.test:63
execute stmt4 using @arg1, @arg2;
--#
-- source: t/ps.test:67
prepare stmt4 from 'create table t2 (a int)';
--#
-- source: t/ps.test:68
execute stmt4;
--#
-- source: t/ps.test:69
prepare stmt4 from 'drop table t2';
--#
-- source: t/ps.test:77
prepare stmt5 from 'select ? + a from t1';
--#
-- source: t/ps.test:78
set @a=1;
--#
-- source: t/ps.test:79
execute stmt5 using @a;
--#
-- source: t/ps.test:81
execute stmt5 using @no_such_var;
--#
-- source: t/ps.test:83
set @nullvar=1;
--#
-- source: t/ps.test:84
set @nullvar=NULL;
--#
-- source: t/ps.test:85
execute stmt5 using @nullvar;
--#
-- source: t/ps.test:87
set @nullvar2=NULL;
--#
-- source: t/ps.test:88
execute stmt5 using @nullvar2;
--#
-- source: t/ps.test:99
explain prepare stmt6 from 'insert into t1 values (5,"five"); select2';
--#
-- source: t/ps.test:101
create table t2
(
  a int
);
--#
-- source: t/ps.test:106
insert into t2 values (0);
--#
-- source: t/ps.test:109
set @arg00=NULL ;
--#
-- source: t/ps.test:110
prepare stmt1 from 'select 1 FROM t2 where a=?' ;
--#
-- source: t/ps.test:111
execute stmt1 using @arg00 ;
--#
-- source: t/ps.test:121
set @fvar= 123.4567;
--#
-- source: t/ps.test:126
deallocate prepare stmt3;
--#
-- source: t/ps.test:127
deallocate prepare stmt4;
--#
-- source: t/ps.test:128
deallocate prepare stmt5;
--#
-- source: t/ps.test:134
PREPARE stmt1 FROM "select _utf8mb3 'A' COLLATE utf8mb3_bin = ?";
--#
-- source: t/ps.test:135
set @var='A';
--#
-- source: t/ps.test:136
EXECUTE stmt1 USING @var;
--#
-- source: t/ps.test:143
prepare stmt1 from "select FOUND_ROWS()";
--#
-- source: t/ps.test:144
select SQL_CALC_FOUND_ROWS * from t1;
--#
-- source: t/ps.test:159
create table t1 
(
  c1  tinyint, c2  smallint, c3  mediumint, c4  int,
  c5  integer, c6  bigint, c7  float, c8  double,
  c9  double precision, c10 real, c11 decimal(7, 4), c12 numeric(8, 4),
  c13 date, c14 datetime, c15 timestamp, c16 time,
  c17 year, c18 bit, c19 bool, c20 char,
  c21 char(10), c22 varchar(30), c23 tinyblob, c24 tinytext,
  c25 blob, c26 text, c27 mediumblob, c28 mediumtext,
  c29 longblob, c30 longtext, c31 enum('one', 'two', 'three'),
  c32 set('monday', 'tuesday', 'wednesday')
) engine = MYISAM ;
--#
-- source: t/ps.test:173
set @stmt= ' explain SELECT (SELECT SUM(c1 + c12 + 0.0) FROM t2 where (t1.c2 - 0e-3) = t2.c2 GROUP BY t1.c15 LIMIT 1) as scalar_s, exists (select 1.0e+0 from t2 where t2.c3 * 9.0000000000 = t1.c4) as exists_s, c5 * 4 in (select c6 + 0.3e+1 from t2) as in_s, (c7 - 4, c8 - 4) in (select c9 + 4.0, c10 + 40e-1 from t2) as in_row_s FROM t1, (select c25 x, c32 y from t2) tt WHERE x * 1 = c25 ' ;
--#
-- source: t/ps.test:174
prepare stmt1 from @stmt ;
--#
-- source: t/ps.test:175
execute stmt1 ;
--#
-- source: t/ps.test:177
explain SELECT (SELECT SUM(c1 + c12 + 0.0) FROM t2 where (t1.c2 - 0e-3) = t2.c2 GROUP BY t1.c15 LIMIT 1) as scalar_s, exists (select 1.0e+0 from t2 where t2.c3 * 9.0000000000 = t1.c4) as exists_s, c5 * 4 in (select c6 + 0.3e+1 from t2) as in_s, (c7 - 4, c8 - 4) in (select c9 + 4.0, c10 + 40e-1 from t2) as in_row_s FROM t1, (select c25 x, c32 y from t2) tt WHERE x * 1 = c25;
--#
-- source: t/ps.test:184
set @arg00=1;
--#
-- source: t/ps.test:185
prepare stmt1 from ' create table t1 (m int) as select 1 as m ' ;
--#
-- source: t/ps.test:187
select m from t1;
--#
-- source: t/ps.test:189
prepare stmt1 from ' create table t1 (m int) as select ? as m ' ;
--#
-- source: t/ps.test:190
execute stmt1 using @arg00;
--#
-- source: t/ps.test:198
create table t1 (id int(10) unsigned NOT NULL default '0',
                 name varchar(64) NOT NULL default '',
                 PRIMARY KEY  (id), UNIQUE KEY `name` (`name`));
--#
-- source: t/ps.test:201
insert into t1 values (1,'1'),(2,'2'),(3,'3'),(4,'4'),(5,'5'),(6,'6'),(7,'7');
--#
-- source: t/ps.test:202
prepare stmt1 from 'select name from t1 where id=? or id=?';
--#
-- source: t/ps.test:203
set @id1=1,@id2=6;
--#
-- source: t/ps.test:204
execute stmt1 using @id1, @id2;
--#
-- source: t/ps.test:205
select name from t1 where id=1 or id=6;
--#
-- source: t/ps.test:212
create table t1 ( a int primary key, b varchar(30)) engine = MYISAM ;
--#
-- source: t/ps.test:214
prepare stmt1 from ' show table status from test like ''t1%'' ';
--#
-- source: t/ps.test:218
show table status from test like 't1%' ;
--#
-- source: t/ps.test:219
deallocate prepare stmt1 ;
--#
-- source: t/ps.test:227
create table t1(a varchar(2), b varchar(3));
--#
-- source: t/ps.test:228
prepare stmt1 from "select a, b from t1 where (not (a='aa' and b < 'zzz'))";
--#
-- source: t/ps.test:245
prepare stmt1 from "select 1 into @var";
--#
-- source: t/ps.test:248
prepare stmt1 from "create table t1 select 1 as i";
--#
-- source: t/ps.test:252
prepare stmt1 from "insert into t1 select i from t1";
--#
-- source: t/ps.test:266
prepare stmt1 from 'select 1';
--#
-- source: t/ps.test:267
prepare STMT1 from 'select 2';
--#
-- source: t/ps.test:268
execute sTmT1;
--#
-- source: t/ps.test:269
deallocate prepare StMt1;
--#
-- source: t/ps.test:272
deallocate prepare Stmt1;
--#
-- source: t/ps.test:293
create table t1 (a varchar(10)) charset=utf8mb3;
--#
-- source: t/ps.test:294
insert into t1 (a) values ('yahoo');
--#
-- source: t/ps.test:295
set character_set_connection=latin1;
--#
-- source: t/ps.test:296
prepare stmt from 'select a from t1 where a like ?';
--#
-- source: t/ps.test:297
set @var='google';
--#
-- source: t/ps.test:298
execute stmt using @var;
--#
-- source: t/ps.test:309
create table t1 (a bigint(20) not null primary key auto_increment);
--#
-- source: t/ps.test:310
insert into t1 (a) values (null);
--#
-- source: t/ps.test:312
prepare stmt from "insert into t1 (a) values (?)";
--#
-- source: t/ps.test:313
set @var=null;
--#
-- source: t/ps.test:320
create table t1 (a timestamp not null);
--#
-- source: t/ps.test:321
prepare stmt from "insert into t1 (a) values (CURRENT_TIMESTAMP)";
--#
-- source: t/ps.test:334
prepare stmt from "select 'abc' like convert('abc' using utf8mb3)";
--#
-- source: t/ps.test:344
create table t1 ( a bigint );
--#
-- source: t/ps.test:345
prepare stmt from 'select a from t1 where a between ? and ?';
--#
-- source: t/ps.test:347
execute stmt using @a, @a;
--#
-- source: t/ps.test:359
prepare stmt from "select * from t1 where 1 > (1 in (SELECT * FROM t1))";
--#
-- source: t/ps.test:371
create table t1 (a int, b int) engine = myisam;
--#
-- source: t/ps.test:372
insert into t1 (a, b) values (1,1), (1,2), (2,1), (2,2);
--#
-- source: t/ps.test:373
prepare stmt from
"explain select * from t1 where t1.a=2 and t1.a=t1.b and t1.b > 1 + ?";
--#
-- source: t/ps.test:375
set @v=5;
--#
-- source: t/ps.test:377
execute stmt using @v;
--#
-- source: t/ps.test:378
set @v=0;
--#
-- source: t/ps.test:392
insert into t1 (a) values (1), (2), (3), (4);
--#
-- source: t/ps.test:393
set @precision=10000000000;
--#
-- source: t/ps.test:397
prepare stmt from
"select rand(), 
        cast(rand(10)*@precision as unsigned integer),
        cast(rand(?)*@precision as unsigned integer) from t1";
--#
-- source: t/ps.test:401
set @var=1;
--#
-- source: t/ps.test:407
set @var=3;
--#
-- source: t/ps.test:420
create table mysqltest1.t1 (a int);
--#
-- source: t/ps.test:421
select * from t1, mysqltest1.t1;
--#
-- source: t/ps.test:422
prepare stmt from "select * from t1, mysqltest1.t1";
--#
-- source: t/ps.test:427
drop table mysqltest1.t1;
--#
-- source: t/ps.test:430
select '1.1' as a, '1.2' as a UNION SELECT '2.1', '2.2';
--#
-- source: t/ps.test:431
prepare stmt from
"select '1.1' as a, '1.2' as a UNION SELECT '2.1', '2.2'";
--#
-- source: t/ps.test:445
prepare stmt FROM 'create table t2 select * from t1';
--#
-- source: t/ps.test:463
insert into t1 (a) values (1), (2), (3), (4), (5), (6), (7), (8), (9), (10);
--#
-- source: t/ps.test:464
prepare stmt from "select sql_calc_found_rows * from t1 limit 2";
--#
-- source: t/ps.test:466
select found_rows();
--#
-- source: t/ps.test:479
CREATE TABLE t1 (N int, M tinyint);
--#
-- source: t/ps.test:480
INSERT INTO t1 VALUES (1,0),(1,0),(2,0),(2,0),(3,0);
--#
-- source: t/ps.test:481
PREPARE stmt FROM 'UPDATE t1 AS P1 INNER JOIN (SELECT N FROM t1 GROUP BY N HAVING COUNT(M) > 1) AS P2 ON P1.N = P2.N SET P1.M = 2';
--#
-- source: t/ps.test:490
prepare stmt from "select ? is null, ? is not null, ?";
--#
-- source: t/ps.test:491
select @no_such_var is null, @no_such_var is not null, @no_such_var;
--#
-- source: t/ps.test:492
execute stmt using @no_such_var, @no_such_var, @no_such_var;
--#
-- source: t/ps.test:493
set @var='abc';
--#
-- source: t/ps.test:494
select @var is null, @var is not null, @var;
--#
-- source: t/ps.test:495
execute stmt using @var, @var, @var;
--#
-- source: t/ps.test:504
create table t1 (pnum char(3));
--#
-- source: t/ps.test:505
create table t2 (pnum char(3));
--#
-- source: t/ps.test:506
prepare stmt from "select pnum from t2 having pnum in (select 'p1' from t1)";
--#
-- source: t/ps.test:521
create temporary table if not exists t1 (a1 int);
--#
-- source: t/ps.test:524
prepare stmt from "delete t1 from t1 where (cast(a1/3 as unsigned) * 3) = a1";
--#
-- source: t/ps.test:544
create table t1 (a varchar(20));
--#
-- source: t/ps.test:546
prepare stmt FROM 'SELECT char_length (a) FROM t1';
--#
-- source: t/ps.test:548
prepare stmt2 FROM 'SELECT not_a_function (a) FROM t1';
--#
-- source: t/ps.test:555
prepare stmt from "SELECT SQL_CALC_FOUND_ROWS 'foo' UNION SELECT 'bar' LIMIT 0";
--#
-- source: t/ps.test:557
SELECT FOUND_ROWS();
--#
-- source: t/ps.test:570
create table t1 (c1 int(11) not null, c2 int(11) not null,
             primary key  (c1,c2), key c2 (c2), key c1 (c1));
--#
-- source: t/ps.test:573
insert into t1 values (200887, 860);
--#
-- source: t/ps.test:574
insert into t1 values (200887, 200887);
--#
-- source: t/ps.test:576
select * from t1 where (c1=200887 and c2=200887) or c2=860;
--#
-- source: t/ps.test:578
prepare stmt from
"select * from t1 where (c1=200887 and c2=200887) or c2=860";
--#
-- source: t/ps.test:581
prepare stmt from
"select * from t1 where (c1=200887 and c2=?) or c2=?";
--#
-- source: t/ps.test:583
set @a=200887, @b=860;
--#
-- source: t/ps.test:585
execute stmt using @a, @b;
--#
-- source: t/ps.test:596
create table t1 (
   id bigint(20) not null auto_increment,
   code varchar(20) character set utf8mb3 COLLATE utf8mb3_bin not null default '',
   company_name varchar(250) character set utf8mb3 COLLATE utf8mb3_bin default null,
   setup_mode tinyint(4) default null,
   start_date datetime default null,
   primary key  (id), unique key code (code)
);
--#
-- source: t/ps.test:605
create table t2 (
   id bigint(20) not null auto_increment,
   email varchar(250) character set utf8mb3 COLLATE utf8mb3_bin default null,
   name varchar(250) character set utf8mb3 COLLATE utf8mb3_bin default null,
   t1_id bigint(20) default null,
   password varchar(250) character set utf8mb3 COLLATE utf8mb3_bin default null,
   primary_contact tinyint(4) not null default '0',
   email_opt_in tinyint(4) not null default '1',
   primary key  (id), unique key email (email), key t1_id (t1_id),
   constraint t2_fk1 foreign key (t1_id) references t1 (id)
);
--#
-- source: t/ps.test:622
insert into t2 values
(2, 'email1', 'name1', 3, 'password1', 0, 0),
(3, 'email2', 'name1', 1, 'password2', 1, 0),
(5, 'email3', 'name3', 2, 'password3', 0, 0);
--#
-- source: t/ps.test:627
prepare stmt from 'select t2.id from t2, t1 where (t1.id=? and t2.t1_id=t1.id)';
--#
-- source: t/ps.test:629
execute stmt using @a;
--#
-- source: t/ps.test:631
select t2.id from t2, t1 where (t1.id=1 and t2.t1_id=t1.id);
--#
-- source: t/ps.test:642
prepare stmt from "insert into t1 (id) select id from t1 union select id from t1";
--#
-- source: t/ps.test:651
create table t1 (
  id int(11) unsigned not null primary key auto_increment,
  partner_id varchar(35) not null,
  t1_status_id int(10) unsigned
);
--#
-- source: t/ps.test:657
insert into t1 values ("1", "partner1", "10"), ("2", "partner2", "10"),
                      ("3", "partner3", "10"), ("4", "partner4", "10");
--#
-- source: t/ps.test:660
create table t2 (
  id int(11) unsigned not null default '0',
  t1_line_id int(11) unsigned not null default '0',
  article_id varchar(20),
  sequence int(11) not null default '0',
  primary key  (id,t1_line_id)
);
--#
-- source: t/ps.test:668
insert into t2 values ("1", "1", "sup", "0"), ("2", "1", "sup", "1"),
                      ("2", "2", "sup", "2"), ("2", "3", "sup", "3"),
                      ("2", "4", "imp", "4"), ("3", "1", "sup", "0"),
                      ("4", "1", "sup", "0");
--#
-- source: t/ps.test:673
create table t3 (
  id int(11) not null default '0',
  preceding_id int(11) not null default '0',
  primary key  (id,preceding_id)
);
--#
-- source: t/ps.test:679
create table t4 (
  user_id varchar(50) not null,
  article_id varchar(20) not null,
  primary key  (user_id,article_id)
);
--#
-- source: t/ps.test:685
insert into t4 values("nicke", "imp");
--#
-- source: t/ps.test:687
prepare stmt from
'select distinct t1.partner_id
from t1 left join t3 on t1.id = t3.id
     left join t1 pp on pp.id = t3.preceding_id
where
  exists (
    select *
    from t2 as pl_inner
    where pl_inner.id = t1.id
    and pl_inner.sequence <= (
      select min(sequence) from t2 pl_seqnr
      where pl_seqnr.id = t1.id
    )
    and exists (
      select * from t4
      where t4.article_id = pl_inner.article_id
      and t4.user_id = ?
    )
  )
  and t1.id = ?
group by t1.id
having count(pp.id) = 0';
--#
-- source: t/ps.test:709
set @user_id = 'nicke';
--#
-- source: t/ps.test:710
set @id = '2';
--#
-- source: t/ps.test:711
execute stmt using @user_id, @id;
--#
-- source: t/ps.test:719
prepare stmt from 'select ?=?';
--#
-- source: t/ps.test:720
set @a='CHRISTINE           ';
--#
-- source: t/ps.test:721
set @b='CHRISTINE';
--#
-- source: t/ps.test:724
set @a=1, @b=2;
--#
-- source: t/ps.test:748
select ??;
--#
-- source: t/ps.test:757
prepare stmt from "select @@time_zone";
--#
-- source: t/ps.test:759
set @@time_zone:='Japan';
--#
-- source: t/ps.test:761
prepare stmt from "select @@transaction_isolation";
--#
-- source: t/ps.test:763
set transaction isolation level read committed;
--#
-- source: t/ps.test:765
set transaction isolation level serializable;
--#
-- source: t/ps.test:767
set @@transaction_isolation=default;
--#
-- source: t/ps.test:776
prepare stmt from "create temporary table t1 (letter enum('','a','b','c')
not null)";
--#
-- source: t/ps.test:787
prepare stmt from "create table t1 (a enum('test') default 'test')
 character set utf8mb3";
--#
-- source: t/ps.test:804
create table t1 (
  word_id mediumint(8) unsigned not null default '0',
  formatted varchar(20) not null default ''
);
--#
-- source: t/ps.test:809
insert into t1 values
  (80,'pendant'), (475,'pretendants'), (989,'tendances'),
  (1019,'cependant'),(1022,'abondance'),(1205,'independants'),
  (13,'lessiver'),(25,'lambiner'),(46,'situer'),(71,'terminer'),
  (82,'decrocher');
--#
-- source: t/ps.test:815
select count(*) from t1 where formatted like '%NDAN%';
--#
-- source: t/ps.test:816
select count(*) from t1 where formatted like '%ER';
--#
-- source: t/ps.test:817
prepare stmt from "select count(*) from t1 where formatted like ?";
--#
-- source: t/ps.test:818
set @like="%NDAN%";
--#
-- source: t/ps.test:819
execute stmt using @like;
--#
-- source: t/ps.test:820
set @like="%ER";
--#
-- source: t/ps.test:834
prepare stmt from 'create table t1 (a varchar(10) character set utf8mb3)';
--#
-- source: t/ps.test:837
insert into t1 (a) values (repeat('a', 20));
--#
-- source: t/ps.test:852
create table t1 (col1 integer, col2 integer);
--#
-- source: t/ps.test:853
insert into t1 values(100,100),(101,101),(102,102),(103,103);
--#
-- source: t/ps.test:854
prepare stmt from 'select col1, col2 from t1 where (col1, col2) in ((?,?))';
--#
-- source: t/ps.test:855
set @a=100, @b=100;
--#
-- source: t/ps.test:856
execute stmt using @a,@b;
--#
-- source: t/ps.test:857
set @a=101, @b=101;
--#
-- source: t/ps.test:859
set @a=102, @b=102;
--#
-- source: t/ps.test:861
set @a=102, @b=103;
--#
-- source: t/ps.test:874
set @old_max_prepared_stmt_count= @@max_prepared_stmt_count;
--#
-- source: t/ps.test:885
show variables like 'max_prepared_stmt_count';
--#
-- source: t/ps.test:886
show status like 'prepared_stmt_count';
--#
-- source: t/ps.test:890
select @@max_prepared_stmt_count;
--#
-- source: t/ps.test:901
set @@max_prepared_stmt_count=1;
--#
-- source: t/ps.test:903
set max_prepared_stmt_count=1;
--#
-- source: t/ps.test:905
set local max_prepared_stmt_count=1;
--#
-- source: t/ps.test:916
prepare stmt from "select 1";
--#
-- source: t/ps.test:922
prepare stmt1 from "select 1";
--#
-- source: t/ps.test:932
prepare stmt from "select 2";
--#
-- source: t/ps.test:966
prepare stmt1 from "select 3";
--#
-- source: t/ps.test:968
prepare stmt2 from "select 4";
--#
-- source: t/ps.test:1025
CREATE TABLE t1(
  ID int(10) unsigned NOT NULL auto_increment,
  Member_ID varchar(15) NOT NULL default '',
  Action varchar(12) NOT NULL,
  Action_Date datetime NOT NULL,
  Track varchar(15) default NULL,
  User varchar(12) default NULL,
  Date_Updated timestamp NOT NULL default CURRENT_TIMESTAMP on update
    CURRENT_TIMESTAMP,
  PRIMARY KEY (ID),
  KEY Action (Action),
  KEY Action_Date (Action_Date)
);
--#
-- source: t/ps.test:1039
INSERT INTO t1(Member_ID, Action, Action_Date, Track) VALUES
  ('111111', 'Disenrolled', '2006-03-01', 'CAD' ),
  ('111111', 'Enrolled', '2006-03-01', 'CAD' ),
  ('111111', 'Disenrolled', '2006-07-03', 'CAD' ),
  ('222222', 'Enrolled', '2006-03-07', 'CAD' ),
  ('222222', 'Enrolled', '2006-03-07', 'CHF' ),
  ('222222', 'Disenrolled', '2006-08-02', 'CHF' ),
  ('333333', 'Enrolled', '2006-03-01', 'CAD' ),
  ('333333', 'Disenrolled', '2006-03-01', 'CAD' ),
  ('444444', 'Enrolled', '2006-03-01', 'CAD' ),
  ('555555', 'Disenrolled', '2006-03-01', 'CAD' ),
  ('555555', 'Enrolled', '2006-07-21', 'CAD' ),
  ('555555', 'Disenrolled', '2006-03-01', 'CHF' ),
  ('666666', 'Enrolled', '2006-02-09', 'CAD' ),
  ('666666', 'Enrolled', '2006-05-12', 'CHF' ),
  ('666666', 'Disenrolled', '2006-06-01', 'CAD' );
--#
-- source: t/ps.test:1056
PREPARE STMT FROM
"SELECT GROUP_CONCAT(Track SEPARATOR ', ') FROM t1
  WHERE Member_ID=? AND Action='Enrolled' AND
        (Track,Action_Date) IN (SELECT Track, MAX(Action_Date) FROM t1
                                  WHERE Member_ID=?
                                    GROUP BY Track 
                                      HAVING Track>='CAD' AND
                                             MAX(Action_Date)>'2006-03-01')";
--#
-- source: t/ps.test:1064
SET @id='111111';
--#
-- source: t/ps.test:1065
EXECUTE STMT USING @id,@id;
--#
-- source: t/ps.test:1066
SET @id='222222';
--#
-- source: t/ps.test:1069
DEALLOCATE PREPARE STMT;
--#
-- source: t/ps.test:1080
CREATE TABLE t1 (i INT, INDEX(i));
--#
-- source: t/ps.test:1083
PREPARE stmt FROM "SELECT (COUNT(i) = 1), COUNT(i) FROM t1 WHERE i = ?";
--#
-- source: t/ps.test:1086
SET @a = 1;
--#
-- source: t/ps.test:1091
PREPARE stmt FROM "SELECT (AVG(i) = 1), AVG(i) FROM t1 WHERE i = ?";
--#
-- source: t/ps.test:1099
PREPARE stmt FROM "SELECT (VARIANCE(i) = 1), VARIANCE(i) FROM t1 WHERE i = ?";
--#
-- source: t/ps.test:1107
PREPARE stmt FROM "SELECT (STDDEV(i) = 1), STDDEV(i) FROM t1 WHERE i = ?";
--#
-- source: t/ps.test:1115
PREPARE stmt FROM "SELECT (BIT_OR(i) = 1), BIT_OR(i) FROM t1 WHERE i = ?";
--#
-- source: t/ps.test:1123
PREPARE stmt FROM "SELECT (BIT_AND(i) = 1), BIT_AND(i) FROM t1 WHERE i = ?";
--#
-- source: t/ps.test:1131
PREPARE stmt FROM "SELECT (BIT_XOR(i) = 1), BIT_XOR(i) FROM t1 WHERE i = ?";
--#
-- source: t/ps.test:1152
PREPARE st_19182
FROM "CREATE TABLE t2 (i INT, j INT, KEY (i), KEY(j)) SELECT i FROM t1";
--#
-- source: t/ps.test:1155
EXECUTE st_19182;
--#
-- source: t/ps.test:1165
DEALLOCATE PREPARE st_19182;
--#
-- source: t/ps.test:1181
create database mysqltest character set utf8mb3;
--#
-- source: t/ps.test:1182
prepare stmt1 from "create table mysqltest.t1 (c char(10))";
--#
-- source: t/ps.test:1183
prepare stmt2 from "create table mysqltest.t2 select 'test'";
--#
-- source: t/ps.test:1185
execute stmt2;
--#
-- source: t/ps.test:1186
show create table mysqltest.t1;
--#
-- source: t/ps.test:1187
show create table mysqltest.t2;
--#
-- source: t/ps.test:1188
drop table mysqltest.t1;
--#
-- source: t/ps.test:1189
drop table mysqltest.t2;
--#
-- source: t/ps.test:1190
alter database mysqltest character set latin1;
--#
-- source: t/ps.test:1197
deallocate prepare stmt2;
--#
-- source: t/ps.test:1228
INSERT INTO t1 VALUES (2), (3), (1);
--#
-- source: t/ps.test:1230
PREPARE st1 FROM
  '(SELECT a FROM t1) UNION (SELECT a+10 FROM t1) ORDER BY RAND()*0+a';
--#
-- source: t/ps.test:1243
create table t1 (a int, b tinyint);
--#
-- source: t/ps.test:1244
prepare st1 from 'update t1 set b= (str_to_date(a, a))';
--#
-- source: t/ps.test:1246
deallocate prepare st1;
--#
-- source: t/ps.test:1270
create table t1 (a char(3) not null, b char(3) not null,
                 c char(3) not null, primary key  (a, b, c));
--#
-- source: t/ps.test:1275
prepare stmt from
  "select t1.a from (t1 left outer join t2 on t2.a=1 and t1.b=t2.b)
  where t1.a=1";
--#
-- source: t/ps.test:1283
prepare stmt from
"select t1.a, t1.b, t1.c, t2.a, t2.b, t2.c from
(t1 left outer join t2 on t2.a=? and t1.b=t2.b)
left outer join t2 t3 on t3.a=? where t1.a=?";
--#
-- source: t/ps.test:1288
set @a:=1, @b:=1, @c:=1;
--#
-- source: t/ps.test:1290
execute stmt using @a, @b, @c;
--#
-- source: t/ps.test:1354
prepare stmt from "select * from t1 limit ?, ?";
--#
-- source: t/ps.test:1355
set @offset=0, @limit=1;
--#
-- source: t/ps.test:1356
execute stmt using @offset, @limit;
--#
-- source: t/ps.test:1357
select * from t1 limit 0, 1;
--#
-- source: t/ps.test:1358
set @offset=3, @limit=2;
--#
-- source: t/ps.test:1360
select * from t1 limit 3, 2;
--#
-- source: t/ps.test:1361
prepare stmt from "select * from t1 limit ?";
--#
-- source: t/ps.test:1362
execute stmt using @limit;
--#
-- source: t/ps.test:1364
prepare stmt from "select * from t1 where a in (select a from t1 limit ?)";
--#
-- source: t/ps.test:1365
prepare stmt from "select * from t1 union all select * from t1 limit ?, ?";
--#
-- source: t/ps.test:1366
set @offset=9;
--#
-- source: t/ps.test:1367
set @limit=2;
--#
-- source: t/ps.test:1369
prepare stmt from "(select * from t1 limit ?, ?) union all
                   (select * from t1 limit ?, ?) order by a limit ?";
--#
-- source: t/ps.test:1371
execute stmt using @offset, @limit, @offset, @limit, @limit;
--#
-- source: t/ps.test:1380
CREATE TABLE b12651_T1(a int) ENGINE=MYISAM;
--#
-- source: t/ps.test:1381
CREATE TABLE b12651_T2(b int) ENGINE=MYISAM;
--#
-- source: t/ps.test:1382
CREATE VIEW  b12651_V1 as SELECT b FROM b12651_T2;
--#
-- source: t/ps.test:1384
PREPARE b12651 FROM 'SELECT 1 FROM b12651_T1 WHERE a IN (SELECT b FROM b12651_V1)';
--#
-- source: t/ps.test:1385
EXECUTE b12651;
--#
-- source: t/ps.test:1387
DROP VIEW b12651_V1;
--#
-- source: t/ps.test:1388
DROP TABLE b12651_T1, b12651_T2;
--#
-- source: t/ps.test:1389
DEALLOCATE PREPARE b12651;
--#
-- source: t/ps.test:1398
prepare ins_call from "insert into t1 (id) values (1)";
--#
-- source: t/ps.test:1399
execute ins_call;
--#
-- source: t/ps.test:1412
insert into t1 (a,b) values (2,8),(1,9),(3,7);
--#
-- source: t/ps.test:1415
prepare stmt from "select * from t1 order by ?";
--#
-- source: t/ps.test:1416
set @a=NULL;
--#
-- source: t/ps.test:1424
select * from t1 order by 1;
--#
-- source: t/ps.test:1427
prepare stmt from "select * from t1 order by ?+1";
--#
-- source: t/ps.test:1428
set @a=0;
--#
-- source: t/ps.test:1434
select * from t1 order by 1+1;
--#
-- source: t/ps.test:1445
prepare stmt from "repair table t1";
--#
-- source: t/ps.test:1448
prepare stmt from "optimize table t1";
--#
-- source: t/ps.test:1451
prepare stmt from "analyze table t1";
--#
-- source: t/ps.test:1454
prepare stmt from "repair table t1, t2, t3";
--#
-- source: t/ps.test:1457
prepare stmt from "optimize table t1, t2, t3";
--#
-- source: t/ps.test:1460
prepare stmt from "analyze table t1, t2, t3";
--#
-- source: t/ps.test:1463
prepare stmt from "repair table t1, t4, t3";
--#
-- source: t/ps.test:1466
prepare stmt from "optimize table t1, t3, t4";
--#
-- source: t/ps.test:1469
prepare stmt from "analyze table t4, t1";
--#
-- source: t/ps.test:1486
create database mysqltest_long_database_name_to_thrash_heap;
--#
-- source: t/ps.test:1489
prepare stmt from "alter table test.t1 rename t1";
--#
-- source: t/ps.test:1490
use mysqltest_long_database_name_to_thrash_heap;
--#
-- source: t/ps.test:1492
show tables like 't1';
--#
-- source: t/ps.test:1507
prepare stmt_create from "create table t1 (i int)";
--#
-- source: t/ps.test:1508
prepare stmt_insert from "insert into t1 (i) values (1)";
--#
-- source: t/ps.test:1509
prepare stmt_update from "update t1 set i=2";
--#
-- source: t/ps.test:1510
prepare stmt_delete from "delete from t1 where i=2";
--#
-- source: t/ps.test:1511
prepare stmt_select from "select * from t1";
--#
-- source: t/ps.test:1512
prepare stmt_alter from "alter table t1 add column (b int)";
--#
-- source: t/ps.test:1513
prepare stmt_alter1 from "alter table t1 drop column b";
--#
-- source: t/ps.test:1514
prepare stmt_analyze from "analyze table t1";
--#
-- source: t/ps.test:1515
prepare stmt_optimize from "optimize table t1";
--#
-- source: t/ps.test:1516
prepare stmt_show from "show tables like 't1'";
--#
-- source: t/ps.test:1517
prepare stmt_truncate from "truncate table t1";
--#
-- source: t/ps.test:1518
prepare stmt_drop from "drop table t1";
--#
-- source: t/ps.test:1526
execute stmt_create;
--#
-- source: t/ps.test:1532
execute stmt_insert;
--#
-- source: t/ps.test:1533
select * from mysqltest_long_database_name_to_thrash_heap.t1;
--#
-- source: t/ps.test:1534
execute stmt_update;
--#
-- source: t/ps.test:1536
execute stmt_delete;
--#
-- source: t/ps.test:1537
execute stmt_select;
--#
-- source: t/ps.test:1538
execute stmt_alter;
--#
-- source: t/ps.test:1539
show columns from mysqltest_long_database_name_to_thrash_heap.t1;
--#
-- source: t/ps.test:1540
execute stmt_alter1;
--#
-- source: t/ps.test:1542
execute stmt_analyze;
--#
-- source: t/ps.test:1543
execute stmt_optimize;
--#
-- source: t/ps.test:1544
execute stmt_show;
--#
-- source: t/ps.test:1545
execute stmt_truncate;
--#
-- source: t/ps.test:1546
execute stmt_drop;
--#
-- source: t/ps.test:1554
drop database mysqltest_long_database_name_to_thrash_heap;
--#
-- source: t/ps.test:1587
create temporary table t1 (i int);
--#
-- source: t/ps.test:1602
CREATE TABLE t1 (i BIGINT, j BIGINT);
--#
-- source: t/ps.test:1604
CREATE TABLE t3 (i BIGINT, j BIGINT);
--#
-- source: t/ps.test:1606
PREPARE stmt FROM "SELECT * FROM t1 JOIN t2 ON (t2.i = t1.i)
                   LEFT JOIN t3 ON ((t3.i, t3.j) = (t1.i, t1.j))
                   WHERE t1.i = ?";
--#
-- source: t/ps.test:1628
PREPARE stmt FROM "SELECT t2.i FROM t1 LEFT JOIN t2 ON t2.i = t1.i
                   WHERE t1.i = ?";
--#
-- source: t/ps.test:1631
SET @arg= 1;
--#
-- source: t/ps.test:1632
EXECUTE stmt USING @arg;
--#
-- source: t/ps.test:1633
SET @arg= 2;
--#
-- source: t/ps.test:1689
INSERT INTO t2 VALUES (NULL);
--#
-- source: t/ps.test:1691
SELECT a FROM t1 WHERE (SELECT b FROM t2) IS NULL;
--#
-- source: t/ps.test:1692
PREPARE stmt FROM 'SELECT a FROM t1 WHERE (SELECT b FROM t2) IS NULL';
--#
-- source: t/ps.test:1697
PREPARE stmt FROM 'SELECT a FROM t1 WHERE (SELECT b FROM t2 limit ?) IS NULL';
--#
-- source: t/ps.test:1698
SET @arg=1;
--#
-- source: t/ps.test:1710
create table t1 (s1 char(20));
--#
-- source: t/ps.test:1711
prepare stmt from "alter table t1 modify s1 int";
--#
-- source: t/ps.test:1721
prepare s_6895 from "alter table t1 drop column b";
--#
-- source: t/ps.test:1722
execute s_6895;
--#
-- source: t/ps.test:1732
deallocate prepare s_6895;
--#
-- source: t/ps.test:1742
create table t1 (i int primary key auto_increment) comment='comment for table t1';
--#
-- source: t/ps.test:1743
create table t2 (i int, j int, k int);
--#
-- source: t/ps.test:1744
prepare stmt from "alter table t1 auto_increment=100";
--#
-- source: t/ps.test:1756
set @old_character_set_server= @@character_set_server;
--#
-- source: t/ps.test:1757
set @@character_set_server= latin1;
--#
-- source: t/ps.test:1758
prepare stmt from "create database mysqltest_1";
--#
-- source: t/ps.test:1760
show create database mysqltest_1;
--#
-- source: t/ps.test:1762
set @@character_set_server= utf8mb3;
--#
-- source: t/ps.test:1767
set @@character_set_server= @old_character_set_server;
--#
-- source: t/ps.test:1773
create table t1 (id int primary key auto_increment, value varchar(10));
--#
-- source: t/ps.test:1774
insert into t1 (id, value) values (1, 'FIRST'), (2, 'SECOND'), (3, 'THIRD');
--#
-- source: t/ps.test:1780
prepare stmt from "insert into t1 (id, value) select * from (select 4 as i, 'FOURTH' as v) as y on duplicate key update v = 'DUP'";
--#
-- source: t/ps.test:1785
prepare stmt from "insert into t1 (id, value) select * from (select 4 as id, 'FOURTH' as value) as y on duplicate key update y.value = 'DUP'";
--#
-- source: t/ps.test:1791
prepare stmt from "create table t1 select ?";
--#
-- source: t/ps.test:1792
set @a=1.0;
--#
-- source: t/ps.test:1800
create table t1 (a bigint unsigned, b bigint(20) unsigned);
--#
-- source: t/ps.test:1801
prepare stmt from "insert into t1 values (?,?)";
--#
-- source: t/ps.test:1802
set @a= 9999999999999999;
--#
-- source: t/ps.test:1803
set @b= 14632475938453979136;
--#
-- source: t/ps.test:1804
insert into t1 values (@a, @b);
--#
-- source: t/ps.test:1805
select * from t1 where a = @a and b = @b;
--#
-- source: t/ps.test:1821
insert into t1 values (1,1), (2,2), (3,3);
--#
-- source: t/ps.test:1822
insert into t1 values (3,1), (1,2), (2,3);
--#
-- source: t/ps.test:1824
prepare stmt from "create view v1 as select * from t1";
--#
-- source: t/ps.test:1833
prepare stmt from "create view v1 (c,d) as select a,b from t1";
--#
-- source: t/ps.test:1844
prepare stmt from "create view v1 (c) as select b+1 from t1";
--#
-- source: t/ps.test:1855
prepare stmt from "create view v1 (c,d,e,f) as select a,b,a in (select a+2 from t1), a = all (select a from t1) from t1";
--#
-- source: t/ps.test:1866
prepare stmt from "create or replace view v1 as select 1";
--#
-- source: t/ps.test:1877
prepare stmt from "create view v1 as select 1, 1";
--#
-- source: t/ps.test:1888
prepare stmt from "create view v1 (x) as select a from t1 where a > 1";
--#
-- source: t/ps.test:1899
prepare stmt from "create view v1 as select * from `t1` `b`";
--#
-- source: t/ps.test:1911
prepare stmt from "create view v1 (a,b,c) as select * from t1";
--#
-- source: t/ps.test:1914
create temporary table t1 (a int, b int);
--#
-- source: t/ps.test:1934
prepare stmt from "select ?";
--#
-- source: t/ps.test:1935
set @arg= 123456789.987654321;
--#
-- source: t/ps.test:1936
select @arg;
--#
-- source: t/ps.test:1937
execute stmt using @arg;
--#
-- source: t/ps.test:1938
set @arg= "string";
--#
-- source: t/ps.test:1941
set @arg= 123456;
--#
-- source: t/ps.test:1944
set @arg= cast(-12345.54321 as decimal(20, 10));
--#
-- source: t/ps.test:1952
create table t1(b int);
--#
-- source: t/ps.test:1954
create view v1 AS select 1 as a from t1 where b;
--#
-- source: t/ps.test:1955
prepare stmt from "select * from v1 where a";
--#
-- source: t/ps.test:1962
create table t1(a bigint);
--#
-- source: t/ps.test:1963
create table t2(b tinyint);
--#
-- source: t/ps.test:1964
insert into t2 values (null);
--#
-- source: t/ps.test:1965
prepare stmt from "select 1 from t1 join  t2 on a xor b where b > 1  and a =1";
--#
-- source: t/ps.test:1978
INSERT INTO t1 VALUES(0), (1);
--#
-- source: t/ps.test:1979
PREPARE stmt FROM 
  "SELECT 1 FROM t1 JOIN t1 t2 USING(a) GROUP BY t2.a, t1.a";
--#
-- source: t/ps.test:1994
create procedure proc_1() reset binary logs and gtids;
--#
-- source: t/ps.test:2040
create function func_1() returns int begin kill 0; return 1; end|
delimiter ;|
--error ER_NO_SUCH_THREAD
select func_1() from dual;
--error ER_NO_SUCH_THREAD
select func_1() from dual;
--error ER_NO_SUCH_THREAD
select func_1() from dual;
drop function func_1;
prepare abc from "kill 0";
--error ER_NO_SUCH_THREAD
execute abc;
--error ER_NO_SUCH_THREAD
execute abc;
--error ER_NO_SUCH_THREAD
execute abc;
deallocate prepare abc;


prepare abc from "TRUNCATE TABLE performance_schema.host_cache";
execute abc;
execute abc;
execute abc;
deallocate prepare abc;


create procedure proc_1() flush privileges;
call proc_1();
call proc_1();
call proc_1();
delimiter;
--#
-- source: t/ps_10nestset.test:23
create table t1  (
  id     INTEGER AUTO_INCREMENT PRIMARY KEY,
  emp    CHAR(10) NOT NULL,
  salary DECIMAL(6,2) NOT NULL,
  l INTEGER NOT NULL,
  r INTEGER NOT NULL);
--#
-- source: t/ps_10nestset.test:30
prepare st_ins from 'insert into t1 set emp = ?, salary = ?, l = ?, r = ?';
--#
-- source: t/ps_10nestset.test:34
set @arg_nam= 'Jerry';
--#
-- source: t/ps_10nestset.test:34
set @arg_sal= 1000;
--#
-- source: t/ps_10nestset.test:34
set @arg_l= 1;
--#
-- source: t/ps_10nestset.test:34
set @arg_r= 12;
--#
-- source: t/ps_10nestset.test:35
execute st_ins using @arg_nam, @arg_sal, @arg_l, @arg_r ;
--#
-- source: t/ps_10nestset.test:36
set @arg_nam= 'Bert';
--#
-- source: t/ps_10nestset.test:36
set @arg_sal=  900;
--#
-- source: t/ps_10nestset.test:36
set @arg_l= 2;
--#
-- source: t/ps_10nestset.test:36
set @arg_r=  3;
--#
-- source: t/ps_10nestset.test:38
set @arg_nam= 'Chuck';
--#
-- source: t/ps_10nestset.test:38
set @arg_l= 4;
--#
-- source: t/ps_10nestset.test:38
set @arg_r= 11;
--#
-- source: t/ps_10nestset.test:40
set @arg_nam= 'Donna';
--#
-- source: t/ps_10nestset.test:40
set @arg_sal=  800;
--#
-- source: t/ps_10nestset.test:40
set @arg_l= 5;
--#
-- source: t/ps_10nestset.test:40
set @arg_r=  6;
--#
-- source: t/ps_10nestset.test:42
set @arg_nam= 'Eddie';
--#
-- source: t/ps_10nestset.test:42
set @arg_sal=  700;
--#
-- source: t/ps_10nestset.test:42
set @arg_l= 7;
--#
-- source: t/ps_10nestset.test:42
set @arg_r=  8;
--#
-- source: t/ps_10nestset.test:44
set @arg_nam= 'Fred';
--#
-- source: t/ps_10nestset.test:44
set @arg_sal=  600;
--#
-- source: t/ps_10nestset.test:44
set @arg_l= 9;
--#
-- source: t/ps_10nestset.test:44
set @arg_r= 10;
--#
-- source: t/ps_10nestset.test:50
prepare st_raise_base from 'update t1 set salary = salary * ( 1 + ? ) where r - l = 1';
--#
-- source: t/ps_10nestset.test:51
prepare st_raise_mgr  from 'update t1 set salary = salary + ? where r - l > 1';
--#
-- source: t/ps_10nestset.test:53
set @arg_percent= .10;
--#
-- source: t/ps_10nestset.test:54
set @arg_amount= 100;
--#
-- source: t/ps_10nestset.test:57
execute st_raise_base using @arg_percent;
--#
-- source: t/ps_10nestset.test:58
execute st_raise_mgr  using @arg_amount;
--#
-- source: t/ps_10nestset.test:65
prepare st_round from 'update t1 set salary = salary + ? - ( salary MOD ? )';
--#
-- source: t/ps_10nestset.test:66
set @arg_round= 50;
--#
-- source: t/ps_10nestset.test:67
execute st_round using @arg_round, @arg_round;
--#
-- source: t/ps_11bugs.test:20
CREATE TABLE t1(session_id  char(9) NOT NULL);
--#
-- source: t/ps_11bugs.test:21
INSERT INTO t1 VALUES ("abc");
--#
-- source: t/ps_11bugs.test:24
prepare st_1180 from 'SELECT * FROM t1 WHERE ?="1111" and session_id = "abc"';
--#
-- source: t/ps_11bugs.test:27
set @arg1= 'abc';
--#
-- source: t/ps_11bugs.test:28
execute st_1180 using @arg1;
--#
-- source: t/ps_11bugs.test:31
set @arg1= '1111';
--#
-- source: t/ps_11bugs.test:63
create table t1 (
  c_01 char(6), c_02 integer, c_03 real, c_04 int(3), c_05 varchar(20),
  c_06 date,    c_07 char(1), c_08 real, c_09 int(11), c_10 time,
  c_11 char(6), c_12 integer, c_13 real, c_14 int(3), c_15 varchar(20),
  c_16 date,    c_17 char(1), c_18 real, c_19 int(11), c_20 text);
--#
-- source: t/ps_11bugs.test:70
prepare st_1644 from 'insert into t1 values ( ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)';
--#
-- source: t/ps_11bugs.test:72
set @arg01= 'row_1';
--#
-- source: t/ps_11bugs.test:72
set @arg02= 1;
--#
-- source: t/ps_11bugs.test:72
set @arg03= 1.1;
--#
-- source: t/ps_11bugs.test:72
set @arg04= 111;
--#
-- source: t/ps_11bugs.test:72
set @arg05= 'row_one';
--#
-- source: t/ps_11bugs.test:73
set @arg06= '2004-10-12';
