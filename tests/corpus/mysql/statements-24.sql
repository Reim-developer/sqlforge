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
-- source: t/type_time.test:44
SELECT CAST(0.2359591234567e+30 AS TIME);
--#
-- source: t/type_time.test:52
select cast('100:55:50' as time) < cast('24:00:00' as time);
--#
-- source: t/type_time.test:53
select cast('100:55:50' as time) < cast('024:00:00' as time);
--#
-- source: t/type_time.test:54
select cast('300:55:50' as time) < cast('240:00:00' as time);
--#
-- source: t/type_time.test:55
select cast('100:55:50' as time) > cast('24:00:00' as time);
--#
-- source: t/type_time.test:56
select cast('100:55:50' as time) > cast('024:00:00' as time);
--#
-- source: t/type_time.test:57
select cast('300:55:50' as time) > cast('240:00:00' as time);
--#
-- source: t/type_time.test:58
create table t1 (f1 time);
--#
-- source: t/type_time.test:59
insert into t1 values ('24:00:00');
--#
-- source: t/type_time.test:60
select cast('24:00:00' as time) = (select f1 from t1);
--#
-- source: t/type_time.test:66
create table t1(f1 time, f2 time);
--#
-- source: t/type_time.test:67
insert into t1 values('20:00:00','150:00:00');
--#
-- source: t/type_time.test:68
select 1 from t1 where cast('100:00:00' as time) between f1 and f2;
--#
-- source: t/type_time.test:74
CREATE TABLE  t1 (
  f2 date NOT NULL,
  f3 int(11) unsigned NOT NULL default '0',
  PRIMARY KEY  (f3, f2)
);
--#
-- source: t/type_time.test:79
insert into t1 values('2007-07-01', 1);
--#
-- source: t/type_time.test:80
insert into t1 values('2007-07-01', 2);
--#
-- source: t/type_time.test:81
insert into t1 values('2007-07-02', 1);
--#
-- source: t/type_time.test:82
insert into t1 values('2007-07-02', 2);
--#
-- source: t/type_time.test:83
SELECT sum(f3) FROM t1 where f2='2007-07-01 00:00:00' group by f2;
--#
-- source: t/type_time.test:91
CREATE TABLE t1 (c TIME);
--#
-- source: t/type_time.test:92
INSERT INTO t1 VALUES ('0:00:00');
--#
-- source: t/type_time.test:93
SELECT CAST(c AS TIME) FROM t1;
--#
-- source: t/type_time.test:101
SET @@timestamp=UNIX_TIMESTAMP('2001-01-01 01:00:00');
--#
-- source: t/type_time.test:103
INSERT INTO t1 VALUES ('23:38:57');
--#
-- source: t/type_time.test:104
SELECT TIMESTAMP(f1,'1') FROM t1;
--#
-- source: t/type_time.test:115
INSERT INTO t1 VALUES ('24:00:00');
--#
-- source: t/type_time.test:116
SELECT      '24:00:00' = (SELECT f1 FROM t1);
--#
-- source: t/type_time.test:117
SELECT CAST('24:00:00' AS TIME) = (SELECT f1 FROM t1);
--#
-- source: t/type_time.test:118
SELECT CAST('-24:00:00' AS TIME) = (SELECT f1 FROM t1);
--#
-- source: t/type_time.test:120
INSERT INTO t1 VALUES ('-24:00:00');
--#
-- source: t/type_time.test:123
SELECT '-24:00:00' = (SELECT f1 FROM t1);
--#
-- source: t/type_time.test:134
INSERT INTO t1 VALUES ('20:00:00'),('19:20:30');
--#
-- source: t/type_time.test:135
SELECT * FROM t1 WHERE a<=>'19:20:30';
--#
-- source: t/type_time.test:137
SELECT * FROM t1 WHERE a<=>192030;
--#
-- source: t/type_time.test:145
INSERT INTO t1 VALUES ('10:10:10.9999994'), ('10:10:10.9999995');
--#
-- source: t/type_time.test:146
INSERT INTO t1 VALUES (101010.9999994), (101010.9999995);
--#
-- source: t/type_time.test:154
INSERT INTO t1 VALUES ('-10:60:59'), ('-10:59:60'), (-106059), (-105960);
--#
-- source: t/type_time.test:163
INSERT INTO t1 VALUES (-106059), (-105960);
--#
-- source: t/type_time.test:164
SELECT CAST(a AS TIME) FROM t1;
--#
-- source: t/type_time.test:170
SELECT TIME('1000009:10:10');
--#
-- source: t/type_time.test:171
SELECT TIME('1000009:10:10.1999999999999');
--#
-- source: t/type_time.test:172
SELECT TIME('10000090:10:10');
--#
-- source: t/type_time.test:173
SELECT TIME('10000090:10:10.1999999999999');
--#
-- source: t/type_time.test:174
SELECT TIME('100000900:10:10');
--#
-- source: t/type_time.test:175
SELECT TIME('100000900:10:10.1999999999999');
--#
-- source: t/type_time.test:176
SELECT TIME('1000009000:10:10');
--#
-- source: t/type_time.test:177
SELECT TIME('1000009000:10:10.1999999999999');
--#
-- source: t/type_time.test:178
SELECT TIME('10000090000:10:10');
--#
-- source: t/type_time.test:179
SELECT TIME('10000090000:10:10.1999999999999');
--#
-- source: t/type_time.test:194
SELECT CAST(CASE WHEN 0 THEN '01:01:01' END AS TIME);
--#
-- source: t/type_time.test:200
SELECT COALESCE(TIME(NULL));
--#
-- source: t/type_time.test:214
INSERT INTO t1 VALUES ('10:10:10');
--#
-- source: t/type_time.test:215
SELECT CAST(COALESCE(a,a) AS SIGNED) FROM t1;
--#
-- source: t/type_time.test:223
SELECT CAST(COALESCE(a,a) AS DECIMAL(23,6)) FROM t1;
--#
-- source: t/type_time.test:229
SELECT CAST(COALESCE(10,20) AS TIME);
--#
-- source: t/type_time.test:234
SELECT CAST(LEAST(DATE(NULL), DATE(NULL)) AS TIME);
--#
-- source: t/type_time.test:239
SELECT CAST(LEAST(111111,222222) AS TIME);
--#
-- source: t/type_time.test:245
SELECT CAST(SUM(0) AS TIME);
--#
-- source: t/type_time.test:246
SELECT CAST(SUM(0 + 0e0) AS TIME);
--#
-- source: t/type_time.test:247
SET timestamp=1322115328;
--#
-- source: t/type_time.test:248
SELECT CAST(UNIX_TIMESTAMP() AS TIME);
--#
-- source: t/type_time.test:254
SELECT TIME(154559.616 + 0e0);
--#
-- source: t/type_time.test:259
SELECT TIME(NAME_CONST('a', 0));
--#
-- source: t/type_time.test:266
SELECT TIME(MIN(a)) FROM t1;
--#
-- source: t/type_time.test:276
SET TIMESTAMP=UNIX_TIMESTAMP('2012-01-31 10:14:35');
--#
-- source: t/type_time.test:278
CREATE TABLE t1 (col_time_key TIME, KEY(col_time_key)) ENGINE=InnoDB;
--#
-- source: t/type_time.test:279
INSERT INTO t1 VALUES ('00:00:00'),('-24:00:00'),('-48:00:00'),('24:00:00'),('48:00:00');
--#
-- source: t/type_time.test:280
CREATE TABLE t2 (col_datetime_key DATETIME, KEY(col_datetime_key)) ENGINE=InnoDB;
--#
-- source: t/type_time.test:383
CREATE TABLE t1 (
  pk INT NOT NULL AUTO_INCREMENT,
  col_int_nokey INT,
  col_int_key INT NOT NULL,
  PRIMARY KEY (pk),
  KEY col_int_key (col_int_key)
) ENGINE=InnoDB;
--#
-- source: t/type_time.test:391
INSERT INTO t1 VALUES (10,1,7), (11,7,0), (12,4,9), (13,7,3),
(14,0,4), (15,2,2), (16,9,5), (17,4,3), (18,0,1), (19,9,3), (20,1,6),
(21,3,7), (22,8,5), (23,8,1), (24,18,204), (25,84,224), (26,6,9),
(27,3,5), (28,6,0), (29,6,3);
--#
-- source: t/type_time.test:396
CREATE TABLE t2 (
  col_int_nokey INT NOT NULL,
  col_datetime_key DATETIME NOT NULL,
  col_varchar_key VARCHAR(1) NOT NULL,
  KEY col_datetime_key (col_datetime_key),
  KEY col_varchar_key (col_varchar_key)
) ENGINE=InnoDB;
--#
-- source: t/type_time.test:404
INSERT INTO t2 VALUES (1,'2001-11-04 19:07:55','k');
--#
-- source: t/type_time.test:406
CREATE TABLE t3 (
  col_time_key TIME,
  KEY col_time_key (col_time_key)
) ENGINE=InnoDB;
--#
-- source: t/type_time.test:411
INSERT INTO t3 VALUES ('21:22:34'), ('10:50:38'), ('00:21:38'),
('04:08:02'), ('16:25:11'), ('10:14:58'), ('19:47:59'), ('11:14:24'),
('00:00:00'), ('00:00:00'), ('15:57:25'), ('07:05:51'), ('19:22:21'),
('03:53:16'), ('09:16:38'), ('15:37:26'), ('00:00:00'), ('05:03:03'),
('02:59:24'), ('00:01:58');
--#
-- source: t/type_time.test:470
prepare stmt from "SELECT TIME'01:01:01' = ?";
--#
-- source: t/type_time.test:500
prepare ps from "SELECT TIME'01:01:01' = ?";
--#
-- source: t/type_time.test:502
set @var = 'e';
--#
-- source: t/type_time.test:503
execute ps using @var;
--#
-- source: t/type_time.test:505
set @var = '';
--#
-- source: t/type_time.test:508
set @var = '23:59:60';
--#
-- source: t/type_time.test:513
CREATE TABLE t1(t TIME);
--#
-- source: t/type_time.test:516
INSERT INTO t1 VALUES ('10-11-12');
--#
-- source: t/type_time.test:518
SET @t = '10-11-12';
--#
-- source: t/type_time.test:519
prepare s from "INSERT INTO t1 VALUES (?)";
--#
-- source: t/type_time.test:530
INSERT INTO t VALUES('2021-10-10 00:00:00.123456+01:00');
--#
-- source: t/type_time.test:531
INSERT INTO dt VALUES('2021-10-10 00:00:00.123456+01:00');
--#
-- source: t/type_time.test:532
INSERT INTO t SELECT * FROM dt;
--#
-- source: t/type_time.test:534
prepare s from "INSERT INTO t VALUES(?)";
--#
-- source: t/type_time.test:536
set @dt='2021-10-10 00:00:00.123456+01:00';
--#
-- source: t/type_time.test:542
DROP TABLE t, dt;
--#
-- source: t/type_time.test:549
CREATE TABLE t(a VARCHAR(100), KEY(a));
--#
-- source: t/type_time.test:550
INSERT INTO t VALUES ('1:2:3'), ('01:02:03');
--#
-- source: t/type_time.test:562
CREATE TABLE t (a VARCHAR(10), b VARCHAR(10));
--#
-- source: t/type_time.test:563
INSERT INTO t VALUES
  ('01:02:03', '01:02:03'),
  ('01:02:03', '1:2:3'),
  ('1:2:3',    '01:02:03'),
  ('1:2:3',    '1:2:3');
--#
-- source: t/type_time.test:582
CREATE TABLE t(a TIME, KEY(a));
--#
-- source: t/type_time.test:583
INSERT INTO t VALUES ('01:02:03');
--#
-- source: t/type_time.test:597
SELECT CAST(70503052756 AS TIME);
--#
-- source: t/type_time.test:598
SELECT CAST(70503052756 AS TIME(6));
--#
-- source: t/type_time.test:599
SELECT CAST(20250101 AS TIME);
--#
-- source: t/type_time.test:600
SELECT CAST(20250101 AS TIME(6));
--#
-- source: t/type_time.test:601
SELECT CAST(70503052756.0 AS TIME);
--#
-- source: t/type_time.test:602
SELECT CAST(70503052756.123456 AS TIME(6));
--#
-- source: t/type_time.test:603
SELECT CAST(20250101.0 AS TIME);
--#
-- source: t/type_time.test:604
SELECT CAST(20250101.123456 AS TIME(6));
--#
-- source: t/type_time.test:605
SELECT CAST(70503052756.0E0 AS TIME);
--#
-- source: t/type_time.test:606
SELECT CAST(70503052756.123456E0 AS TIME(6));
--#
-- source: t/type_time.test:607
SELECT CAST(20250101.0E0 AS TIME);
--#
-- source: t/type_time.test:608
SELECT CAST(20250101.123456E0 AS TIME(6));
--#
-- source: t/type_time.test:615
CREATE TABLE t1(
  id_col INTEGER,
  time_6 TIME(6) DEFAULT '01:01:01.000000',
  time_0 TIME
);
--#
-- source: t/type_time.test:621
INSERT INTO t1(id_col, time_6, time_0) VALUES
(31,'07:59:59.000000', '07:59:59'),
(32,'07:59:59.000000', '07:59:59'),
(51,'00:00:00.000000', '00:00:00'),
(52,'00:00:00.000000', '00:00:00'),
(71,'06:06:06.000000', '06:06:06'),
(72,'06:06:06.000000', '06:06:06');
--#
-- source: t/type_time.test:629
prepare stmt from
"SELECT id_col, time_6, time_0
 FROM t1
 WHERE time_6 IN (?, '06:06:06.000000','00:00:00');";
--#
-- source: t/type_time.test:634
set @time_val='07:59:59';
--#
-- source: t/type_time.test:636
execute stmt USING @time_val;
--#
-- source: t/type_time.test:645
CREATE TABLE t1 (
  id INTEGER NOT NULL,
  tm TIME(6) DEFAULT NULL,
  PRIMARY KEY (id)
);
--#
-- source: t/type_time.test:651
INSERT INTO t1(id) VALUES (1), (2);
--#
-- source: t/type_time.test:652
INSERT INTO t1 VALUES (3, '00:00:00.000000'), (4, '00:00:00.000000');
--#
-- source: t/type_time.test:654
SELECT COUNT(*) FROM t1 WHERE tm IN ('00:00:00.000000', NULL) ORDER BY 1;
--#
-- source: t/type_time.test:655
SELECT COUNT(*) FROM t1 WHERE tm IN ('00:00:00.000000') ORDER BY 1;
--#
-- source: t/type_time.test:656
SELECT COUNT(*) FROM t1 WHERE tm IN ('00:00:00.000000', NULL);
--#
-- source: t/type_time.test:657
SELECT COUNT(*) FROM t1 WHERE tm IN ('00:00:00.000000');
--#
-- source: t/type_time.test:667
INSERT INTO t VALUES ('08:00:00');
--#
-- source: t/type_time.test:669
SELECT * FROM t WHERE a IN ('08:00:00', NULL);
--#
-- source: t/type_time.test:671
SELECT * FROM t WHERE a IN ('08:00:00', '');
--#
-- source: t/type_time.test:673
SELECT * FROM t WHERE a IN ('08:00:00', '07:59:59');
--#
-- source: t/type_time.test:681
CREATE TABLE t1(t TIME PRIMARY KEY);
--#
-- source: t/type_time.test:683
SELECT table1.t
FROM t1 AS table1,
     (WITH RECURSIVE cte1 AS
      (SELECT * FROM t1 WHERE t <> TAN(-1677610521))
      SELECT * FROM cte1
     ) AS table2;
--#
-- source: t/type_time.test:701
SELECT CAST(-0.971042 AS TIME);
--#
-- source: t/type_time.test:707
SELECT CAST('21:07:58' / -1345980785 AS TIME) AS f;
--#
-- source: t/type_time.test:708
SELECT CAST('21:07:58' / -1345980785 AS TIME(6)) AS f;
--#
-- source: t/type_time.test:709
SELECT CAST(9 / '-1317798799' AS TIME) AS f;
--#
-- source: t/type_time.test:710
SELECT CAST(9 / '-1317798799' AS TIME(6)) AS f;
--#
-- source: t/type_time.test:717
CREATE TABLE t(c TIME);
--#
-- source: t/type_timestamp.test:16
CREATE TABLE t1 (a int, t timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP);
--#
-- source: t/type_timestamp.test:17
CREATE TABLE t2 (a int, t datetime);
--#
-- source: t/type_timestamp.test:18
SET TIMESTAMP=1234;
--#
-- source: t/type_timestamp.test:21
insert into t1 values(1,NULL);
--#
-- source: t/type_timestamp.test:23
insert into t1 values(2,"2002-03-03");
--#
-- source: t/type_timestamp.test:27
insert into t1 values(3,NULL);
--#
-- source: t/type_timestamp.test:29
SET TIMESTAMP=1236;
--#
-- source: t/type_timestamp.test:30
insert into t1 (a) values(4);
--#
-- source: t/type_timestamp.test:31
insert into t2 values(5,"2002-03-04"),(6,NULL),(7,"2002-03-05"),(8,"00-00-00");
--#
-- source: t/type_timestamp.test:32
SET TIMESTAMP=1237;
--#
-- source: t/type_timestamp.test:34
SET TIMESTAMP=1238;
--#
-- source: t/type_timestamp.test:35
insert into t1 (a) select a+1 from t2 where a=8;
--#
-- source: t/type_timestamp.test:40
CREATE TABLE t1 (value TEXT NOT NULL, id VARCHAR(32) NOT NULL, stamp timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP, PRIMARY KEY (id));
--#
-- source: t/type_timestamp.test:41
INSERT INTO t1 VALUES ("my value", "myKey","1999-04-02 00:00:00");
--#
-- source: t/type_timestamp.test:42
SELECT stamp FROM t1 WHERE id="myKey";
--#
-- source: t/type_timestamp.test:43
UPDATE t1 SET value="my value" WHERE id="myKey";
--#
-- source: t/type_timestamp.test:45
UPDATE t1 SET id="myKey" WHERE value="my value";
--#
-- source: t/type_timestamp.test:49
create table t1 (a timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP);
--#
-- source: t/type_timestamp.test:51
select date_format(a,"%Y %y"),year(a),year(now()) from t1;
--#
-- source: t/type_timestamp.test:54
create table t1 (ix timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP);
--#
-- source: t/type_timestamp.test:55
insert into t1 values (19991101000000),(19990102030405),(19990630232922),(19990601000000),(19990930232922),(19990531232922),(19990501000000),(19991101000000),(19990501000000);
--#
-- source: t/type_timestamp.test:56
select ix+0 from t1;
--#
-- source: t/type_timestamp.test:58
insert into t1 values ("19991101000000"),("19990102030405"),("19990630232922"),("19990601000000");
--#
-- source: t/type_timestamp.test:62
CREATE TABLE t1 (date date, date_time datetime, time_stamp timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP);
--#
-- source: t/type_timestamp.test:63
INSERT INTO t1 VALUES ("1998-12-31","1998-12-31 23:59:59",19981231235959);
--#
-- source: t/type_timestamp.test:64
INSERT INTO t1 VALUES ("1999-01-01","1999-01-01 00:00:00",19990101000000);
--#
-- source: t/type_timestamp.test:65
INSERT INTO t1 VALUES ("1999-09-09","1999-09-09 23:59:59",19990909235959);
--#
-- source: t/type_timestamp.test:66
INSERT INTO t1 VALUES ("2000-01-01","2000-01-01 00:00:00",20000101000000);
--#
-- source: t/type_timestamp.test:67
INSERT INTO t1 VALUES ("2000-02-28","2000-02-28 00:00:00",20000228000000);
--#
-- source: t/type_timestamp.test:68
INSERT INTO t1 VALUES ("2000-02-29","2000-02-29 00:00:00",20000229000000);
--#
-- source: t/type_timestamp.test:69
INSERT INTO t1 VALUES ("2000-03-01","2000-03-01 00:00:00",20000301000000);
--#
-- source: t/type_timestamp.test:70
INSERT INTO t1 VALUES ("2000-12-31","2000-12-31 23:59:59",20001231235959);
--#
-- source: t/type_timestamp.test:71
INSERT INTO t1 VALUES ("2001-01-01","2001-01-01 00:00:00",20010101000000);
--#
-- source: t/type_timestamp.test:72
INSERT INTO t1 VALUES ("2004-12-31","2004-12-31 23:59:59",20041231235959);
--#
-- source: t/type_timestamp.test:73
INSERT INTO t1 VALUES ("2005-01-01","2005-01-01 00:00:00",20050101000000);
--#
-- source: t/type_timestamp.test:74
INSERT INTO t1 VALUES ("2030-01-01","2030-01-01 00:00:00",20300101000000);
--#
-- source: t/type_timestamp.test:85
insert into t1 values (0),(20030101010160),(20030101016001),(20030101240101),(20030132010101),(20031301010101),(20031200000000),(20030000000000);
--#
-- source: t/type_timestamp.test:88
insert into t1 values ("00000000000000"),("20030101010160"),("20030101016001"),("20030101240101"),("20030132010101"),("20031301010101"),("20031200000000"),("20030000000000");
--#
-- source: t/type_timestamp.test:101
create table t1 (t1 timestamp not null default '2003-01-01 00:00:00', t2 datetime, t3 timestamp NOT NULL DEFAULT '0000-00-00 00:00:00');
--#
-- source: t/type_timestamp.test:102
SET TIMESTAMP=1000000000;
--#
-- source: t/type_timestamp.test:104
SET TIMESTAMP=1000000001;
--#
-- source: t/type_timestamp.test:105
update t1 set t2=now();
--#
-- source: t/type_timestamp.test:106
SET TIMESTAMP=1000000002;
--#
-- source: t/type_timestamp.test:116
create table t1 (t1 timestamp not null default now(), t2 datetime, t3 timestamp NOT NULL DEFAULT '0000-00-00 00:00:00');
--#
-- source: t/type_timestamp.test:119
SET TIMESTAMP=1000000003;
--#
-- source: t/type_timestamp.test:131
create table t1 (t1 timestamp not null default '2003-01-01 00:00:00' on update now(), t2 datetime);
--#
-- source: t/type_timestamp.test:132
SET TIMESTAMP=1000000004;
--#
-- source: t/type_timestamp.test:135
SET TIMESTAMP=1000000005;
--#
-- source: t/type_timestamp.test:147
create table t1 (t1 timestamp not null default now() on update now(), t2 datetime);
--#
-- source: t/type_timestamp.test:148
SET TIMESTAMP=1000000006;
--#
-- source: t/type_timestamp.test:151
SET TIMESTAMP=1000000007;
--#
-- source: t/type_timestamp.test:163
create table t1 (t1 timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP, t2 datetime, t3 timestamp NOT NULL DEFAULT '0000-00-00 00:00:00');
--#
-- source: t/type_timestamp.test:167
SET TIMESTAMP=1000000008;
--#
-- source: t/type_timestamp.test:182
create table t1 (t1 timestamp not null default current_timestamp on update current_timestamp, t2 datetime);
--#
-- source: t/type_timestamp.test:183
SET TIMESTAMP=1000000009;
--#
-- source: t/type_timestamp.test:186
SET TIMESTAMP=1000000010;
--#
-- source: t/type_timestamp.test:188
SET TIMESTAMP=1000000011;
--#
-- source: t/type_timestamp.test:204
insert into t1 values ('2004-04-01 00:00:00', '2004-04-01 00:00:00');
--#
-- source: t/type_timestamp.test:205
SET TIMESTAMP=1000000012;
--#
-- source: t/type_timestamp.test:206
update t1 set t1= '2004-04-02 00:00:00';
--#
-- source: t/type_timestamp.test:209
update t1 as ta, t1 as tb set tb.t1= '2004-04-03 00:00:00';
--#
-- source: t/type_timestamp.test:215
create table t1 (pk int primary key, t1 timestamp not null default current_timestamp on update current_timestamp, bulk int);
--#
-- source: t/type_timestamp.test:216
insert into t1 values (1, '2004-04-01 00:00:00', 10);
--#
-- source: t/type_timestamp.test:217
SET TIMESTAMP=1000000013;
--#
-- source: t/type_timestamp.test:218
replace into t1 set pk = 1, bulk= 20;
--#
-- source: t/type_timestamp.test:222
create table t1 (pk int primary key, t1 timestamp not null default '2003-01-01 00:00:00' on update current_timestamp, bulk int);
--#
-- source: t/type_timestamp.test:224
SET TIMESTAMP=1000000014;
--#
-- source: t/type_timestamp.test:231
SET TIMESTAMP=1000000015;
--#
-- source: t/type_timestamp.test:237
create table t1 (t1 timestamp not null default current_timestamp on update current_timestamp);
--#
-- source: t/type_timestamp.test:238
insert into t1 values ('2004-04-01 00:00:00');
--#
-- source: t/type_timestamp.test:239
SET TIMESTAMP=1000000016;
--#
-- source: t/type_timestamp.test:240
alter table t1 add i int default 10;
--#
-- source: t/type_timestamp.test:250
create table t1 (a timestamp null, b timestamp null);
--#
-- source: t/type_timestamp.test:256
SET TIMESTAMP=1000000017;
--#
-- source: t/type_timestamp.test:262
create table t1 (a timestamp null default current_timestamp on update current_timestamp, b timestamp null);
--#
-- source: t/type_timestamp.test:268
SET TIMESTAMP=1000000018;
--#
-- source: t/type_timestamp.test:277
create table t1 (a timestamp null default null, b timestamp null default '2003-01-01 00:00:00');
--#
-- source: t/type_timestamp.test:291
create table t1 (a bigint, b bigint);
--#
-- source: t/type_timestamp.test:292
insert into t1 values (NULL, NULL), (20030101000000, 20030102000000);
--#
-- source: t/type_timestamp.test:293
set timestamp=1000000019;
--#
-- source: t/type_timestamp.test:294
alter table t1 modify a timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP, modify b timestamp NOT NULL DEFAULT '0000-00-00 00:00:0';
--#
-- source: t/type_timestamp.test:302
create table t1 (a char(2), t timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP);
--#
-- source: t/type_timestamp.test:303
insert into t1 values ('a', '2004-01-01 00:00:00'), ('a', '2004-01-01 01:00:00'),
                      ('b', '2004-02-01 00:00:00');
--#
-- source: t/type_timestamp.test:305
select max(t) from t1 group by a;
--#
-- source: t/type_timestamp.test:311
create table t1 (a int auto_increment primary key, b int, c timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP);
--#
-- source: t/type_timestamp.test:312
insert into t1 (a, b, c) values (1, 0, '2001-01-01 01:01:01'),
  (2, 0, '2002-02-02 02:02:02'), (3, 0, '2003-03-03 03:03:03');
--#
-- source: t/type_timestamp.test:315
update t1 set b = 2, c = c where a = 2;
--#
-- source: t/type_timestamp.test:317
insert into t1 (a) values (4);
--#
-- source: t/type_timestamp.test:319
update t1 set c = '2004-04-04 04:04:04' where a = 4;
--#
-- source: t/type_timestamp.test:321
insert into t1 (a) values (3), (5) on duplicate key update b = 3, c = c;
--#
-- source: t/type_timestamp.test:323
insert into t1 (a, c) values (4, '2004-04-04 00:00:00'),
  (6, '2006-06-06 06:06:06') on duplicate key update b = 4;
--#
-- source: t/type_timestamp.test:340
CREATE TABLE t1 (a TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP, KEY (a));
--#
-- source: t/type_timestamp.test:342
INSERT INTO t1 VALUES ('2000-01-01 00:00:00'), ('2000-01-01 00:00:00'),
                      ('2000-01-01 00:00:01'), ('2000-01-01 00:00:01');
--#
-- source: t/type_timestamp.test:345
SELECT a FROM t1 WHERE a >=  20000101000000;
--#
-- source: t/type_timestamp.test:346
SELECT a FROM t1 WHERE a >= '20000101000000';
--#
-- source: t/type_timestamp.test:354
CREATE TABLE t1 ( a TIMESTAMP, KEY ( a ) );
--#
-- source: t/type_timestamp.test:356
INSERT INTO t1 VALUES( '2010-02-01 09:31:01' );
--#
-- source: t/type_timestamp.test:357
INSERT INTO t1 VALUES( '2010-02-01 09:31:02' );
--#
-- source: t/type_timestamp.test:358
INSERT INTO t1 VALUES( '2010-02-01 09:31:03' );
--#
-- source: t/type_timestamp.test:359
INSERT INTO t1 VALUES( '2010-02-01 09:31:04' );
--#
-- source: t/type_timestamp.test:361
SELECT * FROM t1 WHERE a >= '2010-02-01 09:31:02.0';
--#
-- source: t/type_timestamp.test:362
SELECT * FROM t1 WHERE '2010-02-01 09:31:02.0' <= a;
--#
-- source: t/type_timestamp.test:363
SELECT * FROM t1 WHERE a <= '2010-02-01 09:31:02.0';
--#
-- source: t/type_timestamp.test:364
SELECT * FROM t1 WHERE '2010-02-01 09:31:02.0' >= a;
--#
-- source: t/type_timestamp.test:367
CREATE TABLE t2 ( a TIMESTAMP, KEY ( a ) );
--#
-- source: t/type_timestamp.test:369
INSERT INTO t2 VALUES( '2010-02-01 09:31:01' );
--#
-- source: t/type_timestamp.test:370
INSERT INTO t2 VALUES( '2010-02-01 09:31:02' );
--#
-- source: t/type_timestamp.test:371
INSERT INTO t2 VALUES( '2010-02-01 09:31:03' );
--#
-- source: t/type_timestamp.test:372
INSERT INTO t2 VALUES( '2010-02-01 09:31:04' );
--#
-- source: t/type_timestamp.test:373
INSERT INTO t2 VALUES( '2010-02-01 09:31:05' );
--#
-- source: t/type_timestamp.test:374
INSERT INTO t2 VALUES( '2010-02-01 09:31:06' );
--#
-- source: t/type_timestamp.test:375
INSERT INTO t2 VALUES( '2010-02-01 09:31:07' );
--#
-- source: t/type_timestamp.test:376
INSERT INTO t2 VALUES( '2010-02-01 09:31:08' );
--#
-- source: t/type_timestamp.test:377
INSERT INTO t2 VALUES( '2010-02-01 09:31:09' );
--#
-- source: t/type_timestamp.test:378
INSERT INTO t2 VALUES( '2010-02-01 09:31:10' );
--#
-- source: t/type_timestamp.test:379
INSERT INTO t2 VALUES( '2010-02-01 09:31:11' );
--#
-- source: t/type_timestamp.test:385
SELECT * FROM t2 WHERE a < '2010-02-01 09:31:02.0';
--#
-- source: t/type_timestamp.test:396
SET TIMESTAMP=0;
--#
-- source: t/type_timestamp.test:397
CREATE TABLE t1(a timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP);
--#
-- source: t/type_timestamp.test:398
INSERT INTO t1 VALUES ('2008-02-23 09:23:45'), ('2010-03-05 11:08:02');
--#
-- source: t/type_timestamp.test:410
CREATE TABLE t1 (dt DATETIME, ts TIMESTAMP);
--#
-- source: t/type_timestamp.test:411
INSERT INTO t1 VALUES('2011-01-06 12:34:30', '2011-01-06 12:34:30');
--#
-- source: t/type_timestamp.test:412
SELECT MAX(dt), MAX(ts) FROM t1;
--#
-- source: t/type_timestamp.test:413
SELECT MAX(ts) < '2010-01-01 00:00:00' FROM t1;
--#
-- source: t/type_timestamp.test:414
SELECT MAX(dt) < '2010-01-01 00:00:00' FROM t1;
--#
-- source: t/type_timestamp.test:415
SELECT MAX(ts) > '2010-01-01 00:00:00' FROM t1;
--#
-- source: t/type_timestamp.test:416
SELECT MAX(dt) > '2010-01-01 00:00:00' FROM t1;
--#
-- source: t/type_timestamp.test:417
SELECT MAX(ts) = '2011-01-06 12:34:30' FROM t1;
--#
-- source: t/type_timestamp.test:418
SELECT MAX(dt) = '2011-01-06 12:34:30' FROM t1;
--#
-- source: t/type_timestamp.test:431
CREATE TABLE t1 (
  `c1` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `c2` TIMESTAMP NOT NULL DEFAULT '0000-00-00 00:00:00'
);
--#
-- source: t/type_timestamp.test:435
INSERT INTO t1 VALUES ('2003-05-16 23:53:29','2000-01-27 23:13:41');
--#
-- source: t/type_timestamp.test:436
SELECT c2-c1 FROM t1;
--#
-- source: t/type_timestamp.test:439
SELECT TIMESTAMP('2000-01-27','23:13:41') - TIMESTAMP('2003-05-16','23:53:29');
--#
-- source: t/type_timestamp.test:454
CREATE TABLE t1 (c1 TIMESTAMP DEFAULT 0);
--#
-- source: t/type_timestamp.test:456
CREATE TABLE t1 (c1 TIMESTAMP DEFAULT '0000-00-00 00:00:00');
--#
-- source: t/type_timestamp.test:458
CREATE TABLE t1 (c1 TIMESTAMP DEFAULT '2012-02-00 12:12:12');
--#
-- source: t/type_timestamp.test:463
CREATE TABLE t2 (c1 TIMESTAMP DEFAULT '0000-00-00 00:00:00');
--#
-- source: t/type_timestamp.test:465
CREATE TABLE t3 (c1 TIMESTAMP DEFAULT '2012-02-00 12:12:12');
--#
-- source: t/type_timestamp.test:479
ALTER TABLE t1 ADD c2 TIMESTAMP DEFAULT 0;
--#
-- source: t/type_timestamp.test:481
ALTER TABLE t1 ADD c2 TIMESTAMP DEFAULT '0000-00-00';
--#
-- source: t/type_timestamp.test:484
ALTER TABLE t1 ADD c2 TIMESTAMP DEFAULT '2012-02-00';
--#
-- source: t/type_timestamp.test:490
ALTER TABLE t1 ADD c3 TIMESTAMP DEFAULT '0000-00-00';
--#
-- source: t/type_timestamp.test:491
ALTER TABLE t1 ADD c4 TIMESTAMP DEFAULT '2012-02-00';
--#
-- source: t/type_timestamp.test:509
CREATE TABLE t1 (
  c1 smallint DEFAULT NULL,
  c2 timestamp NOT NULL
);
--#
-- source: t/type_timestamp.test:513
INSERT INTO t1 VALUES (2,'2006-07-01 22:00:00'),(6,'0000-00-00 00:00:00');
--#
-- source: t/type_timestamp.test:515
SELECT
CONCAT_WS('out', c1, (CASE 42 WHEN c1 THEN c1 ELSE c2 END), c2, 'hello')
FROM t1;
--#
-- source: t/type_timestamp.test:521
SET SESSION SQL_MODE=DEFAULT;
--#
-- source: t/type_timestamp.test:527
CREATE TABLE t1
 (ts1 TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ts2 TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
--#
-- source: t/type_timestamp.test:536
SELECT ts1, ts2, GREATEST(ts1, ts2) AS f FROM t1;
--#
-- source: t/type_timestamp.test:545
CREATE TABLE t (c3 TIMESTAMP(3));
--#
-- source: t/type_timestamp.test:546
INSERT INTO t VALUES(NOW());
--#
-- source: t/type_timestamp.test:549
UPDATE t SET c3 = JSON_REPLACE('{"abcca":"c"}' , '$', '2016-12-03');
--#
-- source: t/type_timestamp_explicit.test:14
CREATE TABLE t1 (f1 TIMESTAMP, f2 TIMESTAMP);
--#
-- source: t/type_timestamp_explicit.test:52
CREATE TABLE t1(
c1 TIMESTAMP NOT NULL,
c2 TIMESTAMP NOT NULL DEFAULT '2001-01-01 01:01:01',
c3 INT NOT NULL DEFAULT 42);
--#
-- source: t/type_timestamp_explicit.test:68
UPDATE t1 SET c1=NULL,c2=NULL,c3=NULL;
--#
-- source: t/type_timestamp_explicit.test:77
SET sql_mode=TRADITIONAL;
--#
-- source: t/type_timestamp_explicit.test:79
CREATE TABLE t1(
dummy INT,
i1_null_const INT NULL DEFAULT 42,
t1_null_now TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
t1_null_const TIMESTAMP NULL DEFAULT '2001-01-01 03:03:03',
i2_not_null_const INT NOT NULL DEFAULT 42,
t2_not_null_now TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
t2_not_null_const TIMESTAMP NOT NULL DEFAULT '2001-01-01 03:03:03',
i3_null INT NULL,
t3_null TIMESTAMP NULL,
i4_not_null INT NOT NULL,
t4_not_null TIMESTAMP NOT NULL);
--#
-- source: t/type_timestamp_explicit.test:94
CREATE TABLE t1(a TIMESTAMP, b TIMESTAMP);
--#
-- source: t/type_timestamp_explicit.test:97
ALTER TABLE t2 ADD COLUMN b TIMESTAMP;
--#
-- source: t/type_timestamp_explicit.test:98
ALTER TABLE t2 ADD COLUMN c TIMESTAMP;
--#
-- source: t/type_timestamp_explicit.test:100
ALTER TABLE t2 ADD COLUMN d TIMESTAMP;
--#
-- source: t/type_timestamp_explicit.test:103
ALTER TABLE t2 MODIFY b TIMESTAMP NOT NULL DEFAULT '0000-00-00 00:00:00';
--#
-- source: t/type_timestamp_explicit.test:105
ALTER TABLE t2 MODIFY b TIMESTAMP DEFAULT '0000-00-00 00:00:00';
--#
-- source: t/type_timestamp_explicit.test:111
CREATE TABLE t3(a TIMESTAMP, b TIMESTAMP);
--#
-- source: t/type_timestamp_explicit.test:113
INSERT INTO t3 SELECT * from t1;
--#
-- source: t/type_timestamp_explicit.test:115
CREATE TABLE t4 AS SELECT * FROM t1;
--#
-- source: t/type_timestamp_explicit.test:123
UPDATE t1 SET b=default;
--#
-- source: t/type_timestamp_explicit.test:126
CREATE TABLE t5(a TIMESTAMP NOT NULL);
--#
-- source: t/type_timestamp_explicit.test:127
CREATE TABLE t6(a TIMESTAMP, b TIMESTAMP NOT NULL);
--#
-- source: t/type_timestamp_explicit.test:136
CREATE TABLE t1(fld1 TIMESTAMP,PRIMARY KEY (fld1));
--#
-- source: t/type_timestamp_explicit.test:137
CREATE TRIGGER trg BEFORE INSERT ON t1 FOR EACH ROW SET @a=1;
--#
-- source: t/type_timestamp_explicit.test:143
DROP TRIGGER trg;
--#
-- source: t/type_timestamp_explicit.test:145
CREATE TRIGGER trg AFTER INSERT ON t1 FOR EACH ROW SET @a=1;
--#
-- source: t/type_timestamp_explicit.test:150
CREATE TRIGGER trg BEFORE UPDATE ON t1 FOR EACH ROW SET @a=1;
--#
-- source: t/type_timestamp_explicit.test:151
INSERT INTO t1 VALUES("20121231");
--#
-- source: t/type_timestamp_explicit.test:153
UPDATE t1 SET fld1=NULL WHERE fld1="20121231";
--#
-- source: t/type_timestamp_explicit.test:157
CREATE TRIGGER trg AFTER UPDATE ON t1 FOR EACH ROW SET @a=1;
--#
-- source: t/type_timestamp_myisam.test:6
CREATE TABLE t1 (
`id` int(11) NOT NULL auto_increment,
`username` varchar(80) NOT NULL default '',
`posted_on` timestamp NOT NULL default '0000-00-00 00:00:00',
PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 AUTO_INCREMENT=1;
--#
-- source: t/type_timestamp_myisam.test:13
show fields from t1;
--#
-- source: t/type_timestamp_myisam.test:14
select is_nullable from INFORMATION_SCHEMA.COLUMNS where TABLE_NAME='t1' and COLUMN_NAME='posted_on';
--#
-- source: t/type_uint.test:11
create table t1 (this int unsigned);
--#
-- source: t/type_uint.test:13
insert ignore into t1 values (-1);
--#
-- source: t/type_uint.test:14
insert ignore into t1 values ('5000000000');
--#
-- source: t/type_varchar.test:9
create table t1 (v varchar(30), c char(3), e enum('abc','def','ghi'), t text);
--#
-- source: t/type_varchar.test:11
insert into t1 values ('abc', 'de', 'ghi', 'jkl');
--#
-- source: t/type_varchar.test:12
insert into t1 values ('abc ', 'de ', 'ghi', 'jkl ');
--#
-- source: t/type_varchar.test:13
insert into t1 values ('abc    ', 'd  ', 'ghi', 'jkl    ');
--#
-- source: t/type_varchar.test:14
select length(v),length(c),length(e),length(t) from t1;
--#
-- source: t/type_varchar.test:17
create table t1 (v varchar(20)) charset latin1;
--#
-- source: t/type_varchar.test:18
insert into t1 values('a ');
--#
-- source: t/type_varchar.test:19
select v='a' from t1;
--#
-- source: t/type_varchar.test:24
alter table t1 add primary key (v);
--#
-- source: t/type_varchar.test:26
create table t1 (v varbinary(20));
--#
-- source: t/type_varchar.test:37
create table t1 (v varchar(254), index (v)) charset latin1;
--#
-- source: t/type_varchar.test:38
insert into t1 values ("This is a test ");
--#
-- source: t/type_varchar.test:39
insert into t1 values ("Some sample data");
--#
-- source: t/type_varchar.test:40
insert into t1 values (" garbage ");
--#
-- source: t/type_varchar.test:41
insert into t1 values (" This is a test ");
--#
-- source: t/type_varchar.test:42
insert into t1 values ("This is a test");
--#
-- source: t/type_varchar.test:43
insert into t1 values ("Hello world");
--#
-- source: t/type_varchar.test:44
insert into t1 values ("Foo bar");
--#
-- source: t/type_varchar.test:46
insert into t1 values ("MySQL varchar test");
--#
-- source: t/type_varchar.test:47
insert into t1 values ("test MySQL varchar");
--#
-- source: t/type_varchar.test:48
insert into t1 values ("This is a long string to have some random length data included");
--#
-- source: t/type_varchar.test:49
insert into t1 values ("Short string");
--#
-- source: t/type_varchar.test:50
insert into t1 values ("VSS");
--#
-- source: t/type_varchar.test:51
insert into t1 values ("Some samples");
--#
-- source: t/type_varchar.test:52
insert into t1 values ("Bar foo");
--#
-- source: t/type_varchar.test:53
insert into t1 values ("Bye");
--#
-- source: t/type_varchar.test:59
select * from t1 where v like 'This is a test' order by v;
--#
-- source: t/type_varchar.test:60
select * from t1 where v='This is a test' order by v;
--#
-- source: t/type_varchar.test:61
select * from t1 where v like 'S%' order by v;
--#
-- source: t/type_varchar.test:62
explain select * from t1 where v like 'This is a test' order by v;
--#
-- source: t/type_varchar.test:64
explain select * from t1 where v='This is a test' order by v;
--#
-- source: t/type_varchar.test:66
explain select * from t1 where v like 'S%' order by v;
--#
-- source: t/type_varchar.test:88
alter table t1 change v v varchar(254), drop key v;
--#
-- source: t/type_varchar.test:93
alter table t1 change v v varchar(300), add key (v(10));
--#
-- source: t/type_varchar.test:107
create table t1 (pkcol varchar(16), othercol varchar(16), primary key (pkcol));
--#
-- source: t/type_varchar.test:108
insert into t1 values ('test', 'something');
--#
-- source: t/type_varchar.test:109
update t1 set othercol='somethingelse' where pkcol='test';
--#
-- source: t/type_varchar.test:117
create table t1 (a int, b varchar(12));
--#
-- source: t/type_varchar.test:118
insert into t1 values (1, 'A'), (22, NULL);
--#
-- source: t/type_varchar.test:120
insert into t2 values (22), (22);
--#
-- source: t/type_varchar.test:121
select t1.a, t1.b, min(t1.b) from t1 inner join t2 ON t2.a = t1.a 
  group by t1.b, t1.a;
--#
-- source: t/type_varchar.test:128
create table t1 (f1 varchar(65500)) charset latin1;
--#
-- source: t/type_varchar.test:129
create index index1 on t1(f1(10));
--#
-- source: t/type_varchar.test:131
alter table t1 modify f1 varchar(255);
--#
-- source: t/type_varchar.test:133
alter table t1 modify f1 tinytext;
--#
-- source: t/type_varchar.test:145
CREATE TABLE t1(f1 VARCHAR(100) DEFAULT 'test');
--#
-- source: t/type_varchar.test:146
INSERT INTO t1 VALUES(SUBSTR(f1, 1, 3));
--#
-- source: t/type_varchar.test:149
CREATE TABLE t1(f1 CHAR(100) DEFAULT 'test');
--#
-- source: t/type_varchar.test:157
CREATE TABLE t1 (a CHAR(2));
--#
-- source: t/type_varchar.test:158
INSERT INTO t1 VALUES (10), (50), (30), ('1a'), (60), ('t');
--#
-- source: t/type_varchar.test:159
SELECT a,(a + 0) FROM t1 ORDER BY a;
--#
-- source: t/type_varchar.test:160
SELECT a,(a DIV 2) FROM t1 ORDER BY a;
--#
-- source: t/type_varchar.test:161
SELECT a,CAST(a AS SIGNED) FROM t1 ORDER BY a;
--#
-- source: t/type_varchar.test:172
CREATE TABLE t1 (a VARCHAR(16));
--#
-- source: t/type_varchar.test:173
INSERT INTO t1 VALUES ('5'), ('s'), ('');
--#
-- source: t/type_varchar.test:174
SELECT 5 = a FROM t1;
--#
-- source: t/type_varchar.test:177
CREATE TABLE t1 (a CHAR(16));
--#
-- source: t/type_vector.test:5
SELECT TO_VECTOR('[1,2]');
--#
-- source: t/type_vector.test:6
SELECT TO_VECTOR('[1,  2]');
--#
-- source: t/type_vector.test:7
SELECT TO_VECTOR('[1   ,2]');
--#
-- source: t/type_vector.test:8
SELECT TO_VECTOR('  [1  ,2]');
--#
-- source: t/type_vector.test:9
SELECT TO_VECTOR('[1  ,2]   ');
--#
-- source: t/type_vector.test:10
SELECT TO_VECTOR('  [1  ,2]   ');
--#
-- source: t/type_vector.test:11
SELECT TO_VECTOR('  [1  ,    2]   ');
--#
-- source: t/type_vector.test:12
SELECT TO_VECTOR('  [1.0  ,    2.0]   ');
--#
-- source: t/type_vector.test:13
SELECT TO_VECTOR('  [1.,0  ,    2.0]   ');
--#
-- source: t/type_vector.test:15
SELECT TO_VECTOR('  1.,0  ,    2.0]   ');
--#
-- source: t/type_vector.test:17
SELECT TO_VECTOR('  [1.,0  ,    2.0   ');
--#
-- source: t/type_vector.test:19
SELECT TO_VECTOR('  [1  x,0  ,    2.0]   ');
--#
-- source: t/type_vector.test:21
SELECT TO_VECTOR('  [1.,0  ,    2.0]   a');
--#
-- source: t/type_vector.test:23
SELECT TO_VECTOR('  [1.,0  ,    2.0]]');
--#
-- source: t/type_vector.test:25
CREATE TABLE A(a1 INT, a2 VARCHAR(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci);
--#
-- source: t/type_vector.test:26
INSERT INTO A VALUES (1, '[1,2,3]'),(2, ' [1,2,3] ');
--#
-- source: t/type_vector.test:27
SELECT TO_VECTOR(a2) FROM A;
--#
-- source: t/type_vector.test:30
CREATE TABLE B(b1 INT, b2 VARCHAR(30) CHARACTER SET utf32);
--#
-- source: t/type_vector.test:31
INSERT INTO B VALUES (1, '[1,2,3]'),(2, ' [1,2,3] ');
--#
-- source: t/type_vector.test:32
SELECT TO_VECTOR(b2) FROM B;
--#
-- source: t/type_year.test:8
create table t1 (y year,y4 year(4));
--#
-- source: t/type_year.test:9
insert into t1 values (0,0),(1999,1999),(2000,2000),(2001,2001),(70,70),(69,69);
--#
-- source: t/type_year.test:11
select * from t1 order by y;
--#
-- source: t/type_year.test:12
select * from t1 order by y4;
--#
-- source: t/type_year.test:19
create table t1 (y year);
--#
-- source: t/type_year.test:21
select if(y = now(), 1, 0) from t1;
--#
-- source: t/type_year.test:27
create table t1(a year);
--#
-- source: t/type_year.test:28
insert ignore into t1 values (2000.5), ('2000.5'), ('2001a'), ('2.001E3');
--#
-- source: t/type_year.test:38
CREATE TABLE t4(yyyy YEAR, c4 CHAR(4));
--#
-- source: t/type_year.test:40
INSERT INTO t4 (c4) VALUES (NULL),(1970),(1999),(2000),(2001),(2069);
--#
-- source: t/type_year.test:41
UPDATE t4 SET yyyy = c4;
--#
-- source: t/type_year.test:48
SELECT * FROM t4 a, t4 b WHERE a.yyyy = b.yyyy;
--#
-- source: t/type_year.test:49
SELECT * FROM t4 a, t4 b WHERE a.yyyy <=> b.yyyy;
--#
-- source: t/type_year.test:51
SELECT * FROM t4 a, t4 b WHERE a.yyyy < b.yyyy;
--#
-- source: t/type_year.test:55
SELECT * FROM t4 WHERE yyyy = NULL;
--#
-- source: t/type_year.test:56
SELECT * FROM t4 WHERE yyyy <=> NULL;
--#
-- source: t/type_year.test:58
SELECT * FROM t4 WHERE yyyy = NOW();
--#
-- source: t/type_year.test:60
SELECT * FROM t4 WHERE yyyy = 99;
--#
-- source: t/type_year.test:62
SELECT * FROM t4 WHERE yyyy = 'test';
--#
-- source: t/type_year.test:64
SELECT * FROM t4 WHERE yyyy = '1999';
--#
-- source: t/type_year.test:66
SELECT * FROM t4 WHERE yyyy = 1999;
--#
-- source: t/type_year.test:68
SELECT * FROM t4 WHERE yyyy = 1999.1;
--#
-- source: t/type_year.test:70
SELECT * FROM t4 WHERE yyyy = 1998.9;
--#
-- source: t/type_year.test:74
SELECT * FROM t4 WHERE yyyy = 0;
--#
-- source: t/type_year.test:75
SELECT * FROM t4 WHERE yyyy = '0';
--#
-- source: t/type_year.test:76
SELECT * FROM t4 WHERE yyyy = '0000';
--#
-- source: t/type_year.test:77
SELECT * FROM t4 WHERE yyyy = '2000';
--#
-- source: t/type_year.test:78
SELECT * FROM t4 WHERE yyyy = 2000;
--#
-- source: t/type_year.test:83
SELECT COUNT(yyyy) FROM t4;
--#
-- source: t/type_year.test:85
SELECT COUNT(*) FROM t4 WHERE yyyy > -1;
--#
-- source: t/type_year.test:86
SELECT COUNT(*) FROM t4 WHERE yyyy > -1000000000000000000;
--#
-- source: t/type_year.test:88
SELECT COUNT(*) FROM t4 WHERE yyyy < 2156;
--#
-- source: t/type_year.test:89
SELECT COUNT(*) FROM t4 WHERE yyyy < 1000000000000000000;
--#
-- source: t/type_year.test:91
SELECT * FROM t4 WHERE yyyy < 123;
--#
-- source: t/type_year.test:92
SELECT * FROM t4 WHERE yyyy > 123;
--#
-- source: t/type_year.test:100
CREATE TABLE t1 (y YEAR NOT NULL, s VARCHAR(4));
--#
-- source: t/type_year.test:101
INSERT IGNORE INTO t1 (s) VALUES ('bad');
--#
-- source: t/type_year.test:102
INSERT INTO t1 (y, s) VALUES (0, 0), (2000, 2000), (2001, 2001);
--#
-- source: t/type_year.test:105
SELECT * FROM t1 ta, t1 tb WHERE ta.y = tb.y;
--#
-- source: t/type_year.test:106
SELECT * FROM t1 WHERE t1.y = 0;
--#
-- source: t/type_year.test:107
SELECT * FROM t1 WHERE t1.y = 2000;
--#
-- source: t/type_year.test:110
SELECT ta.y AS ta_y, ta.s, tb.y AS tb_y, tb.s FROM t1 ta, t1 tb HAVING ta_y = tb_y;
--#
-- source: t/type_year.test:118
CREATE TABLE t1(c1 YEAR);
--#
-- source: t/type_year.test:119
INSERT INTO t1 VALUES (1901),(2155),(0000);
--#
-- source: t/type_year.test:121
SELECT COUNT(*) AS total_rows, MIN(c1) AS min_value, MAX(c1) FROM t1;
--#
-- source: t/type_year.test:129
CREATE TABLE t1 (c1 YEAR(2));
--#
-- source: t/type_year.test:131
CREATE TABLE t1 (c1 YEAR(0));
--#
-- source: t/type_year.test:133
CREATE TABLE t1 (c1 YEAR(4294967295));
--#
-- source: t/type_year.test:135
CREATE TABLE t1 (c1 YEAR(4294967296));
--#
-- source: t/type_year.test:137
CREATE TABLE t1 (c1 YEAR(4));
--#
-- source: t/type_year.test:139
INSERT INTO t1 VALUES (55);
--#
-- source: t/type_year.test:140
UPDATE t1 SET c1=2016;
--#
-- source: t/type_year.test:145
ALTER TABLE t1 MODIFY COLUMN c1 YEAR(2);
--#
-- source: t/type_year.test:155
SET timestamp=UNIX_TIMESTAMP('2011-12-31 15:44:00');
--#
-- source: t/type_year.test:156
CREATE TABLE t1 (a YEAR);
--#
-- source: t/type_year.test:157
INSERT INTO t1 VALUES (CURRENT_TIME);
--#
-- source: t/type_year.test:168
INSERT INTO t VALUES (2155), (2155.0);
--#
-- source: t/type_year.test:171
INSERT INTO t VALUES (2155.0E00);
--#
-- source: t/type_year.test:172
INSERT INTO t VALUES (2.1550E+03);
--#
-- source: t/type_year.test:179
CREATE TABLE t1(id INT,
                name VARCHAR(10),
                class CHAR(10),
                date1 DATETIME);
--#
-- source: t/type_year.test:184
INSERT INTO t1 VALUES (1,'zhangsan','class1','2014-01-14 15:32:17'),
                      (2,'lisi','class1','2013-12-14 10:21:27'),
                      (3,'wangwu','class2','2003-05-21 08:25:14'),
                      (4,'zhaoliu','class2','2001-07-19 09:35:18');
--#
-- source: t/type_year.test:189
SELECT COUNT(DISTINCT name), AVG(YEAR(date1)) AS aa, class
  FROM t1 GROUP BY class ORDER BY aa;
--#
-- source: t/type_year.test:199
CREATE TABLE t(QC_DATE_KEY bigint, QC_DATE date, QC_TIMESTAMP datetime);
--#
-- source: t/type_year.test:200
INSERT INTO t VALUES

(1, '1999-02-28', '1999-11-28 14:45:00'),
(2, '1999-12-31', '2000-01-01 00:00:00');
--#
-- source: t/type_year.test:206
SELECT ((year(QC_DATE) - year(QC_TIMESTAMP))) FROM t
  WHERE QC_DATE_KEY = 2;
--#
-- source: t/type_year.test:211
CREATE TABLE y(y1 YEAR, y2 YEAR);
--#
-- source: t/type_year.test:212
INSERT INTO y VALUES(2020,2022);
--#
-- source: t/type_year.test:214
SELECT y1-y2 FROM y;
--#
-- source: t/type_year.test:215
DROP TABLE y;
--#
-- source: t/type_year.test:221
CREATE TABLE t1(a YEAR(4), b YEAR);
--#
-- source: t/type_year.test:223
SELECT COLUMN_TYPE FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME = 't1';
--#
-- source: t/type_year.test:227
SELECT COLUMN_TYPE FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME = 'v1';
--#
-- source: t/type_year.test:232
CREATE FUNCTION f1(a YEAR(4)) RETURNS YEAR(4) RETURN 1974;
--#
-- source: t/type_year.test:233
CREATE FUNCTION f2(a YEAR) RETURNS YEAR RETURN 1974;
--#
-- source: t/type_year.test:238
SELECT DTD_IDENTIFIER FROM INFORMATION_SCHEMA.ROUTINES WHERE ROUTINE_NAME = 'f1';
--#
-- source: t/type_year.test:239
SELECT DTD_IDENTIFIER FROM INFORMATION_SCHEMA.ROUTINES WHERE ROUTINE_NAME = 'f2';
--#
-- source: t/type_year.test:240
SELECT DTD_IDENTIFIER FROM INFORMATION_SCHEMA.PARAMETERS WHERE SPECIFIC_NAME = 'f1';
--#
-- source: t/type_year.test:241
SELECT DTD_IDENTIFIER FROM INFORMATION_SCHEMA.PARAMETERS WHERE SPECIFIC_NAME = 'f2';
--#
-- source: t/type_year.test:246
CREATE PROCEDURE p1(a YEAR(4), b YEAR) BEGIN END;
--#
-- source: t/type_year.test:248
SELECT DTD_IDENTIFIER FROM INFORMATION_SCHEMA.PARAMETERS WHERE SPECIFIC_NAME = 'p1';
--#
-- source: t/type_year.test:251
CREATE TABLE t1(a YEAR UNSIGNED);
--#
-- source: t/type_year.test:258
CREATE TABLE t1
(y YEAR,
 d DATE,
 i INTEGER,
 v VARCHAR(10));
--#
-- source: t/type_year.test:264
SELECT LEAST(d, y) FROM t1;
--#
-- source: t/type_year.test:265
SELECT LEAST(y, d) FROM t1;
--#
-- source: t/type_year.test:266
SELECT LEAST(i, y, v) FROM t1;
--#
-- source: t/type_year.test:269
CREATE TABLE t1
(pk INTEGER NOT NULL AUTO_INCREMENT PRIMARY KEY,
 year_field YEAR
);
--#
-- source: t/type_year.test:273
INSERT INTO t1 VALUES(NULL, 1901), (NULL, 1902), (NULL, 1903), (NULL, 1904);
--#
-- source: t/type_year.test:275
SELECT pk FROM t1 WHERE year_field IN (1901, 1903);
--#
-- source: t/type_year.test:277
SELECT pk FROM t1 WHERE year_field IN ('1901', '1903');
--#
-- source: t/type_year.test:279
SELECT pk FROM t1 WHERE year_field IN (1901, '1903');
--#
-- source: t/type_year.test:284
CREATE TABLE t1 (
  d DATE DEFAULT NULL,
  y1 YEAR DEFAULT NULL,
  y2 YEAR DEFAULT NULL,
  dbl DOUBLE DEFAULT NULL
);
--#
-- source: t/type_year.test:291
INSERT INTO t1 VALUES('1978-07-14',1957,2085,87315.633);
--#
-- source: t/type_year.test:293
SELECT TIMESTAMPDIFF(QUARTER, LEAST(y1, y2), dbl)
FROM t1;
--#
-- source: t/type_year.test:296
SELECT HOUR(GREATEST(y1, y2))
FROM t1;
--#
-- source: t/type_year.test:305
CREATE VIEW v1(c0) AS (SELECT CAST(2048 as year));
--#
-- source: t/type_year.test:307
SELECT c0 FROM v1;
--#
-- source: t/type_year.test:310
CREATE TABLE t5 (c1 YEAR AS (CAST(1985 AS YEAR)));
--#
-- source: t/type_year.test:316
CREATE TABLE t0 (c0 YEAR);
--#
-- source: t/type_year.test:317
CREATE TABLE t1 (c0 INTEGER);
--#
-- source: t/type_year.test:329
CREATE TABLE t1 (c1 BOOL, c2 YEAR);
--#
-- source: t/type_year.test:330
INSERT INTO t1 (c1, c2) VALUES (TRUE, 1999);
--#
-- source: t/type_year.test:332
SELECT c1 FROM t1 WHERE c1 = 1;
--#
-- source: t/type_year.test:333
SELECT c2 FROM t1 WHERE c2 < 2000;
--#
-- source: t/type_year.test:335
SELECT c1 FROM t1 WHERE c1 = 1 UNION SELECT c2 FROM t1 WHERE c2 < 2000;
--#
-- source: t/type_year.test:336
SELECT c2 FROM t1 WHERE c2 < 2000 UNION SELECT c1 FROM t1 WHERE c1 = 1;
--#
-- source: t/type_year.test:338
CREATE TABLE t2
SELECT c1 FROM t1 WHERE c1 = 1 UNION SELECT c2 FROM t1 WHERE c2 < 2000;
--#
-- source: t/type_year.test:341
CREATE TABLE t3
SELECT c2 FROM t1 WHERE c2 < 2000 UNION SELECT c1 FROM t1 WHERE c1 = 1;
--#
-- source: t/type_year.test:354
INSERT INTO t1 VALUES (98);
--#
-- source: t/type_year.test:355
INSERT INTO t1 VALUES (2010);
--#
-- source: t/type_year.test:356
SELECT CAST(a AS DATE) AS d, CAST(a AS DATETIME) AS dt FROM t1;
--#
-- source: t/udf.test:35
RETURNS STRING SONAME "$UDF_EXAMPLE_LIB";
--#
-- source: t/udf.test:38
RETURNS REAL SONAME "$UDF_EXAMPLE_LIB";
--#
-- source: t/udf.test:47
EXPLAIN
SELECT udf_type FROM performance_schema.user_defined_functions
  WHERE udf_name = 'metaphon';
--#
-- source: t/udf.test:52
select myfunc_double();
--#
-- source: t/udf.test:53
select myfunc_double(1);
--#
-- source: t/udf.test:54
select myfunc_double(78654);
--#
-- source: t/udf.test:56
select myfunc_nonexist();
--#
-- source: t/udf.test:57
select myfunc_int();
--#
-- source: t/udf.test:59
select lookup();
--#
-- source: t/udf.test:60
select lookup("127.0.0.1");
--#
-- source: t/udf.test:62
select lookup(127,0,0,1);
--#
-- source: t/udf.test:63
select lookup("localhost");
--#
-- source: t/udf.test:65
select reverse_lookup();
--#
-- source: t/udf.test:67
prepare s from "select myfunc_double(?)";
--#
-- source: t/udf.test:69
execute s using @one;
--#
-- source: t/udf.test:75
select reverse_lookup("127.0.0.1");
--#
-- source: t/udf.test:76
select reverse_lookup(127,0,0,1);
--#
-- source: t/udf.test:80
select reverse_lookup("localhost");
--#
-- source: t/udf.test:84
select avgcost();
--#
-- source: t/udf.test:86
select avgcost(100,23.76);
--#
-- source: t/udf.test:87
create table t1(sum int, price float(24));
--#
-- source: t/udf.test:88
insert into t1 values(100, 50.00), (100, 100.00);
--#
-- source: t/udf.test:89
select avgcost(sum, price) from t1;
--#
-- source: t/udf.test:91
insert into t1 values(100, 54.33), (200, 199.99);
--#
-- source: t/udf.test:99
select metaphon('hello');
--#
-- source: t/udf.test:102
CREATE PROCEDURE `XXX1`(in testval varchar(10))
begin
select metaphon(testval);
end//
delimiter ;//

call XXX1('hello');
drop procedure xxx1;

delimiter;
--#
-- source: t/udf_bug35242734.test:69
SELECT udf_test('test');
--#
-- source: t/udf_bug35242734.test:71
SELECT * from mysql.func;
--#
-- source: t/udf_bug35242734.test:87
DELETE FROM mysql.func WHERE name='udf_test';
--#
-- source: t/udf_services.test:13
SONAME "$TESTUDFSERVICES";
--#
-- source: t/udf_services.test:23
DROP FUNCTION test_udf_services_udf;
--#
-- source: t/udf_skip_grants.test:23
CREATE FUNCTION a RETURNS STRING SONAME '';
--#
-- source: t/udf_skip_grants.test:25
DROP FUNCTION a;
--#
-- source: t/unary_query_term.test:14
ANALYZE TABLE r, s, t;
--#
-- source: t/unary_query_term.test:28
EXECUTE q;
--#
-- source: t/unary_query_term.test:30
DROP PREPARE q;
--#
-- source: t/unary_query_term.test:48
(((SELECT 1 LIMIT 3) LIMIT 2) LIMIT 1)
              ORDER BY 1 LIMIT 5 )
            LIMIT 3;
--#
-- source: t/unary_query_term.test:56
PREPARE p FROM '(SELECT * FROM t LIMIT 3) LIMIT ?';
--#
-- source: t/unary_query_term.test:57
SET @a = '2';
--#
-- source: t/unary_query_term.test:59
EXECUTE p USING @a;
--#
-- source: t/unary_query_term.test:60
SET @a = 2;
--#
-- source: t/unary_query_term.test:62
PREPARE p FROM '(SELECT * FROM t LIMIT ?) LIMIT 3';
--#
-- source: t/unary_query_term.test:128
((SELECT * FROM r ORDER BY a LIMIT 5) ORDER BY -a LIMIT 4)
    ORDER BY a LIMIT 3;
--#
-- source: t/unary_query_term.test:142
((SELECT * FROM r ORDER BY u LIMIT 5) ORDER BY -a LIMIT 4) ORDER BY a LIMIT 3;
--#
-- source: t/unary_query_term.test:147
( ((SELECT * FROM r ORDER BY a LIMIT 5) ORDER BY -a LIMIT 4)
      ORDER BY a LIMIT 3)
    ORDER BY -a LIMIT 2;
--#
-- source: t/unary_query_term.test:161
( ( (SELECT a AS c FROM r ORDER BY a LIMIT 5) ORDER BY -c LIMIT 4)
      ORDER BY c LIMIT 3)
    ORDER BY -c LIMIT 2;
--#
-- source: t/unary_query_term.test:175
( ( (SELECT a AS c FROM r ORDER BY a LIMIT 5) ORDER BY -a LIMIT 4)
  ORDER BY c LIMIT 3)
ORDER BY -c LIMIT 2;
--#
-- source: t/unary_query_term.test:181
( ( (SELECT a AS c FROM r ORDER BY a LIMIT 5) ORDER BY -c LIMIT 4)
  ORDER BY a LIMIT 3)
ORDER BY -c LIMIT 2;
--#
-- source: t/unary_query_term.test:187
( ( (SELECT a AS c FROM r ORDER BY a LIMIT 5) ORDER BY -c LIMIT 4)
  ORDER BY c LIMIT 3)
ORDER BY -a LIMIT 2;
--#
-- source: t/unary_query_term.test:205
(SELECT * FROM r UNION ALL SELECT * FROM s ORDER BY a LIMIT 10)
    UNION ALL
    (SELECT * FROM r UNION ALL SELECT * FROM s ORDER BY a LIMIT 5) LIMIT 7;
--#
-- source: t/unary_query_term.test:218
(SELECT * FROM r UNION ALL SELECT * FROM s ORDER BY a LIMIT 10)
    UNION ALL
    (SELECT * FROM r UNION DISTINCT SELECT * FROM s) LIMIT 7;
--#
-- source: t/unary_query_term.test:230
(((SELECT * from r UNION SELECT * FROM s UNION ALL SELECT * from t) LIMIT 3) LIMIT 5);
--#
-- source: t/unary_query_term.test:240
(SELECT * FROM r ORDER BY a LIMIT 1);
--#
-- source: t/unary_query_term.test:273
WITH RECURSIVE cte (n) AS
    (  (SELECT a FROM t UNION DISTINCT SELECT a FROM t LIMIT 1)
       UNION ALL
       SELECT n + 1 FROM cte WHERE n < 5 )
    SELECT * FROM cte;
--#
-- source: t/unary_query_term.test:285
WITH RECURSIVE cte (n) AS
    (  (SELECT a FROM t UNION DISTINCT SELECT a FROM t LIMIT 2)
       UNION ALL
       SELECT n + 1 FROM cte WHERE n < 5 )
    SELECT * FROM cte;
--#
-- source: t/unary_query_term.test:297
WITH RECURSIVE cte (n) AS
    (  (SELECT a FROM t UNION SELECT a FROM t LIMIT 2)
       UNION ALL
       SELECT n + 1 FROM cte WHERE n < 5 LIMIT 7)
    SELECT * FROM cte;
--#
-- source: t/unary_query_term.test:312
CREATE TABLE t1 (a INT NOT NULL, b CHAR (10) NOT NULL);
--#
-- source: t/unary_query_term.test:313
INSERT INTO t1 VALUES (1,'a'), (2,'b'), (3,'c'), (3,'c');
--#
-- source: t/unary_query_term.test:314
CREATE TABLE t2 (a INT NOT NULL, b CHAR (10) NOT NULL);
--#
-- source: t/unary_query_term.test:315
INSERT INTO t2 VALUES (3,'c'), (4,'d'), (5,'f'), (6,'e');
--#
-- source: t/unary_query_term.test:320
SELECT * FROM t1 WHERE a IN
        ( SELECT a FROM t1 UNION DISTINCT
          SELECT a FROM t1 ORDER BY (SELECT a) ) UNION DISTINCT
    SELECT * FROM t1
    ORDER BY (SELECT a);
--#
-- source: t/unary_query_term.test:332
CREATE TABLE t4 AS SELECT * from t1;
--#
-- source: t/unary_query_term.test:334
INSERT INTO t4 SELECT a,b FROM t1 UNION DISTINCT SELECT a,b FROM t2;
--#
-- source: t/unary_query_term.test:341
(SELECT SQL_CALC_FOUND_ROWS a,b FROM t1 LIMIT 2) UNION ALL
(SELECT a,b FROM t2 ORDER BY a) LIMIT 2;
--#
-- source: t/unary_query_term.test:351
CREATE TABLE t2 (f1 INT, f2 INT ,f3 DATE);
--#
-- source: t/unary_query_term.test:352
CREATE TABLE t3 (f1 INT, f2 CHAR(10));
--#
-- source: t/unary_query_term.test:368
SHOW COLUMNS FROM t4;
--#
-- source: t/unary_query_term.test:375
CREATE TABLE t_i1(i1 int);
--#
-- source: t/unary_query_term.test:376
CREATE TABLE t_i2(i2 int);
--#
-- source: t/unary_query_term.test:377
CREATE TABLE t_d(d DOUBLE);
--#
-- source: t/unary_query_term.test:378
INSERT INTO t_i1 VALUES (1), (3), (5), (7), (9);
--#
-- source: t/unary_query_term.test:379
INSERT INTO t_i2 VALUES (0), (2), (4), (6), (8);
--#
-- source: t/unary_query_term.test:380
INSERT INTO t_d VALUES (0.1), (2.1), (4.1), (6.1), (8.1);
--#
-- source: t/unary_query_term.test:381
ANALYZE TABLE t_i1, t_i2, t_d;
--#
-- source: t/unary_query_term.test:384
((SELECT i1 FROM t_i1 ORDER BY i1 DESC LIMIT 4) ORDER BY i1 ASC LIMIT 2)
UNION DISTINCT
((SELECT i2 FROM t_i2 ORDER BY i2 DESC LIMIT 4) ORDER BY i1 ASC LIMIT 2)
ORDER BY i1;
--#
-- source: t/unary_query_term.test:389
((SELECT i1 FROM t_i1 ORDER BY i1 DESC LIMIT 4) ORDER BY i1 ASC LIMIT 2)
UNION DISTINCT
((SELECT i2 FROM t_i2 ORDER BY i2 DESC LIMIT 4) ORDER BY i2 ASC LIMIT 2)
ORDER BY i1;
--#
-- source: t/unary_query_term.test:395
((SELECT i1 FROM t_i1 ORDER BY i1 DESC LIMIT 4) ORDER BY i1 ASC LIMIT 2)
UNION DISTINCT
((SELECT i2 AS foo FROM t_i2 ORDER BY i2 DESC LIMIT 4) ORDER BY i2 ASC LIMIT 2)
ORDER BY i1;
--#
-- source: t/unary_query_term.test:400
((SELECT i1 FROM t_i1 ORDER BY i1 DESC LIMIT 4) ORDER BY i1 ASC LIMIT 2)
UNION DISTINCT
((SELECT i2 AS foo FROM t_i2 ORDER BY i2 DESC LIMIT 4) ORDER BY foo ASC LIMIT 2)
ORDER BY i1;
--#
-- source: t/unary_query_term.test:407
((SELECT i1 FROM t_i1 ORDER BY i1 DESC LIMIT 4) ORDER BY i1 ASC LIMIT 2)
UNION DISTINCT
((SELECT d FROM t_d ORDER BY d DESC LIMIT 4) ORDER BY d ASC LIMIT 2)
ORDER BY i1;
--#
-- source: t/unary_query_term.test:412
((SELECT d FROM t_d ORDER BY d DESC LIMIT 4) ORDER BY d ASC LIMIT 2)
UNION DISTINCT
((SELECT i1 FROM t_i1 ORDER BY i1 DESC LIMIT 4) ORDER BY i1 ASC LIMIT 2)
ORDER BY d;
--#
-- source: t/unary_query_term.test:417
DROP TABLE t_i1, t_i2, t_d;
--#
-- source: t/undo_tablespace.test:13
SELECT NAME, SPACE_TYPE, STATE FROM INFORMATION_SCHEMA.INNODB_TABLESPACES
       WHERE SPACE_TYPE = 'Undo' ORDER BY NAME;
--#
-- source: t/undo_tablespace.test:15
SELECT TABLESPACE_NAME, FILE_NAME, FILE_TYPE FROM INFORMATION_SCHEMA.FILES
       WHERE FILE_NAME LIKE '%undo%' ORDER BY TABLESPACE_NAME;
--#
-- source: t/union.test:18
select a,b from t1 union distinct select a,b from t2;
--#
-- source: t/union.test:20
select a,b from t1 union all select a,b from t2;
--#
-- source: t/union.test:21
select a,b from t1 union all select a,b from t2 order by b;
--#
-- source: t/union.test:23
select a,b from t1 union all select a,b from t2 union select 7,'g';
--#
-- source: t/union.test:25
select 0,'#' union select a,b from t1 union all select a,b from t2 union select 7,'gg';
--#
-- source: t/union.test:27
select a,b from t1 union select a,b from t1;
--#
-- source: t/union.test:29
select 't1',b,count(*) from t1 group by b UNION select 't2',b,count(*) from t2 group by b;
--#
-- source: t/union.test:32
(select a,b from t1 limit 2)  union all (select a,b from t2 order by a) limit 4;
--#
-- source: t/union.test:33
(select a,b from t1 limit 2)  union all (select a,b from t2 order by a limit 1);
--#
-- source: t/union.test:35
(select a,b from t1 limit 2)  union all (select a,b from t2 order by a limit 1) order by b desc;
--#
-- source: t/union.test:37
(select a,b from t1 limit 2)  union all (select a,b from t2 order by a limit 1) order by t1.b;
--#
-- source: t/union.test:39
explain (select a,b from t1 limit 2)  union all (select a,b from t2 order by a limit 1) order by b desc;
--#
-- source: t/union.test:40
select count(*) from (
(select                      a,b from t1 limit 2)  union all (select a,b from t2 order by a)) q;
--#
-- source: t/union.test:42
(select sql_calc_found_rows  a,b from t1 limit 2)  union all (select a,b from t2 order by a) limit 2;
--#
-- source: t/union.test:44
select count(*) from (
select                      a,b from t1  union all select a,b from t2) q;
--#
-- source: t/union.test:46
select sql_calc_found_rows  a,b from t1  union all select a,b from t2 limit 2;
--#
-- source: t/union.test:49
explain
  select * from t1 where a in
    (select a from t1 union select a from t1 order by (select a))
  union select * from t1 order by (select a);
--#
-- source: t/union.test:57
explain select a,b from t1 union all select a,b from t2;
--#
-- source: t/union.test:60
explain select xx from t1 union select 1;
--#
-- source: t/union.test:62
explain select a,b from t1 union select 1;
--#
-- source: t/union.test:64
explain select 1 union select a,b from t1 union select 1;
--#
-- source: t/union.test:66
explain select a,b from t1 union select 1 limit 0;
--#
-- source: t/union.test:72
select a,b from t1 order by a union select a,b from t2;
--#
-- source: t/union.test:75
insert into t3 select a from t1 order by a union select a from t2;
--#
-- source: t/union.test:78
INSERT INTO t3 SELECT a FROM t1 LIMIT 1 UNION SELECT a FROM t2;
--#
-- source: t/union.test:81
create table t3 select a,b from t1 union select a from t2;
--#
-- source: t/union.test:84
select a,b from t1 union select a from t2;
--#
-- source: t/union.test:87
select * from t1 union select a from t2;
--#
-- source: t/union.test:90
select a from t1 union select * from t2;
--#
-- source: t/union.test:93
select * from t1 union select SQL_BUFFER_RESULT * from t2;
--#
-- source: t/union.test:96
create table t3 select a,b from t1 union all select a,b from t2;
--#
-- source: t/union.test:97
insert into t3 select a,b from t1 union all select a,b from t2;
--#
-- source: t/union.test:99
replace into t3 select a,b as c from t1 union all select a,b from t2;
--#
-- source: t/union.test:107
select * union select 1;
--#
-- source: t/union.test:108
select 1 as a,(select a union select a);
--#
-- source: t/union.test:110
(select 1) union (select 2) order by 0;
--#
-- source: t/union.test:111
SELECT @a:=1 UNION SELECT @a:=@a+1;
--#
-- source: t/union.test:113
(SELECT 1) UNION (SELECT 2) ORDER BY (SELECT a);
--#
-- source: t/union.test:114
(SELECT 1,3) UNION (SELECT 2,1) ORDER BY (SELECT 2);
--#
-- source: t/union.test:119
insert into t2 values (11),(12),(13),(14),(15);
--#
-- source: t/union.test:120
(select * from t1 limit 2) union (select * from t2 limit 3) limit 4;
--#
-- source: t/union.test:121
(select * from t1 limit 2) union (select * from t2 limit 3);
--#
-- source: t/union.test:122
(select * from t1 limit 2) union (select * from t2 limit 20,3);
--#
-- source: t/union.test:123
set SQL_SELECT_LIMIT=2;
--#
-- source: t/union.test:124
(select * from t1 limit 1) union (select * from t2 limit 3);
--#
-- source: t/union.test:125
(select * from t1 limit 3) intersect (select * from t1 limit 3) order by a;
--#
-- source: t/union.test:126
(select * from t1 limit 4) except (select * from t1 limit 1) order by a;
--#
-- source: t/union.test:127
set SQL_SELECT_LIMIT=DEFAULT;
--#
-- source: t/union.test:134
CREATE TABLE t1 (
  cid smallint(5) unsigned NOT NULL default '0',
  cv varchar(250) NOT NULL default '',
  PRIMARY KEY  (cid),
  UNIQUE KEY cv (cv)
) ;
--#
-- source: t/union.test:140
INSERT INTO t1 VALUES (8,'dummy');
--#
-- source: t/union.test:141
CREATE TABLE t2 (
  cid bigint(20) unsigned NOT NULL auto_increment,
  cap varchar(255) NOT NULL default '',
  PRIMARY KEY  (cid),
  KEY cap (cap)
) ;
--#
-- source: t/union.test:147
CREATE TABLE t3 (
  gid bigint(20) unsigned NOT NULL auto_increment,
  gn varchar(255) NOT NULL default '',
  must tinyint(4) default NULL,
  PRIMARY KEY  (gid),
  KEY gn (gn)
) ;
--#
-- source: t/union.test:154
INSERT INTO t3 VALUES (1,'V1',NULL);
--#
-- source: t/union.test:155
CREATE TABLE t4 (
  uid bigint(20) unsigned NOT NULL default '0',
  gid bigint(20) unsigned default NULL,
  rid bigint(20) unsigned default NULL,
  cid bigint(20) unsigned default NULL,
  UNIQUE KEY m (uid,gid,rid,cid),
  KEY uid (uid),
  KEY rid (rid),
  KEY cid (cid),
  KEY container (gid,rid,cid)
) ;
--#
-- source: t/union.test:166
INSERT INTO t4 VALUES (1,1,NULL,NULL);
--#
-- source: t/union.test:167
CREATE TABLE t5 (
  rid bigint(20) unsigned NOT NULL auto_increment,
  rl varchar(255) NOT NULL default '',
  PRIMARY KEY  (rid),
  KEY rl (rl)
) ;
--#
-- source: t/union.test:173
CREATE TABLE t6 (
  uid bigint(20) unsigned NOT NULL auto_increment,
  un varchar(250) NOT NULL default '',
  uc smallint(5) unsigned NOT NULL default '0',
  PRIMARY KEY  (uid),
  UNIQUE KEY nc (un,uc),
  KEY un (un)
) ;
--#
-- source: t/union.test:181
INSERT INTO t6 VALUES (1,'test',8);
--#
-- source: t/union.test:183
SELECT t4.uid, t5.rl, t3.gn as g1, t4.cid, t4.gid as gg FROM t3, t6, t1, t4 left join t5 on t5.rid = t4.rid left join t2 on t2.cid = t4.cid WHERE t3.gid=t4.gid AND t6.uid = t4.uid AND t6.uc  = t1.cid AND t1.cv = "dummy" AND t6.un = "test";
--#
-- source: t/union.test:184
SELECT t4.uid, t5.rl, t3.gn as g1, t4.cid, t4.gid as gg FROM t3, t6, t1, t4 left join t5 on t5.rid = t4.rid left join t2 on t2.cid = t4.cid WHERE t3.gid=t4.gid AND t6.uid = t4.uid AND t3.must IS NOT NULL AND t6.uc  = t1.cid AND t1.cv = "dummy" AND t6.un = "test";
--#
-- source: t/union.test:185
(SELECT t4.uid, t5.rl, t3.gn as g1, t4.cid, t4.gid as gg FROM t3, t6, t1, t4 left join t5 on t5.rid = t4.rid left join t2 on t2.cid = t4.cid WHERE t3.gid=t4.gid AND t6.uid = t4.uid AND t3.must IS NOT NULL AND t6.uc  = t1.cid AND t1.cv = "dummy" AND t6.un = "test") UNION (SELECT t4.uid, t5.rl, t3.gn as g1, t4.cid, t4.gid as gg FROM t3, t6, t1, t4 left join t5 on t5.rid = t4.rid left join t2 on t2.cid = t4.cid WHERE t3.gid=t4.gid AND t6.uid = t4.uid AND t6.uc  = t1.cid AND t1.cv = "dummy" AND t6.un = "test");
--#
-- source: t/union.test:196
create table t3 select a,b from t1 union select a,b from t2;
--#
-- source: t/union.test:198
insert into  t4 select a,b from t1 union select a,b from t2;
--#
-- source: t/union.test:210
insert into t2 values (3),(4),(5);
--#
-- source: t/union.test:213
SELECT COUNT(*) FROM (
(SELECT                     * FROM t1) UNION all (SELECT * FROM t2)) q;
--#
-- source: t/union.test:215
(SELECT SQL_CALC_FOUND_ROWS * FROM t1) UNION all (SELECT * FROM t2) LIMIT 1;
--#
-- source: t/union.test:217
SELECT COUNT(*) FROM (
(SELECT                     * FROM t1 LIMIT 1) UNION all (SELECT * FROM t2)) q;
--#
-- source: t/union.test:219
(SELECT SQL_CALC_FOUND_ROWS * FROM t1 LIMIT 1) UNION all (SELECT * FROM t2) LIMIT 2;
--#
-- source: t/union.test:225
(SELECT SQL_CALC_FOUND_ROWS * FROM t1 LIMIT 1) UNION all (SELECT * FROM t2);
--#
-- source: t/union.test:227
SELECT COUNT(*) FROM (
(SELECT                     * FROM t1) UNION all (SELECT * FROM t2 LIMIT 1)) q;
--#
-- source: t/union.test:229
(SELECT SQL_CALC_FOUND_ROWS * FROM t1) UNION all (SELECT * FROM t2 LIMIT 1);
--#
-- source: t/union.test:231
SELECT COUNT(*) FROM (
(SELECT                     * FROM t1 LIMIT 1) UNION SELECT * FROM t2) q;
--#
-- source: t/union.test:233
(SELECT SQL_CALC_FOUND_ROWS * FROM t1 LIMIT 1) UNION SELECT * FROM t2 LIMIT 1;
--#
-- source: t/union.test:238
SELECT SQL_CALC_FOUND_ROWS * FROM t1 LIMIT 1 UNION all SELECT * FROM t2 LIMIT 2;
--#
-- source: t/union.test:239
SELECT COUNT(*) FROM (
(SELECT                     * FROM t1 LIMIT 1) UNION all SELECT * FROM t2) q;
--#
-- source: t/union.test:241
(SELECT SQL_CALC_FOUND_ROWS * FROM t1 LIMIT 1) UNION all SELECT * FROM t2 LIMIT 2;
--#
-- source: t/union.test:243
SELECT COUNT(*) FROM (
SELECT                     * FROM t1 UNION all SELECT * FROM t2) q;
--#
-- source: t/union.test:245
SELECT SQL_CALC_FOUND_ROWS * FROM t1 UNION all SELECT * FROM t2 LIMIT 2;
--#
-- source: t/union.test:249
SELECT COUNT(*) FROM (
SELECT                     * FROM t1 UNION SELECT * FROM t2) q;
--#
-- source: t/union.test:251
SELECT SQL_CALC_FOUND_ROWS * FROM t1 UNION SELECT * FROM t2 LIMIT 2;
--#
-- source: t/union.test:255
SELECT SQL_CALC_FOUND_ROWS * FROM t1 UNION SELECT * FROM t2 LIMIT 100;
--#
-- source: t/union.test:258
SELECT SQL_CALC_FOUND_ROWS * FROM t1 LIMIT 100 UNION SELECT * FROM t2;
--#
-- source: t/union.test:259
SELECT COUNT(*) FROM (
(SELECT                     * FROM t1 LIMIT 100) UNION SELECT * FROM t2) q;
--#
-- source: t/union.test:261
(SELECT SQL_CALC_FOUND_ROWS * FROM t1 LIMIT 100) UNION SELECT * FROM t2;
--#
-- source: t/union.test:264
SELECT SQL_CALC_FOUND_ROWS * FROM t1 LIMIT 1 UNION SELECT * FROM t2;
--#
-- source: t/union.test:267
(SELECT SQL_CALC_FOUND_ROWS * FROM t1 LIMIT 1) UNION SELECT * FROM t2;
--#
-- source: t/union.test:270
SELECT SQL_CALC_FOUND_ROWS * FROM t1 LIMIT 1 UNION SELECT * FROM t2 LIMIT 2;
--#
-- source: t/union.test:273
(SELECT SQL_CALC_FOUND_ROWS * FROM t1 LIMIT 1) UNION SELECT * FROM t2 LIMIT 2;
--#
-- source: t/union.test:277
SELECT SQL_CALC_FOUND_ROWS * FROM t1 UNION SELECT * FROM t2 LIMIT 2,2;
--#
-- source: t/union.test:280
SELECT SQL_CALC_FOUND_ROWS * FROM t1 limit 2,2 UNION SELECT * FROM t2;
--#
-- source: t/union.test:281
SELECT COUNT(*) FROM (
(SELECT                     * FROM t1 limit 2,2) UNION SELECT * FROM t2) q;
--#
-- source: t/union.test:283
(SELECT SQL_CALC_FOUND_ROWS * FROM t1 limit 2,2) UNION SELECT * FROM t2;
--#
-- source: t/union.test:287
SELECT * FROM t1 UNION SELECT * FROM t2 ORDER BY a desc LIMIT 1;
--#
-- source: t/union.test:288
(SELECT * FROM t1 ORDER by a) UNION ALL (SELECT * FROM t2 ORDER BY a) ORDER BY A desc LIMIT 4;
--#
-- source: t/union.test:292
(SELECT * FROM t1) UNION all (SELECT SQL_CALC_FOUND_ROWS * FROM t2) LIMIT 1;
--#
-- source: t/union.test:294
create temporary table t1 select a from t1 union select a from t2;
--#
-- source: t/union.test:296
create temporary table temp1 select a from t1 union select a from t2;
--#
-- source: t/union.test:299
create table t1 select a from t1 union select a from t2;
--#
-- source: t/union.test:301
select a from t1 union select a from t2 order by t2.a;
--#
-- source: t/union.test:308
select length(version()) > 1 as `*` UNION select 2;
--#
-- source: t/union.test:315
insert into t1 values (0), (3), (1), (2);
--#
-- source: t/union.test:318
explain (select * from t1) union (select * from t1) order by a;
--#
-- source: t/union.test:324
create table t1 (a int not null primary key auto_increment, b int, key(b));
--#
-- source: t/union.test:325
create table t2 (a int not null primary key auto_increment, b int);
--#
-- source: t/union.test:326
insert into t1 (b) values (1),(2),(2),(3);
--#
-- source: t/union.test:327
insert into t2 (b) values (10),(11),(12),(13);
--#
-- source: t/union.test:330
explain (select * from t1 where a=1) union (select * from t2 where a=1);
--#
-- source: t/union.test:333
explain format=tree (select * from t1 where a=5) union (select * from t2 where a=1);
--#
-- source: t/union.test:334
(select * from t1 where a=5) union (select * from t2 where a=1);
--#
-- source: t/union.test:335
(select * from t1 where a=5 and a=6) union (select * from t2 where a=1);
--#
-- source: t/union.test:336
(select t1.a,t1.b from t1,t2 where t1.a=5) union (select * from t2 where a=1);
--#
-- source: t/union.test:337
(select * from t1 where a=1) union (select t1.a,t2.a from t1,t2 where t1.a=t2.a);
--#
-- source: t/union.test:339
explain (select * from t1 where a=1 and b=10) union (select straight_join t1.a,t2.a from t1,t2 where t1.a=t2.a);
--#
-- source: t/union.test:341
explain (select * from t1 where a=1) union (select * from t1 where b=1);
--#
-- source: t/union.test:343
create table `groups` (id int not null auto_increment, primary key (id) ,user_name text );
--#
-- source: t/union.test:344
create table users (id int not null auto_increment, primary key (id) ,group_name text );
--#
-- source: t/union.test:345
create table t3 (id int not null auto_increment, primary key (id),user_id int,index user_idx (user_id),foreign key (user_id) references users(id),group_id int,index group_idx (group_id),foreign key (group_id) references `groups`(id) );
--#
-- source: t/union.test:346
insert into `groups` (user_name) values ('Tester');
--#
-- source: t/union.test:347
insert into users (group_name) values ('Group A');
--#
-- source: t/union.test:348
insert into users (group_name) values ('Group B');
--#
-- source: t/union.test:349
insert into t3 (user_id, group_id) values (1,1);
--#
-- source: t/union.test:351
select 1 'is_in_group', a.user_name, c.group_name, b.id from `groups` a, t3 b, users c where a.id = b.user_id and b.group_id = c.id UNION  select 0 'is_in_group', a.user_name, c.group_name, null from `groups` a, users c;
--#
-- source: t/union.test:352
drop table t3, users, `groups`;
--#
-- source: t/union.test:357
create table t1 (mat_id MEDIUMINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY, matintnum CHAR(6) NOT NULL, test MEDIUMINT UNSIGNED NULL);
--#
-- source: t/union.test:361
SELECT mp.pla_id, MIN(m1.matintnum) AS matintnum FROM t2 mp INNER JOIN t1 m1 ON mp.mat_id=m1.mat_id GROUP BY mp.pla_id union SELECT 0, 0;
--#
-- source: t/union.test:367
create table t1 SELECT "a" as a UNION select "aa" as a;
--#
-- source: t/union.test:371
create table t1 SELECT 12 as a UNION select "aa" as a;
--#
-- source: t/union.test:375
create table t1 SELECT 12 as a UNION select 12.2 as a;
--#
-- source: t/union.test:380
create table t2 (it1 tinyint, it2 tinyint not null, i int not null, ib bigint, f float, d double, y year, da date, dt datetime, sc char(10), sv varchar(10), b blob, tx text);
--#
-- source: t/union.test:381
insert into t2 values (NULL, 1, 3, 4, 1.5, 2.5, 1972, '1972-10-22', '1972-10-22 11:50', 'testc', 'testv', 'tetetetetest', 'teeeeeeeeeeeest');
--#
-- source: t/union.test:383
create table t1 SELECT it2 from t2 UNION select it1 from t2;
--#
-- source: t/union.test:387
create table t1 SELECT it2 from t2 UNION select i from t2;
--#
-- source: t/union.test:391
create table t1 SELECT i from t2 UNION select f from t2;
--#
-- source: t/union.test:395
create table t1 SELECT f from t2 UNION select d from t2;
--#
-- source: t/union.test:399
create table t1 SELECT ib from t2 UNION select f from t2;
--#
-- source: t/union.test:403
create table t1 SELECT ib from t2 UNION select d from t2;
--#
-- source: t/union.test:407
create table t1 SELECT f from t2 UNION select y from t2;
--#
-- source: t/union.test:411
create table t1 SELECT f from t2 UNION select da from t2;
--#
-- source: t/union.test:415
create table t1 SELECT y from t2 UNION select da from t2;
--#
-- source: t/union.test:419
create table t1 SELECT y from t2 UNION select dt from t2;
--#
-- source: t/union.test:423
create table t1 SELECT da from t2 UNION select dt from t2;
--#
-- source: t/union.test:427
create table t1 SELECT dt from t2 UNION select trim(sc) from t2;
--#
-- source: t/union.test:428
select trim(dt) from t1;
--#
-- source: t/union.test:431
create table t1 SELECT dt from t2 UNION select sv from t2;
--#
-- source: t/union.test:435
create table t1 SELECT sc from t2 UNION select sv from t2;
--#
-- source: t/union.test:439
create table t1 SELECT dt from t2 UNION select b from t2;
--#
-- source: t/union.test:443
create table t1 SELECT sv from t2 UNION select b from t2;
--#
-- source: t/union.test:447
create table t1 SELECT i from t2 UNION select d from t2 UNION select b from t2;
--#
-- source: t/union.test:451
create table t1 SELECT sv from t2 UNION select tx from t2;
--#
-- source: t/union.test:455
create table t1 SELECT b from t2 UNION select tx from t2;
--#
-- source: t/union.test:459
create table t1 select 1 union select -1;
--#
-- source: t/union.test:464
create table t1 select _latin1"test" union select _latin2"testt" ;
--#
-- source: t/union.test:465
create table t1 select _latin2"test" union select _latin2"testt" ;
--#
-- source: t/union.test:472
create table t1 (s char(200));
--#
-- source: t/union.test:473
insert into t1 values (repeat("1",200));
--#
-- source: t/union.test:480
set local tmp_table_size=1024;
--#
-- source: t/union.test:481
select count(*) from (select * from t1 union all select * from t2 order by 1) b;
--#
-- source: t/union.test:485
set local tmp_table_size=default;
--#
-- source: t/union.test:490
create table t1 (a int, index (a), b int);
--#
-- source: t/union.test:491
insert t1 values (1,1),(2,2),(3,3),(4,4),(5,5);
--#
-- source: t/union.test:492
insert t1 select a+1, a+b from t1;
--#
-- source: t/union.test:498
show status like 'Slow_queries';
--#
-- source: t/union.test:499
select count(*) from t1 where a=7;
--#
-- source: t/union.test:501
select count(*) from t1 where b=13;
--#
-- source: t/union.test:503
select count(*) from t1 where b=13 union select count(*) from t1 where a=7;
--#
-- source: t/union.test:505
select count(*) from t1 where a=7 union select count(*) from t1 where b=13;
--#
-- source: t/union.test:509
select a from t1 where b not in (1,2,3) union select a from t1 where b not in (4,5,6);
--#
-- source: t/union.test:517
create table t1 (col1 tinyint unsigned, col2 tinyint unsigned);
--#
-- source: t/union.test:518
insert into t1 values (1,2),(3,4),(5,6),(7,8),(9,10);
--#
-- source: t/union.test:519
select col1 n from t1 union select col2 n from t1 order by n;
--#
-- source: t/union.test:520
alter table t1 add index myindex (col2);
--#
-- source: t/union.test:529
select * from t1 UNION select * from t1;
--#
-- source: t/union.test:530
select * from t1 UNION ALL select * from t1;
--#
-- source: t/union.test:531
select * from t1 UNION select * from t1 UNION ALL select * from t1;
--#
-- source: t/union.test:533
select 1 as a union all select 1 union all select 2 union select 1 union all select 2;
--#
-- source: t/union.test:534
set sql_select_limit=1;
--#
-- source: t/union.test:535
select 1 union select 2;
--#
-- source: t/union.test:536
(select 1) union (select 2);
--#
-- source: t/union.test:537
(select 1) union (select 2) union (select 3) limit 2;
--#
-- source: t/union.test:538
set sql_select_limit=default;
--#
-- source: t/union.test:544
insert into t1 values (100), (1);
--#
-- source: t/union.test:546
insert into t2 values (100);
--#
-- source: t/union.test:547
select a from t1 union select a from t2 order by a;
--#
-- source: t/union.test:548
SET SQL_SELECT_LIMIT=1;
--#
-- source: t/union.test:556
CREATE TABLE t1 (i int(11) default NULL,c char(1) default NULL,KEY i (i));
--#
-- source: t/union.test:557
CREATE TABLE t2 (i int(11) default NULL,c char(1) default NULL,KEY i (i));
--#
-- source: t/union.test:559
explain (select * from t1) union (select * from t2) order by not_existing_column;
--#
-- source: t/union.test:565
CREATE TABLE t1 (uid int(1));
--#
-- source: t/union.test:566
INSERT INTO t1 SELECT 150;
--#
-- source: t/union.test:567
SELECT 'a' UNION SELECT uid FROM t1;
--#
-- source: t/union.test:574
CREATE TABLE t1 ( ID1 int(10) unsigned NOT NULL DEFAULT '0' , ID2 datetime NOT NULL DEFAULT '0000-00-00 00:00:00' , DATA1 varchar(10) , DATA2 double(5,4) , DATA3 datetime , PRIMARY KEY (ID1,ID2));
--#
-- source: t/union.test:576
CREATE TABLE t2 ( ID int(3) unsigned NOT NULL DEFAULT '0' , DATA1 timestamp DEFAULT '0000-00-00 00:00:00' , PRIMARY KEY (ID));
--#
-- source: t/union.test:577
(SELECT * FROM t1 AS PARTITIONED, t2 AS
PARTITIONED_B WHERE PARTITIONED_B.ID=PARTITIONED.ID1) UNION
(SELECT * FROM t1 AS PARTITIONED, t2 AS
PARTITIONED_B WHERE PARTITIONED_B.ID=PARTITIONED.ID1) UNION
(SELECT * FROM t1 AS PARTITIONED, t2 AS
PARTITIONED_B WHERE PARTITIONED_B.ID=PARTITIONED.ID1) UNION
(SELECT * FROM t1 AS PARTITIONED, t2 AS
PARTITIONED_B WHERE PARTITIONED_B.ID=PARTITIONED.ID1) UNION
(SELECT * FROM t1 AS PARTITIONED, t2 AS
PARTITIONED_B WHERE PARTITIONED_B.ID=PARTITIONED.ID1) UNION
(SELECT * FROM t1 AS PARTITIONED, t2 AS
PARTITIONED_B WHERE PARTITIONED_B.ID=PARTITIONED.ID1) UNION
(SELECT * FROM t1 AS PARTITIONED, t2 AS
PARTITIONED_B WHERE PARTITIONED_B.ID=PARTITIONED.ID1) UNION
(SELECT * FROM t1 AS PARTITIONED, t2 AS
PARTITIONED_B WHERE PARTITIONED_B.ID=PARTITIONED.ID1) UNION
(SELECT * FROM t1 AS PARTITIONED, t2 AS
PARTITIONED_B WHERE PARTITIONED_B.ID=PARTITIONED.ID1) UNION
(SELECT * FROM t1 AS PARTITIONED, t2 AS
PARTITIONED_B WHERE PARTITIONED_B.ID=PARTITIONED.ID1) UNION
(SELECT * FROM t1 AS PARTITIONED, t2 AS
PARTITIONED_B WHERE PARTITIONED_B.ID=PARTITIONED.ID1) UNION
(SELECT * FROM t1 AS PARTITIONED, t2 AS
PARTITIONED_B WHERE PARTITIONED_B.ID=PARTITIONED.ID1);
--#
-- source: t/union.test:606
create table t1 (a ENUM('Yes', 'No') NOT NULL);
--#
-- source: t/union.test:607
create table t2 (a ENUM('aaa', 'bbb') NOT NULL);
--#
-- source: t/union.test:608
insert into t1 values ('No');
--#
-- source: t/union.test:609
insert into t2 values ('bbb');
--#
-- source: t/union.test:610
create table t3 (a SET('Yes', 'No') NOT NULL);
--#
-- source: t/union.test:611
create table t4 (a SET('aaa', 'bbb') NOT NULL);
--#
-- source: t/union.test:613
insert into t4 values (3);
--#
-- source: t/union.test:614
select "1" as a union select a from t1;
--#
-- source: t/union.test:615
select a as a from t1 union select "1";
--#
-- source: t/union.test:616
select a as a from t2 union select a from t1;
--#
-- source: t/union.test:617
select "1" as a union select a from t3;
--#
-- source: t/union.test:618
select a as a from t3 union select "1";
--#
-- source: t/union.test:619
select a as a from t4 union select a from t3;
--#
-- source: t/union.test:620
select a as a from t1 union select a from t4;
--#
-- source: t/union.test:628
create table t1 as
(select _latin1'test') union
(select _latin1'TEST') union
(select _latin1'TeST');
--#
-- source: t/union.test:636
create table t1 as
(select _latin1'test' collate latin1_bin) union
(select _latin1'TEST') union
(select _latin1'TeST');
--#
-- source: t/union.test:644
create table t1 as
(select _latin1'test') union
(select _latin1'TEST' collate latin1_bin) union
(select _latin1'TeST');
--#
-- source: t/union.test:652
create table t1 as
(select _latin1'test') union
(select _latin1'TEST') union
(select _latin1'TeST' collate latin1_bin);
--#
-- source: t/union.test:660
create table t2 (
a char character set latin1 collate latin1_swedish_ci,
b char character set latin1 collate latin1_german1_ci);
--#
-- source: t/union.test:664
create table t1 as
(select a from t2) union
(select b from t2);
--#
-- source: t/union.test:667
create table t1 as
(select a collate latin1_german1_ci from t2) union
(select b from t2);
--#
-- source: t/union.test:672
create table t1 as
(select a from t2) union
(select b collate latin1_german1_ci from t2);
--#
-- source: t/union.test:677
create table t1 as
(select a from t2) union
(select b from t2) union
(select 'c' collate latin1_german1_ci from t2);
--#
-- source: t/union.test:688
create table t1(a1 int, f1 char(10));
--#
-- source: t/union.test:689
create table t2
select f2,a1 from (select a1, CAST('2004-12-31' AS DATE) f2 from t1) a
union
select f2,a1 from (select a1, CAST('2004-12-31' AS DATE) f2 from t1) a
order by f2, a1;
--#
-- source: t/union.test:698
create table t2 (f1 int, f2 int ,f3 date);
--#
-- source: t/union.test:699
create table t3 (f1 int, f2 char(10));
--#
-- source: t/union.test:718
show columns from t4;
--#
-- source: t/union.test:724
create table t1 (a int not null, b char (10) not null);
--#
-- source: t/union.test:726
select * from ((select * from t1 limit 1)) a;
--#
-- source: t/union.test:727
select * from ((select * from t1 limit 1) union (select * from t1 limit 1)) a;
--#
-- source: t/union.test:728
select * from ((select * from t1 limit 1) union (select * from t1 limit 1) union (select * from t1 limit 1)) a;
--#
-- source: t/union.test:729
select * from ((((select * from t1))) union (select * from t1) union (select * from t1)) a;
--#
-- source: t/union.test:730
select * from ((select * from t1) union (((select * from t1))) union (select * from t1)) a;
--#
-- source: t/union.test:736
set @val:=6;
--#
-- source: t/union.test:737
select concat('value is: ', @val) union select 'some text';
--#
-- source: t/union.test:742
select concat(_latin1'a', _ascii'b' collate ascii_bin);
--#
-- source: t/union.test:743
create table t1 (foo varchar(100)) collate ascii_bin;
--#
-- source: t/union.test:744
insert into t1 (foo) values ("foo");
--#
-- source: t/union.test:745
select foo from t1 union select 'bar' as foo from dual;
--#
-- source: t/union.test:758
create table t2 select NULL union select a from t1;
--#
-- source: t/union.test:761
create table t2 select a from t1 union select NULL;
--#
-- source: t/union.test:767
create table t2 select a from t1 union select c from t1;
--#
-- source: t/union.test:769
create table t2 select a from t1 union select b from t1;
--#
-- source: t/union.test:776
create table t1 (f1 decimal(60,25), f2 decimal(60,25));
--#
-- source: t/union.test:777
insert into t1 values (0.0,0.0);
--#
-- source: t/union.test:778
select f1 from t1 union all select f2 from t1;
--#
-- source: t/union.test:779
select 'XXXXXXXXXXXXXXXXXXXX' as description, f1 from t1
union all
select 'YYYYYYYYYYYYYYYYYYYY' as description, f2 from t1;
--#
-- source: t/union.test:783
create table t1 (f1 decimal(60,24), f2 decimal(60,24));
--#
-- source: t/union.test:797
create table t1 (a varchar(5));
--#
-- source: t/union.test:798
create table t2 select * from t1 union select 'abcdefghijkl';
--#
-- source: t/union.test:800
select row_format from information_schema.TABLES where table_schema="test" and table_name="t2";
--#
-- source: t/union.test:802
alter table t2 ROW_FORMAT=fixed;
--#
-- source: t/union.test:810
CREATE TABLE t1 (a mediumtext);
--#
-- source: t/union.test:811
CREATE TABLE t2 (b varchar(20));
--#
-- source: t/union.test:813
SELECT left(a,100000000) FROM t1 UNION  SELECT b FROM t2;
--#
-- source: t/union.test:814
create table t3 SELECT left(a,100000000) FROM t1 UNION  SELECT b FROM t2;
--#
-- source: t/union.test:824
CREATE TABLE t1 (a longtext);
--#
-- source: t/union.test:844
CREATE TABLE t3 SELECT REPEAT(a,20000000) AS a FROM t1 UNION SELECT b FROM t2;
--#
-- source: t/union.test:847
CREATE TABLE t1 (a tinytext);
--#
-- source: t/union.test:849
CREATE TABLE t3 SELECT REPEAT(a,2) AS a FROM t1 UNION SELECT b FROM t2;
--#
-- source: t/union.test:857
CREATE TABLE t1 (a tinyblob);
--#
-- source: t/union.test:870
create table t1 ( id int not null auto_increment, primary key (id), col1 int);
--#
-- source: t/union.test:871
insert into t1 (col1) values (2),(3),(4),(5),(6);
--#
-- source: t/union.test:872
select 99 union all select id from t1 order by 1;
--#
-- source: t/union.test:873
select id from t1 union all select 99 order by 1;
--#
-- source: t/union.test:882
create table t1(f1 char(1), f2 char(5), f3 binary(1), f4 binary(5), f5 timestamp NOT NULL DEFAULT '0000-00-00 00:00:00', f6 varchar(1) character set utf8mb3 COLLATE utf8mb3_general_ci, f7 text);
--#
-- source: t/union.test:883
create table t2 as select *, f6 as f8 from t1 union select *, f7 from t1;
--#
-- source: t/union.test:891
(select avg(1)) union (select avg(1)) union (select avg(1)) union
(select avg(1)) union (select avg(1)) union (select avg(1)) union
(select avg(1)) union (select avg(1)) union (select avg(1)) union
(select avg(1)) union (select avg(1)) union (select avg(1)) union
(select avg(1)) union (select avg(1)) union (select avg(1)) union
(select avg(1)) union (select avg(1)) union (select avg(1)) union
(select avg(1)) union (select avg(1)) union (select avg(1)) union
(select avg(1)) union (select avg(1)) union (select avg(1)) union
(select avg(1)) union (select avg(1)) union (select avg(1)) union
(select avg(1)) union (select avg(1)) union (select avg(1)) union
(select avg(1)) union (select avg(1)) union (select avg(1)) union
(select avg(1)) union (select avg(1)) union (select avg(1)) union
(select avg(1)) union (select avg(1)) union (select avg(1)) union
(select avg(1)) union (select avg(1)) union (select avg(1)) union
(select avg(1)) union (select avg(1)) union (select avg(1)) union
(select avg(1)) union (select avg(1)) union (select avg(1)) union
(select avg(1)) union (select avg(1)) union (select avg(1)) union
(select avg(1)) union (select avg(1)) union (select avg(1)) union
(select avg(1)) union (select avg(1)) union (select avg(1)) union
(select avg(1)) union (select avg(1)) union (select avg(1)) union
(select avg(1)) union (select avg(1)) union (select avg(1)) union
(select avg(1)) union (select avg(1)) union (select avg(1)) union
(select avg(1)) union (select avg(1)) union (select avg(1)) union
(select avg(1)) union (select avg(1)) union (select avg(1)) union
(select avg(1)) union (select avg(1)) union (select avg(1)) union
(select avg(1)) union (select avg(1)) union (select avg(1)) union
(select avg(1)) union (select avg(1)) union (select avg(1)) union
(select avg(1)) union (select avg(1)) union (select avg(1)) union
(select avg(1)) union (select avg(1)) union (select avg(1)) union
(select avg(1)) union (select avg(1)) union (select avg(1)) union
(select avg(1)) union (select avg(1)) union (select avg(1)) union
(select avg(1)) union (select avg(1)) union (select avg(1)) union
(select avg(1)) union (select avg(1)) union (select avg(1)) union
(select avg(1)) union (select avg(1)) union (select avg(1)) union
(select avg(1)) union (select avg(1)) union (select avg(1)) union
(select avg(1)) union (select avg(1)) union (select avg(1)) union
(select avg(1)) union (select avg(1)) union (select avg(1)) union
(select avg(1)) union (select avg(1)) union (select avg(1)) union
(select avg(1)) union (select avg(1)) union (select avg(1)) union
(select avg(1)) union (select avg(1)) union (select avg(1)) union
(select avg(1)) union (select avg(1)) union (select avg(1)) union
(select avg(1)) union (select avg(1)) union (select avg(1)) union
(select avg(1)) union (select avg(1)) union (select avg(1));
--#
-- source: t/union.test:939
select _utf8mb3'12' union select _latin1'12345';
--#
-- source: t/union.test:946
INSERT INTO t1 VALUES (3),(1),(2),(4),(1);
--#
-- source: t/union.test:948
SELECT a FROM (SELECT a FROM t1 UNION SELECT a FROM t1 ORDER BY a) AS test;
--#
-- source: t/union.test:950
SELECT a FROM (SELECT a FROM t1 UNION SELECT a FROM t1 ORDER BY c) AS test;
--#
-- source: t/union.test:958
(select 1 into @var) union (select 1);
--#
-- source: t/union.test:959
(select 1) union (select 1 into @var);
--#
-- source: t/union.test:960
select @var;
--#
-- source: t/union.test:962
(select 2) union (select 1 into @var);
--#
-- source: t/union.test:971
INSERT INTO t2 VALUES (10), (50), (50);
--#
-- source: t/union.test:973
SELECT a,1 FROM t1
UNION
SELECT b, COUNT(*) FROM t2 GROUP BY b WITH ROLLUP
ORDER BY a;
--#
-- source: t/union.test:978
SELECT a,1 FROM t1
UNION
SELECT b, COUNT(*) FROM t2 GROUP BY b WITH ROLLUP
ORDER BY a DESC;
--#
-- source: t/union.test:983
SELECT a,1 FROM t1
UNION
SELECT b, COUNT(*) FROM t2 GROUP BY b WITH ROLLUP
ORDER BY a ASC LIMIT 3;
--#
-- source: t/union.test:988
SELECT a,1 FROM t1
UNION ALL
SELECT b, COUNT(*) FROM t2 GROUP BY b WITH ROLLUP
ORDER BY a DESC;
--#
-- source: t/union.test:994
SELECT a,1 FROM t1
UNION
(SELECT b, COUNT(*) FROM t2 GROUP BY b WITH ROLLUP ORDER BY a);
--#
-- source: t/union.test:999
SELECT a,1 FROM t1
UNION ALL
SELECT b, COUNT(*) FROM t2 GROUP BY b WITH ROLLUP ORDER BY a
UNION
SELECT 1,1;
--#
-- source: t/union.test:1012
CREATE TABLE t2 SELECT * FROM (SELECT NULL) a UNION SELECT a FROM t1;
--#
-- source: t/union.test:1015
CREATE TABLE t3 SELECT a FROM t1 UNION SELECT * FROM (SELECT NULL) a;
--#
-- source: t/union.test:1016
DESC t3;
--#
-- source: t/union.test:1018
CREATE TABLE t4 SELECT NULL;
--#
-- source: t/union.test:1019
DESC t4;
--#
-- source: t/union.test:1021
CREATE TABLE t5 SELECT NULL UNION SELECT NULL;
--#
-- source: t/union.test:1022
DESC t5;
--#
-- source: t/union.test:1024
CREATE TABLE t6
SELECT * FROM (SELECT * FROM (SELECT NULL)a) b UNION SELECT a FROM t1;
--#
-- source: t/union.test:1026
DESC t6;
--#
-- source: t/union.test:1034
CREATE TABLE t1 (f FLOAT(9,6));
--#
-- source: t/union.test:1035
CREATE TABLE t2 AS SELECT f FROM t1 UNION SELECT f FROM t1;
--#
-- source: t/union.test:1036
SHOW FIELDS FROM t2;
--#
-- source: t/union.test:1039
CREATE TABLE t1(d DOUBLE(9,6));
--#
-- source: t/union.test:1040
CREATE TABLE t2 AS SELECT d FROM t1 UNION SELECT d FROM t1;
--#
-- source: t/union.test:1065
SELECT a INTO @v FROM (
  SELECT a FROM t1
  UNION
  SELECT a FROM t1
) alias;
--#
-- source: t/union.test:1083
SELECT a FROM t1 UNION SELECT a INTO @v FROM t1;
--#
-- source: t/union.test:1087
SELECT a INTO @v FROM t1 UNION SELECT a FROM t1;
--#
-- source: t/union.test:1094
SELECT ( SELECT a UNION SELECT a ) INTO @v FROM t1;
--#
-- source: t/union.test:1106
CREATE TABLE t1 (a VARCHAR(10), FULLTEXT KEY a (a));
--#
-- source: t/union.test:1112
EXPLAIN
SELECT * FROM t1 UNION SELECT * FROM t1 ORDER BY a + 12;
--#
-- source: t/union.test:1116
SELECT * FROM t1 UNION SELECT * FROM t1 ORDER BY a + 12;
--#
-- source: t/union.test:1143
EXPLAIN
SELECT * FROM t1 UNION SELECT * FROM t1
  ORDER BY (SELECT a FROM t2 WHERE b = 12);
--#
-- source: t/union.test:1149
SELECT * FROM t1 UNION SELECT * FROM t1
  ORDER BY (SELECT a FROM t2 WHERE b = 12);
--#
-- source: t/union.test:1166
select 1 as foo
union
select 2
union
select 3
union
select 4
order by max(42) + max(1) + max(1) + max(1) + max(1) + max(1)
;
--#
-- source: t/union.test:1183
select 1 as foo
union
select 2
union
select 3
union
(select 4)
order by max(42) + max(1) + max(1) + max(1) + max(1) + max(1)
;
--#
-- source: t/union.test:1206
CREATE TABLE t1 (c1 VARCHAR(10) NOT NULL, c2 INT NOT NULL);
--#
-- source: t/union.test:1207
CREATE TABLE t2 (c1 VARCHAR(10) NOT NULL, c2 INT NOT NULL);
--#
-- source: t/union.test:1210
INSERT INTO t1 (c1, c2) VALUES ('t1a', 1), ('t1a', 2), ('t1a', 3), ('t1b', 2), ('t1b', 1);
--#
-- source: t/union.test:1211
INSERT INTO t2 (c1, c2) VALUES ('t2a', 1), ('t2a', 2), ('t2a', 3), ('t2b', 2), ('t2b', 1);
--#
-- source: t/union.test:1213
SELECT * FROM t1 UNION SELECT * FROM t2 ORDER BY c2, c1;
--#
-- source: t/union.test:1214
SELECT * FROM t1 UNION (SELECT * FROM t2) ORDER BY c2, c1;
--#
-- source: t/union.test:1215
SELECT * FROM t1 UNION (SELECT * FROM t2 ORDER BY c2, c1);
--#
-- source: t/union.test:1217
SELECT c1, c2 FROM (
  SELECT c1, c2 FROM t1
  UNION
  (SELECT c1, c2 FROM t2)
  ORDER BY c2, c1
) AS res;
--#
-- source: t/union.test:1224
SELECT c1, c2 FROM (
  SELECT c1, c2 FROM t1
  UNION
  (SELECT c1, c2 FROM t2)
  ORDER BY c2 DESC, c1 LIMIT 1
) AS res;
--#
-- source: t/union.test:1231
SELECT c1, c2 FROM (
  SELECT c1, c2 FROM t1
  UNION
  (SELECT c1, c2 FROM t2 ORDER BY c2 DESC, c1 LIMIT 1)
) AS res;
--#
-- source: t/union.test:1237
SELECT c1, c2 FROM (
  SELECT c1, c2 FROM t1
  UNION
  SELECT c1, c2 FROM t2
  ORDER BY c2 DESC, c1 DESC LIMIT 1
) AS res;
--#
-- source: t/union.test:1244
SELECT c1, c2 FROM (
  (
   (SELECT c1, c2 FROM t1)
   UNION
   (SELECT c1, c2 FROM t2)
  )
  ORDER BY c2 DESC, c1 ASC LIMIT 1
) AS res;
--#
-- source: t/union.test:1260
SELECT(SELECT 0 AS a UNION SELECT 1 AS a ORDER BY a ASC  LIMIT 1) AS dev;
--#
-- source: t/union.test:1261
SELECT(SELECT 0 AS a UNION SELECT 1 AS a ORDER BY a DESC LIMIT 1) AS dev;
--#
-- source: t/union.test:1262
SELECT(SELECT 0 AS a FROM dual UNION SELECT 1 AS a FROM dual ORDER BY a ASC  LIMIT 1) AS dev;
--#
-- source: t/union.test:1263
SELECT(SELECT 0 AS a FROM dual UNION SELECT 1 AS a FROM dual ORDER BY a DESC LIMIT 1) AS dev;
--#
-- source: t/union.test:1264
SELECT(SELECT 1 AS a ORDER BY a) AS dev;
--#
-- source: t/union.test:1265
SELECT(SELECT 1 AS a LIMIT 1) AS dev;
--#
-- source: t/union.test:1266
SELECT(SELECT 1 AS a FROM dual ORDER BY a DESC LIMIT 1) AS dev;
--#
-- source: t/union.test:1271
create table t1(b int) engine=innodb;
--#
-- source: t/union.test:1273
select b as z from t1 union select b from t1 order by z;
--#
-- source: t/union.test:1274
select b as z from t1 union select b from t1 order by (select z);
--#
-- source: t/union.test:1275
select b as z from t1 union (select b from t1) order by (select z);
--#
-- source: t/union.test:1282
EXPLAIN SELECT 1 UNION ALL SELECT 1 LIMIT 1 OFFSET 1;
--#
-- source: t/union.test:1287
CREATE TABLE t2 (b DATETIME);
--#
-- source: t/union.test:1289
CREATE TABLE t3
SELECT a FROM t1 UNION ALL SELECT b FROM t2;
--#
-- source: t/union.test:1292
SELECT column_name, column_type
FROM information_schema.columns
WHERE TABLE_NAME='t3';
--#
-- source: t/union.test:1304
INSERT INTO t1 VALUES ('j');
--#
-- source: t/union.test:1305
INSERT INTO t1 VALUES ('k');
--#
-- source: t/union.test:1306
INSERT INTO t1 VALUES ('r');
--#
-- source: t/union.test:1308
INSERT INTO t1 VALUES ('h');
--#
-- source: t/union.test:1310
SELECT a FROM t1 WHERE a IN (SELECT 'r' FROM t1 UNION ALL SELECT 'j');
--#
-- source: t/union.test:1312
CREATE TABLE t2
SELECT a FROM t1 WHERE a IN (SELECT 'r' FROM t1 UNION ALL SELECT 'j');
--#
-- source: t/union.test:1329
EXPLAIN FORMAT=tree SELECT a, SUM(a) FROM t2 UNION ALL SELECT a, MIN(a) FROM t1 ;
--#
-- source: t/union.test:1330
SELECT a, SUM(a) FROM t2 UNION ALL SELECT a, MIN(a) FROM t1 ;
--#
-- source: t/union.test:1343
CREATE TABLE t2 SELECT a, a FROM t1 UNION ALL SELECT a, a FROM t1;
--#
-- source: t/union.test:1352
(SELECT a FROM t1 ORDER BY a LIMIT 0) UNION ALL SELECT a FROM t1;
--#
-- source: t/union.test:1358
CREATE TABLE t1 (a INT) ENGINE=MEMORY;
--#
-- source: t/union.test:1359
CREATE TABLE t2 (a INT) ENGINE=MEMORY;
--#
-- source: t/union.test:1362
SELECT COUNT(*) FROM (
SELECT                     * FROM t2 UNION ALL SELECT * FROM t1) q;
--#
-- source: t/union.test:1364
SELECT SQL_CALC_FOUND_ROWS * FROM t2 UNION ALL SELECT * FROM t1;
--#
-- source: t/union.test:1367
SELECT COUNT(*) FROM (
SELECT                     * FROM t1 UNION ALL SELECT * FROM t2) q;
--#
-- source: t/union.test:1369
SELECT SQL_CALC_FOUND_ROWS * FROM t1 UNION ALL SELECT * FROM t2;
--#
-- source: t/union.test:1380
SELECT 1 AS foo
UNION
SELECT 2
ORDER BY MAX(1);
--#
-- source: t/union.test:1392
SELECT MAX(1) AS foo
UNION
SELECT MAX(2)
ORDER BY foo;
--#
-- source: t/union.test:1400
SELECT MAX(1) AS foo
UNION
SELECT MAX(2)
ORDER BY 1 DESC;
--#
-- source: t/union.test:1409
SELECT MAX(1) AS foo
UNION
SELECT MAX(2)
ORDER BY MAX(1);
--#
-- source: t/union.test:1422
SELECT (SELECT 1 AS foo
        UNION
        SELECT 2
        ORDER BY a) AS x
FROM t1;
--#
-- source: t/union.test:1433
SELECT (SELECT 1 AS foo
        UNION
        SELECT 2
        ORDER BY t1.a) AS x
FROM t1;
--#
-- source: t/union.test:1444
SELECT (SELECT 1 AS foo
        UNION
        SELECT 2
        ORDER BY COUNT(a)
        LIMIT 1) AS x
FROM t1;
--#
-- source: t/union.test:1455
SELECT (SELECT 1 AS foo
        UNION
        SELECT 2
        ORDER BY COUNT(t1.a)) AS x
FROM t1;
--#
-- source: t/union.test:1466
SELECT (SELECT 1 AS foo
        UNION
        SELECT 2
        ORDER BY COUNT(*)) AS x
FROM t1;
--#
-- source: t/union.test:1476
INSERT INTO t2 VALUES (1,10), (2,20);
--#
-- source: t/union.test:1479
SELECT MAX(a) FROM t2 GROUP BY b
UNION
SELECT MAX(a) FROM t2 GROUP BY b
ORDER BY max(a);
--#
-- source: t/union.test:1494
CREATE TABLE t1(g GEOMETRY, p POINT, l LINESTRING);
--#
-- source: t/union.test:1495
INSERT INTO t1 (p, l) VALUES (ST_GeomFromText('POINT(1 1)'),
                              ST_GeomFromText('LINESTRING(0 0,1 1,2 2)'));
--#
-- source: t/union.test:1498
SELECT ST_AsText(a) FROM (SELECT p AS a FROM t1 UNION SELECT l FROM t1) t;
--#
-- source: t/union.test:1499
CREATE TABLE t2 ENGINE=InnoDB SELECT a FROM
  (SELECT p AS a FROM t1 UNION SELECT l FROM t1) t;
--#
-- source: t/union.test:1505
CREATE TABLE geometries (
  g GEOMETRY,
  pt POINT,
  ls LINESTRING,
  py POLYGON,
  mpt MULTIPOINT,
  mls MULTILINESTRING,
  mpy MULTIPOLYGON,
  gc GEOMETRYCOLLECTION);
--#
-- source: t/union.test:1514
INSERT INTO geometries VALUES (
  ST_GeomFromText('POLYGON((0 0, 9 0, 9 9, 0 9, 0 0), (2 2, 4 2, 4 4, 2 2))'),
  ST_GeomFromText('POINT(0 0)'),
  ST_GeomFromText('LINESTRING(0 0, 10 10)'),
  ST_GeomFromText('POLYGON((0 0, 9 0, 9 9, 0 9, 0 0), (2 2, 4 2, 4 4, 2 2))'),
  ST_GeomFromText('MULTIPOINT(0 0, 1 1, 2 2)'),
  ST_GeomFromText('MULTILINESTRING((0 0, 10 10), (10 0, 0 10))'),
  ST_GeomFromText('MULTIPOLYGON(((0 0, 9 0, 9 9, 0 0)), '
                               '((2 2, 3 2, 3 3, 2 2)))'),
  ST_GeomFromText('GEOMETRYCOLLECTION(POINT(1 1), LINESTRING(2 2, 3 3), '
                                     'POLYGON((0 0, 9 0, 9 9, 0 9, 0 0)))'));
--#
-- source: t/union.test:1528
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT g AS a FROM geometries UNION SELECT g FROM geometries) t;
--#
-- source: t/union.test:1533
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT pt AS a FROM geometries UNION SELECT g FROM geometries) t;
--#
-- source: t/union.test:1538
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT ls AS a FROM geometries UNION SELECT g FROM geometries) t;
--#
-- source: t/union.test:1543
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT py AS a FROM geometries UNION SELECT g FROM geometries) t;
--#
-- source: t/union.test:1548
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT mpt AS a FROM geometries UNION SELECT g FROM geometries) t;
--#
-- source: t/union.test:1553
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT mls AS a FROM geometries UNION SELECT g FROM geometries) t;
--#
-- source: t/union.test:1558
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT mpy AS a FROM geometries UNION SELECT g FROM geometries) t;
--#
-- source: t/union.test:1563
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT gc AS a FROM geometries UNION SELECT g FROM geometries) t;
--#
-- source: t/union.test:1570
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT g AS a FROM geometries UNION SELECT pt FROM geometries) t;
--#
-- source: t/union.test:1575
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT pt AS a FROM geometries UNION SELECT pt FROM geometries) t;
--#
-- source: t/union.test:1580
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT ls AS a FROM geometries UNION SELECT pt FROM geometries) t;
--#
-- source: t/union.test:1585
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT py AS a FROM geometries UNION SELECT pt FROM geometries) t;
--#
-- source: t/union.test:1590
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT mpt AS a FROM geometries UNION SELECT pt FROM geometries) t;
--#
-- source: t/union.test:1595
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT mls AS a FROM geometries UNION SELECT pt FROM geometries) t;
--#
-- source: t/union.test:1600
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT mpy AS a FROM geometries UNION SELECT pt FROM geometries) t;
--#
-- source: t/union.test:1605
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT gc AS a FROM geometries UNION SELECT pt FROM geometries) t;
--#
-- source: t/union.test:1612
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT g AS a FROM geometries UNION SELECT ls FROM geometries) t;
--#
-- source: t/union.test:1617
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT pt AS a FROM geometries UNION SELECT ls FROM geometries) t;
--#
-- source: t/union.test:1622
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT ls AS a FROM geometries UNION SELECT ls FROM geometries) t;
--#
-- source: t/union.test:1627
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT py AS a FROM geometries UNION SELECT ls FROM geometries) t;
--#
-- source: t/union.test:1632
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT mpt AS a FROM geometries UNION SELECT ls FROM geometries) t;
--#
-- source: t/union.test:1637
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT mls AS a FROM geometries UNION SELECT ls FROM geometries) t;
--#
-- source: t/union.test:1642
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT mpy AS a FROM geometries UNION SELECT ls FROM geometries) t;
--#
-- source: t/union.test:1647
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT gc AS a FROM geometries UNION SELECT ls FROM geometries) t;
--#
-- source: t/union.test:1654
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT g AS a FROM geometries UNION SELECT py FROM geometries) t;
--#
-- source: t/union.test:1659
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT pt AS a FROM geometries UNION SELECT py FROM geometries) t;
--#
-- source: t/union.test:1664
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT ls AS a FROM geometries UNION SELECT py FROM geometries) t;
--#
-- source: t/union.test:1669
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT py AS a FROM geometries UNION SELECT py FROM geometries) t;
--#
-- source: t/union.test:1674
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT mpt AS a FROM geometries UNION SELECT py FROM geometries) t;
--#
-- source: t/union.test:1679
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT mls AS a FROM geometries UNION SELECT py FROM geometries) t;
--#
-- source: t/union.test:1684
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT mpy AS a FROM geometries UNION SELECT py FROM geometries) t;
--#
-- source: t/union.test:1689
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT gc AS a FROM geometries UNION SELECT py FROM geometries) t;
--#
-- source: t/union.test:1696
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT g AS a FROM geometries UNION SELECT mpt FROM geometries) t;
--#
-- source: t/union.test:1701
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT pt AS a FROM geometries UNION SELECT mpt FROM geometries) t;
--#
-- source: t/union.test:1706
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT ls AS a FROM geometries UNION SELECT mpt FROM geometries) t;
--#
-- source: t/union.test:1711
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT py AS a FROM geometries UNION SELECT mpt FROM geometries) t;
--#
-- source: t/union.test:1716
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT mpt AS a FROM geometries UNION SELECT mpt FROM geometries) t;
--#
-- source: t/union.test:1721
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT mls AS a FROM geometries UNION SELECT mpt FROM geometries) t;
--#
-- source: t/union.test:1726
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT mpy AS a FROM geometries UNION SELECT mpt FROM geometries) t;
--#
-- source: t/union.test:1731
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT gc AS a FROM geometries UNION SELECT mpt FROM geometries) t;
--#
-- source: t/union.test:1738
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT g AS a FROM geometries UNION SELECT mls FROM geometries) t;
--#
-- source: t/union.test:1743
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT pt AS a FROM geometries UNION SELECT mls FROM geometries) t;
--#
-- source: t/union.test:1748
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT ls AS a FROM geometries UNION SELECT mls FROM geometries) t;
--#
-- source: t/union.test:1753
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT py AS a FROM geometries UNION SELECT mls FROM geometries) t;
--#
-- source: t/union.test:1758
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT mpt AS a FROM geometries UNION SELECT mls FROM geometries) t;
--#
-- source: t/union.test:1763
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT mls AS a FROM geometries UNION SELECT mls FROM geometries) t;
--#
-- source: t/union.test:1768
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT mpy AS a FROM geometries UNION SELECT mls FROM geometries) t;
--#
-- source: t/union.test:1773
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT gc AS a FROM geometries UNION SELECT mls FROM geometries) t;
--#
-- source: t/union.test:1780
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT g AS a FROM geometries UNION SELECT mpy FROM geometries) t;
--#
-- source: t/union.test:1785
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT pt AS a FROM geometries UNION SELECT mpy FROM geometries) t;
--#
-- source: t/union.test:1790
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT ls AS a FROM geometries UNION SELECT mpy FROM geometries) t;
--#
-- source: t/union.test:1795
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT py AS a FROM geometries UNION SELECT mpy FROM geometries) t;
--#
-- source: t/union.test:1800
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT mpt AS a FROM geometries UNION SELECT mpy FROM geometries) t;
--#
-- source: t/union.test:1805
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT mls AS a FROM geometries UNION SELECT mpy FROM geometries) t;
--#
-- source: t/union.test:1810
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT mpy AS a FROM geometries UNION SELECT mpy FROM geometries) t;
--#
-- source: t/union.test:1815
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT gc AS a FROM geometries UNION SELECT mpy FROM geometries) t;
--#
-- source: t/union.test:1822
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT g AS a FROM geometries UNION SELECT gc FROM geometries) t;
--#
-- source: t/union.test:1827
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT pt AS a FROM geometries UNION SELECT gc FROM geometries) t;
--#
-- source: t/union.test:1832
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT ls AS a FROM geometries UNION SELECT gc FROM geometries) t;
--#
-- source: t/union.test:1837
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT py AS a FROM geometries UNION SELECT gc FROM geometries) t;
--#
-- source: t/union.test:1842
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT mpt AS a FROM geometries UNION SELECT gc FROM geometries) t;
--#
-- source: t/union.test:1847
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT mls AS a FROM geometries UNION SELECT gc FROM geometries) t;
--#
-- source: t/union.test:1852
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT mpy AS a FROM geometries UNION SELECT gc FROM geometries) t;
--#
-- source: t/union.test:1857
CREATE TABLE t1 ENGINE=InnoDB SELECT a FROM
  (SELECT gc AS a FROM geometries UNION SELECT gc FROM geometries) t;
--#
-- source: t/union.test:1862
DROP TABLE geometries;
--#
-- source: t/union.test:1868
CREATE TABLE t1(a INT) engine=innodb;
--#
-- source: t/union.test:1869
CREATE TABLE t2(a SET('a'))engine=innodb;
--#
-- source: t/union.test:1874
SELECT a FROM (SELECT a FROM t2) t1
UNION ALL
SELECT 1 FROM t1;
--#
-- source: t/union.test:1885
SELECT COUNT(*) FROM (SELECT NULL UNION SELECT POINT(1,1)) AS dt;
--#
-- source: t/union.test:1895
(SELECT c1 FROM t1) UNION ALL
(SELECT c1 FROM t1) LIMIT 2;
--#
-- source: t/union.test:1899
(SELECT SQL_CALC_FOUND_ROWS c1 FROM t1) UNION ALL
(SELECT c1 FROM t1) LIMIT 2;
--#
-- source: t/union.test:1903
(SELECT c1 FROM t1 LIMIT 1) UNION ALL
(SELECT c1 FROM t1 LIMIT 3) LIMIT 2;
--#
-- source: t/union.test:1907
(SELECT c1 FROM t1 LIMIT 1) UNION ALL
(SELECT c1 FROM t1 LIMIT 1) LIMIT 3;
--#
-- source: t/union.test:1911
(SELECT c1 FROM t1 LIMIT 3) UNION ALL
(SELECT c1 FROM t1 LIMIT 3) LIMIT 1 OFFSET 4;
--#
-- source: t/union.test:1915
(SELECT c1 FROM t1 LIMIT 1) UNION ALL
(SELECT c1 FROM t1 LIMIT 1) LIMIT 1 OFFSET 2;
--#
-- source: t/union.test:1930
SELECT * FROM t1 UNION ALL SELECT * FROM t1;
--#
-- source: t/union.test:1931
SHOW STATUS LIKE "handler_write";
--#
-- source: t/union.test:1933
INSERT INTO t2
SELECT * FROM t1 UNION ALL SELECT * FROM t1;
--#
-- source: t/union.test:1939
INSERT INTO t2
SELECT * FROM (SELECT * FROM t1 UNION ALL SELECT * FROM t1) AS dt;
--#
-- source: t/union.test:1951
SELECT 1 UNION ALL SELECT 2;
--#
-- source: t/union.test:1954
SHOW STATUS LIKE 'Created_tmp_%tables';
--#
-- source: t/union.test:1957
SELECT 1 UNION DISTINCT SELECT 2;
--#
-- source: t/union.test:1979
CREATE TABLE t1(
  a tinyint(4) DEFAULT NULL,
  b int(11) DEFAULT NULL,
  c bigint(20) DEFAULT NULL
);
--#
-- source: t/union.test:1985
CREATE VIEW v1 AS SELECT t1.a AS a, t1.b AS b,t1.c AS c, 1 AS
`1`, 1 AS `Name_exp_1`, 1 AS `Name_exp_1_1` FROM t1 UNION SELECT -(1) AS `-1`,
-(1) AS `-1`, -(1) AS `-1`, -(1) AS `-1`, -(1) AS `-1`, -(1) AS `-1`;
--#
-- source: t/union.test:1989
CREATE VIEW v2 AS SELECT 1 AS `1`, 1 AS `Name_exp_1`, 1 AS `Name_exp_1_1`,
-(1) AS `-1`, -(1) AS `Name_exp_-1`, -(1) AS `Name_exp_1_-1`;
--#
-- source: t/union.test:1992
CREATE VIEW v3 AS SELECT t1.a AS a, t1.b AS b, t1.c AS c FROM t1;
--#
-- source: t/union.test:1996
DESCRIBE v3;
--#
-- source: t/union.test:2008
CREATE TABLE `t1` (`date` date NOT NULL);
--#
-- source: t/union.test:2010
INSERT INTO t1 VALUES ('2017-03-02'), ('2017-06-22');
--#
-- source: t/union.test:2012
CREATE TABLE IF NOT EXISTS t2 AS
SELECT * FROM t1
UNION
SELECT * FROM t1;
--#
-- source: t/union.test:2024
CREATE TABLE t1 (
i1 INT NOT NULL,
i2 INT NOT NULL DEFAULT '1234',

i3 INT,
i4 INT DEFAULT NULL,
i5 INT DEFAULT '5678',
d1 date NOT NULL,
d2 date NOT NULL DEFAULT '2018-01-25',
d3 date,
d4 date DEFAULT NULL,
d5 date DEFAULT '2017-11-14',
g1 geometry
);
--#
-- source: t/union.test:2051
SELECT @@SQL_MODE;
--#
-- source: t/union.test:2062
CREATE TEMPORARY TABLE t2 AS
  SELECT * FROM t1
  UNION
  SELECT * FROM t1;
--#
-- source: t/union.test:2071
CREATE TEMPORARY TABLE t2 AS
  SELECT * FROM t1
  UNION ALL
  SELECT * FROM t1;
--#
-- source: t/union.test:2107
SELECT ST_GEOMFROMTEXT('POINT(0 0)')
UNION
SELECT * FROM (SELECT NULL) AS a;
--#
-- source: t/union.test:2118
SELECT _utf8mb4 'a' UNION SELECT a FROM t;
--#
-- source: t/union.test:2128
PREPARE stmt FROM "SELECT 'foo' UNION ALL SELECT ?";
--#
-- source: t/union.test:2130
EXECUTE stmt USING @param;
--#
-- source: t/union.test:2137
PREPARE stmt FROM 'SELECT "foo", "foo2" UNION SELECT CONVERT("bar" USING utf8mb3), "bar2" UNION SELECT "foobar", CONVERT("foobar2" USING utf8mb3)';
--#
-- source: t/union.test:2156
SELECT a, a, SUM(a) FROM t2 UNION ALL SELECT a, a+0, MIN(a) FROM v1;
--#
-- source: t/union.test:2168
CREATE TABLE t1 (f1 VARCHAR(1));
--#
-- source: t/union.test:2169
INSERT INTO t1 VALUES ('t'),('a');
--#
-- source: t/union.test:2171
SELECT COUNT(DISTINCT f1) FROM t1 WHERE (
	SELECT MAX(f1) FROM t1 WHERE f1 NOT IN ( SELECT 5 UNION SELECT 5 )
) IS NOT NULL;
--#
-- source: t/union.test:2185
CREATE INDEX i1 ON t1 (f1);
--#
-- source: t/union.test:2188
INSERT INTO t1 VALUES ('d');
--#
-- source: t/union.test:2189
INSERT INTO t2 VALUES ('d');
--#
-- source: t/union.test:2192
SELECT t1.f1 FROM t1 LEFT JOIN t2 ON EXISTS ( SELECT * FROM t1, t2 )
UNION ALL
SELECT t1.f1 FROM t1;
--#
-- source: t/union.test:2205
INSERT INTO t1 SELECT a+1 FROM t1;
--#
-- source: t/union.test:2213
SHOW STATUS LIKE "HANDLER_READ%";
--#
-- source: t/union.test:2215
SELECT * FROM t1 UNION ALL SELECT * FROM t1 LIMIT 1;
--#
-- source: t/union.test:2218
SELECT * FROM t1 UNION DISTINCT SELECT * FROM t1 LIMIT 1;
--#
-- source: t/union.test:2222
( SELECT *, 'a' FROM t1 LIMIT 10 )
 UNION ALL ( SELECT *, 'b' FROM t1 LIMIT 10 ) LIMIT 3;
--#
-- source: t/union.test:2236
CREATE TABLE t1 (
  pk INTEGER NOT NULL,
  b BLOB,
  PRIMARY KEY (pk)
);
--#
-- source: t/union.test:2242
INSERT INTO t1 VALUES (1,'');
--#
-- source: t/union.test:2245
SELECT * FROM ( SELECT * FROM t1 WHERE pk=1 UNION SELECT * FROM t1 WHERE FALSE ) d1;
--#
-- source: t/union.test:2254
CREATE TABLE t1(id INTEGER SIGNED);
--#
-- source: t/union.test:2255
CREATE TABLE t2(id INTEGER UNSIGNED);
--#
-- source: t/union.test:2257
INSERT INTO t1(id) VALUES (2000000000);
--#
-- source: t/union.test:2258
INSERT INTO t2(id) VALUES (4000000000);
--#
-- source: t/union.test:2260
SELECT id FROM t2 UNION ALL SELECT id FROM t1;
--#
-- source: t/union.test:2261
SELECT MAX(id) FROM t2 UNION ALL SELECT MAX(id) FROM t1;
--#
-- source: t/union.test:2262
SELECT id FROM t1 UNION ALL SELECT id FROM t2;
--#
-- source: t/union.test:2263
SELECT MAX(id) FROM t1 UNION ALL SELECT MAX(id) FROM t2;
--#
-- source: t/union.test:2267
CREATE TABLE t1(
  ts TINYINT SIGNED,
  tu TINYINT UNSIGNED,
  ss SMALLINT SIGNED,
  su SMALLINT UNSIGNED,
  ms MEDIUMINT SIGNED,
  mu MEDIUMINT UNSIGNED,
  ls INTEGER SIGNED,
  lu INTEGER UNSIGNED,
  bs BIGINT SIGNED,
  bu BIGINT UNSIGNED
);
--#
-- source: t/union.test:2280
INSERT INTO t1 VALUES
 (-128, 0, -32768, 0, -8388608, 0, -2147483648, 0, -9223372036854775808, 0),
 (127, 255, 32767, 65535, 8388607, 16777215, 2147483647, 4294967295,
  9223372036854775807, 18446744073709551615);
--#
-- source: t/union.test:2286
SELECT ts, ss, ms, ls, bs, tu, su, mu, lu, bu,
       ts AS a, ss AS b, ms AS c, ls AS d, bs AS e,
       tu AS f, su AS g, mu AS h, lu AS i, bu AS j
FROM t1
UNION ALL
SELECT ts, ss, ms, ls, bs, tu, su, mu, lu, bu,
       tu, su, mu, lu, bu, ts, ss, ms, ls, bs
FROM t1;
--#
-- source: t/union.test:2337
EXPLAIN FORMAT=TREE SELECT 1 UNION SELECT 1 LIMIT 0;
--#
-- source: t/union.test:2338
SELECT 1 UNION SELECT 1 LIMIT 0;
--#
-- source: t/union.test:2359
SELECT * FROM s UNION ALL
             SELECT * FROM t;
--#
-- source: t/union.test:2371
SELECT * FROM s UNION ALL
             SELECT * FROM t ORDER BY a;
--#
-- source: t/union.test:2393
SELECT * FROM s UNION ALL
             SELECT * FROM t ORDER BY a LIMIT 11;
--#
-- source: t/union.test:2417
SELECT * FROM s ORDER BY a LIMIT 11)
             ORDER BY -a;
--#
-- source: t/union.test:2429
SELECT * FROM s ORDER BY a LIMIT 11)
             ORDER BY -a LIMIT 4 OFFSET 1;
--#
-- source: t/union.test:2441
(SELECT * FROM s LIMIT 1) ) a;
--#
-- source: t/union.test:2455
((SELECT SQL_CALC_FOUND_ROWS * FROM r ORDER BY a LIMIT 5) ORDER BY -a LIMIT 4) ORDER BY a LIMIT 3;
--#
-- source: t/union.test:2460
(((SELECT * FROM t ORDER BY a LIMIT 5) ORDER BY -a LIMIT 3) ORDER BY a LIMIT 2) UNION ALL
(((SELECT * FROM t ORDER BY a LIMIT 5) ORDER BY -a LIMIT 3) ORDER BY a LIMIT 2);
--#
-- source: t/union.test:2473
(((SELECT * FROM t ORDER BY a LIMIT 5) ORDER BY -a LIMIT 3) ORDER BY a LIMIT 2) UNION DISTINCT
(((SELECT * FROM t ORDER BY a LIMIT 5) ORDER BY -a LIMIT 3) ORDER BY a LIMIT 2);
--#
-- source: t/union.test:2487
((((SELECT * FROM t ORDER BY a LIMIT 5) ORDER BY -a LIMIT 3) ORDER BY a LIMIT 2) UNION ALL
(((SELECT * FROM t ORDER BY a LIMIT 5) ORDER BY -a LIMIT 3) ORDER BY a LIMIT 2)) ORDER BY a LIMIT 3;
--#
-- source: t/union.test:2503
(SELECT * FROM r UNION DISTINCT SELECT * FROM t ORDER BY a LIMIT 3) UNION ALL
   (SELECT * FROM r UNION DISTINCT SELECT * FROM t ORDER BY -a LIMIT 5);
--#
-- source: t/union.test:2518
(SELECT * FROM r UNION DISTINCT SELECT * FROM t) UNION ALL
    (SELECT * FROM r UNION ALL SELECT * FROM t);
--#
-- source: t/union.test:2531
(SELECT * FROM r UNION DISTINCT SELECT * FROM t) UNION ALL
    (SELECT * FROM r UNION DISTINCT SELECT * FROM t);
--#
-- source: t/union.test:2545
(SELECT * FROM r UNION DISTINCT SELECT * FROM t) UNION ALL
    (SELECT * FROM r UNION ALL SELECT * FROM r UNION DISTINCT SELECT * FROM t);
--#
-- source: t/union.test:2558
(SELECT * FROM r UNION DISTINCT SELECT * FROM s) UNION ALL
    (SELECT * FROM r UNION DISTINCT SELECT * FROM t) UNION ALL
    (SELECT * FROM t);
--#
-- source: t/union.test:2572
(SELECT * FROM r UNION DISTINCT SELECT * FROM s) UNION
    (SELECT * FROM r UNION DISTINCT SELECT * FROM t) UNION ALL
    (SELECT * FROM t);
--#
-- source: t/union.test:2586
(SELECT * FROM r UNION DISTINCT SELECT * FROM s) UNION ALL
    (SELECT * FROM r UNION DISTINCT SELECT * FROM t) UNION
    (SELECT * FROM t);
--#
-- source: t/union.test:2600
(SELECT * FROM r UNION DISTINCT SELECT * FROM s) UNION ALL
    (SELECT * FROM r UNION DISTINCT SELECT * FROM t) UNION
    (SELECT * FROM r UNION DISTINCT SELECT * FROM s);
--#
-- source: t/union.test:2615
(SELECT * FROM r UNION DISTINCT SELECT * FROM s) UNION ALL
    (SELECT * FROM r UNION DISTINCT SELECT * FROM t) UNION
    (SELECT * FROM r UNION ALL SELECT * FROM s);
--#
-- source: t/union.test:2629
(SELECT * FROM r UNION DISTINCT SELECT * FROM s) UNION ALL
    (SELECT * FROM r UNION DISTINCT SELECT * FROM t) UNION ALL
    (SELECT * FROM r UNION DISTINCT SELECT * FROM s);
--#
-- source: t/union.test:2643
(SELECT * FROM r UNION DISTINCT SELECT * FROM s) UNION ALL
    (SELECT * FROM r UNION ALL SELECT * FROM t) UNION ALL
    (SELECT * FROM r UNION ALL SELECT * FROM s);
--#
-- source: t/union.test:2656
(SELECT * FROM r UNION ALL SELECT * FROM s) UNION ALL
    (SELECT * FROM r UNION ALL SELECT * FROM t) UNION ALL
    (SELECT * FROM r UNION ALL SELECT * FROM s);
--#
-- source: t/union.test:2688
(SELECT * FROM r UNION SELECT * FROM s ORDER BY 1 LIMIT 1) UNION ALL
  (SELECT * FROM r UNION SELECT * FROM s ORDER BY 1 LIMIT 1);
--#
-- source: t/union.test:2696
(SELECT * FROM r UNION ALL      SELECT * FROM s ORDER BY 1 LIMIT 1) UNION ALL
  (SELECT * FROM r UNION DISTINCT SELECT * FROM s ORDER BY 1 LIMIT 1);
--#
-- source: t/union.test:2704
(SELECT * FROM r UNION DISTINCT SELECT * FROM s ORDER BY 1 LIMIT 1) UNION ALL
  (SELECT * FROM r UNION ALL      SELECT * FROM s ORDER BY 1 LIMIT 1);
--#
-- source: t/union.test:2712
(SELECT * FROM r UNION ALL SELECT * FROM s ORDER BY 1 LIMIT 1) UNION ALL
  (SELECT * FROM r UNION ALL SELECT * FROM s ORDER BY 1 LIMIT 1);
--#
-- source: t/union.test:2720
(SELECT * FROM r UNION DISTINCT  SELECT * FROM s ORDER BY 1 LIMIT 1) UNION DISTINCT
  (SELECT * FROM r UNION ALL       SELECT * FROM s ORDER BY 1 LIMIT 1);
--#
-- source: t/union.test:2728
(SELECT * FROM r UNION ALL      SELECT * FROM s ORDER BY 1 LIMIT 1) UNION DISTINCT
  (SELECT * FROM r UNION DISTINCT SELECT * FROM s ORDER BY 1 LIMIT 1);
--#
-- source: t/union.test:2736
(SELECT * FROM r UNION DISTINCT SELECT * FROM s ORDER BY 1 LIMIT 1) UNION DISTINCT
  (SELECT * FROM r UNION DISTINCT SELECT * FROM s ORDER BY 1 LIMIT 1);
--#
-- source: t/union.test:2745
(SELECT * FROM r UNION DISTINCT SELECT * FROM s ORDER BY 1) UNION DISTINCT
  (SELECT * FROM r UNION DISTINCT SELECT * FROM s ORDER BY 1);
--#
-- source: t/union.test:2755
(SELECT * FROM r
      UNION SELECT * FROM s ORDER BY a LIMIT 5);
--#
-- source: t/union.test:2782
(SELECT 1 AS col1 UNION SELECT 2) UNION
  (SELECT 1 UNION SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 3);
--#
-- source: t/union.test:2794
(SELECT 1 UNION SELECT 2) UNION ALL (SELECT 1 UNION SELECT 1) ORDER BY 1;
--#
-- source: t/union.test:2806
(SELECT 1 UNION SELECT 1) UNION ALL (SELECT 1 UNION SELECT 1) ORDER BY 1;
--#
-- source: t/union.test:2823
INSERT INTO t1 VALUES (0,0), (1,1), (2,2);
--#
-- source: t/union.test:2827
EXPLAIN FORMAT=TREE (SELECT b FROM t1 UNION SELECT b FROM t1)
UNION ALL SELECT b FROM t1;
--#
-- source: t/union.test:2834
CREATE TABLE t1 (c1 INTEGER);
--#
-- source: t/union.test:2836
INSERT INTO t1 (c1)
SELECT 2 UNION SELECT 1
ON DUPLICATE KEY UPDATE c1 = 1 IN (SELECT 1);
--#
-- source: t/union.test:2845
CREATE TABLE t
SELECT 'AAA' AS a, '' AS b, '' AS c
UNION ALL
SELECT 'BBB', 'b', '';
--#
-- source: t/union.test:2850
DESCRIBE t;
--#
-- source: t/union.test:2858
CREATE TABLE t (c0 TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_romanian_ci);
--#
-- source: t/union.test:2860
CREATE TABLE r (c0 TEXT CHARACTER SET utf16 COLLATE utf16_bin);
--#
-- source: t/union.test:2862
CREATE TABLE e (c0 INTEGER);
--#
-- source: t/union.test:2866
DROP TABLE t, r, e;
--#
-- source: t/union_myisam.test:11
CREATE TABLE t1 (
  `pseudo` char(35) NOT NULL default '',
  `pseudo1` char(35) NOT NULL default '',
  `same` tinyint(1) unsigned NOT NULL default '1',
  PRIMARY KEY  (`pseudo1`),
  KEY `pseudo` (`pseudo`)
) ENGINE=MyISAM;
--#
-- source: t/union_myisam.test:18
INSERT INTO t1 (pseudo,pseudo1,same) VALUES ('joce', 'testtt', 1),('joce', 'tsestset', 1),('dekad', 'joce', 1);
--#
-- source: t/union_myisam.test:19
SELECT pseudo FROM t1 WHERE pseudo1='joce' UNION SELECT pseudo FROM t1 WHERE pseudo='joce';
--#
-- source: t/union_myisam.test:20
SELECT pseudo1 FROM t1 WHERE pseudo1='joce' UNION SELECT pseudo1 FROM t1 WHERE pseudo='joce';
--#
-- source: t/union_myisam.test:21
SELECT * FROM t1 WHERE pseudo1='joce' UNION SELECT * FROM t1 WHERE pseudo='joce' order by pseudo desc,pseudo1 desc;
--#
-- source: t/union_myisam.test:22
SELECT pseudo1 FROM t1 WHERE pseudo='joce' UNION SELECT pseudo FROM t1 WHERE pseudo1='joce';
--#
-- source: t/union_myisam.test:23
SELECT pseudo1 FROM t1 WHERE pseudo='joce' UNION ALL SELECT pseudo FROM t1 WHERE pseudo1='joce';
--#
-- source: t/union_myisam.test:24
SELECT pseudo1 FROM t1 WHERE pseudo='joce' UNION SELECT 1;
--#
-- source: t/union_myisam.test:30
CREATE TABLE t1 (  id int(3) unsigned default '0') ENGINE=MyISAM;
--#
-- source: t/union_myisam.test:31
INSERT INTO t1 (id) VALUES("1");
--#
-- source: t/union_myisam.test:32
CREATE TABLE t2 ( id int(3) unsigned default '0',  id_master int(5) default '0',  text1 varchar(5) default NULL,  text2 varchar(5) default NULL) ENGINE=MyISAM;
--#
-- source: t/union_myisam.test:33
INSERT INTO t2 (id, id_master, text1, text2) VALUES("1", "1",
"foo1", "bar1");
--#
-- source: t/union_myisam.test:35
INSERT INTO t2 (id, id_master, text1, text2) VALUES("2", "1",
"foo2", "bar2");
--#
-- source: t/union_myisam.test:37
INSERT INTO t2 (id, id_master, text1, text2) VALUES("3", "1", NULL,
"bar3");
--#
-- source: t/union_myisam.test:39
INSERT INTO t2 (id, id_master, text1, text2) VALUES("4", "1",
"foo4", "bar4");
--#
-- source: t/union_myisam.test:42
SELECT 1 AS id_master, 1 AS id, NULL AS text1, 'ABCDE' AS text2 UNION SELECT id_master, t2.id, text1, text2 FROM t1 LEFT JOIN t2 ON t1.id = t2.id_master;
--#
-- source: t/union_myisam.test:44
SELECT 1 AS id_master, 1 AS id, 'ABCDE' AS text1, 'ABCDE' AS text2 UNION SELECT id_master, t2.id, text1, text2 FROM t1 LEFT JOIN t2 ON t1.id = t2.id_master;
--#
-- source: t/union_myisam.test:50
create table t1 (   RID int(11) not null default '0',   IID int(11) not null default '0',    nada varchar(50)  not null,NAME varchar(50) not null,PHONE varchar(50) not null) engine=MyISAM;
--#
-- source: t/union_myisam.test:51
insert into t1 ( RID,IID,nada,NAME,PHONE) values (1, 1, 'main', 'a', '111'), (2, 1, 'main', 'b', '222'), (3, 1, 'main', 'c', '333'), (4, 1, 'main', 'd', '444'), (5, 1, 'main', 'e', '555'), (6, 2, 'main', 'c', '333'), (7, 2, 'main', 'd', '454'), (8, 2, 'main', 'e', '555'), (9, 2, 'main', 'f', '666'), (10, 2, 'main', 'g', '777');
--#
-- source: t/union_myisam.test:53
select A.NAME, A.PHONE, B.NAME, B.PHONE from t1 A left join t1 B on A.NAME = B.NAME and B.IID = 2 where A.IID = 1 and (A.PHONE <> B.PHONE or B.NAME is null) union select A.NAME, A.PHONE, B.NAME, B.PHONE from t1 B left join t1 A on B.NAME = A.NAME and A.IID = 1 where B.IID = 2 and (A.PHONE <> B.PHONE or A.NAME is null);
--#
-- source: t/union_myisam.test:58
create table t1 (a varchar(5)) engine=myisam;
--#
-- source: t/union_myisam.test:59
create table t2 engine=myisam select * from t1 union select 'abcdefghijkl';
--#
-- source: t/unique_option_prefixes.test:16
SELECT * FROM wl6951;
--#
-- source: t/unix_wait_timeout.test:13
SET @is_old_connection = 1;
--#
-- source: t/unix_wait_timeout.test:14
SELECT @is_old_connection;
--#
-- source: t/unix_wait_timeout.test:29
SELECT "Unix domain socket will hit wait_timeout with reconnect, still succeed as reconnect is enabled.";
--#
-- source: t/upd_del_single_to_multi.test:3
create table t1(a int) engine=innodb;
--#
-- source: t/upd_del_single_to_multi.test:4
create table t2(a int) engine=innodb;
--#
-- source: t/upd_del_single_to_multi.test:5
insert into t1 values(10),(11),(12),(13),(14),(15),(16);
--#
-- source: t/upd_del_single_to_multi.test:6
insert into t2 values(100),(11),(120);
--#
-- source: t/upd_del_single_to_multi.test:15
explain format=tree update t1 set t1.a=3 where a=(select a from t2);
--#
-- source: t/upd_del_single_to_multi.test:16
explain update t1 set t1.a=3 where a=(select a from t2);
--#
-- source: t/upd_del_single_to_multi.test:18
explain format=tree delete from t1 where a=(select a from t2);
--#
-- source: t/upd_del_single_to_multi.test:19
explain delete from t1 where a=(select a from t2);
--#
-- source: t/upd_del_single_to_multi.test:26
explain update t1 set t1.a=3 where a in (select a from t2);
--#
-- source: t/upd_del_single_to_multi.test:27
update t1 set t1.a=3 where a in (select a from t2);
--#
-- source: t/upd_del_single_to_multi.test:35
explain delete from t1 where a in (select a from t2);
--#
-- source: t/upd_del_single_to_multi.test:36
delete from t1 where a in (select a from t2);
--#
-- source: t/upd_del_single_to_multi.test:55
insert into t1 values(10),(11),(12);
--#
-- source: t/upd_del_single_to_multi.test:69
explain format=tree update t1 set t1.a=3 where a in (select   a from t2);
--#
-- source: t/upd_del_single_to_multi.test:72
explain format=tree delete from t1 where a in (select   a from t2);
--#
-- source: t/upd_del_single_to_multi.test:86
alter table t2 engine=myisam;
--#
-- source: t/upd_del_single_to_multi.test:110
alter table t1 engine=memory;
--#
-- source: t/upd_del_single_to_multi.test:111
alter table t2 engine=memory;
--#
-- source: t/upd_del_single_to_multi.test:138
set transaction isolation level repeatable read;
--#
-- source: t/update.test:13
create table t1 (a int auto_increment , primary key (a));
--#
-- source: t/update.test:14
insert into t1 values (NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL);
--#
-- source: t/update.test:15
update t1 set a=a+10 where a > 34;
--#
-- source: t/update.test:16
update t1 set a=a+100 where a > 0;
--#
-- source: t/update.test:17
update t1 set a=a+100 limit 0;
--#
-- source: t/update.test:18
explain update t1 set a=a+100 limit 0;
--#
-- source: t/update.test:21
update t1 set a=a+100 where a=1 and a=2;
--#
-- source: t/update.test:23
update t1 set a=b+100 where a=1 and a=2;
--#
-- source: t/update.test:25
update t1 set a=b+100 where c=1 and a=2;
--#
-- source: t/update.test:27
update t1 set d=a+100 where a=1;
--#
-- source: t/update.test:31
CREATE TABLE t1
 (
 place_id int (10) unsigned NOT NULL,
 shows int(10) unsigned DEFAULT '0' NOT NULL,
 ishows int(10) unsigned DEFAULT '0' NOT NULL,
 ushows int(10) unsigned DEFAULT '0' NOT NULL,
 clicks int(10) unsigned DEFAULT '0' NOT NULL,
 iclicks int(10) unsigned DEFAULT '0' NOT NULL,
 uclicks int(10) unsigned DEFAULT '0' NOT NULL,
 ts timestamp,
 PRIMARY KEY (place_id,ts)
 );
--#
-- source: t/update.test:44
INSERT INTO t1 (place_id,shows,ishows,ushows,clicks,iclicks,uclicks,ts)
VALUES (1,0,0,0,0,0,0,20000928174434);
--#
-- source: t/update.test:46
UPDATE t1 SET shows=shows+1,ishows=ishows+1,ushows=ushows+1,clicks=clicks+1,iclicks=iclicks+1,uclicks=uclicks+1 WHERE place_id=1 AND ts>="2000-09-28 00:00:00";
--#
-- source: t/update.test:47
select place_id,shows from t1;
--#
-- source: t/update.test:54
create table t1 (a int not null, b int not null, key (a));
--#
-- source: t/update.test:55
insert into t1 values (1,1),(1,2),(1,3),(3,1),(3,2),(3,3),(3,1),(3,2),(3,3),(2,1),(2,2),(2,3);
--#
-- source: t/update.test:56
SET @tmp=0;
--#
-- source: t/update.test:57
update t1 set b=(@tmp:=@tmp+1) order by a;
--#
-- source: t/update.test:58
update t1 set b=99 where a=1 order by b asc limit 1;
--#
-- source: t/update.test:60
update t1 set b=100 where a=1 order by b desc limit 2;
--#
-- source: t/update.test:61
update t1 set a=a+10+b where a=1 order by b;
--#
-- source: t/update.test:63
create table t2 (a int not null, b int not null);
--#
-- source: t/update.test:64
insert into t2 values (1,1),(1,2),(1,3);
--#
-- source: t/update.test:65
update t1 set b=(select distinct 1 from (select * from t2) a);
--#
-- source: t/update.test:72
create table t1 (F1 VARCHAR(30), F2 VARCHAR(30), F3 VARCHAR(30), cnt int, groupid int, KEY groupid_index (groupid));
--#
-- source: t/update.test:74
insert into t1 (F1,F2,F3,cnt,groupid) values ('0','0','0',1,6),
('0','1','2',1,5), ('0','2','0',1,3), ('1','0','1',1,2),
('1','2','1',1,1), ('1','2','2',1,1), ('2','0','1',2,4),
('2','2','0',1,7);
--#
-- source: t/update.test:78
delete from m1 using t1 m1,t1 m2 where m1.groupid=m2.groupid and (m1.cnt < m2.cnt or m1.cnt=m2.cnt and m1.F3>m2.F3);
--#
-- source: t/update.test:86
CREATE TABLE t1 ( 
   `colA` int(10) unsigned NOT NULL auto_increment,
   `colB` int(11) NOT NULL default '0',
   PRIMARY KEY  (`colA`)
);
--#
-- source: t/update.test:92
CREATE TABLE t2 (
  `colC` int(10) unsigned NOT NULL default '0',
  `colA` int(10) unsigned NOT NULL default '0',
  `colD` int(10) unsigned NOT NULL default '0',
  `colE` int(10) unsigned NOT NULL default '0',
  `colF` int(10) unsigned NOT NULL default '0',
  PRIMARY KEY  (`colC`,`colA`,`colD`,`colE`)
);
--#
-- source: t/update.test:100
INSERT INTO t2 VALUES (3,4433,10005,495,500);
--#
-- source: t/update.test:101
INSERT INTO t2 VALUES (3,4433,10005,496,500);
--#
-- source: t/update.test:102
INSERT INTO t2 VALUES (3,4433,10009,494,500);
--#
-- source: t/update.test:103
INSERT INTO t2 VALUES (3,4433,10011,494,500);
--#
-- source: t/update.test:104
INSERT INTO t2 VALUES (3,4433,10005,497,500);
--#
-- source: t/update.test:105
INSERT INTO t2 VALUES (3,4433,10013,489,500);
--#
-- source: t/update.test:106
INSERT INTO t2 VALUES (3,4433,10005,494,500);
--#
-- source: t/update.test:107
INSERT INTO t2 VALUES (3,4433,10005,493,500);
--#
-- source: t/update.test:108
INSERT INTO t2 VALUES (3,4433,10005,492,500);
--#
-- source: t/update.test:109
UPDATE IGNORE t2,t1 set t2.colE = t2.colE + 1,colF=0 WHERE t1.colA = t2.colA AND (t1.colB & 4096) > 0 AND (colE + 1) < colF;
--#
-- source: t/update.test:117
create table t1 (c1 int, c2 char(6), c3 int);
--#
-- source: t/update.test:118
create table t2 (c1 int, c2 char(6));
--#
-- source: t/update.test:119
insert into t1 values (1, "t1c2-1", 10), (2, "t1c2-2", 20);
--#
-- source: t/update.test:120
update t1 left join t2 on t1.c1 = t2.c1 set t2.c2 = "t2c2-1";
--#
-- source: t/update.test:121
update t1 left join t2 on t1.c1 = t2.c1 set t2.c2 = "t2c2-1" where t1.c3 = 10;
--#
-- source: t/update.test:127
create table t1 (id int not null auto_increment primary key, id_str varchar(32));
--#
-- source: t/update.test:128
insert into t1 (id_str) values ("test");
--#
-- source: t/update.test:129
update t1 set id_str = concat(id_str, id) where id = last_insert_id();
--#
-- source: t/update.test:137
create table t1 (a int, b char(255), key(a, b(20)));
--#
-- source: t/update.test:138
insert into t1 values (0, '1');
--#
-- source: t/update.test:139
update t1 set b = b + 1 where a = 0;
--#
-- source: t/update.test:148
create table t2(f3 int, f4 int);
--#
-- source: t/update.test:149
create index idx on t2(f3);
--#
-- source: t/update.test:150
insert into t1 values(1,0),(2,0);
--#
-- source: t/update.test:151
insert into t2 values(1,1),(2,2);
--#
-- source: t/update.test:152
UPDATE t1 SET t1.f2=(SELECT MAX(t2.f4) FROM t2 WHERE t2.f3=t1.f1);
--#
-- source: t/update.test:160
select DATABASE();
--#
-- source: t/update.test:162
update t1 set f1=1 where count(*)=1;
--#
-- source: t/update.test:165
delete from t1 where count(*)=1;
--#
-- source: t/update.test:169
create table t1 ( a int, b int default 0, index (a) );
--#
-- source: t/update.test:170
insert into t1 (a) values (0),(0),(0),(0),(0),(0),(0),(0);
--#
-- source: t/update.test:173
select a from t1 order by a limit 1;
--#
-- source: t/update.test:178
update t1 set a=9999 order by a limit 1;
--#
-- source: t/update.test:179
update t1 set b=9999 order by a limit 1;
--#
-- source: t/update.test:184
delete from t1 order by a, b desc limit 1;
--#
-- source: t/update.test:189
delete from t1 order by a desc, b desc limit 1;
--#
-- source: t/update.test:196
delete from t1 order by a limit 1;
--#
-- source: t/update.test:201
update t1 set a=a+10,b=1 order by a limit 3;
--#
-- source: t/update.test:202
update t1 set a=a+11,b=2 order by a limit 3;
--#
-- source: t/update.test:203
update t1 set a=a+12,b=3 order by a limit 3;
--#
-- source: t/update.test:212
create table t2 (f2 int);
--#
-- source: t/update.test:214
insert into t2 values(1),(1);
--#
-- source: t/update.test:216
update t1,t2 set f1=3,f2=3 where f1=f2 and f1=1;
--#
-- source: t/update.test:218
update t2 set f2=1;
--#
-- source: t/update.test:219
update t1 set f1=1 where f1=3;
--#
-- source: t/update.test:221
update t2,t1 set f1=3,f2=3 where f1=f2 and f1=1;
--#
-- source: t/update.test:229
create table t2 (a int, filler1 char(200), filler2 char(200), key(a));
--#
-- source: t/update.test:230
insert into t2 select A.a + 10*B.a, 'filler','filler' from t1 A, t1 B;
--#
-- source: t/update.test:232
update t2 set a=3 where a=2;
--#
-- source: t/update.test:240
create table t1(f1 int, `*f2` int);
--#
-- source: t/update.test:242
update t1 set `*f2`=1;
--#
-- source: t/update.test:250
update t1 set f2=1 order by f2;
--#
-- source: t/update.test:258
CREATE TABLE t1 (
  request_id int unsigned NOT NULL auto_increment,
  user_id varchar(12) default NULL,
  time_stamp datetime NOT NULL default '0000-00-00 00:00:00',
  ip_address varchar(15) default NULL,
  PRIMARY KEY (request_id),
  KEY user_id_2 (user_id,time_stamp)
);
--#
-- source: t/update.test:267
INSERT INTO t1 (user_id) VALUES ('user1');
--#
-- source: t/update.test:268
INSERT INTO t1(user_id) SELECT user_id FROM t1;
--#
-- source: t/update.test:278
SELECT user_id FROM t1 WHERE request_id=9999999999999;
--#
-- source: t/update.test:280
show status like '%Handler_read%';
--#
-- source: t/update.test:281
SELECT user_id FROM t1 WHERE request_id=999999999999999999999999999999;
--#
-- source: t/update.test:284
UPDATE t1 SET user_id=null WHERE request_id=9999999999999;
--#
-- source: t/update.test:287
UPDATE t1 SET user_id=null WHERE request_id=999999999999999999999999999999;
--#
-- source: t/update.test:297
CREATE TABLE t1 (

  a INT(11),
  quux decimal( 31, 30 ),

  UNIQUE KEY bar (a),
  KEY quux (quux)
);
--#
-- source: t/update.test:306
INSERT INTO
 t1 ( a, quux )
VALUES
    ( 1,    1 ),
    ( 2,  0.1 );
--#
-- source: t/update.test:312
INSERT INTO t1( a )
  SELECT @newA := 1 + a FROM t1 WHERE quux <= 0.1;
--#
-- source: t/update.test:329
create table t1 (id int, a int, key idx(a));
--#
-- source: t/update.test:330
create table t2 (id int unsigned not null auto_increment primary key, a int);
--#
-- source: t/update.test:331
insert into t2(a) values(1),(2),(3),(4),(5),(6),(7),(8);
--#
-- source: t/update.test:332
insert into t2(a) select a from t2;
--#
-- source: t/update.test:335
update t2 set a=id;
--#
-- source: t/update.test:340
select count(*) from t1 join t2 on (t1.a=t2.a);
--#
-- source: t/update.test:342
update t1 join t2 on (t1.a=t2.a) set t1.id=t2.id;
--#
-- source: t/update.test:361
update t2 set a=1;
--#
-- source: t/update.test:381
CREATE FUNCTION f1() RETURNS INT RETURN f1();
--#
-- source: t/update.test:386
UPDATE t1 SET i = 3 WHERE f1();
--#
-- source: t/update.test:388
UPDATE t1 SET i = f1();
--#
-- source: t/update.test:399
CREATE TABLE t1 (f1 INTEGER AUTO_INCREMENT, PRIMARY KEY (f1));
--#
-- source: t/update.test:404
ALTER TABLE t2 COMMENT = 'ABC';
--#
-- source: t/update.test:405
UPDATE t2, t1 SET t2.f1 = 2, t1.f1 = 9;
--#
-- source: t/update.test:406
ALTER TABLE t2 COMMENT = 'DEF';
--#
-- source: t/update.test:414
CREATE TABLE t1 ( a INT, KEY( a ) );
--#
-- source: t/update.test:416
CREATE VIEW v1 AS SELECT t11.a, t12.a AS b FROM t1 t11, t1 t12;
--#
-- source: t/update.test:420
UPDATE IGNORE v1 SET a = 1;
--#
-- source: t/update.test:431
DROP TABLE IF EXISTS t1, not_exists;
--#
-- source: t/update.test:437
CREATE FUNCTION f1() RETURNS INTEGER RETURN (SELECT 1 FROM not_exists);
--#
-- source: t/update.test:438
CREATE VIEW v1 AS SELECT pk FROM t1 WHERE f1() = 13;
--#
-- source: t/update.test:440
UPDATE v1 SET pk = 7 WHERE pk > 0;
--#
-- source: t/update.test:455
CREATE TABLE t2 (a CHAR(2), b CHAR(2), c CHAR(2), d CHAR(2),
                 INDEX idx (a,b(1),c)) ENGINE=INNODB;
--#
-- source: t/update.test:460
UPDATE t2 SET d = 10 WHERE b = 10 LIMIT 5;
--#
-- source: t/update.test:462
SET @binlog_handler_update= IF(@@global.log_bin AND @@global.binlog_format != 'STATEMENT', 1, 0);
--#
-- source: t/update.test:474
ALTER TABLE t2 DROP INDEX idx, ADD INDEX idx2 (a, b);
--#
-- source: t/update.test:477
UPDATE t2 SET c = 10 LIMIT 5;
--#
-- source: t/update.test:489
CREATE TABLE t1(
 a int,
 c int,
 e int,
 f int,
 g blob,
 h int,
 i int,
 j blob,
 unique key (g(221),c),
 unique key (c,a,j(148)),
 key (i)
) engine=innodb;
--#
-- source: t/update.test:511
CREATE TABLE t1 (a VARCHAR(50), b TEXT, c CHAR(50)) ENGINE=INNODB;
--#
-- source: t/update.test:513
INSERT INTO t1 (a, b, c) VALUES ('start trail', '', 'even longer string');
--#
-- source: t/update.test:514
UPDATE t1 SET b = a, a = 'inject';
--#
-- source: t/update.test:516
UPDATE t1 SET b = c, c = 'inject';
--#
-- source: t/update.test:517
SELECT c, b FROM t1;
--#
-- source: t/update.test:526
CREATE TABLE t1 (
a INTEGER,
b INTEGER,
c INTEGER,
d INTEGER,
KEY key1 (a,b,c)
);
--#
-- source: t/update.test:534
INSERT INTO t1 (a,b,c,d) VALUES (1, 1, 1, 4), (2, 2, 2, 5), (2, 3, 4, 7),
(3, 3, 3, 9), (4, 4, 4, 0), (5, 5, 5, 1), (5, 6, 7, 3), (5, 7, 9, 9);
--#
-- source: t/update.test:558
INSERT INTO t1 (a,b,c,d) VALUES (5, 5, 1, 1), (5, 5, 2, 1), (5, 5, 4, 1);
--#
-- source: t/update.test:630
CREATE TABLE t1 (a INT PRIMARY KEY, b DATE);
--#
-- source: t/update.test:632
UPDATE t1 SET b= NULL WHERE a < '00:38:47.008761';
--#
-- source: t/update.test:639
CREATE TABLE t1(
id INTEGER NOT NULL AUTO_INCREMENT,
token VARCHAR(255) DEFAULT NULL,
PRIMARY KEY (id),
KEY token (token)
)DEFAULT CHARSET=utf8mb3;
--#
-- source: t/update.test:646
INSERT INTO t1 VALUES (1, "abc"), (2, "def");
--#
-- source: t/update.test:649
UPDATE t1 SET token = X'ad';
--#
-- source: t/update.test:677
UPDATE t1 SET a=1 ORDER BY CAST('invalid' AS DATETIME);
--#
-- source: t/update.test:682
SET SESSION TRANSACTION ISOLATION LEVEL SERIALIZABLE;
--#
-- source: t/update.test:693
CREATE TABLE t1 (f1 INT PRIMARY KEY, f2 INT CHECK (f2 < 400));
--#
-- source: t/update.test:695
CREATE VIEW v2 AS SELECT * FROM t2 WHERE f2 < 400 WITH CHECK OPTION;
--#
-- source: t/update.test:696
INSERT INTO t1 VALUES (1, 10), (2, 20);
--#
-- source: t/update.test:697
INSERT INTO t2 VALUES (1, 10), (2, 20);
--#
-- source: t/update.test:701
UPDATE IGNORE t1 SET f2 = 400;
--#
-- source: t/update.test:704
UPDATE IGNORE v2 SET f2 = 400;
--#
-- source: t/update.test:707
UPDATE IGNORE v2 STRAIGHT_JOIN (SELECT 1) AS t0 SET f2 = 400;
--#
-- source: t/update.test:713
UPDATE IGNORE t2 SET f2 = 400;
--#
-- source: t/update.test:721
CREATE TABLE t1(a INTEGER, b INTEGER AS (a));
--#
-- source: t/update.test:723
EXPLAIN
UPDATE t1 JOIN t2 USING(a) SET t2.a=t2.a+1 WHERE t1.b>0;
--#
-- source: t/update.test:733
CREATE VIEW vmat2 AS SELECT DISTINCT * FROM t2;
--#
-- source: t/update.test:735
CREATE VIEW vtr AS
SELECT * FROM t1 JOIN vmat2 AS dt2 ON t1.a1=dt2.a2;
--#
-- source: t/update.test:738
UPDATE vtr SET b1=b1+1 WHERE a1=1;
--#
-- source: t/update.test:741
UPDATE vtr SET b2=b2+1 WHERE a2=1;
--#
-- source: t/update.test:743
DROP VIEW vtr, vmat2;
--#
-- source: t/update.test:748
CREATE TABLE g(c INTEGER, b INTEGER);
--#
-- source: t/update.test:750
UPDATE t SET a=1 WHERE EXISTS(SELECT b FROM g WHERE 1 NOT LIKE c FOR UPDATE);
--#
-- source: t/update.test:751
DROP TABLE g, t;
--#
-- source: t/update.test:757
CREATE TABLE t1(i int primary key, c1 tinytext, c2 text);
--#
-- source: t/update.test:759
INSERT INTO t1 VALUES (-1, 'twofiftyfive', '012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234');
--#
-- source: t/update.test:760
INSERT INTO t1 VALUES(0,'zero',
'0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345');
--#
-- source: t/update.test:762
INSERT INTO t1 VALUES (1, 'one', '01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456');
--#
-- source: t/update.test:763
INSERT INTO t1 VALUES (2, 'two', '012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567');
--#
-- source: t/update.test:766
UPDATE t1 SET c1 = c2 WHERE i = -1;
--#
-- source: t/update.test:770
UPDATE t1 SET c1 = c2 WHERE i = 0;
--#
-- source: t/update.test:773
UPDATE IGNORE t1 SET c1 = c2 WHERE i = 1;
--#
-- source: t/update.test:777
UPDATE t1 SET c1 = c2 WHERE i = 2;
--#
-- source: t/update.test:778
SET SESSION sql_mode = DEFAULT;
--#
-- source: t/update.test:780
DROP TABlE t1;
--#
-- source: t/update_myisam.test:11
CREATE TABLE t1 (
  lfdnr int(10) unsigned NOT NULL default '0',
  ticket int(10) unsigned NOT NULL default '0',
  client varchar(255) NOT NULL default '',
  replyto varchar(255) NOT NULL default '',
  subject varchar(100) NOT NULL default '',
  timestamp int(10) unsigned NOT NULL default '0',
  tstamp timestamp NOT NULL,
  status int(3) NOT NULL default '0',
  type varchar(15) NOT NULL default '',
  assignment int(10) unsigned NOT NULL default '0',
  fupcount int(4) unsigned NOT NULL default '0',
  parent int(10) unsigned NOT NULL default '0',
  activity int(10) unsigned NOT NULL default '0',
  priority tinyint(1) unsigned NOT NULL default '1',
  cc varchar(255) NOT NULL default '',
  bcc varchar(255) NOT NULL default '',
  body text NOT NULL,
  comment text,
  header text,
  PRIMARY KEY  (lfdnr),
  KEY k1 (timestamp),
  KEY k2 (type),
  KEY k3 (parent),
  KEY k4 (assignment),
  KEY ticket (ticket)
) ENGINE=MyISAM;
--#
-- source: t/update_myisam.test:38
INSERT INTO t1 VALUES (773,773,'','','',980257344,20010318180652,0,'Open',10,0,0,0,1,'','','','','');
--#
-- source: t/update_myisam.test:39
alter table t1 change lfdnr lfdnr int(10) unsigned not null auto_increment;
--#
-- source: t/update_myisam.test:40
update t1 set status=1 where type='Open';
--#
-- source: t/update_myisam.test:41
select status from t1;
--#
-- source: t/update_myisam.test:50
CREATE TABLE t1 (
   `id_param` smallint(3) unsigned NOT NULL default '0',
   `nom_option` char(40) NOT NULL default '',
   `valid` tinyint(1) NOT NULL default '0',
   KEY `id_param` (`id_param`,`nom_option`)
 ) ENGINE=MyISAM;
--#
-- source: t/update_myisam.test:56
INSERT INTO t1 (id_param,nom_option,valid) VALUES (185,'600x1200',1);
--#
-- source: t/update_myisam.test:57
UPDATE t1 SET nom_option='test' WHERE id_param=185 AND nom_option='600x1200' AND valid=1 LIMIT 1;
--#
-- source: t/update_myisam.test:63
create table t1 (a int, b varchar(10), key b(b(5))) engine=myisam;
--#
-- source: t/update_myisam.test:64
create table t2 (a int, b varchar(10)) engine=myisam;
--#
-- source: t/update_myisam.test:65
insert into t1 values ( 1, 'abcd1e');
--#
-- source: t/update_myisam.test:66
insert into t1 values ( 2, 'abcd2e');
--#
-- source: t/update_myisam.test:67
insert into t2 values ( 1, 'abcd1e');
--#
-- source: t/update_myisam.test:68
insert into t2 values ( 2, 'abcd2e');
--#
-- source: t/update_myisam.test:70
update t1, t2 set t1.a = t2.a where t2.b = t1.b;
--#
-- source: t/update_myisam.test:78
create table t1 (f1 date not null) engine=myisam;
--#
-- source: t/update_myisam.test:79
insert into t1 values('2000-01-01'),('0000-00-00');
--#
-- source: t/update_myisam.test:80
update t1 set f1='2002-02-02' where f1 is null;
--#
-- source: t/update_myisam.test:85
CREATE TABLE t1 (
a int unsigned not null auto_increment primary key,
b int unsigned
) ENGINE=MyISAM;
--#
-- source: t/update_myisam.test:89
CREATE TABLE t2 (
a int unsigned not null auto_increment primary key,
b int unsigned
) ENGINE=MyISAM;
--#
-- source: t/update_myisam.test:93
INSERT INTO t1 VALUES (NULL, 0);
--#
-- source: t/update_myisam.test:94
INSERT INTO t1 SELECT NULL, 0 FROM t1;
--#
-- source: t/update_myisam.test:95
INSERT INTO t2 VALUES (NULL, 0), (NULL,1);
--#
-- source: t/update_myisam.test:99
UPDATE t2, v1 AS t SET t2.b = t.a+5 ;
--#
-- source: t/upgrade.test:3
drop database if exists `mysqltest1`;
--#
-- source: t/upgrade.test:4
drop database if exists `mysqltest-1`;
--#
-- source: t/upgrade.test:5
drop database if exists `#mysql50#mysqltest-1`;
--#
-- source: t/upgrade.test:14
create database `mysqltest1`;
--#
-- source: t/upgrade.test:15
create database `#mysql50#mysqltest-1`;
--#
-- source: t/upgrade.test:16
create table `mysqltest1`.`t1` (a int);
--#
-- source: t/upgrade.test:17
create table `mysqltest1`.`#mysql50#t-1` (a int);
--#
-- source: t/upgrade.test:18
create table `#mysql50#mysqltest-1`.`t1` (a int);
--#
-- source: t/upgrade.test:19
create table `#mysql50#mysqltest-1`.`#mysql50#t-1` (a int);
--#
-- source: t/upgrade.test:20
show create database `mysqltest1`;
--#
-- source: t/upgrade.test:22
show create database `mysqltest-1`;
--#
-- source: t/upgrade.test:23
show create database `#mysql50#mysqltest-1`;
--#
-- source: t/upgrade.test:24
show tables in `mysqltest1`;
--#
-- source: t/upgrade.test:25
show tables in `#mysql50#mysqltest-1`;
--#
-- source: t/upgrade.test:31
drop database `mysqltest1`;
--#
-- source: t/upgrade.test:32
drop database `#mysql50#mysqltest-1`;
--#
-- source: t/upgrade.test:38
drop table if exists `txu@0023p@0023p1`;
--#
-- source: t/upgrade.test:39
drop table if exists `txu#p#p1`;
--#
-- source: t/upgrade.test:41
create table `txu#p#p1` (s1 int);
--#
-- source: t/upgrade.test:42
insert into `txu#p#p1` values (1);
--#
-- source: t/upgrade.test:44
select * from `txu@0023p@0023p1`;
--#
-- source: t/upgrade.test:45
create table `txu@0023p@0023p1` (s1 int);
--#
-- source: t/upgrade.test:46
insert into `txu@0023p@0023p1` values (2);
--#
-- source: t/upgrade.test:48
select * from `txu#p#p1`;
--#
-- source: t/upgrade.test:49
drop table `txu@0023p@0023p1`;
--#
-- source: t/upgrade.test:50
drop table `txu#p#p1`;
--#
-- source: t/upgrade.test:64
USE `#mysql50#.`;
--#
-- source: t/upgrade.test:66
USE `#mysql50#../blablabla`;
--#
-- source: t/upgrade_history.test:41
CALL mtr.add_suppression("Invalid format of file .*mysql_upgrade_history.*The file will be recreated");
--#
-- source: t/use_database_fail.test:5
CREATE DATABASE testDB;
--#
-- source: t/use_database_fail.test:6
use testDB;
--#
-- source: t/use_database_fail.test:8
INSERT INTO t1 (c1) VALUES(1);
--#
-- source: t/use_database_fail.test:9
INSERT INTO t1 (c1) VALUES(2);
--#
-- source: t/use_database_fail.test:10
INSERT INTO t1 (c1) VALUES(3);
--#
-- source: t/use_database_fail.test:29
drop database testDB;
--#
-- source: t/user_account_password_lock.test:8
call mtr.add_suppression('Can not read and process value of User_attributes column from mysql.user table for user');
--#
-- source: t/user_account_password_lock.test:10
CREATE USER foo@localhost IDENTIFIED BY 'foo';
--#
-- source: t/user_account_password_lock.test:13
SELECT user_attributes FROM mysql.user WHERE user='foo';
--#
-- source: t/user_account_password_lock.test:27
UPDATE mysql.user SET user_attributes='{"Password_locking": {"failed_login_attempts": 2, "password_lock_time_days": 2}}' WHERE user='foo';
--#
-- source: t/user_account_password_lock.test:44
DROP USER foo@localhost;
--#
-- source: t/user_account_password_lock.test:46
CREATE USER foo@localhost IDENTIFIED BY 'foo' FAILED_LOGIN_ATTEMPTS 4 PASSWORD_LOCK_TIME 6;
--#
-- source: t/user_account_password_lock.test:51
ALTER USER foo@localhost FAILED_LOGIN_ATTEMPTS 2;
--#
-- source: t/user_account_password_lock.test:53
ALTER USER foo@localhost PASSWORD_LOCK_TIME 3;
--#
-- source: t/user_account_password_lock.test:68
ALTER USER foo@localhost IDENTIFIED BY 'foo';
--#
-- source: t/user_account_password_lock.test:97
ALTER USER foo@localhost ACCOUNT UNLOCK;
--#
-- source: t/user_account_password_lock.test:111
CREATE USER bar@localhost IDENTIFIED BY 'bar';
--#
-- source: t/user_account_password_lock.test:126
DROP USER bar@localhost;
--#
-- source: t/user_account_password_lock.test:131
CREATE USER foo@localhost FAILED_LOGIN_ATTEMPTS 2 PASSWORD_LOCK_TIME 3;
--#
-- source: t/user_account_password_lock.test:133
SHOW CREATE USER foo@localhost;
--#
-- source: t/user_account_password_lock.test:134
CREATE USER failed_login_attempts@localhost FAILED_LOGIN_ATTEMPTS 2;
--#
-- source: t/user_account_password_lock.test:137
SHOW CREATE USER failed_login_attempts@localhost;
--#
-- source: t/user_account_password_lock.test:138
CREATE USER password_lock_time@localhost PASSWORD_LOCK_TIME 3;
--#
-- source: t/user_account_password_lock.test:141
SHOW CREATE USER password_lock_time@localhost;
--#
-- source: t/user_account_password_lock.test:151
DROP USER foo@localhost, failed_login_attempts@localhost, password_lock_time@localhost;
--#
-- source: t/user_account_password_lock.test:156
CREATE USER foo@localhost IDENTIFIED BY 'foo' FAILED_LOGIN_ATTEMPTS 2 PASSWORD_LOCK_TIME 3;
--#
-- source: t/user_account_password_lock.test:170
ALTER USER foo@localhost FAILED_LOGIN_ATTEMPTS 0;
--#
-- source: t/user_account_password_lock.test:187
ALTER USER foo@localhost FAILED_LOGIN_ATTEMPTS 2 PASSWORD_LOCK_TIME 0;
--#
-- source: t/user_account_password_lock.test:292
CREATE USER foo@localhost;
--#
-- source: t/user_account_password_lock.test:295
UPDATE mysql.user SET user_attributes='{"Password_locking": 1}' WHERE user='foo';
--#
-- source: t/user_account_password_lock.test:297
SELECT user,host,user_attributes FROM mysql.user WHERE user='foo';
--#
-- source: t/user_account_password_lock.test:302
UPDATE mysql.user SET user_attributes='{"Password_locking": {"failed_login_attempts": -2, "password_lock_time_days": 2}}' WHERE user='foo';
--#
-- source: t/user_account_password_lock.test:308
UPDATE mysql.user SET user_attributes='{"Password_locking": {"failed_login_attempts": 2, "password_lock_time_days": -2}}' WHERE user='foo';
--#
-- source: t/user_account_password_lock.test:314
UPDATE mysql.user SET user_attributes='{"Password_locking": {"failed_login_attempts": "2", "password_lock_time_days": 2}}' WHERE user='foo';
--#
-- source: t/user_account_password_lock.test:320
UPDATE mysql.user SET user_attributes='{"Password_locking": {"failed_login_attempts": 2, "password_lock_time_days": "2"}}' WHERE user='foo';
--#
-- source: t/user_account_password_lock.test:326
UPDATE mysql.user SET user_attributes='{"Password_locking": {"password_lock_time_days": 2}}' WHERE user='foo';
--#
-- source: t/user_account_password_lock.test:331
UPDATE mysql.user SET user_attributes='{"Password_locking": {"failed_login_attempts": 2}}' WHERE user='foo';
--#
-- source: t/user_account_password_lock.test:336
UPDATE mysql.user SET user_attributes=NULL WHERE user='foo';
--#
-- source: t/user_account_password_lock.test:343
CREATE USER foo@localhost IDENTIFIED BY 'foo' FAILED_LOGIN_ATTEMPTS 2 PASSWORD_LOCK_TIME 3 ACCOUNT LOCK;
--#
-- source: t/user_account_password_lock.test:370
GRANT PROXY ON proxied_to_user@localhost TO proxy_user@localhost;
--#
-- source: t/user_account_password_lock.test:373
SELECT USER(), CURRENT_USER(), @@session.proxy_user;
--#
-- source: t/user_account_password_lock.test:397
REVOKE PROXY ON proxied_to_user@localhost FROM proxy_user@localhost;
--#
-- source: t/user_account_password_lock.test:398
DROP USER proxied_to_user@localhost, proxy_user@localhost;
--#
-- source: t/user_account_password_lock.test:402
CREATE USER foo@localhost IDENTIFIED BY 'foo' FAILED_LOGIN_ATTEMPTS 2 PASSWORD_LOCK_TIME 2;
--#
-- source: t/user_account_password_lock.test:430
CREATE USER u1 identified by 'pwd';
--#
-- source: t/user_account_password_lock.test:431
GRANT CREATE ON *.* TO u1;
--#
-- source: t/user_account_password_lock.test:432
REVOKE CREATE ON mysql.* FROM u1;
--#
-- source: t/user_account_password_lock.test:433
SELECT user_attributes FROM mysql.user WHERE USER = 'u1';
--#
-- source: t/user_account_password_lock.test:434
ALTER USER u1 FAILED_LOGIN_ATTEMPTS 2 PASSWORD_LOCK_TIME 3;
--#
-- source: t/user_account_password_lock.test:437
ALTER USER u1 FAILED_LOGIN_ATTEMPTS 0 PASSWORD_LOCK_TIME 0;
--#
-- source: t/user_account_password_lock.test:449
CREATE USER goo@localhost FAILED_LOGIN_ATTEMPTS 32768;
--#
-- source: t/user_account_password_lock.test:451
CREATE USER foo@localhost FAILED_LOGIN_ATTEMPTS 32767;
--#
-- source: t/user_account_password_lock.test:458
CREATE USER goo@localhost PASSWORD_LOCK_TIME 32768;
--#
-- source: t/user_account_password_lock.test:460
CREATE USER foo@localhost PASSWORD_LOCK_TIME 32767;
--#
-- source: t/user_account_password_lock.test:466
CREATE USER ''@localhost IDENTIFIED BY 'pwd' FAILED_LOGIN_ATTEMPTS 2 PASSWORD_LOCK_TIME 3;
--#
-- source: t/user_account_password_lock.test:485
CREATE USER foo@localhost IDENTIFIED BY 'foo' PASSWORD_LOCK_TIME 3 FAILED_LOGIN_ATTEMPTS 2;
--#
-- source: t/user_account_password_lock.test:486
ALTER USER foo@localhost ATTRIBUTE "{ \"test\": \"account locking\" }";
--#
-- source: t/user_account_password_lock.test:487
ALTER USER foo@localhost COMMENT "This is a test account for verifying that password locking and user attributes won't interfer with one and another.";
--#
-- source: t/user_account_password_lock_dbug.test:51
CREATE USER foo@localhost IDENTIFIED BY 'foo' FAILED_LOGIN_ATTEMPTS 2 PASSWORD_LOCK_TIME UNBOUNDED;
--#
-- source: t/user_comment.test:1
SET @org_partial_revokes= @@partial_revokes;
--#
-- source: t/user_comment.test:2
SET @org_sql_mode= @@sql_mode;
--#
-- source: t/user_comment.test:4
SHOW CREATE USER u1;
--#
-- source: t/user_comment.test:5
ALTER USER u1 COMMENT 'free form text';
--#
-- source: t/user_comment.test:6
SELECT user,user_attributes FROM mysql.user WHERE user='u1';
--#
-- source: t/user_comment.test:7
ALTER USER u1 COMMENT 'changed the free form text';
--#
-- source: t/user_comment.test:9
ALTER USER u1 ATTRIBUTE '{"uid" : "34234"}';
--#
-- source: t/user_comment.test:11
ALTER USER u1 ATTRIBUTE '{"speed" : "9000"}';
--#
-- source: t/user_comment.test:13
ALTER USER u1 ATTRIBUTE '{"speed" : null }';
--#
-- source: t/user_comment.test:17
SELECT user_attributes->>"$.metadata.speed" FROM mysql.user WHERE user= 'u1';
--#
-- source: t/user_comment.test:19
ALTER USER foo@localhost COMMENT 'password lock time';
--#
-- source: t/user_comment.test:20
SELECT user_attributes->>"$.metadata" FROM mysql.user WHERE user='foo';
--#
-- source: t/user_comment.test:21
ALTER USER foo@localhost ATTRIBUTE '{"flag":"red"}';
--#
-- source: t/user_comment.test:25
ALTER USER foo@localhost ATTRIBUTE '{"flag":null}';
--#
-- source: t/user_comment.test:28
ALTER USER foo@localhost COMMENT 'zzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzz';
--#
-- source: t/user_comment.test:29
SELECT user_attributes FROM mysql.user WHERE user= 'foo';
--#
-- source: t/user_comment.test:30
ALTER USER foo@localhost COMMENT 'xxx';
--#
-- source: t/user_comment.test:32
ALTER USER foo@localhost ATTRIBUTE 'not a valid object';
--#
-- source: t/user_comment.test:34
ALTER USER foo@localhost ATTRIBUTE NULL;
--#
-- source: t/user_comment.test:36
ALTER USER foo@localhost ATTRIBUTE;
--#
-- source: t/user_comment.test:38
ALTER USER foo@localhost COMMENT;
--#
-- source: t/user_comment.test:40
ALTER USER u4@sdasd ATTRIBUTE '{}';
--#
-- source: t/user_comment.test:42
ALTER USER fff@asdasd COMMENT '';
--#
-- source: t/user_comment.test:46
CREATE USER foo2@localhost IDENTIFIED BY 'foo' COMMENT 'xxx';
--#
-- source: t/user_comment.test:48
SHOW CREATE USER foo2@localhost;
--#
-- source: t/user_comment.test:49
SELECT user,user_attributes FROM mysql.user WHERE user='foo2';
--#
-- source: t/user_comment.test:50
CREATE USER foo3 PASSWORD EXPIRE DEFAULT COMMENT 'abc';
--#
-- source: t/user_comment.test:51
CREATE USER foo4 ACCOUNT LOCK ATTRIBUTE '{"stuff":"ffuts"}';
--#
-- source: t/user_comment.test:52
ALTER USER foo4 ACCOUNT UNLOCK ATTRIBUTE '{"stuff":"unlocked"}';
--#
-- source: t/user_comment.test:54
SHOW CREATE USER foo4;
--#
-- source: t/user_comment.test:55
SELECT user,user_attributes FROM mysql.user WHERE user like 'foo%';
--#
-- source: t/user_comment.test:57
SELECT * FROM INFORMATION_SCHEMA.USER_ATTRIBUTES WHERE USER like 'foo%';
--#
-- source: t/user_comment.test:58
SELECT `attribute`->>"$.comment" FROM INFORMATION_SCHEMA.USER_ATTRIBUTES WHERE USER like 'foo%';
--#
-- source: t/user_comment.test:62
GRANT SELECT ON *.* TO foo@localhost;
--#
-- source: t/user_comment.test:63
REVOKE SELECT ON mysql.* FROM foo@localhost;
--#
-- source: t/user_comment.test:64
SELECT user, user_attributes FROM mysql.user WHERE user='foo';
--#
-- source: t/user_comment.test:65
ALTER USER foo@localhost ATTRIBUTE '{"key":"value"}';
--#
-- source: t/user_comment.test:66
ALTER USER foo@localhost COMMENT 'Added key/value pair';
--#
-- source: t/user_comment.test:67
SELECT user,user_attributes FROM mysql.user WHERE user='foo';
--#
-- source: t/user_comment.test:68
GRANT SELECT ON mysql.* TO foo@localhost;
--#
-- source: t/user_comment.test:71
CREATE USER redqueen@localhost IDENTIFIED BY 'shoo';
--#
-- source: t/user_comment.test:72
ALTER USER redqueen@localhost IDENTIFIED BY 'madness' RETAIN CURRENT PASSWORD;
--#
-- source: t/user_comment.test:73
SELECT user,char_length(user_attributes->>"$.additional_password") FROM mysql.user WHERE user='redqueen';
--#
-- source: t/user_comment.test:75
SELECT user,char_length(user_attributes->>"$.additional_password") as length_password,user_attributes->>"$.metadata.comment" as comment FROM mysql.user WHERE user='redqueen';
--#
-- source: t/user_comment.test:79
DROP USER foo@localhost, u1, foo3, foo2@localhost, foo4, redqueen@localhost;
--#
-- source: t/user_comment.test:83
CREATE USER u1 COMMENT 'Hello "Smith"';
--#
-- source: t/user_comment.test:90
SET @@sql_mode='NO_BACKSLASH_ESCAPES';
--#
-- source: t/user_comment.test:95
SET @@sql_mode = @org_sql_mode;
--#
-- source: t/user_comment.test:100
CREATE USER u1@localhost IDENTIFIED BY 'foo' COMMENT 'Not permitted to change this';
--#
-- source: t/user_comment.test:101
GRANT SELECT ON *.* to u1@localhost;
--#
-- source: t/user_comment.test:104
ALTER USER u1@localhost COMMENT 'I comment what I want';
--#
-- source: t/user_comment.test:106
ALTER USER u1@localhost ATTRIBUTE '{"key": "value"}';
--#
-- source: t/user_comment.test:114
CREATE USER u1@localhost IDENTIFIED BY 'foo',u2@localhost IDENTIFIED BY 'foo' COMMENT "Works with partial restrictions";
--#
-- source: t/user_comment.test:115
GRANT CREATE USER,SELECT ON *.* TO u2@localhost;
--#
-- source: t/user_comment.test:116
GRANT INSERT, CREATE ON *.* TO u1@localhost;
--#
-- source: t/user_comment.test:118
REVOKE INSERT ON mysql.* FROM u1@localhost;
--#
-- source: t/user_comment.test:119
SELECT user_attributes FROM mysql.user WHERE user='u1';
--#
-- source: t/user_comment.test:121
ALTER USER CURRENT_USER() COMMENT 'test';
--#
-- source: t/user_comment.test:122
SELECT user_attributes->>"$.metadata.comment" FROM mysql.user WHERE user='u2';
--#
-- source: t/user_comment.test:123
ALTER USER CURRENT_USER() ATTRIBUTE '{ "comment" : null }';
--#
-- source: t/user_comment.test:125
REVOKE CREATE ON mysql.* FROM u1@localhost;
--#
-- source: t/user_comment.test:131
ALTER USER u1@localhost ATTRIBUTE '{"Restrictions": [{"Database":"mysql","Privileges": [ "CREATE" ]}]}';
--#
-- source: t/user_comment.test:144
CREATE USER u1@localhost ATTRIBUTE "this is a string";
--#
-- source: t/user_comment.test:151
CREATE USER b31067575@localhost;
--#
-- source: t/user_comment.test:154
ALTER USER b31067575@localhost ATTRIBUTE '{ "": null }';
--#
-- source: t/user_comment.test:157
SELECT ATTRIBUTE FROM INFORMATION_SCHEMA.USER_ATTRIBUTES WHERE user='b31067575';
--#
-- source: t/user_comment.test:160
ALTER USER b31067575@localhost ATTRIBUTE '{ "": "abc" }';
--#
-- source: t/user_comment.test:170
DROP USER b31067575@localhost;
--#
-- source: t/user_host_name.test:10
CREATE USER '   user1'@'     host.org';
--#
-- source: t/user_host_name.test:13
CREATE USER 'user2 '@'host.org		';
--#
-- source: t/user_host_name.test:16
CREATE USER '		user3		'@' host.org   ';
--#
-- source: t/user_host_name.test:19
CREATE USER ' u s e r 4 ';
--#
-- source: t/user_host_name.test:25
CREATE ROLE ' role1 '@' host.com ', 'role2			';
--#
-- source: t/user_host_name.test:28
SELECT user, length(user), host, length(host) FROM mysql.user;
--#
-- source: t/user_host_name.test:32
GRANT ' role2' TO '  user2'@' host.org';
--#
-- source: t/user_host_name.test:34
REVOKE ' role2   ' FROM ' user2 '@'	host.org  ';
--#
-- source: t/user_host_name.test:36
RENAME USER '	u s e r 4'  TO '  user4 ';
--#
-- source: t/user_host_name.test:40
DROP USER ' user1 '@' host.org ', '   user2'@'  host.org';
--#
-- source: t/user_host_name.test:41
DROP USER 'user3	'@'host.org   ', 'user4		';
--#
-- source: t/user_host_name.test:42
DROP USER '				'@' host.org ';
--#
-- source: t/user_host_name.test:44
DROP ROLE ' role2 ';
--#
-- source: t/user_if_exists.test:9
DELETE FROM mysql.user WHERE user = 'wl8540';
--#
-- source: t/user_if_exists.test:12
SELECT COUNT(*) FROM mysql.user WHERE user = 'wl8540';
--#
-- source: t/user_if_exists.test:13
CREATE USER wl8540@host1;
--#
-- source: t/user_if_exists.test:17
CREATE USER IF NOT EXISTS wl8540@host1;
--#
-- source: t/user_if_exists.test:20
CREATE USER IF NOT EXISTS wl8540@host1, wl8540@host2;
--#
-- source: t/user_if_exists.test:27
SELECT COUNT(*) FROM mysql.user WHERE user = 'wl8540' AND account_locked = 'Y';
--#
-- source: t/user_if_exists.test:29
ALTER USER wl8540@host3 ACCOUNT LOCK;
--#
-- source: t/user_if_exists.test:31
ALTER USER IF EXISTS wl8540@host3, wl8540@host4, wl8540@host1 ACCOUNT LOCK;
--#
-- source: t/user_if_exists.test:34
ALTER USER IF EXISTS wl8540@host2 ACCOUNT LOCK;
--#
-- source: t/user_if_exists.test:40
DROP USER wl8540@host3;
--#
-- source: t/user_if_exists.test:42
DROP USER IF EXISTS wl8540@host3;
--#
-- source: t/user_if_exists.test:45
DROP USER IF EXISTS wl8540@host3,wl8540@host2,wl8540@host4;
--#
-- source: t/user_if_exists.test:51
DROP USER IF EXISTS wl8540@nohost1, wl8540@nohost2;
--#
-- source: t/user_if_exists.test:54
ALTER USER IF EXISTS wl8540@nohost1, wl8540@nohost2 ACCOUNT LOCK;
--#
-- source: t/user_if_exists.test:57
CREATE USER IF NOT EXISTS wl8540@nohost1, wl8540@nohost2;
--#
-- source: t/user_if_exists.test:70
CREATE USER wl8540@nohost1;
--#
-- source: t/user_if_exists.test:104
password_expired,password_lifetime FROM mysql.user WHERE USER='user2';
--#
-- source: t/user_if_exists.test:137
DROP USER IF EXISTS user1@localhost,user2@localhost,ne_user1@localhost,
                    ne_user2@localhost,ne_user3@localhost;
--#
-- source: t/user_if_exists.test:196
CREATE USER IF NOT EXISTS b21807286@localhost IDENTIFIED BY 'xyz';
--#
-- source: t/user_if_exists.test:199
DROP USER b21807286@localhost;
--#
-- source: t/user_if_exists.test:201
ALTER USER IF EXISTS b21807286@localhost IDENTIFIED BY 'xyz';
--#
-- source: t/user_if_exists.test:210
CREATE USER IF NOT EXISTS b34906592@localhost IDENTIFIED BY 'password';
--#
-- source: t/user_if_exists.test:212
SELECT User,Host FROM mysql.password_history WHERE User = 'b34906592';
--#
-- source: t/user_if_exists.test:219
DROP USER b34906592@localhost;
--#
-- source: t/user_limits.test:27
create user mysqltest_1@localhost with max_queries_per_hour 2;
--#
-- source: t/user_limits.test:29
flush user_resources;
--#
-- source: t/user_limits.test:47
create user mysqltest_1@localhost with max_updates_per_hour 2;
--#
-- source: t/user_limits.test:71
create user mysqltest_1@localhost with max_connections_per_hour 2;
--#
-- source: t/user_limits.test:98
create user mysqltest_1@localhost with max_user_connections 2;
--#
-- source: t/user_limits.test:115
alter user mysqltest_1@localhost with max_user_connections 3;
--#
-- source: t/user_limits.test:132
select @@session.max_user_connections, @@global.max_user_connections;
--#
-- source: t/user_limits.test:136
set session max_user_connections= 2;
--#
-- source: t/user_lock.test:14
SELECT IS_USED_LOCK('test') IS NULL AS expect_1;
--#
-- source: t/user_lock.test:16
SELECT IS_FREE_LOCK('test') = 1 AS expect_1;
--#
-- source: t/user_lock.test:19
SELECT RELEASE_LOCK('test') IS NULL AS expect_1;
--#
-- source: t/user_lock.test:22
SELECT RELEASE_ALL_LOCKS() = 0 AS expect_1;
--#
-- source: t/user_lock.test:29
SELECT IS_USED_LOCK('test') = CONNECTION_ID() AS expect_1;
--#
-- source: t/user_lock.test:31
SELECT IS_FREE_LOCK('test') = 0 AS expect_1;
--#
-- source: t/user_lock.test:44
SELECT IS_USED_LOCK('test') = @aux AS expect_1;
--#
-- source: t/user_lock.test:51
SELECT RELEASE_LOCK('test') = 0 AS expect_1;
--#
-- source: t/user_lock.test:61
SELECT RELEASE_LOCK('test') = 1 AS expect_1;
--#
-- source: t/user_lock.test:65
SELECT RELEASE_LOCK('test') IS NULL;
--#
-- source: t/user_lock.test:73
SELECT IS_USED_LOCK('test1') = CONNECTION_ID()
   AND IS_USED_LOCK('test2') = CONNECTION_ID() AS expect_1;
--#
-- source: t/user_lock.test:76
SELECT RELEASE_LOCK('test1') = 1 AS expect_1;
--#
-- source: t/user_lock.test:77
SELECT IS_FREE_LOCK('test1') = 1 AS expect_1;
--#
-- source: t/user_lock.test:78
SELECT IS_FREE_LOCK('test2') = 0 AS expect_1;
--#
-- source: t/user_lock.test:79
SELECT RELEASE_LOCK('test2') = 1 AS expect_1;
--#
-- source: t/user_lock.test:84
SELECT RELEASE_ALL_LOCKS() = 2 AS expect_1;
--#
-- source: t/user_lock.test:85
SELECT IS_FREE_LOCK('test1') AND IS_FREE_LOCK('test2') AS expect_1;
--#
-- source: t/user_lock.test:93
SELECT IS_USED_LOCK('test1') IS NULL AND IS_USED_LOCK('test2') IS NULL AS expect_1;
--#
-- source: t/user_lock.test:114
SELECT RELEASE_LOCK('test');
--#
-- source: t/user_lock.test:149
SELECT IS_USED_LOCK('test') <> CONNECTION_ID() AS expect_1;
--#
-- source: t/user_lock.test:198
SELECT IS_FREE_LOCK('test1') = 0 AS expect_1;
--#
-- source: t/user_lock.test:230
SELECT RELEASE_LOCK('test1');
--#
-- source: t/user_lock.test:236
SELECT RELEASE_LOCK('test2') + RELEASE_LOCK('test1') = 2 AS expect_1;
--#
-- source: t/user_lock.test:255
SELECT (RELEASE_LOCK('test1') = 1) AND (RELEASE_LOCK('test3') IS NULL)
   AND (RELEASE_LOCK('test2') = 1) AS expect_1;
--#
-- source: t/user_lock.test:261
INSERT INTO t1 SET id = 1;
--#
-- source: t/user_lock.test:265
INSERT INTO t1 SET id = 2;
--#
-- source: t/user_lock.test:269
SELECT id FROM t1 ORDER BY id;
--#
-- source: t/user_lock.test:319
SELECT COUNT(*) = 1 AS expect_1 FROM t1 WHERE id = 1;
--#
-- source: t/user_lock.test:370
SELECT RELEASE_LOCK(1) = 1 AS expect_1;
--#
-- source: t/user_lock.test:371
SELECT RELEASE_LOCK(2) = 1 AS expect_1;
--#
-- source: t/user_lock.test:374
SELECT RELEASE_LOCK(3) = 1 AS expect_1;
--#
-- source: t/user_lock.test:394
RENAME TABLE t1 TO t1x;
--#
-- source: t/user_lock.test:395
RENAME TABLE t1x TO t1;
--#
-- source: t/user_lock.test:402
SELECT RELEASE_ALL_LOCKS();
--#
-- source: t/user_lock.test:413
DROP TRIGGER trig_t1_ins;
--#
-- source: t/user_lock.test:457
SELECT @aux;
--#
-- source: t/user_lock.test:467
CREATE TABLE t2 (col1 INT, col2 INT, PRIMARY KEY(col1));
--#
-- source: t/user_lock.test:469
INSERT INTO t1 VALUES(1),(2),(1);
--#
-- source: t/user_lock.test:476
INSERT INTO t1 VALUES(1),(1),(2);
--#
-- source: t/user_lock.test:503
SELECT RELEASE_ALL_LOCKS() = 1 AS expect_1;
--#
-- source: t/user_lock.test:521
SELECT RELEASE_LOCK(NULL);
--#
-- source: t/user_lock.test:523
SELECT RELEASE_LOCK("");
--#
-- source: t/user_lock.test:525
SELECT IS_USED_LOCK(NULL);
--#
-- source: t/user_lock.test:527
SELECT IS_USED_LOCK("");
--#
-- source: t/user_lock.test:529
SELECT IS_FREE_LOCK(NULL);
--#
-- source: t/user_lock.test:531
SELECT IS_FREE_LOCK("");
--#
-- source: t/user_lock.test:535
SELECT IS_USED_LOCK(REPEAT('a', 64)) = CONNECTION_ID() AS expect_1;
--#
-- source: t/user_lock.test:536
SELECT IS_FREE_LOCK(REPEAT('a', 64)) = 0 AS expect_1;
--#
-- source: t/user_lock.test:537
SELECT RELEASE_LOCK(REPEAT('a', 64)) = 1 AS expect_1;
--#
-- source: t/user_lock.test:543
SELECT IS_USED_LOCK(REPEAT('a', 65));
--#
-- source: t/user_lock.test:545
SELECT IS_FREE_LOCK(REPEAT('a', 65));
--#
-- source: t/user_lock.test:547
SELECT RELEASE_LOCK(REPEAT('a', 65));
--#
-- source: t/user_lock.test:554
SELECT IS_USED_LOCK('a') = CONNECTION_ID();
--#
-- source: t/user_lock.test:555
SELECT IS_FREE_LOCK('a');
--#
-- source: t/user_lock.test:556
SELECT RELEASE_LOCK('a');
--#
-- source: t/user_lock.test:574
SELECT RELEASE_LOCK();
--#
-- source: t/user_lock.test:576
SELECT RELEASE_LOCK('test', 1);
--#
-- source: t/user_lock.test:578
SELECT RELEASE_ALL_LOCKS('test');
--#
-- source: t/user_lock.test:580
SELECT IS_USED_LOCK();
--#
-- source: t/user_lock.test:582
SELECT IS_USED_LOCK('test', 'test2');
--#
-- source: t/user_lock.test:584
SELECT IS_FREE_LOCK();
--#
-- source: t/user_lock.test:586
SELECT IS_FREE_LOCK('test', 'test2');
--#
-- source: t/user_lock.test:595
SELECT RELEASE_LOCK("test");
--#
-- source: t/user_lock.test:630
CREATE TABLE t1 (conn CHAR(7), connection_id INT);
--#
-- source: t/user_lock.test:631
INSERT INTO t1 VALUES ('default', CONNECTION_ID());
--#
-- source: t/user_lock.test:636
INSERT INTO t1 VALUES ('con1', CONNECTION_ID());
--#
-- source: t/user_lock.test:637
SELECT IS_USED_LOCK('bug16501') = connection_id
FROM t1
WHERE conn = 'default';
--#
-- source: t/user_lock.test:646
SELECT IS_USED_LOCK('bug16501') = CONNECTION_ID();
--#
-- source: t/user_lock.test:647
SELECT RELEASE_LOCK('bug16501');
--#
-- source: t/user_lock.test:652
SELECT IS_USED_LOCK('bug16501') = connection_id
FROM t1
WHERE conn = 'con1';
--#
-- source: t/user_lock.test:659
SELECT IS_USED_LOCK('bug16501');
--#
-- source: t/user_lock.test:677
SET @@session.div_precision_increment=0;
--#
-- source: t/user_lock.test:679
select * from(SELECT MAX(RELEASE_LOCK(0) / 1 ^ 0)) as a;
--#
-- source: t/user_lock.test:680
select * from(SELECT MAX(RELEASE_ALL_LOCKS() / 1 ^ 0)) as a;
--#
-- source: t/user_lock.test:681
SET @@session.div_precision_increment=default;
--#
-- source: t/user_lock.test:704
SET @a=0x414243FAFA;
--#
-- source: t/user_lock.test:710
SET @a=0x414243;
--#
-- source: t/user_password_history.test:8
CREATE USER no_pwd_history@localhost
  PASSWORD HISTORY 0 PASSWORD REUSE INTERVAL 0 DAY;
--#
-- source: t/user_password_history.test:12
SELECT Password_reuse_history, Password_reuse_time
  FROM mysql.user
  WHERE Host='localhost' AND User='no_pwd_history';
--#
-- source: t/user_password_history.test:17
SELECT COUNT(*) FROM mysql.password_history WHERE
  User='no_pwd_history' AND Host='localhost';
--#
-- source: t/user_password_history.test:26
ALTER USER no_pwd_history@localhost IDENTIFIED BY 'changemeagain';
--#
-- source: t/user_password_history.test:90
SHOW CREATE USER no_pwd_history@localhost;
--#
-- source: t/user_password_history.test:93
SELECT Password_reuse_history, Password_reuse_time FROM mysql.user
  WHERE User='no_pwd_history' AND Host='localhost';
--#
-- source: t/user_password_history.test:97
DROP USER no_pwd_history@localhost;
--#
-- source: t/user_password_history.test:101
CREATE USER default_def@localhost IDENTIFIED BY 'haha';
--#
-- source: t/user_password_history.test:105
SHOW CREATE USER default_def@localhost;
--#
-- source: t/user_password_history.test:108
SELECT Password_reuse_history, Password_reuse_time FROM mysql.user
  WHERE User='default_def' AND Host='localhost';
--#
-- source: t/user_password_history.test:112
SELECT COUNT(*) FROM mysql.password_history WHERE
  User='default_def' AND Host='localhost';
--#
-- source: t/user_password_history.test:119
ALTER USER default_def@localhost IDENTIFIED BY 'haha';
--#
-- source: t/user_password_history.test:148
DROP USER default_def@localhost;
--#
-- source: t/user_password_history.test:159
CREATE USER method_alter@localhost IDENTIFIED BY 'haha';
--#
-- source: t/user_password_history.test:162
SELECT COUNT(*) FROM mysql.password_history WHERE
  User='method_alter' AND Host='localhost';
--#
-- source: t/user_password_history.test:166
SELECT COUNT(*) FROM mysql.password_history, mysql.user WHERE
  mysql.user.User='method_alter' AND mysql.user.host='localhost' AND
  mysql.user.User=mysql.password_history.user AND
  mysql.user.host=mysql.password_history.host;
--#
-- source: t/user_password_history.test:177
DROP USER method_alter@localhost;
--#
-- source: t/user_password_history.test:181
CREATE USER to_be_renamed@localhost IDENTIFIED BY 'haha' PASSWORD HISTORY 1;
--#
-- source: t/user_password_history.test:184
SELECT COUNT(*) FROM mysql.password_history WHERE
  User='to_be_renamed' AND Host='localhost';
--#
-- source: t/user_password_history.test:187
RENAME USER to_be_renamed@localhost TO now_renamed@localhost;
--#
-- source: t/user_password_history.test:195
SELECT COUNT(*) FROM mysql.password_history WHERE
  User='now_renamed' AND Host='localhost';
--#
-- source: t/user_password_history.test:203
DELETE FROM mysql.password_history WHERE
  User='now_renamed' AND Host='localhost';
--#
-- source: t/user_password_history.test:213
DROP USER now_renamed@localhost;
--#
-- source: t/user_password_history.test:217
CREATE USER no_pwd_history@localhost IDENTIFIED BY 'haha';
--#
-- source: t/user_password_history.test:219
RENAME TABLE mysql.password_history TO mysql.password_history_backup;
--#
-- source: t/user_password_history.test:223
CREATE USER no_pwd_history_err@localhost IDENTIFIED BY 'haha'
  PASSWORD HISTORY 0 PASSWORD REUSE INTERVAL 0 DAY;
--#
-- source: t/user_password_history.test:232
ALTER USER no_pwd_history@localhost IDENTIFIED BY 'hihi';
--#
-- source: t/user_password_history.test:242
RENAME TABLE mysql.password_history_backup TO mysql.password_history;
--#
-- source: t/user_password_history.test:254
SELECT COUNT(*) FROM mysql.password_history WHERE
  User='dup_history' AND Host='localhost';
--#
-- source: t/user_password_history.test:257
DROP USER dup_history@localhost;
--#
-- source: t/user_password_history.test:264
SELECT COUNT(*) FROM mysql.password_history WHERE
  User='dup_interval' AND Host='localhost';
--#
-- source: t/user_password_history.test:267
DROP USER dup_interval@localhost;
--#
-- source: t/user_password_history.test:271
CREATE USER empty_pwd@localhost IDENTIFIED BY ''
  PASSWORD HISTORY 1;
--#
-- source: t/user_password_history.test:275
SELECT COUNT(*) FROM mysql.password_history WHERE
  User='empty_pwd' AND Host='localhost';
--#
-- source: t/user_password_history.test:285
DROP USER empty_pwd@localhost;
--#
-- source: t/user_password_history.test:289
SET SESSION password_reuse_interval= 0;
--#
-- source: t/user_password_history.test:293
CREATE USER def_interval@localhost IDENTIFIED BY 'haha';
--#
-- source: t/user_password_history.test:296
SELECT COUNT(*) FROM mysql.password_history WHERE
  User='def_interval' AND Host='localhost';
--#
-- source: t/user_password_history.test:304
UPDATE mysql.password_history
  SET Password_timestamp = TIMESTAMPADD(DAY, -1, Password_timestamp)
  WHERE User='def_interval' AND Host='localhost';
--#
-- source: t/user_password_history.test:312
SELECT COUNT(*) FROM mysql.password_history WHERE
  User='def_interval' AND Host='localhost' AND
  TO_DAYS(Password_timestamp)=TO_DAYS(NOW());
--#
-- source: t/user_password_history.test:324
UPDATE mysql.password_history
  SET Password_timestamp = TIMESTAMPADD(MONTH, -1, Password_timestamp)
  WHERE User='def_interval' AND Host='localhost';
--#
-- source: t/user_password_history.test:337
DROP USER def_interval@localhost;
--#
-- source: t/user_password_history.test:345
CREATE USER mohit@localhost IDENTIFIED BY 'mohit'
  PASSWORD HISTORY 1 PASSWORD REUSE INTERVAL 2 DAY;
--#
-- source: t/user_password_history.test:354
ALTER USER mohit@localhost IDENTIFIED BY 'mohit';
--#
-- source: t/user_password_history.test:357
ALTER USER mohit@localhost IDENTIFIED BY 'mohit1';
--#
-- source: t/user_password_history.test:400
CREATE USER mohit_sha@localhost IDENTIFIED WITH sha256_password BY 'mohit_sha'
  PASSWORD HISTORY 1;
--#
-- source: t/user_password_history.test:405
ALTER USER mohit_sha@localhost IDENTIFIED BY 'mohit_sha';
--#
-- source: t/user_password_history.test:408
ALTER USER mohit_sha@localhost IDENTIFIED BY 'mohit_sha2';
--#
-- source: t/user_password_history.test:410
DROP USER mohit_sha@localhost;
--#
-- source: t/user_password_history.test:419
CREATE USER amar@localhost IDENTIFIED BY 'amar'
  PASSWORD REUSE INTERVAL 1 DAY;
--#
-- source: t/user_password_history.test:423
SELECT COUNT(*) FROM mysql.password_history WHERE
  User='amar' AND Host='localhost';
--#
-- source: t/user_password_history.test:428
ALTER USER amar@localhost IDENTIFIED BY 'amar';
--#
-- source: t/user_password_history.test:434
DROP USER amar@localhost;
--#
-- source: t/user_password_history.test:443
CREATE USER mohit_sha@localhost IDENTIFIED WITH caching_sha2_password BY 'mohit_sha'
  PASSWORD HISTORY 1;
--#
-- source: t/user_password_history.test:453
ALTER USER mohit_sha@localhost PASSWORD HISTORY 2;
--#
-- source: t/user_password_history.test:465
ALTER USER mohit_sha@localhost IDENTIFIED BY 'mohit_sha3';
--#
-- source: t/user_var-binlog.test:6
create table t1 (a varchar(50));
--#
-- source: t/user_var-binlog.test:8
SET TIMESTAMP=10000;
--#
-- source: t/user_var-binlog.test:11
set @var1= "';aaa";
--#
-- source: t/user_var-binlog.test:12
SET @var2=char(ascii('a'));
--#
-- source: t/user_var-binlog.test:13
insert into t1 values (@var1),(@var2);
--#
-- source: t/user_var.test:7
set @a := foo;
--#
-- source: t/user_var.test:8
set @a := connection_id() + 3;
--#
-- source: t/user_var.test:9
select @a - connection_id();
--#
-- source: t/user_var.test:11
set @b := 1;
--#
-- source: t/user_var.test:12
select @b;
--#
-- source: t/user_var.test:16
CREATE TABLE t1 ( i int not null, v int not null,index (i));
--#
-- source: t/user_var.test:17
insert into t1 values (1,1),(1,3),(2,1);
--#
-- source: t/user_var.test:18
create table t2 (i int not null, unique (i));
--#
-- source: t/user_var.test:19
insert into t2 select distinct i from t1;
--#
-- source: t/user_var.test:21
select distinct t2.i,@vv1:=if(sv1.i,1,0),@vv2:=if(sv2.i,1,0),@vv3:=if(sv3.i,1,0), @vv1+@vv2+@vv3 from t2 left join t1 as sv1 on sv1.i=t2.i and sv1.v=1 left join t1 as sv2 on sv2.i=t2.i and sv2.v=2 left join t1 as sv3 on sv3.i=t2.i and sv3.v=3;
--#
-- source: t/user_var.test:23
explain select * from t1 where i=@vv1;
--#
-- source: t/user_var.test:24
select @vv1,i,v from t1 where i=@vv1;
--#
-- source: t/user_var.test:25
explain select * from t1 where @vv1:=@vv1+1 and i=@vv1;
--#
-- source: t/user_var.test:26
explain select @vv1:=i from t1 where i=@vv1;
--#
-- source: t/user_var.test:31
set @a=0,@b=0;
--#
-- source: t/user_var.test:32
select @a:=10,   @b:=1,   @a > @b, @a < @b;
--#
-- source: t/user_var.test:34
select @a:="10", @b:="1", @a > @b, @a < @b;
--#
-- source: t/user_var.test:36
select @a:=10,   @b:=2,   @a > @b, @a < @b;
--#
-- source: t/user_var.test:37
select @a:="10", @b:="2", @a > @b, @a < @b;
--#
-- source: t/user_var.test:40
select @a:=1;
--#
-- source: t/user_var.test:41
select @a, @a:=1;
--#
-- source: t/user_var.test:43
create table t1 (id int, d double, c char(10));
--#
-- source: t/user_var.test:44
insert into t1 values (1,2.0, "test");
--#
-- source: t/user_var.test:45
select @c:=0;
--#
-- source: t/user_var.test:46
update t1 SET id=(@c:=@c+1);
--#
-- source: t/user_var.test:47
select @c;
--#
-- source: t/user_var.test:49
update t1 set id=(@c:=@c+1);
--#
-- source: t/user_var.test:52
select @c:=@c+1;
--#
-- source: t/user_var.test:53
select @d,(@d:=id),@d from t1;
--#
-- source: t/user_var.test:54
select @e,(@e:=d),@e from t1;
--#
-- source: t/user_var.test:55
select @f,(@f:=c),@f from t1;
--#
-- source: t/user_var.test:56
set @g=1;
--#
-- source: t/user_var.test:57
select @g,(@g:=c),@g from t1;
--#
-- source: t/user_var.test:58
select @c, @d, @e, @f;
--#
-- source: t/user_var.test:59
select @d:=id, @e:=id, @f:=id, @g:=@id from t1;
--#
-- source: t/user_var.test:60
select @c, @d, @e, @f, @g;
--#
-- source: t/user_var.test:64
select @a:=10, @b:=2, @a>@b, @a:="10", @b:="2", @a>@b, @a:=10, @b:=2, @a>@b, @a:="10", @b:="2", @a>@b;
--#
-- source: t/user_var.test:70
create table t1 (i int not null);
--#
-- source: t/user_var.test:71
insert t1 values (1),(2),(2),(3),(3),(3);
--#
-- source: t/user_var.test:72
select @a:=0;
--#
-- source: t/user_var.test:74
select @a, @a:=@a+count(*), count(*), @a from t1 group by i;
--#
-- source: t/user_var.test:77
select @a+0, @a:=@a+0+count(*), count(*), @a+0 from t1 group by i;
--#
-- source: t/user_var.test:81
select @a,@a:="hello",@a,@a:=3,@a,@a:="hello again" from t1 group by i;
--#
-- source: t/user_var.test:91
set @a=_latin2'test';
--#
-- source: t/user_var.test:92
select charset(@a),collation(@a),coercibility(@a);
--#
-- source: t/user_var.test:93
select @a=_latin2'TEST';
--#
-- source: t/user_var.test:94
select @a=_latin2'TEST' collate latin2_bin;
--#
-- source: t/user_var.test:96
set @a=_latin2'test' collate latin2_general_ci;
--#
-- source: t/user_var.test:104
select charset(@a:=_latin2'test');
--#
-- source: t/user_var.test:105
select collation(@a:=_latin2'test');
--#
-- source: t/user_var.test:106
select coercibility(@a:=_latin2'test');
--#
-- source: t/user_var.test:107
select collation(@a:=_latin2'test' collate latin2_bin);
--#
-- source: t/user_var.test:108
select coercibility(@a:=_latin2'test' collate latin2_bin);
--#
-- source: t/user_var.test:109
select (@a:=_latin2'test' collate latin2_bin) = _latin2'TEST';
--#
-- source: t/user_var.test:111
select (@a:=_latin2'test' collate latin2_bin) = _latin2'TEST' collate latin2_general_ci;
--#
-- source: t/user_var.test:117
set @var= NULL ;
--#
-- source: t/user_var.test:118
select FIELD( @var,'1it','Hit') as my_column;
--#
-- source: t/user_var.test:123
select @v, coercibility(@v);
--#
-- source: t/user_var.test:124
set @v1=null, @v2=1, @v3=1.1, @v4=now();
--#
-- source: t/user_var.test:125
select coercibility(@v1),coercibility(@v2),coercibility(@v3),coercibility(@v4);
--#
-- source: t/user_var.test:131
set session @honk=99;
--#
-- source: t/user_var.test:138
select @@local.max_allowed_packet;
--#
-- source: t/user_var.test:140
select @@session.max_allowed_packet;
--#
-- source: t/user_var.test:142
select @@global.max_allowed_packet;
--#
-- source: t/user_var.test:144
select @@max_allowed_packet;
--#
-- source: t/user_var.test:146
select @@Max_Allowed_Packet;
--#
-- source: t/user_var.test:148
select @@version;
--#
-- source: t/user_var.test:150
select @@global.version;
--#
-- source: t/user_var.test:157
set @first_var= NULL;
--#
-- source: t/user_var.test:158
create table t1 select @first_var;
--#
-- source: t/user_var.test:161
set @first_var= cast(NULL as signed integer);
--#
-- source: t/user_var.test:169
set @first_var= concat(NULL);
--#
-- source: t/user_var.test:173
set @first_var=1;
--#
-- source: t/user_var.test:174
set @first_var= cast(NULL as CHAR);
--#
-- source: t/user_var.test:184
set @a=18446744071710965857;
--#
-- source: t/user_var.test:189
CREATE TABLE `bigfailure` (
  `afield` BIGINT UNSIGNED NOT NULL
);
--#
-- source: t/user_var.test:192
INSERT INTO `bigfailure` VALUES (18446744071710965857);
--#
-- source: t/user_var.test:193
SELECT * FROM bigfailure;
--#
-- source: t/user_var.test:194
select * from (SELECT afield FROM bigfailure) as b;
--#
-- source: t/user_var.test:195
select * from bigfailure where afield = (SELECT afield FROM bigfailure);
--#
-- source: t/user_var.test:196
select * from bigfailure where afield = 18446744071710965857;
--#
-- source: t/user_var.test:199
select * from bigfailure where afield = 18446744071710965856+1;
--#
-- source: t/user_var.test:201
SET @a := (SELECT afield FROM bigfailure);
--#
-- source: t/user_var.test:203
SET @a := (select afield from (SELECT afield FROM bigfailure) as b);
--#
-- source: t/user_var.test:205
SET @a := (select * from bigfailure where afield = (SELECT afield FROM bigfailure));
--#
-- source: t/user_var.test:208
drop table bigfailure;
--#
-- source: t/user_var.test:215
insert into t1 values (1,2),(2,3),(3,1);
--#
-- source: t/user_var.test:217
select @var:=f2 from t1 group by f1 order by f2 desc limit 1;
--#
-- source: t/user_var.test:219
create table t2 as select @var:=f2 from t1 group by f1 order by f2 desc limit 1;
--#
-- source: t/user_var.test:236
select sql_small_result @var:=(2*id2) from tb1 group by id2 limit 1;
--#
-- source: t/user_var.test:238
select sql_small_result @var:=id2, @var1:=(2*id2) from tb1 group by id2 limit 1;
--#
-- source: t/user_var.test:239
select @var, @var1;
--#
-- source: t/user_var.test:240
select sql_small_result @var:=id2, @var1:=(2*id2) from tb1 group by id2 limit 2;
--#
-- source: t/user_var.test:242
select sql_small_result @var:=id2, @var1:=(2*id2)
  from tb1 group by id2 order by -id2;
--#
-- source: t/user_var.test:245
select sql_small_result @var:=id2, @var1:=(2*id2)
  from tb1 group by id2 order by id2 desc limit 2;
--#
-- source: t/user_var.test:249
select sql_small_result @var:=(id2+avg(id)) from tb1 group by id2 limit 1;
--#
-- source: t/user_var.test:251
select sql_small_result @var:=avg(id), @var1:=id2 from tb1 group by id2 limit 1;
--#
-- source: t/user_var.test:254
select sql_small_result
  distinct @var:=id2, @var1:=cast((avg(id) over(partition by id2)) as signed)
  from tb1 order by 1 limit 1;
--#
-- source: t/user_var.test:264
insert into city 'blah';
--#
-- source: t/user_var.test:271
create table t1(f1 int, f2 varchar(2), f3 float, f4 decimal(2,1));
--#
-- source: t/user_var.test:272
insert into t1 values 
  (1, "a", 1.5, 1.6), (1, "a", 1.5, 1.6), (2, "b", 2.5, 2.6),
  (3, "c", 3.5, 3.6), (4, "d", 4.5, 4.6), (1, "a", 1.5, 1.6),
  (3, "c", 3.5, 3.6), (1, "a", 1.5, 1.6);
--#
-- source: t/user_var.test:276
select @a:=f1, count(f1) from t1 group by 1 order by 1 desc;
--#
-- source: t/user_var.test:277
select @a:=f1, count(f1) from t1 group by 1 order by 1 asc;
--#
-- source: t/user_var.test:278
select @a:=f2, count(f2) from t1 group by 1 order by 1 desc;
--#
-- source: t/user_var.test:279
select @a:=f3, count(f3) from t1 group by 1 order by 1 desc;
--#
-- source: t/user_var.test:280
select @a:=f4, count(f4) from t1 group by 1 order by 1 desc;
--#
-- source: t/user_var.test:287
insert into t1 values (2), (1);
--#
-- source: t/user_var.test:288
select @i := f1 as j from t1 order by 1;
--#
-- source: t/user_var.test:293
insert into t1 values(5),(4),(4),(3),(2),(2),(2),(1);
--#
-- source: t/user_var.test:294
set @rownum := 0;
--#
-- source: t/user_var.test:295
set @rank := 0;
--#
-- source: t/user_var.test:296
set @prev_score := NULL;
--#
-- source: t/user_var.test:312
create table t1(b bigint);
--#
-- source: t/user_var.test:313
insert into t1 (b) values (10), (30), (10);
--#
-- source: t/user_var.test:314
set @var := 0;
--#
-- source: t/user_var.test:315
select if(b=@var, 999, b) , @var := b from t1  order by b;
--#
-- source: t/user_var.test:318
create temporary table t1 (id int);
--#
-- source: t/user_var.test:319
insert into t1 values (2), (3), (3), (4);
--#
-- source: t/user_var.test:320
set @lastid=-1;
--#
-- source: t/user_var.test:321
select @lastid != id, @lastid, @lastid := id from t1;
--#
-- source: t/user_var.test:324
create temporary table t1 (id bigint);
--#
-- source: t/user_var.test:334
INSERT INTO t1 VALUES (0, 0), (2, 1), (2, 3), (1, 1), (30, 20);
--#
-- source: t/user_var.test:335
SELECT a, b INTO @a, @b FROM t1 WHERE a=2 AND b=3 GROUP BY a, b;
--#
-- source: t/user_var.test:336
SELECT @a, @b;
--#
-- source: t/user_var.test:337
SELECT a, b FROM t1 WHERE a=2 AND b=3 GROUP BY a, b;
--#
-- source: t/user_var.test:343
CREATE TABLE t1 (f1 int(11) default NULL, f2 int(11) default NULL);
--#
-- source: t/user_var.test:344
CREATE TABLE t2 (f1 int(11) default NULL, f2 int(11) default NULL, foo int(11));
--#
-- source: t/user_var.test:345
CREATE TABLE t3 (f1 int(11) default NULL, f2 int(11) default NULL);
--#
-- source: t/user_var.test:347
INSERT INTO t1 VALUES(10, 10);
--#
-- source: t/user_var.test:349
INSERT INTO t2 VALUES(10, 10, 10);
--#
-- source: t/user_var.test:351
INSERT INTO t3 VALUES(10, 10);
--#
-- source: t/user_var.test:355
SELECT MIN(t2.f1),
@bar:= (SELECT MIN(t3.f2) FROM t3 WHERE t3.f2 > foo)
FROM t1,t2 WHERE t1.f1 = t2.f1 ORDER BY t2.f1;
--#
-- source: t/user_var.test:369
CREATE TRIGGER t_after_insert AFTER INSERT ON t1 FOR EACH ROW SET @bug42188 = 10;
--#
-- source: t/user_var.test:385
SELECT (@a:=(SELECT @a:=1 FROM t1 LIMIT 1)) AND COUNT(1) FROM t1 GROUP BY @a;
--#
-- source: t/user_var.test:387
SELECT IF(
  @v:=LEAST((SELECT 1 FROM t1 t2 LEFT JOIN t1 ON (@v) GROUP BY t1.a), a),
  count(*), 1) 
FROM t1 GROUP BY a LIMIT 1;
--#
-- source: t/user_var.test:399
select @v:=@v:=sum(1) from dual;
--#
-- source: t/user_var.test:406
CREATE TABLE t1(a DECIMAL(31,21));
--#
-- source: t/user_var.test:409
SELECT (@v:=a) <> (@v:=1) FROM t1;
--#
-- source: t/user_var.test:423
CREATE TABLE t1(f1 INT AUTO_INCREMENT, PRIMARY KEY(f1));
--#
-- source: t/user_var.test:425
INSERT INTO t1 SET f1 = NULL ;
--#
-- source: t/user_var.test:427
SET @aux = NULL ;
--#
-- source: t/user_var.test:428
INSERT INTO t1 SET f1 = @aux ;
--#
-- source: t/user_var.test:430
SET @aux1 = 0.123E-1;
--#
-- source: t/user_var.test:431
SET @aux1 = NULL;
--#
-- source: t/user_var.test:432
INSERT INTO t1 SET f1 = @aux1 ;
--#
-- source: t/user_var.test:438
CREATE TABLE t1(f1 VARCHAR(257) , f2 INT, PRIMARY KEY(f2));
--#
-- source: t/user_var.test:439
CREATE TRIGGER trg1 BEFORE INSERT ON t1 FOR EACH ROW SET @aux = 1;
--#
-- source: t/user_var.test:442
SET @aux = NULL;
--#
-- source: t/user_var.test:443
INSERT INTO test.t1 (f1, f2) VALUES (1, 1), (@aux, 2);
--#
-- source: t/user_var.test:445
SET @aux = 'text';
--#
-- source: t/user_var.test:447
INSERT INTO t1(f1, f2) VALUES (1, 3), (@aux, 4);
--#
-- source: t/user_var.test:449
SELECT f1, f2 FROM t1 ORDER BY f2;
--#
-- source: t/user_var.test:460
SET @bug12408412=1;
--#
-- source: t/user_var.test:461
SELECT GROUP_CONCAT(@bug12408412 ORDER BY 1) INTO @bug12408412;
--#
-- source: t/user_var.test:471
SELECT DISTINCT @a:=MIN(t1.a) FROM t1, t1 AS t2
GROUP BY @b:=(SELECT COUNT(*) > t2.a);
--#
-- source: t/user_var.test:482
SELECT DISTINCT POW(COUNT(*), @a:=(SELECT 1 FROM t1 LEFT JOIN t1 AS t2 ON @a))
AS b FROM t1 GROUP BY a;
--#
-- source: t/user_var.test:487
INSERT INTO t1 VALUES (1,2),(2,3),(3,1);
--#
-- source: t/user_var.test:490
SET @var=NULL;
--#
-- source: t/user_var.test:492
SELECT @var:=(SELECT f2 FROM t2 WHERE @var) FROM t1 GROUP BY f1 ORDER BY f2 DESC
LIMIT 1;
--#
-- source: t/user_var.test:494
SELECT @var;
--#
-- source: t/user_var.test:506
INSERT INTO t2 VALUES (1), (3), (5), (7), (9);
--#
-- source: t/user_var.test:509
INSERT INTO t3 VALUES (1), (4), (7), (10);
--#
-- source: t/user_var.test:511
SET @var1 = 6;
--#
-- source: t/user_var.test:516
SELECT t1.a, t2.a, t3.a, (@var1:= @var1+0) AS var
FROM t1
     LEFT JOIN t2 ON t1.a=t2.a AND t2.a < @var1
     LEFT JOIN t3 ON t1.a=t3.a AND t3.a < @var1;
--#
-- source: t/user_var.test:537
set    @X234567890123456789012345678901234567890123456789012345678901234 = 12;
--#
-- source: t/user_var.test:538
select @X234567890123456789012345678901234567890123456789012345678901234;
--#
-- source: t/user_var.test:542
set    @X2345678901234567890123456789012345678901234567890123456789012345 = 12;
--#
-- source: t/user_var.test:553
select @X2345678901234567890123456789012345678901234567890123456789012345;
--#
-- source: t/user_var.test:560
CREATE TABLE t1(a INT,KEY(a))ENGINE=INNODB;
--#
-- source: t/user_var.test:561
SELECT 1 NOT IN (SELECT 1 FROM t1 as t1 GROUP BY 1 LIKE (SELECT 1 FROM t1 as t2)) AS col;
--#
-- source: t/user_var.test:562
SELECT 1 NOT IN (SELECT 1 FROM t1 as t1 ORDER BY 1 LIKE (SELECT 1 FROM t1 as t2)) AS col;
--#
-- source: t/user_var.test:563
SET @c =(SELECT 1 NOT IN (SELECT 1 FROM t1 as t1 GROUP BY 1 LIKE (SELECT 1 FROM t1 as t2)) AS col);
--#
-- source: t/user_var.test:564
SET @d =(SELECT 1 NOT IN (SELECT 1 FROM t1 as t1 ORDER BY 1 LIKE (SELECT 1 FROM t1 as t2)) AS col);
--#
-- source: t/user_var.test:586
SET @x= 1;
--#
-- source: t/user_var.test:593
SET @x= 2;
--#
-- source: t/user_var.test:603
INSERT INTO t1 VALUES ('a', 'abcd');
--#
-- source: t/user_var.test:604
SELECT (@x:=b) FROM t1;
--#
-- source: t/user_var.test:605
SELECT * FROM t1 WHERE b = (SELECT (@x:=1) FROM t1) OR a = @x;
--#
-- source: t/user_var.test:606
SELECT (@x:=a) FROM t1;
--#
-- source: t/user_var.test:615
SET @c := FROM_UNIXTIME(1537002029);
--#
-- source: t/user_var.test:617
DO ((@c := (_utf32' -'))) SOUNDS LIKE(@c);
--#
-- source: t/user_var.test:626
CREATE TABLE t1 (pk INTEGER PRIMARY KEY, d DATE);
--#
-- source: t/user_var.test:627
INSERT INTO t1 VALUES(1, '2017-01-01');
--#
-- source: t/user_var.test:629
SELECT d < 00010101000000.0 AS a FROM t1;
--#
-- source: t/user_var.test:630
set @tsn= 00010101000000.0;
--#
-- source: t/user_var.test:632
SELECT d < @tsn AS a FROM t1;
--#
-- source: t/user_var.test:637
CREATE TABLE numbers
(pk INTEGER PRIMARY KEY,
 ui BIGINT UNSIGNED,
 si BIGINT
);
--#
-- source: t/user_var.test:643
INSERT INTO numbers VALUES
(0, 0, -9223372036854775808), (1, 18446744073709551615, 9223372036854775807);
--#
-- source: t/user_var.test:646
SET @ui_min = CAST(0 AS UNSIGNED);
--#
-- source: t/user_var.test:647
SET @ui_max = CAST(18446744073709551615 AS UNSIGNED);
--#
-- source: t/user_var.test:648
SET @si_min = CAST(-9223372036854775808 AS SIGNED);
--#
-- source: t/user_var.test:649
SET @si_max = CAST(9223372036854775807 AS SIGNED);
--#
-- source: t/user_var.test:651
PREPARE s1 FROM 'SELECT * FROM numbers WHERE ui=?';
--#
-- source: t/user_var.test:652
PREPARE s2 FROM 'SELECT * FROM numbers WHERE si=?';
--#
-- source: t/user_var.test:654
EXECUTE s1 USING @ui_min;
--#
-- source: t/user_var.test:655
EXECUTE s1 USING @ui_max;
--#
-- source: t/user_var.test:656
EXECUTE s1 USING @si_min;
--#
-- source: t/user_var.test:657
EXECUTE s1 USING @si_max;
--#
-- source: t/user_var.test:658
EXECUTE s2 USING @ui_min;
--#
-- source: t/user_var.test:659
EXECUTE s2 USING @ui_max;
--#
-- source: t/user_var.test:660
EXECUTE s2 USING @si_min;
--#
-- source: t/user_var.test:661
EXECUTE s2 USING @si_max;
--#
-- source: t/user_var.test:666
DROP TABLE numbers;
--#
-- source: t/user_var.test:670
CREATE TABLE strings
(pk INTEGER PRIMARY KEY,
 vc_ascii VARCHAR(20) COLLATE ascii_general_ci,
 vc_latin1 VARCHAR(20) COLLATE latin1_general_ci,
 vc_utf8mb4 VARCHAR(20) COLLATE utf8mb4_0900_ai_ci,
 vc_utf16 VARCHAR(20) COLLATE utf16_general_ci,
 vc_utf32 VARCHAR(20) COLLATE utf32_general_ci
);
--#
-- source: t/user_var.test:679
SET @str_ascii=_ASCII'abcxyz';
--#
-- source: t/user_var.test:685
INSERT INTO strings VALUES
(0, @str_ascii, @str_ascii, @str_ascii, @str_ascii, @str_ascii),
(1, @str_ascii, @str_utf8mb4, @str_utf8mb4, @str_utf8mb4, @str_utf8mb4);
--#
-- source: t/user_var.test:689
PREPARE s1 FROM 'SELECT HEX(vc_utf8mb4) FROM strings WHERE vc_ascii = ?';
--#
-- source: t/user_var.test:690
PREPARE s2 FROM 'SELECT HEX(vc_utf8mb4) FROM strings WHERE vc_latin1 = ?';
--#
-- source: t/user_var.test:691
PREPARE s3 FROM 'SELECT HEX(vc_utf8mb4) FROM strings WHERE vc_utf8mb4 = ?';
--#
-- source: t/user_var.test:692
PREPARE s4 FROM 'SELECT HEX(vc_utf8mb4) FROM strings WHERE vc_utf16 = ?';
--#
-- source: t/user_var.test:693
PREPARE s5 FROM 'SELECT HEX(vc_utf8mb4) FROM strings WHERE vc_utf32 = ?';
--#
-- source: t/user_var.test:695
EXECUTE s1 USING @str_ascii;
--#
-- source: t/user_var.test:697
EXECUTE s1 USING @str_latin1;
--#
-- source: t/user_var.test:699
EXECUTE s1 USING @str_utf8mb4;
--#
-- source: t/user_var.test:701
EXECUTE s1 USING @str_utf16;
--#
-- source: t/user_var.test:703
EXECUTE s1 USING @str_utf32;
--#
-- source: t/user_var.test:704
EXECUTE s2 USING @str_ascii;
--#
-- source: t/user_var.test:705
EXECUTE s2 USING @str_latin1;
--#
-- source: t/user_var.test:706
EXECUTE s2 USING @str_utf8mb4;
--#
-- source: t/user_var.test:707
EXECUTE s2 USING @str_utf16;
--#
-- source: t/user_var.test:708
EXECUTE s2 USING @str_utf32;
--#
-- source: t/user_var.test:709
EXECUTE s3 USING @str_ascii;
--#
-- source: t/user_var.test:710
EXECUTE s3 USING @str_latin1;
--#
-- source: t/user_var.test:711
EXECUTE s3 USING @str_utf8mb4;
--#
-- source: t/user_var.test:712
EXECUTE s3 USING @str_utf16;
--#
-- source: t/user_var.test:713
EXECUTE s3 USING @str_utf32;
--#
-- source: t/user_var.test:714
EXECUTE s4 USING @str_ascii;
--#
-- source: t/user_var.test:715
EXECUTE s4 USING @str_latin1;
--#
-- source: t/user_var.test:716
EXECUTE s4 USING @str_utf8mb4;
--#
-- source: t/user_var.test:717
EXECUTE s4 USING @str_utf16;
--#
-- source: t/user_var.test:718
EXECUTE s4 USING @str_utf32;
--#
-- source: t/user_var.test:719
EXECUTE s5 USING @str_ascii;
--#
-- source: t/user_var.test:720
EXECUTE s5 USING @str_latin1;
--#
-- source: t/user_var.test:721
EXECUTE s5 USING @str_utf8mb4;
--#
-- source: t/user_var.test:722
EXECUTE s5 USING @str_utf16;
--#
-- source: t/user_var.test:723
EXECUTE s5 USING @str_utf32;
--#
-- source: t/user_var.test:731
DROP TABLE strings;
--#
-- source: t/user_var.test:737
SELECT @maxint + 0e0;
--#
-- source: t/user_var.test:738
SELECT 18446744073709551615 + 0e0;
--#
-- source: t/user_var.test:740
SELECT @maxint + 0.0;
--#
-- source: t/user_var.test:741
SELECT 18446744073709551615 + 0.0;
--#
-- source: t/user_var.test:744
PREPARE s FROM 'SELECT 0e0 + ?';
--#
-- source: t/user_var.test:746
EXECUTE s USING @maxint;
--#
-- source: t/user_var.test:749
PREPARE s FROM 'SELECT 0.0 + ?';
--#
-- source: t/user_var.test:754
PREPARE s FROM 'SELECT 0 + ?';
--#
-- source: t/user_var.test:759
PREPARE s FROM 'SELECT concat(?,"")';
--#
-- source: t/user_var.test:766
do null not between 1 and @undefined_var;
--#
-- source: t/user_var.test:767
do null not between @undefined_var and 1;
--#
-- source: t/user_var.test:771
SET @f = _utf32 'a';
--#
-- source: t/user_var.test:773
INSERT INTO t1 VALUES ('2018-05-12 07:43:04'), ('2018-05-12 07:43:04');
--#
-- source: t/user_var.test:774
SELECT 1 FROM t1 WHERE @f<>'3761-03-28' XOR (@f:='5570-12-30') > a;
--#
-- source: t/user_var.test:779
CREATE TABLE t(a BIT(4), b INTEGER);
--#
-- source: t/user_var.test:780
SELECT AVG((@e:= a)) FROM t;
--#
-- source: t/user_var.test:781
SELECT AVG((@e:= a)) FROM t GROUP BY b;
--#
-- source: t/user_var.test:788
CREATE TABLE t1 (a TINYINT);
--#
-- source: t/user_var.test:790
SELECT (@a:=a) FROM t1 GROUP BY 1;
--#
-- source: t/using_hypergraph_optimizer.test:19
SELECT LOCATE('hypergraph_optimizer=on', @@session.optimizer_switch) > 0;
--#
-- source: t/using_hypergraph_optimizer.test:21
SET SESSION optimizer_switch='hypergraph_optimizer=off';
--#
-- source: t/using_hypergraph_optimizer.test:22
SELECT LOCATE('hypergraph_optimizer=off', @@session.optimizer_switch) > 0;
--#
-- source: t/using_hypergraph_optimizer.test:28
SELECT LOCATE('hypergraph_optimizer=on', @@global.optimizer_switch) > 0;
--#
-- source: t/using_hypergraph_optimizer.test:31
SELECT LOCATE('hypergraph_optimizer=off', @@global.optimizer_switch) > 0;
--#
-- source: t/using_hypergraph_optimizer.test:66
SET @x = (SELECT COUNT(*) FROM t);
--#
-- source: t/using_hypergraph_optimizer.test:71
SET @x = (SELECT COUNT(*) FROM t WHERE x >= 2);
--#
-- source: t/using_hypergraph_optimizer.test:76
SET @x = 1 + (SELECT COUNT(*) FROM t);
--#
-- source: t/using_hypergraph_optimizer.test:81
SET @x = 1 IN (SELECT x FROM t);
--#
-- source: t/using_hypergraph_optimizer.test:86
SET @x = EXISTS (SELECT x FROM t);
--#
-- source: t/using_hypergraph_optimizer.test:96
PREPARE ps_set FROM 'SET @x = (SELECT COUNT(*) FROM t)';
--#
-- source: t/using_hypergraph_optimizer.test:97
PREPARE ps_select FROM 'SELECT COUNT(*) FROM t';
--#
-- source: t/using_hypergraph_optimizer.test:99
EXECUTE ps_set;
--#
-- source: t/using_hypergraph_optimizer.test:103
EXECUTE ps_select;
--#
-- source: t/using_hypergraph_optimizer.test:183
INSERT INTO t1 VALUES ((SELECT COUNT(*) FROM t2));
--#
-- source: t/using_hypergraph_optimizer.test:186
SELECT x FROM t1;
--#
-- source: t/using_hypergraph_optimizer.test:189
INSERT INTO t1 VALUES (1 + (SELECT COUNT(*) FROM t2));
--#
-- source: t/using_hypergraph_optimizer.test:196
INSERT INTO t1 VALUES ((SELECT COUNT(*) FROM t2 WHERE x <= 2));
--#
-- source: t/using_hypergraph_optimizer.test:206
CREATE TABLE t3(x INT PRIMARY KEY);
--#
-- source: t/using_hypergraph_optimizer.test:208
INSERT INTO t3 VALUES (1) ON DUPLICATE KEY UPDATE x = (SELECT COUNT(*) FROM t1);
--#
-- source: t/using_hypergraph_optimizer.test:211
SELECT x FROM t3;
--#
-- source: t/using_hypergraph_optimizer.test:212
TRUNCATE t3;
--#
-- source: t/using_hypergraph_optimizer.test:233
CREATE TABLE t (x INTEGER, y INTEGER);
--#
-- source: t/using_hypergraph_optimizer.test:235
DELETE t FROM t WHERE x > 0;
--#
-- source: t/using_hypergraph_optimizer.test:239
DELETE FROM t WHERE x > 0;
--#
-- source: t/using_hypergraph_optimizer.test:248
CREATE TABLE t1 (x INTEGER, y INTEGER);
--#
-- source: t/using_hypergraph_optimizer.test:249
CREATE TABLE t2 (z INTEGER);
--#
-- source: t/using_hypergraph_optimizer.test:250
INSERT INTO t1 VALUES (1, 2), (2, 3), (3, 4);
--#
-- source: t/using_hypergraph_optimizer.test:251
INSERT INTO t2 VALUES (1), (3), (5);
--#
-- source: t/using_hypergraph_optimizer.test:253
UPDATE t1, t2 SET y = y + 1 WHERE x = z;
--#
-- source: t/using_hypergraph_optimizer.test:257
UPDATE t1 SET y = y + 1;
--#
-- source: t/using_hypergraph_optimizer.test:268
SET optimizer_trace='enabled=off';
--#
-- source: t/utf8_hugeid_ci.test:5
call mtr.add_suppression("Too big collation id");
--#
-- source: t/utf8_hugeid_ci.test:6
call mtr.add_suppression("Error while parsing");
--#
-- source: t/utf8_hugeid_ci.test:9
CREATE TABLE t1 (a VARCHAR(10)) COLLATE utf8mb3_hugeid_ci;
--#
-- source: t/utf8alias.test:7
SET @@sql_mode=REPLACE(@@sql_mode,'INTERPRET_UTF8_AS_UTF8MB4','');
--#
-- source: t/utf8alias.test:12
SET @@sql_mode=CONCAT(@@sql_mode,",","INTERPRET_UTF8_AS_UTF8MB4");
--#
-- source: t/utf8alias.test:53
CREATE TABLE
t1(f1 JSON, INDEX idx1 ((CAST(f1->>"$.name" AS CHAR(30)) COLLATE utf8_bin)));
--#
-- source: t/utf8alias.test:88
CREATE PROCEDURE p2()
BEGIN
  CREATE TABLE t2(a CHAR(1)) CHARACTER SET utf8;
END $
delimiter ;$
--enable_warnings

SET @@sql_mode=CONCAT(@@sql_mode,",","INTERPRET_UTF8_AS_UTF8MB4");

CALL p2();

DROP PROCEDURE p2;

SHOW CREATE TABLE t2;
DROP TABLE t2;

delimiter;
--#
-- source: t/utf8alias.test:105
CREATE PROCEDURE p2()
BEGIN
  CREATE TABLE t2(a CHAR(1)) CHARACTER SET utf8;
END $
delimiter ;$

SET @@sql_mode=REPLACE(@@sql_mode,'INTERPRET_UTF8_AS_UTF8MB4','');

CALL p2();

DROP PROCEDURE p2;

SHOW CREATE TABLE t2;
DROP TABLE t2;

SET @@sql_mode=default;

--echo 
--echo 
--echo 

SET @@sql_mode=REPLACE(@@sql_mode,'INTERPRET_UTF8_AS_UTF8MB4','');

--disable_warnings
delimiter;
--#
-- source: t/utf8alias.test:130
CREATE PROCEDURE p2(in a TEXT CHARSET utf8)
BEGIN
  DECLARE str text CHARSET utf8;
  SET str := a;
  CREATE TABLE t2(a CHAR(1)) CHARACTER SET utf8;
END $
delimiter ;$
--enable_warnings

SET @@sql_mode=CONCAT(@@sql_mode,",","INTERPRET_UTF8_AS_UTF8MB4");

--disable_warnings
CALL p2('s s s s s s');
--enable_warnings
SHOW CREATE PROCEDURE p2;


SELECT ROUTINE_DEFINITION FROM INFORMATION_SCHEMA.ROUTINES WHERE SPECIFIC_NAME = "p2";

DROP PROCEDURE p2;
SHOW CREATE TABLE t2;
DROP TABLE t2;

delimiter;
--#
-- source: t/utf8alias.test:154
CREATE PROCEDURE p2(in a TEXT CHARSET utf8)
BEGIN
  DECLARE str text CHARSET utf8;
  SET str := a;
  CREATE TABLE t2(a CHAR(1)) CHARACTER SET utf8;
END $
delimiter ;$

SET @@sql_mode=REPLACE(@@sql_mode,'INTERPRET_UTF8_AS_UTF8MB4','');

CALL p2('s s s s s s');
SHOW CREATE PROCEDURE p2;

SELECT ROUTINE_DEFINITION FROM INFORMATION_SCHEMA.ROUTINES WHERE SPECIFIC_NAME = "p2";

DROP PROCEDURE p2;
SHOW CREATE TABLE t2;
DROP TABLE t2;

SET @@sql_mode=default;

--echo 
--echo 
--echo 

SET @@sql_mode=REPLACE(@@sql_mode,'INTERPRET_UTF8_AS_UTF8MB4','');

--disable_warnings
CREATE TABLE t1(
  a CHAR(42) CHARACTER SET UTF8,
  b CHAR(42) CHARACTER SET UTF8
  GENERATED ALWAYS AS (regexp_like(a, _UTF8'^[a-z0-9-]+$')) VIRTUAL
  );
--enable_warnings

SHOW CREATE TABLE t1;
DROP TABLE t1;

--disable_warnings
CREATE TABLE t1(
  a CHAR(42) CHARACTER SET utf8 collate utf8_tolower_ci,
  b CHAR(42) CHARACTER SET utf8
  GENERATED ALWAYS AS (regexp_like(a, _utf8'^[a-z0-9-]+$')) VIRTUAL
  );
--enable_warnings

SHOW CREATE TABLE t1;
DROP TABLE t1;

--disable_warnings
CREATE TABLE t1(
  a CHAR(42) CHARACTER SET utf8 collate utf8_general_mysql500_ci,
  b CHAR(42) CHARACTER SET utf8
  GENERATED ALWAYS AS (regexp_like(a, _utf8'^[a-z0-9-]+$')) VIRTUAL
  );
--enable_warnings

SHOW CREATE TABLE t1;
DROP TABLE t1;

--error ER_INVALID_CHARACTER_STRING
CREATE TABLE t1(
  a CHAR(42) CHARACTER SET UTF8 DEFAULT _utf8 x'F09F8DA3'
  );

--disable_warnings
CREATE TABLE t1(
  a CHAR(42) CHARACTER SET UTF8 DEFAULT _utf8 '\u00DF'
  );
--enable_warnings

SHOW CREATE TABLE t1;
DROP TABLE t1;

SET @@sql_mode=CONCAT(@@sql_mode,",","INTERPRET_UTF8_AS_UTF8MB4");

CREATE TABLE t1(
  a CHAR(42) CHARACTER SET UTF8,
  b CHAR(42) CHARACTER SET UTF8
  GENERATED ALWAYS AS (regexp_like(a, _UTF8'^[a-z0-9-]+$')) VIRTUAL
  );

SHOW CREATE TABLE t1;
DROP TABLE t1;

--error ER_UNKNOWN_COLLATION
CREATE TABLE t1(
  a CHAR(42) CHARACTER SET UTF8 COLLATE UTF8_TOLOWER_CI,
  b CHAR(42) CHARACTER SET UTF8
  GENERATED ALWAYS AS (regexp_like(a, _UTF8'^[a-z0-9-]+$')) VIRTUAL
  );
SHOW WARNINGS;

--error ER_UNKNOWN_COLLATION
CREATE TABLE t1(
  a CHAR(42) CHARACTER SET utf8 collate UTF8_GENERAL_MYSQL500_CI,
  b CHAR(42) CHARACTER SET utf8
  GENERATED ALWAYS AS (regexp_like(a, _utf8'^[a-z0-9-]+$')) VIRTUAL
  );
SHOW WARNINGS;

CREATE TABLE t1(
  a CHAR(42) CHARACTER SET UTF8 DEFAULT _utf8 x'F09F8DA3'
  );

SHOW CREATE TABLE t1;
DROP TABLE t1;

SET @@sql_mode=default;
--#
-- source: t/utility_warnings.test:4
CREATE DATABASE db_25380000;
--#
-- source: t/utility_warnings.test:5
USE db_25380000;
--#
-- source: t/utility_warnings.test:6
CREATE TABLE t_25380000(a INT);
--#
-- source: t/utility_warnings.test:7
INSERT INTO t_25380000 VALUES(1);
--#
-- source: t/utility_warnings.test:96
DROP TABLE t_25380000;
--#
-- source: t/utility_warnings.test:97
DROP DATABASE db_25380000;
--#
-- source: t/validate_password_component.test:8
CALL mtr.add_suppression("Dictionary file open failed");
--#
-- source: t/validate_password_component.test:12
CALL mtr.add_suppression("Since the validate_password_policy is mentioned ");
--#
-- source: t/validate_password_component.test:16
CALL mtr.add_suppression("Dictionary file size exceeded");
--#
-- source: t/validate_password_component.test:23
CALL mtr.add_suppression("Effective value of validate_password.length is changed.");
--#
-- source: t/validate_password_component.test:29
CREATE USER 'base_user'@'localhost' IDENTIFIED BY 'pass';
