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
-- source: t/partition_error.test:356
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (EXTRACT(YEAR FROM a));
--#
-- source: t/partition_error.test:360
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (EXTRACT(YEAR FROM a));
--#
-- source: t/partition_error.test:363
CREATE TABLE t1 (a INT)
PARTITION BY HASH (EXTRACT(YEAR FROM a));
--#
-- source: t/partition_error.test:367
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (EXTRACT(YEAR_MONTH FROM a));
--#
-- source: t/partition_error.test:369
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (EXTRACT(YEAR_MONTH FROM a));
--#
-- source: t/partition_error.test:372
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (EXTRACT(YEAR_MONTH FROM a));
--#
-- source: t/partition_error.test:376
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (EXTRACT(YEAR_MONTH FROM a));
--#
-- source: t/partition_error.test:379
CREATE TABLE t1 (a INT)
PARTITION BY HASH (EXTRACT(YEAR_MONTH FROM a));
--#
-- source: t/partition_error.test:383
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (EXTRACT(QUARTER FROM a));
--#
-- source: t/partition_error.test:385
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (EXTRACT(QUARTER FROM a));
--#
-- source: t/partition_error.test:388
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (EXTRACT(QUARTER FROM a));
--#
-- source: t/partition_error.test:392
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (EXTRACT(QUARTER FROM a));
--#
-- source: t/partition_error.test:395
CREATE TABLE t1 (a INT)
PARTITION BY HASH (EXTRACT(QUARTER FROM a));
--#
-- source: t/partition_error.test:399
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (EXTRACT(MONTH FROM a));
--#
-- source: t/partition_error.test:401
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (EXTRACT(MONTH FROM a));
--#
-- source: t/partition_error.test:404
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (EXTRACT(MONTH FROM a));
--#
-- source: t/partition_error.test:408
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (EXTRACT(MONTH FROM a));
--#
-- source: t/partition_error.test:411
CREATE TABLE t1 (a INT)
PARTITION BY HASH (EXTRACT(MONTH FROM a));
--#
-- source: t/partition_error.test:416
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (EXTRACT(WEEK FROM a));
--#
-- source: t/partition_error.test:419
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (EXTRACT(WEEK FROM a));
--#
-- source: t/partition_error.test:422
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (EXTRACT(WEEK FROM a));
--#
-- source: t/partition_error.test:425
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (EXTRACT(WEEK FROM a));
--#
-- source: t/partition_error.test:428
CREATE TABLE t1 (a INT)
PARTITION BY HASH (EXTRACT(WEEK FROM a));
--#
-- source: t/partition_error.test:432
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (EXTRACT(DAY FROM a));
--#
-- source: t/partition_error.test:434
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (EXTRACT(DAY FROM a));
--#
-- source: t/partition_error.test:437
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (EXTRACT(DAY FROM a));
--#
-- source: t/partition_error.test:441
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (EXTRACT(DAY FROM a));
--#
-- source: t/partition_error.test:444
CREATE TABLE t1 (a INT)
PARTITION BY HASH (EXTRACT(DAY FROM a));
--#
-- source: t/partition_error.test:448
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (EXTRACT(DAY_HOUR FROM a));
--#
-- source: t/partition_error.test:451
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (EXTRACT(DAY_HOUR FROM a));
--#
-- source: t/partition_error.test:453
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (EXTRACT(DAY_HOUR FROM a));
--#
-- source: t/partition_error.test:457
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (EXTRACT(DAY_HOUR FROM a));
--#
-- source: t/partition_error.test:460
CREATE TABLE t1 (a INT)
PARTITION BY HASH (EXTRACT(DAY_HOUR FROM a));
--#
-- source: t/partition_error.test:464
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (EXTRACT(DAY_MINUTE FROM a));
--#
-- source: t/partition_error.test:467
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (EXTRACT(DAY_MINUTE FROM a));
--#
-- source: t/partition_error.test:469
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (EXTRACT(DAY_MINUTE FROM a));
--#
-- source: t/partition_error.test:473
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (EXTRACT(DAY_MINUTE FROM a));
--#
-- source: t/partition_error.test:476
CREATE TABLE t1 (a INT)
PARTITION BY HASH (EXTRACT(DAY_MINUTE FROM a));
--#
-- source: t/partition_error.test:480
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (EXTRACT(DAY_SECOND FROM a));
--#
-- source: t/partition_error.test:483
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (EXTRACT(DAY_SECOND FROM a));
--#
-- source: t/partition_error.test:485
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (EXTRACT(DAY_SECOND FROM a));
--#
-- source: t/partition_error.test:489
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (EXTRACT(DAY_SECOND FROM a));
--#
-- source: t/partition_error.test:492
CREATE TABLE t1 (a INT)
PARTITION BY HASH (EXTRACT(DAY_SECOND FROM a));
--#
-- source: t/partition_error.test:495
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (EXTRACT(HOUR FROM a));
--#
-- source: t/partition_error.test:499
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (EXTRACT(HOUR FROM a));
--#
-- source: t/partition_error.test:501
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (EXTRACT(HOUR FROM a));
--#
-- source: t/partition_error.test:505
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (EXTRACT(HOUR FROM a));
--#
-- source: t/partition_error.test:508
CREATE TABLE t1 (a INT)
PARTITION BY HASH (EXTRACT(HOUR FROM a));
--#
-- source: t/partition_error.test:511
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (EXTRACT(HOUR_MINUTE FROM a));
--#
-- source: t/partition_error.test:515
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (EXTRACT(HOUR_MINUTE FROM a));
--#
-- source: t/partition_error.test:517
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (EXTRACT(HOUR_MINUTE FROM a));
--#
-- source: t/partition_error.test:521
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (EXTRACT(HOUR_MINUTE FROM a));
--#
-- source: t/partition_error.test:524
CREATE TABLE t1 (a INT)
PARTITION BY HASH (EXTRACT(HOUR_MINUTE FROM a));
--#
-- source: t/partition_error.test:527
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (EXTRACT(HOUR_SECOND FROM a));
--#
-- source: t/partition_error.test:531
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (EXTRACT(HOUR_SECOND FROM a));
--#
-- source: t/partition_error.test:533
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (EXTRACT(HOUR_SECOND FROM a));
--#
-- source: t/partition_error.test:537
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (EXTRACT(HOUR_SECOND FROM a));
--#
-- source: t/partition_error.test:540
CREATE TABLE t1 (a INT)
PARTITION BY HASH (EXTRACT(HOUR_SECOND FROM a));
--#
-- source: t/partition_error.test:543
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (EXTRACT(MINUTE FROM a));
--#
-- source: t/partition_error.test:547
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (EXTRACT(MINUTE FROM a));
--#
-- source: t/partition_error.test:549
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (EXTRACT(MINUTE FROM a));
--#
-- source: t/partition_error.test:553
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (EXTRACT(MINUTE FROM a));
--#
-- source: t/partition_error.test:556
CREATE TABLE t1 (a INT)
PARTITION BY HASH (EXTRACT(MINUTE FROM a));
--#
-- source: t/partition_error.test:559
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (EXTRACT(MINUTE_SECOND FROM a));
--#
-- source: t/partition_error.test:563
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (EXTRACT(MINUTE_SECOND FROM a));
--#
-- source: t/partition_error.test:565
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (EXTRACT(MINUTE_SECOND FROM a));
--#
-- source: t/partition_error.test:569
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (EXTRACT(MINUTE_SECOND FROM a));
--#
-- source: t/partition_error.test:572
CREATE TABLE t1 (a INT)
PARTITION BY HASH (EXTRACT(MINUTE_SECOND FROM a));
--#
-- source: t/partition_error.test:575
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (EXTRACT(SECOND FROM a));
--#
-- source: t/partition_error.test:579
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (EXTRACT(SECOND FROM a));
--#
-- source: t/partition_error.test:581
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (EXTRACT(SECOND FROM a));
--#
-- source: t/partition_error.test:585
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (EXTRACT(SECOND FROM a));
--#
-- source: t/partition_error.test:588
CREATE TABLE t1 (a INT)
PARTITION BY HASH (EXTRACT(SECOND FROM a));
--#
-- source: t/partition_error.test:591
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (EXTRACT(MICROSECOND FROM a));
--#
-- source: t/partition_error.test:595
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (EXTRACT(MICROSECOND FROM a));
--#
-- source: t/partition_error.test:597
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (EXTRACT(MICROSECOND FROM a));
--#
-- source: t/partition_error.test:601
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (EXTRACT(MICROSECOND FROM a));
--#
-- source: t/partition_error.test:604
CREATE TABLE t1 (a INT)
PARTITION BY HASH (EXTRACT(MICROSECOND FROM a));
--#
-- source: t/partition_error.test:608
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (EXTRACT(DAY_MICROSECOND FROM a));
--#
-- source: t/partition_error.test:611
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (EXTRACT(DAY_MICROSECOND FROM a));
--#
-- source: t/partition_error.test:613
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (EXTRACT(DAY_MICROSECOND FROM a));
--#
-- source: t/partition_error.test:617
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (EXTRACT(DAY_MICROSECOND FROM a));
--#
-- source: t/partition_error.test:620
CREATE TABLE t1 (a INT)
PARTITION BY HASH (EXTRACT(DAY_MICROSECOND FROM a));
--#
-- source: t/partition_error.test:623
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (EXTRACT(HOUR_MICROSECOND FROM a));
--#
-- source: t/partition_error.test:627
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (EXTRACT(HOUR_MICROSECOND FROM a));
--#
-- source: t/partition_error.test:629
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (EXTRACT(HOUR_MICROSECOND FROM a));
--#
-- source: t/partition_error.test:633
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (EXTRACT(HOUR_MICROSECOND FROM a));
--#
-- source: t/partition_error.test:636
CREATE TABLE t1 (a INT)
PARTITION BY HASH (EXTRACT(HOUR_MICROSECOND FROM a));
--#
-- source: t/partition_error.test:639
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (EXTRACT(MINUTE_MICROSECOND FROM a));
--#
-- source: t/partition_error.test:643
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (EXTRACT(MINUTE_MICROSECOND FROM a));
--#
-- source: t/partition_error.test:645
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (EXTRACT(MINUTE_MICROSECOND FROM a));
--#
-- source: t/partition_error.test:649
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (EXTRACT(MINUTE_MICROSECOND FROM a));
--#
-- source: t/partition_error.test:652
CREATE TABLE t1 (a INT)
PARTITION BY HASH (EXTRACT(MINUTE_MICROSECOND FROM a));
--#
-- source: t/partition_error.test:655
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (EXTRACT(SECOND_MICROSECOND FROM a));
--#
-- source: t/partition_error.test:659
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (EXTRACT(SECOND_MICROSECOND FROM a));
--#
-- source: t/partition_error.test:661
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (EXTRACT(SECOND_MICROSECOND FROM a));
--#
-- source: t/partition_error.test:665
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (EXTRACT(SECOND_MICROSECOND FROM a));
--#
-- source: t/partition_error.test:668
CREATE TABLE t1 (a INT)
PARTITION BY HASH (EXTRACT(SECOND_MICROSECOND FROM a));
--#
-- source: t/partition_error.test:672
CREATE TABLE t1 (a TIME, b DATE)
PARTITION BY HASH (DATEDIFF(a, b));
--#
-- source: t/partition_error.test:674
CREATE TABLE t1 (a DATE, b DATETIME)
PARTITION BY HASH (DATEDIFF(a, b));
--#
-- source: t/partition_error.test:677
CREATE TABLE t1 (a DATETIME, b DATE)
PARTITION BY HASH (DATEDIFF(a, b));
--#
-- source: t/partition_error.test:681
CREATE TABLE t1 (a DATE, b VARCHAR(10))
PARTITION BY HASH (DATEDIFF(a, b));
--#
-- source: t/partition_error.test:684
CREATE TABLE t1 (a INT, b DATETIME)
PARTITION BY HASH (DATEDIFF(a, b));
--#
-- source: t/partition_error.test:714
CREATE TABLE t2 (c TIMESTAMP);
--#
-- source: t/partition_error.test:756
CREATE TABLE t1 (c TIMESTAMP)
PARTITION BY HASH (c) PARTITIONS 4;
--#
-- source: t/partition_error.test:766
CREATE TABLE t1 (a INT) PARTITION BY HASH(a);
--#
-- source: t/partition_error.test:768
CREATE TEMPORARY TABLE tmp_t1 LIKE t1;
--#
-- source: t/partition_error.test:809
CREATE TABLE t1 (a INTEGER NOT NULL, PRIMARY KEY (a));
--#
-- source: t/partition_error.test:813
CREATE TABLE t1 (a INTEGER NOT NULL, PRIMARY KEY (a))
PARTITION BY KEY (a) PARTITIONS 2;
--#
-- source: t/partition_error.test:828
CREATE TABLE t1 (
  a int
)
PARTITION BY RANGE (a)
(
  PARTITION p0 VALUES LESS THAN (1),
  PARTITION p1 VALU ES LESS THAN (2)
);
--#
-- source: t/partition_error.test:841
partition by list (a)
partitions 3
(partition x1 values in (1,2,9,4) tablespace ts1,
 partition x2 values in (3, 11, 5, 7) tablespace ts2,
 partition x3 values in (16, 8, 5+19, 70-43) tablespace ts3);
--#
-- source: t/partition_error.test:851
CREATE TABLE t1 (
a int not null,
b int not null,
c int not null,
primary key(a,b))
partition by list (a)
partitions 2;
--#
-- source: t/partition_error.test:878
CREATE TABLE t1 (
a int not null,
b int not null,
c int not null,
primary key(a,b))
partition by key (a+2)
partitions 3
(partition x1 tablespace ts1,
 partition x2 tablespace ts2,
 partition x3 tablespace ts3);
--#
-- source: t/partition_error.test:893
CREATE TABLE t1 (
a int not null,
b int not null,
c int not null,
primary key(a,b))
partition by key (a)
partitions 3
(partition tablespace ts1,
 partition x2 tablespace ts2,
 partition x3 tablespace ts3);
--#
-- source: t/partition_error.test:919
select load_file('$MYSQLD_DATADIR/test/t1.par');
--#
-- source: t/partition_error.test:1068
CREATE TABLE t1 (
a int not null,
b int not null,
c int not null,
primary key (a,b))
partition by key (a)
subpartition by key (b);
--#
-- source: t/partition_error.test:1081
CREATE TABLE t1 (
a int not null,
b int not null,
c int not null,
primary key (a,b))
partition by key (a)
subpartition by key (a, b);
--#
-- source: t/partition_error.test:1094
CREATE TABLE t1 (
a int not null,
b int not null,
c int not null,
primary key (a,b))
partition by key (a)
subpartition by hash (a+b);
--#
-- source: t/partition_error.test:1202
CREATE TABLE t1 (
a int not null,
b int not null,
c int not null,
primary key (a,b))
partition by key (a)
subpartition by hash (3+4);
--#
-- source: t/partition_error.test:1228
CREATE TABLE t1 (
a int not null,
b int not null,
c int not null,
primary key(a,b))
partition by range (a);
--#
-- source: t/partition_error.test:1324
CREATE TABLE t1 (
a int not null,
b int not null,
c int not null,
primary key(a,b))
partition by list (a)
partitions 2
(partition x1 values less than 4,
 partition x2 values less than (5));
--#
-- source: t/partition_error.test:1408
CREATE TABLE t1 (
a int not null,
b int not null,
c int not null,
primary key (a,b))
partition by list (a)
subpartition by hash (a+b)
subpartitions 3
( partition x1 values in (1,2,4)
  ( subpartition x11 nodegroup 0,
    subpartition x12 nodegroup 1),
  partition x2 values in (3,5,6)
  ( subpartition x21 nodegroup 0,
    subpartition x22 nodegroup 1)
);
--#
-- source: t/partition_error.test:1428
CREATE TABLE t1 (
a int not null,
b int not null,
c int not null,
primary key (a,b))
partition by list (a)
subpartition by hash (a+b)
( partition x1 values in (1)
  ( subpartition x11 nodegroup 0,
    subpartition xextra,
    subpartition x12 nodegroup 1),
  partition x2 values in (2)
  ( subpartition x21 nodegroup 0,
    subpartition x22 nodegroup 1)
);
--#
-- source: t/partition_error.test:1467
CREATE TABLE t1 (
a int not null,
b int not null,
c int not null,
primary key (a,b))
partition by key (a)
subpartition by list (a+b)
( partition x1
  ( subpartition x11 values in (0),
    subpartition x12 values in (1)),
  partition x2
  ( subpartition x21 values in (0),
    subpartition x22 values in (1))
);
--#
-- source: t/partition_error.test:1486
CREATE TABLE t1 (
a int not null,
b int not null,
c int not null,
primary key(a,b))
partition by list (a);
--#
-- source: t/partition_error.test:1595
CREATE TABLE t1 (
a int not null,
b int not null,
c int not null,
primary key(a,b))
partition by list (a)
partitions 2
(partition x1 values in 4,
 partition x2 values in (5));
--#
-- source: t/partition_error.test:1623
insert into t1 values (10);
--#
-- source: t/partition_error.test:1649
create table t1 (a int)
partition by hash (extract(hour from convert_tz(a, '+00:00', '+00:00')));
--#
-- source: t/partition_error.test:1656
create table t1 (a char(10))
partition by hash (extractvalue(a,'a'));
--#
-- source: t/partition_error.test:1965
ALTER TABLE old ADD COLUMN b DATE;
--#
-- source: t/partition_error.test:2017
DROP TABLE old;
--#
-- source: t/partition_error.test:2023
CREATE TABLE t1 (a TIMESTAMP NOT NULL PRIMARY KEY);
--#
-- source: t/partition_error.test:2046
SELECT PARTITION_NAME, SUBPARTITION_NAME, PARTITION_COMMENT FROM INFORMATION_SCHEMA.PARTITIONS
WHERE TABLE_NAME = 't1' AND TABLE_SCHEMA = 'test';
--#
-- source: t/partition_error.test:2078
SELECT PARTITION_NAME, SUBPARTITION_NAME, PARTITION_COMMENT FROM INFORMATION_SCHEMA.PARTITIONS
WHERE TABLE_NAME = 't1' AND TABLE_SCHEMA = 'test' ORDER BY PARTITION_NAME, SUBPARTITION_NAME DESC;
--#
-- source: t/partition_error.test:2096
INSERT INTO t2 VALUES (2),(3),(4),(6);
--#
-- source: t/partition_error.test:2106
UPDATE t1 SET a = 3 WHERE (a % 3) != 0;
--#
-- source: t/partition_error.test:2108
UPDATE t1 PARTITION (p1) SET a = 3 WHERE (a % 3) != 0;
--#
-- source: t/partition_error.test:2110
UPDATE t1 PARTITION (p1) SET a = 5 WHERE (a % 3) = 0;
--#
-- source: t/partition_error.test:2112
UPDATE t1 PARTITION (p1) SET a = 3 WHERE (a % 5) > 3;
--#
-- source: t/partition_error.test:2114
UPDATE t1 PARTITION (p1,p6) SET a = 7 WHERE (a % 7) > 5;
--#
-- source: t/partition_error.test:2116
DELETE FROM t1 PARTITION (p1) WHERE (a % 7) > 2;
--#
-- source: t/partition_error.test:2118
DELETE FROM t1 PARTITION (p1,p6) WHERE (a % 7) > 5;
--#
-- source: t/partition_error.test:2120
DELETE FROM t1 WHERE a > 0;
--#
-- source: t/partition_error.test:2127
CREATE TABLE t1(a DATETIME)
PARTITION BY HASH (EXTRACT(HOUR_MICROSECOND FROM a));
--#
-- source: t/partition_error.test:2130
SELECT FROM_DAYS(3652499), FROM_DAYS(3652500), FROM_DAYS(3652501);
--#
-- source: t/partition_error.test:2131
SELECT FROM_DAYS(4294967660), FROM_DAYS(4294967661), FROM_DAYS(4294967663);
--#
-- source: t/partition_error.test:2132
INSERT t1 VALUES(ADDTIME(0,0)), (FROM_DAYS(3652499));
--#
-- source: t/partition_error.test:2138
CREATE TABLE t0(c1 INTEGER);
--#
-- source: t/partition_error.test:2145
CREATE TABLE t1(c3 INTEGER)
PARTITION BY HASH ((SELECT c1 FROM t0))
AS TABLE t0;
--#
-- source: t/partition_error.test:2154
CREATE TABLE t1(c3 INTEGER)
PARTITION BY RANGE ((SELECT c1 FROM t0)) (PARTITION a1 VALUES LESS THAN (1))
AS TABLE t0;
--#
-- source: t/partition_error.test:2163
CREATE TABLE t1(c3 INTEGER)
PARTITION BY LIST ((SELECT c1 FROM t0)) (PARTITION p0 VALUES IN (0))
AS TABLE t0;
--#
-- source: t/partition_exchange.test:14
CREATE TABLE t1 (
 id int(11) NOT NULL AUTO_INCREMENT,
 year year DEFAULT NULL,
 modified timestamp NOT NULL DEFAULT '0000-00-00 00:00:00',
 PRIMARY KEY (id)
) ENGINE=InnoDB ROW_FORMAT=COMPACT
PARTITION BY HASH (id)
PARTITIONS 2;
--#
-- source: t/partition_exchange.test:30
SELECT TABLE_NAME, TABLE_TYPE, ENGINE, ROW_FORMAT, CREATE_OPTIONS
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'test' AND TABLE_NAME IN ('t1', 't2');
--#
-- source: t/partition_exchange.test:44
CREATE TABLE t2 (
 id int(11) NOT NULL AUTO_INCREMENT,
 year year DEFAULT NULL,
 modified timestamp NOT NULL DEFAULT '0000-00-00 00:00:00',
 PRIMARY KEY (id)
) ENGINE=InnoDB;
--#
-- source: t/partition_exchange.test:60
CREATE TABLE t1 (
 id int(11) NOT NULL AUTO_INCREMENT,
 year year DEFAULT NULL,
 modified timestamp NOT NULL DEFAULT '0000-00-00 00:00:00',
 PRIMARY KEY (id)
) ENGINE=InnoDB
PARTITION BY HASH (id)
PARTITIONS 2;
--#
-- source: t/partition_exchange.test:68
CREATE TABLE t2 (
 id int(11) NOT NULL AUTO_INCREMENT,
 year year DEFAULT NULL,
 modified timestamp NOT NULL DEFAULT '0000-00-00 00:00:00',
 PRIMARY KEY (id)
) ENGINE=InnoDB ROW_FORMAT = COMPACT;
--#
-- source: t/partition_exchange.test:108
CREATE TABLE t1 (
 id int(11) NOT NULL AUTO_INCREMENT,
 year year DEFAULT NULL,
 modified timestamp NOT NULL DEFAULT '0000-00-00 00:00:00',
 PRIMARY KEY (id)
) ENGINE=InnoDB ROW_FORMAT = REDUNDANT
PARTITION BY HASH (id)
PARTITIONS 2;
--#
-- source: t/partition_exchange.test:116
CREATE TABLE t2 (
 id int(11) NOT NULL AUTO_INCREMENT,
 year year DEFAULT NULL,
 modified timestamp NOT NULL DEFAULT '0000-00-00 00:00:00',
 PRIMARY KEY (id)
) ENGINE=InnoDB ROW_FORMAT = REDUNDANT;
--#
-- source: t/partition_exchange.test:157
CREATE TABLE t1 (
 id int(11) NOT NULL AUTO_INCREMENT,
 year year DEFAULT NULL,
 modified timestamp NOT NULL DEFAULT '0000-00-00 00:00:00',
 PRIMARY KEY (id)
) ENGINE=InnoDB ROW_FORMAT = COMPACT
PARTITION BY HASH (id)
PARTITIONS 2;
--#
-- source: t/partition_exchange.test:202
CREATE TABLE temp25058 AS SELECT * FROM t1_1 WHERE 1 <> 1;
--#
-- source: t/partition_exchange.test:207
SELECT * FROM temp25058;
--#
-- source: t/partition_exchange.test:221
DROP TABLE temp25058;
--#
-- source: t/partition_exchange.test:222
DROP TABLE t1_1;
--#
-- source: t/partition_exchange.test:230
CREATE TABLE t1 (a INT NOT NULL, b TIME NOT NULL DEFAULT '00:00:00')
ENGINE=InnoDB
PARTITION BY HASH (a) PARTITIONS 2;
--#
-- source: t/partition_exchange.test:234
CREATE TABLE t2 (a INT) ENGINE=InnoDB;
--#
-- source: t/partition_exchange.test:242
CREATE TABLE t1 (s1 INT PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: t/partition_exchange.test:244
CREATE TABLE t2 (s1 INT, FOREIGN KEY (s1) REFERENCES t1 (s1)) ENGINE=InnoDB;
--#
-- source: t/partition_exchange.test:258
DROP TABLE t2, t1, t3;
--#
-- source: t/partition_exchange.test:261
CREATE TABLE t (a INT,
  b VARCHAR(55),
  PRIMARY KEY (a));
--#
-- source: t/partition_exchange.test:284
INSERT INTO t VALUES (1, "First value"), (3, "Three"), (5, "Five"), (99, "End of values");
--#
-- source: t/partition_exchange.test:285
INSERT INTO tp VALUES (2, "First value"), (10, "Ten"), (50, "Fifty"), (200, "Two hundred, end of values"), (61, "Sixty one"), (62, "Sixty two"), (63, "Sixty three"), (64, "Sixty four"), (161, "161"), (162, "162"), (163, "163"), (164, "164");
--#
-- source: t/partition_exchange.test:286
INSERT INTO tsp VALUES (2, "First value"), (10, "Ten"), (50, "Fifty"), (200, "Two hundred, end of values"), (61, "Sixty one"), (62, "Sixty two"), (63, "Sixty three"), (64, "Sixty four"), (161, "161"), (162, "162"), (163, "163"), (164, "164");
--#
-- source: t/partition_exchange.test:292
SELECT * FROM tp;
--#
-- source: t/partition_exchange.test:315
ALTER TABLE tp EXCHANGE PARTITION p1 WITH TABLE t IGNORE;
--#
-- source: t/partition_exchange.test:317
ALTER TABLE tp EXCHANGE PARTITION p0,p1 WITH TABLE t IGNORE;
--#
-- source: t/partition_exchange.test:319
ALTER TABLE tp EXCHANGE PARTITION p0,p1 WITH TABLE t;
--#
-- source: t/partition_exchange.test:321
ALTER TABLE tp EXCHANGE PARTITION (p0,p1) WITH TABLE t;
--#
-- source: t/partition_exchange.test:323
ALTER TABLE tp EXCHANGE PARTITION p0 WITH TABLE (t,t2);
--#
-- source: t/partition_exchange.test:325
ALTER TABLE tp EXCHANGE PARTITION p0 WITH TABLE t,t2;
--#
-- source: t/partition_exchange.test:361
SELECT * FROM tsp;
--#
-- source: t/partition_exchange.test:381
CREATE TABLE tmp LIKE t;
--#
-- source: t/partition_exchange.test:382
INSERT INTO tmp SELECT * FROM t;
--#
-- source: t/partition_exchange.test:389
CREATE TABLE t (a INT,
  b VARCHAR(55),
  PRIMARY KEY (a))
MAX_ROWS = 100000 MIN_ROWS = 1000;
--#
-- source: t/partition_exchange.test:393
INSERT INTO t SELECT * FROM tmp2;
--#
-- source: t/partition_exchange.test:432
CREATE TEMPORARY TABLE tmp LIKE t;
--#
-- source: t/partition_exchange.test:434
ALTER TABLE t RENAME TO tmp2;
--#
-- source: t/partition_exchange.test:435
ALTER TABLE tmp RENAME TO t;
--#
-- source: t/partition_exchange.test:443
ALTER TABLE tmp2 RENAME TO t;
--#
-- source: t/partition_exchange.test:459
DROP TABLE t, tp, tsp;
--#
-- source: t/partition_exchange.test:471
CREATE TABLE t LIKE tp;
--#
-- source: t/partition_exchange.test:473
CREATE TABLE t2 LIKE t;
--#
-- source: t/partition_exchange.test:474
INSERT INTO tp VALUES ("First in tp", '2000-01-02 03:04:25'), ("Zebra in tp", '0000-00-00 00:00:00'), ("Second in tp", '2010-01-01 05:12:24');
--#
-- source: t/partition_exchange.test:475
INSERT INTO t VALUES ("First in t", '2000-01-02 03:04:25'), ("a test in t", '0000-00-00 00:00:00'), ("Echo in t", '2010-01-01 05:12:24');
--#
-- source: t/partition_exchange.test:529
DROP TABLE t, t2, tp;
--#
-- source: t/partition_exchange.test:557
INSERT INTO t VALUES (1, "First value"), (3, "Three"), (5, "Five"),
                     (6, "Six"), (8, "Eight"), (99, "End of values");
--#
-- source: t/partition_exchange.test:572
SELECT * FROM tp PARTITION (p0);
--#
-- source: t/partition_exchange.test:574
SELECT * FROM tp PARTITION (p1);
--#
-- source: t/partition_exchange.test:605
SELECT * FROM tsp PARTITION (sp3);
--#
-- source: t/partition_exchange.test:640
SELECT * FROM tsp PARTITION (sp2);
--#
-- source: t/partition_exchange.test:692
ENGINE = InnoDB
DATA DIRECTORY = '$MYSQL_TMP_DIR/t1_dir';
--#
-- source: t/partition_exchange.test:696
ENGINE = InnoDB
PARTITION BY LIST (a)
(PARTITION p1 VALUES IN (1,3,5,7,9) DATA DIRECTORY = '$MYSQL_TMP_DIR/p1_dir',
 PARTITION p2 VALUES IN (0,2,4,6,8) DATA DIRECTORY = '$MYSQL_TMP_DIR/p2_dir');
--#
-- source: t/partition_exchange.test:700
INSERT INTO t1 VALUES (1, "t1"), (5, "t1");
--#
-- source: t/partition_exchange.test:701
INSERT INTO t2 VALUES (3, "p1"), (4, "p2"), (7, "p1"), (8, "p2");
--#
-- source: t/partition_exchange.test:758
ENGINE = InnoDB
PARTITION BY range (a)
(PARTITION p1 VALUES less than (10) DATA DIRECTORY = '$MYSQL_TMP_DIR/p1_dir',
 PARTITION p2 VALUES less than (20) DATA DIRECTORY = '$MYSQL_TMP_DIR/p2_dir');
--#
-- source: t/partition_exchange.test:763
INSERT INTO t2 VALUES (3, "p1"), (4, "p2"), (17, "p1"), (12, "p2");
--#
-- source: t/partition_exchange.test:812
DROP table t1,t2;
--#
-- source: t/partition_exchange.test:830
PARTITION BY RANGE( YEAR(purchased) )
SUBPARTITION BY HASH( TO_DAYS(purchased) ) (
PARTITION p0 VALUES LESS THAN (1990) (
SUBPARTITION s0 data directory='$MYSQL_TMP_DIR/sp0_dir',
SUBPARTITION s1),
PARTITION p1 VALUES LESS THAN (2000) (
SUBPARTITION s2,
SUBPARTITION s3 data directory='$MYSQL_TMP_DIR/sp3_dir'
));
--#
-- source: t/partition_exchange.test:839
insert into t2 values(1,'1987-05-12'),(2,'1987-05-14');
--#
-- source: t/partition_exchange.test:840
insert into t2 values(3,'1997-05-10'),(4,'1997-05-18');
--#
-- source: t/partition_exchange.test:841
insert into t1 values(1,'1987-05-10'),(2,'1987-05-08');
--#
-- source: t/partition_exchange.test:886
insert into t1 values(3,'1997-05-8 '),(4,'1997-05-16');
--#
-- source: t/partition_exchange.test:927
CREATE TABLE t1 (a INT UNSIGNED AUTO_INCREMENT PRIMARY KEY, b VARCHAR(64)) ENGINE = INNODB ;
--#
-- source: t/partition_exchange.test:989
INSERT INTO t1 VALUES ('1','1958-02-17 06:25:34');
--#
-- source: t/partition_exchange.test:990
INSERT INTO t1 VALUES ('2','1962-11-23 11:06:06');
--#
-- source: t/partition_exchange.test:996
INSERT INTO t1 VALUES ('3','1999-10-13 05:28:46'), ('4', '1996-09-26 20:00:00');
--#
-- source: t/partition_exchange.test:999
SELECT NAME,ROW_FORMAT  FROM INFORMATION_SCHEMA.INNODB_TABLES
WHERE NAME LIKE '%t1%' ORDER BY TABLE_ID;
--#
-- source: t/partition_exchange.test:1032
INSERT INTO t1(b,a) VALUES('first',40),('second',91),('third',140),
('forth',191);
--#
-- source: t/partition_exchange.test:1039
CREATE TABLE t2 like t1;
--#
-- source: t/partition_exchange_check_constraints.test:13
CREATE TABLE t_swap (
  a INT,
  CONSTRAINT t_swap_chk CHECK (a > 50)
);
--#
-- source: t/partition_exchange_check_constraints.test:24
SELECT * FROM t_part PARTITION (p0) ORDER BY a;
--#
-- source: t/partition_exchange_check_constraints.test:25
SELECT * FROM t_swap ORDER BY a;
--#
-- source: t/partition_exchange_check_constraints.test:26
DROP TABLE t_part, t_swap;
--#
-- source: t/partition_exchange_check_constraints.test:38
CREATE TABLE t_swap (
  a INT,
  b INT GENERATED ALWAYS AS (a + 1) VIRTUAL,
  INDEX idx_b (b)
);
--#
-- source: t/partition_exchange_check_constraints.test:44
INSERT INTO t_swap (a) VALUES (0);
--#
-- source: t/partition_exchange_check_constraints.test:61
CREATE TABLE t_swap (
  a INT,
  b INT GENERATED ALWAYS AS (a + 1) STORED
);
--#
-- source: t/partition_exchange_check_constraints.test:67
INSERT INTO t_swap (a) VALUES (5);
--#
-- source: t/partition_exchange_check_constraints.test:85
CREATE TABLE t_swap (
  a INT,
  b INT GENERATED ALWAYS AS (a + 1) VIRTUAL,
  c INT GENERATED ALWAYS AS (a + 2) STORED,
  CONSTRAINT t_swap_chk CHECK (c < 20)
);
--#
-- source: t/partition_exchange_check_constraints.test:93
INSERT INTO t_swap (a) VALUES (7);
--#
-- source: t/partition_exchange_check_constraints.test:115
INSERT INTO t_swap VALUES (70);
--#
-- source: t/partition_exchange_check_constraints.test:130
CREATE TABLE t_swap (
  a INT,
  CONSTRAINT t_swap_chk CHECK (a > 0)
);
--#
-- source: t/partition_exchange_check_constraints.test:135
INSERT INTO t_swap VALUES (10), (20);
--#
-- source: t/partition_exchange_check_constraints.test:150
CREATE TABLE t_swap (
  a INT,
  CONSTRAINT t_swap_chk CHECK (a < 100)
);
--#
-- source: t/partition_exchange_check_constraints.test:156
INSERT INTO t_swap VALUES (-1);
--#
-- source: t/partition_exchange_myisam.test:3
CREATE TABLE t (a INT,
  b VARCHAR(55),
  PRIMARY KEY (a)) engine=InnoDB;
--#
-- source: t/partition_exchange_myisam.test:26
DROP TABLE t,tp;
--#
-- source: t/partition_exchange_myisam.test:33
CREATE TABLE t LIKE general_log;
--#
-- source: t/partition_explicit_prune.test:9
create table thread_to_monitor(thread_id int);
--#
-- source: t/partition_explicit_prune.test:11
insert into thread_to_monitor(thread_id)
  SELECT THREAD_ID FROM performance_schema.threads
    WHERE PROCESSLIST_ID=CONNECTION_ID();
--#
-- source: t/partition_explicit_prune.test:46
SELECT a FROM t1 PARTITION (p0);
--#
-- source: t/partition_explicit_prune.test:61
INSERT INTO v1 VALUES (11);
--#
-- source: t/partition_explicit_prune.test:90
INSERT INTO v1 VALUES (20);
--#
-- source: t/partition_explicit_prune.test:98
INSERT INTO v1 VALUES (21);
--#
-- source: t/partition_explicit_prune.test:114
INSERT INTO v1 VALUES (30);
--#
-- source: t/partition_explicit_prune.test:122
INSERT INTO v1 VALUES (31);
--#
-- source: t/partition_explicit_prune.test:130
INSERT INTO v1 VALUES (32);
--#
-- source: t/partition_explicit_prune.test:188
SHOW CREATE TABLE t1 PARTITION (subp0);
--#
-- source: t/partition_explicit_prune.test:191
INSERT INTO t1 PARTITION () VALUES (1, "error");
--#
-- source: t/partition_explicit_prune.test:257
INSERT INTO t1 VALUES (1000000, "error"), (9999999, "error");
--#
-- source: t/partition_explicit_prune.test:268
SELECT PARTITION_NAME, SUBPARTITION_NAME, TABLE_ROWS
FROM INFORMATION_SCHEMA.PARTITIONS
WHERE TABLE_SCHEMA = 'test'
AND TABLE_NAME = 't1' ORDER BY SUBPARTITION_NAME;
--#
-- source: t/partition_explicit_prune.test:276
SELECT * FROM t1 PARTITION (pNonexistent);
--#
-- source: t/partition_explicit_prune.test:285
SELECT * FROM t1 PARTITION (subp2);
--#
-- source: t/partition_explicit_prune.test:334
SELECT COUNT(*) FROM t1 PARTITION (`p10-99`);
--#
-- source: t/partition_explicit_prune.test:347
SELECT * FROM t1 WHERE a = 1000000;
--#
-- source: t/partition_explicit_prune.test:355
SELECT * FROM t1 PARTITION (pNeg) WHERE a = 100;
--#
-- source: t/partition_explicit_prune.test:366
EXPLAIN SELECT * FROM t1 PARTITION (pNonexistent);
--#
-- source: t/partition_explicit_prune.test:367
EXPLAIN SELECT * FROM t1 PARTITION (subp2);
--#
-- source: t/partition_explicit_prune.test:376
EXPLAIN SELECT COUNT(*) FROM t1 PARTITION (`p10-99`);
--#
-- source: t/partition_explicit_prune.test:377
EXPLAIN SELECT * FROM t1 WHERE a = 1000000;
--#
-- source: t/partition_explicit_prune.test:378
EXPLAIN SELECT * FROM t1 PARTITION (pNeg) WHERE a = 100;
--#
-- source: t/partition_explicit_prune.test:382
SELECT * FROM t1 PARTITION;
--#
-- source: t/partition_explicit_prune.test:384
SELECT * FROM t1 `PARTITION`;
--#
-- source: t/partition_explicit_prune.test:386
SELECT * FROM t1 AS PARTITION;
--#
-- source: t/partition_explicit_prune.test:388
SELECT * FROM t1 AS `PARTITION`;
--#
-- source: t/partition_explicit_prune.test:415
SELECT * FROM t1 PARTITION (pNeg);
--#
-- source: t/partition_explicit_prune.test:440
DELETE FROM t1 PARTITION(subp1) WHERE b = "REPLACEd by REPLACE";
--#
-- source: t/partition_explicit_prune.test:485
SELECT * FROM t1 PARTITION (subp1);
--#
-- source: t/partition_explicit_prune.test:510
SELECT * FROM t1 PARTITION (pNeg, `p10-99`);
--#
-- source: t/partition_explicit_prune.test:581
UPDATE t1 PARTITION(subp0) SET b = concat(b, ', Updated');
--#
-- source: t/partition_explicit_prune.test:593
EXPLAIN UPDATE t1 PARTITION(subp0) SET b = concat(b, ', Updated');
--#
-- source: t/partition_explicit_prune.test:594
SELECT * FROM t1 PARTITION (subp0) ORDER BY a;
--#
-- source: t/partition_explicit_prune.test:596
UPDATE t1 PARTITION(subp0) SET b = concat(b, ', Updated2') WHERE a = -2;
--#
-- source: t/partition_explicit_prune.test:606
EXPLAIN UPDATE t1 PARTITION(subp0) SET b = concat(b, ', Updated2') WHERE a = -2;
--#
-- source: t/partition_explicit_prune.test:608
UPDATE t1 PARTITION(subp0) SET a = -4, b = concat(b, ', Updated from a = -2')
WHERE a = -2;
--#
-- source: t/partition_explicit_prune.test:620
EXPLAIN UPDATE t1 PARTITION(subp0) SET a = -4, b = concat(b, ', Updated from a = -2');
--#
-- source: t/partition_explicit_prune.test:622
UPDATE t1 PARTITION(subp0) SET b = concat(b, ', Updated2') WHERE a = 100;
--#
-- source: t/partition_explicit_prune.test:629
EXPLAIN UPDATE t1 PARTITION(subp0) SET b = concat(b, ', Updated2') WHERE a = 100;
--#
-- source: t/partition_explicit_prune.test:631
UPDATE t1 PARTITION(subp0) SET a = -2, b = concat(b, ', Updated from a = 100')
WHERE a = 100;
--#
-- source: t/partition_explicit_prune.test:639
EXPLAIN UPDATE t1 PARTITION(subp0)
SET a = -2, b = concat(b, ', Updated from a = 100') WHERE a = 100;
--#
-- source: t/partition_explicit_prune.test:643
UPDATE t1 PARTITION(`p100-99999`) SET a = -2, b = concat(b, ', Updated from a = 100')
WHERE a = 100;
--#
-- source: t/partition_explicit_prune.test:656
UPDATE t1 PARTITION(`p100-99999`, pNeg) SET a = -4, b = concat(b, ', Updated from a = 100')
WHERE a = 100;
--#
-- source: t/partition_explicit_prune.test:668
UPDATE t1 PARTITION(`p100-99999`, pNeg) SET a = -222, b = concat(b, ', Updated from a = 100')
WHERE a = 100;
--#
-- source: t/partition_explicit_prune.test:684
UPDATE t1 SET b = concat(b, ', Updated2') WHERE a = 1000000;
--#
-- source: t/partition_explicit_prune.test:692
UPDATE t1 PARTITION (pNeg) SET b = concat(b, ', Updated2') WHERE a = 1000000;
--#
-- source: t/partition_explicit_prune.test:706
UPDATE t1 PARTITION (subp7) SET b = concat(b, ', Updated to 103'), a = 103 WHERE a = 101;
--#
-- source: t/partition_explicit_prune.test:715
UPDATE t1 PARTITION (`p100-99999`) SET b = concat(b, ', Updated to 110'), a = 110 WHERE a = 103;
--#
-- source: t/partition_explicit_prune.test:734
SELECT * FROM t1 ORDER BY b, a;
--#
-- source: t/partition_explicit_prune.test:736
DELETE FROM t1 PARTITION (pNeg) WHERE a = -1;
--#
-- source: t/partition_explicit_prune.test:745
DELETE FROM t1 PARTITION (subp1) WHERE b like '%subp1%';
--#
-- source: t/partition_explicit_prune.test:762
DELETE FROM t1 PARTITION (subp1) WHERE b = 'p0-9:subp3';
--#
-- source: t/partition_explicit_prune.test:770
DELETE FROM t1 PARTITION (`p0-9`) WHERE b = 'p0-9:subp3';
--#
-- source: t/partition_explicit_prune.test:833
INSERT INTO t2 SELECT * FROM t1 PARTITION (subp3, `p10-99`, `p100-99999`);
--#
-- source: t/partition_explicit_prune.test:843
CREATE TABLE t3 SELECT * FROM t1 PARTITION (pNeg,subp3,`p100-99999`);
--#
-- source: t/partition_explicit_prune.test:847
SELECT VARIABLE_NAME, VARIABLE_VALUE
  FROM performance_schema.status_by_thread
  WHERE VARIABLE_NAME IN ('Handler_read_first', 'Handler_read_next', 'Handler_write')
    AND VARIABLE_VALUE > 0
    AND THREAD_ID IN (SELECT thread_id from test.thread_to_monitor);
--#
-- source: t/partition_explicit_prune.test:865
DELETE t1 PARTITION (pNeg), t3 FROM t1, t3
WHERE t1.a = t3.a AND t3.b = 'subp3';
--#
-- source: t/partition_explicit_prune.test:874
DELETE t1, t2 FROM t1 PARTITION (pNeg), t3, t2 PARTITION (subp3)
WHERE t1.a = t3.a AND t3.b = 'subp3' AND t3.a = t2.a;
--#
-- source: t/partition_explicit_prune.test:888
DELETE FROM t2, t3 USING t2, t3, t1 WHERE 0;
--#
-- source: t/partition_explicit_prune.test:891
DELETE FROM t2, t3 USING t2 PARTITION (`p0-9`), t3, t1 PARTITION (subp3)
WHERE t1.a = t3.a AND t3.b = 'subp3' AND t2.a = t1.a;
--#
-- source: t/partition_explicit_prune.test:911
SELECT * FROM t2 ORDER BY a;
--#
-- source: t/partition_explicit_prune.test:912
SELECT * FROM t3 ORDER BY a;
--#
-- source: t/partition_explicit_prune.test:918
TRUNCATE TABLE t1 PARTITION(`p10-99`);
--#
-- source: t/partition_explicit_prune.test:934
SELECT * FROM t3 PARTITION (pNeg);
--#
-- source: t/partition_explicit_prune.test:954
INSERT INTO `t1` VALUES (1), (2), (3), (4), (5), (6), (7), (8), (9), (10),
(11), (12), (13), (14), (15), (16), (17), (18), (19), (20);
--#
-- source: t/partition_explicit_prune.test:960
SELECT * FROM t1 PARTITION (p0);
--#
-- source: t/partition_explicit_prune.test:962
SELECT * FROM t1 PARTITION (p1);
--#
-- source: t/partition_explicit_prune.test:964
SELECT * FROM t1 PARTITION (p2);
--#
-- source: t/partition_explicit_prune.test:966
SELECT * FROM t1 PARTITION (p3);
--#
-- source: t/partition_explicit_prune.test:968
SELECT * FROM t1 PARTITION (p3) WHERE id = 2;
--#
-- source: t/partition_explicit_prune.test:970
SELECT * FROM t1 PARTITION (foo);
--#
-- source: t/partition_explicit_prune.test:983
INSERT INTO `t2` VALUES (1), (2), (3), (4), (5), (6), (7), (8), (9), (10),
(11), (12), (13), (14), (15), (16), (17), (18), (19), (20);
--#
-- source: t/partition_explicit_prune.test:989
SELECT * FROM t2 PARTITION (p0);
--#
-- source: t/partition_explicit_prune.test:991
SELECT * FROM t2 PARTITION (p1);
--#
-- source: t/partition_explicit_prune.test:993
SELECT * FROM t2 PARTITION (p2);
--#
-- source: t/partition_explicit_prune.test:995
SELECT * FROM t2 PARTITION (p3);
--#
-- source: t/partition_explicit_prune.test:996
SELECT * FROM t2 PARTITION (p3) ORDER BY id;
--#
-- source: t/partition_explicit_prune.test:998
SELECT * FROM t2 PARTITION (p3) WHERE id = 2;
--#
-- source: t/partition_explicit_prune.test:1000
SELECT * FROM t2 PARTITION (foo);
--#
-- source: t/partition_explicit_prune.test:1013
INSERT INTO `t3` VALUES (1,'first'), (3,'third'),(5,'fifth'),(7,'seventh'),(0,'zilch'),(2,'second'),(4,'fourth'),(6,'sixth'),(8,'eighth'),(9,'ninth'),(10,'tenth'),(11,'eleventh'),(12,'twelfth'),(13,'thirteenth');
--#
-- source: t/partition_explicit_prune.test:1016
SELECT * FROM `t3`;
--#
-- source: t/partition_explicit_prune.test:1018
SELECT * FROM `t3` PARTITION (p0);
--#
-- source: t/partition_explicit_prune.test:1020
SELECT * FROM `t3` PARTITION (p1);
--#
-- source: t/partition_explicit_prune.test:1022
SELECT * FROM `t3` PARTITION (p2);
--#
-- source: t/partition_explicit_prune.test:1023
SELECT * FROM `t3` PARTITION (p2) ORDER BY id;
--#
-- source: t/partition_explicit_prune.test:1025
DROP TABLE IF EXISTS `t4`;
--#
-- source: t/partition_explicit_prune.test:1026
CREATE TABLE `t4` (
  `id` int(32) default NULL
) DEFAULT CHARSET=latin1 PARTITION BY HASH (id) ;
--#
-- source: t/partition_explicit_prune.test:1030
INSERT INTO `t4` SELECT * FROM `t2`;
--#
-- source: t/partition_explicit_prune.test:1031
INSERT INTO `t4` SELECT * FROM `t2` ORDER BY id;
--#
-- source: t/partition_explicit_prune.test:1059
INSERT INTO `t5` VALUES (1, 'aaaaaaa', '2006-01-05 00:00:00');
--#
-- source: t/partition_explicit_prune.test:1060
INSERT INTO `t5` VALUES (2, 'bbbbbbb', '2005-08-05 00:00:00');
--#
-- source: t/partition_explicit_prune.test:1061
INSERT INTO `t5` VALUES (3, 'ccccccc', '1985-08-07 00:00:00');
--#
-- source: t/partition_explicit_prune.test:1062
INSERT INTO `t5` VALUES (4, 'ddddddd', '2000-01-01 00:00:00');
--#
-- source: t/partition_explicit_prune.test:1063
INSERT INTO `t5` VALUES (5, 'eeeeeee', '1999-12-01 00:00:00');
--#
-- source: t/partition_explicit_prune.test:1064
INSERT INTO `t5` VALUES (6, 'fffffff', '2003-11-12 00:00:00');
--#
-- source: t/partition_explicit_prune.test:1065
INSERT INTO `t5` VALUES (7, 'ggggggg', '1990-01-05 00:00:00');
--#
-- source: t/partition_explicit_prune.test:1066
INSERT INTO `t5` VALUES (8, 'hhhhhhh', '1978-01-05 00:00:00');
--#
-- source: t/partition_explicit_prune.test:1067
INSERT INTO `t5` VALUES (9, 'iiiiiii', '1979-01-05 00:00:00');
--#
-- source: t/partition_explicit_prune.test:1068
INSERT INTO `t5` VALUES (10, 'jjjjjjj', '1992-01-05 00:00:00');
--#
-- source: t/partition_explicit_prune.test:1069
INSERT INTO `t5` VALUES (11, 'kkkkkkk', '1993-01-05 00:00:00');
--#
-- source: t/partition_explicit_prune.test:1070
INSERT INTO `t5` VALUES (12, 'mmmmmmm', '1994-01-05 00:00:00');
--#
-- source: t/partition_explicit_prune.test:1071
INSERT INTO `t5` VALUES (13, 'nnnnnnn', '1989-01-05 00:00:00');
--#
-- source: t/partition_explicit_prune.test:1072
INSERT INTO `t5` VALUES (14, 'ooooooo', '1983-12-05 00:00:00');
--#
-- source: t/partition_explicit_prune.test:1073
INSERT INTO `t5` VALUES (15, 'ppppppp', '1986-06-05 00:00:00');
--#
-- source: t/partition_explicit_prune.test:1074
INSERT INTO `t5` VALUES (16, 'qqqqqqq', '1974-04-11 00:00:00');
--#
-- source: t/partition_explicit_prune.test:1075
INSERT INTO `t5` VALUES (17, 'qqqqqqq', '1960-03-15 00:00:00');
--#
-- source: t/partition_explicit_prune.test:1076
INSERT INTO `t5` VALUES (18, 'sssssss', '1950-09-23 00:00:00');
--#
-- source: t/partition_explicit_prune.test:1077
INSERT INTO `t5` VALUES (19, 'ttttttt', '1999-08-02 00:00:00');
--#
-- source: t/partition_explicit_prune.test:1078
INSERT INTO `t5` VALUES (20, 'uuuuuuu', '1994-05-28 00:00:00');
--#
-- source: t/partition_explicit_prune.test:1081
SELECT * FROM `t5`;
--#
-- source: t/partition_explicit_prune.test:1082
SELECT * FROM `t5` PARTITION(p0) ORDER BY id;
--#
-- source: t/partition_explicit_prune.test:1083
SELECT * FROM `t5` PARTITION(s0) ORDER BY id;
--#
-- source: t/partition_explicit_prune.test:1084
SELECT * FROM `t5` PARTITION(s1) ORDER BY id;
--#
-- source: t/partition_explicit_prune.test:1085
SELECT * FROM `t5` PARTITION(p1) ORDER BY id;
--#
-- source: t/partition_explicit_prune.test:1086
SELECT * FROM `t5` PARTITION(s2) ORDER BY id;
--#
-- source: t/partition_explicit_prune.test:1087
SELECT * FROM `t5` PARTITION(s3) ORDER BY id;
--#
-- source: t/partition_explicit_prune.test:1088
SELECT * FROM `t5` PARTITION(p2) ORDER BY id;
--#
-- source: t/partition_explicit_prune.test:1089
SELECT * FROM `t5` PARTITION(s4) ORDER BY id;
--#
-- source: t/partition_explicit_prune.test:1090
SELECT * FROM `t5` PARTITION(s5) ORDER BY id;
--#
-- source: t/partition_explicit_prune.test:1097
create table t1 (a int) partition by hash(a) partitions 3;
--#
-- source: t/partition_explicit_prune.test:1099
explain select * from t1 where a=1;
--#
-- source: t/partition_explicit_prune.test:1100
explain select * from t1 partition (p1) where a=1;
--#
-- source: t/partition_explicit_prune.test:1101
explain select * from t1 partition (p1) where a=1 or a=2;
--#
-- source: t/partition_explicit_prune.test:1102
explain select * from t1 partition (p2) where a=1;
--#
-- source: t/partition_explicit_prune.test:1139
INSERT INTO t1 VALUES (-9, "negative nine"), (-8, "-8"), (-7, "-7"), (-6, "-6"), (-5, "-5"), (-4, "-4"), (-3, "-3"), (-2, "-2"), (-1, "-1");
--#
-- source: t/partition_explicit_prune.test:1140
INSERT INTO t1 VALUES (9, "nine"), (8, "8"), (7, "7"), (6, "6"), (5, "5"), (4, "4"), (3, "3"), (2, "2"), (1, "1");
--#
-- source: t/partition_explicit_prune.test:1141
INSERT INTO t1 VALUES (39, "Thirty nine"), (38, "38"), (37, "37"), (36, "36"), (35, "35"), (34, "34"), (33, "33"), (32, "32"), (31, "31");
--#
-- source: t/partition_explicit_prune.test:1142
INSERT INTO t1 VALUES (339, "Three hundred thirty nine"), (338, "338"), (337, "337"), (336, "336"), (335, "335"), (334, "334"), (333, "333"), (332, "332"), (331, "331");
--#
-- source: t/partition_explicit_prune.test:1143
INSERT INTO t1 VALUES (3339, "Three thousand three hundred thirty nine"), (3338, "3338"), (3337, "3337"), (3336, "3336"), (3335, "3335"), (3334, "3334"), (3333, "3333"), (3332, "3332"), (3331, "3331");
--#
-- source: t/partition_explicit_prune.test:1148
SELECT * FROM t1 PARTITION (subp3);
--#
-- source: t/partition_explicit_prune.test:1150
DELETE FROM t1 PARTITION (subp3);
--#
-- source: t/partition_explicit_prune.test:1157
DELETE FROM t1 PARTITION (`p0-29`);
--#
-- source: t/partition_explicit_prune.test:1162
SELECT * FROM t1 PARTITION (`p0-29`);
--#
-- source: t/partition_explicit_prune.test:1166
DELETE FROM t1 PARTITION (p2);
--#
-- source: t/partition_explicit_prune.test:1180
SELECT * FROM t1 PARTITION(pNonexisting);
--#
-- source: t/partition_explicit_prune.test:1186
CREATE TABLE t1 (a INT) PARTITION BY HASH (a) PARTITIONS 3;
--#
-- source: t/partition_explicit_prune.test:1188
CREATE TABLE t2 LIKE t1 PARTITION (p0, p2);
--#
-- source: t/partition_explicit_prune.test:1191
DROP TABLE test.thread_to_monitor;
--#
-- source: t/partition_hash.test:32
INSERT INTO t1 VALUES
(1308614400,18446744073709551615),
(1308700800,0xFFFFFFFFFFFFFFFE),
(1308787200,18446744073709551613),
(1308873600,18446744073709551612),
(1308873600, 12531568256096620965),
(1308873600, 12531568256096),
(1308873600, 9223372036854775808);
--#
-- source: t/partition_hash.test:40
SELECT a,b,HEX(b) FROM t1 ORDER BY a, b;
--#
-- source: t/partition_hash.test:44
SELECT * FROM t1 WHERE b = 9223372036854775808;
--#
-- source: t/partition_hash.test:45
SELECT * FROM t1 WHERE b = 18446744073709551612;
--#
-- source: t/partition_hash.test:46
SELECT * FROM t1 WHERE b = 18446744073709551615;
--#
-- source: t/partition_hash.test:48
EXPLAIN SELECT * FROM t1 WHERE b = 9223372036854775808;
--#
-- source: t/partition_hash.test:49
EXPLAIN SELECT * FROM t1 WHERE b = 18446744073709551612;
--#
-- source: t/partition_hash.test:50
EXPLAIN SELECT * FROM t1 WHERE b = 18446744073709551615;
--#
-- source: t/partition_hash.test:56
CREATE TABLE t1 (c1 INT)
  PARTITION BY HASH (c1)
  PARTITIONS 15;
--#
-- source: t/partition_hash.test:62
CREATE TABLE t1 (c1 INT)
  PARTITION BY LINEAR HASH (c1)
  PARTITIONS 5;
--#
-- source: t/partition_hash.test:72
CREATE TABLE t1 (c1 INT)
  PARTITION BY LINEAR HASH (c1)
  PARTITIONS 3;
--#
-- source: t/partition_hash.test:75
INSERT INTO t1 VALUES (1), (2), (3), (4), (5), (6), (7);
--#
-- source: t/partition_hash.test:86
create table t1 (a int unsigned)
partition by hash(a div 2)
partitions 4;
--#
-- source: t/partition_hash.test:89
insert into t1 values (null),(0),(1),(2),(3),(4),(5),(6),(7);
--#
-- source: t/partition_hash.test:90
select * from t1 where a < 0;
--#
-- source: t/partition_hash.test:91
select * from t1 where a is null or (a >= 5 and a <= 7);
--#
-- source: t/partition_hash.test:93
select * from t1 where a is not null;
--#
-- source: t/partition_hash.test:94
select * from t1 where a >= 1 and a < 3;
--#
-- source: t/partition_hash.test:95
select * from t1 where a >= 3 and a <= 5;
--#
-- source: t/partition_hash.test:96
select * from t1 where a > 2 and a < 4;
--#
-- source: t/partition_hash.test:97
select * from t1 where a > 3 and a <= 6;
--#
-- source: t/partition_hash.test:98
select * from t1 where a > 5;
--#
-- source: t/partition_hash.test:99
select * from t1 where a >= 1 and a <= 5;
--#
-- source: t/partition_hash.test:101
explain select * from t1 where a < 0;
--#
-- source: t/partition_hash.test:102
explain select * from t1 where a is null or (a >= 5 and a <= 7);
--#
-- source: t/partition_hash.test:104
explain select * from t1 where a is not null;
--#
-- source: t/partition_hash.test:105
explain select * from t1 where a >= 1 and a < 3;
--#
-- source: t/partition_hash.test:106
explain select * from t1 where a >= 3 and a <= 5;
--#
-- source: t/partition_hash.test:107
explain select * from t1 where a > 2 and a < 4;
--#
-- source: t/partition_hash.test:108
explain select * from t1 where a > 3 and a <= 6;
--#
-- source: t/partition_hash.test:109
explain select * from t1 where a > 5;
--#
-- source: t/partition_hash.test:110
explain select * from t1 where a >= 1 and a <= 5;
--#
-- source: t/partition_hash.test:128
insert into t1 values (1,1,1);
--#
-- source: t/partition_hash.test:130
insert into t1 values (2,1,1);
--#
-- source: t/partition_hash.test:131
insert into t1 values (3,1,1);
--#
-- source: t/partition_hash.test:132
insert into t1 values (4,1,1);
--#
-- source: t/partition_hash.test:133
insert into t1 values (5,1,1);
--#
-- source: t/partition_hash.test:137
update t1 set c=3 where b=1;
--#
-- source: t/partition_hash.test:140
select b from t1 where a=3;
--#
-- source: t/partition_hash.test:141
select b,c from t1 where a=1 AND b=1;
--#
-- source: t/partition_hash.test:143
delete from t1 where a=1;
--#
-- source: t/partition_hash.test:144
delete from t1 where c=3;
--#
-- source: t/partition_hash.test:186
CREATE TABLE t1 (f1 INTEGER, f2 char(20)) PARTITION BY HASH(f1) PARTITIONS 2;
--#
-- source: t/partition_hash.test:187
INSERT INTO t1 SET f1 = 0 - 1, f2 = '#######';
--#
-- source: t/partition_hash.test:194
create table t1 (c1 int DEFAULT NULL,
                 c2 varchar (30) DEFAULT NULL,
                 c3 date DEFAULT NULL)
partition by hash (to_days(c3))
partitions 12;
--#
-- source: t/partition_hash.test:200
insert into t1 values
(136,'abc','2002-01-05'),(142,'abc','2002-02-14'),(162,'abc','2002-06-28'),
(182,'abc','2002-11-09'),(158,'abc','2002-06-01'),(184,'abc','2002-11-22');
--#
-- source: t/partition_hash.test:204
select * from t1 where c3 between '2002-01-01' and '2002-12-31';
--#
-- source: t/partition_hash.test:219
CREATE TABLE T (a INT) ENGINE=InnoDB;
--#
-- source: t/partition_hash.test:222
DROP TABLE T;
--#
-- source: t/partition_hash.test:231
CREATE TABLE t1 (c1 TINYINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 1;
--#
-- source: t/partition_hash.test:234
CREATE TABLE t1 (c1 SMALLINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 1;
--#
-- source: t/partition_hash.test:237
CREATE TABLE t1 (c1 MEDIUMINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 1;
--#
-- source: t/partition_hash.test:240
CREATE TABLE t1 (c1 INT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 1;
--#
-- source: t/partition_hash.test:243
CREATE TABLE t1 (c1 INTEGER NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 1;
--#
-- source: t/partition_hash.test:246
CREATE TABLE t1 (c1 BIGINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 1;
--#
-- source: t/partition_hash.test:249
CREATE TABLE t1 (c1 TINYINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 1;
--#
-- source: t/partition_hash.test:252
CREATE TABLE t1 (c1 SMALLINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 1;
--#
-- source: t/partition_hash.test:255
CREATE TABLE t1 (c1 MEDIUMINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 1;
--#
-- source: t/partition_hash.test:258
CREATE TABLE t1 (c1 INT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 1;
--#
-- source: t/partition_hash.test:261
CREATE TABLE t1 (c1 INTEGER NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 1;
--#
-- source: t/partition_hash.test:264
CREATE TABLE t1 (c1 BIGINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 1;
--#
-- source: t/partition_hash.test:267
CREATE TABLE t1 (c1 TINYINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 2;
--#
-- source: t/partition_hash.test:270
CREATE TABLE t1 (c1 SMALLINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 2;
--#
-- source: t/partition_hash.test:273
CREATE TABLE t1 (c1 MEDIUMINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 2;
--#
-- source: t/partition_hash.test:276
CREATE TABLE t1 (c1 INT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 2;
--#
-- source: t/partition_hash.test:279
CREATE TABLE t1 (c1 INTEGER NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 2;
--#
-- source: t/partition_hash.test:282
CREATE TABLE t1 (c1 BIGINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 2;
--#
-- source: t/partition_hash.test:285
CREATE TABLE t1 (c1 TINYINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 2;
--#
-- source: t/partition_hash.test:288
CREATE TABLE t1 (c1 SMALLINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 2;
--#
-- source: t/partition_hash.test:291
CREATE TABLE t1 (c1 MEDIUMINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 2;
--#
-- source: t/partition_hash.test:294
CREATE TABLE t1 (c1 INT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 2;
--#
-- source: t/partition_hash.test:297
CREATE TABLE t1 (c1 INTEGER NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 2;
--#
-- source: t/partition_hash.test:300
CREATE TABLE t1 (c1 BIGINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 2;
--#
-- source: t/partition_hash.test:303
CREATE TABLE t1 (c1 TINYINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 3;
--#
-- source: t/partition_hash.test:306
CREATE TABLE t1 (c1 SMALLINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 3;
--#
-- source: t/partition_hash.test:309
CREATE TABLE t1 (c1 MEDIUMINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 3;
--#
-- source: t/partition_hash.test:312
CREATE TABLE t1 (c1 INT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 3;
--#
-- source: t/partition_hash.test:315
CREATE TABLE t1 (c1 INTEGER NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 3;
--#
-- source: t/partition_hash.test:318
CREATE TABLE t1 (c1 BIGINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 3;
--#
-- source: t/partition_hash.test:321
CREATE TABLE t1 (c1 TINYINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 3;
--#
-- source: t/partition_hash.test:324
CREATE TABLE t1 (c1 SMALLINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 3;
--#
-- source: t/partition_hash.test:327
CREATE TABLE t1 (c1 MEDIUMINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 3;
--#
-- source: t/partition_hash.test:330
CREATE TABLE t1 (c1 INT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 3;
--#
-- source: t/partition_hash.test:333
CREATE TABLE t1 (c1 INTEGER NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 3;
--#
-- source: t/partition_hash.test:336
CREATE TABLE t1 (c1 BIGINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 3;
--#
-- source: t/partition_hash.test:339
CREATE TABLE t1 (c1 TINYINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 4;
--#
-- source: t/partition_hash.test:342
CREATE TABLE t1 (c1 SMALLINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 4;
--#
-- source: t/partition_hash.test:345
CREATE TABLE t1 (c1 MEDIUMINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 4;
--#
-- source: t/partition_hash.test:348
CREATE TABLE t1 (c1 INT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 4;
--#
-- source: t/partition_hash.test:351
CREATE TABLE t1 (c1 INTEGER NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 4;
--#
-- source: t/partition_hash.test:354
CREATE TABLE t1 (c1 BIGINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 4;
--#
-- source: t/partition_hash.test:357
CREATE TABLE t1 (c1 TINYINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 4;
--#
-- source: t/partition_hash.test:360
CREATE TABLE t1 (c1 SMALLINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 4;
--#
-- source: t/partition_hash.test:363
CREATE TABLE t1 (c1 MEDIUMINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 4;
--#
-- source: t/partition_hash.test:366
CREATE TABLE t1 (c1 INT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 4;
--#
-- source: t/partition_hash.test:369
CREATE TABLE t1 (c1 INTEGER NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 4;
--#
-- source: t/partition_hash.test:372
CREATE TABLE t1 (c1 BIGINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 4;
--#
-- source: t/partition_hash.test:375
CREATE TABLE t1 (c1 TINYINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 5;
--#
-- source: t/partition_hash.test:378
CREATE TABLE t1 (c1 SMALLINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 5;
--#
-- source: t/partition_hash.test:381
CREATE TABLE t1 (c1 MEDIUMINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 5;
--#
-- source: t/partition_hash.test:384
CREATE TABLE t1 (c1 INT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 5;
--#
-- source: t/partition_hash.test:387
CREATE TABLE t1 (c1 INTEGER NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 5;
--#
-- source: t/partition_hash.test:390
CREATE TABLE t1 (c1 BIGINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 5;
--#
-- source: t/partition_hash.test:393
CREATE TABLE t1 (c1 TINYINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 5;
--#
-- source: t/partition_hash.test:396
CREATE TABLE t1 (c1 SMALLINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 5;
--#
-- source: t/partition_hash.test:399
CREATE TABLE t1 (c1 MEDIUMINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 5;
--#
-- source: t/partition_hash.test:402
CREATE TABLE t1 (c1 INT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 5;
--#
-- source: t/partition_hash.test:405
CREATE TABLE t1 (c1 INTEGER NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 5;
--#
-- source: t/partition_hash.test:408
CREATE TABLE t1 (c1 BIGINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 5;
--#
-- source: t/partition_hash.test:411
CREATE TABLE t1 (c1 TINYINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 10;
--#
-- source: t/partition_hash.test:414
CREATE TABLE t1 (c1 SMALLINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 10;
--#
-- source: t/partition_hash.test:417
CREATE TABLE t1 (c1 MEDIUMINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 10;
--#
-- source: t/partition_hash.test:420
CREATE TABLE t1 (c1 INT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 10;
--#
-- source: t/partition_hash.test:423
CREATE TABLE t1 (c1 INTEGER NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 10;
--#
-- source: t/partition_hash.test:426
CREATE TABLE t1 (c1 BIGINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 10;
--#
-- source: t/partition_hash.test:429
CREATE TABLE t1 (c1 TINYINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 10;
--#
-- source: t/partition_hash.test:432
CREATE TABLE t1 (c1 SMALLINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 10;
--#
-- source: t/partition_hash.test:435
CREATE TABLE t1 (c1 MEDIUMINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 10;
--#
-- source: t/partition_hash.test:438
CREATE TABLE t1 (c1 INT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 10;
--#
-- source: t/partition_hash.test:441
CREATE TABLE t1 (c1 INTEGER NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 10;
--#
-- source: t/partition_hash.test:444
CREATE TABLE t1 (c1 BIGINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 10;
--#
-- source: t/partition_hash.test:447
CREATE TABLE t1 (c1 TINYINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 50;
--#
-- source: t/partition_hash.test:451
CREATE TABLE t1 (c1 MEDIUMINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 50;
--#
-- source: t/partition_hash.test:454
CREATE TABLE t1 (c1 INT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 50;
--#
-- source: t/partition_hash.test:457
CREATE TABLE t1 (c1 INTEGER NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 50;
--#
-- source: t/partition_hash.test:460
CREATE TABLE t1 (c1 BIGINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 50;
--#
-- source: t/partition_hash.test:463
CREATE TABLE t1 (c1 TINYINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 50;
--#
-- source: t/partition_hash.test:466
CREATE TABLE t1 (c1 SMALLINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 50;
--#
-- source: t/partition_hash.test:469
CREATE TABLE t1 (c1 MEDIUMINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 50;
--#
-- source: t/partition_hash.test:472
CREATE TABLE t1 (c1 INT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 50;
--#
-- source: t/partition_hash.test:475
CREATE TABLE t1 (c1 INTEGER NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 50;
--#
-- source: t/partition_hash.test:478
CREATE TABLE t1 (c1 BIGINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 50;
--#
-- source: t/partition_index_innodb.test:4
CREATE TABLE t1
(a smallint,
 b smallint,
 c smallint,
 KEY  a (a),
 KEY  b (b)
) ENGINE=InnoDB
PARTITION BY HASH(c) PARTITIONS 3;
--#
-- source: t/partition_index_innodb.test:16
INSERT INTO t1 VALUES (1,1,1), (1,1,1+3), (1,1,1+6), (1,1,1+9);
--#
-- source: t/partition_index_innodb.test:18
INSERT INTO t1 VALUES (1,2,1+12), (2,2,2+15), (2,2,2+18), (1,2,3+21);
--#
-- source: t/partition_index_innodb.test:20
INSERT INTO t1 VALUES (2,2,1+24);
--#
-- source: t/partition_index_innodb.test:21
INSERT INTO t1 VALUES (2,1,1+27);
--#
-- source: t/partition_index_innodb.test:22
CREATE TABLE t2 (a int primary key) ENGINE = InnoDB;
--#
-- source: t/partition_index_innodb.test:23
INSERT INTO t2 VALUES (0), (1), (2), (3), (4), (5), (6), (7), (8), (9);
--#
-- source: t/partition_index_innodb.test:24
INSERT INTO t1 SELECT 1, 1, 97 FROM t2 LIMIT 10;
--#
-- source: t/partition_index_innodb.test:25
INSERT INTO t1 SELECT 2, 1, 98 FROM t2 LIMIT 4;
--#
-- source: t/partition_index_innodb.test:26
INSERT INTO t1 SELECT 1, 2, 99 FROM t2 LIMIT 4;
--#
-- source: t/partition_index_innodb.test:38
EXPLAIN SELECT a,b,c FROM t1 WHERE b = 2 AND a = 2 AND  c > 0 AND c < 100;
--#
-- source: t/partition_index_innodb.test:41
SELECT TRACE FROM INFORMATION_SCHEMA.OPTIMIZER_TRACE;
--#
-- source: t/partition_index_innodb.test:70
SELECT a,b,c FROM t1 WHERE b = 2 AND a = 2 AND  c > 0 AND c < 100;
--#
-- source: t/partition_index_innodb.test:71
EXPLAIN SELECT a,b,c FROM t1 WHERE a = 2 AND b = 2 AND c IN (13,25,28);
--#
-- source: t/partition_index_innodb.test:73
SELECT a,b,c FROM t1 WHERE a = 2 AND b = 2 AND c IN (13,25,28);
--#
-- source: t/partition_index_innodb.test:80
INSERT INTO t1 SELECT 1, 1, 97 FROM t2, t2 t3 LIMIT 32;
--#
-- source: t/partition_index_innodb.test:83
EXPLAIN SELECT a,b,c FROM t1 WHERE (b = 2 OR a = 2) AND  c > 0 AND c < 100;
--#
-- source: t/partition_index_innodb.test:126
SELECT a,b,c FROM t1 WHERE (b = 2 OR a = 2) AND  c > 0 AND c < 100;
--#
-- source: t/partition_index_innodb.test:133
INSERT INTO t1 SELECT 1, 1, 97 FROM t2, t2 t3 LIMIT 48;
--#
-- source: t/partition_index_innodb.test:136
EXPLAIN SELECT a,b,c FROM t1 WHERE (b >= 2 OR a >= 2) AND  c > 0 AND c < 100;
--#
-- source: t/partition_index_innodb.test:144
SELECT a,b,c FROM t1 WHERE (b >= 2 OR a >= 2) AND  c > 0 AND c < 100;
--#
-- source: t/partition_innodb.test:12
CREATE TABLE t1 (fld1 INT PRIMARY KEY) ENGINE= INNODB PARTITION BY HASH(fld1)
PARTITIONS 5;
--#
-- source: t/partition_innodb.test:31
CREATE TABLE t1
(a INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
 b VARCHAR(200),
 c TEXT)
ENGINE=InnoDB
PARTITION BY HASH(a) PARTITIONS 1;
--#
-- source: t/partition_innodb.test:39
CREATE FULLTEXT INDEX msg ON t1 (b, c);
--#
-- source: t/partition_innodb.test:43
CREATE TABLE t1
(a INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
 b VARCHAR(200),
 c TEXT,
 FULLTEXT (b, c))
ENGINE=InnoDB
PARTITION BY HASH(a) PARTITIONS 1;
--#
-- source: t/partition_innodb.test:63
INSERT INTO t1 VALUES (1), (2), (3), (4), (5), (6);
--#
-- source: t/partition_innodb.test:72
CREATE TABLE t1 (
  i INT
) ENGINE=InnoDB;
--#
-- source: t/partition_innodb.test:102
INSERT INTO t1 VALUES (-1, 'Only negative pk value');
--#
-- source: t/partition_innodb.test:104
INSERT INTO t1 VALUES (0, 'Mod Zero'), (1, 'One'), (2, 'Two'), (3, 'Three'),
(10, 'Zero'), (11, 'Mod One'), (12, 'Mod Two'), (13, 'Mod Three'),
(20, '0'), (21, '1'), (22, '2'), (23, '3'),
(4, '4'), (5, '5'), (6, '6'), (7, '7'), (8, '8'), (9, '9');
--#
-- source: t/partition_innodb.test:108
INSERT INTO t1 SELECT a + 30, b FROM t1 WHERE a >= 0;
--#
-- source: t/partition_innodb.test:110
EXPLAIN SELECT b FROM t1 WHERE b between 'L' and 'N' AND a > -100;
--#
-- source: t/partition_innodb.test:117
CREATE TABLE t1 (a INT, KEY(a))
ENGINE = InnoDB
PARTITION BY KEY (a) PARTITIONS 1;
--#
-- source: t/partition_innodb.test:120
SELECT 1 FROM t1 WHERE a > (SELECT LAST_INSERT_ID() FROM t1 LIMIT 0)
ORDER BY a;
--#
-- source: t/partition_innodb.test:140
insert into t1(c2,c3) values ("Test row",'2010-01-01 00:00:00');
--#
-- source: t/partition_innodb.test:143
SELECT PARTITION_NAME, TABLE_ROWS FROM INFORMATION_SCHEMA.PARTITIONS WHERE TABLE_NAME = 't1' AND TABLE_SCHEMA = 'test';
--#
-- source: t/partition_innodb.test:173
INSERT INTO t1 VALUES (1, 1), (2, 2), (3, 3), (4, 4), (5, 5);
--#
-- source: t/partition_innodb.test:190
SELECT COUNT(*) = 1
FROM information_schema.processlist
WHERE INFO like 'ALTER TABLE t1%REORGANIZE PARTITION hour_003, hour_004%'
AND STATE = 'Waiting for table metadata lock';
--#
-- source: t/partition_innodb.test:228
INSERT INTO t1 VALUES 
(NULL, 'Lachlan', '2009-09-13'),
  (NULL, 'Clint', '2009-09-13'),
  (NULL, 'John', '2009-09-14'),
  (NULL, 'Dave', '2009-09-14'),
  (NULL, 'Jeremy', '2009-09-15'),
  (NULL, 'Scott', '2009-09-15'),
  (NULL, 'Jeff', '2009-09-16'),
  (NULL, 'Joe', '2009-09-16');
--#
-- source: t/partition_innodb.test:239
UPDATE t1 SET name = 'Mattias' WHERE id = 7;
--#
-- source: t/partition_innodb.test:240
SELECT * FROM t1 WHERE id = 7;
--#
-- source: t/partition_innodb.test:268
INSERT INTO t1 VALUES (10),(30),(50);
--#
-- source: t/partition_innodb.test:269
INSERT INTO t1 VALUES (70);
--#
-- source: t/partition_innodb.test:270
INSERT INTO t1 VALUES (80);
--#
-- source: t/partition_innodb.test:271
INSERT INTO t1 VALUES (89);
--#
-- source: t/partition_innodb.test:273
INSERT INTO t1 VALUES (90);
--#
-- source: t/partition_innodb.test:277
insert INTO t1 VALUES (110);
--#
-- source: t/partition_innodb.test:279
EXPLAIN SELECT * FROM t1 WHERE a > 90;
--#
-- source: t/partition_innodb.test:280
EXPLAIN SELECT * FROM t1 WHERE a >= 90;
--#
-- source: t/partition_innodb.test:281
EXPLAIN SELECT * FROM t1 WHERE a = 90;
--#
-- source: t/partition_innodb.test:282
EXPLAIN SELECT * FROM t1 WHERE a = 89;
--#
-- source: t/partition_innodb.test:283
EXPLAIN SELECT * FROM t1 WHERE a >= 89;
--#
-- source: t/partition_innodb.test:284
EXPLAIN SELECT * FROM t1 WHERE a > 89;
--#
-- source: t/partition_innodb.test:285
EXPLAIN SELECT * FROM t1 WHERE a = 100;
--#
-- source: t/partition_innodb.test:286
EXPLAIN SELECT * FROM t1 WHERE a >= 100;
--#
-- source: t/partition_innodb.test:287
EXPLAIN SELECT * FROM t1 WHERE a > 100;
--#
-- source: t/partition_innodb.test:293
CREATE TABLE t2 (
  id INT,
  PRIMARY KEY (id)
) ENGINE=InnoDB ;
--#
-- source: t/partition_innodb.test:298
CREATE TABLE t1 (
  id INT NOT NULL AUTO_INCREMENT,
  parent_id INT DEFAULT NULL,
  PRIMARY KEY (id),
  KEY parent_id (parent_id)
) ENGINE=InnoDB;
--#
-- source: t/partition_innodb.test:326
insert into t1 values ('a', 3, 'w', '2001-10-27 04:34:00');
--#
-- source: t/partition_innodb.test:327
insert into t1 values ('r', 7, 'w', '2001-10-27 05:34:00');
--#
-- source: t/partition_innodb.test:328
insert into t1 values ('g', 10, 'w', '2001-10-27 06:34:00');
--#
-- source: t/partition_innodb.test:329
update t1 set a = 'c' where a > 'f';
--#
-- source: t/partition_innodb.test:342
insert into t1 values  ('j');
--#
-- source: t/partition_innodb.test:343
update t1 set a = 'z' where (a >= 'j');
--#
-- source: t/partition_innodb.test:373
INSERT INTO t1 VALUES (1,1), (2,2), (3,3), (4,4), (5,5), (6,6), (7,7), (8,8),
                      (9,9), (10,10), (11,11);
--#
-- source: t/partition_innodb.test:381
UPDATE t1 SET DATA = data*2 WHERE id = 3;
--#
-- source: t/partition_innodb.test:390
UPDATE t1 SET data = data*2 WHERE data = 2;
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
-- source: t/partition_innodb.test:525
explain select * from t1
where a between '2006-01-01' and '2007-06-01';
--#
-- source: t/partition_innodb.test:533
create table t1 (a int)
engine = x
partition by key (a);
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
-- source: t/partition_innodb.test:708
CREATE TABLE t1 (a bigint not null, b int not null, PRIMARY KEY (a))
  ENGINE = InnoDB PARTITION BY KEY(a) PARTITIONS 2;
--#
-- source: t/partition_innodb.test:710
INSERT INTO t1 values (0,1), (1,2);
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
-- source: t/partition_innodb.test:863
insert into t3 values (90,120);
--#
-- source: t/partition_innodb.test:864
insert into t3 values (120,300);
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
-- source: t/partition_innodb.test:890
INSERT INTO t5 VALUES (1,20000);
--#
-- source: t/partition_innodb.test:906
INSERT INTO t6 VALUES (9585,5);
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
-- source: t/partition_innodb.test:1019
SELECT COUNT(*) FROM INFORMATION_SCHEMA.TABLES WHERE
CREATE_TIME IS NOT NULL AND TABLE_NAME='t1';
--#
-- source: t/partition_innodb.test:1028
SELECT COUNT(*) FROM INFORMATION_SCHEMA.TABLES WHERE
CREATE_TIME IS NOT NULL AND UPDATE_TIME IS NOT NULL
AND TABLE_NAME='t1' OR FALSE;
--#
-- source: t/partition_innodb.test:1093
ALTER TABLE t1 ADD extracol VARCHAR(32) NULL;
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
-- source: t/partition_innodb.test:1457
SELECT * FROM t1 FORCE INDEX (`PRIMARY`) ORDER BY a, b;
--#
-- source: t/partition_innodb.test:1460
SELECT * FROM t1 FORCE INDEX (`PRIMARY`) ORDER BY a DESC, b;
--#
-- source: t/partition_innodb.test:1464
SELECT * FROM t1 FORCE INDEX (`PRIMARY`) ORDER BY a, b DESC;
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
-- source: t/partition_innodb_plugin.test:44
CREATE TABLE t1 (id INT NOT NULL
PRIMARY KEY,
user_num CHAR(10)
) ENGINE = InnoDB
KEY_BLOCK_SIZE=4
PARTITION BY HASH(id) PARTITIONS 1;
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
-- source: t/partition_innodb_plugin.test:141
UPDATE `t``\""e` SET a = 4 WHERE a = 22;
--#
-- source: t/partition_innodb_plugin.test:163
DROP TABLE `t``\""e`;
--#
-- source: t/partition_innodb_semi_consistent.test:25
select * from t1 where a=3 lock in share mode;
--#
-- source: t/partition_innodb_semi_consistent.test:31
update t1 set a=10 where a=5;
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
-- source: t/partition_innodb_tablespace.test:76
INSERT INTO t1 VALUES (1, "red");
--#
-- source: t/partition_innodb_tablespace.test:77
INSERT INTO t1 VALUES (2, "green");
--#
-- source: t/partition_innodb_tablespace.test:78
INSERT INTO t1 VALUES (3, "blue");
--#
-- source: t/partition_list.test:40
ALTER TABLE t1 ADD PARTITION
(PARTITION p2 VALUES IN ((71),(72),(73),(74),(75),(76),(77),(78),(79),(80),
                         (81),(82),(83),(84),(85),(86),(87),(88),(89),(90)));
--#
-- source: t/partition_list.test:79
ALTER TABLE t1 ADD PARTITION
(PARTITION p3_a VALUES IN ((1 + 1 + 1), "a0"));
--#
-- source: t/partition_list.test:94
ALTER TABLE t1 ADD PARTITION
(PARTITION part_2 VALUES IN ((21 ,22, 23, 24, 25, 26, 27, 28, 29, 30,
                              31 ,32, 33, 34, 35, 36, 37, 38, 39, 40),
                             (41 ,42, 43, 44, 45, 46, 47, 48, 49, 50,
                              51 ,52, 53, 54, 55, 56, 57, 58, 59, 60)));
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
-- source: t/partition_locking.test:1414
CREATE VIEW v1_all AS SELECT a, b FROM t1;
--#
-- source: t/partition_locking.test:1422
SELECT TABLE_NAME, CHECK_OPTION, IS_UPDATABLE, VIEW_DEFINITION
FROM INFORMATION_SCHEMA.VIEWS
WHERE TABLE_SCHEMA = 'test' AND TABLE_NAME LIKE 'v1_%';
--#
-- source: t/partition_locking.test:1428
INSERT INTO v1_all VALUES (23, "Insert in v1_all");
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
-- source: t/partition_locking.test:1463
INSERT INTO v1_25_check VALUES (31, "Insert in v1_25_check");
--#
-- source: t/partition_locking.test:1472
INSERT INTO v1_25_check VALUES (30, "Insert in v1_25_check fail");
--#
-- source: t/partition_locking.test:1480
INSERT IGNORE INTO v1_25_check VALUES (30, "Insert ignore in v1_25_check");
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
-- source: t/partition_locking_ps_protocol.test:17
CREATE TABLE t1 (a int PRIMARY KEY, b varchar(128), KEY(b))
ENGINE = InnoDB
PARTITION BY HASH(a) PARTITIONS 13;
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
-- source: t/partition_mgm.test:70
CREATE TABLE t1 (f_date DATE, f_varchar VARCHAR(30))
PARTITION BY HASH(YEAR(f_date)) PARTITIONS 2;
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
-- source: t/partition_mgm_err.test:78
CREATE TABLE t1 (a int)
PARTITION BY KEY (a)
PARTITIONS 2;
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
-- source: t/partition_not_supported.test:91
CREATE TABLE t1 (i INTEGER NOT NULL)
  ENGINE InnoDB;
--#
-- source: t/partition_not_supported.test:96
PARTITION BY HASH (i) PARTITIONS 2;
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
-- source: t/partition_pruning.test:1116
insert into t7 values (10),(30),(50);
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
-- source: t/partition_pruning.test:1249
insert into t8 values ('1985-05-05'),('1995-05-05');
--#
-- source: t/partition_pruning.test:1253
explain select * from t8 where a < '1980-02-02';
--#
-- source: t/partition_pruning.test:1265
insert into t9 values ('2005-05-05'), ('2005-04-04');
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
-- source: t/partition_pruning.test:1800
SELECT * FROM INFORMATION_SCHEMA.OPTIMIZER_TRACE;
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
-- source: t/partition_pruning.test:2536
EXPLAIN INSERT INTO t1 (f1,f2,f3) VALUES (now(),10001,'2000-11-31');
--#
-- source: t/partition_pruning.test:2551
EXPLAIN INSERT INTO t1(a,b) VALUES (@a,@b);
--#
-- source: t/partition_pruning.test:2552
EXPLAIN INSERT INTO t1 VALUES (@a, 1), (@b, 2);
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
-- source: t/partition_rename_longfilename.test:37
SELECT * FROM `t2_............................end`;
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
-- source: t/partition_sync.test:63
SELECT * FROM tbl_with_partitions;
--#
-- source: t/partition_sync.test:87
DROP TABLE tbl_with_partitions;
--#
-- source: t/partition_truncate.test:5
drop table if exists t1, t2, t3, t4;
--#
-- source: t/partition_truncate.test:26
insert into t1 values (1), (3), (8);
--#
-- source: t/partition_utf8.test:36
insert into t1 values ('czz'),('chi'),('ci'),('cg');
--#
-- source: t/partition_utf8.test:37
select * from t1 where a between 'cg' AND 'ci';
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
-- source: t/persisted_variables.test:247
SELECT @@global.persisted_globals_load;
--#
-- source: t/persisted_variables.test:278
SELECT @@global.foreign_key_checks;
--#
-- source: t/persisted_variables.test:297
SELECT @@global.flush_time;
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
-- source: t/persisted_variables.test:435
SELECT @@global.test_component.str_sys_var;
--#
-- source: t/persisted_variables_bugs.test:29
CREATE TABLE T( i int);
--#
-- source: t/persisted_variables_bugs.test:36
INSERT INTO T values (9);
--#
-- source: t/persisted_variables_bugs.test:53
SELECT @@max_binlog_cache_size;
--#
-- source: t/persisted_variables_bugs.test:55
SELECT * FROM performance_schema.persisted_variables WHERE
  VARIABLE_NAME= 'max_binlog_cache_size';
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
-- source: t/persisted_variables_bugs.test:229
CREATE TABLE t(a CHAR (1))ENGINE=InnoDB;
--#
-- source: t/persisted_variables_bugs.test:233
SELECT JSON_OBJECTAGG(id,x) FROM t;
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
-- source: t/persisted_variables_bugs.test:460
SELECT * FROM performance_schema.persisted_variables
  WHERE variable_name='replica_exec_mode';
--#
-- source: t/persisted_variables_bugs.test:472
SELECT VARIABLE_NAME, VARIABLE_SOURCE FROM performance_schema.variables_info
  WHERE variable_name LIKE 'skip_%_start' ORDER BY 1;
--#
-- source: t/persisted_variables_bugs.test:611
SELECT @@global.net_buffer_length;
--#
-- source: t/persisted_variables_bugs.test:681
SELECT VARIABLE_VALUE FROM performance_schema.persisted_variables;
--#
-- source: t/persisted_variables_bugs_debug.test:33
SELECT @@max_connections, @@max_heap_table_size, @@replica_net_timeout;
--#
-- source: t/persisted_variables_extended.test:27
SET @@persist.@@replica_compressed_protocol=1;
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
-- source: t/persisted_variables_extended.test:357
SELECT VARIABLE_NAME, SET_USER, SET_HOST, SET_TIME from
performance_schema.variables_info where variable_name='max_connections' or
variable_name='autocommit';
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
-- source: t/persisted_variables_extended.test:575
SELECT 'END OF TEST';
--#
-- source: t/persisted_variables_for_component.test:19
SELECT @@global.validate_password.policy, @@global.validate_password.length;
--#
-- source: t/persisted_variables_for_component.test:35
SELECT @@global.validate_password.policy;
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
-- source: t/persisted_variables_for_plugin.test:104
SELECT @@GLOBAL.validate_password_length;
--#
-- source: t/persisted_variables_replication.test:24
SELECT * FROM performance_schema.persisted_variables WHERE
  VARIABLE_NAME IN ('enforce_gtid_consistency', 'gtid_mode');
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
-- source: t/plugin.test:117
select @@session.sql_mode into @old_sql_mode;
--#
-- source: t/plugin.test:122
select @@global.example_ulong_var;
--#
-- source: t/plugin.test:154
SELECT @@GLOBAL.example_double_var;
--#
-- source: t/plugin.test:175
SELECT @@SESSION.example_double_thdvar;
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
-- source: t/plugin.test:303
SELECT * FROM performance_schema.global_status WHERE variable_name LIKE 'example_func_example' ORDER BY variable_name;
--#
-- source: t/plugin.test:307
SELECT @@GLOBAL.example_signed_int_var;
--#
-- source: t/plugin.test:332
SELECT @@SESSION.example_signed_int_thdvar;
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
-- source: t/plugin.test:385
SELECT @@SESSION.example_signed_long_thdvar;
--#
-- source: t/plugin.test:388
SELECT @@SESSION.example_signed_long_thdvar IN (-2147483648, -9223372036854775808);
--#
-- source: t/plugin.test:400
SELECT @@SESSION.example_signed_long_thdvar IN (2147483647, 9223372036854775807);
--#
-- source: t/plugin.test:413
SELECT @@GLOBAL.example_signed_longlong_var;
--#
-- source: t/plugin.test:439
SELECT @@SESSION.example_signed_longlong_thdvar;
--#
-- source: t/plugin_auth.test:24
SELECT plugin,authentication_string FROM mysql.user WHERE User='plug';
--#
-- source: t/plugin_auth.test:35
SELECT * FROM mysql.proxies_priv WHERE user !='root';
--#
-- source: t/plugin_auth.test:42
select USER(),CURRENT_USER();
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
-- source: t/plugin_auth.test:107
SELECT @@global.check_proxy_users;
--#
-- source: t/plugin_auth.test:108
SELECT @@global.sha256_password_proxy_users;
--#
-- source: t/plugin_auth.test:130
GRANT ALL PRIVILEGES,PROXY ON grant_plug_dest TO grant_plug;
--#
-- source: t/plugin_auth.test:134
GRANT ALL SELECT,PROXY ON grant_plug_dest TO grant_plug;
--#
-- source: t/plugin_auth.test:223
SELECT * FROM mysql.proxies_priv WHERE Host = 'test_drop' AND User = 'localhost';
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
-- source: t/plugin_auth.test:272
SELECT USER(),CURRENT_USER(),@@LOCAL.external_user;
--#
-- source: t/plugin_auth.test:275
SELECT @@GLOBAL.external_user;
--#
-- source: t/plugin_auth.test:276
SELECT @@LOCAL.external_user;
--#
-- source: t/plugin_auth.test:293
SELECT argument FROM mysql.general_log WHERE argument LIKE CONCAT('CREATE USER %') AND
                                             command_type NOT LIKE 'Prepare';
--#
-- source: t/plugin_auth.test:318
SELECT user(),current_user(),@@proxy_user;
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
-- source: t/plugin_auth.test:502
SELECT USER(),CURRENT_USER();
--#
-- source: t/plugin_auth.test:581
SELECT USER(), CURRENT_USER, @@PROXY_USER;
--#
-- source: t/plugin_auth_expire.test:9
SELECT password_expired from mysql.user where user='b22551523' and host = 'localhost';
--#
-- source: t/plugin_auth_password_history.test:10
SELECT COUNT(*) FROM mysql.password_history WHERE
  User='pwd_history_plugin' AND Host='localhost';
--#
-- source: t/plugin_auth_password_history.test:28
SELECT COUNT(*) FROM mysql.password_history WHERE
  User='mohit' AND Host='localhost';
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
-- source: t/plugin_auth_qa.test:165
CREATE USER plug IDENTIFIED WITH @auth_name AS 'plug_dest';
--#
-- source: t/plugin_auth_qa.test:169
CREATE USER plug IDENTIFIED WITH test_plugin_server AS @auth_string;
--#
-- source: t/plugin_auth_qa.test:186
CREATE USER plug IDENTIFIED WITH hh''s_test_plugin_server AS 'plug_dest';
--#
-- source: t/plugin_auth_qa_1.test:55
UPDATE mysql.user SET user='plug_user' WHERE user='new_user';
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
-- source: t/plugin_auth_qa_1.test:100
UPDATE mysql.user SET USER='plug_dest' WHERE user='new_dest';
--#
-- source: t/plugin_auth_qa_1.test:123
SELECT @@proxy_user;
--#
-- source: t/plugin_auth_qa_2.test:23
SELECT user,plugin FROM mysql.user WHERE user != 'root';
--#
-- source: t/plugin_auth_qa_2.test:25
SELECT @@external_user;
--#
-- source: t/plugin_auth_sha256.test:14
SELECT user, plugin FROM mysql.user ORDER BY user;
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
-- source: t/plugin_auth_sha256_2.test:4
SELECT user FROM mysql.user ORDER BY user;
--#
-- source: t/plugin_is_dying.test:14
SELECT PLUGIN_NAME, PLUGIN_STATUS, LOAD_OPTION from INFORMATION_SCHEMA.PLUGINS
  WHERE PLUGIN_NAME like 'pfs_example%';
--#
-- source: t/plugin_load.test:3
SELECT @@global.example_enum_var = 'e2';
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
-- source: t/preload.test:66
select count(*) from t1 where b = 'test1';
--#
-- source: t/preload.test:72
select @@preload_buffer_size;
--#
-- source: t/preload.test:94
select count(*) from t2 where b = 'test1';
--#
-- source: t/print_stacktrace.test:9
SELECT CONCAT("Please inspect mysqld server log,",
              " look for print_stacktrace.\n") as Hello;
--#
-- source: t/profiling.test:13
select @@profiling;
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
-- source: t/profiling.test:148
select sum(id) from t1;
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
-- source: t/ps.test:58
select * from t1 where a>3;
--#
-- source: t/ps.test:92
prepare stmt6 from 'select 1; select2';
--#
-- source: t/ps.test:95
prepare stmt6 from 'insert into t1 values (5,"five"); select2';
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
-- source: t/ps.test:115
prepare stmt1 from @nosuchvar;
--#
-- source: t/ps.test:119
prepare stmt1 from @ivar;
--#
-- source: t/ps.test:123
prepare stmt1 from @fvar;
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
-- source: t/ps.test:177
explain SELECT (SELECT SUM(c1 + c12 + 0.0) FROM t2 where (t1.c2 - 0e-3) = t2.c2 GROUP BY t1.c15 LIMIT 1) as scalar_s, exists (select 1.0e+0 from t2 where t2.c3 * 9.0000000000 = t1.c4) as exists_s, c5 * 4 in (select c6 + 0.3e+1 from t2) as in_s, (c7 - 4, c8 - 4) in (select c9 + 4.0, c10 + 40e-1 from t2) as in_row_s FROM t1, (select c25 x, c32 y from t2) tt WHERE x * 1 = c25;
--#
-- source: t/ps.test:187
select m from t1;
--#
-- source: t/ps.test:198
create table t1 (id int(10) unsigned NOT NULL default '0',
                 name varchar(64) NOT NULL default '',
                 PRIMARY KEY  (id), UNIQUE KEY `name` (`name`));
--#
-- source: t/ps.test:201
insert into t1 values (1,'1'),(2,'2'),(3,'3'),(4,'4'),(5,'5'),(6,'6'),(7,'7');
--#
-- source: t/ps.test:205
select name from t1 where id=1 or id=6;
--#
-- source: t/ps.test:212
create table t1 ( a int primary key, b varchar(30)) engine = MYISAM ;
--#
-- source: t/ps.test:227
create table t1(a varchar(2), b varchar(3));
--#
-- source: t/ps.test:293
create table t1 (a varchar(10)) charset=utf8mb3;
--#
-- source: t/ps.test:294
insert into t1 (a) values ('yahoo');
--#
-- source: t/ps.test:309
create table t1 (a bigint(20) not null primary key auto_increment);
--#
-- source: t/ps.test:310
insert into t1 (a) values (null);
--#
-- source: t/ps.test:320
create table t1 (a timestamp not null);
--#
-- source: t/ps.test:344
create table t1 ( a bigint );
--#
-- source: t/ps.test:371
create table t1 (a int, b int) engine = myisam;
--#
-- source: t/ps.test:372
insert into t1 (a, b) values (1,1), (1,2), (2,1), (2,2);
--#
-- source: t/ps.test:392
insert into t1 (a) values (1), (2), (3), (4);
--#
-- source: t/ps.test:420
create table mysqltest1.t1 (a int);
--#
-- source: t/ps.test:421
select * from t1, mysqltest1.t1;
--#
-- source: t/ps.test:427
drop table mysqltest1.t1;
--#
-- source: t/ps.test:430
select '1.1' as a, '1.2' as a UNION SELECT '2.1', '2.2';
--#
-- source: t/ps.test:463
insert into t1 (a) values (1), (2), (3), (4), (5), (6), (7), (8), (9), (10);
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
-- source: t/ps.test:491
select @no_such_var is null, @no_such_var is not null, @no_such_var;
--#
-- source: t/ps.test:494
select @var is null, @var is not null, @var;
--#
-- source: t/ps.test:504
create table t1 (pnum char(3));
--#
-- source: t/ps.test:505
create table t2 (pnum char(3));
--#
-- source: t/ps.test:521
create temporary table if not exists t1 (a1 int);
--#
-- source: t/ps.test:544
create table t1 (a varchar(20));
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
-- source: t/ps.test:631
select t2.id from t2, t1 where (t1.id=1 and t2.t1_id=t1.id);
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
-- source: t/ps.test:737
prepare stmt from "select ??";
--#
-- source: t/ps.test:739
prepare stmt from "select ?FROM t1";
--#
-- source: t/ps.test:741
prepare stmt from "select FROM t1 WHERE?=1";
--#
-- source: t/ps.test:743
prepare stmt from "update t1 set a=a+?WHERE 1";
--#
-- source: t/ps.test:748
select ??;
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
-- source: t/ps.test:837
insert into t1 (a) values (repeat('a', 20));
--#
-- source: t/ps.test:852
create table t1 (col1 integer, col2 integer);
--#
-- source: t/ps.test:853
insert into t1 values(100,100),(101,101),(102,102),(103,103);
--#
-- source: t/ps.test:890
select @@max_prepared_stmt_count;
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
-- source: t/ps.test:1080
CREATE TABLE t1 (i INT, INDEX(i));
--#
-- source: t/ps.test:1188
drop table mysqltest.t1;
--#
-- source: t/ps.test:1189
drop table mysqltest.t2;
--#
-- source: t/ps.test:1228
INSERT INTO t1 VALUES (2), (3), (1);
--#
-- source: t/ps.test:1243
create table t1 (a int, b tinyint);
--#
-- source: t/ps.test:1270
create table t1 (a char(3) not null, b char(3) not null,
                 c char(3) not null, primary key  (a, b, c));
--#
-- source: t/ps.test:1357
select * from t1 limit 0, 1;
--#
-- source: t/ps.test:1360
select * from t1 limit 3, 2;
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
-- source: t/ps.test:1387
DROP VIEW b12651_V1;
--#
-- source: t/ps.test:1388
DROP TABLE b12651_T1, b12651_T2;
--#
-- source: t/ps.test:1412
insert into t1 (a,b) values (2,8),(1,9),(3,7);
--#
-- source: t/ps.test:1424
select * from t1 order by 1;
--#
-- source: t/ps.test:1434
select * from t1 order by 1+1;
--#
-- source: t/ps.test:1533
select * from mysqltest_long_database_name_to_thrash_heap.t1;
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
-- source: t/ps.test:1675
PREPARE stmt FROM "CREATE PROCEDURE p1()";
--#
-- source: t/ps.test:1689
INSERT INTO t2 VALUES (NULL);
--#
-- source: t/ps.test:1691
SELECT a FROM t1 WHERE (SELECT b FROM t2) IS NULL;
--#
-- source: t/ps.test:1710
create table t1 (s1 char(20));
--#
-- source: t/ps.test:1742
create table t1 (i int primary key auto_increment) comment='comment for table t1';
--#
-- source: t/ps.test:1743
create table t2 (i int, j int, k int);
--#
-- source: t/ps.test:1773
create table t1 (id int primary key auto_increment, value varchar(10));
--#
-- source: t/ps.test:1774
insert into t1 (id, value) values (1, 'FIRST'), (2, 'SECOND'), (3, 'THIRD');
--#
-- source: t/ps.test:1800
create table t1 (a bigint unsigned, b bigint(20) unsigned);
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
-- source: t/ps.test:1914
create temporary table t1 (a int, b int);
--#
-- source: t/ps.test:1936
select @arg;
--#
-- source: t/ps.test:1952
create table t1(b int);
--#
-- source: t/ps.test:1954
create view v1 AS select 1 as a from t1 where b;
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
-- source: t/ps.test:1978
INSERT INTO t1 VALUES(0), (1);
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
-- source: t/ps_11bugs.test:20
CREATE TABLE t1(session_id  char(9) NOT NULL);
--#
-- source: t/ps_11bugs.test:21
INSERT INTO t1 VALUES ("abc");
--#
-- source: t/ps_11bugs.test:63
create table t1 (
  c_01 char(6), c_02 integer, c_03 real, c_04 int(3), c_05 varchar(20),
  c_06 date,    c_07 char(1), c_08 real, c_09 int(11), c_10 time,
  c_11 char(6), c_12 integer, c_13 real, c_14 int(3), c_15 varchar(20),
  c_16 date,    c_17 char(1), c_18 real, c_19 int(11), c_20 text);
--#
-- source: t/ps_11bugs.test:102
create table t1(
   cola varchar(50) not null,
   colb varchar(8) not null,
   colc varchar(12) not null,
   cold varchar(2) not null,
   primary key (cola, colb, cold));
--#
-- source: t/ps_11bugs.test:109
create table t2(
   cola varchar(50) not null,
   colb varchar(8) not null,
   colc varchar(2) not null,
   cold float,
   primary key (cold));
--#
-- source: t/ps_11bugs.test:116
insert into t1 values ('aaaa', 'yyyy', 'yyyy-dd-mm', 'R');
--#
-- source: t/ps_11bugs.test:118
insert into t2 values ('aaaa', 'yyyy', 'R', 203), ('bbbb', 'zzzz', 'C', 201);
--#
-- source: t/ps_11bugs.test:139
explain select * from t1 where 3 in (select (1+1) union select 1);
--#
-- source: t/ps_11bugs.test:141
select * from t1 where 3 in (select (1+1) union select 1);
--#
-- source: t/ps_11bugs.test:151
create table t1 (a int, b varchar(4));
--#
-- source: t/ps_11bugs.test:152
create table t2 (a int, b varchar(4), primary key(a));
--#
-- source: t/ps_11bugs.test:192
INSERT INTO t2 VALUES (400000), (400001);
--#
-- source: t/ps_11bugs.test:198
CREATE FUNCTION p1(i INT) RETURNS INT
BEGIN
  SET @@sort_buffer_size= i;
  RETURN i + 1;
END|

DELIMITER ;|

SELECT * FROM t2 WHERE a = @@sort_buffer_size AND p1(@@sort_buffer_size + 1) > a - 1;

DROP TABLE t2;
DROP FUNCTION p1;


SELECT CONCAT(@@sort_buffer_size);
SELECT LEFT("12345", @@ft_boolean_syntax);

SET @@sort_buffer_size=DEFAULT;

--echo End of 5.0 tests.

--echo 
--echo 
--echo 

CREATE USER test_user1@'localhost';


PREPARE stmt FROM "SET PASSWORD FOR test_user1@'localhost' = 'SoSecret'";
EXECUTE stmt;
DEALLOCATE PREPARE stmt;


--error ER_PARSE_ERROR
SET PASSWORD FOR @'localhost' = 'SoSecret';
--error ER_PARSE_ERROR
PREPARE stmt FROM "SET PASSWORD FOR @'localhost' = 'SoSecret'";


--error ER_PARSE_ERROR
SET PASSWORD FOR test_user1@'localhost' = NULL;
--error ER_PARSE_ERROR
PREPARE stmt FROM "SET PASSWORD FOR test_user1@'localhost' = NULL";


PREPARE stmt FROM "SET PASSWORD FOR test_user2@'localhost' = 'SoSecret'";
--error ER_PASSWORD_NO_MATCH
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

DROP USER test_user1@'localhost';

--echo 
--echo 
--echo 
--echo 

create table t6(a decimal(3,2));
prepare s from 'select a<cast(? as signed) from t6';
insert into t6 values(6.2);
set @a=8;
execute s using @a;
set @a=5;
execute s using @a;
drop table t6;

--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 

SET SESSION TRANSACTION ISOLATION LEVEL SERIALIZABLE;
PREPARE stmt FROM "SELECT * FROM mysql.user LIMIT 0";
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

PREPARE stmt FROM "CREATE TABLE t1 AS SELECT * FROM mysql.user LIMIT 0";
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

PREPARE stmt FROM "INSERT INTO t1 SELECT * FROM mysql.user LIMIT 1";
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

PREPARE stmt FROM "UPDATE t1 SET user='mno'
                   WHERE EXISTS (SELECT * FROM mysql.user LIMIT 1)";
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

PREPARE stmt FROM "DELETE FROM t1
                   WHERE EXISTS (SELECT * FROM mysql.user LIMIT 1)";
EXECUTE stmt;
DEALLOCATE PREPARE stmt;
DROP TABLE t1;
SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;

--echo 
--echo 
PREPARE stmt FROM "SELECT * FROM mysql.user LIMIT 0 LOCK IN SHARE MODE";
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

--echo End of 8.0 tests.
--#
-- source: t/ps_1general.test:21
drop table if exists t5, t6, t7, t8;
--#
-- source: t/ps_1general.test:32
select '------ basic tests ------' as test_sequence ;
--#
-- source: t/ps_1general.test:68
select * from t1 where a = @var ;
--#
-- source: t/ps_1general.test:83
prepare ;
--#
-- source: t/ps_1general.test:85
prepare stmt1 ;
--#
-- source: t/ps_1general.test:87
prepare stmt1 from ;
--#
-- source: t/ps_1general.test:89
prepare_garbage stmt1 from ' select 1 ' ;
--#
-- source: t/ps_1general.test:91
prepare stmt1 from_garbage ' select 1 ' ;
--#
-- source: t/ps_1general.test:93
prepare stmt1 from ' select_garbage 1 ' ;
--#
-- source: t/ps_1general.test:95
prepare from ' select 1 ' ;
--#
-- source: t/ps_1general.test:97
prepare stmt1 ' select 1 ' ;
--#
-- source: t/ps_1general.test:99
prepare ? from ' select ? as my_col ' ;
--#
-- source: t/ps_1general.test:110
prepare stmt1 from @arg01;
--#
-- source: t/ps_1general.test:123
drop table if exists not_exist ;
--#
-- source: t/ps_1general.test:132
prepare stmt1 from ' insert into t1 values(? ' ;
--#
-- source: t/ps_1general.test:134
prepare stmt1 from ' select a, b from t1
                     where a=? and where ' ;
--#
-- source: t/ps_1general.test:150
create table t5
(
  a int primary key,
  b char(30),
  c int
);
--#
-- source: t/ps_1general.test:156
insert into t5( a, b, c) values( 1, 'original table', 1);
--#
-- source: t/ps_1general.test:159
drop table t5 ;
--#
-- source: t/ps_1general.test:172
insert into t5( a, b, c) values( 9, 'recreated table', 9);
--#
-- source: t/ps_1general.test:177
create table t5
(
  a int primary key,
  c int,
  b char(30)
);
--#
-- source: t/ps_1general.test:188
create table t5
(
  a int primary key,
  b char(30),
  c int,
  d timestamp default '2008-02-23 09:23:45'
);
--#
-- source: t/ps_1general.test:200
create table t5
(
  a int primary key,
  d timestamp default '2008-02-23 09:23:45',
  b char(30),
  c int
);
--#
-- source: t/ps_1general.test:212
create table t5
(
  a timestamp default '2004-02-29 18:01:59',
  b char(30),
  c int
);
--#
-- source: t/ps_1general.test:218
insert into t5( b, c) values( 'recreated table', 9);
--#
-- source: t/ps_1general.test:223
create table t5
(
  f1 int primary key,
  f2 char(30),
  f3 int
);
--#
-- source: t/ps_1general.test:229
insert into t5( f1, f2, f3) values( 9, 'recreated table', 9);
--#
-- source: t/ps_1general.test:261
create table t5
(
  a int primary key,
  b char(10)
);
--#
-- source: t/ps_1general.test:287
select '------ show and misc tests ------' as test_sequence ;
--#
-- source: t/ps_1general.test:293
create table t2 
(
  a int primary key, b char(10)
);
--#
-- source: t/ps_1general.test:315
create index t2_idx on t2(b);
--#
-- source: t/ps_1general.test:358
drop table if exists t5;
--#
-- source: t/ps_1general.test:391
select @var as 'content of @var is:' ;
--#
-- source: t/ps_1general.test:401
drop table if exists t5 ;
--#
-- source: t/ps_1general.test:403
create table t5 (a int) ;
--#
-- source: t/ps_1general.test:449
drop table t2 ;
--#
-- source: t/ps_1general.test:573
select m from t3;
--#
-- source: t/ps_1general.test:582
drop table if exists new_t2;
--#
-- source: t/ps_1general.test:597
create table t7 (a int) ;
--#
-- source: t/ps_1general.test:606
drop table t6, t8 ;
--#
-- source: t/ps_1general.test:611
select '------ big statement tests ------' as test_sequence ;
--#
-- source: t/ps_1general.test:622
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 ;
--#
-- source: t/ps_1general.test:679
'1234567890123456789012345678901234567890123456789012345678901234567890'
= '1234567890123456789012345678901234567890123456789012345678901234567890' AND
'1234567890123456789012345678901234567890123456789012345678901234567890'
= '1234567890123456789012345678901234567890123456789012345678901234567890' AND
'1234567890123456789012345678901234567890123456789012345678901234567890'
= '1234567890123456789012345678901234567890123456789012345678901234567890' AND
'1234567890123456789012345678901234567890123456789012345678901234567890'
= '1234567890123456789012345678901234567890123456789012345678901234567890' AND
'1234567890123456789012345678901234567890123456789012345678901234567890'
= '1234567890123456789012345678901234567890123456789012345678901234567890' AND
'1234567890123456789012345678901234567890123456789012345678901234567890'
= '1234567890123456789012345678901234567890123456789012345678901234567890' AND
'1234567890123456789012345678901234567890123456789012345678901234567890'
= '1234567890123456789012345678901234567890123456789012345678901234567890' AND
'1234567890123456789012345678901234567890123456789012345678901234567890'
= '1234567890123456789012345678901234567890123456789012345678901234567890' AND
'1234567890123456789012345678901234567890123456789012345678901234567890'
= '1234567890123456789012345678901234567890123456789012345678901234567890' ;
--#
-- source: t/ps_1general.test:757
select 'ABC' as my_const_col FROM t1 WHERE
@arg00=@arg00 and @arg00=@arg00 and @arg00=@arg00 and @arg00=@arg00 and
@arg00=@arg00 and @arg00=@arg00 and @arg00=@arg00 and @arg00=@arg00 and
@arg00=@arg00 and @arg00=@arg00 and @arg00=@arg00 and @arg00=@arg00 and
@arg00=@arg00 and @arg00=@arg00 and @arg00=@arg00 and @arg00=@arg00 and
@arg00=@arg00 and @arg00=@arg00 and @arg00=@arg00 and @arg00=@arg00 and
@arg00=@arg00 and @arg00=@arg00 and @arg00=@arg00 and @arg00=@arg00 and
@arg00=@arg00 ;
--#
-- source: t/ps_1general.test:807
select @string as "" ;
--#
-- source: t/ps_1general.test:835
drop table t1, t5, t9;
--#
-- source: t/ps_2myisam.test:31
drop table if exists t2 ;
--#
-- source: t/ps_2myisam.test:35
insert into t2 values ('Gravedigger'), ('Greed'),('Hollow Dogs') ;
--#
-- source: t/ps_2myisam.test:36
commit ;
--#
-- source: t/ps_2myisam.test:51
drop table t1, t9;
--#
-- source: t/ps_4heap.test:22
drop table if exists t1, t9 ;
--#
-- source: t/ps_4heap.test:31
drop table if exists t9;
--#
-- source: t/ps_5merge.test:18
drop table if exists t1, t1_1, t1_2,
     t9, t9_1, t9_2;
--#
-- source: t/ps_5merge.test:57
drop table t1, t9 ;
--#
-- source: t/ps_5merge.test:87
drop table t1, t1_1, t1_2, 
           t9_1, t9_2, t9;
--#
-- source: t/ps_ddl1.test:31
drop view if exists t1;
--#
-- source: t/ps_ddl1.test:275
create procedure p1()
begin
  drop temporary table t1;
end|
create function f1() returns int
begin
  call p1();
  return 1;
end|
delimiter ;|

prepare stmt from "select f1() as my_column, a from t1";
--error ER_CANT_REOPEN_TABLE
execute stmt;
call p_verify_reprepare_count(0);
select * from t1;

prepare stmt from "select a, f1() as my_column from t1";
--error ER_CANT_REOPEN_TABLE
execute stmt;
call p_verify_reprepare_count(0);
select * from t1;

prepare stmt from "select f1() as my_column, count(*) from t1";
--error ER_CANT_REOPEN_TABLE
execute stmt;
call p_verify_reprepare_count(0);
select * from t1;

prepare stmt from "select count(*), f1() as my_column from t1";
--error ER_CANT_REOPEN_TABLE
execute stmt;
call p_verify_reprepare_count(0);
select * from t1;


--echo 
prepare stmt from "select 1 as my_column from (select 1) as t2
                   where exists (select f1() from t1)";
execute stmt;
call p_verify_reprepare_count(0);
execute stmt;
call p_verify_reprepare_count(0);
select * from t1;

--echo 
prepare stmt from "select f1()";
execute stmt;
call p_verify_reprepare_count(0);
--error ER_BAD_TABLE_ERROR
execute stmt;
call p_verify_reprepare_count(0);

drop function f1;
drop procedure p1;
deallocate prepare stmt;

--echo 
create temporary table t1 as select 1 as a;
delimiter;
--#
-- source: t/ps_ddl1.test:335
create procedure p1()
begin
  drop temporary table t1;
  create temporary table t1 as select 'abc' as a;
end|
create function f1() returns int
begin
  call p1();
  return 1;
end|
delimiter ;|
prepare stmt from "select count(*), f1() as my_column from t1";
--error ER_CANT_REOPEN_TABLE
execute stmt;
call p_verify_reprepare_count(0);
select * from t1;
deallocate prepare stmt;

prepare stmt from "call p1";
execute stmt;
drop procedure p1;
create schema mysqltest;
delimiter;
--#
-- source: t/ps_ddl1.test:358
create procedure mysqltest.p1()
begin
   drop schema mysqltest;
   create schema mysqltest;
end|
delimiter ;|
--error ER_SP_DOES_NOT_EXIST
execute stmt;
call p_verify_reprepare_count(0);
--error ER_SP_DOES_NOT_EXIST
execute stmt;
call p_verify_reprepare_count(0);
deallocate prepare stmt;
drop schema mysqltest;
drop temporary table t1;




if (0)
{
create temporary table t1 as select 1 as a;
prepare stmt from "select 1 from t1 having count(*) = f1()";
execute stmt;
call p_verify_reprepare_count(0);
deallocate prepare stmt;
drop temporary table t1;
}


--echo 
--echo 
--disable_warnings
drop temporary table if exists t1;
drop table if exists t1, t2;
drop procedure if exists p_verify_reprepare_count;
drop procedure if exists p1;
drop function if exists f1;
drop view if exists t1;
drop schema if exists mysqltest;
--enable_warnings
--#
-- source: t/ps_ddl_myisam.test:5
create procedure p_verify_reprepare_count(expected int)
begin
  declare old_reprepare_count int default @reprepare_count;

  select variable_value from
  performance_schema.session_status where
  variable_name='com_stmt_reprepare'
  into @reprepare_count;

  if old_reprepare_count + expected <> @reprepare_count then
    select concat("Expected: ", expected,
                   ", actual: ", @reprepare_count - old_reprepare_count)
    as "ERROR";
  else
    select '' as "SUCCESS";
  end if;
end|
delimiter ;|
set @reprepare_count= 0;
flush status;


--echo 

create table t1 (a int) engine=MyISAM;

insert into t1 values (1), (2), (3);

prepare stmt from "repair table t1";

execute stmt;

drop table t1;
create table t1 (a1 int, a2 int) engine=myisam;
insert into t1 values (1, 10), (2, 20), (3, 30);

--echo 
execute stmt;

alter table t1 add column b varchar(50) default NULL;
execute stmt;
call p_verify_reprepare_count(0);

alter table t1 drop column b;
execute stmt;
call p_verify_reprepare_count(0);

--echo 

prepare stmt from "analyze table t1";
execute stmt;

drop table t1;
create table t1 (a1 int, a2 int) engine=myisam;
insert into t1 values (1, 10), (2, 20), (3, 30);
--echo 
execute stmt;

alter table t1 add column b varchar(50) default NULL;
execute stmt;

alter table t1 drop column b;
execute stmt;

call p_verify_reprepare_count(0);

--echo 

prepare stmt from "optimize table t1";
execute stmt;

drop table t1;
create table t1 (a1 int, a2 int) engine=myisam;
insert into t1 values (1, 10), (2, 20), (3, 30);

--echo 
execute stmt;

alter table t1 add column b varchar(50) default NULL;
execute stmt;

alter table t1 drop column b;
execute stmt;
call p_verify_reprepare_count(0);

drop table t1;
drop procedure p_verify_reprepare_count;
--#
-- source: t/ps_event.test:6
CREATE TABLE t1(
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  user VARCHAR(288) DEFAULT (CURRENT_USER())
);
--#
-- source: t/ps_event.test:104
CREATE PROCEDURE p1()
BEGIN
   PREPARE stmt FROM 'CREATE EVENT e1 ON SCHEDULE EVERY 10 SECOND STARTS NOW() ENDS NOW() + INTERVAL 21 SECOND ON COMPLETION NOT PRESERVE DO SELECT * FROM  LIMIT 1';
END;
$
DELIMITER ;$

--echo 
--error ER_PARSE_ERROR
CALL p1();

DROP PROCEDURE p1;


--echo 

PREPARE ce FROM 'CREATE EVENT e1 ON SCHEDULE EVERY 1 SECOND DO SELECT 1';
EXECUTE ce;
DROP EVENT IF EXISTS e1;
EXECUTE ce;
DROP EVENT IF EXISTS e1;
DEALLOCATE PREPARE ce;

DELIMITER;
--#
-- source: t/ps_event.test:128
CREATE PROCEDURE event_creator2()
BEGIN
DECLARE CONTINUE HANDLER FOR 1539 SELECT 'Event does not exist' AS 'Error handled:';
DECLARE CONTINUE HANDLER FOR 1537 SELECT 'Event already exists' AS 'Error handled:';

PREPARE ce FROM 'CREATE EVENT e1 ON SCHEDULE EVERY 1 SECOND DO SELECT 1';
PREPARE ae FROM 'ALTER EVENT e1 ON SCHEDULE EVERY 1 SECOND DO SELECT 2';
PREPARE de FROM 'DROP EVENT e1';


EXECUTE ae;

EXECUTE de;

EXECUTE ce;

EXECUTE ce;

EXECUTE ae;

EXECUTE de;

EXECUTE de;

DEALLOCATE PREPARE ce;
DEALLOCATE PREPARE ae;
DEALLOCATE PREPARE de;
END$
DELIMITER ;$

CALL event_creator2();

DROP PROCEDURE event_creator2;

--echo 

SET @event_statement = CONCAT(
       'CREATE EVENT e1 ON SCHEDULE EVERY 1 SECOND STARTS NOW() DO',
       ' BEGIN',
       ' INSERT INTO t2 SELECT * FROM t1;',
       ' END');
PREPARE ps FROM @event_statement;
EXECUTE ps;
--error ER_EVENT_ALREADY_EXISTS
EXECUTE ps;
DROP EVENT e1;

DEALLOCATE PREPARE ps;

--echo 
DELIMITER;
--#
-- source: t/ps_grant.test:8
select '------ grant/revoke/drop affects a parallel session test ------'
  as test_sequence ;
--#
-- source: t/ps_grant.test:60
select a as my_col from t1;
--#
-- source: t/ps_grant.test:69
drop table mysqltest.t9 ;
--#
-- source: t/ps_sys_upgrade.test:35
SELECT ROUTINE_NAME FROM INFORMATION_SCHEMA.ROUTINES WHERE ROUTINE_SCHEMA = 'sys' AND ROUTINE_TYPE = 'PROCEDURE';
--#
-- source: t/ps_sys_upgrade.test:43
SELECT ROUTINE_NAME FROM INFORMATION_SCHEMA.ROUTINES WHERE ROUTINE_SCHEMA = 'sys' AND ROUTINE_TYPE = 'FUNCTION';
--#
-- source: t/ps_sys_upgrade.test:46
DROP VIEW sys.host_summary;
--#
-- source: t/ps_sys_upgrade.test:47
DROP VIEW sys.processlist;
--#
-- source: t/ps_sys_upgrade.test:57
SELECT TABLE_NAME FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA = 'sys' AND TABLE_TYPE = 'VIEW' ORDER BY TABLE_NAME;
--#
-- source: t/ps_sys_upgrade.test:60
DROP TRIGGER sys.sys_config_insert_set_user;
--#
-- source: t/ps_sys_upgrade.test:61
DROP TRIGGER sys.sys_config_update_set_user;
--#
-- source: t/ps_sys_upgrade.test:68
SELECT TRIGGER_NAME FROM INFORMATION_SCHEMA.TRIGGERS WHERE TRIGGER_SCHEMA = 'sys';
--#
-- source: t/ps_sys_upgrade.test:71
DROP TABLE sys.sys_config;
--#
-- source: t/ps_sys_upgrade.test:78
SELECT TABLE_NAME FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA = 'sys' AND TABLE_TYPE = 'BASE TABLE';
--#
-- source: t/ps_sys_upgrade.test:91
CREATE TABLE mysql.db_backup SELECT * FROM mysql.db;
--#
-- source: t/ps_sys_upgrade.test:130
INSERT INTO mysql.db SELECT * FROM mysql.db_backup;
--#
-- source: t/ps_sys_upgrade.test:131
DROP TABLE mysql.db_backup;
--#
-- source: t/ps_type_deduction.test:10
select json_extract(trace,"$.steps[*].statement_parameters") from information_schema.optimizer_trace;
--#
-- source: t/ps_type_deduction.test:328
create table t3 (a mediumblob);
--#
-- source: t/ps_type_deduction.test:331
select length(@a),sha2(@a, 0);
--#
-- source: t/ps_type_deduction.test:339
select length(a), a=@a from t3;
--#
-- source: t/ps_type_deduction.test:343
select length(a), a=@b from t3;
--#
-- source: t/ps_type_deduction.test:347
select length(a), a from t3;
--#
-- source: t/ps_type_deduction.test:357
select length(a), a=@a, a=@b from t3;
--#
-- source: t/ps_type_deduction.test:372
select length(a), a=@b from t4;
--#
-- source: t/ps_type_deduction.test:519
select '18446744073709551615' | 0;
--#
-- source: t/ps_type_deduction.test:609
CREATE TABLE articles (
          title VARCHAR(200),
          body TEXT,
          FULLTEXT (title,body)
        );
--#
-- source: t/ps_type_deduction.test:616
DROP TABLE articles;
--#
-- source: t/ps_type_deduction.test:1233
prepare s from 'select GROUP_CONCAT(DISTINCT ?,? ORDER BY ? SEPARATOR ?)';
--#
-- source: t/ps_type_deduction.test:1635
prepare s from
'SELECT *
     FROM
       JSON_TABLE(
         ?,
         ?
         COLUMNS(
           rowid FOR ORDINALITY,
           ac VARCHAR(100) PATH "$.a" DEFAULT ''999'' ON ERROR DEFAULT ''111'' ON EMPTY,
           aj JSON PATH "$.a" DEFAULT ''{"x": 333}'' ON EMPTY,
           bx INT EXISTS PATH "$.b"
         )
       ) AS tt';
--#
-- source: t/ps_type_deduction.test:3144
CREATE TABLE t1
(i1 TINYINT,
 i2 SMALLINT,
 i3 MEDIUMINT,
 i4 INTEGER,
 i8 BIGINT,
 dc1 DECIMAL(6,0),
 dc2 DECIMAL(16,10)
);
--#
-- source: t/ps_type_deduction.test:3154
INSERT INTO t1 VALUES(1, 1, 1, 1, 1, 1, 1.1111111111);
--#
-- source: t/ps_type_deduction.test:3197
CREATE TABLE t1
(pk INTEGER,
 i1 TINYINT,
 i2 SMALLINT,
 i3 MEDIUMINT,
 i4 INTEGER,
 i8 BIGINT,
 i1u TINYINT UNSIGNED,
 i2u SMALLINT UNSIGNED,
 i3u MEDIUMINT UNSIGNED,
 i4u INTEGER UNSIGNED,
 i8u BIGINT UNSIGNED,
 dc DECIMAL(16,10),
 f4 FLOAT,
 f8 DOUBLE,
 vc VARCHAR(10),
 fc CHAR(10),
 vb VARBINARY(10),
 fb BINARY(10),
 d DATE,
 t TIME(6),
 dt DATETIME(6),
 ts TIMESTAMP(6)
);
--#
-- source: t/ps_type_deduction.test:3605
CREATE TABLE t1 (
  col1 VARCHAR(100) NOT NULL COLLATE latin1_swedish_ci,
  col2 VARCHAR(200) NOT NULL COLLATE utf8mb4_general_ci
);
--#
-- source: t/ps_type_deduction.test:3615
CREATE TABLE t(c VARCHAR(32));
--#
-- source: t/ps_type_deduction.test:3617
INSERT INTO t VALUES('xyz');
--#
-- source: t/ps_w_max_indexes_64.test:29
DROP TABLE t1, t9;
--#
-- source: t/ps_w_max_indexes_64.test:109
DROP TABLE IF EXISTS t1, t1_1, t1_2, t9, t9_1, t9_2;
--#
-- source: t/ps_w_max_indexes_64.test:148
DROP TABLE t1, t9 ;
--#
-- source: t/ps_w_max_indexes_64.test:174
DROP TABLE t1, t1_1, t1_2, t9_1, t9_2, t9;
--#
-- source: t/qualify.test:4
CREATE TABLE t1 (
  a int NOT NULL,
  b int NOT NULL,
  c double NOT NULL
);
--#
-- source: t/qualify.test:9
INSERT INTO t1 VALUES (1,1,5),(1,1,2),(1,2,5),(2,1,4),(2,1,1),(2,2,2),(2,2,3),
(2,3,1),(2,3,1),(3,3,3),(3,3,5),(3,4,5),(4,4,5),(4,4,3),(5,3,1);
--#
-- source: t/qualify_hypergraph.test:228
CREATE TABLE sales (salesperson_id INT, sale_amount DECIMAL(10, 2));
--#
-- source: t/qualify_hypergraph.test:229
INSERT INTO sales (salesperson_id, sale_amount)
VALUES (1, 100.00), (2, 200.00), (1, 150.00),
       (3, 300.00),(2, 120.00), (3, 250.00);
--#
-- source: t/qualify_hypergraph.test:280
DROP TABLE sales;
--#
-- source: t/qualify_hypergraph.test:286
CREATE TABLE t1 (pk INT);
--#
-- source: t/qualify_hypergraph.test:287
CREATE TABLE t2 (pk INT, col_decimal_10_8 DECIMAL(10,8));
--#
-- source: t/qualify_hypergraph.test:306
CREATE TABLE t1 (col_varchar137 VARCHAR(137), col_float FLOAT);
--#
-- source: t/qualify_hypergraph.test:307
CREATE TABLE t2 (pk INT);
--#
-- source: t/qualify_hypergraph.test:321
CREATE TABLE t1 (pk INT, col_float_key FLOAT );
--#
-- source: t/qualify_hypergraph.test:322
CREATE TABLE t2 (col_varchar132 VARCHAR(132), col_timestamp_key TIMESTAMP);
--#
-- source: t/qualify_hypergraph.test:342
CREATE TABLE cc (col_time TIME, col_year YEAR, col_double_key DOUBLE,
                 col_char_255 CHAR(255));
--#
-- source: t/qualify_hypergraph.test:368
CREATE TABLE t(id INT PRIMARY KEY, x INT, b BLOB);
--#
-- source: t/qualify_hypergraph.test:369
INSERT INTO t(id, x) VALUES (1,1),(2,1),(3,1),(4,1),(5,0);
--#
-- source: t/query_attributes.test:13
SELECT mysql_query_attribute_string('a');
--#
-- source: t/query_attributes.test:18
query_attributes a b;
--#
-- source: t/query_attributes.test:22
query_attributes a b c d;
--#
-- source: t/query_attributes.test:23
SELECT mysql_query_attribute_string('a'), mysql_query_attribute_string('c');
--#
-- source: t/query_attributes.test:26
query_attributes 'a' "b c";
--#
-- source: t/query_attributes.test:29
query_attributes '' 'a';
--#
-- source: t/query_attributes.test:30
SELECT mysql_query_attribute_string('');
--#
-- source: t/query_attributes.test:97
query_attributes 'a' 'b c';
--#
-- source: t/query_attributes.test:98
reset_connection;
--#
-- source: t/query_expression-bugs.test:14
CREATE TABLE t1(
  c1 TEXT,
  c2 CHAR(255) DEFAULT NULL
);
--#
-- source: t/query_expression-bugs.test:24
SELECT JSON_PRETTY(JSON_EXTRACT(trace,"$.steps[*].join_execution"))
   FROM information_schema.optimizer_trace;
--#
-- source: t/query_expression-bugs.test:36
SELECT MAX(c1) OVER (ORDER BY c2 ROWS CURRENT ROW) AS col FROM t1
INTERSECT DISTINCT
SELECT c2 = '' OR 447938560 FROM t1;
--#
-- source: t/query_expression-bugs.test:59
SELECT JSON_PRETTY(JSON_EXTRACT(trace,
    '$.steps[*].join_execution.steps[*]."materialize for except"')) AS j
FROM information_schema.OPTIMIZER_TRACE;
--#
-- source: t/query_expression-bugs.test:124
CREATE TABLE c (
  pk int NOT NULL AUTO_INCREMENT,
  col_datetime_key datetime DEFAULT NULL,
  col_varchar_key varchar(1) DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY idx_c_col_datetime_key (col_datetime_key),
  KEY idx_c_col_varchar_key (col_varchar_key)
);
--#
-- source: t/query_expression-bugs.test:133
INSERT INTO c VALUES (1,'2022-10-30 08:18:58','o');
--#
-- source: t/query_expression-bugs.test:135
INSERT INTO c VALUES (3,'2015-09-01 16:34:18','X');
--#
-- source: t/query_expression-bugs.test:136
INSERT INTO c VALUES (4,'2020-08-29 15:09:33','m');
--#
-- source: t/query_expression-bugs.test:137
INSERT INTO c VALUES (5,'2018-07-01 22:36:45','d');
--#
-- source: t/query_expression-bugs.test:138
INSERT INTO c VALUES (6,'2028-02-07 02:02:10','q');
--#
-- source: t/query_expression-bugs.test:139
INSERT INTO c VALUES (7,'2016-02-04 17:29:46','8');
--#
-- source: t/query_expression-bugs.test:140
INSERT INTO c VALUES (8,'2037-07-02 21:02:05','0');
--#
-- source: t/query_expression-bugs.test:142
INSERT INTO c VALUES (10,'1973-07-18 13:38:35','v');
--#
-- source: t/query_expression-bugs.test:146
INSERT INTO c VALUES (14,'1992-10-24 00:44:20','L');
--#
-- source: t/query_expression-bugs.test:147
INSERT INTO c VALUES (15,'1995-05-04 07:35:45','W');
--#
-- source: t/query_expression-bugs.test:149
INSERT INTO c VALUES (17,'1998-02-15 07:48:55','V');
--#
-- source: t/query_expression-bugs.test:151
INSERT INTO c VALUES (19,'1991-03-04 15:36:40','D');
--#
-- source: t/query_expression-bugs.test:152
INSERT INTO c VALUES (20,'1973-06-24 15:12:44','O');
--#
-- source: t/query_expression-bugs.test:154
SELECT pk FROM c WHERE pk IN (SELECT 2 EXCEPT SELECT 4);
--#
-- source: t/query_expression-bugs.test:155
SELECT pk FROM c WHERE pk IN (SELECT 2 EXCEPT SELECT 4) ORDER BY pk;
--#
-- source: t/query_expression-bugs.test:157
DROP TABLE c;
--#
-- source: t/query_expression-bugs.test:163
INSERT INTO t VALUES (1), (2), (3), (4), (5);
--#
-- source: t/query_expression-bugs.test:167
(SELECT 2 AS two UNION ALL SELECT 2)
EXCEPT ALL
SELECT 2;
--#
-- source: t/query_expression-bugs.test:175
SELECT i FROM t WHERE i IN ( (SELECT 2 UNION ALL SELECT 2)
                             EXCEPT ALL
                             SELECT 2 );
--#
-- source: t/query_expression-bugs.test:202
CREATE TABLE t1 (c1 INT, c2 TIME);
--#
-- source: t/query_expression-bugs.test:204
INSERT INTO t1 VALUES (4,'09:29:08'), (NULL,'19:11:10'), (2,'11:57:26'),
                      (6,'00:39:46'), (6,'03:28:15'),    (8,'06:44:18'),
                      (2,'14:36:39'), (6,'18:42:45'),    (8,'02:57:29'),
                      (3,'16:46:13');
--#
-- source: t/query_expression-bugs.test:208
CREATE VIEW view_t1 AS SELECT * FROM t1;
--#
-- source: t/query_expression-bugs.test:212
SELECT SUBSTRING(t.rep, 1, 4) AS sub, LENGTH(t.rep) AS len
FROM
( SELECT REPEAT(c1, c2) AS rep FROM view_t1
  EXCEPT DISTINCT
  SELECT DISTINCT RANK() OVER () FROM t1 ) AS t
ORDER BY len;
--#
-- source: t/query_expression-bugs.test:219
DROP VIEW view_t1;
--#
-- source: t/query_expression-bugs.test:225
CREATE TABLE t(pka INT NOT NULL AUTO_INCREMENT, a1 INT, a2 INT, PRIMARY KEY(pka));
--#
-- source: t/query_expression-bugs.test:226
INSERT INTO t(a1,a2) VALUES (1,3), (2,5), (3,7), (4,8), (5,9), (6,10), (7,11);
--#
-- source: t/query_expression-bugs.test:227
INSERT INTO t(a1,a2) SELECT a1,a2 FROM t;
--#
-- source: t/query_expression-bugs.test:230
SELECT * FROM ( (SELECT a1,a2 FROM t ORDER BY a1,a2 ASC)
                ORDER BY a2/a1 DESC LIMIT 7 ) AS derived;
--#
-- source: t/query_expression-bugs.test:248
CREATE TABLE t(i int, b LONGTEXT);
--#
-- source: t/query_expression-bugs.test:249
INSERT INTO t VALUES (0, REPEAT('x', 120000)),
                      
                     (0, REPEAT('y', @@set_operations_buffer_size)),
                     (0, REPEAT('z', 12000));
--#
-- source: t/query_expression-bugs.test:259
SELECT LENGTH(b) FROM (SELECT * FROM t INTERSECT SELECT * FROM t) derived;
--#
-- source: t/query_expression-bugs.test:264
SELECT JSON_PRETTY(JSON_EXTRACT(
  trace,
  '$.steps[*].join_execution.steps[*]."materialize for intersect"')) AS info
FROM information_schema.OPTIMIZER_TRACE AS t;
--#
-- source: t/query_expression-bugs.test:270
INSERT INTO t VALUES (0, REPEAT('x', 12000)),
                      
                     (0, REPEAT('x', 140000)),
                     (0, REPEAT('z', 120000));
--#
-- source: t/query_expression-bugs.test:291
SELECT 'a' AS f1, 'b' AS f2, 'c' AS f3
UNION
SELECT 'a' AS f1 , NULL AS f2, 'c' AS f3
ORDER BY f2, f3;
--#
-- source: t/query_expression-bugs.test:306
INSERT INTO t1 SELECT CONCAT('1', c1), c2 FROM t1;
--#
-- source: t/query_expression-bugs.test:307
INSERT INTO t1 SELECT CONCAT('2', c1), c2 FROM t1;
--#
-- source: t/query_expression-bugs.test:308
INSERT INTO t1 SELECT CONCAT('3', c1), c2 FROM t1;
--#
-- source: t/query_expression-bugs.test:309
INSERT INTO t1 SELECT CONCAT('4', c1), c2 FROM t1;
--#
-- source: t/query_expression-bugs.test:390
CREATE TABLE t0(c0 INT) ;
--#
-- source: t/query_expression-bugs.test:391
CREATE TABLE t1(c1 INT PRIMARY KEY) ;
--#
-- source: t/query_expression-bugs.test:393
INSERT INTO t1(c1) VALUES(1);
--#
-- source: t/query_expression-bugs.test:394
SELECT DISTINCT *
FROM t1 LEFT JOIN t0 ON t1.c1 = t0.c0
INTERSECT
SELECT DISTINCT *
FROM t1 RIGHT JOIN t0 ON t1.c1 = t0.c0;
--#
-- source: t/query_expression-bugs.test:402
SELECT c1 FROM t1 INTERSECT SELECT c0 FROM t0;
--#
-- source: t/query_expression-bugs.test:403
SELECT c1 FROM t1 EXCEPT SELECT c0 FROM t0;
--#
-- source: t/query_expression-bugs.test:405
SELECT c1 FROM t1 INTERSECT ALL SELECT c0 FROM t0;
--#
-- source: t/query_expression-bugs.test:406
SELECT c1 FROM t1 EXCEPT ALL SELECT c0 FROM t0;
--#
-- source: t/query_expression-bugs.test:408
SELECT DISTINCT COUNT(*) AS c, SUM(t0.c0) AS s
FROM t1 LEFT JOIN t0 ON t1.c1 = t0.c0
INTERSECT
SELECT DISTINCT 1, t1.c1 FROM t1 LEFT JOIN t0 ON t1.c1 = t0.c0;
--#
-- source: t/query_expression-bugs.test:413
SELECT DISTINCT COUNT(*) AS c, SUM(t0.c0) AS s
FROM t1 LEFT JOIN t0 ON t1.c1 = t0.c0
GROUP BY t1.c1
INTERSECT
SELECT DISTINCT 1, t1.c1 FROM t1 LEFT JOIN t0 ON t1.c1 = t0.c0;
--#
-- source: t/query_expression-bugs.test:419
SELECT DISTINCT SUM(t0.c0) AS s
FROM t1 LEFT JOIN t0 ON t1.c1 = t0.c0
GROUP BY ROLLUP(t1.c1)
INTERSECT
SELECT DISTINCT t1.c1 FROM t1 LEFT JOIN t0 ON t1.c1 = t0.c0;
--#
-- source: t/query_expression-bugs.test:425
SELECT SUM(t0.c0) OVER () AS s
FROM t1 LEFT JOIN t0 ON t1.c1 = t0.c0
INTERSECT
SELECT DISTINCT t1.c1 FROM t1 LEFT JOIN t0 ON t1.c1 = t0.c0;
--#
-- source: t/query_expression-bugs.test:440
SELECT null AS c1, null AS c2 INTERSECT SELECT 2,2;
--#
-- source: t/query_expression-bugs.test:441
SELECT c0 FROM t0 INTERSECT SELECT c1 FROM t1;
--#
-- source: t/query_expression-bugs.test:452
INSERT INTO t0 VALUES (NULL), (1), (1);
--#
-- source: t/query_expression-bugs.test:454
SELECT c0 FROM t0 INTERSECT ALL SELECT c1 FROM t1;
--#
-- source: t/query_expression-bugs.test:457
SELECT c0 FROM t0 EXCEPT SELECT c1 FROM t1;
--#
-- source: t/query_expression-bugs.test:458
SELECT c0 FROM t0 EXCEPT ALL SELECT c1 FROM t1;
--#
-- source: t/query_expression-bugs.test:476
INSERT INTO t0(c0) VALUES(NULL), (NULL), (3), (5);
--#
-- source: t/query_expression-bugs.test:477
INSERT INTO t1(c1) VALUES(1), (3), (4);
--#
-- source: t/query_expression-bugs.test:479
SELECT AVG(c0), c0 FROM t0 GROUP BY c0
INTERSECT
SELECT c1, c1 FROM t1;
--#
-- source: t/query_expression-bugs.test:483
SELECT AVG(c0) OVER (PARTITION BY c0), c0 FROM t0 GROUP BY c0
INTERSECT
SELECT c1, c1 FROM t1;
--#
-- source: t/query_expression-bugs.test:493
SELECT 62 INTERSECT SELECT NULL;
--#
-- source: t/query_expression-bugs.test:494
SELECT 62 EXCEPT SELECT NULL;
--#
-- source: t/query_expression-bugs.test:500
SELECT NULL INTERSECT SELECT 1;
--#
-- source: t/query_expression-bugs.test:501
SELECT 1 INTERSECT SELECT NULL;
--#
-- source: t/query_expression-bugs.test:508
CREATE TABLE t0(c0 FLOAT PRIMARY KEY, c1 FLOAT);
--#
-- source: t/query_expression-bugs.test:509
CREATE TABLE t1(c0 FLOAT, c1 FLOAT);
--#
-- source: t/query_expression-bugs.test:511
INSERT INTO t1(c0) VALUES(NULL);
--#
-- source: t/query_expression-bugs.test:513
SELECT * FROM t0 LEFT JOIN t1 ON t0.c1 > t1.c1
INTERSECT
SELECT * FROM t0 RIGHT JOIN t1 ON t0.c1 > t1.c1;
--#
-- source: t/query_expression-bugs.test:517
SELECT * FROM t0 LEFT JOIN t1 ON t0.c1 > t1.c1;
--#
-- source: t/query_expression-bugs.test:519
SELECT * FROM t0 RIGHT JOIN t1 ON t0.c1 > t1.c1;
--#
-- source: t/query_expression.test:32
CREATE TABLE t(i INT) ENGINE=innodb;
--#
-- source: t/query_expression.test:34
INSERT INTO t
   WITH RECURSIVE cte AS (
      SELECT 0 AS i
      UNION
      SELECT 1 AS i
      UNION
      SELECT i+2 FROM cte
      WHERE i+2 < 1024
   )
   SELECT i FROM cte;
--#
-- source: t/query_expression.test:46
INSERT INTO t select i FROM  t;
--#
-- source: t/query_expression.test:49
SELECT * FROM (SELECT * FROM t INTERSECT SELECT * FROM t) AS derived ORDER BY i LIMIT 2;
--#
-- source: t/range_debug.test:7
CREATE TABLE t(a INT, b INT, c INT, KEY (a), KEY (b));
--#
-- source: t/range_debug.test:8
INSERT INTO t VALUES (1,2,3), (2,3,4), (3,4,5), (4,5,6), (5,6,7);
--#
-- source: t/range_debug.test:13
SELECT * FROM t WHERE a = 1 AND b = 2;
--#
-- source: t/range_debug.test:14
SELECT * FROM t WHERE a = 1 OR b = 2;
--#
-- source: t/range_types.test:8
CREATE TABLE t1 (pk YEAR PRIMARY KEY);
--#
-- source: t/range_types.test:9
INSERT INTO t1 VALUES (2020), (2021), (2022), (2023), (2024);
--#
-- source: t/range_types.test:10
SELECT COUNT(*) FROM t1 WHERE pk > 2025;
--#
-- source: t/range_types.test:11
SELECT pk FROM t1 WHERE pk > 2025;
--#
-- source: t/range_types.test:12
SELECT COUNT(*) FROM t1 WHERE pk < 2030;
--#
-- source: t/range_types.test:13
SELECT pk FROM t1 WHERE pk < 2030;
--#
-- source: t/range_types.test:14
SELECT pk FROM t1 WHERE pk = 2025;
--#
-- source: t/range_types.test:15
SELECT pk FROM t1 WHERE pk = 2022;
--#
-- source: t/range_types.test:16
SELECT pk FROM t1 WHERE pk <> 2022;
--#
-- source: t/range_types.test:17
SELECT pk FROM t1 WHERE pk BETWEEN 2021 AND 2023;
--#
-- source: t/range_types.test:18
SELECT pk FROM t1 WHERE pk IN ('2025', '2026');
--#
-- source: t/range_types.test:19
SELECT pk FROM t1 WHERE pk IN ('2021', '2022');
--#
-- source: t/range_types.test:20
SELECT pk FROM t1 WHERE pk NOT IN ('2025', '2026');
--#
-- source: t/range_types.test:21
SELECT pk FROM t1 WHERE pk NOT IN ('2021', '2022');
--#
-- source: t/range_types.test:26
CREATE TABLE t1 (pk TIME PRIMARY KEY);
--#
-- source: t/range_types.test:31
SELECT COUNT(*) FROM t1 WHERE pk > '02:00:00';
--#
-- source: t/range_types.test:33
SELECT pk FROM t1 WHERE pk > '01:00:01';
--#
-- source: t/range_types.test:35
SELECT COUNT(*) FROM t1 WHERE pk < '03:00:00';
--#
-- source: t/range_types.test:37
SELECT pk FROM t1 WHERE pk < '03:00:00';
--#
-- source: t/range_types.test:39
SELECT pk FROM t1 WHERE pk = '03:00:00';
--#
-- source: t/range_types.test:41
SELECT pk FROM t1 WHERE pk = '01:00:01';
--#
-- source: t/range_types.test:43
SELECT pk FROM t1 WHERE pk <> '01:00:01';
--#
-- source: t/range_types.test:45
SELECT pk FROM t1 WHERE pk BETWEEN '01:00:01' AND '01:01:01';
--#
-- source: t/range_types.test:47
SELECT pk FROM t1 WHERE pk IN ('01:00:01', '01:01:01');
--#
-- source: t/range_types.test:49
SELECT pk FROM t1 WHERE pk IN ('03:00:01', '03:01:01');
--#
-- source: t/range_types.test:51
SELECT pk FROM t1 WHERE pk NOT IN ('01:00:01', '01:01:01');
--#
-- source: t/range_types.test:56
CREATE TABLE t1 (pk DATE PRIMARY KEY);
--#
-- source: t/range_types.test:61
SELECT COUNT(*) FROM t1 WHERE pk > '2022-12-10';
--#
-- source: t/range_types.test:63
SELECT pk FROM t1 WHERE pk > '2022-12-10';
--#
-- source: t/range_types.test:65
SELECT COUNT(*) FROM t1 WHERE pk < '2030-01-01';
--#
-- source: t/range_types.test:67
SELECT pk FROM t1 WHERE pk < '2030-01-01';
--#
-- source: t/range_types.test:69
SELECT pk FROM t1 WHERE pk = '2030-01-01';
--#
-- source: t/range_types.test:71
SELECT pk FROM t1 WHERE pk = '2020-02-27';
--#
-- source: t/range_types.test:73
SELECT pk FROM t1 WHERE pk <> '2020-02-27';
--#
-- source: t/range_types.test:75
SELECT pk FROM t1 WHERE pk BETWEEN '2020-02-27' AND '2021-02-11';
--#
-- source: t/range_types.test:77
SELECT pk FROM t1 WHERE pk IN ('2030-01-30', '2031-02-28');
--#
-- source: t/range_types.test:79
SELECT pk FROM t1 WHERE pk IN ('2020-01-31', '2020-02-27');
--#
-- source: t/range_types.test:81
SELECT pk FROM t1 WHERE pk NOT IN ('2020-01-30', '2020-02-28');
--#
-- source: t/range_types.test:86
CREATE TABLE t1 (pk DATETIME PRIMARY KEY);
--#
-- source: t/range_types.test:92
SELECT COUNT(*) FROM t1 WHERE pk > '2022-01-01 01:00:10';
--#
-- source: t/range_types.test:94
SELECT pk FROM t1 WHERE pk > '2022-01-01 01:00:10';
--#
-- source: t/range_types.test:96
SELECT COUNT(*) FROM t1 WHERE pk < '2022-01-01 01:00:00';
--#
-- source: t/range_types.test:98
SELECT pk FROM t1 WHERE pk < '2022-01-01 01:00:00';
--#
-- source: t/range_types.test:100
SELECT pk FROM t1 WHERE pk = '2022-02-01 01:00:10';
--#
-- source: t/range_types.test:102
SELECT pk FROM t1 WHERE pk = '2022-01-01 00:00:00';
--#
-- source: t/range_types.test:104
SELECT pk FROM t1 WHERE pk <> '2022-01-01 00:00:01';
--#
-- source: t/range_types.test:111
SELECT pk
FROM t1
WHERE pk BETWEEN '2022-01-01 00:00:01' AND '2022-01-01 01:00:00';
--#
-- source: t/range_types.test:119
SELECT pk FROM t1 WHERE pk IN ('2030-01-02 00:00:00', '2031-01-02 00:00:01');
--#
-- source: t/range_types.test:125
SELECT pk FROM t1 WHERE pk IN ('2022-01-01 00:00:00', '2022-01-01 00:00:01');
--#
-- source: t/range_types.test:132
SELECT pk
FROM t1
WHERE pk NOT IN ('2022-01-02 00:00:00', '2022-01-02 00:00:01');
--#
-- source: t/range_types.test:141
SELECT pk
FROM t1
WHERE pk NOT IN ('2022-01-01 00:00:00', '2022-01-01 00:00:01');
--#
-- source: t/range_types.test:149
CREATE TABLE t1 (pk TIMESTAMP PRIMARY KEY);
--#
-- source: t/read_only.test:61
select @@global.read_only;
--#
-- source: t/read_only.test:73
update t1 set a=1 where 1=0;
--#
-- source: t/read_only.test:77
update t1,t2 set t1.a=t2.a+1 where t1.a=t2.a;
--#
-- source: t/read_only.test:81
delete t1,t2 from t1,t2 where t1.a=t2.a;
--#
-- source: t/read_only.test:85
create temporary table t3 (a int);
--#
-- source: t/read_only.test:89
insert into t3 values(1);
--#
-- source: t/read_only.test:95
update t1,t3 set t1.a=t3.a+1 where t1.a=t3.a;
--#
-- source: t/read_only.test:98
update t1,t3 set t3.a=t1.a+1 where t1.a=t3.a;
