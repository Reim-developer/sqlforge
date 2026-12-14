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
-- source: t/time_zone.test:298
SELECT DATE_SUB( '2000-12-31 23:59:59+02:00', INTERVAL 1 SECOND );
--#
-- source: t/time_zone.test:299
SELECT DATE_FORMAT( '2009-10-10 23:59:59+02:00', '%W %M %Y' );
--#
-- source: t/time_zone.test:300
SELECT TIME( '2003-12-31 23:59:59+02:00' );
--#
-- source: t/time_zone.test:301
SELECT TIMESTAMP( '2003-12-31 23:59:59+02:00', '12:00:00' );
--#
-- source: t/time_zone.test:302
SELECT TIMESTAMPADD(MINUTE, 1, '2003-01-02 23:59:59+02:00' );
--#
-- source: t/time_zone.test:303
SELECT TIMESTAMPDIFF(MONTH, '2003-02-01 23:59:59+02:00', '2003-05-01' );
--#
-- source: t/time_zone.test:304
SELECT TO_SECONDS( '2009-11-29 23:59:59+02:00' );
--#
-- source: t/time_zone.test:305
SELECT UNIX_TIMESTAMP( '2015-11-13 23:59:59+02:00' );
--#
-- source: t/time_zone.test:311
SELECT CAST( '2001-01-01 00:00:00+02:00' AS DATETIME);
--#
-- source: t/time_zone.test:315
SELECT CONVERT_TZ( '2015-01-01 10:10:10', '+00:00', '+05:00' );
--#
-- source: t/time_zone.test:316
SELECT CONVERT_TZ( '2015-01-01 10:10:10+02:00', '+00:00', '+05:00' );
--#
-- source: t/time_zone.test:323
SELECT DATE_ADD( '2000-12-31 23:59:59+02:00', INTERVAL 1 SECOND);
--#
-- source: t/time_zone.test:324
SELECT DATE_SUB( '2000-12-31 23:59:59+02:00', INTERVAL 1 SECOND);
--#
-- source: t/time_zone.test:335
CREATE TABLE t2 ( a DATETIME(1) );
--#
-- source: t/time_zone.test:336
INSERT INTO t2 VALUES ( '2015-01-01 10:10:10.1+05:30' );
--#
-- source: t/time_zone.test:337
SELECT * FROM t2 WHERE a = '2015-01-01 04:40:10.1';
--#
-- source: t/time_zone.test:340
CREATE TABLE t2 ( a DATETIME(2) );
--#
-- source: t/time_zone.test:341
INSERT INTO t2 VALUES ( '2015-01-01 10:10:10.01+05:30' );
--#
-- source: t/time_zone.test:342
SELECT * FROM t2 WHERE a = '2015-01-01 04:40:10.01';
--#
-- source: t/time_zone.test:345
CREATE TABLE t2 ( a DATETIME(3) );
--#
-- source: t/time_zone.test:346
INSERT INTO t2 VALUES ( '2015-01-01 10:10:10.001+05:30' );
--#
-- source: t/time_zone.test:347
SELECT * FROM t2 WHERE a = '2015-01-01 04:40:10.001';
--#
-- source: t/time_zone.test:350
CREATE TABLE t2 ( a DATETIME(4) );
--#
-- source: t/time_zone.test:351
INSERT INTO t2 VALUES ( '2015-01-01 10:10:10.0001+05:30' );
--#
-- source: t/time_zone.test:352
SELECT * FROM t2 WHERE a = '2015-01-01 04:40:10.0001';
--#
-- source: t/time_zone.test:355
CREATE TABLE t2 ( a DATETIME(5) );
--#
-- source: t/time_zone.test:356
INSERT INTO t2 VALUES ( '2015-01-01 10:10:10.00001+05:30' );
--#
-- source: t/time_zone.test:357
SELECT * FROM t2 WHERE a = '2015-01-01 04:40:10.00001';
--#
-- source: t/time_zone.test:360
CREATE TABLE t2 ( a DATETIME(6) );
--#
-- source: t/time_zone.test:361
INSERT INTO t2 VALUES ( '2015-01-01 10:10:10.000001+05:30' );
--#
-- source: t/time_zone.test:362
SELECT * FROM t2 WHERE a = '2015-01-01 04:40:10.000001';
--#
-- source: t/time_zone.test:377
CREATE TABLE t2 ( a TIMESTAMP(6) );
--#
-- source: t/time_zone.test:395
INSERT INTO t1 VALUES ( '2038-01-19 03:14:08+00:00' );
--#
-- source: t/time_zone.test:401
INSERT INTO t1 VALUES ( '9999-12-31 23:59:59.999999+00:00' );
--#
-- source: t/time_zone.test:420
INSERT INTO t2 VALUES ( '2038-01-19 03:14:08+00:00' );
--#
-- source: t/time_zone.test:426
INSERT INTO t2 VALUES ( '9999-12-31 23:59:59.999999+00:00' );
--#
-- source: t/time_zone.test:434
INSERT INTO t1 VALUES ( '2038-01-19 03:14:08' );
--#
-- source: t/time_zone.test:439
INSERT INTO t1 VALUES ( '1969-12-31 23:59:59' );
--#
-- source: t/time_zone.test:458
SELECT TIMESTAMP '2020-00-01 08:00:00.123456+00:00';
--#
-- source: t/time_zone.test:460
SELECT TIMESTAMP '2020-01-00 08:00:00.123456+00:00';
--#
-- source: t/time_zone.test:462
CREATE TABLE t1 ( a DATETIME(6) );
--#
-- source: t/time_zone.test:465
INSERT INTO t1 VALUES ( '2020-00-01 00:00:00.123456+00:00' );
--#
-- source: t/time_zone.test:467
INSERT INTO t1 VALUES ( '2020-01-00 00:00:00.123456+00:00' );
--#
-- source: t/time_zone.test:470
SELECT * FROM t1 WHERE a = '2020-00-01 00:00:00.123456+00:00';
--#
-- source: t/time_zone.test:472
SELECT * FROM t1 WHERE a = '2020-01-00 00:00:00.123456+00:00';
--#
-- source: t/time_zone2.test:14
create table t1 (ts timestamp);
--#
-- source: t/time_zone2.test:18
insert into t1 (ts) values ('2003-03-30 02:30:00');
--#
-- source: t/time_zone2.test:37
select Name from mysql.time_zone_name where Name in
  ('UTC','Universal','MET','Europe/Moscow','leap/Europe/Moscow','Japan','CET','US/Pacific');
--#
-- source: t/time_zone2.test:40
create table t1 (i int, ts timestamp);
--#
-- source: t/time_zone2.test:46
insert into t1 (i, ts) values
  (unix_timestamp('2003-03-01 00:00:00'),'2003-03-01 00:00:00');
--#
-- source: t/time_zone2.test:49
insert into t1 (i, ts) values
  (unix_timestamp('2003-03-30 01:59:59'),'2003-03-30 01:59:59'),
  (unix_timestamp('2003-03-30 02:30:00'),'2003-03-30 02:30:00'),
  (unix_timestamp('2003-03-30 03:00:00'),'2003-03-30 03:00:00');
--#
-- source: t/time_zone2.test:54
insert into t1 (i, ts) values
  (unix_timestamp(20030330015959),20030330015959),
  (unix_timestamp(20030330023000),20030330023000),
  (unix_timestamp(20030330030000),20030330030000);
--#
-- source: t/time_zone2.test:59
insert into t1 (i, ts) values
  (unix_timestamp('2003-05-01 00:00:00'),'2003-05-01 00:00:00');
--#
-- source: t/time_zone2.test:62
insert into t1 (i, ts) values
  (unix_timestamp('2003-10-26 01:00:00'),'2003-10-26 01:00:00'),
  (unix_timestamp('2003-10-26 02:00:00'),'2003-10-26 02:00:00'),
  (unix_timestamp('2003-10-26 02:59:59'),'2003-10-26 02:59:59'),
  (unix_timestamp('2003-10-26 04:00:00'),'2003-10-26 04:00:00'),
  (unix_timestamp('2003-10-26 02:59:59'),'2003-10-26 02:59:59');
--#
-- source: t/time_zone2.test:77
insert into t1 (i, ts) values
  (unix_timestamp('2004-01-01 00:00:00'),'2004-01-01 00:00:00'),
  (unix_timestamp('2004-03-28 02:30:00'),'2004-03-28 02:30:00'),
  (unix_timestamp('2004-08-01 00:00:00'),'2003-08-01 00:00:00'),
  (unix_timestamp('2004-10-31 02:30:00'),'2004-10-31 02:30:00');
--#
-- source: t/time_zone2.test:100
insert into t1 (i, ts) values
  (unix_timestamp('1981-07-01 03:59:59'),'1981-07-01 03:59:59'),
  (unix_timestamp('1981-07-01 04:00:00'),'1981-07-01 04:00:00');
--#
-- source: t/time_zone2.test:105
select from_unixtime(362793609);
--#
-- source: t/time_zone2.test:115
insert into t1 values ('0000-00-00 00:00:00'),('1969-12-31 23:59:59'),
                      ('1970-01-01 00:00:00'),('1970-01-01 00:00:01'),
                      ('2038-01-19 03:14:07'),('2038-01-19 03:14:08');
--#
-- source: t/time_zone2.test:122
insert into t1 values ('0000-00-00 00:00:00'),('1970-01-01 00:30:00'),
                      ('1970-01-01 01:00:00'),('1970-01-01 01:00:01'),
                      ('2038-01-19 04:14:07'),('2038-01-19 04:14:08');
--#
-- source: t/time_zone2.test:129
insert into t1 values ('0000-00-00 00:00:00'),('1970-01-01 01:00:00'),
                      ('1970-01-01 01:30:00'),('1970-01-01 01:30:01'),
                      ('2038-01-19 04:44:07'),('2038-01-19 04:44:08');
--#
-- source: t/time_zone2.test:162
select convert_tz(now(),'UTC', 'Universal') = now();
--#
-- source: t/time_zone2.test:163
select convert_tz(now(),'utc', 'UTC') = now();
--#
-- source: t/time_zone2.test:169
select convert_tz('1917-11-07 12:00:00', 'MET', 'UTC');
--#
-- source: t/time_zone2.test:170
select convert_tz('1970-01-01 01:00:00', 'MET', 'UTC');
--#
-- source: t/time_zone2.test:171
select convert_tz('1970-01-01 01:00:01', 'MET', 'UTC');
--#
-- source: t/time_zone2.test:172
select convert_tz('2003-03-01 00:00:00', 'MET', 'UTC');
--#
-- source: t/time_zone2.test:173
select convert_tz('2003-03-30 01:59:59', 'MET', 'UTC');
--#
-- source: t/time_zone2.test:174
select convert_tz('2003-03-30 02:30:00', 'MET', 'UTC');
--#
-- source: t/time_zone2.test:175
select convert_tz('2003-03-30 03:00:00', 'MET', 'UTC');
--#
-- source: t/time_zone2.test:176
select convert_tz('2003-05-01 00:00:00', 'MET', 'UTC');
--#
-- source: t/time_zone2.test:177
select convert_tz('2003-10-26 01:00:00', 'MET', 'UTC');
--#
-- source: t/time_zone2.test:178
select convert_tz('2003-10-26 02:00:00', 'MET', 'UTC');
--#
-- source: t/time_zone2.test:179
select convert_tz('2003-10-26 02:59:59', 'MET', 'UTC');
--#
-- source: t/time_zone2.test:180
select convert_tz('2003-10-26 04:00:00', 'MET', 'UTC');
--#
-- source: t/time_zone2.test:181
select convert_tz('2038-01-19 04:14:07', 'MET', 'UTC');
--#
-- source: t/time_zone2.test:187
create table t1 (tz varchar(3));
--#
-- source: t/time_zone2.test:188
insert into t1 (tz) values ('MET'), ('UTC');
--#
-- source: t/time_zone2.test:189
select tz, convert_tz('2003-12-31 00:00:00',tz,'UTC'), convert_tz('2003-12-31 00:00:00','UTC',tz) from t1 order by tz;
--#
-- source: t/time_zone2.test:193
select convert_tz('2003-12-31 04:00:00', NULL, 'UTC');
--#
-- source: t/time_zone2.test:194
select convert_tz('2003-12-31 04:00:00', 'SomeNotExistingTimeZone', 'UTC');
--#
-- source: t/time_zone2.test:195
select convert_tz('2003-12-31 04:00:00', 'MET', 'SomeNotExistingTimeZone');
--#
-- source: t/time_zone2.test:196
select convert_tz('2003-12-31 04:00:00', 'MET', NULL);
--#
-- source: t/time_zone2.test:197
select convert_tz( NULL, 'MET', 'UTC');
--#
-- source: t/time_zone2.test:206
insert into t1 (ts) values (now());
--#
-- source: t/time_zone2.test:207
select convert_tz(ts, @@time_zone, 'Japan') from t1;
--#
-- source: t/time_zone2.test:216
select convert_tz('2005-01-14 17:00:00', 'UTC', custTimeZone) from (select 'UTC' as custTimeZone) as tmp;
--#
-- source: t/time_zone2.test:223
create table t1 select convert_tz(NULL, NULL, NULL);
--#
-- source: t/time_zone2.test:236
create table t1 (ldt datetime, udt datetime);
--#
-- source: t/time_zone2.test:242
insert into t1 (ldt) values ('2006-04-19 16:30:00');
--#
-- source: t/time_zone2.test:245
select ldt, f1(udt) as ldt2 from t1;
--#
-- source: t/time_zone2.test:263
CREATE TABLE t1 (t TIMESTAMP);
--#
-- source: t/time_zone2.test:271
SELECT CONVERT_TZ(NOW(), 'UTC', 'Europe/Moscow') IS NULL;
--#
-- source: t/time_zone2.test:272
UPDATE t1 SET t = CONVERT_TZ(t, 'UTC', 'Europe/Moscow');
--#
-- source: t/time_zone2.test:282
CREATE TABLE t1 (a SET('x') NOT NULL);
--#
-- source: t/time_zone2.test:284
SELECT CONVERT_TZ(1, a, 1) FROM t1;
--#
-- source: t/time_zone2.test:285
SELECT CONVERT_TZ(1, 1, a) FROM t1;
--#
-- source: t/time_zone2.test:294
CREATE TABLE t1 (a TIMESTAMP, b VARCHAR(30));
--#
-- source: t/time_zone2.test:297
INSERT INTO t1 VALUES
('2003-03-30 01:59:59', 'Before the gap'),
('2003-03-30 02:30:00', 'Inside the gap'),
('2003-03-30 03:00:00',  'After the gap');
--#
-- source: t/time_zone2.test:301
SELECT a, UNIX_TIMESTAMP(a), b FROM t1;
--#
-- source: t/time_zone2.test:303
SELECT UNIX_TIMESTAMP('2003-03-30 01:59:59'), 'Before the gap' AS b;
--#
-- source: t/time_zone2.test:304
SELECT UNIX_TIMESTAMP('2003-03-30 02:30:00'), 'Inside the gap' AS b;
--#
-- source: t/time_zone2.test:305
SELECT UNIX_TIMESTAMP('2003-03-30 03:00:00'), 'After the gap' AS b;
--#
-- source: t/time_zone2.test:333
SELECT FROM_UNIXTIME(0);
--#
-- source: t/time_zone2.test:334
SELECT UNIX_TIMESTAMP("1969-12-31 15:59:59");
--#
-- source: t/time_zone2.test:335
SELECT UNIX_TIMESTAMP("1969-12-31 16:00:00");
--#
-- source: t/time_zone2.test:336
SELECT UNIX_TIMESTAMP("1969-12-31 16:00:01");
--#
-- source: t/time_zone2.test:337
SELECT UNIX_TIMESTAMP("1970-01-01 00:00:01");
--#
-- source: t/time_zone2.test:338
SELECT UNIX_TIMESTAMP("2022-01-01 16:00:01");
--#
-- source: t/time_zone2_myisam.test:7
CREATE TABLE t1 (i INT PRIMARY KEY) ENGINE=MyISAM;
--#
-- source: t/time_zone2_myisam.test:8
CREATE TABLE t2 (i INT PRIMARY KEY) ENGINE=MyISAM;
--#
-- source: t/time_zone2_myisam.test:19
SELECT CONVERT_TZ('2015-01-01 00:00:00', 'UTC', 'No-such-time-zone');
--#
-- source: t/time_zone3.test:27
create table t1 (i int, c varchar(20));
--#
-- source: t/time_zone3.test:29
insert into t1 values
  (unix_timestamp("2004-01-01 00:00:00"), "2004-01-01 00:00:00");
--#
-- source: t/time_zone3.test:32
insert into t1 values
  (unix_timestamp("2004-03-28 01:59:59"), "2004-03-28 01:59:59"),
  (unix_timestamp("2004-03-28 02:30:00"), "2004-03-28 02:30:00"),
  (unix_timestamp("2004-03-28 03:00:00"), "2004-03-28 03:00:00");
--#
-- source: t/time_zone3.test:37
insert into t1 values
  (unix_timestamp('2004-05-01 00:00:00'),'2004-05-01 00:00:00');
--#
-- source: t/time_zone3.test:40
insert into t1 values
  (unix_timestamp('2004-10-31 01:00:00'),'2004-10-31 01:00:00'),
  (unix_timestamp('2004-10-31 02:00:00'),'2004-10-31 02:00:00'),
  (unix_timestamp('2004-10-31 02:59:59'),'2004-10-31 02:59:59'),
  (unix_timestamp('2004-10-31 04:00:00'),'2004-10-31 04:00:00'),
  (unix_timestamp('2004-10-31 02:59:59'),'2004-10-31 02:59:59');
--#
-- source: t/time_zone3.test:47
insert into t1 values
  (unix_timestamp('1981-07-01 03:59:59'),'1981-07-01 03:59:59'),
  (unix_timestamp('1981-07-01 04:00:00'),'1981-07-01 04:00:00');
--#
-- source: t/time_zone3.test:51
insert into t1 values
  (unix_timestamp('2009-01-01 02:59:59'),'2009-01-01 02:59:59'),
  (unix_timestamp('2009-01-01 03:00:00'),'2009-01-01 03:00:00');
--#
-- source: t/time_zone3.test:55
select i, from_unixtime(i), c from t1;
--#
-- source: t/time_zone3.test:64
insert into t1 values (19730101235900), (20040101235900);
--#
-- source: t/time_zone3.test:74
SELECT FROM_UNIXTIME(1230768022), FROM_UNIXTIME(1230768023), FROM_UNIXTIME(1230768024);
--#
-- source: t/time_zone4.test:13
select unix_timestamp('1969-12-31 14:00:01');
--#
-- source: t/time_zone_debug.test:18
SELECT CONVERT_TZ(a, a, a) FROM t1;
--#
-- source: t/time_zone_debug.test:33
SELECT CONVERT_TZ('2003-10-26 01:00:00', 'There-is-no-such-time-zone-1', 'UTC');
--#
-- source: t/time_zone_debug.test:48
SELECT @@SYSTEM_TIME_ZONE;
--#
-- source: t/time_zone_dst.test:7
CREATE TABLE ts (id INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
                 ts TIMESTAMP);
--#
-- source: t/time_zone_dst.test:10
SELECT @@GLOBAL.TIME_ZONE;
--#
-- source: t/time_zone_dst.test:14
INSERT INTO ts(ts) VALUES
('2020-03-28 23:40:00+00:00'),
('2020-03-29 00:00:00+00:00'),
('2020-03-29 00:20:00+00:00'),
('2020-03-29 00:40:00+00:00'),
('2020-03-29 01:00:00+00:00'),
('2020-03-29 01:20:00+00:00'),
('2020-03-29 01:40:00+00:00'),
('2020-03-29 02:00:00+00:00'),
('2020-03-29 02:20:00+00:00');
--#
-- source: t/time_zone_dst.test:27
SELECT id, ts, UNIX_TIMESTAMP(ts) FROM ts;
--#
-- source: t/time_zone_dst.test:33
INSERT INTO ts(ts) VALUES
('2020-10-24 23:40:00+00:00'),
('2020-10-25 00:00:00+00:00'),
('2020-10-25 00:20:00+00:00'),
('2020-10-25 00:40:00+00:00'),
('2020-10-25 01:00:00+00:00'),
('2020-10-25 01:20:00+00:00'),
('2020-10-25 01:40:00+00:00'),
('2020-10-25 02:00:00+00:00'),
('2020-10-25 02:20:00+00:00');
--#
-- source: t/time_zone_dst.test:48
SELECT COUNT(*) FROM diffs;
--#
-- source: t/time_zone_dst.test:55
DROP TABLE ts;
--#
-- source: t/time_zone_grant.test:23
create table t1 (a int, b datetime);
--#
-- source: t/time_zone_grant.test:24
create table t2 (c int, d datetime);
--#
-- source: t/time_zone_grant.test:32
select convert_tz('2004-10-21 19:00:00', 'Europe/Moscow', 'UTC');
--#
-- source: t/time_zone_grant.test:33
select convert_tz(b, 'Europe/Moscow', 'UTC') from t1;
--#
-- source: t/time_zone_grant.test:35
update t1, t2 set t1.b = convert_tz('2004-10-21 19:00:00', 'Europe/Moscow', 'UTC')
              where t1.a = t2.c and t2.d = (select max(d) from t2);
--#
-- source: t/time_zone_grant.test:39
select * from mysql.time_zone_name;
--#
-- source: t/time_zone_grant.test:41
select Name, convert_tz('2004-10-21 19:00:00', Name, 'UTC') from mysql.time_zone_name;
--#
-- source: t/time_zone_grant.test:63
select convert_tz('2004-11-31 12:00:00', 'Europe/Moscow', 'UTC');
--#
-- source: t/time_zone_grant.test:65
update t1, t2 set t1.b = convert_tz('2004-11-30 12:00:00', 'Europe/Moscow', 'UTC')
              where t1.a = t2.c and t2.d = (select max(d) from t2);
--#
-- source: t/time_zone_grant.test:71
select Name, convert_tz('2004-11-30 12:00:00', Name, 'UTC') from mysql.time_zone_name;
--#
-- source: t/time_zone_grant.test:79
create table t2 (a int, b varchar(40));
--#
-- source: t/time_zone_grant.test:80
update t1 set b = '2005-01-01 10:00';
--#
-- source: t/time_zone_grant.test:81
update t1 set b = convert_tz(b, 'UTC', 'UTC');
--#
-- source: t/time_zone_grant.test:82
update t1 join t2 on (t1.a = t2.a) set t1.b = '2005-01-01 10:00' where t2.b = 'foo';
--#
-- source: t/time_zone_grant.test:83
update t1 join t2 on (t1.a = t2.a) set t1.b = convert_tz('2005-01-01 10:00','UTC','UTC') where t2.b = 'foo';
--#
-- source: t/time_zone_grant.test:104
insert into t1 values (1, 20010101000000), (2, 20020101000000);
--#
-- source: t/time_zone_grant.test:108
create view v1 as select a, convert_tz(b, 'UTC', 'Europe/Moscow') as lb from t1;
--#
-- source: t/time_zone_grant.test:112
select * from v1, mysql.time_zone;
--#
-- source: t/time_zone_grant.test:115
create view v1 as select a, convert_tz(b, 'UTC', 'Europe/Moscow') as lb from t1, mysql.time_zone;
--#
-- source: t/time_zone_with_dst.test:16
CREATE TABLE ts1 ( a TIMESTAMP );
--#
-- source: t/time_zone_with_dst.test:17
CREATE TABLE dt1 ( a DATETIME );
--#
-- source: t/time_zone_with_dst.test:19
CREATE TABLE ts2 ( a TIMESTAMP );
--#
-- source: t/time_zone_with_dst.test:20
CREATE TABLE dt2 ( a DATETIME );
--#
-- source: t/time_zone_with_dst.test:22
CREATE TABLE ts3 ( a TIMESTAMP );
--#
-- source: t/time_zone_with_dst.test:23
CREATE TABLE dt3 ( a DATETIME );
--#
-- source: t/time_zone_with_dst.test:25
CREATE TABLE ts4 ( a TIMESTAMP );
--#
-- source: t/time_zone_with_dst.test:26
CREATE TABLE dt4 ( a DATETIME );
--#
-- source: t/time_zone_with_dst.test:38
INSERT INTO ts1 VALUES ('2018-10-28 00:30:00+00:00'),
                       ('2018-10-28 00:59:00+00:00'),
                       ('2018-10-28 01:00:00+00:00'),
                       ('2018-10-28 01:30:00+00:00');
--#
-- source: t/time_zone_with_dst.test:43
SELECT * FROM ts1;
--#
-- source: t/time_zone_with_dst.test:47
INSERT INTO dt1 VALUES ('2018-10-28 00:30:00+00:00'),
                       ('2018-10-28 00:59:00+00:00'),
                       ('2018-10-28 01:00:00+00:00'),
                       ('2018-10-28 01:30:00+00:00');
--#
-- source: t/time_zone_with_dst.test:52
SELECT * FROM dt1;
--#
-- source: t/time_zone_with_dst.test:59
INSERT INTO ts2 VALUES ('2018-10-28 00:30:00+12:34'),
                       ('2018-10-28 00:59:00+12:34'),
                       ('2018-10-28 01:00:00+12:34'),
                       ('2018-10-28 01:30:00+12:34');
--#
-- source: t/time_zone_with_dst.test:64
SELECT * FROM ts2;
--#
-- source: t/time_zone_with_dst.test:68
INSERT INTO dt2 VALUES ('2018-10-28 00:30:00+12:34'),
                       ('2018-10-28 00:59:00+12:34'),
                       ('2018-10-28 01:00:00+12:34'),
                       ('2018-10-28 01:30:00+12:34');
--#
-- source: t/time_zone_with_dst.test:73
SELECT * FROM dt2;
--#
-- source: t/time_zone_with_dst.test:78
INSERT INTO ts3 VALUES ('2018-10-27 23:06:00-01:24'),
                       ('2018-10-27 23:06:00-01:53'),
                       ('2018-10-27 23:06:00-01:54'),
                       ('2018-10-27 23:06:00-02:24');
--#
-- source: t/time_zone_with_dst.test:83
SELECT * FROM ts3;
--#
-- source: t/time_zone_with_dst.test:87
INSERT INTO dt3 VALUES ('2018-10-27 23:06:00-01:24'),
                       ('2018-10-27 23:06:00-01:53'),
                       ('2018-10-27 23:06:00-01:54'),
                       ('2018-10-27 23:06:00-02:24');
--#
-- source: t/time_zone_with_dst.test:92
SELECT * FROM dt3;
--#
-- source: t/time_zone_with_dst.test:99
INSERT INTO ts4 VALUES ('2019-03-31 00:30:00+00:00'),
                       ('2019-03-31 00:59:00+00:00'),
                       ('2019-03-31 01:00:00+00:00'),
                       ('2019-03-31 01:30:00+00:00');
--#
-- source: t/time_zone_with_dst.test:104
SELECT * FROM ts4;
--#
-- source: t/time_zone_with_dst.test:108
INSERT INTO dt4 VALUES ('2019-03-31 00:30:00+00:00'),
                       ('2019-03-31 00:59:00+00:00'),
                       ('2019-03-31 01:00:00+00:00'),
                       ('2019-03-31 01:30:00+00:00');
--#
-- source: t/time_zone_with_dst.test:113
SELECT * FROM dt4;
--#
-- source: t/time_zone_with_dst.test:115
DROP TABLE ts1, dt1, ts2, dt2, ts3, dt3, ts4, dt4;
--#
-- source: t/timestamps_in_priv_tables.test:12
CREATE TABLE t1(i int, j int);
--#
-- source: t/timestamps_in_priv_tables.test:61
CREATE TABLE tables_bkp AS SELECT USER,TIMESTAMP FROM mysql.tables_priv;
--#
-- source: t/timestamps_in_priv_tables.test:62
CREATE TABLE columns_bkp AS SELECT USER,TIMESTAMP FROM mysql.columns_priv;
--#
-- source: t/timestamps_in_priv_tables.test:63
CREATE TABLE procs_bkp AS SELECT USER,TIMESTAMP FROM mysql.procs_priv;
--#
-- source: t/timestamps_in_priv_tables.test:64
CREATE TABLE proxies_bkp AS SELECT USER,TIMESTAMP FROM mysql.proxies_priv;
--#
-- source: t/timestamps_in_priv_tables.test:104
CREATE TABLE dump.tables_priv AS SELECT * FROM mysql.tables_priv;
--#
-- source: t/timestamps_in_priv_tables.test:115
DROP TABLE procs_bkp;
--#
-- source: t/timestamps_in_priv_tables.test:116
DROP TABLE columns_bkp;
--#
-- source: t/timestamps_in_priv_tables.test:117
DROP TABLE tables_bkp;
--#
-- source: t/timestamps_in_priv_tables.test:118
DROP TABLE proxies_bkp;
--#
-- source: t/tmpdir.test:37
CREATE TABLE test.t(a text);
--#
-- source: t/tmpdir.test:41
DROP TABLE test.t;
--#
-- source: t/transactional_acl_tables.test:21
SELECT user, host FROM mysql.user WHERE host = 'h';
--#
-- source: t/transactional_acl_tables.test:58
INSERT INTO mysql.user(user, host, ssl_cipher, x509_issuer, x509_subject)
VALUES ('u2', 'h', '', '', '');
--#
-- source: t/transactional_acl_tables.test:106
SELECT user, host, password_lifetime FROM mysql.user WHERE host = 'h';
--#
-- source: t/transactional_acl_tables.test:111
SELECT user, host FROM mysql.user WHERE user = 'u2' AND host = 'h' FOR UPDATE;
--#
-- source: t/transactional_acl_tables.test:213
SELECT user, host FROM mysql.user WHERE user = 'u1' AND host = 'h' FOR UPDATE;
--#
-- source: t/transactional_acl_tables.test:246
SELECT user, host, LENGTH(authentication_string)>0 FROM mysql.user WHERE host = 'h';
--#
-- source: t/transactional_acl_tables.test:344
SELECT user, select_priv FROM mysql.user WHERE host = 'h';
--#
-- source: t/transactional_acl_tables.test:395
SELECT * FROM mysql.db WHERE host = 'h';
--#
-- source: t/transactional_acl_tables.test:447
SELECT user, table_name, table_priv FROM mysql.tables_priv WHERE host = 'h';
--#
-- source: t/transactional_acl_tables.test:500
SELECT user, column_name, column_priv FROM mysql.columns_priv WHERE host = 'h';
--#
-- source: t/transactional_acl_tables.test:553
SELECT user, routine_name, proc_priv FROM mysql.procs_priv WHERE host = 'h';
--#
-- source: t/transactional_acl_tables.test:658
SELECT user FROM mysql.user WHERE host = 'h';
--#
-- source: t/trigger-compat-debug.test:29
DELETE FROM mysql.user WHERE User LIKE 'mysqltest_%';
--#
-- source: t/trigger-compat-debug.test:30
DELETE FROM mysql.db WHERE User LIKE 'mysqltest_%';
--#
-- source: t/trigger-compat-debug.test:31
DELETE FROM mysql.tables_priv WHERE User LIKE 'mysqltest_%';
--#
-- source: t/trigger-compat-debug.test:32
DELETE FROM mysql.columns_priv WHERE User LIKE 'mysqltest_%';
--#
-- source: t/trigger-compat-debug.test:55
CREATE TABLE t1(num_value INT);
--#
-- source: t/trigger-compat-debug.test:56
CREATE TABLE t2(user_str TEXT);
--#
-- source: t/trigger-compat-debug.test:74
CREATE TABLE patch (a blob);
--#
-- source: t/trigger-compat-debug.test:80
'$MYSQLD_DATADIR/mysqltest_db1/t1.TRG' 
FROM patch;
--#
-- source: t/trigger-compat-debug.test:82
DROP TABLE patch;
--#
-- source: t/trigger-compat-debug.test:98
SELECT trigger_name, definer FROM INFORMATION_SCHEMA.TRIGGERS ORDER BY trigger_name;
--#
-- source: t/trigger-compat-debug.test:103
SELECT * FROM INFORMATION_SCHEMA.TRIGGERS ORDER BY trigger_name;
--#
-- source: t/trigger-compat-debug.test:106
DROP TRIGGER wl2818_trg1;
--#
-- source: t/trigger-compat-debug.test:107
DROP TRIGGER wl2818_trg2;
--#
-- source: t/trigger-compat-debug.test:135
INSERT INTO t3 VALUES (1), (2), (3);
--#
-- source: t/trigger-compat-debug.test:210
UPDATE mysql.triggers SET action_statement = 'DELETE FROM t1 a USING t1 a',
  action_statement_utf8 = 'DELETE FROM t1 a USING t1 a'
  WHERE name = 'tr13';
--#
-- source: t/trigger-compat-debug.test:213
UPDATE mysql.triggers SET action_statement = 'DELETE FROM non_existing_table',
  action_statement_utf8 = 'DELETE FROM non_existing_table'
  WHERE name = 'tr14';
--#
-- source: t/trigger-compat-debug.test:216
UPDATE mysql.triggers SET action_statement = 'DELETE FROM non_existing_table a USING non_existing_table a',
  action_statement_utf8= 'DELETE FROM non_existing_table a USING non_existing_table a'
  WHERE name = 'tr15';
--#
-- source: t/trigger-compat-debug.test:238
UPDATE t1 SET a = 1 WHERE a = 1;
--#
-- source: t/trigger-compat-debug.test:243
DROP TRIGGER tr13;
--#
-- source: t/trigger-compat-debug.test:252
DROP TRIGGER tr11;
--#
-- source: t/trigger-compat-debug.test:253
DROP TRIGGER tr12;
--#
-- source: t/trigger-compat-debug.test:254
DROP TRIGGER tr14;
--#
-- source: t/trigger-compat-debug.test:255
DROP TRIGGER tr15;
--#
-- source: t/trigger-single-table.test:15
SELECT @@GLOBAL.table_open_cache_instances;
--#
-- source: t/trigger-single-table.test:18
CREATE FUNCTION transaction_id()
RETURNS BIGINT
BEGIN
  RETURN connection_id();
END;
//
DELIMITER ;//

CREATE TABLE t1
(
  id  BIGINT NOT NULL PRIMARY KEY,
  tr1 BIGINT NOT NULL,
  tr2 BIGINT NOT NULL
);

DELIMITER;
--#
-- source: t/trigger-single-table.test:34
CREATE TRIGGER t1_insert_trigger
BEFORE INSERT ON t1 FOR EACH ROW
BEGIN
    SET NEW.tr1 = connection_id();
    SET NEW.tr2 = transaction_id();
END;
//
DELIMITER ;//

INSERT INTO t1(id) VALUES (1);
SELECT id,
       tr1 = connection_id() AS "tr1 valid",
       tr2 = connection_id() AS "tr2 valid"
FROM t1
WHERE id=1;

--enable_connect_log
connect (conn1, localhost, root, , test);
connection conn1;

INSERT INTO t1(id) VALUES (2);
SELECT id,
       tr1 = connection_id() AS "tr1 valid", 
       tr2 = connection_id() AS "tr2 valid"
FROM t1
WHERE id=2;


SELECT COUNT(DISTINCT tr1), COUNT(DISTINCT tr2) FROM t1;

disconnect conn1;
connection default;

DROP TABLE t1;
DROP FUNCTION transaction_id;


--source include/wait_until_count_sessions.inc
--#
-- source: t/trigger-trans.test:11
create table t1 (a varchar(16), b int) engine=innodb;
--#
-- source: t/trigger-trans.test:13
create trigger t1_bi before insert on t1 for each row
begin
 set new.a := upper(new.a);
 set new.b := new.b + 3;
end|
delimiter ;|
select trigger_schema, trigger_name, event_object_schema,
       event_object_table, action_statement from information_schema.triggers
       where event_object_schema = 'test' and event_object_table = 't1';
insert into t1 values ('The Lion', 10);
select * from t1;
optimize table t1;
select trigger_schema, trigger_name, event_object_schema,
       event_object_table, action_statement from information_schema.triggers
       where event_object_schema = 'test' and event_object_table = 't1';
insert into t1 values ('The Unicorn', 20);
select * from t1;
alter table t1 add column c int default 0;
select trigger_schema, trigger_name, event_object_schema,
       event_object_table, action_statement from information_schema.triggers
       where event_object_schema = 'test' and event_object_table = 't1';
insert into t1 values ('Alice', 30, 1);
select * from t1;

alter table t1 rename to t1;
select trigger_schema, trigger_name, event_object_schema,
       event_object_table, action_statement from information_schema.triggers
       where event_object_schema = 'test' and event_object_table = 't1';
insert into t1 values ('The Crown', 40, 1);
select * from t1;
alter table t1 rename to t1, add column d int default 0;
select trigger_schema, trigger_name, event_object_schema,
       event_object_table, action_statement from information_schema.triggers
       where event_object_schema = 'test' and event_object_table = 't1';
insert into t1 values ('The Pie', 50, 1, 1);
select * from t1;
alter table t1 add primary key(b), algorithm=copy;
select trigger_schema, trigger_name, event_object_schema,
       event_object_table, action_statement from information_schema.triggers
       where event_object_schema = 'test' and event_object_table = 't1';
insert into t1 values ('The Mirror', 60, 1, 1);
select * from t1;
drop table t1;





--disable_warnings
DROP TABLE IF EXISTS t1;
DROP TABLE IF EXISTS t2;
--enable_warnings

CREATE TABLE t1(a INT PRIMARY KEY) ENGINE=innodb;
CREATE TABLE t2(b INT, FOREIGN KEY(b) REFERENCES t1(a)) ENGINE=innodb;

INSERT INTO t1 VALUES (1);

CREATE TRIGGER t1_bd BEFORE DELETE ON t1 FOR EACH ROW SET @a = 1;
CREATE TRIGGER t1_ad AFTER DELETE ON t1 FOR EACH ROW SET @b = 1;

SET @a = 0;
SET @b = 0;

--error ER_TRUNCATE_ILLEGAL_FK
TRUNCATE t1;

SELECT @a, @b;

DELETE FROM t1;

SELECT @a, @b;

INSERT INTO t1 VALUES (1);

DELETE FROM t1;

SELECT @a, @b;

DROP TABLE t2, t1;


--echo End of 5.0 tests

--echo BUG
--echo Trigger fired multiple times leads to gaps in auto_increment sequence
create table t1 (a int, val char(1)) engine=InnoDB;
create table t2 (b int auto_increment primary key,
 val char(1)) engine=InnoDB;
create trigger t1_after_insert after
 insert on t1 for each row insert into t2 set val=NEW.val;
insert into t1 values ( 123, 'a'), ( 123, 'b'), ( 123, 'c'),
 (123, 'd'), (123, 'e'), (123, 'f'), (123, 'g');
insert into t1 values ( 654, 'a'), ( 654, 'b'), ( 654, 'c'),
 (654, 'd'), (654, 'e'), (654, 'f'), (654, 'g');
select * from t2 order by b;
drop trigger t1_after_insert;
drop table t1,t2;


--echo Bug
--echo Code fixed in Bug

--enable_connect_log

CREATE TABLE t1 (id int unsigned PRIMARY KEY, val int DEFAULT 0)
ENGINE=InnoDB;
INSERT INTO t1 (id) VALUES (1), (2);

CREATE TABLE t2 (id int PRIMARY KEY);
CREATE TABLE t3 LIKE t2;


DELIMITER //;
CREATE TRIGGER bef_insert BEFORE INSERT ON t2 FOR EACH ROW
BEGIN
   DECLARE CONTINUE HANDLER FOR 1062 BEGIN END;
   INSERT INTO t3 (id) VALUES (NEW.id);
   INSERT INTO t3 (id) VALUES (NEW.id);
END//
DELIMITER ;//


START TRANSACTION;
UPDATE t1 SET val = val + 1;


--connect (con2,localhost,root,,test,,)
SET SESSION innodb_lock_wait_timeout = 2;

--error ER_LOCK_WAIT_TIMEOUT
UPDATE t1 SET val = val + 1;



INSERT INTO t2 (id) VALUES (1);


disconnect con2;
--source include/wait_until_disconnected.inc
connection default; 

DROP TABLE t3, t2, t1;

--disable_connect_log
--#
-- source: t/trigger-trans_myisam.test:16
create table t1 (c int primary key) engine=innodb;
--#
-- source: t/trigger-trans_myisam.test:17
create table t2 (c int) engine=myisam;
--#
-- source: t/trigger-trans_myisam.test:18
create table t3 (c int) engine=myisam;
--#
-- source: t/trigger-trans_myisam.test:19
insert into t1 (c) values (1);
--#
-- source: t/trigger.test:24
drop trigger trg;
--#
-- source: t/trigger.test:28
insert into t1 values (123);
--#
-- source: t/trigger.test:36
create table t1 (i int not null, j int);
--#
-- source: t/trigger.test:38
create trigger trg before insert on t1 for each row 
begin 
  if isnull(new.j) then
    set new.j:= new.i * 10;
  end if;
end|
insert into t1 (i) values (1)|
insert into t1 (i,j) values (2, 3)|
select * from t1|
drop trigger trg|
drop table t1|
delimiter ;|



create table t1 (i int not null primary key);
create trigger trg after insert on t1 for each row 
  set @a:= if(@a,concat(@a, ":", new.i), new.i);
set @a:="";
insert into t1 values (2),(3),(4),(5);
select @a;
drop trigger trg;
drop table t1;



create table t1 (aid int not null primary key, balance int not null default 0);
insert into t1 values (1, 1000), (2,3000);
delimiter;
--#
-- source: t/trigger.test:67
create trigger trg before update on t1 for each row 
begin
  declare loc_err varchar(255);
  if abs(new.balance - old.balance) > 1000 then
    set new.balance:= old.balance;
    set loc_err := concat("Too big change for aid = ", new.aid);
    set @update_failed:= if(@update_failed, concat(@a, ":", loc_err), loc_err);
  end if;
end|
set @update_failed:=""|
update t1 set balance=1500|
select @update_failed;
select * from t1|
drop trigger trg|
drop table t1|
delimiter ;|


create table t1 (i int);
insert into t1 values (1),(2),(3),(4);
create trigger trg after update on t1 for each row 
  set @total_change:=@total_change + new.i - old.i;
set @total_change:=0;
update t1 set i=3;
select @total_change;
drop trigger trg;
drop table t1;



create table t1 (i int);
insert into t1 values (1),(2),(3),(4);
create trigger trg before delete on t1 for each row 
  set @del_sum:= @del_sum + old.i;
set @del_sum:= 0;
delete from t1 where i <= 3;
select @del_sum;
drop trigger trg;
drop table t1;



create table t1 (i int);
insert into t1 values (1),(2),(3),(4);
create trigger trg after delete on t1 for each row set @del:= 1;
set @del:= 0;
delete from t1 where i <> 0;
select @del;
drop trigger trg;
drop table t1;


create table t1 (i int, j int);

delimiter;
--#
-- source: t/trigger.test:122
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
set @fired:="";
insert into t1 values (1,2),(2,3),(3,14);
select @fired;
select * from t1;
update t1 set j= 20;
select @fired;
select * from t1;

drop trigger trg1;
drop trigger trg2;
drop trigger trg3;
drop table t1;




create table t1 (id int not null primary key, data int);
create trigger t1_bi before insert on t1 for each row
  set @log:= concat(@log, "(BEFORE_INSERT: new=(id=", new.id, ", data=", new.data,"))");
create trigger t1_ai after insert on t1 for each row
  set @log:= concat(@log, "(AFTER_INSERT: new=(id=", new.id, ", data=", new.data,"))");
create trigger t1_bu before update on t1 for each row
  set @log:= concat(@log, "(BEFORE_UPDATE: old=(id=", old.id, ", data=", old.data,
                                        ") new=(id=", new.id, ", data=", new.data,"))");
create trigger t1_au after update on t1 for each row
  set @log:= concat(@log, "(AFTER_UPDATE: old=(id=", old.id, ", data=", old.data,
                                       ") new=(id=", new.id, ", data=", new.data,"))");
create trigger t1_bd before delete on t1 for each row
  set @log:= concat(@log, "(BEFORE_DELETE: old=(id=", old.id, ", data=", old.data,"))");
create trigger t1_ad after delete on t1 for each row
  set @log:= concat(@log, "(AFTER_DELETE: old=(id=", old.id, ", data=", old.data,"))");

set @log:= "";
insert into t1 values (1, 1);
select @log;

set @log:= "";
insert ignore t1 values (1, 2);
select @log;

set @log:= "";
insert into t1 (id, data) values (1, 3), (2, 2) on duplicate key update data= data + 1;
select @log;







set @log:= "";
replace t1 values (1, 4), (3, 3);
select @log;


drop trigger t1_bd;
drop trigger t1_ad;
set @log:= "";
replace t1 values (1, 5);
select @log;


drop table t1;






create table t1 (id int primary key, data varchar(10), fk int);
create table t2 (event varchar(100));
create table t3 (id int primary key);
create trigger t1_ai after insert on t1 for each row 
  insert into t2 values (concat("INSERT INTO t1 id=", new.id, " data='", new.data, "'"));
insert into t1 (id, data) values (1, "one"), (2, "two");
select * from t1;
select * from t2;
drop trigger t1_ai;

delimiter;
--#
-- source: t/trigger.test:221
create trigger t1_bi before insert on t1 for each row
begin
  if exists (select id from t3 where id=new.fk) then
    insert into t2 values (concat("INSERT INTO t1 id=", new.id, " data='", new.data, "' fk=", new.fk));
  else
    insert into t2 values (concat("INSERT INTO t1 FAILED id=", new.id, " data='", new.data, "' fk=", new.fk));
    set new.id= NULL;
  end if;
end|
delimiter ;|
insert into t3 values (1);
--error ER_BAD_NULL_ERROR
insert into t1 values (4, "four", 1), (5, "five", 2);
select * from t1;
select * from t2;
drop table t1, t2, t3;

create table t1 (id int primary key, data varchar(10));
create table t2 (seq int);
insert into t2 values (10);
create function f1 () returns int return (select max(seq) from t2);
delimiter;
--#
-- source: t/trigger.test:243
create trigger t1_bi before insert on t1 for each row
begin
  if new.id > f1() then
    set new.id:= f1();
  end if;
end|
delimiter ;|
insert into t1 values (1, "first");
insert into t1 values (f1(), "max");
select * from t1;
drop table t1, t2;
drop function f1;


create table t1 (id int primary key, fk_t2 int);
create table t2 (id int primary key, fk_t3 int);
create table t3 (id int primary key);
insert into t1 values (1,1), (2,1), (3,2);
insert into t2 values (1,1), (2,2);
insert into t3 values (1), (2);
create trigger t3_ad after delete on t3 for each row
  delete from t2 where fk_t3=old.id;
create trigger t2_ad after delete on t2 for each row
  delete from t1 where fk_t2=old.id;
delete from t3 where id = 1;
select * from t1 left join (t2 left join t3 on t2.fk_t3 = t3.id) on t1.fk_t2 = t2.id;
drop table t1, t2, t3;


create table t1 (id int primary key, copy int);
create table t2 (id int primary key, data int);
insert into t2 values (1,1), (2,2);
create trigger t1_bi before insert on t1 for each row
  set new.copy= (select data from t2 where id = new.id);
create trigger t1_bu before update on t1 for each row
  set new.copy= (select data from t2 where id = new.id);
insert into t1 values (1,3), (2,4), (3,3);
update t1 set copy= 1 where id = 2;
select * from t1;
drop table t1, t2;




create table t1 (i int);
create table t3 (i int);

--error ER_TRG_NO_SUCH_ROW_IN_TRG
create trigger trg before insert on t1 for each row set @a:= old.i;
--error ER_TRG_NO_SUCH_ROW_IN_TRG
create trigger trg before delete on t1 for each row set @a:= new.i;
--error ER_TRG_CANT_CHANGE_ROW
create trigger trg before update on t1 for each row set old.i:=1;
--error ER_TRG_NO_SUCH_ROW_IN_TRG
create trigger trg before delete on t1 for each row set new.i:=1;
--error ER_TRG_CANT_CHANGE_ROW
create trigger trg after update on t1 for each row set new.i:=1;
--error ER_BAD_FIELD_ERROR
create trigger trg before update on t1 for each row set new.j:=1;
--error ER_BAD_FIELD_ERROR
create trigger trg before update on t1 for each row set @a:=old.j;






--error ER_NO_SUCH_TABLE
create trigger trg before insert on t2 for each row set @a:=1;

create trigger trg before insert on t1 for each row set @a:=1;
--error ER_TRG_ALREADY_EXISTS
create trigger trg after insert on t1 for each row set @a:=1;
--error ER_TRG_ALREADY_EXISTS
create trigger trg before insert on t3 for each row set @a:=1;
create trigger trg2 before insert on t3 for each row set @a:=1;
drop trigger trg2;
drop trigger trg;

--error ER_TRG_DOES_NOT_EXIST
drop trigger trg;

create view v1 as select * from t1;
--error ER_WRONG_OBJECT
create trigger trg before insert on v1 for each row set @a:=1;
drop view v1;

drop table t1;
drop table t3;

create temporary table t1 (i int);
--error ER_TRG_ON_VIEW_OR_TEMP_TABLE
create trigger trg before insert on t1 for each row set @a:=1;
drop table t1;









create table t1 (x1col char);  
create trigger tx1 before insert on t1 for each row set new.x1col = 'x';
insert into t1 values ('y');
drop trigger tx1;
drop table t1;







create table t1 (i int);
insert into t1 values (1), (2);
create trigger trg1 before delete on t1 for each row set @del_before:= @del_before + old.i;
create trigger trg2 after delete on t1 for each row set @del_after:= @del_after + old.i;
set @del_before:=0, @del_after:= 0;
delete from t1;
select @del_before, @del_after;
drop trigger trg1;
drop trigger trg2;
drop table t1;



create table t1 (a int);
create trigger trg1 before insert on t1 for each row set new.a= 10;
drop table t1;
create table t1 (a int);
insert into t1 values ();
select * from t1;
drop table t1;


create database mysqltest;
use mysqltest;
create table t1 (i int);
create trigger trg1 before insert on t1 for each row set @a:= 1;

drop database mysqltest;
use test;



create database mysqltest;
create table mysqltest.t1 (i int);
--error ER_TRG_IN_WRONG_SCHEMA
create trigger trg1 before insert on mysqltest.t1 for each row set @a:= 1;
use mysqltest;
--error ER_NO_SUCH_TABLE
create trigger test.trg1 before insert on t1 for each row set @a:= 1;
drop database mysqltest;
use test;




create table t1 (i int, j int default 10, k int not null, key (k));
create table t2 (i int);
insert into t1 (i, k) values (1, 1);
insert into t2 values (1);
create trigger trg1 before update on t1 for each row set @a:= @a + new.j - old.j;
create trigger trg2 after update on t1 for each row set @b:= "Fired";
set @a:= 0, @b:= "";

update t1, t2 set j = j + 10 where t1.i = t2.i;
select @a, @b;
insert into t1 values (2, 13, 2);
insert into t2 values (2);
set @a:= 0, @b:= "";


update t1, t2 set j = j + 15 where t1.i = t2.i and t1.k >= 2;
select @a, @b;



create trigger trg3 before delete on t1 for each row set @c:= @c + old.j;
create trigger trg4 before delete on t2 for each row set @d:= @d + old.i;
create trigger trg5 after delete on t1 for each row set @e:= "After delete t1 fired";
create trigger trg6 after delete on t2 for each row set @f:= "After delete t2 fired";
set @c:= 0, @d:= 0, @e:= "", @f:= "";
delete t1, t2 from t1, t2 where t1.i = t2.i;
select @c, @d, @e, @f;

drop table t1, t2;




delimiter;
--#
-- source: t/trigger.test:437
create table t1 (i int, j int default 10)|
create table t2 (i int)|
insert into t2 values (1), (2)|
create trigger trg1 before insert on t1 for each row 
begin
  if new.i = 1 then
    set new.j := 1;
  end if;
end|
create trigger trg2 after insert on t1 for each row set @a:= 1|
set @a:= 0|
insert into t1 (i) select * from t2|
select * from t1|
select @a|

drop table t1, t2|
delimiter ;|


create table t1 (i int, j int, k int);
create trigger trg1 before insert on t1 for each row set new.k = new.i;
create trigger trg2 after insert on t1 for each row set @b:= "Fired"; 
set @b:="";

load data infile '../../std_data/rpl_loaddata.dat' into table t1 (@a, i);
select *, @b from t1;
set @b:="";

load data infile '../../std_data/loaddata5.dat' into table t1 fields terminated by '' enclosed by '' (i, j);
select *, @b from t1;

drop table t1;

create table t1 (i int, bt int, k int, key(k));
create table t2 (i int);
insert into t1 values (1, 1, 1), (2, 2, 2);
insert into t2 values (1), (2), (3);

create trigger bi before insert on t1 for each row set @a:= new.bt;
create trigger bu before update on t1 for each row set @a:= new.bt;
create trigger bd before delete on t1 for each row set @a:= old.bt;
alter table t1 drop column bt;



--error ER_BAD_FIELD_ERROR
insert into t1 values (3, 3);
select * from t1;
--error ER_BAD_FIELD_ERROR
update t1 set i = 2;
select * from t1;
--error ER_BAD_FIELD_ERROR
delete from t1;
select * from t1;
--error ER_BAD_FIELD_ERROR
load data infile '../../std_data/loaddata5.dat' into table t1 fields terminated by '' enclosed by '' (i, k);
select * from t1;
--error ER_BAD_FIELD_ERROR
insert into t1 select 3, 3;
select * from t1;

--error ER_BAD_FIELD_ERROR
update t1, t2 set k = k + 10 where t1.i = t2.i;
select * from t1;
--error ER_BAD_FIELD_ERROR
update t1, t2 set k = k + 10 where t1.i = t2.i and k < 2;
select * from t1;

--error ER_BAD_FIELD_ERROR
delete t1, t2 from t1 straight_join t2 where t1.i = t2.i;
select * from t1;
--error ER_BAD_FIELD_ERROR
delete t2, t1 from t2 straight_join t1 where t1.i = t2.i;
select * from t1;



alter table t1 add primary key (i);
drop trigger bi;
--error ER_BAD_FIELD_ERROR
insert into t1 values (2, 4) on duplicate key update k= k + 10;
select * from t1;
--error ER_BAD_FIELD_ERROR
replace into t1 values (2, 4);
select * from t1;

drop table t1, t2;





create table t1 (col1 int, col2 int); 
insert into t1 values (1, 2);
create function bug5893 () returns int return 5;
create trigger t1_bu before update on t1 for each row set new.col1= bug5893();
drop function bug5893; 
--error ER_SP_DOES_NOT_EXIST
update t1 set col2 = 4;

drop trigger t1_bu;
drop table t1;




set sql_mode='ansi';
create table t1 ("t1 column" int);
create trigger t1_bi before insert on t1 for each row set new."t1 column" = 5;
set sql_mode="";
insert into t1 values (0);

create trigger t1_af after insert on t1 for each row set @a=10;
insert into t1 values (0);
select * from t1;
select @a;
--replace_column 6 
show triggers;
drop table t1;

set sql_mode="traditional";
create table t1 (a date);

insert into t1 values ('2004-01-00');
set sql_mode="";
create trigger t1_bi before insert on t1 for each row set new.a = '2004-01-00';
set sql_mode="traditional";
insert into t1 values ('2004-01-01');
select * from t1;
set sql_mode=default;
show create table t1;
--replace_column 6 
show triggers;
drop table t1;




create table t1 (id int);
--error ER_STMT_NOT_ALLOWED_IN_SF_OR_TRG
create trigger t1_ai after insert on t1 for each row reset binary logs and gtids;
--error ER_STMT_NOT_ALLOWED_IN_SF_OR_TRG
create trigger t1_ai after insert on t1 for each row RESET REPLICA;
--error ER_STMT_NOT_ALLOWED_IN_SF_OR_TRG
create trigger t1_ai after insert on t1 for each row flush tables with read lock;
--error ER_STMT_NOT_ALLOWED_IN_SF_OR_TRG
create trigger t1_ai after insert on t1 for each row flush logs;
--error ER_STMT_NOT_ALLOWED_IN_SF_OR_TRG
create trigger t1_ai after insert on t1 for each row flush status;
--error ER_STMT_NOT_ALLOWED_IN_SF_OR_TRG
create trigger t1_ai after insert on t1 for each row flush user_resources;
--error ER_STMT_NOT_ALLOWED_IN_SF_OR_TRG
create trigger t1_ai after insert on t1 for each row flush tables;
--error ER_STMT_NOT_ALLOWED_IN_SF_OR_TRG
create trigger t1_ai after insert on t1 for each row flush privileges;

create trigger t1_ai after insert on t1 for each row call p1();
create procedure p1() flush tables;
--error ER_STMT_NOT_ALLOWED_IN_SF_OR_TRG
insert into t1 values (0);

drop procedure p1;
create procedure p1() reset binary logs and gtids;
--error ER_STMT_NOT_ALLOWED_IN_SF_OR_TRG
insert into t1 values (0);

drop procedure p1;
create procedure p1() RESET REPLICA;
--error ER_STMT_NOT_ALLOWED_IN_SF_OR_TRG
insert into t1 values (0);

drop procedure p1;
create procedure p1() flush privileges;
--error ER_STMT_NOT_ALLOWED_IN_SF_OR_TRG
insert into t1 values (0);

drop procedure p1;
create procedure p1() flush tables with read lock;
--error ER_STMT_NOT_ALLOWED_IN_SF_OR_TRG
insert into t1 values (0);

drop procedure p1;
create procedure p1() flush tables;
--error ER_STMT_NOT_ALLOWED_IN_SF_OR_TRG
insert into t1 values (0);

drop procedure p1;
create procedure p1() flush logs;
--error ER_STMT_NOT_ALLOWED_IN_SF_OR_TRG
insert into t1 values (0);

drop procedure p1;
create procedure p1() flush status;
--error ER_STMT_NOT_ALLOWED_IN_SF_OR_TRG
insert into t1 values (0);

drop procedure p1;
create procedure p1() flush user_resources;
--error ER_STMT_NOT_ALLOWED_IN_SF_OR_TRG
insert into t1 values (0);

drop procedure p1;
drop table t1;




create table t1 (id int, data int, username varchar(16));
insert into t1 (id, data) values (1, 0);
delimiter;
--#
-- source: t/trigger.test:647
create trigger t1_whoupdated before update on t1 for each row
begin
  declare user varchar(32);
  declare i int;
  select user() into user;
  set NEW.username = user;
  select count(*) from ((select 1) union (select 2)) as d1 into i;
end|
delimiter ;|
update t1 set data = 1;

connection addconroot1;
update t1 set data = 2;

connection default;
drop table t1;





create table t1 (c1 int, c2 datetime);
delimiter;
--#
-- source: t/trigger.test:682
create procedure bug11587(x char(16))
begin
  select "hello";
  select "hello again";
end|

create trigger tr1 before insert on t1 for each row 
begin 
  call bug11587(new.c2);
  set new.c2= '2004-04-02';
end|
delimiter ;|

--error ER_SP_NO_RETSET
insert into t1 (c1) values (4),(5),(6);
select * from t1;

drop procedure bug11587;
drop table t1;





create table t1 (f1 integer);
create table t2 (f2 integer);
create trigger t1_ai after insert on t1
  for each row insert into t2 values (new.f1+1);
create trigger t2_ai after insert on t2
  for each row insert into t1 values (new.f2+1);

set @SAVE_SP_RECURSION_LEVELS=@@max_sp_recursion_depth;
set @@max_sp_recursion_depth=100;
--error ER_CANT_UPDATE_USED_TABLE_IN_SF_OR_TRG
insert into t1 values (1);
set @@max_sp_recursion_depth=@SAVE_SP_RECURSION_LEVELS;
select * from t1;
select * from t2;
drop trigger t1_ai;
drop trigger t2_ai;
create trigger t1_bu before update on t1
  for each row insert into t1 values (2);
insert into t1 values (1);
--error ER_CANT_UPDATE_USED_TABLE_IN_SF_OR_TRG
update t1 set f1= 10;
select * from t1;
drop trigger t1_bu;
create trigger t1_bu before update on t1
  for each row delete from t1 where f1=new.f1;
--error ER_CANT_UPDATE_USED_TABLE_IN_SF_OR_TRG
update t1 set f1= 10;
select * from t1;
drop trigger t1_bu;

create trigger t1_bi before insert on t1
  for each row set new.f1=(select sum(f1) from t1);
insert into t1 values (3);
select * from t1;
drop trigger t1_bi;
drop tables t1, t2;








--disable_testcase BUG
create table t1 (id int);
create table t2 (id int);
create table t3 (id int);
create function f1() returns int return (select max(id)+2 from t2);
create view v1 as select f1() as f;


connection addconroot1;
lock tables t2 write;
connection default;
send insert into t1 values ((select max(id) from t2)), (2);
--sleep 1
connection addconroot2;
create trigger t1_trg before insert on t1 for each row set NEW.id:= 1;
connection addconroot1;
unlock tables;
connection default;
reap;
select * from t1;


insert into t2 values (3);
connection addconroot1;
lock tables t2 write;
connection default;
send insert into t1 values ((select max(id) from t2)), (4);
--sleep 1
connection addconroot2;
drop trigger t1_trg;
create trigger t1_trg before insert on t1 for each row
  insert into t3 values (new.id);
connection addconroot1;
unlock tables;
connection default;
reap;
select * from t1;
select * from t3;


connection addconroot1;
lock tables t2 write;
connection default;
send insert into t1 values ((select max(f) from v1)), (6);
--sleep 1
connection addconroot2;
drop trigger t1_trg;
create trigger t1_trg before insert on t1 for each row
  insert into t3 values (new.id + 100);
connection addconroot1;
unlock tables;
connection default;
reap;
select * from t1;
select * from t3;




drop trigger t1_trg;
connection addconroot1;
lock tables t2 write;
connection default;
send update t1, t2 set t1.id=10 where t1.id=t2.id;
--sleep 1
connection addconroot2;
create trigger t1_trg before update on t1 for each row
  insert into t3 values (new.id);
connection addconroot1;
unlock tables;
connection default;
reap;
select * from t1;
select * from t3;


drop view v1;
drop trigger t1_trg;
create view v1 as select t1.id as id1 from t1, t2 where t1.id= t2.id;
insert into t2 values (10);
connection addconroot1;
lock tables t2 write;
connection default;
send update v1 set id1= 11;
--sleep 1
connection addconroot2;
create trigger t1_trg before update on t1 for each row
  insert into t3 values (new.id + 100);
connection addconroot1;
unlock tables;
connection default;
reap;
select * from t1;
select * from t3;

drop function f1;
drop view v1;
drop table t1, t2, t3;
--enable_testcase





create table t1 (id int);
create table t2 (id int);
create trigger t1_bi before insert on t1 for each row insert into t2 values (new.id);
prepare stmt1 from "insert into t1 values (10)";
create procedure p1() insert into t1 values (10); 
call p1();

drop trigger t1_bi;

execute stmt1;
call p1();
deallocate prepare stmt1;
drop procedure p1;



create table t3 (id int);
create trigger t1_bi after insert on t1 for each row insert into t2 values (new.id);
prepare stmt1 from "insert into t1 values (10)";
create procedure p1() insert into t1 values (10); 
call p1();

drop trigger t1_bi;
create trigger t1_bi after insert on t1 for each row insert into t3 values (new.id);
execute stmt1;
call p1();
deallocate prepare stmt1;
drop procedure p1;
drop table t1, t2, t3;









create table t1 (a int);
DELIMITER //;
CREATE PROCEDURE `p1`()
begin
  insert into t1 values (1);
end//
create trigger trg before insert on t1 for each row 
begin 
  declare done int default 0;
  set done= not done;
end//
DELIMITER ;//
CALL p1();
drop procedure p1;
drop table t1;






connection addconwithoutdb;
--error ER_NO_DB_ERROR
create trigger t1_bi before insert on test.t1 for each row set @a:=0;
--error ER_NO_SUCH_TABLE
create trigger test.t1_bi before insert on t1 for each row set @a:=0;
--error ER_NO_DB_ERROR
drop trigger t1_bi;
connection default;






create table t1 (id int);
create trigger t1_bi before insert on t1 for each row set @a:=new.id;
create trigger t1_ai after insert on test.t1 for each row set @b:=new.id;
insert into t1 values (101);
select @a, @b;
--sorted_result
select trigger_schema, trigger_name, event_object_schema,
       event_object_table, action_statement from information_schema.triggers
       where event_object_schema = 'test';
rename table t1 to t2;

insert into t2 values (102);
select @a, @b;
--sorted_result
select trigger_schema, trigger_name, event_object_schema,
       event_object_table, action_statement from information_schema.triggers
       where event_object_schema = 'test';

alter table t2 rename to t3;
insert into t3 values (103);
select @a, @b;
--sorted_result
select trigger_schema, trigger_name, event_object_schema,
       event_object_table, action_statement from information_schema.triggers
       where event_object_schema = 'test';

alter table t3 rename to t4, add column val int default 0;
insert into t4 values (104, 1);
select @a, @b;
--sorted_result
select trigger_schema, trigger_name, event_object_schema,
       event_object_table, action_statement from information_schema.triggers
       where event_object_schema = 'test';

drop trigger t1_bi;
drop trigger t1_ai;
drop table t4;

create database mysqltest;
use mysqltest;
create table t1 (id int);
create trigger t1_bi before insert on t1 for each row set @a:=new.id;
insert into t1 values (101);
select @a;
--sorted_result
select trigger_schema, trigger_name, event_object_schema,
       event_object_table, action_statement from information_schema.triggers
       where event_object_schema = 'test' or event_object_schema = 'mysqltest';
--error ER_TRG_IN_WRONG_SCHEMA
rename table t1 to test.t2;
insert into t1 values (102);
select @a;
--sorted_result
select trigger_schema, trigger_name, event_object_schema,
       event_object_table, action_statement from information_schema.triggers
       where event_object_schema = 'test' or event_object_schema = 'mysqltest';

--error ER_TRG_DOES_NOT_EXIST
drop trigger test.t1_bi;

--error ER_TRG_IN_WRONG_SCHEMA
alter table t1 rename to test.t1;
insert into t1 values (103);
select @a;
--sorted_result
select trigger_schema, trigger_name, event_object_schema,
       event_object_table, action_statement from information_schema.triggers
       where event_object_schema = 'test' or event_object_schema = 'mysqltest';

--error ER_TRG_DOES_NOT_EXIST
drop trigger test.t1_bi;
--error ER_TRG_IN_WRONG_SCHEMA
alter table t1 rename to test.t1, add column val int default 0;
insert into t1 values (104);
select @a;
--sorted_result
select trigger_schema, trigger_name, event_object_schema,
       event_object_table, action_statement from information_schema.triggers
       where event_object_schema = 'test' or event_object_schema = 'mysqltest';

show create table t1;

--error ER_TRG_DOES_NOT_EXIST
drop trigger test.t1_bi;
drop trigger t1_bi;
drop table t1;
drop database mysqltest;
use test;




create table t1 (i int);
--error ER_SP_BADRETURN
create trigger t1_bi before insert on t1 for each row return 0;
insert into t1 values (1);
drop table t1;









create table t1 (a varchar(64), b int);
create table t2 like t1;
create trigger t1_ai after insert on t1 for each row
  set @a:= (select max(a) from t1);
insert into t1 (a) values
  ("Twas"),("brillig"),("and"),("the"),("slithy"),("toves"),
  ("Did"),("gyre"),("and"),("gimble"),("in"),("the"),("wabe");
create trigger t2_ai after insert on t2 for each row
  set @a:= (select max(a) from t2);
insert into t2 select * from t1;
load data infile '../../std_data/words.dat' into table t1 (a);
drop trigger t1_ai;
drop trigger t2_ai;

create function f1() returns int return (select max(b) from t1);
insert into t1 values
  ("All",f1()),("mimsy",f1()),("were",f1()),("the",f1()),("borogoves",f1()),
  ("And",f1()),("the",f1()),("mome", f1()),("raths",f1()),("outgrabe",f1());
create function f2() returns int return (select max(b) from t2);
insert into t2 select a, f2() from t1;
load data infile '../../std_data/words.dat' into table t1 (a) set b:= f1();
drop function f1;
drop function f2;
drop table t1, t2;







create table t1(i int not null, j int not null, n numeric(15,2), primary key(i,j));
create table t2(i int not null, n numeric(15,2), primary key(i));
delimiter;
--#
-- source: t/trigger.test:1067
create trigger t1_ai after insert on t1 for each row
begin
  declare sn numeric(15,2);
  select sum(n) into sn from t1 where i=new.i;
  replace into t2 values(new.i, sn);
end|
delimiter ;|
insert into t1 values
  (1,1,10.00),(1,2,10.00),(1,3,10.00),(1,4,10.00),(1,5,10.00),
  (1,6,10.00),(1,7,10.00),(1,8,10.00),(1,9,10.00),(1,10,10.00),
  (1,11,10.00),(1,12,10.00),(1,13,10.00),(1,14,10.00),(1,15,10.00);
select * from t1;
select * from t2;
drop tables t1, t2;




CREATE TABLE t1 (
    conn_id INT,
    trigger_conn_id INT
);
CREATE TRIGGER t1_bi BEFORE INSERT ON t1 FOR EACH ROW
  SET NEW.trigger_conn_id = CONNECTION_ID();

INSERT INTO t1 (conn_id, trigger_conn_id) VALUES (CONNECTION_ID(), -1);

connect (con1,localhost,root,,);
INSERT INTO t1 (conn_id, trigger_conn_id) VALUES (CONNECTION_ID(), -1);
connection default;
disconnect con1;

SELECT * FROM t1 WHERE conn_id != trigger_conn_id;

DROP TRIGGER t1_bi;
DROP TABLE t1;






CREATE TABLE t1 (i1 INT);

SET @save_sql_mode=@@sql_mode;

SET SQL_MODE='';

CREATE TRIGGER t1_ai AFTER INSERT ON t1 FOR EACH ROW
  SET @x = 5/0;

SET SQL_MODE='traditional';

CREATE TRIGGER t1_au AFTER UPDATE ON t1 FOR EACH ROW
  SET @x = 5/0;

SET @x=1;
INSERT INTO t1 VALUES (@x);
SELECT @x;

SET @x=2;
UPDATE t1 SET i1 = @x;
SELECT @x;

SET SQL_MODE='';

SET @x=3;
INSERT INTO t1 VALUES (@x);
SELECT @x;

SET @x=4;
UPDATE t1 SET i1 = @x;
SELECT @x;

SET @@sql_mode=@save_sql_mode;

DROP TRIGGER t1_ai;
DROP TRIGGER t1_au;
DROP TABLE t1;






--disable_warnings
DROP TABLE IF EXISTS t1;
DROP PROCEDURE IF EXISTS p1;
DROP PROCEDURE IF EXISTS p2;
--enable_warnings

CREATE TABLE t1 (i1 INT);



INSERT INTO t1 VALUES (3);
CREATE PROCEDURE p1(OUT i1 INT) DETERMINISTIC NO SQL SET i1 = 5;
CREATE PROCEDURE p2(INOUT i1 INT) DETERMINISTIC NO SQL SET i1 = i1 * 7;
delimiter //;
CREATE TRIGGER t1_bu BEFORE UPDATE ON t1 FOR EACH ROW
BEGIN
  CALL p1(NEW.i1);
  CALL p2(NEW.i1);
END//
delimiter ;//
UPDATE t1 SET i1 = 11 WHERE i1 = 3;
DROP TRIGGER t1_bu;
DROP PROCEDURE p2;
DROP PROCEDURE p1;



INSERT INTO t1 VALUES (13);
CREATE PROCEDURE p1(OUT i1 INT) DETERMINISTIC NO SQL SET @a = 17;
CREATE TRIGGER t1_bu BEFORE UPDATE ON t1 FOR EACH ROW
  CALL p1(OLD.i1);
--error ER_SP_NOT_VAR_ARG
UPDATE t1 SET i1 = 19 WHERE i1 = 13;
DROP TRIGGER t1_bu;
DROP PROCEDURE p1;

INSERT INTO t1 VALUES (23);
CREATE PROCEDURE p1(INOUT i1 INT) DETERMINISTIC NO SQL SET @a = i1 * 29;
CREATE TRIGGER t1_bu BEFORE UPDATE ON t1 FOR EACH ROW
  CALL p1(OLD.i1);
--error ER_SP_NOT_VAR_ARG
UPDATE t1 SET i1 = 31 WHERE i1 = 23;
DROP TRIGGER t1_bu;
DROP PROCEDURE p1;


INSERT INTO t1 VALUES (37);
CREATE PROCEDURE p1(OUT i1 INT) DETERMINISTIC NO SQL SET @a = 41;
CREATE TRIGGER t1_au AFTER UPDATE ON t1 FOR EACH ROW
  CALL p1(NEW.i1);
--error ER_SP_NOT_VAR_ARG
UPDATE t1 SET i1 = 43 WHERE i1 = 37;
DROP TRIGGER t1_au;
DROP PROCEDURE p1;

INSERT INTO t1 VALUES (47);
CREATE PROCEDURE p1(INOUT i1 INT) DETERMINISTIC NO SQL SET @a = i1 * 49;
CREATE TRIGGER t1_au AFTER UPDATE ON t1 FOR EACH ROW
  CALL p1(NEW.i1);
--error ER_SP_NOT_VAR_ARG
UPDATE t1 SET i1 = 51 WHERE i1 = 47;
DROP TRIGGER t1_au;
DROP PROCEDURE p1;


SELECT * FROM t1;

DROP TABLE t1;








delimiter;
--#
-- source: t/trigger.test:1230
create trigger wont_work after update on mysql.user for each row
begin
 set @a:= 1;
end|

use mysql|
--error ER_NO_TRIGGERS_ON_SYSTEM_SCHEMA
create trigger wont_work after update on event for each row
begin
 set @a:= 1;
end|
use test|
delimiter ;|








--disable_warnings
DROP TABLE IF EXISTS t1;
DROP TABLE IF EXISTS t2;
--enable_warnings

CREATE TABLE t1(c INT);
CREATE TABLE t2(c INT);

--error ER_WRONG_STRING_LENGTH
CREATE DEFINER=1234567890abcdefGHIKL1234567890abcdefGHIKL@localhost
  TRIGGER t1_bi BEFORE INSERT ON t1 FOR EACH ROW SET @a = 1;

--error ER_WRONG_STRING_LENGTH
CREATE DEFINER=some_user_name@host_1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890X
  TRIGGER t2_bi BEFORE INSERT ON t2 FOR EACH ROW SET @a = 2;



DROP TABLE t1;
DROP TABLE t2;





--disable_warnings
drop table if exists t1;
drop table if exists t2;
drop table if exists t3;
drop table if exists t4;
--enable_warnings

SET @save_sql_mode=@@sql_mode;

delimiter;
--#
-- source: t/trigger.test:1286
SET sql_mode='TRADITIONAL'|
create table t1 (id int(10) not null primary key, v int(10) )|
create table t2 (id int(10) not null primary key, v int(10) )|
create table t3 (id int(10) not null primary key, v int(10) )|
create table t4 (c int)|

create trigger t4_bi before insert on t4 for each row set @t4_bi_called:=1|
create trigger t4_bu before update on t4 for each row set @t4_bu_called:=1|

insert into t1 values(10, 10)|
set @a:=1/0|
select 1/0 from t1|

create trigger t1_bi before insert on t1 for each row set @a:=1/0|

insert into t1 values(20, 20)|

drop trigger t1_bi|
create trigger t1_bi before insert on t1 for each row
begin
  insert into t2 values (new.id, new.v);
  update t2 set v=v+1 where id= new.id;
  replace t3 values (new.id, 0);
  update t2, t3 set t2.v=new.v, t3.v=new.v where t2.id=t3.id;
  create temporary table t5 select * from t1;
  delete from t5;
  insert into t5 select * from t1;
  insert into t4 values (0);
  set @check= (select count(*) from t5);
  update t4 set c= @check;
  drop temporary table t5;

  set @a:=1/0;
end|

set @check=0, @t4_bi_called=0, @t4_bu_called=0|
insert into t1 values(30, 30)|
select @check, @t4_bi_called, @t4_bu_called|

delimiter ;|

SET @@sql_mode=@save_sql_mode;

drop table t1;
drop table t2;
drop table t3;
drop table t4;






create table t1 (i int, j int key);
insert into t1 values (1,1), (2,2), (3,3);
create trigger t1_bu before update on t1 for each row
  set new.j = new.j + 10;


update t1 set i= i+ 10 where j > 2;
select * from t1;
drop table t1;




CREATE TABLE t1 (a INT PRIMARY KEY);
CREATE TABLE t2 (a INT PRIMARY KEY);
INSERT INTO t1 VALUES (1),(2),(3),(4),(5),(6),(7),(8);

CREATE TRIGGER trg_t1 BEFORE DELETE on t1 FOR EACH ROW 
  INSERT INTO t2 VALUES (OLD.a);

FLUSH STATUS;
TRUNCATE t1;
SHOW STATUS LIKE 'handler_delete';
SELECT COUNT(*) FROM t2;

INSERT INTO t1 VALUES (1),(2),(3),(4),(5),(6),(7),(8);
DELETE FROM t2;

FLUSH STATUS;
DELETE FROM t1;
SHOW STATUS LIKE 'handler_delete';
SELECT COUNT(*) FROM t2;

DROP TRIGGER trg_t1;
DROP TABLE t1,t2;





--disable_warnings
drop table if exists t1;
drop function if exists f1;
--enable_warnings
create table t1 (i int);
create function f1() returns int return 10;
create trigger t1_bi before insert on t1 for each row set @a:= f1() + 10;
insert into t1 values ();
select @a;
connection addconroot1;
insert into t1 values ();
select @a;
connection default;
drop table t1;
drop function f1;





create table t1(a int, b varchar(50));


drop trigger not_a_trigger;

drop trigger if exists not_a_trigger;

create trigger t1_bi before insert on t1
for each row set NEW.b := "In trigger t1_bi";

insert into t1 values (1, "a");
drop trigger if exists t1_bi;
insert into t1 values (2, "b");
drop trigger if exists t1_bi;
insert into t1 values (3, "c");

select * from t1;

drop table t1;





SET sql_mode = 'NO_ENGINE_SUBSTITUTION';
CREATE TABLE t1 (
  id int NOT NULL DEFAULT '0',
  a  varchar(10) NOT NULL,
  b  varchar(10),
  c  varchar(10),
  d  timestamp NOT NULL,
  PRIMARY KEY (id, a)
);

CREATE TABLE t2 (
  fubar_id         int unsigned NOT NULL DEFAULT '0',
  last_change_time datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY  (fubar_id)
);

DELIMITER;
--#
-- source: t/trigger.test:1441
CREATE TRIGGER fubar_change
  AFTER UPDATE ON t1
    FOR EACH ROW
      BEGIN
        INSERT INTO t2 (fubar_id, last_change_time)
          SELECT DISTINCT NEW.id AS fubar_id, NOW() AS last_change_time
            FROM t1 WHERE (id = NEW.id) AND (OLD.c != NEW.c)
        ON DUPLICATE KEY UPDATE
          last_change_time =
            IF((fubar_id = NEW.id)AND(OLD.c != NEW.c),NOW(),last_change_time);
      END
|

DELIMITER ;|

INSERT INTO t1 (id,a, b,c,d) VALUES
 (1,'a','b','c',now()),(2,'a','b','c',now());

UPDATE t1 SET c='Bang!' WHERE id=1;

SELECT fubar_id FROM t2;

DROP TABLE t1,t2;
SET sql_mode = default;





--disable_warnings
DROP TABLE IF EXISTS bug21825_A;
DROP TABLE IF EXISTS bug21825_B;
--enable_warnings

CREATE TABLE bug21825_A (id int(10));
CREATE TABLE bug21825_B (id int(10));

delimiter //;

CREATE TRIGGER trgA AFTER INSERT ON bug21825_A
FOR EACH ROW
BEGIN
  INSERT INTO bug21825_B (id) values (1);
END//
delimiter ;//

INSERT INTO bug21825_A (id) VALUES (10);
INSERT INTO bug21825_A (id) VALUES (20);

DROP TABLE bug21825_B;


DELETE FROM bug21825_A WHERE id = 20;

DROP TABLE bug21825_A;






--disable_warnings
DROP TABLE IF EXISTS bug22580_t1;
DROP PROCEDURE IF EXISTS bug22580_proc_1;
DROP PROCEDURE IF EXISTS bug22580_proc_2;
--enable_warnings

CREATE TABLE bug22580_t1 (a INT, b INT);

DELIMITER |;
--#
-- source: t/trigger.test:1512
CREATE PROCEDURE bug22580_proc_2()
BEGIN
  DROP TABLE IF EXISTS bug22580_tmp;
  CREATE TEMPORARY TABLE bug22580_tmp (a INT);
  DROP TABLE bug22580_tmp;
END||

CREATE PROCEDURE bug22580_proc_1()
BEGIN
  CALL bug22580_proc_2();
END||

CREATE TRIGGER t1bu BEFORE UPDATE ON bug22580_t1
FOR EACH ROW 
BEGIN
  CALL bug22580_proc_1();
END||

DELIMITER ;||


INSERT INTO bug22580_t1 VALUES (1,1);

DROP TABLE bug22580_t1;
DROP PROCEDURE bug22580_proc_1;
DROP PROCEDURE bug22580_proc_2;




--disable_warnings
DROP TRIGGER IF EXISTS trg27006_a_update;
DROP TRIGGER IF EXISTS trg27006_a_insert;
--enable_warnings

CREATE TABLE t1 (
  `id` int(10) unsigned NOT NULL auto_increment,
  `val` varchar(10) NOT NULL,
  PRIMARY KEY  (`id`)
);
CREATE TABLE t2 like t1;
DELIMITER;
--#
-- source: t/trigger.test:1555
CREATE TRIGGER trg27006_a_insert AFTER INSERT ON t1 FOR EACH ROW
BEGIN
    insert into t2 values (NULL,new.val);
END |
CREATE TRIGGER trg27006_a_update AFTER UPDATE ON t1 FOR EACH ROW
BEGIN
    insert into t2 values (NULL,new.val);
END |
DELIMITER ;|

INSERT INTO t1(val) VALUES ('test1'),('test2');
SELECT * FROM t1;
SELECT * FROM t2;
INSERT INTO t1 VALUES (2,'test2') ON DUPLICATE KEY UPDATE val=VALUES(val);
INSERT INTO t1 VALUES (2,'test3') ON DUPLICATE KEY UPDATE val=VALUES(val);
INSERT INTO t1 VALUES (3,'test4') ON DUPLICATE KEY UPDATE val=VALUES(val);
SELECT * FROM t1;
SELECT * FROM t2;
DROP TRIGGER trg27006_a_insert;
DROP TRIGGER trg27006_a_update;
drop table t1,t2;





create table t1 (i int);
create trigger t1_bi before insert on t1 for each row set new.i = 7;
create trigger t1_ai after insert on t1 for each row set @a := 7;
create table t2 (j int);
insert into t2 values (1), (2);
set @a:="";
insert into t1 select * from t2;
select * from t1;
select @a;

drop trigger t1_bi;
drop trigger t1_ai;
create table t3 (isave int);
create trigger t1_bi before insert on t1 for each row insert into t3 values (new.i);
insert into t1 select * from t2;
select * from t1;
select * from t3;
drop table t1, t2, t3;

disconnect addconroot1;
disconnect addconroot2;
disconnect addconwithoutdb;

--echo
--echo Bug
--echo on X lock unnecessarily
--echo
--echo Ensure we do not open and lock tables for triggers we do not fire.
--echo
--disable_warnings
drop table if exists t1, t2;
drop trigger if exists trg_bug28502_au;
--enable_warnings

create table t1 (id int, count int);
create table t2 (id int);
delimiter;
--#
-- source: t/trigger.test:1619
create trigger trg_bug28502_au before update on t2
for each row
begin
  if (new.id is not null) then
    update t1 set count= count + 1 where id = old.id;
  end if;
end|

delimiter ;|
insert into t1 (id, count) values (1, 0);

lock table t1 write;

--connect (connection_insert, localhost, root, , test, , )
connection connection_insert;

insert into t2 set id=1;
connection default;
unlock tables;
update t2 set id=1 where id=1;
select * from t1;
select * from t2;

drop table t1, t2;
disconnect connection_insert;
--echo
--echo Additionally, provide test coverage for triggers and 
--echo all MySQL data changing commands.
--echo
--disable_warnings
drop table if exists t1, t2, t1_op_log;
drop view if exists v1;
drop trigger if exists trg_bug28502_bi;
drop trigger if exists trg_bug28502_ai;
drop trigger if exists trg_bug28502_bu;
drop trigger if exists trg_bug28502_au;
drop trigger if exists trg_bug28502_bd;
drop trigger if exists trg_bug28502_ad;
--enable_warnings
create table t1 (id int primary key auto_increment, operation varchar(255));
create table t2 (id int primary key);
create table t1_op_log(operation varchar(255));
create view v1 as select * from t1;
create trigger trg_bug28502_bi before insert on t1
for each row
  insert into t1_op_log (operation)
  values (concat("Before INSERT, new=", new.operation));

create trigger trg_bug28502_ai after insert on t1
for each row
  insert into t1_op_log (operation)
  values (concat("After INSERT, new=", new.operation));

create trigger trg_bug28502_bu before update on t1
for each row
  insert into t1_op_log (operation)
  values (concat("Before UPDATE, new=", new.operation,
                 ", old=", old.operation));

create trigger trg_bug28502_au after update on t1
for each row
  insert into t1_op_log (operation)
  values (concat("After UPDATE, new=", new.operation,
                 ", old=", old.operation));

create trigger trg_bug28502_bd before delete on t1
for each row
  insert into t1_op_log (operation)
  values (concat("Before DELETE, old=", old.operation));

create trigger trg_bug28502_ad after delete on t1
for each row
  insert into t1_op_log (operation)
  values (concat("After DELETE, old=", old.operation));

insert into t1 (operation) values ("INSERT");

set @id=last_insert_id();

select * from t1;
select * from t1_op_log;
truncate t1_op_log;

update t1 set operation="UPDATE" where id=@id;

select * from t1;
select * from t1_op_log;
truncate t1_op_log;

delete from t1 where id=@id;

select * from t1;
select * from t1_op_log;
truncate t1;
truncate t1_op_log;

insert into t1 (id, operation) values
(NULL, "INSERT ON DUPLICATE KEY UPDATE, inserting a new key")
on duplicate key update id=NULL, operation="Should never happen";

set @id=last_insert_id();

select * from t1;
select * from t1_op_log;
truncate t1_op_log;

insert into t1 (id, operation) values
(@id, "INSERT ON DUPLICATE KEY UPDATE, the key value is the same")
on duplicate key update id=NULL,
operation="INSERT ON DUPLICATE KEY UPDATE, updating the duplicate";

select * from t1;
select * from t1_op_log;
truncate t1;
truncate t1_op_log;

replace into t1 values (NULL, "REPLACE, inserting a new key");

set @id=last_insert_id();

select * from t1;
select * from t1_op_log;
truncate t1_op_log;

replace into t1 values (@id, "REPLACE, deleting the duplicate");

select * from t1;
select * from t1_op_log;
truncate t1;
truncate t1_op_log;

insert into t1
select NULL, "CREATE TABLE ... SELECT, inserting a new key";

set @id=last_insert_id();

select * from t1;
select * from t1_op_log;
truncate t1_op_log;

replace into t1
select @id, "CREATE TABLE ... REPLACE SELECT, deleting a duplicate key";

select * from t1;
select * from t1_op_log;
truncate t1;
truncate t1_op_log;

insert into t1 (id, operation)
select NULL, "INSERT ... SELECT, inserting a new key";

set @id=last_insert_id();

select * from t1;
select * from t1_op_log;
truncate t1_op_log;

insert into t1 (id, operation)
select @id,
"INSERT ... SELECT ... ON DUPLICATE KEY UPDATE, updating a duplicate"
on duplicate key update id=NULL,
operation="INSERT ... SELECT ... ON DUPLICATE KEY UPDATE, updating a duplicate";

select * from t1;
select * from t1_op_log;
truncate t1;
truncate t1_op_log;

replace into t1 (id, operation)
select NULL, "REPLACE ... SELECT, inserting a new key";

set @id=last_insert_id();

select * from t1;
select * from t1_op_log;
truncate t1_op_log;

replace into t1 (id, operation)
select @id, "REPLACE ... SELECT, deleting a duplicate";

select * from t1;
select * from t1_op_log;
truncate t1;
truncate t1_op_log;

insert into t1 (id, operation) values (1, "INSERT for multi-DELETE");
insert into t2 (id) values (1);

delete t1.*, t2.* from t1, t2 where t1.id=1;

select * from t1;
select * from t2;
select * from t1_op_log;
truncate t1;
truncate t2;
truncate t1_op_log;

insert into t1 (id, operation) values (1, "INSERT for multi-UPDATE");
insert into t2 (id) values (1);
update t1, t2 set t1.id=2, operation="multi-UPDATE" where t1.id=1;
update t1, t2
set t2.id=3, operation="multi-UPDATE, SET for t2, but the trigger is fired" where t1.id=2;

select * from t1;
select * from t2;
select * from t1_op_log;
truncate table t1;
truncate table t2;
truncate table t1_op_log;

--echo
--echo Now do the same but use a view instead of the base table.
--echo

insert into v1 (operation) values ("INSERT");

set @id=last_insert_id();

select * from t1;
select * from t1_op_log;
truncate t1_op_log;

update v1 set operation="UPDATE" where id=@id;

select * from t1;
select * from t1_op_log;
truncate t1_op_log;

delete from v1 where id=@id;

select * from t1;
select * from t1_op_log;
truncate t1;
truncate t1_op_log;

insert into v1 (id, operation) values
(NULL, "INSERT ON DUPLICATE KEY UPDATE, inserting a new key")
on duplicate key update id=NULL, operation="Should never happen";

set @id=last_insert_id();

select * from t1;
select * from t1_op_log;
truncate t1_op_log;

insert into v1 (id, operation) values
(@id, "INSERT ON DUPLICATE KEY UPDATE, the key value is the same")
on duplicate key update id=NULL,
operation="INSERT ON DUPLICATE KEY UPDATE, updating the duplicate";

select * from t1;
select * from t1_op_log;
truncate t1;
truncate t1_op_log;

replace into v1 values (NULL, "REPLACE, inserting a new key");

set @id=last_insert_id();

select * from t1;
select * from t1_op_log;
truncate t1_op_log;

replace into v1 values (@id, "REPLACE, deleting the duplicate");

select * from t1;
select * from t1_op_log;
truncate t1;
truncate t1_op_log;

insert into v1
select NULL, "CREATE TABLE ... SELECT, inserting a new key";

set @id=last_insert_id();

select * from t1;
select * from t1_op_log;
truncate t1_op_log;

replace into v1
select @id, "CREATE TABLE ... REPLACE SELECT, deleting a duplicate key";

select * from t1;
select * from t1_op_log;
truncate t1;
truncate t1_op_log;

insert into v1 (id, operation)
select NULL, "INSERT ... SELECT, inserting a new key";

set @id=last_insert_id();

select * from t1;
select * from t1_op_log;
truncate t1_op_log;

insert into v1 (id, operation)
select @id,
"INSERT ... SELECT ... ON DUPLICATE KEY UPDATE, updating a duplicate"
on duplicate key update id=NULL,
operation="INSERT ... SELECT ... ON DUPLICATE KEY UPDATE, updating a duplicate";

select * from t1;
select * from t1_op_log;
truncate t1;
truncate t1_op_log;

replace into v1 (id, operation)
select NULL, "REPLACE ... SELECT, inserting a new key";

set @id=last_insert_id();

select * from t1;
select * from t1_op_log;
truncate t1_op_log;

replace into v1 (id, operation)
select @id, "REPLACE ... SELECT, deleting a duplicate";

select * from t1;
select * from t1_op_log;
truncate t1;
truncate t1_op_log;

insert into v1 (id, operation) values (1, "INSERT for multi-DELETE");
insert into t2 (id) values (1);

delete v1.*, t2.* from v1, t2 where v1.id=1;

select * from t1;
select * from t2;
select * from t1_op_log;
truncate t1;
truncate t2;
truncate t1_op_log;

insert into v1 (id, operation) values (1, "INSERT for multi-UPDATE");
insert into t2 (id) values (1);
update v1, t2 set v1.id=2, operation="multi-UPDATE" where v1.id=1;
update v1, t2
set t2.id=3, operation="multi-UPDATE, SET for t2, but the trigger is fired" where v1.id=2;

select * from t1;
select * from t2;
select * from t1_op_log;

drop view v1;
drop table t1, t2, t1_op_log;




--echo
--echo Bug
--echo
--echo The bug was fixed by the fix for Bug
--echo
--disable_warnings
drop table if exists t1;
drop temporary table if exists t2;
--enable_warnings
create table t1 (s1 int);
create temporary table t2 (s1 int);
create trigger t1_bi before insert on t1 for each row insert into t2 values (0);
create trigger t1_bd before delete on t1 for each row delete from t2;
insert into t1 values (0);
insert into t1 values (0);
select * from t1;
select * from t2;
delete from t1;
select * from t1;
select * from t2;
drop table t1;
drop temporary table t2;

--echo 
--echo 
--echo 

--disable_warnings
DROP TABLE IF EXISTS t1;
DROP TRIGGER IF EXISTS t_insert;
DROP TABLE IF EXISTS t2;
--enable_warnings

CREATE TABLE t1 (a int, date_insert timestamp, PRIMARY KEY (a));
INSERT INTO t1 (a) VALUES (2),(5);
CREATE TABLE t2 (a int, b int, PRIMARY KEY (a));
DELIMITER;
--#
-- source: t/trigger.test:2008
CREATE TRIGGER t_insert AFTER INSERT ON t2 FOR EACH ROW BEGIN UPDATE t1,t2 SET
date_insert=NOW() WHERE t1.a=t2.b AND t2.a=NEW.a; END |
DELIMITER ;|
INSERT INTO t2 (a,b) VALUES (1,2);

DROP TRIGGER t_insert;

DELIMITER;
--#
-- source: t/trigger.test:2016
CREATE TRIGGER t_insert AFTER INSERT ON t2 FOR EACH ROW BEGIN UPDATE t1,t2 SET
date_insert=NOW(),b=b+1 WHERE t1.a=t2.b AND t2.a=NEW.a; END |
DELIMITER ;|
--error ER_CANT_UPDATE_USED_TABLE_IN_SF_OR_TRG
INSERT INTO t2 (a,b) VALUES (3,5);

DROP TABLE t1;
DROP TRIGGER t_insert;
DROP TABLE t2;

--echo End of 5.0 tests





--disable_warnings
drop table if exists table_25411_a;
drop table if exists table_25411_b;
--enable_warnings

create table table_25411_a(a int);
create table table_25411_b(b int);

create trigger trg_25411a_ai after insert on table_25411_a
for each row
  insert into table_25411_b select new.*;

select * from table_25411_a;

--error ER_BAD_TABLE_ERROR
insert into table_25411_a values (1);

select * from table_25411_a;

drop table table_25411_a;
drop table table_25411_b;





--error ER_TRG_DOES_NOT_EXIST
SHOW CREATE TRIGGER trg;







create table t1 (i int, j int);

create trigger t1_bi before insert on t1 for each row begin end;
--error ER_TRG_ALREADY_EXISTS
create trigger t1_bi before insert on t1 for each row begin end;
drop trigger t1_bi;
--error ER_TRG_DOES_NOT_EXIST
drop trigger t1_bi;

lock tables t1 read;
--error ER_TABLE_NOT_LOCKED_FOR_WRITE
create trigger t1_bi before insert on t1 for each row begin end;
--error ER_TABLE_NOT_LOCKED_FOR_WRITE
create trigger t1_bi before insert on t1 for each row begin end;
--error ER_TRG_DOES_NOT_EXIST
drop trigger t1_bi;
unlock tables;

create trigger t1_bi before insert on t1 for each row begin end;
lock tables t1 read;
--error ER_TABLE_NOT_LOCKED_FOR_WRITE
create trigger t1_bi before insert on t1 for each row begin end;
--error ER_TABLE_NOT_LOCKED_FOR_WRITE
drop trigger t1_bi;
unlock tables;
drop trigger t1_bi;

lock tables t1 write;
create trigger b1_bi before insert on t1 for each row set new.i = new.i + 10;
insert into t1 values (10, 10);
drop trigger b1_bi;
insert into t1 values (10, 10);
select * from t1;
unlock tables;

drop table t1;





--disable_warnings
drop table if exists t1, t2;
drop trigger if exists trg1;
drop trigger if exists trg2;
--enable_warnings
create table t1 (a int);
create table t2 (b int);
create trigger trg1 after update on t1 for each row set @a= @a+1;
create trigger trg2 after update on t2 for each row set @b= @b+1;
insert into t1 values (1), (2), (3);
insert into t2 values (1), (2), (3);
set @a= 0;
set @b= 0;
update t1, t2 set t1.a= t1.a, t2.b= t2.b;
select @a, @b;
update t1, t2 set t1.a= t2.b, t2.b= t1.a;
select @a, @b;
update t1 set a= a;
select @a, @b;
update t2 set b= b;
select @a, @b;
update t1 set a= 1;
select @a, @b;
update t2 set b= 1;
select @a, @b;
drop trigger trg1;
drop trigger trg2;
drop table t1, t2;




CREATE TABLE t1 ( a INT, b INT );
CREATE TABLE t2 ( a INT AUTO_INCREMENT KEY, b INT );

INSERT INTO t1 (a) VALUES (1);

delimiter //;
CREATE TRIGGER tr1
BEFORE INSERT ON t2
FOR EACH ROW 
BEGIN 
  UPDATE a_nonextisting_table SET a = 1;
END//
delimiter ;//

--disable_abort_on_error ONCE
CREATE TABLE IF NOT EXISTS t2 ( a INT, b INT ) SELECT a, b FROM t1;


SELECT * FROM t2;

DROP TABLE t1, t2;

--echo 
--echo 
--echo 

--disable_warnings
DROP TRIGGER IF EXISTS trg1;
DROP TABLE IF EXISTS t1, t2;
--enable_warnings

CREATE TABLE t1 (b VARCHAR(50) NOT NULL);
CREATE TABLE t2 (a VARCHAR(10) NOT NULL DEFAULT '');

delimiter //;
CREATE TRIGGER trg1 AFTER INSERT ON t2
FOR EACH ROW BEGIN
  SELECT 1 FROM t1 c WHERE
    (@bug51650 IS NULL OR @bug51650 != c.b) AND c.b = NEW.a LIMIT 1 INTO @foo;
END//
delimiter ;//

SET @bug51650 = 1;
INSERT IGNORE INTO t2 VALUES();
INSERT IGNORE INTO t1 SET b = '777';
INSERT IGNORE INTO t2 SET a = '111';
SET @bug51650 = 1;
INSERT IGNORE INTO t2 SET a = '777';

DROP TRIGGER trg1;
DROP TABLE t1, t2;

--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 

--disable_warnings
DROP DATABASE IF EXISTS db1;
DROP TRIGGER IF EXISTS trg1;
DROP TABLE IF EXISTS t1, t2;
--enable_warnings

CREATE DATABASE db1;
USE db1;

CREATE TABLE t1 (b INT);
CREATE TABLE t2 (a INT);

CREATE TRIGGER trg1 BEFORE INSERT ON t2 FOR EACH ROW INSERT/*!INTO*/t1 VALUES (1);
--replace_column 6 
SHOW TRIGGERS IN db1;
--error ER_PARSE_ERROR
INSERT INTO t2 VALUES (1);
SELECT * FROM t1;

DROP DATABASE db1;
USE test;

--echo End of 5.1 tests.


--echo 
--echo 
--echo 

--disable_warnings
DROP TRIGGER IF EXISTS t1_bi;
DROP TRIGGER IF EXISTS t1_bd;
DROP TABLE IF EXISTS t1;
DROP TEMPORARY TABLE IF EXISTS t2;
--enable_warnings

CREATE TABLE t1 (s1 INT);
CREATE TEMPORARY TABLE t2 (s1 INT);
CREATE TRIGGER t1_bi BEFORE INSERT ON t1 FOR EACH ROW INSERT INTO t2 VALUES (0);
CREATE TRIGGER t1_bd BEFORE DELETE ON t1 FOR EACH ROW DELETE FROM t2;
INSERT INTO t1 VALUES (0);
INSERT INTO t1 VALUES (0);
SELECT * FROM t1;
SELECT * FROM t2;



DELETE FROM t1;

DROP TABLE t1;
DROP TEMPORARY TABLE t2;




SET sql_mode = 'NO_ENGINE_SUBSTITUTION';
--disable_warnings
DROP TRIGGER IF EXISTS trg1;
DROP TABLE IF EXISTS t1;
--enable_warnings

CREATE TABLE t1 (a INT);

delimiter;
--#
-- source: t/trigger.test:2266
CREATE TRIGGER trg1 BEFORE INSERT ON t1 FOR EACH ROW
BEGIN
  DECLARE a CHAR;
  SELECT 'ab' INTO a;
  SELECT 'ab' INTO a;
  SELECT 'a' INTO a;
END|
delimiter ;|

INSERT INTO t1 VALUES (1);

DROP TRIGGER trg1;
DROP TABLE t1;





--disable_warnings
DROP TRIGGER IF EXISTS trg1;
DROP TRIGGER IF EXISTS trg2;
DROP TABLE IF EXISTS t1;
--enable_warnings

CREATE TABLE t1 (a INT);

delimiter;
--#
-- source: t/trigger.test:2294
CREATE TRIGGER trg1 BEFORE INSERT ON t1 FOR EACH ROW
BEGIN
  DECLARE trg1 CHAR;
  SELECT 'ab' INTO trg1;
END|

CREATE TRIGGER trg2 AFTER INSERT ON t1 FOR EACH ROW
BEGIN
  DECLARE trg2 CHAR;
  SELECT 'ab' INTO trg2;
END|

delimiter ;|

INSERT INTO t1 VALUES (0);
SELECT * FROM t1;
SHOW WARNINGS;
INSERT INTO t1 VALUES (1),(2);

DROP TRIGGER trg1;
DROP TRIGGER trg2;
DROP TABLE t1;
SET sql_mode = default;

--echo 
--echo 
--echo 
--echo 

--disable_warnings
drop trigger if exists t1_bi;
drop temporary table if exists t1;
drop table if exists t1;
--enable_warnings

create table t1 (i int);
create trigger t1_bi before insert on t1 for each row set @a:=1;
--echo 
create temporary table t1 (j int);
--echo 
drop trigger t1_bi;
select trigger_name from information_schema.triggers
  where event_object_schema = 'test' and event_object_table = 't1';
--echo 
drop temporary table t1;
drop table t1;


--echo
--echo 
--echo 
--echo 

CREATE TABLE t1(c TEXT);

delimiter;
--#
-- source: t/trigger.test:2350
CREATE TRIGGER t1_bi BEFORE INSERT ON t1 FOR EACH ROW
BEGIN
  DECLARE v TEXT;
  SET v = 'aaa';
  SET NEW.c = v;
END|
delimiter ;|

INSERT INTO t1 VALUES('qazwsxedc');

SELECT c FROM t1;

DROP TABLE t1;

--echo
--echo End of 5.5 tests.
--echo


--echo 
--echo 
--echo 
--echo 
--disable_warnings
DROP TABLE IF EXISTS t1, t2, t3;
DROP TRIGGER IF EXISTS t2_ai;
--enable_warnings
CREATE TABLE t2 
       (
         value CHAR(30),
         domain_id INT,
         mailaccount_id INT, 
         program CHAR(30),
         keey CHAR(30),
         PRIMARY KEY(domain_id)
       );
CREATE TABLE t3 
       (
         value CHAR(30),
         domain_id INT,
         mailaccount_id INT,
         program CHAR(30),
         keey CHAR(30),
         PRIMARY KEY(domain_id)
       );
CREATE TABLE t1 (id INT,domain CHAR(30),PRIMARY KEY(id));

delimiter;
--#
-- source: t/trigger.test:2398
CREATE TRIGGER t2_ai AFTER INSERT ON t2 FOR EACH ROW 
  UPDATE t3 ms, t1 d SET ms.value='No'
  WHERE ms.domain_id = 
    (SELECT max(id) FROM t1 WHERE domain='example.com') 
  AND ms.mailaccount_id IS NULL 
  AND ms.program='spamfilter' 
  AND ms.keey='scan_incoming';
|
delimiter ;|

INSERT INTO t1 VALUES (1, 'example.com'),
                      (2, 'mysql.com'),
                      (3, 'earthmotherwear.com'),
                      (4, 'yahoo.com'),
                      (5, 'example.com');
INSERT INTO t2 VALUES ('Yes', 1, NULL, 'spamfilter','scan_incoming');
DROP TRIGGER t2_ai;
DROP TABLE t1, t2, t3;

--echo 
--echo 
--echo 

CREATE TABLE t1 (a INT, b INT DEFAULT 150);

delimiter;
--#
-- source: t/trigger.test:4139
CREATE TRIGGER trg_s1 BEFORE INSERT ON s1 FOR EACH ROW
  IF 1 THEN SET @sum = @sum + 1; END IF;|
DELIMITER ;|

--echo 
--echo 
--echo 
SET sql_mode = '';

--echo 
--enable_warnings
UPDATE t1 t JOIN s1 s ON s.s_id = t.i SET p_id = IF(1=1, NULL, p_id) WHERE t.i = 1;
SHOW WARNINGS;

--echo 
UPDATE t1 t JOIN s1 s ON s.s_id = t.i SET p_id = IF(1=1, 3, p_id) WHERE t.i = 1;
SHOW WARNINGS;
SELECT id, s_id, p_id FROM s1 ORDER BY id;

--echo 
UPDATE t1 t JOIN s1 s ON s.s_id = t.i SET p_id = IF(1=1, 4, p_id) WHERE t.i = 1;
SHOW WARNINGS;
SELECT id, s_id, p_id FROM s1 ORDER BY id;

--echo 
--echo 
--echo 
SET sql_mode = 'STRICT_TRANS_TABLES';

--echo 
--error ER_BAD_NULL_ERROR
UPDATE t1 t JOIN s1 s ON s.s_id = t.i SET p_id = IF(1=1, NULL, p_id) WHERE t.i = 1;

--echo 
UPDATE t1 t JOIN s1 s ON s.s_id = t.i SET p_id = IF(1=1, 5, p_id) WHERE t.i = 1;
SHOW WARNINGS;
SELECT id, s_id, p_id FROM s1 ORDER BY id;

--echo 
DROP TABLE s1, t1;
SET sql_mode = default;
--#
-- source: t/trigger_before_not_null.test:13
CREATE TABLE t1(a INT NOT NULL, b INT, c INT);
--#
-- source: t/trigger_before_not_null.test:16
INSERT INTO t2 VALUES (1, 2, 3), (NULL, 20, 30), (NULL, 200, 300);
--#
-- source: t/trigger_before_not_null.test:20
INSERT INTO t1 VALUES (NULL, 2, 3);
--#
-- source: t/trigger_before_not_null.test:21
INSERT INTO t1(a, b, c) VALUES (NULL, 20, 30);
--#
-- source: t/trigger_before_not_null.test:22
INSERT INTO t1(b, c) VALUES (200, 300);
--#
-- source: t/trigger_before_not_null.test:23
INSERT INTO t1(a) VALUES (NULL);
--#
-- source: t/trigger_before_not_null.test:32
REPLACE INTO t1 VALUES (NULL, 2, 3);
--#
-- source: t/trigger_before_not_null.test:33
REPLACE INTO t1(a, b, c) VALUES (NULL, 20, 30);
--#
-- source: t/trigger_before_not_null.test:34
REPLACE INTO t1(b, c) VALUES (200, 300);
--#
-- source: t/trigger_before_not_null.test:35
REPLACE INTO t1(a) VALUES (NULL);
--#
-- source: t/trigger_before_not_null.test:45
INSERT INTO t1 VALUES (-1, 2, 3), (NULL, 20, 30), (NULL, 200, 300);
--#
-- source: t/trigger_before_not_null.test:46
INSERT INTO t1(a, b, c) VALUES (-2, 2, 3), (NULL, 20, 30), (NULL, 200, 300);
--#
-- source: t/trigger_before_not_null.test:47
INSERT INTO t1(b, c) VALUES (2, 3), (20, 30), (200, 300);
--#
-- source: t/trigger_before_not_null.test:48
INSERT INTO t1(a) VALUES (-3), (NULL), (NULL);
--#
-- source: t/trigger_before_not_null.test:58
REPLACE INTO t1 VALUES (-1, 2, 3), (NULL, 20, 30), (NULL, 200, 300);
--#
-- source: t/trigger_before_not_null.test:59
REPLACE INTO t1(a, b, c) VALUES (-2, 2, 3), (NULL, 20, 30), (NULL, 200, 300);
--#
-- source: t/trigger_before_not_null.test:60
REPLACE INTO t1(b, c) VALUES (2, 3), (20, 30), (200, 300);
--#
-- source: t/trigger_before_not_null.test:61
REPLACE INTO t1(a) VALUES (-3), (NULL), (NULL);
--#
-- source: t/trigger_before_not_null.test:72
INSERT INTO t1(a, b, c) SELECT * FROM t2;
--#
-- source: t/trigger_before_not_null.test:73
INSERT INTO t1(b, c) SELECT b, c FROM t2;
--#
-- source: t/trigger_before_not_null.test:74
INSERT INTO t1(a) SELECT a FROM t2;
--#
-- source: t/trigger_before_not_null.test:85
REPLACE INTO t1(a, b, c) SELECT * FROM t2;
--#
-- source: t/trigger_before_not_null.test:86
REPLACE INTO t1(b, c) SELECT b, c FROM t2;
--#
-- source: t/trigger_before_not_null.test:87
REPLACE INTO t1(a) SELECT a FROM t2;
--#
-- source: t/trigger_before_not_null.test:107
INSERT INTO t2 VALUES (1, 2, 3), (10, 20, 30), (100, 200, 300);
--#
-- source: t/trigger_before_not_null.test:112
INSERT INTO t1 VALUES (1, 2, 3);
--#
-- source: t/trigger_before_not_null.test:114
INSERT INTO t1(a, b, c) VALUES (1, 2, 3);
--#
-- source: t/trigger_before_not_null.test:116
INSERT INTO t1(b, c) VALUES (2, 3);
--#
-- source: t/trigger_before_not_null.test:128
REPLACE INTO t1 VALUES (1, 2, 3);
--#
-- source: t/trigger_before_not_null.test:130
REPLACE INTO t1(a, b, c) VALUES (1, 2, 3);
--#
-- source: t/trigger_before_not_null.test:132
REPLACE INTO t1(b, c) VALUES (2, 3);
--#
-- source: t/trigger_before_not_null.test:134
REPLACE INTO t1(a) VALUES (1);
--#
-- source: t/trigger_before_not_null.test:144
INSERT INTO t1 VALUES (1, 2, 3), (10, 20, 30), (100, 200, 300);
--#
-- source: t/trigger_before_not_null.test:146
INSERT INTO t1(a, b, c) VALUES (1, 2, 3), (10, 20, 30), (100, 200, 300);
--#
-- source: t/trigger_before_not_null.test:150
INSERT INTO t1(a) VALUES (1), (10), (100);
--#
-- source: t/trigger_before_not_null.test:160
REPLACE INTO t1 VALUES (1, 2, 3), (10, 20, 30), (100, 200, 300);
--#
-- source: t/trigger_before_not_null.test:162
REPLACE INTO t1(a, b, c) VALUES (1, 2, 3), (10, 20, 30), (100, 200, 300);
--#
-- source: t/trigger_before_not_null.test:166
REPLACE INTO t1(a) VALUES (1), (10), (100);
--#
-- source: t/trigger_before_not_null.test:218
UPDATE t1 SET a = NULL WHERE a = 1;
--#
-- source: t/trigger_before_not_null.test:219
UPDATE t1 SET a = NULL, c = NULL WHERE a = 100;
--#
-- source: t/trigger_before_not_null.test:232
INSERT INTO t3 VALUES (10, -10);
--#
-- source: t/trigger_before_not_null.test:234
UPDATE t1, t3 SET t1.a = NULL, t3.a = -20 WHERE t1.a = t3.a AND t3.a = 10;
--#
-- source: t/trigger_before_not_null.test:243
DROP TRIGGER t1_bu;
--#
-- source: t/trigger_before_not_null.test:247
CREATE TABLE t3(a INT NOT NULL, b INT);
--#
-- source: t/trigger_before_not_null.test:252
UPDATE t1, t3 SET t1.a = -20, t3.a = NULL WHERE t1.a = t3.a AND t3.a = 10;
--#
-- source: t/trigger_before_not_null.test:257
DROP TRIGGER t3_bu;
--#
-- source: t/trigger_before_not_null.test:270
UPDATE t1 SET a = 99 WHERE a = 1;
--#
-- source: t/trigger_before_not_null.test:272
UPDATE t1 SET a = 99, b = 99 WHERE a = 1;
--#
-- source: t/trigger_before_not_null.test:284
UPDATE t1, t3 SET t1.a = 99, t3.a = -10 WHERE t1.a = t3.a AND t3.a = 10;
--#
-- source: t/trigger_before_not_null.test:306
CREATE TRIGGER t1_bi BEFORE INSERT ON t1 FOR EACH ROW
BEGIN
  SET NEW.b = NEW.a;
  SET NEW.a = 1;
END|
delimiter ;|

INSERT INTO t2 VALUES (1, 2, 3), (NULL, 20, 30), (NULL, 200, 300);

--echo
--echo 
INSERT INTO t1 VALUES (NULL, 2, 3);
INSERT INTO t1(a, b, c) VALUES (NULL, 20, 30);
INSERT INTO t1(b, c) VALUES (200, 300);
INSERT INTO t1(a) VALUES (NULL);

--echo
--sorted_result
SELECT * FROM t1;
--echo
DELETE FROM t1;

--echo
--echo 
REPLACE INTO t1 VALUES (NULL, 2, 3);
REPLACE INTO t1(a, b, c) VALUES (NULL, 20, 30);
REPLACE INTO t1(b, c) VALUES (200, 300);
REPLACE INTO t1(a) VALUES (NULL);

--echo
--sorted_result
SELECT * FROM t1;
--echo
DELETE FROM t1;

--echo
--echo 
INSERT INTO t1 VALUES (-1, 2, 3), (NULL, 20, 30), (NULL, 200, 300);
INSERT INTO t1(a, b, c) VALUES (-2, 2, 3), (NULL, 20, 30), (NULL, 200, 300);
INSERT INTO t1(b, c) VALUES (2, 3), (20, 30), (200, 300);
INSERT INTO t1(a) VALUES (-3), (NULL), (NULL);

--echo
--sorted_result
SELECT * FROM t1;
--echo
DELETE FROM t1;

--echo
--echo 
REPLACE INTO t1 VALUES (-1, 2, 3), (NULL, 20, 30), (NULL, 200, 300);
REPLACE INTO t1(a, b, c) VALUES (-2, 2, 3), (NULL, 20, 30), (NULL, 200, 300);
REPLACE INTO t1(b, c) VALUES (2, 3), (20, 30), (200, 300);
REPLACE INTO t1(a) VALUES (-3), (NULL), (NULL);

--echo
--sorted_result
SELECT * FROM t1;
--echo
DELETE FROM t1;

--echo
--echo 
INSERT INTO t1 SELECT * FROM t2;
INSERT INTO t1(a, b, c) SELECT * FROM t2;
INSERT INTO t1(b, c) SELECT b, c FROM t2;
INSERT INTO t1(a) SELECT a FROM t2;

--echo
--sorted_result
SELECT * FROM t1;
--echo
DELETE FROM t1;

--echo
--echo 
REPLACE INTO t1 SELECT * FROM t2;
REPLACE INTO t1(a, b, c) SELECT * FROM t2;
REPLACE INTO t1(b, c) SELECT b, c FROM t2;
REPLACE INTO t1(a) SELECT a FROM t2;

--echo
--sorted_result
SELECT * FROM t1;
--echo
DELETE FROM t1;

DROP TRIGGER t1_bi;

--echo
--echo 
--echo 
--echo 

delimiter;
--#
-- source: t/trigger_before_not_null.test:401
CREATE TRIGGER t1_bi BEFORE INSERT ON t1 FOR EACH ROW
BEGIN
  SET NEW.a = 99;
  SET NEW.b = NEW.a;
END|
delimiter ;|

--echo
--echo 
INSERT INTO t1 VALUES (NULL, 2, 3);
INSERT INTO t1(a, b, c) VALUES (NULL, 20, 30);
INSERT INTO t1(b, c) VALUES (200, 300);
INSERT INTO t1(a) VALUES (NULL);

--echo
--sorted_result
SELECT * FROM t1;
--echo
DELETE FROM t1;

--echo
--echo 
REPLACE INTO t1 VALUES (NULL, 2, 3);
REPLACE INTO t1(a, b, c) VALUES (NULL, 20, 30);
REPLACE INTO t1(b, c) VALUES (200, 300);
REPLACE INTO t1(a) VALUES (NULL);

--echo
--sorted_result
SELECT * FROM t1;
--echo
DELETE FROM t1;

--echo
--echo 
INSERT INTO t1 VALUES (-1, 2, 3), (NULL, 20, 30), (NULL, 200, 300);
INSERT INTO t1(a, b, c) VALUES (-2, 2, 3), (NULL, 20, 30), (NULL, 200, 300);
INSERT INTO t1(b, c) VALUES (2, 3), (20, 30), (200, 300);
INSERT INTO t1(a) VALUES (-3), (NULL), (NULL);

--echo
--sorted_result
SELECT * FROM t1;
--echo
DELETE FROM t1;

--echo
--echo 
REPLACE INTO t1 VALUES (-1, 2, 3), (NULL, 20, 30), (NULL, 200, 300);
REPLACE INTO t1(a, b, c) VALUES (-2, 2, 3), (NULL, 20, 30), (NULL, 200, 300);
REPLACE INTO t1(b, c) VALUES (2, 3), (20, 30), (200, 300);
REPLACE INTO t1(a) VALUES (-3), (NULL), (NULL);

--echo
--sorted_result
SELECT * FROM t1;
--echo
DELETE FROM t1;

--echo
--echo 
INSERT INTO t1 SELECT * FROM t2;
INSERT INTO t1(a, b, c) SELECT * FROM t2;
INSERT INTO t1(b, c) SELECT b, c FROM t2;
INSERT INTO t1(a) SELECT a FROM t2;

--echo
--sorted_result
SELECT * FROM t1;
--echo
DELETE FROM t1;

--echo
--echo 
REPLACE INTO t1 SELECT * FROM t2;
REPLACE INTO t1(a, b, c) SELECT * FROM t2;
REPLACE INTO t1(b, c) SELECT b, c FROM t2;
REPLACE INTO t1(a) SELECT a FROM t2;

--echo
--sorted_result
SELECT * FROM t1;
--echo
DELETE FROM t1;
DELETE FROM t2;

DROP TRIGGER t1_bi;

--echo
--echo 
--echo 
--echo 
--echo 
--echo 

delimiter;
--#
-- source: t/trigger_before_not_null.test:497
CREATE TRIGGER t1_bi BEFORE INSERT ON t1 FOR EACH ROW
BEGIN
  SET NEW.a = NULL;
  SET NEW.b = NEW.a;
  SET NEW.a = 99;
END|

CREATE TRIGGER t1_bu BEFORE UPDATE ON t1 FOR EACH ROW
BEGIN
  SET NEW.a = NULL;
  SET NEW.b = NEW.a;
  SET NEW.a = 199;
END|
delimiter ;|

--echo
--echo 
INSERT INTO t1 VALUES (1, 2, 3);
INSERT INTO t1 VALUES (1, 2, 3), (10, 20, 30), (100, 200, 300);
--sorted_result
SELECT * FROM t1;

--echo
--echo 
UPDATE t1 SET b = 999 WHERE c = 300;
--sorted_result
SELECT * FROM t1;

--echo
DROP TRIGGER t1_bi;
DROP TRIGGER t1_bu;
DELETE FROM t1;

--echo
--echo 
--echo 
--echo 
--echo 

ALTER TABLE t1 ADD COLUMN a_new_is_null BOOLEAN DEFAULT NULL;

delimiter;
--#
-- source: t/trigger_before_not_null.test:539
CREATE TRIGGER t1_bi BEFORE INSERT ON t1 FOR EACH ROW
BEGIN
  SET NEW.a_new_is_null = NEW.a IS NULL;
  SET NEW.a = 99;
END|
delimiter ;|

INSERT INTO t2 VALUES (1, 2, 3), (NULL, 20, 30), (NULL, 200, 300);

--echo
--echo 
INSERT INTO t1 VALUES (NULL, 2, 3, NULL);
INSERT INTO t1(a, b, c) VALUES (NULL, 20, 30);
INSERT INTO t1(b, c) VALUES (200, 300);
INSERT INTO t1(a) VALUES (NULL);

--echo
SELECT * FROM t1;
--echo
DELETE FROM t1;

--echo
--echo 
REPLACE INTO t1 VALUES (NULL, 2, 3, NULL);
REPLACE INTO t1(a, b, c) VALUES (NULL, 20, 30);
REPLACE INTO t1(b, c) VALUES (200, 300);
REPLACE INTO t1(a) VALUES (NULL);

--echo
--sorted_result
SELECT * FROM t1;
--echo
DELETE FROM t1;

--echo
--echo 
INSERT INTO t1 VALUES
  (-1, 2, 3, NULL), (NULL, 20, 30, NULL), (NULL, 200, 300, NULL);
INSERT INTO t1(a, b, c) VALUES (-2, 2, 3), (NULL, 20, 30), (NULL, 200, 300);
INSERT INTO t1(b, c) VALUES (2, 3), (20, 30), (200, 300);
INSERT INTO t1(a) VALUES (-3), (NULL), (NULL);

--echo
--sorted_result
SELECT * FROM t1;
--echo
DELETE FROM t1;

--echo
--echo 
REPLACE INTO t1 VALUES
  (-1, 2, 3, NULL), (NULL, 20, 30, NULL), (NULL, 200, 300, NULL);
REPLACE INTO t1(a, b, c) VALUES (-2, 2, 3), (NULL, 20, 30), (NULL, 200, 300);
REPLACE INTO t1(b, c) VALUES (2, 3), (20, 30), (200, 300);
REPLACE INTO t1(a) VALUES (-3), (NULL), (NULL);

--echo
--sorted_result
SELECT * FROM t1;
--echo
DELETE FROM t1;

--echo
--echo 
INSERT INTO t1 SELECT t2.*, NULL FROM t2;
INSERT INTO t1(a, b, c) SELECT * FROM t2;
INSERT INTO t1(b, c) SELECT b, c FROM t2;
INSERT INTO t1(a) SELECT a FROM t2;

--echo
--sorted_result
SELECT * FROM t1;
--echo
DELETE FROM t1;

--echo
--echo 
REPLACE INTO t1 SELECT t2.*, NULL FROM t2;
REPLACE INTO t1(a, b, c) SELECT * FROM t2;
REPLACE INTO t1(b, c) SELECT b, c FROM t2;
REPLACE INTO t1(a) SELECT a FROM t2;

--echo
--sorted_result
SELECT * FROM t1;
--echo
DELETE FROM t1;

DROP TRIGGER t1_bi;

--echo
--echo 
--echo 
--echo 

ALTER TABLE t1 ADD COLUMN a_old_is_null BOOLEAN DEFAULT NULL;
ALTER TABLE t1 ADD COLUMN b_new_is_null BOOLEAN DEFAULT NULL;
ALTER TABLE t1 ADD COLUMN b_old_is_null BOOLEAN DEFAULT NULL;

delimiter;
--#
-- source: t/trigger_before_not_null.test:639
CREATE TRIGGER t1_bu BEFORE UPDATE ON t1 FOR EACH ROW
BEGIN
  SET NEW.a_new_is_null = NEW.a IS NULL;
  SET NEW.a_old_is_null = OLD.a IS NULL;

  SET NEW.b_new_is_null = NEW.b IS NULL;
  SET NEW.b_old_is_null = OLD.b IS NULL;

  SET NEW.a = 99;
END|
delimiter ;|

INSERT INTO t1(a, b, c) VALUES (1, 2, 3), (10, 20, 30), (100, 200, 300);

--echo
--echo 
UPDATE t1 SET a = NULL WHERE a = 1;
UPDATE t1 SET a = NULL, c = NULL WHERE a = 10;
UPDATE t1 SET b = NULL WHERE a = 100;

--echo
SELECT * FROM t1;
--echo

DELETE FROM t1;
INSERT INTO t1(a, b, c) VALUES (1, 2, 3), (10, 20, 30), (100, 200, 300);

--echo
--echo 
CREATE TABLE t3(a INT, b INT);
INSERT INTO t3 VALUES (10, -10);

UPDATE t1, t3 SET t1.a = NULL, t3.a = -20 WHERE t1.a = t3.a AND t3.a = 10;

--echo
--sorted_result
SELECT * FROM t1;
--echo
SELECT * FROM t3;
--echo

DROP TABLE t3;

DROP TRIGGER t1_bu;

DROP TABLE t1;
DROP TABLE t2;

--echo
--echo 
--echo 
--echo 

CREATE TABLE t1(a INT, b INT NOT NULL);

--echo
--echo 
--echo

CREATE TRIGGER t1_bi BEFORE INSERT ON t1 FOR EACH ROW
  SET NEW.b = NULL;

--echo
--error ER_BAD_NULL_ERROR
INSERT INTO t1(a) VALUES (1);

--echo
--error ER_BAD_NULL_ERROR
REPLACE INTO t1(a) VALUES (1);

--echo
SELECT * FROM t1;
DELETE FROM t1;

DROP TRIGGER t1_bi;

--echo
--echo 
--echo

delimiter;
--#
-- source: t/trigger_before_not_null.test:720
CREATE TRIGGER t1_bi BEFORE INSERT ON t1 FOR EACH ROW
BEGIN
  SET NEW.b = NEW.a;
  IF NEW.b IS NULL THEN
    SET NEW.b = 1;
  END IF;
END|
delimiter ;|

--echo
INSERT INTO t1(a) VALUES (NULL);

--echo
REPLACE INTO t1(a) VALUES (NULL);

--echo
SELECT * FROM t1;
DELETE FROM t1;

DROP TRIGGER t1_bi;

--echo
--echo 
--echo
SET sql_mode = 'NO_ENGINE_SUBSTITUTION';
delimiter;
--#
-- source: t/trigger_before_not_null.test:746
CREATE TRIGGER t1_bi BEFORE INSERT ON t1 FOR EACH ROW
BEGIN
  IF (MOD(NEW.a, 2) = 0) THEN
    SET NEW.b = NEW.a - 1;
  END IF;
END|
delimiter ;|

--echo
INSERT INTO t1(a) VALUES (1), (2), (3), (4), (5), (6);

--echo
REPLACE INTO t1(a) VALUES (1), (2), (3), (4), (5), (6);

--echo
--sorted_result
SELECT * FROM t1;

DROP TABLE t1;
SET sql_mode = default;
--echo
--echo 
--echo 
--echo 

CREATE TABLE t1(a INT NOT NULL);

CREATE TABLE t2(a INT);
INSERT INTO t2 VALUES (NULL);

CREATE TRIGGER t1_bi BEFORE INSERT ON t1 FOR EACH ROW
  SET NEW.a = 1;

--echo
INSERT INTO t1 SELECT * FROM t2;
REPLACE INTO t1 SELECT * FROM t2;

--echo
SELECT * FROM t1;
--echo

DROP TRIGGER t1_bi;
DROP TABLE t1,t2;

CREATE TABLE t1(a INT NOT NULL);
INSERT INTO t1 VALUES (1);

CREATE TRIGGER t1_bu BEFORE UPDATE ON t1 FOR EACH ROW
  SET NEW.a = 2;

CREATE TABLE t2(a INT);
INSERT INTO t2 VALUES (NULL);

--echo
UPDATE t1, t2 SET t1.a = t2.a;

--echo
SELECT * FROM t1;
--echo

DROP TRIGGER t1_bu;
DROP TABLE t1,t2;

--echo
--echo 
--echo 
--echo 
--echo 

CREATE TABLE t1 (a INT NOT NULL, b VARCHAR(10) NOT NULL);

delimiter;
--#
-- source: t/trigger_before_not_null.test:818
CREATE TRIGGER t1_bi BEFORE INSERT ON t1 FOR EACH ROW
BEGIN
  IF NEW.b IS NULL THEN
    SET NEW.b = '123';
  END IF;
END |
delimiter ;|

LOAD DATA INFILE '../../std_data/wl6030.dat' INTO TABLE t1 FIELDS
TERMINATED BY ',' ENCLOSED BY '"';

SELECT * FROM t1;
DROP TRIGGER t1_bi;
DROP TABLE t1;

--echo
--echo 
--echo 
--echo 
--echo


CREATE TABLE t1(a INT, b INT NOT NULL);
CREATE VIEW v1 AS SELECT * FROM t1;


CREATE TABLE t2(a INT, b INT NOT NULL, c INT NOT NULL, d INT NOT NULL);
CREATE VIEW v2 AS SELECT * FROM t2;


CREATE TABLE t1_data(a INT, b INT);
INSERT INTO t1_data VALUES
  (11, 12),
  (NULL, 22),
  (31, NULL),
  (NULL, NULL);


CREATE TABLE t2_data(a INT, b INT, c INT, d INT);
INSERT INTO t2_data VALUES
  (11, 12, 13, 14),
  (NULL, 22, 23, 24),
  (31, NULL, 33, 34),
  (41, 42, NULL, 44),
  (51, 52, 53, NULL),
  (NULL, NULL, NULL, NULL);


SET @sql_mode_saved = @@sql_mode;

--echo
--echo 
--echo 
--echo 
--echo

SET sql_mode = '';

--echo
--echo 
--echo 
--echo 

--echo
--echo 

--echo
--error ER_BAD_NULL_ERROR
INSERT INTO t1 VALUES (1, NULL);
--error ER_BAD_NULL_ERROR
INSERT INTO v1 VALUES (1, NULL);

--echo
SELECT * FROM t1;


--echo
--error ER_BAD_NULL_ERROR
REPLACE INTO t1 VALUES (1, NULL);
--error ER_BAD_NULL_ERROR
REPLACE INTO v1 VALUES (1, NULL);

--echo
SELECT * FROM t1;

--echo
--error ER_BAD_NULL_ERROR
INSERT INTO t2 VALUES (1, 2, NULL, 4);
--error ER_BAD_NULL_ERROR
INSERT INTO v2 VALUES (1, 2, NULL, 4);

--echo
SELECT * FROM t2;

--echo
--error ER_BAD_NULL_ERROR
REPLACE INTO t2 VALUES (1, 2, NULL, 4);
--error ER_BAD_NULL_ERROR
REPLACE INTO v2 VALUES (1, 2, NULL, 4);

--echo
SELECT * FROM t2;

--echo
--echo 

--echo
--error ER_BAD_NULL_ERROR
INSERT INTO v1(a, b) VALUES (1, NULL);
--error ER_BAD_NULL_ERROR
INSERT INTO t1(a, b) VALUES (1, NULL);

--echo
SELECT * FROM t1;

--echo
--error ER_BAD_NULL_ERROR
REPLACE INTO v1(a, b) VALUES (1, NULL);
--error ER_BAD_NULL_ERROR
REPLACE INTO t1(a, b) VALUES (1, NULL);

--echo
SELECT * FROM t1;

--echo
--error ER_BAD_NULL_ERROR
INSERT INTO t2(a, b, c, d) VALUES (1, 2, NULL, 4);
--error ER_BAD_NULL_ERROR
INSERT INTO v2(a, b, c, d) VALUES (1, 2, NULL, 4);

--echo
SELECT * FROM t2;

--echo
--error ER_BAD_NULL_ERROR
REPLACE INTO t2(a, b, c, d) VALUES (1, 2, NULL, 4);
--error ER_BAD_NULL_ERROR
REPLACE INTO v2(a, b, c, d) VALUES (1, 2, NULL, 4);

--echo
SELECT * FROM t2;

--echo
--echo 
--echo 

--echo
INSERT INTO t1(a) VALUES (1);
INSERT INTO t1(a) VALUES (2), (3), (4);
INSERT INTO v1(a) VALUES (5);
INSERT INTO v1(a) VALUES (6), (7), (8);

--echo
SELECT * FROM t1;
DELETE FROM t1;

--echo
REPLACE INTO t1(a) VALUES (1);
REPLACE INTO t1(a) VALUES (2), (3), (4);
REPLACE INTO v1(a) VALUES (5);
REPLACE INTO v1(a) VALUES (6), (7), (8);

--echo
--sorted_result
SELECT * FROM t1;
DELETE FROM t1;

--echo
INSERT INTO t2(a) VALUES (1);
INSERT INTO t2(a) VALUES (2), (3), (4);
INSERT INTO v2(a) VALUES (5);
INSERT INTO v2(a) VALUES (6), (7), (8);

--echo
SELECT * FROM t2;
DELETE FROM t2;

--echo
REPLACE INTO t2(a) VALUES (1);
REPLACE INTO t2(a) VALUES (2), (3), (4);
REPLACE INTO v2(a) VALUES (5);
REPLACE INTO v2(a) VALUES (6), (7), (8);

--echo
--sorted_result
SELECT * FROM t2;
DELETE FROM t2;

--echo
--echo 
--echo 
--echo 

--echo
--echo 
--echo 

--echo
INSERT INTO t1 SELECT * FROM t1_data;
INSERT INTO v1 SELECT a * 10, b * 10 FROM t1_data;

--echo
--sorted_result
SELECT * FROM t1;
DELETE FROM t1;

--echo
REPLACE INTO t1 SELECT * FROM t1_data;
REPLACE INTO v1 SELECT a * 10, b * 10 FROM t1_data;

--echo
--sorted_result
SELECT * FROM t1;
DELETE FROM t1;

--echo
--echo 
--echo 

--echo
INSERT INTO t2 SELECT * FROM t2_data;
INSERT INTO v2 SELECT a * 10, b * 10, c * 10, d * 10 FROM t2_data;

--echo
--sorted_result
SELECT * FROM t2;
DELETE FROM t2;

--echo
REPLACE INTO t2 SELECT * FROM t2_data;
REPLACE INTO v2 SELECT a * 10, b * 10, c * 10, d * 10 FROM t2_data;

--echo
--sorted_result
SELECT * FROM t2;
DELETE FROM t2;

--echo
--echo 
--echo 

--echo
INSERT INTO t1(a, b) SELECT * FROM t1_data;
INSERT INTO v1(a, b) SELECT a * 10, b * 10 FROM t1_data;

--echo
--sorted_result
SELECT * FROM t1;
DELETE FROM t1;

--echo
--sorted_result
REPLACE INTO t1(a, b) SELECT * FROM t1_data;
REPLACE INTO v1(a, b) SELECT a * 10, b * 10 FROM t1_data;

--echo
--sorted_result
SELECT * FROM t1;
DELETE FROM t1;

--echo
INSERT INTO t2(a, b, c, d) SELECT * FROM t2_data;
INSERT INTO v2(a, b, c, d) SELECT a * 10, b * 10, c * 10, d * 10 FROM t2_data;

--echo
--sorted_result
SELECT * FROM t2;
DELETE FROM t2;

--echo
REPLACE INTO t2(a, b, c, d) SELECT * FROM t2_data;
REPLACE INTO v2(a, b, c, d) SELECT a * 10, b * 10, c * 10, d * 10 FROM t2_data;

--echo
--sorted_result
SELECT * FROM t2;
DELETE FROM t2;

--echo
--echo 
--echo 

--echo
INSERT INTO t1(a) SELECT a FROM t1_data;
INSERT INTO v1(a) SELECT a * 100 FROM t1_data;

--echo
--sorted_result
SELECT * FROM t1;
DELETE FROM t1;

--echo
REPLACE INTO t1(a) SELECT a FROM t1_data;
REPLACE INTO v1(a) SELECT a * 100 FROM t1_data;

--echo
--sorted_result
SELECT * FROM t1;
DELETE FROM t1;

--echo
INSERT INTO t2(a) SELECT a FROM t2_data;
INSERT INTO v2(a) SELECT a * 100 FROM t2_data;

--echo
--sorted_result
SELECT * FROM t2;
DELETE FROM t2;

--echo
REPLACE INTO t2(a) SELECT a FROM t2_data;
REPLACE INTO v2(a) SELECT a * 100 FROM t2_data;

--echo
--sorted_result
SELECT * FROM t2;
DELETE FROM t2;

--echo
--echo 
--echo 
--echo 

--echo
LOAD DATA INFILE '../../std_data/wl6030_2.dat' INTO TABLE t2 FIELDS
TERMINATED BY ',' ENCLOSED BY '"';

--echo
--sorted_result
SELECT * FROM t2;

--echo
DELETE FROM t2;

LOAD DATA INFILE '../../std_data/wl6030_2.dat' INTO TABLE v2 FIELDS
TERMINATED BY ',' ENCLOSED BY '"';

--echo
--sorted_result
SELECT * FROM t2;

--echo
DELETE FROM t2;

--echo
--echo 
--echo 
--echo 
--echo

SET sql_mode = 'traditional';

--echo
--echo 
--echo 
--echo 

--echo
--echo 

--echo
--error ER_BAD_NULL_ERROR
INSERT INTO t1 VALUES (1, NULL);
--error ER_BAD_NULL_ERROR
INSERT INTO v1 VALUES (1, NULL);

--echo
SELECT * FROM t1;

--echo
--error ER_BAD_NULL_ERROR
REPLACE INTO t1 VALUES (1, NULL);
--error ER_BAD_NULL_ERROR
REPLACE INTO v1 VALUES (1, NULL);

--echo
SELECT * FROM t1;

--echo
--error ER_BAD_NULL_ERROR
INSERT INTO t2 VALUES (1, 2, NULL, 4);
--error ER_BAD_NULL_ERROR
INSERT INTO v2 VALUES (1, 2, NULL, 4);

--echo
SELECT * FROM t2;

--echo
--error ER_BAD_NULL_ERROR
REPLACE INTO t2 VALUES (1, 2, NULL, 4);
--error ER_BAD_NULL_ERROR
REPLACE INTO v2 VALUES (1, 2, NULL, 4);

--echo
SELECT * FROM t2;

--echo
--echo 

--echo
--error ER_BAD_NULL_ERROR
INSERT INTO v1(a, b) VALUES (1, NULL);
--error ER_BAD_NULL_ERROR
INSERT INTO t1(a, b) VALUES (1, NULL);

--echo
SELECT * FROM t1;

--echo
--error ER_BAD_NULL_ERROR
REPLACE INTO v1(a, b) VALUES (1, NULL);
--error ER_BAD_NULL_ERROR
REPLACE INTO t1(a, b) VALUES (1, NULL);

--echo
SELECT * FROM t1;

--echo
--error ER_BAD_NULL_ERROR
INSERT INTO t2(a, b, c, d) VALUES (1, 2, NULL, 4);
--error ER_BAD_NULL_ERROR
INSERT INTO v2(a, b, c, d) VALUES (1, 2, NULL, 4);

--echo
SELECT * FROM t2;

--echo
--error ER_BAD_NULL_ERROR
REPLACE INTO t2(a, b, c, d) VALUES (1, 2, NULL, 4);
--error ER_BAD_NULL_ERROR
REPLACE INTO v2(a, b, c, d) VALUES (1, 2, NULL, 4);

--echo
SELECT * FROM t2;

--echo
--echo 

--echo
--error ER_NO_DEFAULT_FOR_FIELD
INSERT INTO t1(a) VALUES (1);
--error ER_NO_DEFAULT_FOR_FIELD
INSERT INTO t1(a) VALUES (2), (3), (4);
--error ER_NO_DEFAULT_FOR_VIEW_FIELD
INSERT INTO v1(a) VALUES (5);
--error ER_NO_DEFAULT_FOR_VIEW_FIELD
INSERT INTO v1(a) VALUES (6), (7), (8);

--echo
SELECT * FROM t1;
DELETE FROM t1;

--echo
--error ER_NO_DEFAULT_FOR_FIELD
REPLACE INTO t1(a) VALUES (1);
--error ER_NO_DEFAULT_FOR_FIELD
REPLACE INTO t1(a) VALUES (2), (3), (4);
--error ER_NO_DEFAULT_FOR_VIEW_FIELD
REPLACE INTO v1(a) VALUES (5);
--error ER_NO_DEFAULT_FOR_VIEW_FIELD
REPLACE INTO v1(a) VALUES (6), (7), (8);

--echo
SELECT * FROM t1;
DELETE FROM t1;

--echo
--error ER_NO_DEFAULT_FOR_FIELD
INSERT INTO t2(a) VALUES (1);
--error ER_NO_DEFAULT_FOR_FIELD
INSERT INTO t2(a) VALUES (2), (3), (4);
--error ER_NO_DEFAULT_FOR_VIEW_FIELD
INSERT INTO v2(a) VALUES (5);
--error ER_NO_DEFAULT_FOR_VIEW_FIELD
INSERT INTO v2(a) VALUES (6), (7), (8);

--echo
SELECT * FROM t2;
DELETE FROM t2;

--echo
--error ER_NO_DEFAULT_FOR_FIELD
REPLACE INTO t2(a) VALUES (1);
--error ER_NO_DEFAULT_FOR_FIELD
REPLACE INTO t2(a) VALUES (2), (3), (4);
--error ER_NO_DEFAULT_FOR_VIEW_FIELD
REPLACE INTO v2(a) VALUES (5);
--error ER_NO_DEFAULT_FOR_VIEW_FIELD
REPLACE INTO v2(a) VALUES (6), (7), (8);

--echo
SELECT * FROM t2;
DELETE FROM t2;


DROP TABLE t1;
DROP TABLE t2;
DROP TABLE t1_data;
DROP TABLE t2_data;
DROP VIEW v1;
DROP VIEW v2;


CREATE TABLE t1(a INT, b INT NOT NULL) ;
CREATE VIEW v1 AS SELECT * FROM t1;


CREATE TABLE t2(a INT, b INT NOT NULL, c INT NOT NULL, d INT NOT NULL) ;
CREATE VIEW v2 AS SELECT * FROM t2;


CREATE TABLE t1_data(a INT, b INT) ;
INSERT INTO t1_data VALUES
  (11, 12),
  (NULL, 22),
  (31, NULL),
  (NULL, NULL);


CREATE TABLE t2_data(a INT, b INT, c INT, d INT) ;
INSERT INTO t2_data VALUES
  (11, 12, 13, 14),
  (NULL, 22, 23, 24),
  (31, NULL, 33, 34),
  (41, 42, NULL, 44),
  (51, 52, 53, NULL),
  (NULL, NULL, NULL, NULL);

--echo
--echo 

--echo
--error ER_NO_DEFAULT_FOR_FIELD
INSERT INTO t1(a) SELECT a FROM t1_data;
--error ER_NO_DEFAULT_FOR_VIEW_FIELD
INSERT INTO v1(a) SELECT a * 100 FROM t1_data;

--echo
--echo 
SELECT * FROM t1;
DELETE FROM t1;

--echo
--error ER_NO_DEFAULT_FOR_FIELD
REPLACE INTO t1(a) SELECT a FROM t1_data;
--error ER_NO_DEFAULT_FOR_VIEW_FIELD
REPLACE INTO v1(a) SELECT a * 100 FROM t1_data;

--echo
--echo 
SELECT * FROM t1;
DELETE FROM t1;

--echo
--error ER_NO_DEFAULT_FOR_FIELD
INSERT INTO t2(a) SELECT a FROM t2_data;
--error ER_NO_DEFAULT_FOR_VIEW_FIELD
INSERT INTO v2(a) SELECT a * 100 FROM t2_data;

--echo
--echo 
SELECT * FROM t2;
DELETE FROM t2;

--echo
--error ER_NO_DEFAULT_FOR_FIELD
REPLACE INTO t2(a) SELECT a FROM t2_data;
--error ER_NO_DEFAULT_FOR_VIEW_FIELD
REPLACE INTO v2(a) SELECT a * 100 FROM t2_data;

--echo
--echo 
SELECT * FROM t2;
DELETE FROM t2;

--echo
--echo 
--echo 
--echo 

--error ER_WARN_NULL_TO_NOTNULL
LOAD DATA INFILE '../../std_data/wl6030_2.dat' INTO TABLE t2 FIELDS
TERMINATED BY ',' ENCLOSED BY '"';

--echo
--sorted_result
SELECT * FROM t2;

--echo
DELETE FROM t2;

--error ER_WARN_NULL_TO_NOTNULL
LOAD DATA INFILE '../../std_data/wl6030_2.dat' INTO TABLE v2 FIELDS
TERMINATED BY ',' ENCLOSED BY '"';

--echo
--sorted_result
SELECT * FROM t2;

--echo
SET sql_mode = @sql_mode_saved;

--echo
--sorted_result
SELECT * FROM t2;

--echo
SET sql_mode = @sql_mode_saved;

--echo
--echo 
--echo 
--echo 



--echo
--echo 

--echo
--error ER_BAD_NULL_ERROR
INSERT INTO t1 SELECT * FROM t1_data;
--error ER_BAD_NULL_ERROR
INSERT INTO v1 SELECT a * 10, b * 10 FROM t1_data;

--echo
--echo 
--echo 
SELECT * FROM t1;
DELETE FROM t1;

--echo
--error ER_BAD_NULL_ERROR
REPLACE INTO t1 SELECT * FROM t1_data;
--error ER_BAD_NULL_ERROR
REPLACE INTO v1 SELECT a * 10, b * 10 FROM t1_data;

--echo
--echo 
--echo 
SELECT * FROM t1;
DELETE FROM t1;

--echo
--echo 
--error ER_BAD_NULL_ERROR
INSERT INTO t2 SELECT * FROM t2_data;
--error ER_BAD_NULL_ERROR
INSERT INTO v2 SELECT a * 10, b * 10, c * 10, d * 10 FROM t2_data;

--echo
--echo 
--echo 
SELECT * FROM t2;
DELETE FROM t2;

--echo
--echo 
--error ER_BAD_NULL_ERROR
REPLACE INTO t2 SELECT * FROM t2_data;
--error ER_BAD_NULL_ERROR
REPLACE INTO v2 SELECT a * 10, b * 10, c * 10, d * 10 FROM t2_data;

--echo
--echo 
--echo 
SELECT * FROM t2;
DELETE FROM t2;

--echo
--echo 

--echo
--error ER_BAD_NULL_ERROR
INSERT INTO t1(a, b) SELECT * FROM t1_data;
--error ER_BAD_NULL_ERROR
INSERT INTO v1(a, b) SELECT a * 10, b * 10 FROM t1_data;

--echo
--echo 
--echo 
SELECT * FROM t1;
DELETE FROM t1;

--echo
--error ER_BAD_NULL_ERROR
REPLACE INTO t1(a, b) SELECT * FROM t1_data;
--error ER_BAD_NULL_ERROR
REPLACE INTO v1(a, b) SELECT a * 10, b * 10 FROM t1_data;

--echo
--echo 
--echo 
SELECT * FROM t1;
DELETE FROM t1;

--echo
--error ER_BAD_NULL_ERROR
INSERT INTO t2(a, b, c, d) SELECT * FROM t2_data;
--error ER_BAD_NULL_ERROR
INSERT INTO v2(a, b, c, d) SELECT a * 10, b * 10, c * 10, d * 10 FROM t2_data;

--echo
--echo 
--echo 
SELECT * FROM t2;
DELETE FROM t2;

--echo
--error ER_BAD_NULL_ERROR
REPLACE INTO t2(a, b, c, d) SELECT * FROM t2_data;
--error ER_BAD_NULL_ERROR
REPLACE INTO v2(a, b, c, d) SELECT a * 10, b * 10, c * 10, d * 10 FROM t2_data;

--echo
--echo 
--echo 
SELECT * FROM t2;
DELETE FROM t2;

DROP TABLE t1;
DROP TABLE t2;
DROP TABLE t1_data;
DROP TABLE t2_data;
DROP VIEW v1;
DROP VIEW v2;

--echo
--echo 
--echo 
--echo 
--echo

--echo "Test UPDATE SET inside trigger body"
CREATE TABLE t1(a1 INT NOT NULL);
CREATE TRIGGER t1_bi BEFORE INSERT ON t1
FOR EACH ROW
UPDATE t1 SET a1 = 1 WHERE a1 IS NULL;

--error ER_CANT_UPDATE_USED_TABLE_IN_SF_OR_TRG
INSERT INTO t1 VALUES (NULL);

DROP TRIGGER t1_bi;
DROP TABLE t1;

--echo "Test for recursive trigger"
CREATE TABLE t1(a1 INT NOT NULL);
CREATE TRIGGER t1_bi BEFORE INSERT ON t1
FOR EACH ROW
UPDATE t1 SET a1 = 1;

--error ER_CANT_UPDATE_USED_TABLE_IN_SF_OR_TRG
INSERT INTO t1 VALUES (NULL);

DROP TRIGGER t1_bi;
DROP TABLE t1;

--echo "Test for IFNULL inside trigger body"
CREATE TABLE t1(a1 INT NOT NULL, a2 INT);
INSERT INTO t1 VALUES (1, 2);
delimiter;
--#
-- source: t/trigger_before_not_null.test:1579
CREATE TRIGGER t1_bi BEFORE INSERT ON t1
FOR EACH ROW
BEGIN
  SET NEW.a1 = IFNULL(NEW.a1, 10);
  SET NEW.a2 = IFNULL(NEW.a2, 20);
END;
|
delimiter ;|
INSERT INTO t1 VALUES (NULL, 1);

SELECT * FROM t1;

DROP TRIGGER t1_bi;
DROP TABLE t1;

--echo "Test for COALESCE Inside trigger body"
CREATE TABLE t1(a1 INT NOT NULL, a2 INT);
INSERT INTO t1 VALUES (1, 1);
DELIMITER;
--#
-- source: t/trigger_before_not_null_myisam.test:19
CREATE TABLE t1(a INT, b INT NOT NULL) ENGINE=MyISAM;
--#
-- source: t/trigger_before_not_null_myisam.test:23
CREATE TABLE t2(a INT, b INT NOT NULL, c INT NOT NULL, d INT NOT NULL) ENGINE=MyISAM;
--#
-- source: t/trigger_before_not_null_myisam.test:27
CREATE TABLE t1_data(a INT, b INT) ENGINE=MyISAM;
--#
-- source: t/trigger_before_not_null_myisam.test:28
INSERT INTO t1_data VALUES
  (11, 12),
  (NULL, 22),
  (31, NULL),
  (NULL, NULL);
--#
-- source: t/trigger_before_not_null_myisam.test:35
CREATE TABLE t2_data(a INT, b INT, c INT, d INT) ENGINE=MyISAM;
--#
-- source: t/trigger_before_not_null_myisam.test:36
INSERT INTO t2_data VALUES
  (11, 12, 13, 14),
  (NULL, 22, 23, 24),
  (31, NULL, 33, 34),
  (41, 42, NULL, 44),
  (51, 52, 53, NULL),
  (NULL, NULL, NULL, NULL);
--#
-- source: t/trigger_before_not_null_myisam.test:46
INSERT INTO t1 SELECT * FROM t1_data;
--#
-- source: t/trigger_before_not_null_myisam.test:48
INSERT INTO v1 SELECT a * 10, b * 10 FROM t1_data;
--#
-- source: t/trigger_before_not_null_myisam.test:59
REPLACE INTO t1 SELECT * FROM t1_data;
--#
-- source: t/trigger_before_not_null_myisam.test:61
REPLACE INTO v1 SELECT a * 10, b * 10 FROM t1_data;
--#
-- source: t/trigger_before_not_null_myisam.test:73
INSERT INTO t2 SELECT * FROM t2_data;
--#
-- source: t/trigger_before_not_null_myisam.test:75
INSERT INTO v2 SELECT a * 10, b * 10, c * 10, d * 10 FROM t2_data;
--#
-- source: t/trigger_before_not_null_myisam.test:87
REPLACE INTO t2 SELECT * FROM t2_data;
--#
-- source: t/trigger_before_not_null_myisam.test:89
REPLACE INTO v2 SELECT a * 10, b * 10, c * 10, d * 10 FROM t2_data;
--#
-- source: t/trigger_before_not_null_myisam.test:103
INSERT INTO t1(a, b) SELECT * FROM t1_data;
--#
-- source: t/trigger_before_not_null_myisam.test:105
INSERT INTO v1(a, b) SELECT a * 10, b * 10 FROM t1_data;
--#
-- source: t/trigger_before_not_null_myisam.test:116
REPLACE INTO t1(a, b) SELECT * FROM t1_data;
--#
-- source: t/trigger_before_not_null_myisam.test:118
REPLACE INTO v1(a, b) SELECT a * 10, b * 10 FROM t1_data;
--#
-- source: t/trigger_before_not_null_myisam.test:129
INSERT INTO t2(a, b, c, d) SELECT * FROM t2_data;
--#
-- source: t/trigger_before_not_null_myisam.test:131
INSERT INTO v2(a, b, c, d) SELECT a * 10, b * 10, c * 10, d * 10 FROM t2_data;
--#
-- source: t/trigger_before_not_null_myisam.test:142
REPLACE INTO t2(a, b, c, d) SELECT * FROM t2_data;
--#
-- source: t/trigger_before_not_null_myisam.test:144
REPLACE INTO v2(a, b, c, d) SELECT a * 10, b * 10, c * 10, d * 10 FROM t2_data;
--#
-- source: t/trigger_before_not_null_myisam.test:156
DROP TABLE t1_data;
--#
-- source: t/trigger_before_not_null_myisam.test:157
DROP TABLE t2_data;
--#
-- source: t/trigger_before_not_null_myisam.test:162
CREATE TABLE t1(a1 INT NOT NULL, a2 INT) ENGINE = INNODB;
--#
-- source: t/trigger_before_not_null_myisam.test:163
CREATE TABLE t2(a1 INT NOT NULL, a2 INT) ENGINE = MyISAM;
--#
-- source: t/trigger_before_not_null_myisam.test:164
INSERT INTO t1 VALUES (1, NULL),(2, 2);
--#
-- source: t/trigger_before_not_null_myisam.test:165
INSERT INTO t2 VALUES (1, NULL),(2876543, 2098);
--#
-- source: t/trigger_before_not_null_myisam.test:175
UPDATE t1, t2 SET t1.a1 = NULL , t2.a1 = NULL;
--#
-- source: t/trigger_before_not_null_myisam.test:180
DROP TRIGGER t2_bu;
--#
-- source: t/trigger_before_not_null_myisam.test:187
INSERT INTO t2 VALUES (1, NULL),(2876543, 20111098);
--#
-- source: t/trigger_before_not_null_myisam.test:193
UPDATE t1, t2 SET t1.a1 = 1 , t2.a1 = 2;
--#
-- source: t/trigger_debug.test:5
CREATE TABLE th1(a TEXT,FULLTEXT INDEX(a)) ENGINE=MyISAM;
--#
-- source: t/trigger_debug.test:6
CREATE TABLE th2(a TEXT,FULLTEXT INDEX(a)) ENGINE=MyISAM;
--#
-- source: t/trigger_debug.test:8
CREATE TRIGGER trg_bi BEFORE INSERT ON th1
FOR EACH ROW
BEGIN
  INSERT IGNORE INTO th2 SELECT 1 FROM th1
  WHERE MATCH(a) AGAINST ( 'test'   IN BOOLEAN MODE);
END $
DELIMITER ;$
SET @@debug='+d,simulate_bug18831513';
--error 1064
INSERT INTO th1 VALUES(1);
SET @@debug='-d,simulate_bug18831513';
INSERT INTO th1 VALUES(1);
DROP TRIGGER trg_bi;
DROP TABLE th1;
DROP TABLE th2;


--echo 
--echo 
--echo 
--echo 

CREATE TABLE t1(a INT);
LOCK TABLES t1 WRITE;
SET @@debug= "+d,create_trigger_fail";
--error ER_LOCK_DEADLOCK
CREATE TRIGGER trig1 BEFORE INSERT ON t1 FOR EACH ROW BEGIN END;
INSERT INTO t1 VALUES(0);

SET @@debug= "-d,create_trigger_fail";
UNLOCK TABLES;
DROP TABLE t1;
--#
-- source: t/trigger_multiple.test:18
CREATE TABLE t2 (a INT, b INT AUTO_INCREMENT PRIMARY KEY);
--#
-- source: t/trigger_multiple.test:25
SELECT * FROM t2 ORDER BY b;
--#
-- source: t/trigger_multiple.test:72
UPDATE t1 SET a = 5;
--#
-- source: t/trigger_multiple.test:92
SELECT trigger_name, created, action_order FROM information_schema.triggers
  WHERE trigger_schema='test'
  ORDER BY trigger_name, action_order;
--#
-- source: t/trigger_multiple.test:112
SELECT * FROM INFORMATION_SCHEMA.TRIGGERS
  WHERE trigger_schema='test'
  ORDER BY trigger_name, action_order;
--#
-- source: t/trigger_multiple.test:130
SELECT trigger_name, action_order FROM information_schema.triggers
  WHERE trigger_schema='test'
  ORDER BY trigger_name, action_order;
--#
-- source: t/trigger_multiple.test:134
DROP TRIGGER tr1_bi;
--#
-- source: t/trigger_multiple.test:318
SELECT trigger_name, action_order FROM information_schema.triggers WHERE trigger_schema='test';
--#
-- source: t/trigger_myisam.test:6
create table t1 (i int, at int, k int, key(k)) engine=myisam;
--#
-- source: t/trigger_myisam.test:8
insert into t1 values (1, 1, 1);
--#
-- source: t/trigger_myisam.test:15
alter table t1 drop column at;
--#
-- source: t/trigger_myisam.test:23
insert into t1 values (2, 1);
--#
-- source: t/trigger_myisam.test:26
update t1 set k = 2 where i = 2;
--#
-- source: t/trigger_myisam.test:29
delete from t1 where i = 2;
--#
-- source: t/trigger_myisam.test:36
insert into t1 select 3, 3;
--#
-- source: t/trigger_myisam.test:41
update   t1, t2 set k = k + 10 where t1.i = t2.i;
--#
-- source: t/trigger_myisam.test:45
update t1, t2 set k = k + 10 where t1.i = t2.i and k < 3;
--#
-- source: t/trigger_myisam.test:49
delete t1, t2 from t1 straight_join t2 where t1.i = t2.i;
--#
-- source: t/trigger_myisam.test:53
delete t2, t1 from t2 straight_join t1 where t1.i = t2.i;
--#
-- source: t/trigger_myisam.test:58
insert into t1 values (3, 4) on duplicate key update k= k + 10;
--#
-- source: t/trigger_myisam.test:63
replace into t1 values (3, 3);
--#
-- source: t/trigger_myisam.test:73
CREATE TABLE t1 (id INTEGER) ENGINE=MyISAM;
--#
-- source: t/trigger_myisam.test:74
CREATE TABLE t2 (id INTEGER) ENGINE=MyISAM;
--#
-- source: t/trigger_myisam.test:107
SELECT 'rl_contender', id FROM t2 WHERE id > 1;
--#
-- source: t/trigger_myisam.test:112
SELECT RELEASE_LOCK('B26162');
--#
-- source: t/trigger_myisam.test:128
DROP TRIGGER t1_test;
--#
-- source: t/trigger_myisam.test:136
CREATE TABLE t1 (id INT NOT NULL) ENGINE=MyISAM;
--#
-- source: t/trigger_myisam.test:137
CREATE TABLE t2 (id INT NOT NULL) ENGINE=MyISAM;
--#
-- source: t/trigger_myisam.test:138
INSERT t1 VALUES (1),(2),(3);
--#
-- source: t/trigger_myisam.test:139
UPDATE IGNORE t1 SET id=NULL;
--#
-- source: t/trigger_myisam.test:142
UPDATE t1 SET id=NULL;
--#
-- source: t/truncate.test:8
create table t1 (a integer, b integer,c1 CHAR(10));
--#
-- source: t/truncate.test:9
insert into t1 (a) values (1),(2);
--#
-- source: t/truncate.test:12
insert into t1 values(1,2,"test");
--#
-- source: t/truncate.test:20
create temporary table t1 (n int);
--#
-- source: t/truncate.test:32
create table t1 (a integer auto_increment primary key);
--#
-- source: t/truncate.test:33
insert into t1 (a) values (NULL),(NULL);
--#
-- source: t/truncate.test:44
create temporary table t1 (a integer auto_increment primary key);
--#
-- source: t/truncate.test:63
insert into t1 (s1) values (1), (2), (3), (4), (5);
--#
-- source: t/truncate.test:94
CREATE VIEW v1 AS SELECT t1.c1 FROM t1,t2 WHERE t1.c1 = t2.c1;
--#
-- source: t/truncate.test:96
INSERT INTO t2 VALUES (1), (3), (4);
--#
-- source: t/truncate.test:173
CREATE VIEW s1.v1 AS SELECT * FROM t1;
--#
-- source: t/truncate.test:178
DROP VIEW s1.v1;
--#
-- source: t/truth_value_transform.test:4
create table t1(id int, a int);
--#
-- source: t/truth_value_transform.test:5
insert into t1 values(1,1),(2,2),(3,null);
--#
-- source: t/truth_value_transform.test:10
explain select id, a=1 is false from t1 ;
--#
-- source: t/truth_value_transform.test:11
select id, a=1 is false from t1 ;
--#
-- source: t/truth_value_transform.test:13
explain select id, not (a=1 is true) from t1 ;
--#
-- source: t/truth_value_transform.test:14
select id, not (a=1 is true) from t1 ;
--#
-- source: t/truth_value_transform.test:16
explain select id, (not a=1) is true from t1 ;
--#
-- source: t/truth_value_transform.test:17
select id, (not a=1) is true from t1 ;
--#
-- source: t/truth_value_transform.test:19
explain select id, not (a=1 is false) from t1 ;
--#
-- source: t/truth_value_transform.test:20
select id, not (a=1 is false) from t1 ;
--#
-- source: t/truth_value_transform.test:22
explain select id, not (a=1 is unknown) from t1 ;
--#
-- source: t/truth_value_transform.test:23
select id, not (a=1 is unknown) from t1 ;
--#
-- source: t/truth_value_transform.test:25
explain select id, ((not a=1) is true) is false from t1 ;
--#
-- source: t/truth_value_transform.test:26
select id, ((not a=1) is true) is false from t1 ;
--#
-- source: t/truth_value_transform.test:29
explain select id, 3 + (not (a=1 is false)) from t1 ;
--#
-- source: t/truth_value_transform.test:30
select id, 3 + (not (a=1 is false)) from t1 ;
--#
-- source: t/type_binary.test:5
create table t1 (s1 binary(3));
--#
-- source: t/type_binary.test:6
insert into t1 values (0x61), (0x6120), (0x612020);
--#
-- source: t/type_binary.test:11
create table t1 (s1 binary(2), s2 varbinary(2));
--#
-- source: t/type_binary.test:12
insert into t1 values (0x4100,0x4100);
--#
-- source: t/type_binary.test:13
select length(concat('*',s1,'*',s2,'*')) from t1;
--#
-- source: t/type_binary.test:15
insert into t1 values (0x4120,0x4120);
--#
-- source: t/type_binary.test:20
create table t1 (s1 varbinary(20), s2 varbinary(20));
--#
-- source: t/type_binary.test:25
insert into t1 values (0x41,0x4100),(0x41,0x4120),(0x4100,0x4120);
--#
-- source: t/type_binary.test:27
select count(*) from t1 where s1 < s2;
--#
-- source: t/type_binary.test:31
create table t1 (s1 varbinary(2), s2 varchar(1));
--#
-- source: t/type_binary.test:32
insert into t1 values (0x41,'a'), (0x4100,'b'), (0x41,'c'), (0x4100,'d');
--#
-- source: t/type_binary.test:33
select hex(s1),s2 from t1 order by s1,s2;
--#
-- source: t/type_binary.test:37
create table t1 (s1 binary(2) primary key);
--#
-- source: t/type_binary.test:38
insert into t1 values (0x01);
--#
-- source: t/type_binary.test:39
insert into t1 values (0x0120);
--#
-- source: t/type_binary.test:41
insert into t1 values (0x0100);
--#
-- source: t/type_binary.test:42
select hex(s1) from t1 order by s1;
--#
-- source: t/type_binary.test:44
select hex(s1) from t1 where s1=0x01;
--#
-- source: t/type_binary.test:45
select hex(s1) from t1 where s1=0x0120;
--#
-- source: t/type_binary.test:46
select hex(s1) from t1 where s1=0x0100;
--#
-- source: t/type_binary.test:47
select count(distinct s1) from t1;
--#
-- source: t/type_binary.test:57
create table t1 (s1 varbinary(2) primary key);
--#
-- source: t/type_binary.test:76
select hex(cast(0x10 as binary(2)));
--#
-- source: t/type_binary.test:81
create table t1 (b binary(2), vb varbinary(2));
--#
-- source: t/type_binary.test:82
insert into t1 values(0x4120, 0x4120);
--#
-- source: t/type_binary.test:83
insert ignore into t1 values(0x412020, 0x412020);
--#
-- source: t/type_binary.test:85
create table t1 (c char(2), vc varchar(2));
--#
-- source: t/type_binary.test:87
insert into t1 values(0x412020, 0x412020);
--#
-- source: t/type_binary.test:94
insert into t1 values(0x412020, NULL);
--#
-- source: t/type_binary.test:96
insert into t1 values(NULL, 0x412020);
--#
-- source: t/type_binary.test:103
create table t1(f1 int, f2 binary(2) not null, f3 char(2) not null);
--#
-- source: t/type_binary.test:104
insert ignore into t1 set f1=1;
--#
-- source: t/type_binary.test:105
select hex(f2), hex(f3) from t1;
--#
-- source: t/type_binary.test:115
select convert(9999999999999999999999999999999999999999999,unsigned);
--#
-- source: t/type_binary.test:116
select convert('9999999999999999999999999999999999999999999',unsigned);
--#
-- source: t/type_binary.test:117
select convert(0x9999999999999999999999999999999999999999999,unsigned);
--#
-- source: t/type_binary.test:121
create table t1
select convert(0x9999999999999999999999999999999999999999999,unsigned);
--#
-- source: t/type_binary.test:125
select 9999999999999999999999999999999999999999999 | 0;
--#
-- source: t/type_binary.test:126
select '9999999999999999999999999999999999999999999' | 0;
--#
-- source: t/type_binary.test:127
select 0x9999999999999999999999999999999999999999999 | 0;
--#
-- source: t/type_binary.test:130
select 9999999999999999999999999999999999999999999 + 0;
--#
-- source: t/type_binary.test:132
select '9999999999999999999999999999999999999999999' + 0;
--#
-- source: t/type_binary.test:134
select 0x9999999999999999999999999999999999999999999 + 0;
--#
-- source: t/type_binary.test:137
select 0x9999999999999999999999999999999999999999999888888888888888888888888888888888888888888888888888888888888888888888888877777777777777777777777777777777777777777777777777777777777776666666666666666666666666666666666666666 + 0;
--#
-- source: t/type_binary.test:140
create table t1 select 0x9999 + 0;
--#
-- source: t/type_binary.test:149
SELECT HEX(0xfffffffffffff+1);
--#
-- source: t/type_binary.test:150
SELECT HEX(0xfffffffffffff+2);
--#
-- source: t/type_binary.test:151
SELECT 0x20000000000000+0;
--#
-- source: t/type_binary.test:152
SELECT 0x20000000000000+1;
--#
-- source: t/type_binary.test:153
SELECT 0x20000000000000+2;
--#
-- source: t/type_binary.test:154
SELECT 0x20000000000000+3;
--#
-- source: t/type_binary.test:155
SELECT 0xfffffffffffff+2;
--#
-- source: t/type_binary.test:156
SELECT 0xfffffffffffff+1;
--#
-- source: t/type_binary.test:165
SELECT
x'7f9d04ae61b34468ac798ffcc984ab68'=x'7f9d04ae61b34468ac798ffcc984ab68'
AS a,
x'7f9d04ae61b34468ac798ffcc984ab68'=x'7f9d04ae61b34468ac798ffcc984ab60'
AS b,
x'7f9d04ae61b34468ac798ffcc984ab68'=x'0f9d04ae61b34468ac798ffcc984ab68'
AS c,
b'111111111111111111111111111111111111111111111111111111111111111111'=
b'111111111111111111111111111111111111111111111111111111111111111111'
AS d,
b'111111111111111111111111111111111111111111111111111111111111111111'=
b'111111111111111111111111111111111111111111111111111111111111111110'
AS e,
b'111111111111111111111111111111111111111111111111111111111111111111'=
b'011111111111111111111111111111111111111111111111111111111111111111'
AS f;
--#
-- source: t/type_binary.test:196
CREATE TABLE parents (
  id binary(16) NOT NULL,
  PRIMARY KEY (id)
);
--#
-- source: t/type_binary.test:201
CREATE TABLE foos (
  id bigint NOT NULL AUTO_INCREMENT,
  parent_id varbinary(16) NOT NULL,
  text varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  PRIMARY KEY (id),
  KEY index_foos_on_parent_id (parent_id)
);
--#
-- source: t/type_binary.test:209
CREATE TABLE bars (
  id binary(16) NOT NULL,
  parent_id varbinary(16) NOT NULL,
  PRIMARY KEY (id),
  KEY index_bars_on_parent_id (parent_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
--#
-- source: t/type_binary.test:216
INSERT INTO parents VALUES (X'93222796caba43ca979f5c96eb6898b7');
--#
-- source: t/type_binary.test:217
INSERT INTO foos (parent_id, text) SELECT parents.id, 'correct output' FROM
parents;
--#
-- source: t/type_binary.test:219
INSERT INTO bars (id, parent_id) SELECT X'79cea9ab6fe14a8ebdfed711a7727763',
parents.id FROM parents;
--#
-- source: t/type_binary.test:222
SELECT foos.text
FROM foos
JOIN parents ON parents.id = foos.parent_id
JOIN bars ON bars.parent_id = parents.id
WHERE bars.parent_id = X'93222796caba43ca979f5c96eb6898b7';
--#
-- source: t/type_binary.test:228
DROP TABLE parents, foos, bars;
--#
-- source: t/type_binary.test:234
CREATE TABLE t (x BINARY(0), y BINARY(0));
--#
-- source: t/type_binary.test:235
INSERT INTO t VALUES ('', x);
--#
-- source: t/type_bit_innodb.test:9
select 0 + b'1';
--#
-- source: t/type_bit_innodb.test:10
select 0 + b'0';
--#
-- source: t/type_bit_innodb.test:11
select 0 + b'000001';
--#
-- source: t/type_bit_innodb.test:12
select 0 + b'000011';
--#
-- source: t/type_bit_innodb.test:13
select 0 + b'000101';
--#
-- source: t/type_bit_innodb.test:14
select 0 + b'000000';
--#
-- source: t/type_bit_innodb.test:15
select 0 + b'10000000';
--#
-- source: t/type_bit_innodb.test:16
select 0 + b'11111111';
--#
-- source: t/type_bit_innodb.test:17
select 0 + b'10000001';
--#
-- source: t/type_bit_innodb.test:18
select 0 + b'1000000000000000';
--#
-- source: t/type_bit_innodb.test:19
select 0 + b'1111111111111111';
--#
-- source: t/type_bit_innodb.test:20
select 0 + b'1000000000000001';
--#
-- source: t/type_bit_innodb.test:27
create table t1 (a bit(65)) engine=innodb;
--#
-- source: t/type_bit_innodb.test:30
create table t1 (a bit(0)) engine=innodb;
--#
-- source: t/type_bit_innodb.test:32
create table t1 (a bit(64)) engine=innodb;
--#
-- source: t/type_bit_innodb.test:33
insert into t1 values 
(b'1111111111111111111111111111111111111111111111111111111111111111'),
(b'1000000000000000000000000000000000000000000000000000000000000000'),
(b'0000000000000000000000000000000000000000000000000000000000000001'),
(b'1010101010101010101010101010101010101010101010101010101010101010'),
(b'0101010101010101010101010101010101010101010101010101010101010101');
--#
-- source: t/type_bit_innodb.test:42
create table t1 (a bit) engine=innodb;
--#
-- source: t/type_bit_innodb.test:43
insert ignore into t1 values (b'0'), (b'1'), (b'000'), (b'100'), (b'001');
--#
-- source: t/type_bit_innodb.test:50
create table t1 (a bit(2)) engine=innodb;
--#
-- source: t/type_bit_innodb.test:51
insert ignore into t1 values (b'00'), (b'01'), (b'10'), (b'100');
--#
-- source: t/type_bit_innodb.test:53
select a+0 from t1;
--#
-- source: t/type_bit_innodb.test:58
explain select a+0 from t1;
--#
-- source: t/type_bit_innodb.test:63
create table t1 (a bit(7), b bit(9), key(a, b)) engine=innodb;
--#
-- source: t/type_bit_innodb.test:78
explain select b+0 from t1;
--#
-- source: t/type_bit_innodb.test:80
select b+0 from t1;
--#
-- source: t/type_bit_innodb.test:81
explain select a+0, b+0 from t1;
--#
-- source: t/type_bit_innodb.test:83
select a+0, b+0 from t1;
--#
-- source: t/type_bit_innodb.test:84
explain select a+0, b+0 from t1 where a > 40 and b > 200 order by 1;
--#
-- source: t/type_bit_innodb.test:86
select a+0, b+0 from t1 where a > 40 and b > 200 order by 1;
--#
-- source: t/type_bit_innodb.test:87
explain select a+0, b+0 from t1 where a > 40 and a < 70 order by 2;
--#
-- source: t/type_bit_innodb.test:88
select a+0, b+0 from t1 where a > 40 and a < 70 order by 2;
--#
-- source: t/type_bit_innodb.test:89
select hex(min(a)) from t1;
--#
-- source: t/type_bit_innodb.test:90
select hex(min(b)) from t1;
--#
-- source: t/type_bit_innodb.test:91
select hex(min(a)), hex(max(a)), hex(min(b)), hex(max(b)) from t1;
--#
-- source: t/type_bit_innodb.test:94
create table t1 (a int not null, b bit, c bit(9), key(a, b, c)) engine=innodb;
--#
-- source: t/type_bit_innodb.test:95
insert into t1 values
(4, NULL, 1), (4, 0, 3), (2, 1, 4), (1, 1, 100), (4, 0, 23), (4, 0, 54),
(56, 0, 22), (4, 1, 100), (23, 0, 1), (4, 0, 34);
--#
-- source: t/type_bit_innodb.test:99
select a+0, b+0, c+0 from t1;
--#
-- source: t/type_bit_innodb.test:100
select hex(min(b)) from t1 where a = 4;
--#
-- source: t/type_bit_innodb.test:101
select hex(min(c)) from t1 where a = 4 and b = 0;
--#
-- source: t/type_bit_innodb.test:102
select hex(max(b)) from t1;
--#
-- source: t/type_bit_innodb.test:103
select a+0, b+0, c+0 from t1 where a = 4 and b = 0 limit 2;
--#
-- source: t/type_bit_innodb.test:104
select a+0, b+0, c+0 from t1 where a = 4 and b = 1;
--#
-- source: t/type_bit_innodb.test:105
select a+0, b+0, c+0 from t1 where a = 4 and b = 1 and c=100;
--#
-- source: t/type_bit_innodb.test:107
select b+0, a+0, c+0 from t1 order by b desc;
--#
-- source: t/type_bit_innodb.test:109
select c+0, a+0, b+0 from t1 order by c;
--#
-- source: t/type_bit_innodb.test:112
create table t1(a bit(2), b bit(2)) engine=innodb;
--#
-- source: t/type_bit_innodb.test:113
insert into t1 (a) values (0x01), (0x03), (0x02);
--#
-- source: t/type_bit_innodb.test:114
update t1 set b= concat(a);
--#
-- source: t/type_bit_innodb.test:120
create table t1 (a bit(7), key(a)) engine=innodb;
--#
-- source: t/type_bit_innodb.test:121
insert into t1 values (44), (57);
--#
-- source: t/type_bit_innodb.test:128
create table t1 (a bit(3), b bit(12)) engine=innodb;
--#
-- source: t/type_bit_innodb.test:129
insert into t1 values (7,(1<<12)-2), (0x01,0x01ff);
--#
-- source: t/type_bit_innodb.test:130
select hex(a),hex(b) from t1;
--#
-- source: t/type_bit_innodb.test:131
select hex(concat(a)),hex(concat(b)) from t1;
--#
-- source: t/type_bit_innodb.test:138
create table t1(a int, b bit not null) engine=innodb;
--#
-- source: t/type_bit_innodb.test:146
create table t1 (a bit, b bit(10)) engine=innodb;
--#
-- source: t/type_bit_innodb.test:157
create table t1 (a bit(7)) engine=innodb;
--#
-- source: t/type_bit_innodb.test:158
insert into t1 values (0x60);
--#
-- source: t/type_bit_innodb.test:171
CREATE TABLE t1 (a BIT(64));
--#
-- source: t/type_bit_innodb.test:172
INSERT INTO t1 VALUES
(b'1111111111111111111111111111111111111111111111111111111111111111');
--#
-- source: t/type_bit_innodb.test:175
SELECT HEX(a) FROM t1 WHERE a =
 b'1111111111111111111111111111111111111111111111111111111111111111';
--#
-- source: t/type_bit_innodb.test:185
CREATE TABLE t_double (a double not null);
--#
-- source: t/type_bit_innodb.test:186
INSERT INTO t_double (a) VALUES
(-20000000000000000000000000000.0001), (20000000000000000000000000000.0001);
--#
-- source: t/type_bit_innodb.test:189
CREATE TABLE t_bit (
  b bit(3)
);
--#
-- source: t/type_bit_innodb.test:192
INSERT IGNORE INTO t_bit (b) SELECT a from t_double;
--#
-- source: t/type_bit_innodb.test:193
SELECT HEX(b) FROM t_bit;
--#
-- source: t/type_bit_innodb.test:195
DROP TABLE t_double, t_bit;
--#
-- source: t/type_bit_myisam.test:29
create table t1 (a bit(65));
--#
-- source: t/type_bit_myisam.test:32
create table t1 (a bit(0));
--#
-- source: t/type_bit_myisam.test:34
create table t1 (a bit(64));
--#
-- source: t/type_bit_myisam.test:44
create table t1 (a bit);
--#
-- source: t/type_bit_myisam.test:45
insert into t1 values (b'0'), (b'1'), (b'000'), (b'100'), (b'001');
--#
-- source: t/type_bit_myisam.test:51
create table t1 (a bit(2));
--#
-- source: t/type_bit_myisam.test:52
insert into t1 values (b'00'), (b'01'), (b'10'), (b'100');
--#
-- source: t/type_bit_myisam.test:61
create table t1 (a bit(7), b bit(9), key(a, b));
--#
-- source: t/type_bit_myisam.test:88
create table t1 (a int not null, b bit, c bit(9), key(a, b, c));
--#
-- source: t/type_bit_myisam.test:106
create table t1(a bit(2), b bit(2));
--#
-- source: t/type_bit_myisam.test:115
create table t1 (a bit(7), key(a));
--#
-- source: t/type_bit_myisam.test:123
create table t1 (a bit(3), b bit(12));
--#
-- source: t/type_bit_myisam.test:133
create table t1(a int, b bit not null);
--#
-- source: t/type_bit_myisam.test:141
create table t1 (a bit(19), b bit(5));
--#
-- source: t/type_bit_myisam.test:142
insert into t1 values (1000, 10), (3, 8), (200, 6), (2303, 2), (12345, 4), (1, 0);
--#
-- source: t/type_bit_myisam.test:156
select a+0, b+0 from t2;
--#
-- source: t/type_bit_myisam.test:167
create table t1 (a int, b time, c tinyint, d bool, e char(10), f bit(1),
  g bit(1) NOT NULL default 1, h char(1) default 'a');
--#
-- source: t/type_bit_myisam.test:169
insert into t1 set a=1;
--#
-- source: t/type_bit_myisam.test:170
select hex(g), h from t1;
--#
-- source: t/type_bit_myisam.test:173
create table t1 (a int, b time, c tinyint, d bool, e char(10), f bit(1),
  g bit(1) NOT NULL default 1);
--#
-- source: t/type_bit_myisam.test:176
select hex(g) from t1;
--#
-- source: t/type_bit_myisam.test:179
create table t1 (a int, b time, c tinyint, d bool, e char(10), f bit(1),
  h char(1) default 'a') engine=myisam;
--#
-- source: t/type_bit_myisam.test:182
select h from t1;
--#
-- source: t/type_bit_myisam.test:189
create table t1 (a bit(8)) engine=heap;
--#
-- source: t/type_bit_myisam.test:190
insert ignore into t1 values ('1111100000');
--#
-- source: t/type_bit_myisam.test:198
create table t1 (a bit(7));
--#
-- source: t/type_bit_myisam.test:199
insert into t1 values (120), (0), (111);
--#
-- source: t/type_bit_myisam.test:200
select a+0 from t1 union select a+0 from t1;
--#
-- source: t/type_bit_myisam.test:201
select a+0 from t1 union select NULL;
--#
-- source: t/type_bit_myisam.test:202
select NULL union select a+0 from t1;
--#
-- source: t/type_bit_myisam.test:203
create table t2 select a from t1 union select a from t1;
--#
-- source: t/type_bit_myisam.test:204
select a+0 from t2;
--#
-- source: t/type_bit_myisam.test:212
create table t1 (id1 int(11), b1 bit(1));
--#
-- source: t/type_bit_myisam.test:213
create table t2 (id2 int(11), b2 bit(1));
--#
-- source: t/type_bit_myisam.test:214
insert into t1 values (1, 1), (2, 0), (3, 1);
--#
-- source: t/type_bit_myisam.test:215
insert into t2 values (2, 1), (3, 0), (4, 0);
--#
-- source: t/type_bit_myisam.test:228
create table t1(a bit(4));
--#
-- source: t/type_bit_myisam.test:229
insert into t1(a) values (1), (2), (5), (4), (3);
--#
-- source: t/type_bit_myisam.test:238
create table t1 (a1 int(11), b1 bit(2));
--#
-- source: t/type_bit_myisam.test:239
create table t2 (a2 int(11), b2 bit(2));
--#
-- source: t/type_bit_myisam.test:240
insert into t1 values (1, 1), (2, 0), (3, 1), (4, 2);
--#
-- source: t/type_bit_myisam.test:241
insert into t2 values (2, 1), (3, 0), (4, 1), (5, 2);
--#
-- source: t/type_bit_myisam.test:242
select a1, a2, b1+0, b2+0 from t1 join t2 on a1 = a2;
--#
-- source: t/type_bit_myisam.test:243
select a1, a2, b1+0, b2+0 from t1 join t2 on a1 = a2 order by a1;
--#
-- source: t/type_bit_myisam.test:245
select a1, a2, b1+0, b2+0 from t1 join t2 on b1 = b2;
--#
-- source: t/type_bit_myisam.test:248
select sum(a1), b1+0, b2+0 from t1 join t2 on b1 = b2 group by b1 order by 1;
--#
-- source: t/type_bit_myisam.test:249
select 1 from t1 join t2 on b1 = b2 group by b1 order by 1;
--#
-- source: t/type_bit_myisam.test:250
select b1+0,sum(b1), sum(b2) from t1 join t2 on b1 = b2 group by b1 order by 1;
--#
-- source: t/type_bit_myisam.test:266
create table bug15583(b BIT(8), n INT);
--#
-- source: t/type_bit_myisam.test:267
insert into bug15583 values(128, 128);
--#
-- source: t/type_bit_myisam.test:268
insert into bug15583 values(null, null);
--#
-- source: t/type_bit_myisam.test:269
insert into bug15583 values(0, 0);
--#
-- source: t/type_bit_myisam.test:270
insert into bug15583 values(255, 255);
--#
-- source: t/type_bit_myisam.test:271
select hex(b), bin(b), oct(b), hex(n), bin(n), oct(n) from bug15583;
--#
-- source: t/type_bit_myisam.test:272
select hex(b)=hex(n) as should_be_onetrue, bin(b)=bin(n) as should_be_onetrue, oct(b)=oct(n) as should_be_onetrue from bug15583;
--#
-- source: t/type_bit_myisam.test:273
select hex(b + 0), bin(b + 0), oct(b + 0), hex(n), bin(n), oct(n) from bug15583;
--#
-- source: t/type_bit_myisam.test:274
select conv(b, 10, 2), conv(b + 0, 10, 2) from bug15583;
--#
-- source: t/type_bit_myisam.test:275
drop table bug15583;
--#
-- source: t/type_bit_myisam.test:281
create table t1(a bit(1), b smallint unsigned);
--#
-- source: t/type_bit_myisam.test:282
insert ignore into t1 (b, a) values ('2', '1');
--#
-- source: t/type_bit_myisam.test:283
select hex(a), b from t1;
--#
-- source: t/type_bit_myisam.test:290
create table t1(bit_field bit(8), int_field int, key a(bit_field));
--#
-- source: t/type_bit_myisam.test:291
insert into t1 values (49,2);
--#
-- source: t/type_bit_myisam.test:301
CREATE TABLE t1 (b BIT(2), a VARCHAR(5));
--#
-- source: t/type_bit_myisam.test:302
INSERT INTO t1 (b, a) VALUES (1, "x"), (3, "zz"), (0, "y"), (3, "z");
--#
-- source: t/type_bit_myisam.test:303
SELECT b+0, COUNT(DISTINCT a) FROM t1 GROUP BY b;
--#
-- source: t/type_bit_myisam.test:306
CREATE TABLE t1 (a CHAR(5), b BIT(2));
--#
-- source: t/type_bit_myisam.test:311
CREATE TABLE t1 (a INT, b BIT(2));
--#
-- source: t/type_bit_myisam.test:312
INSERT INTO t1 (b, a) VALUES (1, 1), (3, 2), (0, 3), (3, 4);
--#
-- source: t/type_bit_myisam.test:319
CREATE TABLE t1 (b BIT);
--#
-- source: t/type_bit_myisam.test:320
INSERT INTO t1 (b) VALUES (1), (0);
--#
-- source: t/type_bit_myisam.test:323
SELECT DISTINCT b FROM t1;
--#
-- source: t/type_bit_myisam.test:325
SELECT b FROM t1 GROUP BY b;
--#
-- source: t/type_bit_myisam.test:332
CREATE TABLE t1 (a int, b bit(2));
--#
-- source: t/type_bit_myisam.test:333
INSERT INTO t1 VALUES (3, 2), (2, 3), (2, 0), (3, 2), (3, 1);
--#
-- source: t/type_bit_myisam.test:334
SELECT COUNT(DISTINCT b) FROM t1 GROUP BY a;
--#
-- source: t/type_bit_myisam.test:337
create table t2 (a int, b bit(2), c char(10));
--#
-- source: t/type_bit_myisam.test:338
INSERT INTO t2 VALUES (3, 2, 'two'), (2, 3, 'three'), (2, 0, 'zero'),
                      (3, 2, 'two'), (3, 1, 'one');
--#
-- source: t/type_bit_myisam.test:340
SELECT COUNT(DISTINCT b,c) FROM t2 GROUP BY a;
--#
-- source: t/type_bit_myisam.test:347
CREATE TABLE t1(a BIT(13), KEY(a));
--#
-- source: t/type_bit_myisam.test:349
INSERT IGNORE INTO t1(a) VALUES (65535),(65525),(65535),(65535),(65535),
                                (65535),(65535),(65535),(65535),(65535),
                                (65535),(65525),(65535),(65535),(65535),
                                (65535),(65535),(65535),(65535),(65535);
--#
-- source: t/type_bit_myisam.test:355
EXPLAIN SELECT 1 FROM t1 GROUP BY a;
--#
-- source: t/type_bit_myisam.test:356
SELECT 1 FROM t1 GROUP BY a;
--#
-- source: t/type_bit_myisam.test:364
CREATE TABLE t1 (b BIT NOT NULL, i2 INTEGER NOT NULL, s VARCHAR(255) NOT NULL);
--#
-- source: t/type_bit_myisam.test:365
INSERT INTO t1 VALUES(0x01,100,''), (0x00,300,''), (0x01,200,''), (0x00,100,'');
--#
-- source: t/type_bit_myisam.test:366
SELECT HEX(b), i2 FROM t1 WHERE (i2>=100 AND i2<201) AND b=TRUE;
--#
-- source: t/type_bit_myisam.test:368
CREATE TABLE t2 (b1 BIT NOT NULL, b2 BIT NOT NULL, i2 INTEGER NOT NULL,
                 s VARCHAR(255) NOT NULL);
--#
-- source: t/type_bit_myisam.test:370
INSERT INTO t2 VALUES (0x01,0x00,100,''), (0x00,0x01,300,''),
                      (0x01,0x00,200,''), (0x00,0x01,100,'');
--#
-- source: t/type_bit_myisam.test:372
SELECT HEX(b1), i2 FROM t2 WHERE (i2>=100 AND i2<201) AND b1=TRUE;
--#
-- source: t/type_bit_myisam.test:373
SELECT HEX(b2), i2 FROM t2 WHERE (i2>=100 AND i2<201) AND b2=FALSE;
--#
-- source: t/type_bit_myisam.test:374
SELECT HEX(b1), HEX(b2), i2 FROM t2
       WHERE (i2>=100 AND i2<201) AND b1=TRUE AND b2=FALSE;
--#
-- source: t/type_bit_myisam.test:382
CREATE TABLE IF NOT EXISTS t1 (
f1 bit(2) NOT NULL default b'10',
f2 bit(14) NOT NULL default b'11110000111100'
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_general_ci;
--#
-- source: t/type_bit_myisam.test:391
INSERT INTO t1 VALUES (b'', b'');
--#
-- source: t/type_bit_myisam.test:393
SELECT HEX(f1), HEX(f2) FROM t1;
--#
-- source: t/type_bit_myisam.test:398
CREATE TABLE IF NOT EXISTS t1 (
f1 bit(2) NOT NULL default b''
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_general_ci;
--#
-- source: t/type_bit_myisam.test:406
create table t1bit7 (a1 bit(7) not null) engine=MyISAM;
--#
-- source: t/type_bit_myisam.test:407
create table t2bit7 (b1 bit(7)) engine=MyISAM;
--#
-- source: t/type_bit_myisam.test:409
insert into t1bit7 values (b'1100000');
--#
-- source: t/type_bit_myisam.test:410
insert into t1bit7 values (b'1100001');
--#
-- source: t/type_bit_myisam.test:411
insert into t1bit7 values (b'1100010');
--#
-- source: t/type_bit_myisam.test:412
insert into t2bit7 values (b'1100001');
--#
-- source: t/type_bit_myisam.test:413
insert into t2bit7 values (b'1100010');
--#
-- source: t/type_bit_myisam.test:414
insert into t2bit7 values (b'1100110');
--#
-- source: t/type_bit_myisam.test:416
select bin(a1) from t1bit7, t2bit7 where t1bit7.a1=t2bit7.b1;
--#
-- source: t/type_bit_myisam.test:417
drop table t1bit7, t2bit7;
--#
-- source: t/type_bit_myisam.test:419
create table t1bit7 (a1 bit(15) not null) engine=MyISAM;
--#
-- source: t/type_bit_myisam.test:420
create table t2bit7 (b1 bit(15)) engine=MyISAM;
--#
-- source: t/type_bit_myisam.test:422
insert into t1bit7 values (b'110000011111111');
--#
-- source: t/type_bit_myisam.test:423
insert into t1bit7 values (b'110000111111111');
--#
-- source: t/type_bit_myisam.test:424
insert into t1bit7 values (b'110001011111111');
--#
-- source: t/type_bit_myisam.test:425
insert into t2bit7 values (b'110000111111111');
--#
-- source: t/type_bit_myisam.test:426
insert into t2bit7 values (b'110001011111111');
--#
-- source: t/type_bit_myisam.test:427
insert into t2bit7 values (b'110011011111111');
--#
-- source: t/type_bit_myisam.test:437
CREATE TABLE t1 (a BIT(7), b BIT(9), KEY(a, b));
--#
-- source: t/type_bit_myisam.test:438
INSERT INTO t1 VALUES(0, 0), (5, 3), (5, 6), (6, 4), (7, 0);
--#
-- source: t/type_bit_myisam.test:439
EXPLAIN SELECT a+0, b+0 FROM t1 WHERE a > 4 and b < 7 ORDER BY 2;
--#
-- source: t/type_bit_myisam.test:448
create table t1(a bit(7));
--#
-- source: t/type_bit_myisam.test:449
insert into t1 values(0x40);
--#
-- source: t/type_bit_myisam.test:452
insert into t1 values(0x80);
--#
-- source: t/type_bit_myisam.test:454
create index a on t1(a);
--#
-- source: t/type_bit_myisam.test:455
insert into t1 values(0x81);
--#
-- source: t/type_bit_myisam.test:463
CREATE TABLE t1(a INT, b BIT(7) NOT NULL);
--#
-- source: t/type_bit_myisam.test:464
INSERT INTO t1 VALUES (NULL, 0),(NULL, 0);
--#
-- source: t/type_bit_myisam.test:465
SELECT SUM(a) FROM t1 GROUP BY b, a;
--#
-- source: t/type_bit_myisam.test:468
CREATE TABLE t1(a INT, b BIT(7) NOT NULL, c BIT(8) NOT NULL);
--#
-- source: t/type_bit_myisam.test:469
INSERT INTO t1 VALUES (NULL, 0, 0),(NULL, 0, 0);
--#
-- source: t/type_bit_myisam.test:470
SELECT SUM(a) FROM t1 GROUP BY c, b, a;
--#
-- source: t/type_bit_myisam.test:479
CREATE TABLE IF NOT EXISTS t1 (
f1 bit(2) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_general_ci;
--#
-- source: t/type_bit_myisam.test:482
INSERT INTO t1 VALUES (b'');
--#
-- source: t/type_bit_myisam.test:483
SELECT bin(f1) FROM t1;
--#
-- source: t/type_bit_myisam.test:492
CREATE TABLE t1(a POINT) ENGINE=InnoDB;
--#
-- source: t/type_bit_myisam.test:506
select bin(0b11111111), oct(0b11111111), hex(0b11111111),
       bin(0xFF), oct(0xFF), hex(0xFF);
--#
-- source: t/type_bit_myisam.test:516
CREATE TABLE t1(a INT, b BIT(19));
--#
-- source: t/type_bit_myisam.test:519
INSERT INTO t1 values
  (10, 0x40002), (10, 0x50002), (11, 0x40002), (11, 0x50002),
  (10, NULL), (11, NULL),
  (10, 0), (11, 0), (10, 1), (11, 1);
--#
-- source: t/type_bit_myisam.test:524
INSERT INTO t1 VALUES
  (10, 0x4fff2), (10, 0x4fef2),
  (10, 0x7fff2), (10, 0x6fef2),
  (11, 0x4fff2), (11, 0x4fef2),
  (11, 0x7fff2), (11, 0x6fef2);
--#
-- source: t/type_bit_myisam.test:534
SELECT SQL_SMALL_RESULT DISTINCT b FROM t1 WHERE b <= 1 AND b > 0;
--#
-- source: t/type_bit_myisam.test:536
SELECT SQL_SMALL_RESULT b FROM t1 WHERE b <= 1 AND b > 0 GROUP BY b ORDER BY b;
--#
-- source: t/type_bit_myisam.test:539
INSERT INTO t2(b) SELECT SQL_SMALL_RESULT DISTINCT b FROM t1;
--#
-- source: t/type_bit_myisam.test:540
INSERT INTO t3(b) SELECT SQL_SMALL_RESULT b FROM t1 GROUP BY b ORDER BY b;
--#
-- source: t/type_bit_myisam.test:541
SELECT hex(b) FROM t2 ORDER BY 1;
--#
-- source: t/type_bit_myisam.test:543
SELECT * FROM t2 EXCEPT SELECT * FROM t3;
--#
-- source: t/type_bit_myisam.test:544
SELECT * FROM t3 EXCEPT SELECT * FROM t2;
--#
-- source: t/type_bit_myisam.test:547
INSERT INTO t2 SELECT SQL_SMALL_RESULT DISTINCT * FROM t1;
--#
-- source: t/type_bit_myisam.test:548
SELECT a, hex(b) FROM t2 ORDER BY 1,2;
--#
-- source: t/type_blob.test:15
CREATE TABLE t1 (a blob, b text, c blob(250), d text(70000), e text(70000000));
--#
-- source: t/type_blob.test:18
CREATE TABLE t2 (a char(255), b varbinary(70000), c varchar(70000000));
--#
-- source: t/type_blob.test:19
CREATE TABLE t4 (c varchar(65530) character set utf8mb3 not null);
--#
-- source: t/type_blob.test:31
CREATE TABLE t1 (a char(257) default "hello");
--#
-- source: t/type_blob.test:33
CREATE TABLE t2 (a char(256));
--#
-- source: t/type_blob.test:35
CREATE TABLE t1 (a varchar(70000) default "hello");
--#
-- source: t/type_blob.test:37
CREATE TABLE t2 (a blob default "hello");
--#
-- source: t/type_blob.test:49
insert into t1 values (null,"a","A");
--#
-- source: t/type_blob.test:50
insert into t1 values (null,"bbb","BBB");
--#
-- source: t/type_blob.test:51
insert into t1 values (null,"ccc","CCC");
--#
-- source: t/type_blob.test:62
create table t1 (a text);
--#
-- source: t/type_blob.test:63
insert into t1 values ('where');
--#
-- source: t/type_blob.test:64
update t1 set a='Where';
--#
-- source: t/type_blob.test:71
create table t1 (t text,c char(10),b blob, d varbinary(10));
--#
-- source: t/type_blob.test:72
insert into t1 values (NULL,NULL,NULL,NULL);
--#
-- source: t/type_blob.test:73
insert into t1 values ("","","","");
--#
-- source: t/type_blob.test:74
insert into t1 values ("hello","hello","hello","hello");
--#
-- source: t/type_blob.test:75
insert into t1 values ("HELLO","HELLO","HELLO","HELLO");
--#
-- source: t/type_blob.test:76
insert into t1 values ("HELLO MY","HELLO MY","HELLO MY","HELLO MY");
--#
-- source: t/type_blob.test:77
insert into t1 values ("a","a","a","a");
--#
-- source: t/type_blob.test:78
insert into t1 values (1,1,1,1);
--#
-- source: t/type_blob.test:80
update t1 set c="",b=null where c="1";
--#
-- source: t/type_blob.test:88
select t from t1 where t like "hello";
--#
-- source: t/type_blob.test:89
select c from t1 where c like "hello";
--#
-- source: t/type_blob.test:90
select b from t1 where b like "hello";
--#
-- source: t/type_blob.test:91
select d from t1 where d like "hello";
--#
-- source: t/type_blob.test:92
select c from t1 having c like "hello";
--#
-- source: t/type_blob.test:93
select d from t1 having d like "hello";
--#
-- source: t/type_blob.test:94
select t from t1 where t like "%HELLO%";
--#
-- source: t/type_blob.test:95
select c from t1 where c like "%HELLO%";
--#
-- source: t/type_blob.test:96
select b from t1 where b like "%HELLO%";
--#
-- source: t/type_blob.test:97
select d from t1 where d like "%HELLO%";
--#
-- source: t/type_blob.test:98
select c from t1 having c like "%HELLO%";
--#
-- source: t/type_blob.test:99
select d from t1 having d like "%HELLO%";
--#
-- source: t/type_blob.test:100
select d from t1 having d like "%HE%LLO%";
--#
-- source: t/type_blob.test:101
select t from t1 order by t;
--#
-- source: t/type_blob.test:102
select c from t1 order by c;
--#
-- source: t/type_blob.test:103
select b from t1 order by b;
--#
-- source: t/type_blob.test:104
select d from t1 order by d;
--#
-- source: t/type_blob.test:108
select distinct b from t1;
--#
-- source: t/type_blob.test:109
select distinct t from t1 order by t;
--#
-- source: t/type_blob.test:110
select distinct b from t1 order by b;
--#
-- source: t/type_blob.test:112
select t from t1 group by t;
--#
-- source: t/type_blob.test:114
select b from t1 group by b;
--#
-- source: t/type_blob.test:123
select distinct c from t1;
--#
-- source: t/type_blob.test:125
select distinct d from t1;
--#
-- source: t/type_blob.test:126
select distinct c from t1 order by c;
--#
-- source: t/type_blob.test:127
select distinct d from t1 order by d;
--#
-- source: t/type_blob.test:128
select c from t1 group by c;
--#
-- source: t/type_blob.test:129
select d from t1 group by d;
--#
-- source: t/type_blob.test:132
select distinct * from t1;
--#
-- source: t/type_blob.test:134
select t,count(*) from t1 group by t;
--#
-- source: t/type_blob.test:136
select b,count(*) from t1 group by b;
--#
-- source: t/type_blob.test:138
select c,count(*) from t1 group by c;
--#
-- source: t/type_blob.test:140
select d,count(*) from t1 group by d;
--#
-- source: t/type_blob.test:147
CREATE TABLE t1 (
  t1_id bigint(21) NOT NULL auto_increment,
  _field_72 varchar(128) DEFAULT '' NOT NULL,
  _field_95 varchar(32),
  _field_115 tinyint(4) DEFAULT '0' NOT NULL,
  _field_122 tinyint(4) DEFAULT '0' NOT NULL,
  _field_126 tinyint(4),
  _field_134 tinyint(4),
  PRIMARY KEY (t1_id),
  UNIQUE _field_72 (_field_72),
  KEY _field_115 (_field_115),
  KEY _field_122 (_field_122)
);
--#
-- source: t/type_blob.test:162
INSERT INTO t1 VALUES (1,'admin','21232f297a57a5a743894a0e4a801fc3',0,1,NULL,NULL);
--#
-- source: t/type_blob.test:163
INSERT INTO t1 VALUES (2,'hroberts','7415275a8c95952901e42b13a6b78566',0,1,NULL,NULL);
--#
-- source: t/type_blob.test:164
INSERT INTO t1 VALUES (3,'guest','d41d8cd98f00b204e9800998ecf8427e',1,0,NULL,NULL);
--#
-- source: t/type_blob.test:167
CREATE TABLE t2 (
  seq_0_id bigint(21) DEFAULT '0' NOT NULL,
  seq_1_id bigint(21) DEFAULT '0' NOT NULL,
  PRIMARY KEY (seq_0_id,seq_1_id)
);
--#
-- source: t/type_blob.test:175
INSERT INTO t2 VALUES (2,1);
--#
-- source: t/type_blob.test:176
INSERT INTO t2 VALUES (2,2);
--#
-- source: t/type_blob.test:178
CREATE TABLE t3 (
  t3_id bigint(21) NOT NULL auto_increment,
  _field_131 varchar(128),
  _field_133 tinyint(4) DEFAULT '0' NOT NULL,
  _field_135 datetime DEFAULT '0000-00-00 00:00:00' NOT NULL,
  _field_137 tinyint(4),
  _field_139 datetime DEFAULT '0000-00-00 00:00:00' NOT NULL,
  _field_140 blob,
  _field_142 tinyint(4) DEFAULT '0' NOT NULL,
  _field_145 tinyint(4) DEFAULT '0' NOT NULL,
  _field_148 tinyint(4) DEFAULT '0' NOT NULL,
  PRIMARY KEY (t3_id),
  KEY _field_133 (_field_133),
  KEY _field_135 (_field_135),
  KEY _field_139 (_field_139),
  KEY _field_142 (_field_142),
  KEY _field_145 (_field_145),
  KEY _field_148 (_field_148)
);
--#
-- source: t/type_blob.test:199
INSERT INTO t3 VALUES (1,'test job 1',0,'0000-00-00 00:00:00',0,'1999-02-25 22:43:32','test\r\njob\r\n1',0,0,0);
--#
-- source: t/type_blob.test:200
INSERT INTO t3 VALUES (2,'test job 2',0,'0000-00-00 00:00:00',0,'1999-02-26 21:08:04','',0,0,0);
--#
-- source: t/type_blob.test:203
CREATE TABLE t4 (
  seq_0_id bigint(21) DEFAULT '0' NOT NULL,
  seq_1_id bigint(21) DEFAULT '0' NOT NULL,
  PRIMARY KEY (seq_0_id,seq_1_id)
);
--#
-- source: t/type_blob.test:210
INSERT INTO t4 VALUES (1,1);
--#
-- source: t/type_blob.test:211
INSERT INTO t4 VALUES (2,1);
--#
-- source: t/type_blob.test:213
CREATE TABLE t5 (
  t5_id bigint(21) NOT NULL auto_increment,
  _field_149 tinyint(4),
  _field_156 varchar(128) DEFAULT '' NOT NULL,
  _field_157 varchar(128) DEFAULT '' NOT NULL,
  _field_158 varchar(128) DEFAULT '' NOT NULL,
  _field_159 varchar(128) DEFAULT '' NOT NULL,
  _field_160 varchar(128) DEFAULT '' NOT NULL,
  _field_161 varchar(128) DEFAULT '' NOT NULL,
  PRIMARY KEY (t5_id),
  KEY _field_156 (_field_156),
  KEY _field_157 (_field_157),
  KEY _field_158 (_field_158),
  KEY _field_159 (_field_159),
  KEY _field_160 (_field_160),
  KEY _field_161 (_field_161)
);
--#
-- source: t/type_blob.test:232
INSERT INTO t5 VALUES (1,0,'tomato','','','','','');
--#
-- source: t/type_blob.test:233
INSERT INTO t5 VALUES (2,0,'cilantro','','','','','');
--#
-- source: t/type_blob.test:235
CREATE TABLE t6 (
  seq_0_id bigint(21) DEFAULT '0' NOT NULL,
  seq_1_id bigint(21) DEFAULT '0' NOT NULL,
  PRIMARY KEY (seq_0_id,seq_1_id)
);
--#
-- source: t/type_blob.test:241
INSERT INTO t6 VALUES (1,1);
--#
-- source: t/type_blob.test:242
INSERT INTO t6 VALUES (1,2);
--#
-- source: t/type_blob.test:243
INSERT INTO t6 VALUES (2,2);
--#
-- source: t/type_blob.test:245
CREATE TABLE t7 (
  t7_id bigint(21) NOT NULL auto_increment,
  _field_143 tinyint(4),
  _field_165 varchar(32),
  _field_166 smallint(6) DEFAULT '0' NOT NULL,
  PRIMARY KEY (t7_id),
  KEY _field_166 (_field_166)
);
--#
-- source: t/type_blob.test:255
INSERT INTO t7 VALUES (1,0,'High',1);
--#
-- source: t/type_blob.test:256
INSERT INTO t7 VALUES (2,0,'Medium',2);
--#
-- source: t/type_blob.test:257
INSERT INTO t7 VALUES (3,0,'Low',3);
--#
-- source: t/type_blob.test:260
select replace(t3._field_140, "\r","^M"),t3_id,min(t3._field_131), min(t3._field_135), min(t3._field_139), min(t3._field_137), min(link_alias_142._field_165), min(link_alias_133._field_72), min(t3._field_145), min(link_alias_148._field_156), replace(min(t3._field_140), "\r","^M"),t3.t3_id from t3 left join t4 on t4.seq_0_id = t3.t3_id left join t7 link_alias_142 on t4.seq_1_id = link_alias_142.t7_id left join t6 on t6.seq_0_id = t3.t3_id left join t1 link_alias_133 on t6.seq_1_id = link_alias_133.t1_id left join t2 on t2.seq_0_id = t3.t3_id left join t5 link_alias_148 on t2.seq_1_id = link_alias_148.t5_id where t3.t3_id in (1) group by t3.t3_id order by link_alias_142._field_166, _field_139, link_alias_133._field_72, _field_135, link_alias_148._field_156;
--#
-- source: t/type_blob.test:270
insert into t1 values ("empty"),("");
--#
-- source: t/type_blob.test:271
select a,reverse(a) from t1;
--#
-- source: t/type_blob.test:278
create table t1 (a blob, key (a(10)));
--#
-- source: t/type_blob.test:279
insert into t1 values ("bye"),("hello"),("hello"),("hello word");
--#
-- source: t/type_blob.test:280
select * from t1 where a like "hello%";
--#
-- source: t/type_blob.test:287
CREATE TABLE t1 (
       f1 int(11) DEFAULT '0' NOT NULL,
       f2 varchar(16) DEFAULT '' NOT NULL,
       f5 text,
       KEY index_name (f1,f2,f5(16))
    );
--#
-- source: t/type_blob.test:293
INSERT INTO t1 VALUES (0,'traktor','1111111111111');
--#
-- source: t/type_blob.test:294
INSERT INTO t1 VALUES (1,'traktor','1111111111111111111111111');
--#
-- source: t/type_blob.test:295
select count(*) from t1 where f2='traktor';
--#
-- source: t/type_blob.test:302
create table t1 (foobar tinyblob not null, boggle smallint not null, key (foobar(32), boggle));
--#
-- source: t/type_blob.test:303
insert into t1 values ('fish', 10),('bear', 20);
--#
-- source: t/type_blob.test:304
select foobar, boggle from t1 where foobar = 'fish';
--#
-- source: t/type_blob.test:305
select foobar, boggle from t1 where foobar = 'fish' and boggle = 10;
--#
-- source: t/type_blob.test:312
create table t1 (id integer auto_increment unique,imagem LONGBLOB not null default '');
--#
-- source: t/type_blob.test:313
insert into t1 (id) values (1);
--#
-- source: t/type_blob.test:316
charset(load_file('../../std_data/words.dat')),
  collation(load_file('../../std_data/words.dat')),
  coercibility(load_file('../../std_data/words.dat'));
--#
-- source: t/type_blob.test:321
charset(load_file('$MYSQLTEST_VARDIR/std_data/words.dat')),
  collation(load_file('$MYSQLTEST_VARDIR/std_data/words.dat')),
  coercibility(load_file('$MYSQLTEST_VARDIR/std_data/words.dat'));
--#
-- source: t/type_blob.test:326
select if(imagem is null, "ERROR", "OK"),length(imagem) from t1 where id = 1;
--#
-- source: t/type_blob.test:338
create table t1 (id integer primary key auto_increment, txt text not null, unique index txt_index (txt (20))) charset latin1;
--#
-- source: t/type_blob.test:340
insert into t1 (txt) values ('Chevy'), ('Chevy ');
--#
-- source: t/type_blob.test:342
insert into t1 (txt) values ('Chevy'), ('CHEVY');
--#
-- source: t/type_blob.test:344
insert into t1 (txt) values ('Chevy ');
--#
-- source: t/type_blob.test:345
select * from t1 where txt='Chevy';
--#
-- source: t/type_blob.test:346
select * from t1 where txt='Chevy ';
--#
-- source: t/type_blob.test:347
select * from t1 where txt='Chevy ' or txt='Chevy';
--#
-- source: t/type_blob.test:348
select * from t1 where txt='Chevy' or txt='Chevy ';
--#
-- source: t/type_blob.test:349
select * from t1 where id='1' or id='2';
--#
-- source: t/type_blob.test:350
insert into t1 (txt) values('Ford');
--#
-- source: t/type_blob.test:351
select * from t1 where txt='Chevy' or txt='Chevy ' or txt='Ford';
--#
-- source: t/type_blob.test:353
select * from t1 where txt='Chevy' or txt='Chevy ' or txt=' Chevy';
--#
-- source: t/type_blob.test:354
select * from t1 where txt in ('Chevy ','Chevy');
--#
-- source: t/type_blob.test:355
select * from t1 where txt in ('Chevy');
--#
-- source: t/type_blob.test:356
select * from t1 where txt between 'Chevy' and 'Chevy';
--#
-- source: t/type_blob.test:357
select * from t1 where txt between 'Chevy' and 'Chevy' or txt='Chevy ';
--#
-- source: t/type_blob.test:358
select * from t1 where txt between 'Chevy' and 'Chevy ';
--#
-- source: t/type_blob.test:359
select * from t1 where txt < 'Chevy ';
--#
-- source: t/type_blob.test:360
select * from t1 where txt <= 'Chevy';
--#
-- source: t/type_blob.test:361
select * from t1 where txt > 'Chevy';
--#
-- source: t/type_blob.test:362
select * from t1 where txt >= 'Chevy';
--#
-- source: t/type_blob.test:365
create table t1 (id integer primary key auto_increment, txt text, index txt_index (txt (20))) charset latin1;
--#
-- source: t/type_blob.test:366
insert into t1 (txt) values ('Chevy'), ('Chevy '), (NULL);
--#
-- source: t/type_blob.test:368
select * from t1 where txt='Chevy' or txt is NULL;
--#
-- source: t/type_blob.test:370
explain select * from t1 where txt='Chevy' or txt is NULL;
--#
-- source: t/type_blob.test:385
select * from t1 where txt < 'Chevy ' or txt is NULL;
--#
-- source: t/type_blob.test:394
explain select * from t1 where txt='Chevy' or txt is NULL order by txt;
--#
-- source: t/type_blob.test:395
select * from t1 where txt='Chevy' or txt is NULL order by txt;
--#
-- source: t/type_blob.test:398
CREATE TABLE t1 ( i int(11) NOT NULL default '0',    c text NOT NULL, d varchar(1) NOT NULL DEFAULT ' ', PRIMARY KEY  (i), KEY (c(1),d));
--#
-- source: t/type_blob.test:399
INSERT t1 (i, c) VALUES (1,''),(2,''),(3,'asdfh'),(4,'');
--#
-- source: t/type_blob.test:400
select max(i) from t1 where c = '';
--#
-- source: t/type_blob.test:408
create table t1 (a int, b int, c tinyblob, d int, e int);
--#
-- source: t/type_blob.test:418
CREATE table t1 (a blob);
--#
-- source: t/type_blob.test:419
insert into t1 values ('b'),('a\0'),('a'),('a '),('aa'),(NULL);
--#
-- source: t/type_blob.test:421
select hex(concat(a,'\0')) as b from t1 order by concat(a,'\0');
--#
-- source: t/type_blob.test:436
create table t1 (a text default '');
--#
-- source: t/type_blob.test:451
INSERT INTO t (c) VALUES (REPEAT('1',65537));
--#
-- source: t/type_blob.test:452
INSERT INTO t (c) VALUES (REPEAT('2',65536));
--#
-- source: t/type_blob.test:453
INSERT INTO t (c) VALUES (REPEAT('3',65535));
--#
-- source: t/type_blob.test:454
SELECT LENGTH(c), CHAR_LENGTH(c) FROM t;
--#
-- source: t/type_blob.test:469
drop table if exists b15776;
--#
-- source: t/type_blob.test:471
create table b15776 (data blob(2147483647));
--#
-- source: t/type_blob.test:472
drop table b15776;
--#
-- source: t/type_blob.test:475
create table b15776 (data blob(2147483648));
--#
-- source: t/type_blob.test:477
create table b15776 (data blob(4294967294));
--#
-- source: t/type_blob.test:479
create table b15776 (data blob(4294967295));
--#
-- source: t/type_blob.test:482
create table b15776 (data blob(4294967296));
--#
-- source: t/type_blob.test:484
CREATE TABLE b15776 (a blob(2147483647), b blob(2147483648), c blob(4294967295), a1 text(2147483647), b1 text(2147483648), c1 text(4294967295) );
--#
-- source: t/type_blob.test:489
CREATE TABLE b15776 (a blob(4294967296));
--#
-- source: t/type_blob.test:491
CREATE TABLE b15776 (a text(4294967296));
--#
-- source: t/type_blob.test:503
CREATE TABLE b15776 (a int(0));
--#
-- source: t/type_blob.test:504
INSERT INTO b15776 values (NULL), (1), (42), (654);
--#
-- source: t/type_blob.test:505
SELECT * from b15776 ORDER BY a;
--#
-- source: t/type_blob.test:506
DROP TABLE b15776;
--#
-- source: t/type_blob.test:509
CREATE TABLE b15776 (a int(255));
--#
-- source: t/type_blob.test:512
CREATE TABLE b15776 (a int(256));
--#
-- source: t/type_blob.test:519
CREATE TABLE b15776 (a char(2147483647));
--#
-- source: t/type_blob.test:521
CREATE TABLE b15776 (a char(2147483648));
--#
-- source: t/type_blob.test:523
CREATE TABLE b15776 (a char(4294967295));
--#
-- source: t/type_blob.test:526
CREATE TABLE b15776 (a char(4294967296));
--#
-- source: t/type_blob.test:532
CREATE TABLE b15776 (a year(4294967295));
--#
-- source: t/type_blob.test:533
CREATE TABLE b15776 (a year(4));
--#
-- source: t/type_blob.test:534
INSERT INTO b15776 VALUES (42);
--#
-- source: t/type_blob.test:535
SELECT * FROM b15776;
--#
-- source: t/type_blob.test:538
CREATE TABLE b15776 (a year(4294967296));
--#
-- source: t/type_blob.test:540
CREATE TABLE b15776 (a year(0));
--#
-- source: t/type_blob.test:556
CREATE TABLE b15776 select cast(null as char(4294967295));
--#
-- source: t/type_blob.test:559
CREATE TABLE b15776 select cast(null as nchar(4294967295));
--#
-- source: t/type_blob.test:561
CREATE TABLE b15776 select cast(null as binary(4294967295));
--#
-- source: t/type_blob.test:566
explain select cast(1 as char(4294967295));
--#
-- source: t/type_blob.test:568
explain select cast(1 as nchar(4294967295));
--#
-- source: t/type_blob.test:569
explain select cast(1 as binary(4294967295));
--#
-- source: t/type_blob.test:572
explain select cast(1 as char(4294967296));
--#
-- source: t/type_blob.test:574
explain select cast(1 as nchar(4294967296));
--#
-- source: t/type_blob.test:576
explain select cast(1 as binary(4294967296));
--#
-- source: t/type_blob.test:580
explain select cast(1 as decimal(64, 30));
--#
-- source: t/type_blob.test:587
explain select cast(1 as decimal(64, 999999999999999999999999999999));
--#
-- source: t/type_blob.test:589
explain select cast(1 as decimal(4294967296));
--#
-- source: t/type_blob.test:594
explain select convert(1, char(4294967295));
--#
-- source: t/type_blob.test:596
explain select convert(1, char(4294967296));
--#
-- source: t/type_blob.test:600
explain select convert(1, nchar(4294967295));
--#
-- source: t/type_blob.test:602
explain select convert(1, nchar(4294967296));
--#
-- source: t/type_blob.test:605
explain select convert(1, binary(4294967295));
--#
-- source: t/type_blob.test:607
explain select convert(1, binary(4294967296));
--#
-- source: t/type_blob.test:617
CREATE TABLE t1(id INT NOT NULL);
--#
-- source: t/type_blob.test:618
CREATE TABLE t2(id INT NOT NULL, c TEXT NOT NULL);
--#
-- source: t/type_blob.test:621
INSERT INTO t2 VALUES (1, '');
--#
-- source: t/type_blob.test:623
UPDATE t2 SET c = REPEAT('1', 70000);
--#
-- source: t/type_blob.test:624
SELECT LENGTH(c) FROM t2;
--#
-- source: t/type_blob.test:626
UPDATE t1 LEFT JOIN t2 USING(id) SET t2.c = REPEAT('1', 70000) WHERE t1.id = 1;
--#
-- source: t/type_blob.test:636
CREATE TABLE t1(a CHAR(1));
--#
-- source: t/type_blob.test:637
INSERT INTO t1 VALUES ('0'), ('0');
--#
-- source: t/type_blob.test:639
SELECT COUNT(*) FROM t1 GROUP BY f1(), a;
--#
-- source: t/type_blob.test:650
CREATE TABLE tab(c1 int NOT NULL PRIMARY KEY,c2 POINT NOT NULL,
                 c3 LINESTRING NOT NULL,c4 POLYGON NOT NULL,
                 c5 GEOMETRY NOT NULL);
--#
-- source: t/type_blob.test:654
INSERT INTO tab(c1,c2,c3,c4,c5)
VALUES(1,ST_GeomFromText('POINT(10 10)'),
       ST_GeomFromText('LINESTRING(5 5,20 20,30 30)'),
       ST_GeomFromText('POLYGON((30 30,40 40,50 50,30 50,30 40,30 30))'),
       ST_GeomFromText('POLYGON((30 30,40 40,50 50,30 50,30 40,30 30))'));
--#
-- source: t/type_blob.test:660
INSERT INTO tab(c1,c2,c3,c4,c5)
VALUES(2,ST_GeomFromText('POINT(20 20)'),
       ST_GeomFromText('LINESTRING(20 20,30 30,40 40)'),
       ST_GeomFromText('POLYGON((40 50,40 70,50 100,70 100,80 80,70 50,40 50))'),
       ST_GeomFromText('POLYGON((40 50,40 70,50 100,70 100,80 80,70 50,40 50))'));
--#
-- source: t/type_blob.test:670
SELECT c1,ST_Astext(c4) FROM tab WHERE c4<@g1;
--#
-- source: t/type_blob.test:671
SELECT c1,ST_Astext(c4) FROM tab WHERE
  c4=ST_GeomFromText('POLYGON((30 30,40 40,50 50,30 50,30 40,30 30))');
--#
-- source: t/type_blob.test:675
SELECT c1,ST_Astext(c4) FROM tab WHERE c4>@g1+3;
--#
-- source: t/type_blob.test:679
SELECT * FROM tab WHERE c2+4 > 5;
--#
-- source: t/type_blob.test:681
SELECT * FROM tab WHERE c3-4 > 5;
--#
-- source: t/type_blob.test:683
SELECT * FROM tab WHERE c4*4 > 5;
--#
-- source: t/type_blob.test:685
SELECT * FROM tab WHERE c5/4 > 5;
--#
-- source: t/type_blob.test:687
SELECT * FROM tab WHERE c3%4 > 5;
--#
-- source: t/type_blob.test:689
SELECT * FROM tab WHERE c3 DIV 4 > 5;
--#
-- source: t/type_blob.test:692
select count(*) from tab;
--#
-- source: t/type_blob.test:693
select count(distinct c2) from tab;
--#
-- source: t/type_blob.test:695
select sum(c2) from tab;
--#
-- source: t/type_blob.test:697
select sum(distinct c2) from tab;
--#
-- source: t/type_blob.test:699
select avg(c2) from tab;
--#
-- source: t/type_blob.test:701
select avg(distinct c2) from tab;
--#
-- source: t/type_blob.test:703
select min(c2) from tab;
--#
-- source: t/type_blob.test:705
select max(c2) from tab;
--#
-- source: t/type_blob.test:707
select std(c2) from tab;
--#
-- source: t/type_blob.test:710
drop table tab;
--#
-- source: t/type_blob.test:714
select @g1 < @g2;
--#
-- source: t/type_blob.test:715
select @g1 = @g2;
--#
-- source: t/type_blob.test:716
select @g1 > @g2;
--#
-- source: t/type_blob.test:717
select @g1 + @g2;
--#
-- source: t/type_blob.test:721
select @g1=ST_GeomFromText('POLYGON((30 30,40 40,50 50,30 50,30 40,30 30))');
--#
-- source: t/type_blob.test:725
select @g1+ST_GeomFromText('POLYGON((30 30,40 40,50 50,30 50,30 40,30 30))');
--#
-- source: t/type_blob.test:727
select @g1-ST_GeomFromText('POLYGON((30 30,40 40,50 50,30 50,30 40,30 30))');
--#
-- source: t/type_blob.test:729
select @g1*ST_GeomFromText('POLYGON((30 30,40 40,50 50,30 50,30 40,30 30))');
--#
-- source: t/type_blob.test:731
select @g1/ST_GeomFromText('POLYGON((30 30,40 40,50 50,30 50,30 40,30 30))');
--#
-- source: t/type_blob.test:733
select @g1%ST_GeomFromText('POLYGON((30 30,40 40,50 50,30 50,30 40,30 30))');
--#
-- source: t/type_blob.test:735
select 42 / ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)');
--#
-- source: t/type_blob.test:737
select 42 + ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)');
--#
-- source: t/type_blob.test:739
select -(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:742
select @g1 > ST_GeomFromText('POLYGON((30 30,40 40,50 50,30 50,30 40,30 30))');
--#
-- source: t/type_blob.test:744
select @g1 >= ST_GeomFromText('POLYGON((30 30,40 40,50 50,30 50,30 40,30 30))');
--#
-- source: t/type_blob.test:746
select @g1 < ST_GeomFromText('POLYGON((30 30,40 40,50 50,30 50,30 40,30 30))');
--#
-- source: t/type_blob.test:748
select @g1 <= ST_GeomFromText('POLYGON((30 30,40 40,50 50,30 50,30 40,30 30))');
--#
-- source: t/type_blob.test:749
select @g1 = ST_GeomFromText('POLYGON((30 30,40 40,50 50,30 50,30 40,30 30))');
--#
-- source: t/type_blob.test:750
select @g1 != ST_GeomFromText('POLYGON((30 30,40 40,50 50,30 50,30 40,30 30))');
--#
-- source: t/type_blob.test:752
select @g1 between @g1 and ST_GeomFromText('POLYGON((30 30,40 40,50 50,30 50,30 40,30 30))');
--#
-- source: t/type_blob.test:754
select least(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'),
             ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:757
select greatest(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'),
                ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:763
select abs(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:765
select acos(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:767
select asin(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:769
select atan(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:771
select atan2(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:773
select ceil(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:775
select ceiling(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:777
select conv(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'), 2, 10);
--#
-- source: t/type_blob.test:779
select cos(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:781
select cot(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:783
select crc32(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:785
select degrees(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:787
select exp(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:789
select floor(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:791
select format(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'), 5);
--#
-- source: t/type_blob.test:793
select hex(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:795
select ln(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:797
select log(2, ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:799
select log2(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:801
select log10(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:803
select mod(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'), 7);
--#
-- source: t/type_blob.test:805
select pow(2, ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:807
select power(2, ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:809
select radians(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:811
select rand(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:813
select round(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:815
select sign(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:817
select sin(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:819
select sqrt(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:821
select tan(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:823
select truncate(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'),0);
--#
-- source: t/type_blob.test:828
select @g1=@g2;
--#
-- source: t/type_blob.test:839
select @g1 > @g3;
--#
-- source: t/type_blob.test:847
CREATE TABLE t1(a LONGBLOB NOT NULL) engine=innodb default charset=latin1;
--#
-- source: t/type_blob.test:848
INSERT INTO t1 VALUES (''),(''),(''),('');
--#
-- source: t/type_blob.test:849
CREATE TABLE t2 (b LONGTEXT) engine=innodb default charset=latin1;
--#
-- source: t/type_blob.test:850
INSERT INTO t2 VALUES ('a');
--#
-- source: t/type_blob.test:861
CREATE TABLE t1 (c1 INTEGER PRIMARY KEY, c2 TEXT, c3 INTEGER);
--#
-- source: t/type_blob.test:863
INSERT INTO t1(c1) VALUES(0);
--#
-- source: t/type_blob.test:865
INSERT INTO t1(c1) VALUES(0) ON DUPLICATE KEY
UPDATE c2 = VALUES(c2), c3 = NULL;
--#
-- source: t/type_blob_myisam.test:17
create table t1 (a text, unique (a(2100))) engine=myisam;
--#
-- source: t/type_blob_myisam.test:18
create table t1 (a text, key (a(2100))) engine=myisam;
--#
-- source: t/type_date.test:8
create table t1 (a char(16), b date, c datetime);
--#
-- source: t/type_date.test:9
insert into t1 SET a='test 2000-01-01', b='2000-01-01', c='2000-01-01';
--#
-- source: t/type_date.test:10
select * from t1 where c = '2000-01-01';
--#
-- source: t/type_date.test:11
select * from t1 where b = '2000-01-01';
--#
-- source: t/type_date.test:18
CREATE TABLE t1 (name char(6),cdate date);
--#
-- source: t/type_date.test:19
INSERT INTO t1 VALUES ('name1','1998-01-01');
--#
-- source: t/type_date.test:20
INSERT INTO t1 VALUES ('name2','1998-01-01');
--#
-- source: t/type_date.test:21
INSERT INTO t1 VALUES ('name1','1998-01-02');
--#
-- source: t/type_date.test:22
INSERT INTO t1 VALUES ('name2','1998-01-02');
--#
-- source: t/type_date.test:23
CREATE TABLE t2 (cdate date, note char(6));
--#
-- source: t/type_date.test:24
INSERT INTO t2 VALUES ('1998-01-01','note01');
--#
-- source: t/type_date.test:25
INSERT INTO t2 VALUES ('1998-01-02','note02');
--#
-- source: t/type_date.test:27
select name,t1.cdate,note from t1,t2 where t1.cdate=t2.cdate and t1.cdate='1998-01-01';
--#
-- source: t/type_date.test:34
CREATE TABLE t1 ( datum DATE );
--#
-- source: t/type_date.test:35
INSERT INTO t1 VALUES ( "2000-1-1" );
--#
-- source: t/type_date.test:36
INSERT INTO t1 VALUES ( "2000-1-2" );
--#
-- source: t/type_date.test:37
INSERT INTO t1 VALUES ( "2000-1-3" );
--#
-- source: t/type_date.test:38
INSERT INTO t1 VALUES ( "2000-1-4" );
--#
-- source: t/type_date.test:39
INSERT INTO t1 VALUES ( "2000-1-5" );
--#
-- source: t/type_date.test:40
SELECT * FROM t1 WHERE datum BETWEEN cast("2000-1-2" as date) AND cast("2000-1-4" as date);
--#
-- source: t/type_date.test:41
SELECT * FROM t1 WHERE datum BETWEEN cast("2000-1-2" as date) AND datum - INTERVAL 100 DAY;
--#
-- source: t/type_date.test:48
CREATE TABLE t1 (
  user_id char(10),
  summa int(11),
  rdate date
);
--#
-- source: t/type_date.test:53
INSERT INTO t1 VALUES ('aaa',100,'1998-01-01');
--#
-- source: t/type_date.test:54
INSERT INTO t1 VALUES ('aaa',200,'1998-01-03');
--#
-- source: t/type_date.test:55
INSERT INTO t1 VALUES ('bbb',50,'1998-01-02');
--#
-- source: t/type_date.test:56
INSERT INTO t1 VALUES ('bbb',200,'1998-01-04');
--#
-- source: t/type_date.test:57
select max(rdate) as s from t1 where rdate < '1998-01-03' having s> "1998-01-01";
--#
-- source: t/type_date.test:58
select max(rdate) as s from t1 having s="1998-01-04";
--#
-- source: t/type_date.test:59
select max(rdate+0) as s from t1 having s="19980104";
--#
-- source: t/type_date.test:66
create table t1 (date date);
--#
-- source: t/type_date.test:67
insert into t1 values ("2000-08-10"),("2000-08-11");
--#
-- source: t/type_date.test:68
select date_add(date,INTERVAL 1 DAY),date_add(date,INTERVAL 1 SECOND) from t1;
--#
-- source: t/type_date.test:75
CREATE TABLE t1(AFIELD INT);
--#
-- source: t/type_date.test:77
CREATE TABLE t2(GMT  VARCHAR(32));
--#
-- source: t/type_date.test:78
INSERT INTO t2 VALUES('GMT-0800');
--#
-- source: t/type_date.test:80
SELECT DATE_FORMAT("2002-03-06 10:11:12", CONCAT('%a, %d %M %Y %H:%i:%s ', t2.GMT))
FROM t1, t2 GROUP BY t1.AFIELD;
--#
-- source: t/type_date.test:83
SELECT DATE_FORMAT("2002-03-06 10:11:12", CONCAT('%a, %d %M %Y %H:%i:%s ', t2.GMT)),
       DATE_FORMAT("2002-03-06 10:11:12", CONCAT('%a, %d %M %Y %H:%i:%s ', t2.GMT))
FROM t1,t2 GROUP BY t1.AFIELD;
--#
-- source: t/type_date.test:93
CREATE TABLE t1 (f1 time default NULL, f2 time default NULL);
--#
-- source: t/type_date.test:94
INSERT INTO t1 (f1, f2) VALUES ('09:00', '12:00');
--#
-- source: t/type_date.test:95
SELECT DATE_FORMAT(f1, "%l.%i %p") , DATE_FORMAT(f2, "%l.%i %p") FROM t1;
--#
-- source: t/type_date.test:104
CREATE TABLE t2 (f2 VARCHAR(8));
--#
-- source: t/type_date.test:105
CREATE TABLE t3 (f2 CHAR(8));
--#
-- source: t/type_date.test:107
INSERT INTO t1 VALUES ('1978-11-26');
--#
-- source: t/type_date.test:108
INSERT INTO t2 SELECT f1+0 FROM t1;
--#
-- source: t/type_date.test:109
INSERT INTO t2 SELECT f1+0 FROM t1 UNION SELECT f1+0 FROM t1;
--#
-- source: t/type_date.test:110
INSERT INTO t3 SELECT f1+0 FROM t1;
--#
-- source: t/type_date.test:111
INSERT INTO t3 SELECT f1+0 FROM t1 UNION SELECT f1+0 FROM t1;
--#
-- source: t/type_date.test:119
CREATE TABLE t1 (y YEAR);
--#
-- source: t/type_date.test:120
INSERT IGNORE INTO t1 VALUES ('abc');
--#
-- source: t/type_date.test:127
create table t1(start_date date, end_date date);
--#
-- source: t/type_date.test:128
insert into t1 values ('2000-01-01','2000-01-02');
--#
-- source: t/type_date.test:129
select 1 from t1 where cast('2000-01-01 12:01:01' as datetime) between start_date and end_date;
--#
-- source: t/type_date.test:137
select @d:=1111;
--#
-- source: t/type_date.test:138
select year(@d), month(@d), day(@d), cast(@d as date);
--#
-- source: t/type_date.test:139
select @d:=011111;
--#
-- source: t/type_date.test:141
select @d:=1311;
--#
-- source: t/type_date.test:143
create table t1 (d  date , dt datetime , ts timestamp);
--#
-- source: t/type_date.test:144
insert ignore into t1 values (9912101,9912101,9912101);
--#
-- source: t/type_date.test:145
insert into t1 values (11111,11111,11111);
--#
-- source: t/type_date.test:160
SELECT str_to_date( '', a ) FROM t1;
--#
-- source: t/type_date.test:168
CREATE TABLE t1 (a DATE, b INT, PRIMARY KEY (a,b));
--#
-- source: t/type_date.test:181
INSERT INTO t1 VALUES (DATE(NOW()), 1);
--#
-- source: t/type_date.test:182
SELECT COUNT(*) FROM t1 WHERE a = NOW();
--#
-- source: t/type_date.test:184
EXPLAIN SELECT COUNT(*) FROM t1 WHERE a = NOW();
--#
-- source: t/type_date.test:185
INSERT INTO t1 VALUES (DATE(NOW()), 2);
--#
-- source: t/type_date.test:190
SELECT COUNT(*) FROM t1 WHERE a = NOW() AND b = 1;
--#
-- source: t/type_date.test:191
EXPLAIN SELECT COUNT(*) FROM t1 WHERE a = NOW() AND b = 1;
--#
-- source: t/type_date.test:205
CREATE TABLE t2 (a DATE);
--#
-- source: t/type_date.test:206
CREATE INDEX i ON t1 (a);
--#
-- source: t/type_date.test:207
INSERT IGNORE INTO t1 VALUES ('0000-00-00'),('0000-00-00');
--#
-- source: t/type_date.test:208
INSERT IGNORE INTO t2 VALUES ('0000-00-00'),('0000-00-00');
--#
-- source: t/type_date.test:210
SELECT * FROM t1 WHERE a = '0000-00-00';
--#
-- source: t/type_date.test:211
SELECT * FROM t2 WHERE a = '0000-00-00';
--#
-- source: t/type_date.test:214
EXPLAIN SELECT * FROM t1 WHERE a = '0000-00-00';
--#
-- source: t/type_date.test:220
INSERT INTO t1 VALUES ('0000-00-00');
--#
-- source: t/type_date.test:232
INSERT IGNORE INTO t1 VALUES ('1000-00-00'),('1000-00-00');
--#
-- source: t/type_date.test:233
INSERT IGNORE INTO t2 VALUES ('1000-00-00'),('1000-00-00');
--#
-- source: t/type_date.test:234
SELECT * FROM t1 WHERE a = '1000-00-00';
--#
-- source: t/type_date.test:235
SELECT * FROM t2 WHERE a = '1000-00-00';
--#
-- source: t/type_date.test:238
EXPLAIN SELECT * FROM t1 WHERE a = '1000-00-00';
--#
-- source: t/type_date.test:244
INSERT INTO t1 VALUES ('1000-00-00');
--#
-- source: t/type_date.test:252
CREATE TABLE t1 SELECT curdate() AS f1;
--#
-- source: t/type_date.test:253
SELECT hour(f1), minute(f1), second(f1) FROM t1;
--#
-- source: t/type_date.test:261
create table t1 (a date, primary key (a))engine=memory;
--#
-- source: t/type_date.test:262
insert into t1 values ('0000-01-01'), ('0000-00-01'), ('0001-01-01');
--#
-- source: t/type_date.test:263
select * from t1 where a between '0000-00-01' and '0000-00-02';
--#
-- source: t/type_date.test:270
CREATE TABLE t1 ( the_date DATE, the_time TIME );
--#
-- source: t/type_date.test:271
INSERT INTO t1 VALUES ( '2010-01-01', '01:01:01' );
--#
-- source: t/type_date.test:273
SELECT * FROM t1 t11 JOIN t1 t12 ON addtime( t11.the_date, t11.the_time ) = 
                                    addtime( t12.the_date, t12.the_time );
--#
-- source: t/type_date.test:277
SELECT * FROM t1 JOIN v1 ON addtime( t1.the_date, t1.the_time ) = 
                            addtime( v1.the_date, v1.the_time );
--#
-- source: t/type_date.test:280
SELECT * FROM t1 JOIN v1 ON addtime( t1.the_date, t1.the_time ) = 
                            addtime( cast(v1.the_date AS DATETIME), v1.the_time );
--#
-- source: t/type_date.test:290
CREATE TABLE t1(a DATE, b YEAR, KEY(a));
--#
-- source: t/type_date.test:291
INSERT INTO t1 VALUES ('2011-01-01',2011);
--#
-- source: t/type_date.test:293
SELECT b = CONVERT(a, DATE) FROM t1;
--#
-- source: t/type_date.test:294
SELECT b = (SELECT CONVERT(a, DATE) FROM t1 GROUP BY a) FROM t1;
--#
-- source: t/type_date.test:295
SELECT b = CONVERT((SELECT CONVERT(a, DATE) FROM t1 GROUP BY a), DATE) FROM t1;
--#
-- source: t/type_date.test:306
SELECT 1 FROM (SELECT LAST_DAY('0')) a;
--#
-- source: t/type_date.test:307
SELECT 1 FROM (SELECT MAKEDATE(2011,0)) a;
--#
-- source: t/type_date.test:309
CREATE TABLE t1 AS
  SELECT LAST_DAY('1970-01-01') AS f1,
         MAKEDATE(1970, 1)      AS f2;
--#
-- source: t/type_date.test:329
INSERT INTO t1 VALUES ('2001-01-01 23:59:59.4');
--#
-- source: t/type_date.test:331
INSERT INTO t1 VALUES (20010101235959.4);
--#
-- source: t/type_date.test:342
INSERT INTO t1 VALUES ('2001-01-01 23:59:59.9');
--#
-- source: t/type_date.test:344
INSERT INTO t1 VALUES (20010101235959.9);
--#
-- source: t/type_date.test:357
CREATE TABLE t1 (a DECIMAL(23,4));
--#
-- source: t/type_date.test:358
INSERT INTO t1 VALUES (NULL),(101010.9999),(-101010.9999);
--#
-- source: t/type_date.test:359
SELECT a, CAST(a AS DATE) FROM t1;
--#
-- source: t/type_date.test:365
SELECT CAST(CASE WHEN 0 THEN '2001-01-01' END AS DATE);
--#
-- source: t/type_date.test:379
SELECT COALESCE(DATE(NULL));
--#
-- source: t/type_date.test:384
SELECT CAST(LEAST(DATE(NULL), DATE(NULL)) AS CHAR);
--#
-- source: t/type_date.test:389
SELECT CAST(LEAST(20010101,20020202) AS DATE);
--#
-- source: t/type_date.test:394
SELECT CAST(SUM(0) AS DATETIME);
--#
-- source: t/type_date.test:395
SELECT CAST(SUM(0 + 0e0) AS DATETIME);
--#
-- source: t/type_date.test:397
SELECT CAST(UNIX_TIMESTAMP() AS DATE);
--#
-- source: t/type_date.test:403
SELECT DATE(20110512154559.6 + 0e0);
--#
-- source: t/type_date.test:408
SELECT DATE(NAME_CONST('a', 0));
--#
-- source: t/type_date.test:416
SELECT DATE(MIN(a)) FROM t1;
--#
-- source: t/type_date.test:425
CREATE TABLE t1(a INT) ENGINE=InnoDB;
--#
-- source: t/type_date.test:426
CREATE TABLE t2(b CHAR(19));
--#
-- source: t/type_date.test:428
INSERT INTO t2 VALUES('0000-00-00 00:00:00');
--#
-- source: t/type_date.test:429
SELECT * FROM t1 WHERE LAST_DAY('0000-00-00 00:00:00') IS NULL;
--#
-- source: t/type_date.test:430
SELECT * FROM t1 WHERE
LAST_DAY((SELECT b FROM t2 WHERE b = '0000-00-00 00:00:00')) IS NULL;
--#
-- source: t/type_date.test:446
CREATE TABLE t1 (c1 DATE DEFAULT 0);
--#
-- source: t/type_date.test:448
CREATE TABLE t1 (c1 DATE DEFAULT '0000-00-00');
--#
-- source: t/type_date.test:451
CREATE TABLE t1 (c1 DATE DEFAULT '2012-02-00');
--#
-- source: t/type_date.test:456
CREATE TABLE t2 (c1 DATE DEFAULT '0000-00-00');
--#
-- source: t/type_date.test:458
CREATE TABLE t3 (c1 DATE DEFAULT '2012-02-00');
--#
-- source: t/type_date.test:472
ALTER TABLE t1 ADD c2 DATE DEFAULT 0;
--#
-- source: t/type_date.test:474
ALTER TABLE t1 ADD c2 DATE DEFAULT '0000-00-00';
--#
-- source: t/type_date.test:477
ALTER TABLE t1 ADD c2 DATE DEFAULT '2012-02-00';
--#
-- source: t/type_date.test:482
ALTER TABLE t1 ADD c3 DATE DEFAULT '0000-00-00';
--#
-- source: t/type_date.test:484
ALTER TABLE t1 ADD c4 DATE DEFAULT '2012-02-00';
--#
-- source: t/type_date.test:562
CREATE TABLE dt(dt DATETIME);
--#
-- source: t/type_date.test:563
INSERT INTO dt VALUES('2021-10-10 23:00:00.123456+01:00');
--#
-- source: t/type_date.test:565
CREATE TABLE d(d DATE);
--#
-- source: t/type_date.test:567
INSERT INTO d VALUES('2021-10-10 23:00:00.123456+01:00');
--#
-- source: t/type_date.test:568
INSERT INTO d SELECT * FROM dt;
--#
-- source: t/type_date.test:574
SELECT * FROM d;
--#
-- source: t/type_date.test:576
DROP TABLE d, dt;
--#
-- source: t/type_date.test:584
INSERT INTO t VALUES ('2023-1-1'), ('2023-01-01');
--#
-- source: t/type_date.test:596
INSERT INTO t VALUES
  ('2023-01-01', '2023-01-01'),
  ('2023-01-01', '2023-1-1'),
  ('2023-1-1',   '2023-01-01'),
  ('2023-1-1',   '2023-1-1');
--#
-- source: t/type_date.test:615
CREATE TABLE t(a DATE, KEY(a));
--#
-- source: t/type_date.test:616
INSERT INTO t VALUES ('2023-03-15');
--#
-- source: t/type_date.test:618
SELECT * FROM t WHERE a = CURRENT_TIME;
--#
-- source: t/type_date.test:619
SELECT * FROM t WHERE a = CURRENT_TIMESTAMP;
--#
-- source: t/type_date.test:620
SELECT * FROM t WHERE a = CURRENT_DATE;
--#
-- source: t/type_date.test:630
SELECT IFNULL(LAST_DAY('201:34:36.298754'), FROM_DAYS(0)) AS c;
--#
-- source: t/type_date.test:636
CREATE TABLE t1(d DATE, vc VARCHAR(10));
--#
-- source: t/type_date.test:640
SELECT d
FROM t1 AS ot
WHERE EXISTS (SELECT it.d
              FROM t1 AS it
              WHERE LEAST(it.d, it.vc) <= ot.vc
             );
--#
-- source: t/type_date.test:654
CREATE TABLE dates (d DATE);
--#
-- source: t/type_date.test:655
CREATE TABLE times (t TIME);
--#
-- source: t/type_date.test:657
SELECT * FROM dates WHERE d >= d AND d = '1994-02-15';
--#
-- source: t/type_date.test:659
SELECT * FROM times WHERE t >= t AND t = '11:12:13';
--#
-- source: t/type_date.test:661
DROP TABLE dates, times;
--#
-- source: t/type_date.test:667
SELECT TO_DAYS(FROM_DAYS(6) + INTERVAL 1933116476 SECOND_MICROSECOND);
--#
-- source: t/type_date.test:676
CREATE TABLE t2(i BIGINT);
--#
-- source: t/type_date.test:677
INSERT INTO t2(i) SELECT d FROM t1;
--#
-- source: t/type_date.test:680
ALTER TABLE t1 ADD gcv BIGINT AS (d), ADD gcs BIGINT AS (d) STORED;
--#
-- source: t/type_date.test:703
CREATE TABLE t1(a DATE, b BIGINT, c BIGINT);
--#
-- source: t/type_date.test:706
UPDATE t1 SET b = a, c = CAST(a AS SIGNED);
--#
-- source: t/type_date.test:708
SELECT a, b, c, a + 1 FROM t1;
--#
-- source: t/type_date.test:719
SELECT DATE '2014-02-31';
--#
-- source: t/type_date.test:721
SELECT DATE '2014-01-31';
--#
-- source: t/type_date.test:740
SELECT STR_TO_DATE(EXP(11463), '%S  %S   ');
--#
-- source: t/type_date.test:742
SELECT STR_TO_DATE(COT(IS_IPV6(UUID_TO_BIN(UUID()))), COMPRESS('_&?_[$'));
--#
-- source: t/type_date.test:744
SELECT STR_TO_DATE(COT(IS_UUID(@a)), 0x85);
--#
-- source: t/type_date.test:748
SELECT STR_TO_DATE(EXP(9223372036854775808), 1);
--#
-- source: t/type_date.test:758
SELECT CAST((FROM_DAYS(-9223372036854775807)) AS SIGNED INTEGER);
--#
-- source: t/type_date.test:760
SELECT INET6_NTOA((SELECT CONVERT(FROM_DAYS(-15050), SIGNED)));
--#
-- source: t/type_date.test:761
SELECT STD(CONVERT(FROM_DAYS("-479:27:44.090745"), SIGNED INTEGER));
--#
-- source: t/type_datetime.test:9
create table t1 (t datetime) ENGINE=InnoDB;
--#
-- source: t/type_datetime.test:10
insert ignore into t1 values (101),(691231),(700101),(991231),(10000101),(99991231),(101000000),(691231000000),(700101000000),(991231235959),(10000101000000),(99991231235959),(20030100000000),(20030000000000);
--#
-- source: t/type_datetime.test:12
delete from t1 where t > 0;
--#
-- source: t/type_datetime.test:16
insert ignore into t1 values("000101"),("691231"),("700101"),("991231"),("00000101"),("00010101"),("99991231"),("00101000000"),("691231000000"),("700101000000"),("991231235959"),("10000101000000"),("99991231235959"),("20030100000000"),("20030000000000");
--#
-- source: t/type_datetime.test:19
insert into t1 values ("2003-003-03");
--#
-- source: t/type_datetime.test:22
insert into t1 values ("20030102T131415"),("2001-01-01T01:01:01"), ("2001-1-1T1:01:01");
--#
-- source: t/type_datetime.test:27
insert ignore into t1 values("2003-0303 12:13:14");
--#
-- source: t/type_datetime.test:35
CREATE TABLE t1 (a timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP, b date, c time, d datetime);
--#
-- source: t/type_datetime.test:36
insert into t1 (b,c,d) values(now(),curtime(),now());
--#
-- source: t/type_datetime.test:37
select date_format(a,"%Y-%m-%d")=b,right(a+0,6)=c+0,a=d+0 from t1;
--#
-- source: t/type_datetime.test:44
CREATE TABLE t1 (a datetime not null);
--#
-- source: t/type_datetime.test:53
create table t1 (id int, dt datetime);
--#
-- source: t/type_datetime.test:54
insert into t1 values (1,"2001-08-14 00:00:00"),(2,"2001-08-15 00:00:00"),(3,"2001-08-16 00:00:00"),(4,"2003-09-15 01:20:30");
--#
-- source: t/type_datetime.test:55
select * from t1 where dt='2001-08-14 00:00:00' and dt =  if(id=1,'2001-08-14 00:00:00','1999-08-15');
--#
-- source: t/type_datetime.test:56
create index dt on t1 (dt);
--#
-- source: t/type_datetime.test:57
select * from t1 where dt > 20021020;
--#
-- source: t/type_datetime.test:58
select * from t1 ignore index (dt) where dt > 20021020;
--#
-- source: t/type_datetime.test:66
create table t1 (t datetime);
--#
-- source: t/type_datetime.test:67
insert into t1 values (20030102030460),(20030102036301),(20030102240401),
                      (20030132030401),(20031302030401),(100001202030401);
--#
-- source: t/type_datetime.test:71
insert into t1 values
  ("2003-01-02 03:04:60"),("2003-01-02 03:63:01"),("2003-01-02 24:04:01"),
  ("2003-01-32 03:04:01"),("2003-13-02 03:04:01"), ("10000-12-02 03:04:00");
--#
-- source: t/type_datetime.test:76
insert into t1 values ("0000-00-00 00:00:00 some trailer"),("2003-01-01 00:00:00 some trailer");
--#
-- source: t/type_datetime.test:77
select * from t1 order by t;
--#
-- source: t/type_datetime.test:84
create table t1 (dt datetime);
--#
-- source: t/type_datetime.test:86
insert into t1 values ("12-00-00"), ("00-00-00 01:00:00");
--#
-- source: t/type_datetime.test:88
insert into t1 values ("00-00-00"), ("00-00-00 00:00:00");
--#
-- source: t/type_datetime.test:95
select cast('2006-12-05 22:10:10' as datetime) + 0;
--#
-- source: t/type_datetime.test:103
CREATE TABLE t1(a DATETIME NOT NULL);
--#
-- source: t/type_datetime.test:104
INSERT INTO t1 VALUES ('20060606155555');
--#
-- source: t/type_datetime.test:105
SELECT a FROM t1 WHERE a=(SELECT MAX(a) FROM t1) AND (a="20060606155555");
--#
-- source: t/type_datetime.test:115
SELECT CAST(CAST('2006-08-10' AS DATE) AS DECIMAL(20,6));
--#
-- source: t/type_datetime.test:116
SELECT CAST(CAST('2006-08-10 10:11:12' AS DATETIME) AS DECIMAL(20,6));
--#
-- source: t/type_datetime.test:117
SELECT CAST(CAST('2006-08-10 10:11:12' AS DATETIME) + INTERVAL 14 MICROSECOND AS DECIMAL(20,6));
--#
-- source: t/type_datetime.test:118
SELECT CAST(CAST('10:11:12.098700' AS TIME) AS DECIMAL(20,6));
--#
-- source: t/type_datetime.test:126
create table t1 (da date default '1962-03-03 23:33:34', dt datetime default '1962-03-03');
--#
-- source: t/type_datetime.test:129
insert into t1 values ('2007-03-23 13:49:38','2007-03-23 13:49:38');
--#
-- source: t/type_datetime.test:132
insert into t1 set dt='2007-03-23 13:49:38',da=dt;
--#
-- source: t/type_datetime.test:135
insert into t1 values ('2007-03-32','2007-03-23 13:49:38');
--#
-- source: t/type_datetime.test:139
create table t1 (da date default '1962-03-32 23:33:34', dt datetime default '1962-03-03');
--#
-- source: t/type_datetime.test:141
create table t1 (t time default '916:00:00 a');
--#
-- source: t/type_datetime.test:161
create table t1 (f1 date, f2 datetime, f3 timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP);
--#
-- source: t/type_datetime.test:162
insert into t1(f1) values(curdate());
--#
-- source: t/type_datetime.test:163
select curdate() < now(), f1 < now(), cast(f1 as date) < now() from t1;
--#
-- source: t/type_datetime.test:165
insert into t1 values('2001-01-01','2001-01-01 01:01:01','2001-01-01 01:01:01');
--#
-- source: t/type_datetime.test:166
insert into t1 values('2001-02-05','2001-02-05 00:00:00','2001-02-05 01:01:01');
--#
-- source: t/type_datetime.test:167
insert into t1 values('2001-03-10','2001-03-09 01:01:01','2001-03-10 01:01:01');
--#
-- source: t/type_datetime.test:168
insert into t1 values('2001-04-15','2001-04-15 00:00:00','2001-04-15 00:00:00');
--#
-- source: t/type_datetime.test:169
insert into t1 values('2001-05-20','2001-05-20 01:01:01','2001-05-20 01:01:01');
--#
-- source: t/type_datetime.test:170
select f1, f3 from t1 where f1 >= '2001-02-05 00:00:00' and f3 <= '2001-04-15';
--#
-- source: t/type_datetime.test:171
select f1, f3 from t1 where f1 >= '2001-2-5 0:0:0' and f2 <= '2001-4-15';
--#
-- source: t/type_datetime.test:172
select f1, f2 from t1 where if(1, f1, 0) >= f2;
--#
-- source: t/type_datetime.test:173
select 1 from dual where cast('2001-1-1 2:3:4' as date) = cast('2001-01-01' as datetime);
--#
-- source: t/type_datetime.test:174
select f1, f2, f1 > f2, f1 = f2, f1 < f2 from t1;
--#
-- source: t/type_datetime.test:186
select f2 from t1 where f2 between '2001-2-5' and '01-04-14';
--#
-- source: t/type_datetime.test:187
select f1, f2, f3 from t1 where f1 between f2 and f3;
--#
-- source: t/type_datetime.test:188
select f1, f2, f3 from t1 where cast(f1 as datetime) between f2 and
  cast(f3 as date);
--#
-- source: t/type_datetime.test:190
select f2 from t1 where '2001-04-10 12:34:56' between f2 and '01-05-01';
--#
-- source: t/type_datetime.test:191
select f2, f3 from t1 where '01-03-10' between f2 and f3;
--#
-- source: t/type_datetime.test:192
select f2 from t1 where DATE(f2) between "2001-4-15" AND "01-4-15";
--#
-- source: t/type_datetime.test:200
insert into t1 values('01-01-01'),('01-01-02'),('01-01-03');
--#
-- source: t/type_datetime.test:202
select * from t1 where f1 in ('01-01-01','2001-01-02','2001-01-03 00:00:00');
--#
-- source: t/type_datetime.test:203
create table t2(f2 datetime);
--#
-- source: t/type_datetime.test:204
insert into t2 values('01-01-01 00:00:00'),('01-02-03 12:34:56'),('02-04-06 11:22:33');
--#
-- source: t/type_datetime.test:206
select * from t2 where f2 in ('01-01-01','01-02-03 12:34:56','01-02-03');
--#
-- source: t/type_datetime.test:208
select * from t1,t2 where '01-01-02' in (f1, cast(f2 as date));
--#
-- source: t/type_datetime.test:210
select * from t1,t2 where '01-01-01' in (f1, '01-02-03');
--#
-- source: t/type_datetime.test:212
select * from t1,t2 where if(1,'01-02-03 12:34:56','') in (f1, f2);
--#
-- source: t/type_datetime.test:213
create table t3(f3 varchar(20));
--#
-- source: t/type_datetime.test:216
select * from t2,t3 where f2 in (f3,'03-04-05');
--#
-- source: t/type_datetime.test:218
select f1,f2,f3 from t1,t2,t3 where (f1,'1') in ((f2,'1'),(f3,'1')) order by f1,f2,f3;
--#
-- source: t/type_datetime.test:220
select f1 from t1 where ('1',f1) in (('1','01-01-01'),('1','2001-1-1 0:0:0'),('1','02-02-02'));
--#
-- source: t/type_datetime.test:226
select least(cast('01-01-01' as date), '01-01-02');
--#
-- source: t/type_datetime.test:227
select greatest(cast('01-01-01' as date), '01-01-02');
--#
-- source: t/type_datetime.test:228
select least(cast('01-01-01' as date), '01-01-02') + 0;
--#
-- source: t/type_datetime.test:229
select greatest(cast('01-01-01' as date), '01-01-02') + 0;
--#
-- source: t/type_datetime.test:230
select least(cast('01-01-01' as datetime), '01-01-02') + 0;
--#
-- source: t/type_datetime.test:231
select cast(least(cast('01-01-01' as datetime), '01-01-02') as signed);
--#
-- source: t/type_datetime.test:232
select cast(least(cast('01-01-01' as datetime), '01-01-02') as decimal(16,2));
--#
-- source: t/type_datetime_myisam.test:7
CREATE TABLE `t1` (
  `date` datetime NOT NULL default '0000-00-00 00:00:00',
  `numfacture` int(6) unsigned NOT NULL default '0',
  `expedition` datetime NOT NULL default '0000-00-00 00:00:00',
  PRIMARY KEY  (`numfacture`),
  KEY `date` (`date`),
  KEY `expedition` (`expedition`)
) ENGINE=MyISAM;
--#
-- source: t/type_datetime_myisam.test:15
INSERT INTO t1 (expedition) VALUES ('0001-00-00 00:00:00');
--#
-- source: t/type_datetime_myisam.test:16
SELECT * FROM t1 WHERE expedition='0001-00-00 00:00:00';
--#
-- source: t/type_datetime_myisam.test:17
INSERT INTO t1 (numfacture,expedition) VALUES ('1212','0001-00-00 00:00:00');
--#
-- source: t/type_datetime_myisam.test:19
EXPLAIN SELECT * FROM t1 WHERE expedition='0001-00-00 00:00:00';
--#
-- source: t/type_datetime_myisam.test:21
create table t1 (a datetime not null, b datetime not null);
--#
-- source: t/type_datetime_myisam.test:22
insert into t1 values (now(), now());
--#
-- source: t/type_datetime_myisam.test:24
select * from t1 where a is null or b is null;
--#
-- source: t/type_decimal.test:11
CREATE TABLE t1 (
   id int(11) NOT NULL auto_increment,
   datatype_id int(11) DEFAULT '0' NOT NULL,
   min_value decimal(20,10) DEFAULT '0.0000000000' NOT NULL,
   max_value decimal(20,10) DEFAULT '0.0000000000' NOT NULL,
   valuename varchar(20),
   forecolor int(11),
   backcolor int(11),
   PRIMARY KEY (id),
   UNIQUE datatype_id (datatype_id, min_value, max_value)
);
--#
-- source: t/type_decimal.test:25
INSERT INTO t1 VALUES ( '1', '4', '0.0000000000', '0.0000000000', 'Ei saja', '0', '16776960');
--#
-- source: t/type_decimal.test:26
INSERT INTO t1 VALUES ( '2', '4', '1.0000000000', '1.0000000000', 'Sajab', '16777215', '255');
--#
-- source: t/type_decimal.test:27
INSERT INTO t1 VALUES ( '3', '1', '2.0000000000', '49.0000000000', '', '0', '16777215');
--#
-- source: t/type_decimal.test:28
INSERT INTO t1 VALUES ( '60', '11', '0.0000000000', '0.0000000000', 'Rikkis', '16777215', '16711680');
--#
-- source: t/type_decimal.test:29
INSERT INTO t1 VALUES ( '4', '12', '1.0000000000', '1.0000000000', 'nork sadu', '65280', '14474460');
--#
-- source: t/type_decimal.test:30
INSERT INTO t1 VALUES ( '5', '12', '2.0000000000', '2.0000000000', 'keskmine sadu', '255', '14474460');
--#
-- source: t/type_decimal.test:31
INSERT INTO t1 VALUES ( '6', '12', '3.0000000000', '3.0000000000', 'tugev sadu', '127', '14474460');
--#
-- source: t/type_decimal.test:32
INSERT INTO t1 VALUES ( '43', '39', '6.0000000000', '6.0000000000', 'lobjakas', '13107327', '16763080');
--#
-- source: t/type_decimal.test:33
INSERT INTO t1 VALUES ( '40', '39', '2.0000000000', '2.0000000000', 'vihm', '8355839', '16777215');
--#
-- source: t/type_decimal.test:34
INSERT INTO t1 VALUES ( '53', '1', '-35.0000000000', '-5.0000000000', '', '0', '16777215');
--#
-- source: t/type_decimal.test:36
INSERT INTO t1 VALUES ( '12', '21', '21.0000000000', '21.0000000000', 'Kuiv', '13158600', '16777215');
--#
-- source: t/type_decimal.test:38
INSERT INTO t1 VALUES ( '14', '21', '22.0000000000', '22.0000000000', 'Niiske', '9869055', '16777215');
--#
-- source: t/type_decimal.test:41
INSERT INTO t1 VALUES ( '16', '21', '31.0000000000', '31.0000000000', 'Kuiv', '13158600', '16777215');
--#
-- source: t/type_decimal.test:42
INSERT INTO t1 VALUES ( '17', '21', '12.0000000000', '12.0000000000', 'Niiske', '9869055', '16777215');
--#
-- source: t/type_decimal.test:43
INSERT INTO t1 VALUES ( '18', '21', '32.0000000000', '32.0000000000', 'Niiske', '9869055', '16777215');
--#
-- source: t/type_decimal.test:45
INSERT INTO t1 VALUES ( '21', '21', '11.0000000000', '11.0000000000', 'Kuiv', '13158600', '16777215');
--#
-- source: t/type_decimal.test:46
INSERT INTO t1 VALUES ( '22', '33', '21.0000000000', '21.0000000000', 'Pilves, kuiv', '8355711', '12632256');
--#
-- source: t/type_decimal.test:48
INSERT INTO t1 VALUES ( '24', '33', '22.0000000000', '22.0000000000', 'Pilves, niiske', '8355711', '12632319');
--#
-- source: t/type_decimal.test:51
INSERT INTO t1 VALUES ( '26', '33', '31.0000000000', '31.0000000000', 'Selge, kuiv', '16777215', '12632256');
--#
-- source: t/type_decimal.test:52
INSERT INTO t1 VALUES ( '27', '33', '12.0000000000', '12.0000000000', 'Sajab, niiske', '0', '12632319');
--#
-- source: t/type_decimal.test:53
INSERT INTO t1 VALUES ( '28', '33', '32.0000000000', '32.0000000000', 'Selge, niiske', '16777215', '12632319');
--#
-- source: t/type_decimal.test:55
INSERT INTO t1 VALUES ( '31', '33', '11.0000000000', '11.0000000000', 'Sajab, kuiv', '0', '12632256');
--#
-- source: t/type_decimal.test:56
INSERT INTO t1 VALUES ( '32', '11', '1.0000000000', '1.0000000000', 'Korras', '16777215', '49152');
--#
-- source: t/type_decimal.test:58
INSERT INTO t1 VALUES ( '34', '21', '134.0000000000', '134.0000000000', 'Hoiatus, M+S!', '255', '13158600');
--#
-- source: t/type_decimal.test:62
INSERT INTO t1 VALUES ( '38', '21', '132.0000000000', '132.0000000000', 'Hoiatus, niiske!', '9869055', '13158600');
--#
-- source: t/type_decimal.test:63
INSERT INTO t1 VALUES ( '39', '39', '1.0000000000', '1.0000000000', 'ei saja', '11206570', '16777215');
--#
-- source: t/type_decimal.test:64
INSERT INTO t1 VALUES ( '44', '39', '4.0000000000', '5.0000000000', 'lumi', '16711680', '16763080');
--#
-- source: t/type_decimal.test:65
INSERT INTO t1 VALUES ( '45', '12', '0.0000000000', '0.0000000000', '', '16777215', '14474460');
--#
-- source: t/type_decimal.test:66
INSERT INTO t1 VALUES ( '46', '39', '8.0000000000', '8.0000000000', 'rahe', '9830400', '16763080');
--#
-- source: t/type_decimal.test:68
INSERT INTO t1 VALUES ( '48', '39', '7.0000000000', '7.0000000000', 'lumetuisk', '7209070', '16763080');
--#
-- source: t/type_decimal.test:69
INSERT INTO t1 VALUES ( '142', '15', '2.0000000000', '49.0000000000', '', '0', '16777215');
--#
-- source: t/type_decimal.test:70
INSERT INTO t1 VALUES ( '52', '1', '-4.9000000000', '-0.1000000000', '', '0', '15774720');
--#
-- source: t/type_decimal.test:71
INSERT INTO t1 VALUES ( '141', '15', '-4.9000000000', '-0.1000000000', '', '0', '15774720');
--#
-- source: t/type_decimal.test:72
INSERT INTO t1 VALUES ( '55', '8', '0.0000000000', '0.0000000000', '', '0', '16777215');
--#
-- source: t/type_decimal.test:73
INSERT INTO t1 VALUES ( '56', '8', '0.0100000000', '0.1000000000', '', '0', '16770560');
--#
-- source: t/type_decimal.test:74
INSERT INTO t1 VALUES ( '57', '8', '0.1100000000', '25.0000000000', '', '0', '15774720');
--#
-- source: t/type_decimal.test:75
INSERT INTO t1 VALUES ( '58', '2', '90.0000000000', '94.9000000000', '', NULL, '16770560');
--#
-- source: t/type_decimal.test:76
INSERT INTO t1 VALUES ( '59', '6', '0.0000000000', '360.0000000000', '', NULL, '16777215');
--#
-- source: t/type_decimal.test:77
INSERT INTO t1 VALUES ( '61', '21', '38.0000000000', '38.0000000000', 'Niiske', '9869055', '16777215');
--#
-- source: t/type_decimal.test:78
INSERT INTO t1 VALUES ( '62', '38', '500.0000000000', '999.0000000000', '', '0', '16770560');
--#
-- source: t/type_decimal.test:79
INSERT INTO t1 VALUES ( '63', '38', '1000.0000000000', '2000.0000000000', '', '0', '16777215');
--#
-- source: t/type_decimal.test:80
INSERT INTO t1 VALUES ( '64', '17', '0.0000000000', '0.0000000000', '', NULL, '16777215');
--#
-- source: t/type_decimal.test:81
INSERT INTO t1 VALUES ( '65', '17', '0.1000000000', '10.0000000000', '', NULL, '16770560');
--#
-- source: t/type_decimal.test:82
INSERT INTO t1 VALUES ( '67', '21', '412.0000000000', '412.0000000000', 'Niiske', '9869055', '16777215');
--#
-- source: t/type_decimal.test:85
INSERT INTO t1 VALUES ( '70', '21', '416.0000000000', '416.0000000000', 'Lumine!', '16711680', '11842740');
--#
-- source: t/type_decimal.test:86
INSERT INTO t1 VALUES ( '71', '38', '0.0000000000', '499.0000000000', '', NULL, '16711680');
--#
-- source: t/type_decimal.test:87
INSERT INTO t1 VALUES ( '72', '22', '-49.0000000000', '49.0000000000', '', NULL, '16777215');
--#
-- source: t/type_decimal.test:88
INSERT INTO t1 VALUES ( '73', '13', '0.0000000000', '9.9000000000', '', NULL, '16777215');
--#
-- source: t/type_decimal.test:89
INSERT INTO t1 VALUES ( '74', '13', '10.0000000000', '14.9000000000', '', NULL, '16770560');
--#
-- source: t/type_decimal.test:90
INSERT INTO t1 VALUES ( '75', '7', '0.0000000000', '50.0000000000', '', NULL, '16777215');
--#
-- source: t/type_decimal.test:91
INSERT INTO t1 VALUES ( '76', '18', '0.0000000000', '0.0000000000', '', NULL, '16777215');
--#
-- source: t/type_decimal.test:92
INSERT INTO t1 VALUES ( '77', '18', '0.1000000000', '10.0000000000', '', NULL, '16770560');
--#
-- source: t/type_decimal.test:93
INSERT INTO t1 VALUES ( '78', '19', '300.0000000000', '400.0000000000', '', NULL, '16777215');
--#
-- source: t/type_decimal.test:94
INSERT INTO t1 VALUES ( '79', '19', '0.0000000000', '299.0000000000', '', NULL, '16770560');
--#
-- source: t/type_decimal.test:95
INSERT INTO t1 VALUES ( '80', '23', '0.0000000000', '100.0000000000', '', NULL, '16777215');
--#
-- source: t/type_decimal.test:96
INSERT INTO t1 VALUES ( '81', '24', '0.0000000000', '200.0000000000', '', NULL, '16777215');
--#
-- source: t/type_decimal.test:97
INSERT INTO t1 VALUES ( '82', '26', '0.0000000000', '0.0000000000', '', NULL, '16777215');
--#
-- source: t/type_decimal.test:98
INSERT INTO t1 VALUES ( '83', '26', '0.1000000000', '5.0000000000', '', NULL, '16776960');
--#
-- source: t/type_decimal.test:99
INSERT INTO t1 VALUES ( '84', '21', '422.0000000000', '422.0000000000', 'Niiske', '9869055', '16777215');
--#
-- source: t/type_decimal.test:100
INSERT INTO t1 VALUES ( '85', '21', '411.0000000000', '411.0000000000', 'Saju hoiat.,kuiv!', '16777215', '13158600');
--#
-- source: t/type_decimal.test:102
INSERT INTO t1 VALUES ( '144', '16', '-49.0000000000', '-5.0000000000', '', NULL, '16777215');
--#
-- source: t/type_decimal.test:103
INSERT INTO t1 VALUES ( '88', '16', '2.0000000000', '49.0000000000', '', NULL, '16777215');
--#
-- source: t/type_decimal.test:106
INSERT INTO t1 VALUES ( '91', '21', '114.0000000000', '114.0000000000', 'Hoiatus, M+S!', '255', '13158600');
--#
-- source: t/type_decimal.test:108
INSERT INTO t1 VALUES ( '93', '21', '116.0000000000', '116.0000000000', 'Lumine!', '16711680', '11842740');
--#
-- source: t/type_decimal.test:109
INSERT INTO t1 VALUES ( '94', '21', '414.0000000000', '414.0000000000', 'Hoiatus, M+S!', '255', '13158600');
--#
-- source: t/type_decimal.test:113
INSERT INTO t1 VALUES ( '98', '21', '28.0000000000', '28.0000000000', 'Niiske ja sool', '9869055', '16777215');
--#
-- source: t/type_decimal.test:114
INSERT INTO t1 VALUES ( '99', '21', '118.0000000000', '118.0000000000', 'Hoiatus, N+S!', '9869055', '13158600');
--#
-- source: t/type_decimal.test:115
INSERT INTO t1 VALUES ( '100', '21', '418.0000000000', '418.0000000000', 'Hoiatus, N+S!', '9869055', '13158600');
--#
-- source: t/type_decimal.test:117
INSERT INTO t1 VALUES ( '102', '21', '428.0000000000', '428.0000000000', 'Hoiatus, N+S!', '9869055', '13158600');
--#
-- source: t/type_decimal.test:118
INSERT INTO t1 VALUES ( '103', '21', '432.0000000000', '432.0000000000', 'Hoiatus, niiske!', '7895240', '13158600');
--#
-- source: t/type_decimal.test:119
INSERT INTO t1 VALUES ( '104', '21', '421.0000000000', '421.0000000000', 'Saju hoiat.,kuiv!', '16777215', '13158600');
--#
-- source: t/type_decimal.test:121
INSERT INTO t1 VALUES ( '106', '21', '438.0000000000', '438.0000000000', 'Hoiatus, N+S!', '9869055', '13158600');
--#
-- source: t/type_decimal.test:122
INSERT INTO t1 VALUES ( '107', '21', '112.0000000000', '112.0000000000', 'Hoiatus, niiske!', '9869055', '13158600');
--#
-- source: t/type_decimal.test:124
INSERT INTO t1 VALUES ( '109', '21', '434.0000000000', '434.0000000000', 'Hoiatus, M+S!', '255', '13158600');
--#
-- source: t/type_decimal.test:125
INSERT INTO t1 VALUES ( '110', '21', '124.0000000000', '124.0000000000', 'Hoiatus, M+S!', '255', '13158600');
--#
-- source: t/type_decimal.test:126
INSERT INTO t1 VALUES ( '111', '21', '424.0000000000', '424.0000000000', 'Hoiatus, M+S!', '255', '13158600');
--#
-- source: t/type_decimal.test:128
INSERT INTO t1 VALUES ( '140', '15', '-49.0000000000', '-5.0000000000', '', '0', '16777215');
--#
-- source: t/type_decimal.test:129
INSERT INTO t1 VALUES ( '114', '21', '18.0000000000', '18.0000000000', 'Niiske ja sool', '9869055', '16777215');
--#
-- source: t/type_decimal.test:130
INSERT INTO t1 VALUES ( '115', '21', '122.0000000000', '122.0000000000', 'Hoiatus, niiske!', '9869055', '13158600');
--#
-- source: t/type_decimal.test:133
INSERT INTO t1 VALUES ( '121', '2', '95.0000000000', '100.0000000000', '', NULL, '15774720');
--#
-- source: t/type_decimal.test:134
INSERT INTO t1 VALUES ( '118', '2', '0.0000000000', '89.9000000000', '', NULL, '16777215');
--#
-- source: t/type_decimal.test:135
INSERT INTO t1 VALUES ( '119', '21', '16.0000000000', '16.0000000000', 'Lumine!', '16711680', '11842740');
--#
-- source: t/type_decimal.test:136
INSERT INTO t1 VALUES ( '120', '21', '26.0000000000', '26.0000000000', 'Lumine!', '16711680', '11842740');
--#
-- source: t/type_decimal.test:137
INSERT INTO t1 VALUES ( '122', '13', '15.0000000000', '50.0000000000', '', NULL, '15774720');
--#
-- source: t/type_decimal.test:138
INSERT INTO t1 VALUES ( '123', '5', '0.0000000000', '9.9000000000', '', NULL, '16777215');
--#
-- source: t/type_decimal.test:139
INSERT INTO t1 VALUES ( '124', '5', '10.0000000000', '14.9000000000', '', NULL, '16770560');
--#
-- source: t/type_decimal.test:140
INSERT INTO t1 VALUES ( '125', '5', '15.0000000000', '50.0000000000', '', NULL, '15774720');
--#
-- source: t/type_decimal.test:141
INSERT INTO t1 VALUES ( '126', '21', '128.0000000000', '128.0000000000', 'Hoiatus, N+S!', '9869055', '13158600');
--#
-- source: t/type_decimal.test:144
INSERT INTO t1 VALUES ( '129', '21', '126.0000000000', '126.0000000000', 'Lumine!', '16711680', '11842740');
--#
-- source: t/type_decimal.test:146
INSERT INTO t1 VALUES ( '131', '21', '316.0000000000', '316.0000000000', 'Lumine!', '16711680', '11842740');
--#
-- source: t/type_decimal.test:147
INSERT INTO t1 VALUES ( '132', '1', '0.0000000000', '1.9000000000', '', NULL, '16769024');
--#
-- source: t/type_decimal.test:148
INSERT INTO t1 VALUES ( '134', '3', '-50.0000000000', '50.0000000000', '', NULL, '16777215');
--#
-- source: t/type_decimal.test:149
INSERT INTO t1 VALUES ( '135', '8', '26.0000000000', '2000.0000000000', '', '9868950', '15774720');
--#
-- source: t/type_decimal.test:150
INSERT INTO t1 VALUES ( '136', '21', '426.0000000000', '426.0000000000', 'Lumine!', '16711680', '11842740');
--#
-- source: t/type_decimal.test:152
INSERT INTO t1 VALUES ( '138', '21', '121.0000000000', '121.0000000000', 'Kuiv', '13158600', '16777215');
--#
-- source: t/type_decimal.test:153
INSERT INTO t1 VALUES ( '139', '21', '326.0000000000', '326.0000000000', 'Lumine!', '16711680', '11842740');
--#
-- source: t/type_decimal.test:154
INSERT INTO t1 VALUES ( '143', '16', '-4.9000000000', '-0.1000000000', '', NULL, '15774720');
--#
-- source: t/type_decimal.test:155
INSERT INTO t1 VALUES ( '145', '15', '0.0000000000', '1.9000000000', '', '0', '16769024');
--#
-- source: t/type_decimal.test:156
INSERT INTO t1 VALUES ( '146', '16', '0.0000000000', '1.9000000000', '', '0', '16769024');
--#
-- source: t/type_decimal.test:157
select * from t1 where min_value<=1 and max_value>=-1 and datatype_id=16;
--#
-- source: t/type_decimal.test:158
select * from t1 where min_value<=-1 and max_value>=-1 and datatype_id=16;
--#
-- source: t/type_decimal.test:170
create table t1 (a decimal(10,2));
--#
-- source: t/type_decimal.test:171
insert into t1 values ("0.0"),("-0.0"),("+0.0"),("01.0"),("+01.0"),("-01.0");
--#
-- source: t/type_decimal.test:172
insert into t1 values ("-.1"),("+.1"),(".1");
--#
-- source: t/type_decimal.test:173
insert into t1 values ("00000000000001"),("+0000000000001"),("-0000000000001");
--#
-- source: t/type_decimal.test:174
insert into t1 values ("+111111111.11"),("111111111.11"),("-11111111.11");
--#
-- source: t/type_decimal.test:175
insert into t1 values ("-111111111.11"),("+1111111111.11"),("1111111111.11");
--#
-- source: t/type_decimal.test:176
insert into t1 values ("1e+1000"),("1e-1000"),("-1e+1000");
--#
-- source: t/type_decimal.test:177
insert into t1 values ("1e+4294967296"),("1e-4294967296");
--#
-- source: t/type_decimal.test:178
insert into t1 values ("1e+18446744073709551615"),("1e+18446744073709551616"),("1e-9223372036854775807"),("1e-9223372036854775809");
--#
-- source: t/type_decimal.test:179
insert into t1 values ("123.4e"),("123.4e+2"),("123.4e-2"),("123e1"),("123e+0");
--#
-- source: t/type_decimal.test:183
create table t1 (a decimal(10,2) unsigned);
--#
-- source: t/type_decimal.test:194
create table t1 (a decimal(10,2) zerofill);
--#
-- source: t/type_decimal.test:208
insert into t1 values (0.0),("-0.0"),(+0.0),(01.0),(+01.0),(-01.0);
--#
-- source: t/type_decimal.test:209
insert into t1 values (-.1),(+.1),(.1);
--#
-- source: t/type_decimal.test:210
insert into t1 values (00000000000001),(+0000000000001),(-0000000000001);
--#
-- source: t/type_decimal.test:211
insert into t1 values (+111111111.11),(111111111.11),(-11111111.11);
--#
-- source: t/type_decimal.test:212
insert into t1 values (-111111111.11),(+1111111111.11),(1111111111.11);
--#
-- source: t/type_decimal.test:213
insert into t1 values (1e+100),(1e-100),(-1e+100);
--#
-- source: t/type_decimal.test:214
insert into t1 values (123.4e0),(123.4e+2),(123.4e-2),(123e1),(123e+0);
--#
-- source: t/type_decimal.test:215
insert into t1 values (MID("987",1,2)),("987 "),("987.6e+2 ");
--#
-- source: t/type_decimal.test:223
create table t1 (a decimal);
--#
-- source: t/type_decimal.test:224
insert into t1 values (-99999999999999),(-1),('+1'),('01'),('+00000000000001'),('+12345678901'),(99999999999999);
--#
-- source: t/type_decimal.test:227
create table t1 (a decimal unsigned);
--#
-- source: t/type_decimal.test:228
insert into t1 values (-99999999999999),(-1),('+1'),('01'),('+00000000000001'),('+1234567890'),(99999999999999);
--#
-- source: t/type_decimal.test:231
create table t1 (a decimal zerofill);
--#
-- source: t/type_decimal.test:235
create table t1 (a decimal unsigned zerofill);
--#
-- source: t/type_decimal.test:241
create table t1(a decimal(10,0));
--#
-- source: t/type_decimal.test:242
insert into t1 values ("1e4294967295");
--#
-- source: t/type_decimal.test:245
insert into t1 values("1e4294967297");
--#
-- source: t/type_decimal.test:260
CREATE TABLE t1 (a_dec DECIMAL(0,11));
--#
-- source: t/type_decimal.test:266
create table t1(a decimal(7,3));
--#
-- source: t/type_decimal.test:267
insert into t1 values ('1'),('+1'),('-1'),('0000000001'),('+0000000001'),('-0000000001'),('10'),('+10'),('-10'),('0000000010'),('+0000000010'),('-0000000010'),('100'),('+100'),('-100'),('0000000100'),('+0000000100'),('-0000000100'),('1000'),('+1000'),('-1000'),('0000001000'),('+0000001000'),('-0000001000'),('10000'),('+10000'),('-10000'),('0000010000'),('+0000010000'),('-0000010000'),('100000'),('+100000'),('-100000'),('0000100000'),('+0000100000'),('-0000100000'),('1000000'),('+1000000'),('-1000000'),('0001000000'),('+0001000000'),('-0001000000'),('10000000'),('+10000000'),('-10000000'),('0010000000'),('+0010000000'),('-0010000000'),('100000000'),('+100000000'),('-100000000'),('0100000000'),('+0100000000'),('-0100000000'),('1000000000'),('+1000000000'),('-1000000000'),('1000000000'),('+1000000000'),('-1000000000');
--#
-- source: t/type_decimal.test:270
create table t1(a decimal(7,3) unsigned);
--#
-- source: t/type_decimal.test:274
create table t1(a decimal(7,3) zerofill);
--#
-- source: t/type_decimal.test:284
create table t1(a decimal(10,5), b decimal(10,1));
--#
-- source: t/type_decimal.test:285
insert into t1 values(123.12345, 123.12345);
--#
-- source: t/type_decimal.test:295
CREATE TABLE t1
(EMPNUM   CHAR(3) NOT NULL,
HOURS    DECIMAL(5));
--#
-- source: t/type_decimal.test:298
CREATE TABLE t2
(EMPNUM   CHAR(3) NOT NULL,
HOURS    BIGINT);
--#
-- source: t/type_decimal.test:302
INSERT INTO t1 VALUES ('E1',40);
--#
-- source: t/type_decimal.test:303
INSERT INTO t1 VALUES ('E8',NULL);
--#
-- source: t/type_decimal.test:304
INSERT INTO t2 VALUES ('E1',40);
--#
-- source: t/type_decimal.test:306
SELECT EMPNUM FROM t1 WHERE HOURS IN (SELECT HOURS FROM t2);
--#
-- source: t/type_decimal.test:307
SELECT EMPNUM FROM t1 WHERE HOURS IN (SELECT HOURS FROM t1);
--#
-- source: t/type_decimal.test:314
create table t1 (d decimal(64,0));
--#
-- source: t/type_decimal.test:318
create table t1 (d decimal(5));
--#
-- source: t/type_decimal.test:324
create table t1 (d decimal);
--#
-- source: t/type_decimal.test:331
create table t1 (d decimal(66,0));
--#
-- source: t/type_decimal.test:337
CREATE TABLE t1 (i INT, d1 DECIMAL(9,2), d2 DECIMAL(9,2));
--#
-- source: t/type_decimal.test:338
INSERT INTO t1 VALUES (1, 101.40, 21.40), (1, -80.00, 0.00),
(2, 0.00, 0.00), (2, -13.20, 0.00), (2, 59.60, 46.40),
(2, 30.40, 30.40), (3, 37.00, 7.40), (3, -29.60, 0.00),
(4, 60.00, 15.40), (4, -10.60, 0.00), (4, -34.00, 0.00),
(5, 33.00, 0.00), (5, -25.80, 0.00), (5, 0.00, 7.20),
(6, 0.00, 0.00), (6, -51.40, 0.00);
--#
-- source: t/type_decimal.test:345
SELECT i, SUM(d1) AS a, SUM(d2) AS b FROM t1 GROUP BY i HAVING a <> b;
--#
-- source: t/type_decimal.test:346
SELECT i, ROUND(SUM(d1), 2) AS a, ROUND(SUM(d2), 2) AS b FROM t1 GROUP BY i
HAVING a <> b;
--#
-- source: t/type_decimal.test:355
create table t1 (c1 varchar(100), c2 longtext);
--#
-- source: t/type_decimal.test:356
insert into t1 set c1= 'non PS, 1.0 as constant', c2=1.0;
--#
-- source: t/type_decimal.test:360
insert into t1 set c1='non PS, 1.0 in parameter', c2=@a;
--#
-- source: t/type_decimal.test:374
create table t1 (
  strippedproductid char(15) not null default '',
  zlevelprice decimal(10,2) default null,
  primary key (strippedproductid)
);
--#
-- source: t/type_decimal.test:380
create table t2 (
  productid char(15) not null default '',
  zlevelprice char(21) default null,
  primary key (productid)
);
--#
-- source: t/type_decimal.test:386
insert into t1 values ('002trans','49.99');
--#
-- source: t/type_decimal.test:387
insert into t1 values ('003trans','39.98');
--#
-- source: t/type_decimal.test:388
insert into t1 values ('004trans','31.18');
--#
-- source: t/type_decimal.test:390
insert INTO t2 SELECT * FROM t1;
--#
-- source: t/type_decimal.test:398
create table t1 (f1 decimal(5));
--#
-- source: t/type_decimal.test:399
insert into t1 values (40);
--#
-- source: t/type_decimal.test:401
select f1 from t1 where f1 in (select f1 from t1);
--#
-- source: t/type_decimal.test:407
create table t1 as
 select from_days(s) as date,t
 from (select 1 as s,'t' as t union select null, null ) as sub1;
--#
-- source: t/type_decimal.test:410
select group_concat(t) from t1 group by week(date)/10;
--#
-- source: t/type_decimal.test:417
CREATE TABLE t1 (
  qty decimal(16,6) default NULL, 
  dps tinyint(3) unsigned default NULL 
);
--#
-- source: t/type_decimal.test:421
INSERT INTO t1 VALUES (1.1325,3);
--#
-- source: t/type_decimal.test:423
SELECT ROUND(qty,3), dps, ROUND(qty,dps) FROM t1;
--#
-- source: t/type_decimal.test:431
create table t1 (c1 decimal(10,6));
--#
-- source: t/type_decimal.test:432
insert into t1 (c1) values (9.99e-4);
--#
-- source: t/type_decimal.test:433
insert into t1 (c1) values (9.98e-4);
--#
-- source: t/type_decimal.test:434
insert into t1 (c1) values (0.000999);
--#
-- source: t/type_decimal.test:435
insert into t1 (c1) values (cast(9.99e-4 as decimal(10,6)));
--#
-- source: t/type_decimal.test:444
SELECT 1 % .123456789123456789123456789123456789123456789123456789123456789123456789123456789 AS '%';
--#
-- source: t/type_decimal.test:445
SELECT MOD(1, .123456789123456789123456789123456789123456789123456789123456789123456789123456789) AS 'MOD()';
--#
-- source: t/type_decimal.test:450
create table t1 (f1 decimal(6,6),f2 decimal(6,6) zerofill);
--#
-- source: t/type_decimal.test:451
insert into t1 values (-0.123456,0.123456);
--#
-- source: t/type_decimal.test:452
select group_concat(f1),group_concat(f2) from t1;
--#
-- source: t/type_decimal.test:458
create table t1 (
  ua_id decimal(22,0) not null,
  ua_invited_by_id decimal(22,0) default NULL,
  primary key(ua_id)
);
--#
-- source: t/type_decimal.test:463
insert into t1 values (123, NULL), (456, NULL);
--#
-- source: t/type_decimal.test:466
select * from t1 where ua_invited_by_id not in (select ua_id from t1);
--#
-- source: t/type_decimal.test:477
CREATE TABLE t1( a NUMERIC, b INT );
--#
-- source: t/type_decimal.test:478
INSERT INTO t1 VALUES (123456, 40), (123456, 40);
--#
-- source: t/type_decimal.test:479
SELECT TRUNCATE( a, b ) AS c FROM t1 ORDER BY c;
--#
-- source: t/type_decimal.test:480
SELECT ROUND( a, b ) AS c FROM t1 ORDER BY c;
--#
-- source: t/type_decimal.test:481
SELECT ROUND( a, 100 ) AS c FROM t1 ORDER BY c;
--#
-- source: t/type_decimal.test:483
CREATE TABLE t2( a NUMERIC, b INT );
--#
-- source: t/type_decimal.test:484
INSERT INTO t2 VALUES (123456, 100);
--#
-- source: t/type_decimal.test:485
SELECT TRUNCATE( a, b ) AS c FROM t2 ORDER BY c;
--#
-- source: t/type_decimal.test:486
SELECT ROUND( a, b ) AS c FROM t2 ORDER BY c;
--#
-- source: t/type_decimal.test:488
CREATE TABLE t3( a DECIMAL, b INT );
--#
-- source: t/type_decimal.test:489
INSERT INTO t3 VALUES (123456, 40), (123456, 40);
--#
-- source: t/type_decimal.test:490
SELECT TRUNCATE( a, b ) AS c FROM t3 ORDER BY c;
--#
-- source: t/type_decimal.test:491
SELECT ROUND( a, b ) AS c FROM t3 ORDER BY c;
--#
-- source: t/type_decimal.test:492
SELECT ROUND( a, 100 ) AS c FROM t3 ORDER BY c;
--#
-- source: t/type_decimal.test:494
CREATE TABLE t4( a DECIMAL, b INT );
--#
-- source: t/type_decimal.test:495
INSERT INTO t4 VALUES (123456, 40), (123456, 40);
--#
-- source: t/type_decimal.test:496
SELECT TRUNCATE( a, b ) AS c FROM t4 ORDER BY c;
--#
-- source: t/type_decimal.test:497
SELECT ROUND( a, b ) AS c FROM t4 ORDER BY c;
--#
-- source: t/type_decimal.test:498
SELECT ROUND( a, 100 ) AS c FROM t4 ORDER BY c;
--#
-- source: t/type_decimal.test:501
INSERT INTO t1 VALUES (1234567890, 20), (999.99, 5);
--#
-- source: t/type_decimal.test:507
select round(a,b) as c from t1 order by c;
--#
-- source: t/type_decimal.test:515
CREATE TABLE t1( a DECIMAL(4, 3), b INT );
--#
-- source: t/type_decimal.test:516
INSERT INTO t1 VALUES ( 1, 5 ), ( 2, 4 ), ( 3, 3 ), ( 4, 2 ), ( 5, 1 );
--#
-- source: t/type_decimal.test:517
SELECT a, b, ROUND( a, b ) AS c FROM t1 ORDER BY c;
--#
-- source: t/type_decimal.test:518
SELECT a, b, ROUND( a, b ) AS c FROM t1 ORDER BY c DESC;
--#
-- source: t/type_decimal.test:520
CREATE TABLE t2 ( a INT, b INT, c DECIMAL(5, 4) );
--#
-- source: t/type_decimal.test:522
INSERT INTO t2 VALUES ( 0, 1, 1.2345 ), ( 1, 2, 1.2345 ),
                      ( 3, 3, 1.2345 ), ( 2, 4, 1.2345 );
--#
-- source: t/type_decimal.test:525
SELECT a, b, MAX(ROUND(c, a)) 
FROM t2 
GROUP BY a, b 
ORDER BY b;
--#
-- source: t/type_decimal.test:530
SELECT a, b, ROUND(c, a) 
FROM t2;
--#
-- source: t/type_decimal.test:533
CREATE TABLE t3( a INT, b DECIMAL(6, 3) );
--#
-- source: t/type_decimal.test:534
INSERT INTO t3 VALUES( 0, 1.5 );
--#
-- source: t/type_decimal.test:535
SELECT ROUND( b, a ) FROM t3;
--#
-- source: t/type_decimal.test:537
CREATE TABLE t4( a INT, b DECIMAL( 12, 0) );
--#
-- source: t/type_decimal.test:538
INSERT INTO t4 VALUES( -9, 1.5e9 );
--#
-- source: t/type_decimal.test:539
SELECT ROUND( b, a ) FROM t4;
--#
-- source: t/type_decimal.test:541
CREATE TABLE t5( a INT, b DECIMAL( 13, 12 ) );
--#
-- source: t/type_decimal.test:542
INSERT INTO t5 VALUES( 0, 1.5 );
--#
-- source: t/type_decimal.test:543
INSERT INTO t5 VALUES( 9, 1.5e-9 );
--#
-- source: t/type_decimal.test:544
SELECT ROUND( b, a ) FROM t5;
--#
-- source: t/type_decimal.test:546
CREATE TABLE t6( a INT );
--#
-- source: t/type_decimal.test:547
INSERT INTO t6 VALUES( 6 / 8 );
--#
-- source: t/type_decimal.test:550
SELECT ROUND(20061108085411.000002);
--#
-- source: t/type_decimal.test:557
create table t1(`c` decimal(9,2));
--#
-- source: t/type_decimal.test:558
insert into t1 values (300),(201.11);
--#
-- source: t/type_decimal.test:560
select max(case 1 when 1 then c else null end) from t1 group by c;
--#
-- source: t/type_decimal.test:575
SELECT b FROM t1 JOIN t2 WHERE CONVERT(a, DECIMAL)|CONVERT(b, DECIMAL);
--#
-- source: t/type_decimal.test:581
CREATE TABLE t1 (col0 INTEGER, col1 REAL);
--#
-- source: t/type_decimal.test:582
CREATE TABLE t2 (col0 INTEGER);
--#
-- source: t/type_decimal.test:583
INSERT INTO t1 VALUES (0, 0.0), (NULL, NULL);
--#
-- source: t/type_decimal.test:587
SELECT 1 FROM t1 
JOIN
( 
  SELECT t2.col0 FROM t2 RIGHT JOIN t1 USING(col0) 
  GROUP BY t2.col0
) AS subq  
WHERE t1.col1 + CAST(subq.col0 AS DECIMAL);
--#
-- source: t/type_decimal.test:596
SELECT 1 FROM t1 
JOIN
( 
  SELECT t2.col0 FROM t2 RIGHT JOIN t1 USING(col0) 
  GROUP BY t2.col0
) AS subq  
WHERE CONCAT(t1.col1, CAST(subq.col0 AS DECIMAL));
--#
-- source: t/type_decimal.test:610
SELECT CAST(9.9 AS SIGNED INTEGER) AS f;
--#
-- source: t/type_decimal.test:625
SELECT 1/3, 1/3 = 0.3333, 1/3 = 0.333333333;
--#
-- source: t/type_decimal.test:626
SELECT 2/3, 2/3 = 0.6667, 2/3 = 0.666666666;
--#
-- source: t/type_decimal.test:647
CREATE TABLE t1(c0 DECIMAL);
--#
-- source: t/type_decimal.test:648
INSERT INTO t1(c0) VALUES(123);
--#
-- source: t/type_decimal.test:649
SELECT c0 IN (1, - (NULL > CAST(-1147964344 AS DECIMAL))) FROM t1;
--#
-- source: t/type_decimal.test:650
SELECT c0 IN (1, - (NULL > -1147964344)) FROM t1;
--#
-- source: t/type_decimal.test:651
SELECT c0 IN (1, - (NULL > 1.0E0)) FROM t1;
--#
-- source: t/type_decimal.test:660
CREATE TABLE t2(c0 DECIMAL(10,0) UNIQUE);
--#
-- source: t/type_decimal.test:661
INSERT INTO t2(c0) VALUES(0.010117779858519138), (NULL);
--#
-- source: t/type_decimal.test:663
SELECT c0
FROM t2
WHERE NOT ((c0 BETWEEN c0 AND c0) IS TRUE) AND
      c0 <> IFNULL(-2022419930, c0)
ORDER BY c0 IS NULL, c0;
--#
-- source: t/type_enum.test:9
DROP TABLE if exists t1;
--#
-- source: t/type_enum.test:17
select field from t1 group by field;
--#
-- source: t/type_enum.test:24
create table t1 (a enum (' ','a','b') not null);
--#
-- source: t/type_enum.test:30
create table t1 (a enum (' ','a','b ') not null default 'b ');
--#
-- source: t/type_enum.test:41
create table t1 (a enum ('0','1'));
--#
-- source: t/type_enum.test:42
insert into t1 set a='foobar';
--#
-- source: t/type_enum.test:44
update t1 set a = replace(a,'x','y');
--#
-- source: t/type_enum.test:83
CREATE TABLE t1 (c enum('a', 'A') BINARY);
--#
-- source: t/type_enum.test:84
INSERT INTO t1 VALUES ('a'),('A');
--#
-- source: t/type_enum.test:88
CREATE TABLE t1 (c enum('ae','oe','ue','ss') collate latin1_german2_ci);
--#
-- source: t/type_enum.test:133
create table t1 (a enum ('Y','N') CHARACTER SET utf8mb3 COLLATE utf8mb3_bin);
--#
-- source: t/type_enum.test:134
insert into t1 values ('Y');
--#
-- source: t/type_enum.test:135
alter table t1 add b set ('Y','N') CHARACTER SET utf8mb3 COLLATE utf8mb3_bin;
--#
-- source: t/type_enum.test:136
alter table t1 add c enum ('Y','N') CHARACTER SET utf8mb3 COLLATE utf8mb3_bin;
--#
-- source: t/type_enum.test:145
create table t1 (a enum('x','y') default 'x');
--#
-- source: t/type_enum.test:150
create table t1 (a set('x','y') default 'x');
--#
-- source: t/type_enum.test:177
create table t1(denormal enum('E','F','E,F','F,E') NOT NULL DEFAULT'E');
--#
-- source: t/type_enum.test:196
CREATE TABLE t1 (
  id INT AUTO_INCREMENT PRIMARY KEY,
  c1 ENUM('a', '', 'b')
);
--#
-- source: t/type_enum.test:200
INSERT INTO t1 (c1) VALUES (0), ('a'), (''), ('b');
--#
-- source: t/type_enum.test:202
SELECT id, c1 + 0, c1 FROM t1;
--#
-- source: t/type_enum.test:215
create table t1(f1 set('a','b'), index(f1));
--#
-- source: t/type_enum.test:216
insert into t1 values(''),(''),('a'),('b');
--#
-- source: t/type_enum.test:217
select * from t1 where f1='';
--#
-- source: t/type_enum.test:225
CREATE TABLE t1 (c1 ENUM('a', '', 'b'));
--#
-- source: t/type_enum.test:226
INSERT INTO t1 (c1) VALUES ('b');
--#
-- source: t/type_enum.test:227
INSERT INTO t1 (c1) VALUES ('');
--#
-- source: t/type_enum.test:228
INSERT INTO t1 (c1) VALUES (0);
--#
-- source: t/type_enum.test:233
SELECT c1 + 0, COUNT(c1) FROM t1 GROUP BY c1;
--#
-- source: t/type_enum.test:237
SELECT c1 + 0 FROM t2;
--#
-- source: t/type_enum.test:245
CREATE TABLE t1(a enum('a','b','c','d'));
--#
-- source: t/type_enum.test:246
INSERT INTO t1 VALUES (4),(1),(0),(3);
--#
-- source: t/type_enum.test:254
EXPLAIN SELECT a FROM t1 WHERE a=0;
--#
-- source: t/type_enum.test:312
select ROUTINE_SCHEMA, ROUTINE_NAME, ROUTINE_TYPE
  from INFORMATION_SCHEMA.ROUTINES
  where ROUTINE_TYPE = 'FUNCTION'
  order by  ROUTINE_SCHEMA, ROUTINE_NAME;
--#
-- source: t/type_enum.test:324
CREATE TABLE grants (
  USER char(32),
  HOST char(60),
  PRIV char(32),
  WITH_GRANT_OPTION enum('N','Y'),
  PRIMARY KEY (WITH_GRANT_OPTION,`USER`,`HOST`, `PRIV`)
) engine innodb;
--#
-- source: t/type_enum.test:332
insert into grants values ('mysql.session','localhost','PERSIST_RO_VARIABLES_ADMIN','N');
--#
-- source: t/type_enum.test:333
insert into grants values ('mysql.session','localhost','SESSION_VARIABLES_ADMIN','N');
--#
-- source: t/type_enum.test:334
insert into grants values ('mysql.session','localhost','SYSTEM_VARIABLES_ADMIN','N');
--#
-- source: t/type_enum.test:335
insert into grants values ('root','localhost','AXA_RECOVER_ADMIN','Y');
--#
-- source: t/type_enum.test:336
insert into grants values ('root','localhost','BXA_RECOVER_ADMIN','Y');
--#
-- source: t/type_enum.test:337
insert into grants values ('root','localhost','CXA_RECOVER_ADMIN','Y');
--#
-- source: t/type_enum.test:338
insert into grants values ('root','localhost','DXA_RECOVER_ADMIN','Y');
--#
-- source: t/type_enum.test:339
insert into grants values ('root','localhost','EXA_RECOVER_ADMIN','Y');
--#
-- source: t/type_enum.test:340
insert into grants values ('root','localhost','FXA_RECOVER_ADMIN','Y');
--#
-- source: t/type_enum.test:341
insert into grants values ('root','localhost','GXA_RECOVER_ADMIN','Y');
--#
-- source: t/type_enum.test:342
insert into grants values ('root','localhost','HXA_RECOVER_ADMIN','Y');
--#
-- source: t/type_enum.test:343
insert into grants values ('root','localhost','IXA_RECOVER_ADMIN','Y');
--#
-- source: t/type_enum.test:344
insert into grants values ('root','localhost','JXA_RECOVER_ADMIN','Y');
--#
-- source: t/type_enum.test:345
insert into grants values ('root','localhost','KXA_RECOVER_ADMIN','Y');
--#
-- source: t/type_enum.test:346
insert into grants values ('root','localhost','LXA_RECOVER_ADMIN','Y');
--#
-- source: t/type_enum.test:347
insert into grants values ('root','localhost','MXA_RECOVER_ADMIN','Y');
--#
-- source: t/type_enum.test:348
insert into grants values ('root','localhost','XA_RECOVER_ADMIN','Y');
--#
-- source: t/type_enum.test:358
EXPLAIN SELECT COUNT(*) FROM grants WHERE priv = 'XA_RECOVER_ADMIN';
--#
-- source: t/type_enum.test:360
SELECT COUNT(*) FROM grants WHERE priv = 'XA_RECOVER_ADMIN';
--#
-- source: t/type_enum.test:362
drop table grants;
--#
-- source: t/type_enum.test:373
CREATE TABLE t_enum (
  b enum('N','Y')
);
--#
-- source: t/type_enum.test:376
INSERT IGNORE INTO t_enum (b) SELECT a from t_double;
--#
-- source: t/type_enum.test:377
SELECT b FROM t_enum;
--#
-- source: t/type_enum.test:379
DROP TABLE t_double, t_enum;
--#
-- source: t/type_enum.test:385
CREATE TABLE t(e ENUM('a', 'b'));
--#
-- source: t/type_enum.test:386
SELECT LEAD(e) OVER () FROM t GROUP BY ROLLUP(e) EXCEPT SELECT 1;
--#
-- source: t/type_enum.test:387
SELECT LAG(e) OVER () FROM t GROUP BY ROLLUP(e) EXCEPT SELECT 1;
--#
-- source: t/type_enum.test:388
SELECT LEAST(e, NULL) FROM t GROUP BY ROLLUP(e) EXCEPT SELECT 1;
--#
-- source: t/type_enum.test:389
SELECT GREATEST(e, NULL) FROM t GROUP BY ROLLUP(e) EXCEPT SELECT 1;
--#
-- source: t/type_enum.test:390
SELECT IF(e='a', e, NULL) FROM t GROUP BY ROLLUP(e) EXCEPT SELECT 1;
--#
-- source: t/type_enum.test:391
SELECT COALESCE(e, NULL) FROM t GROUP BY ROLLUP(e) EXCEPT SELECT 1;
--#
-- source: t/type_float.test:9
SELECT 10,10.0,10.,.1e+2,100.0e-1;
--#
-- source: t/type_float.test:10
SELECT 6e-16, -6e-16, --6e-16, -6e-16+1.000000;
--#
-- source: t/type_float.test:11
SELECT 1e1,1.e1,1.0e1,1e+1,1.e+1,1.0e+1,1e-1,1.e-1,1.0e-1;
--#
-- source: t/type_float.test:12
SELECT 0.001e+1,0.001e-1, -0.001e+01,-0.001e-01;
--#
-- source: t/type_float.test:13
SELECT 123.23E+02,-123.23E-02,"123.23E+02"+0.0,"-123.23E-02"+0.0;
--#
-- source: t/type_float.test:14
SELECT 2147483647E+02,21474836.47E+06;
--#
-- source: t/type_float.test:16
create table t1 (f1 float(24),f2 float(52));
--#
-- source: t/type_float.test:18
insert into t1 values(10,10),(1e+5,1e+5),(1234567890,1234567890),(1e+10,1e+10),(1e+15,1e+15),(1e+20,1e+20),(1e+50,1e+50),(1e+150,1e+150);
--#
-- source: t/type_float.test:19
insert into t1 values(-10,-10),(1e-5,1e-5),(1e-10,1e-10),(1e-15,1e-15),(1e-20,1e-20),(1e-50,1e-50),(1e-150,1e-150);
--#
-- source: t/type_float.test:23
create table t1 (datum double);
--#
-- source: t/type_float.test:24
insert into t1 values (0.5),(1.0),(1.5),(2.0),(2.5);
--#
-- source: t/type_float.test:26
select * from t1 where datum < 1.5;
--#
-- source: t/type_float.test:27
select * from t1 where datum > 1.5;
--#
-- source: t/type_float.test:28
select * from t1 where datum = 1.5;
--#
-- source: t/type_float.test:31
create table t1 (a  decimal(7,3) not null, key (a));
--#
-- source: t/type_float.test:32
insert into t1 values ("0"),("-0.00"),("-0.01"),("-0.002"),("1");
--#
-- source: t/type_float.test:34
select min(a) from t1;
--#
-- source: t/type_float.test:41
create table t1 (c1 double, c2 varchar(20));
--#
-- source: t/type_float.test:42
insert t1 values (121,"16");
--#
-- source: t/type_float.test:43
select c1 + c1 * (c2 / 100) as col from t1;
--#
-- source: t/type_float.test:44
create table t2 select c1 + c1 * (c2 / 100) as col1, round(c1, 5) as col2, round(c1, 35) as col3, sqrt(c1*1e-15) col4 from t1;
--#
-- source: t/type_float.test:56
create table t1 (a float);
--#
-- source: t/type_float.test:58
select max(a),min(a),avg(a) from t1;
--#
-- source: t/type_float.test:65
create table t1 (f float, f2 float(24), f3 float(6,2), d double, d2 float(53), d3 double(10,3), de decimal, de2 decimal(6), de3 decimal(5,2), n numeric, n2 numeric(8), n3 numeric(7,6));
--#
-- source: t/type_float.test:76
create table t1 (a float(200,100), b double(200,100));
--#
-- source: t/type_float.test:81
create table t1 (c20 char);
--#
-- source: t/type_float.test:82
insert into t1 values (5000.0);
--#
-- source: t/type_float.test:83
insert into t1 values (0.5e4);
--#
-- source: t/type_float.test:89
create table t1 (f float(54));
--#
-- source: t/type_float.test:95
create table t1 (d1 double, d2 double unsigned);
--#
-- source: t/type_float.test:96
insert into t1 set d1 = -1.0;
--#
-- source: t/type_float.test:97
update t1 set d2 = d1;
--#
-- source: t/type_float.test:103
create table t1 (f float(4,3));
--#
-- source: t/type_float.test:104
insert into t1 values (-11.0),(-11),("-11"),(11.0),(11),("11");
--#
-- source: t/type_float.test:107
create table t1 (f double(4,3));
--#
-- source: t/type_float.test:113
create table t1 (c char(20));
--#
-- source: t/type_float.test:114
insert into t1 values (5e-28);
--#
-- source: t/type_float.test:117
create table t1 (c char(6));
--#
-- source: t/type_float.test:118
insert into t1 values (2e5),(2e6),(2e-4),(2e-5);
--#
-- source: t/type_float.test:125
create table t1 (d double(10,1));
--#
-- source: t/type_float.test:126
create table t2 (d double(10,9));
--#
-- source: t/type_float.test:127
insert into t1 values ("100000000.0");
--#
-- source: t/type_float.test:128
insert into t2 values ("1.23456780");
--#
-- source: t/type_float.test:129
create table t3 select * from t2 union select * from t1;
--#
-- source: t/type_float.test:141
create table t1 select  105213674794682365.00 + 0.0 x;
--#
-- source: t/type_float.test:146
create table t1 select 0.0 x;
--#
-- source: t/type_float.test:148
create table t2 select 105213674794682365.00 y;
--#
-- source: t/type_float.test:150
create table t3 select x+y a from t1,t2;
--#
-- source: t/type_float.test:159
select 1e-308, 1.00000001e-300, 100000000e-300;
--#
-- source: t/type_float.test:162
select 10e307;
--#
-- source: t/type_float.test:167
create table t1(a int, b double(8, 2));
--#
-- source: t/type_float.test:168
insert into t1 values
(1, 28.50), (1, 121.85), (1, 157.23), (1, 1351.00), (1, -1965.35), (1, 81.75), 
(1, 217.08), (1, 7.94), (4, 96.07), (4, 6404.65), (4, -6500.72), (2, 100.00),
(5, 5.00), (5, -2104.80), (5, 2033.80), (5, 0.07), (5, 65.93),
(3, -4986.24), (3, 5.00), (3, 4857.34), (3, 123.74), (3,  0.16),
(6, -1695.31), (6, 1003.77), (6, 499.72), (6, 191.82);
--#
-- source: t/type_float.test:175
explain select sum(b) s from t1 group by a;
--#
-- source: t/type_float.test:177
select sum(b) s from t1 group by a;
--#
-- source: t/type_float.test:179
select sum(b) s from t1 group by a having s <> 0;
--#
-- source: t/type_float.test:181
select sum(b) s from t1 group by a having s <> 0 order by s;
--#
-- source: t/type_float.test:183
select sum(b) s from t1 group by a having s <=> 0;
--#
-- source: t/type_float.test:185
select sum(b) s from t1 group by a having s <=> 0 order by s;
--#
-- source: t/type_float.test:208
create table t1 (s1 float(0,2));
--#
-- source: t/type_float.test:210
create table t1 (s1 float(1,2));
--#
-- source: t/type_float.test:216
CREATE TABLE t1 (
  f1 real zerofill,
  f2 double zerofill,
  f3 float zerofill);
--#
-- source: t/type_float.test:220
INSERT INTO t1 VALUES ( 0.314152e+1, 0.314152e+1, 0.314152e+1);
--#
-- source: t/type_float.test:224
select f1, f2, f3 FROM t1;
--#
-- source: t/type_float.test:232
create table t1 (f1 double(200, 0));
--#
-- source: t/type_float.test:233
insert into t1 values (1e199), (-1e199);
--#
-- source: t/type_float.test:234
insert into t1 values (1e200), (-1e200);
--#
-- source: t/type_float.test:235
insert into t1 values (2e200), (-2e200);
--#
-- source: t/type_float.test:236
select f1 + 0e0 from t1;
--#
-- source: t/type_float.test:239
create table t1 (f1 float(30, 0));
--#
-- source: t/type_float.test:240
insert into t1 values (1e29), (-1e29);
--#
-- source: t/type_float.test:241
insert into t1 values (1e30), (-1e30);
--#
-- source: t/type_float.test:242
insert into t1 values (2e30), (-2e30);
--#
-- source: t/type_float.test:251
insert into t1 values (2e6),(2e-5);
--#
-- source: t/type_float.test:259
CREATE TABLE d1 (d DOUBLE);
--#
-- source: t/type_float.test:260
INSERT INTO d1 VALUES (1.7976931348623157E+308);
--#
-- source: t/type_float.test:261
SELECT * FROM d1;
--#
-- source: t/type_float.test:263
INSERT INTO d1 VALUES (1.79769313486232e+308);
--#
-- source: t/type_float.test:265
DROP TABLE d1;
--#
-- source: t/type_float.test:272
create table t1 (a char(20));
--#
-- source: t/type_float.test:273
insert into t1 values (1.225e-05);
--#
-- source: t/type_float.test:282
create table t1(d double, u bigint unsigned);
--#
-- source: t/type_float.test:284
insert into t1(d) values (9.22337203685479e18),
                         (1.84e19);
--#
-- source: t/type_float.test:287
update t1 set u = d;
--#
-- source: t/type_float.test:288
select u from t1;
--#
-- source: t/type_float.test:296
CREATE TABLE t1 (f1 DOUBLE);
--#
-- source: t/type_float.test:297
INSERT INTO t1 VALUES(-1.79769313486231e+308);
--#
-- source: t/type_float.test:311
select format(-1.7976931348623157E+307,256) as foo;
--#
-- source: t/type_float.test:312
select least(-1.1111111111111111111111111,
             - group_concat(1.7976931348623157E+308)) as foo;
--#
-- source: t/type_float.test:324
select format(truncate('1.7976931348623157E+308',-12),1,'fr_BE') as foo;
--#
-- source: t/type_float.test:331
CREATE TABLE t1 (f FLOAT);
--#
-- source: t/type_float.test:332
INSERT INTO t1 VALUES ('1.');
--#
-- source: t/type_float.test:333
INSERT INTO t1 VALUES ('2.0.');
--#
-- source: t/type_float.test:334
INSERT INTO t1 VALUES ('.');
--#
-- source: t/type_float.test:335
SELECT * FROM t1 ORDER BY f;
--#
-- source: t/type_float.test:344
CREATE TABLE t5u(c1 FLOAT(58,0) UNSIGNED NOT NULL);
--#
-- source: t/type_float.test:348
INSERT INTO t5u VALUES('1e+52');
--#
-- source: t/type_float.test:350
INSERT INTO t5s VALUES('-1e+52');
--#
-- source: t/type_float.test:352
SELECT * from t5u;
--#
-- source: t/type_float.test:353
SELECT * from t5s;
--#
-- source: t/type_float.test:355
DROP TABLE t5u, t5s;
--#
-- source: t/type_float.test:365
CREATE TABLE t1(a FLOAT PRIMARY KEY AUTO_INCREMENT);
--#
-- source: t/type_float.test:367
CREATE TABLE t2(a FLOAT);
--#
-- source: t/type_float.test:372
CREATE TABLE t3(a INT PRIMARY KEY);
--#
-- source: t/type_float.test:378
DROP TABLE t2, t3;
--#
-- source: t/type_float.test:384
CREATE TABLE t1(a DOUBLE PRIMARY KEY AUTO_INCREMENT);
--#
-- source: t/type_float.test:387
CREATE TABLE t2(a DOUBLE);
--#
-- source: t/type_float.test:404
CREATE TABLE t1(a FLOAT(255,0));
--#
-- source: t/type_float.test:409
CREATE TABLE t4(a FLOAT);
--#
-- source: t/type_float.test:411
CREATE TABLE t5(a INT PRIMARY KEY);
--#
-- source: t/type_float.test:412
ALTER TABLE t5 ADD COLUMN b FLOAT(255,0);
--#
-- source: t/type_float.test:414
CREATE TABLE t6(a FLOAT(12));
--#
-- source: t/type_float.test:415
DROP TABLE t6, t5, t4, t3, t2, t1;
--#
-- source: t/type_float.test:417
CREATE TABLE t1(a DOUBLE(42,12));
--#
-- source: t/type_float.test:422
CREATE TABLE t4(a DOUBLE);
--#
-- source: t/type_float.test:425
ALTER TABLE t5 ADD COLUMN b DOUBLE(42,12);
--#
-- source: t/type_float.test:426
DROP TABLE t5, t4, t3, t2, t1;
--#
-- source: t/type_float.test:428
CREATE TABLE t1(a DOUBLE PRECISION(42,12));
--#
-- source: t/type_float.test:436
ALTER TABLE t5 ADD COLUMN b DOUBLE PRECISION(42,12);
--#
-- source: t/type_float.test:439
CREATE TABLE t1(a REAL(42,12));
--#
-- source: t/type_float.test:444
CREATE TABLE t4(a REAL);
--#
-- source: t/type_float.test:447
ALTER TABLE t5 ADD COLUMN b REAL(42,12);
--#
-- source: t/type_float.test:453
CREATE PROCEDURE p1(IN a FLOAT(255,0), OUT b DOUBLE(12,3))
BEGIN
  SELECT 1 INTO b;
END||
delimiter ;||
DROP PROCEDURE p1;

--echo 
--echo 
--echo 

CREATE TABLE t1(a FLOAT UNSIGNED);

ALTER TABLE t1 ADD COLUMN b INT;
CREATE TABLE t2 LIKE t1;
CREATE TABLE t3 AS SELECT * FROM t1;
CREATE TABLE t4(a FLOAT);
ALTER TABLE t4 MODIFY COLUMN a FLOAT UNSIGNED;
CREATE TABLE t5(a INT PRIMARY KEY);
ALTER TABLE t5 ADD COLUMN b FLOAT UNSIGNED;
DROP TABLE t5, t4, t3, t2, t1;

CREATE TABLE t1(a DOUBLE UNSIGNED);

ALTER TABLE t1 ADD COLUMN b INT;
CREATE TABLE t2 LIKE t1;
CREATE TABLE t3 AS SELECT * FROM t1;
CREATE TABLE t4(a DOUBLE);
ALTER TABLE t4 MODIFY COLUMN a DOUBLE UNSIGNED;
CREATE TABLE t5(a INT PRIMARY KEY);
ALTER TABLE t5 ADD COLUMN b DOUBLE UNSIGNED;
DROP TABLE t5, t4, t3, t2, t1;

CREATE TABLE t1(a REAL UNSIGNED);

ALTER TABLE t1 ADD COLUMN b INT;
CREATE TABLE t2 LIKE t1;
CREATE TABLE t3 AS SELECT * FROM t1;
CREATE TABLE t4(a REAL);
ALTER TABLE t4 MODIFY COLUMN a REAL UNSIGNED;
CREATE TABLE t5(a INT PRIMARY KEY);
ALTER TABLE t5 ADD COLUMN b REAL UNSIGNED;
DROP TABLE t5, t4, t3, t2, t1;

CREATE TABLE t1(a DECIMAL(4,2) UNSIGNED);

ALTER TABLE t1 ADD COLUMN b INT;
CREATE TABLE t2 LIKE t1;
CREATE TABLE t3 AS SELECT * FROM t1;
CREATE TABLE t4(a DECIMAL(4,2));
ALTER TABLE t4 MODIFY COLUMN a DECIMAL(4,2) UNSIGNED;
CREATE TABLE t5(a INT PRIMARY KEY);
ALTER TABLE t5 ADD COLUMN b DECIMAL(4,2) UNSIGNED;
DROP TABLE t5, t4, t3, t2, t1;

CREATE FUNCTION f1(a FLOAT UNSIGNED) RETURNS DOUBLE UNSIGNED RETURN 1;
DROP FUNCTION f1;
delimiter;
--#
-- source: t/type_float.test:511
CREATE PROCEDURE p1(IN a FLOAT UNSIGNED, OUT b DOUBLE UNSIGNED)
BEGIN
  SELECT 1 INTO b;
END||
delimiter ;||
DROP PROCEDURE p1;
--#
-- source: t/type_float_myisam.test:17
CREATE TABLE t1 (
  reckey int unsigned NOT NULL,
  recdesc varchar(50) NOT NULL,
  PRIMARY KEY  (reckey)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
--#
-- source: t/type_float_myisam.test:22
INSERT INTO t1 VALUES (108, 'Has 108 as key');
--#
-- source: t/type_float_myisam.test:23
INSERT INTO t1 VALUES (109, 'Has 109 as key');
--#
-- source: t/type_float_myisam.test:24
select * from t1 where reckey=108;
--#
-- source: t/type_float_myisam.test:25
select * from t1 where reckey=1.08E2;
--#
-- source: t/type_float_myisam.test:26
select * from t1 where reckey=109;
--#
-- source: t/type_float_myisam.test:27
select * from t1 where reckey=1.09E2;
--#
-- source: t/type_nchar.test:11
create table t1 (c nchar(10));
--#
-- source: t/type_nchar.test:18
create table t1 (c national char(10));
--#
-- source: t/type_nchar.test:25
create table t1 (c national varchar(10));
--#
-- source: t/type_nchar.test:39
create table t1 (c nchar varchar(10));
--#
-- source: t/type_nchar.test:46
create table t1 (c national character varying(10));
--#
-- source: t/type_nchar.test:53
create table t1 (c nchar varying(10));
--#
-- source: t/type_newdecimal-big.test:15
CREATE PROCEDURE sp1()
BEGIN 
  DECLARE v1, v2, v3, v4 DECIMAL(28,12);
  DECLARE v3_2, v4_2 DECIMAL(28, 12);
  DECLARE counter INT;

  SET v1 = 1;
  SET v2 = 2;
  SET v3 = 1000000000000;
  SET v4 = 2000000000000;
  SET counter = 0;
  
  WHILE counter < 100000 DO
   SET v1 = v1 + 0.000000000001;
   SET v2 = v2 - 0.000000000001;
   SET v3 = v3 + 1;
   SET v4 = v4 - 1;
   SET counter = counter + 1; 
  END WHILE;

  SET v3_2 = v3 * 0.000000000001;
  SET v4_2 = v4 * 0.000000000001;

  SELECT v1, v2, v3, v3_2, v4, v4_2;
END//

call sp1()//






delimiter ;//

drop procedure sp1;
--#
-- source: t/type_newdecimal.test:11
select 1.1 IN (1.0, 1.2);
--#
-- source: t/type_newdecimal.test:12
select 1.1 IN (1.0, 1.2, 1.1, 1.4, 0.5);
--#
-- source: t/type_newdecimal.test:13
select 1.1 IN (1.0, 1.2, NULL, 1.4, 0.5);
--#
-- source: t/type_newdecimal.test:14
select 0.5 IN (1.0, 1.2, NULL, 1.4, 0.5);
--#
-- source: t/type_newdecimal.test:15
select 1 IN (1.11, 1.2, 1.1, 1.4, 1, 0.5);
--#
-- source: t/type_newdecimal.test:16
select 1 IN (1.11, 1.2, 1.1, 1.4, NULL, 0.5);
--#
-- source: t/type_newdecimal.test:21
select case 1.0 when 0.1 then "a" when 1.0 then "b" else "c" END;
--#
-- source: t/type_newdecimal.test:22
select case 0.1 when 0.1 then "a" when 1.0 then "b" else "c" END;
--#
-- source: t/type_newdecimal.test:23
select case 1 when 0.1 then "a" when 1.0 then "b" else "c" END;
--#
-- source: t/type_newdecimal.test:24
select case 1.0 when 0.1 then "a" when 1 then "b" else "c" END;
--#
-- source: t/type_newdecimal.test:25
select case 1.001 when 0.1 then "a" when 1 then "b" else "c" END;
--#
-- source: t/type_newdecimal.test:30
create table t1 (a decimal(6,3));
--#
-- source: t/type_newdecimal.test:31
insert into t1 values (1.0), (NULL), (0.1);
--#
-- source: t/type_newdecimal.test:33
select 0.1 in (1.0, 1.2, 1.1, a, 1.4, 0.5) from t1;
--#
-- source: t/type_newdecimal.test:39
create table t1 select if(1, 1.1, 1.2), if(0, 1.1, 1.2), if(0.1, 1.1, 1.2), if(0, 1, 1.1), if(0, NULL, 1.2), if(1, 0.22e1, 1.1), if(1E0, 1.1, 1.2);
--#
-- source: t/type_newdecimal.test:50
create table t1 select nullif(1.1, 1.1), nullif(1.1, 1.2), nullif(1.1, 0.11e1), nullif(1.0, 1), nullif(1, 1.0), nullif(1, 1.1);
--#
-- source: t/type_newdecimal.test:62
create table t1 (a decimal(4,2));
--#
-- source: t/type_newdecimal.test:67
create table t1 (a decimal(4,2) unsigned);
--#
-- source: t/type_newdecimal.test:78
insert into t1 values (18446744073709551615.0);
--#
-- source: t/type_newdecimal.test:79
insert into t1 values (9223372036854775808.0);
--#
-- source: t/type_newdecimal.test:80
insert into t1 values (-18446744073709551615.0);
--#
-- source: t/type_newdecimal.test:86
insert into t1 values (9999999999999999999999999.000);
--#
-- source: t/type_newdecimal.test:87
insert into t1 values (-1.0);
--#
-- source: t/type_newdecimal.test:99
create table t1 select round(15.4,-1), truncate(-5678.123451,-3), abs(-1.1), -(-1.1);
--#
-- source: t/type_newdecimal.test:110
select 1e10/0e0;
--#
-- source: t/type_newdecimal.test:111
create table wl1612 (col1 int, col2 decimal(38,10), col3 numeric(38,10));
--#
-- source: t/type_newdecimal.test:112
insert into wl1612 values(1,12345678901234567890.1234567890,12345678901234567890.1234567890);
--#
-- source: t/type_newdecimal.test:113
select * from wl1612;
--#
-- source: t/type_newdecimal.test:114
insert into wl1612 values(2,01234567890123456789.0123456789,01234567890123456789.0123456789);
--#
-- source: t/type_newdecimal.test:115
select * from wl1612 where col1=2;
--#
-- source: t/type_newdecimal.test:116
insert into wl1612 values(3,1234567890123456789012345678.0123456789,1234567890123456789012345678.0123456789);
--#
-- source: t/type_newdecimal.test:117
select * from wl1612 where col1=3;
--#
-- source: t/type_newdecimal.test:119
select col1/0 from wl1612;
--#
-- source: t/type_newdecimal.test:120
select col2/0 from wl1612;
--#
-- source: t/type_newdecimal.test:121
select col3/0 from wl1612;
--#
-- source: t/type_newdecimal.test:123
insert into wl1612 values(5,5000.0005,5000.0005);
--#
-- source: t/type_newdecimal.test:124
insert into wl1612 values(6,5000.0005,5000.0005);
--#
-- source: t/type_newdecimal.test:125
select sum(col2),sum(col3) from wl1612;
--#
-- source: t/type_newdecimal.test:128
insert into wl1612 values(7,500000.000005,500000.000005);
--#
-- source: t/type_newdecimal.test:129
insert into wl1612 values(8,500000.000005,500000.000005);
--#
-- source: t/type_newdecimal.test:130
select sum(col2),sum(col3) from wl1612 where col1>4;
--#
-- source: t/type_newdecimal.test:136
insert into wl1612 (col1, col2) values(9,1.01234567891);
--#
-- source: t/type_newdecimal.test:137
insert into wl1612 (col1, col2) values(10,1.01234567894);
--#
-- source: t/type_newdecimal.test:138
insert into wl1612 (col1, col2) values(11,1.01234567895);
--#
-- source: t/type_newdecimal.test:139
insert into wl1612 (col1, col2) values(12,1.01234567896);
--#
-- source: t/type_newdecimal.test:140
select col1,col2 from wl1612 where col1>8;
--#
-- source: t/type_newdecimal.test:142
insert into wl1612 (col1, col3) values(13,1.01234567891);
--#
-- source: t/type_newdecimal.test:143
insert into wl1612 (col1, col3) values(14,1.01234567894);
--#
-- source: t/type_newdecimal.test:144
insert into wl1612 (col1, col3) values(15,1.01234567895);
--#
-- source: t/type_newdecimal.test:145
insert into wl1612 (col1, col3) values(16,1.01234567896);
--#
-- source: t/type_newdecimal.test:146
select col1,col3 from wl1612 where col1>12;
--#
-- source: t/type_newdecimal.test:148
select col1 from wl1612 where col1>4 and col2=1.01234567891;
--#
-- source: t/type_newdecimal.test:151
select col1 from wl1612 where col1>4 and col2=1.0123456789;
--#
-- source: t/type_newdecimal.test:154
select col1 from wl1612 where col1>4 and col2<>1.0123456789;
--#
-- source: t/type_newdecimal.test:157
select col1 from wl1612 where col1>4 and col2<1.0123456789;
--#
-- source: t/type_newdecimal.test:160
select col1 from wl1612 where col1>4 and col2<=1.0123456789;
--#
-- source: t/type_newdecimal.test:163
select col1 from wl1612 where col1>4 and col2>1.0123456789;
--#
-- source: t/type_newdecimal.test:166
select col1 from wl1612 where col1>4 and col2>=1.0123456789;
--#
-- source: t/type_newdecimal.test:170
select col1 from wl1612 where col1>4 and col2=1.012345679;
--#
-- source: t/type_newdecimal.test:173
select col1 from wl1612 where col1>4 and col2<>1.012345679;
--#
-- source: t/type_newdecimal.test:176
select col1 from wl1612 where col1>4 and col3=1.01234567891;
--#
-- source: t/type_newdecimal.test:179
select col1 from wl1612 where col1>4 and col3=1.0123456789;
--#
-- source: t/type_newdecimal.test:182
select col1 from wl1612 where col1>4 and col3<>1.0123456789;
--#
-- source: t/type_newdecimal.test:185
select col1 from wl1612 where col1>4 and col3<1.0123456789;
--#
-- source: t/type_newdecimal.test:188
select col1 from wl1612 where col1>4 and col3<=1.0123456789;
--#
-- source: t/type_newdecimal.test:191
select col1 from wl1612 where col1>4 and col3>1.0123456789;
--#
-- source: t/type_newdecimal.test:194
select col1 from wl1612 where col1>4 and col3>=1.0123456789;
--#
-- source: t/type_newdecimal.test:197
select col1 from wl1612 where col1>4 and col3=1.012345679;
--#
-- source: t/type_newdecimal.test:200
select col1 from wl1612 where col1>4 and col3<>1.012345679;
--#
-- source: t/type_newdecimal.test:203
drop table wl1612;
--#
-- source: t/type_newdecimal.test:205
select 1/3;
--#
-- source: t/type_newdecimal.test:207
select 0.8=0.7+0.1;
--#
-- source: t/type_newdecimal.test:210
select 0.7+0.1;
--#
-- source: t/type_newdecimal.test:212
create table wl1612_1 (col1 int);
--#
-- source: t/type_newdecimal.test:213
insert into wl1612_1 values(10);
--#
-- source: t/type_newdecimal.test:215
select * from wl1612_1 where 0.8=0.7+0.1;
--#
-- source: t/type_newdecimal.test:218
select 0.07+0.07 from wl1612_1;
--#
-- source: t/type_newdecimal.test:220
select 0.07-0.07 from wl1612_1;
--#
-- source: t/type_newdecimal.test:222
select 0.07*0.07 from wl1612_1;
--#
-- source: t/type_newdecimal.test:224
select 0.07/0.07 from wl1612_1;
--#
-- source: t/type_newdecimal.test:226
drop table wl1612_1;
--#
-- source: t/type_newdecimal.test:228
create table wl1612_2 (col1 decimal(10,2), col2 numeric(10,2));
--#
-- source: t/type_newdecimal.test:229
insert into wl1612_2 values(1,1);
--#
-- source: t/type_newdecimal.test:230
insert into wl1612_2 values(+1,+1);
--#
-- source: t/type_newdecimal.test:231
insert into wl1612_2 values(+01,+01);
--#
-- source: t/type_newdecimal.test:232
insert into wl1612_2 values(+001,+001);
--#
-- source: t/type_newdecimal.test:234
select col1,count(*) from wl1612_2 group by col1;
--#
-- source: t/type_newdecimal.test:236
select col2,count(*) from wl1612_2 group by col2;
--#
-- source: t/type_newdecimal.test:238
drop table wl1612_2;
--#
-- source: t/type_newdecimal.test:240
create table wl1612_3 (col1 decimal(10,2), col2 numeric(10,2));
--#
-- source: t/type_newdecimal.test:241
insert into wl1612_3 values('1','1');
--#
-- source: t/type_newdecimal.test:242
insert into wl1612_3 values('+1','+1');
--#
-- source: t/type_newdecimal.test:244
insert into wl1612_3 values('+01','+01');
--#
-- source: t/type_newdecimal.test:245
insert into wl1612_3 values('+001','+001');
--#
-- source: t/type_newdecimal.test:247
select col1,count(*) from wl1612_3 group by col1;
--#
-- source: t/type_newdecimal.test:249
select col2,count(*) from wl1612_3 group by col2;
--#
-- source: t/type_newdecimal.test:251
drop table wl1612_3;
--#
-- source: t/type_newdecimal.test:253
select mod(234,10) ;
--#
-- source: t/type_newdecimal.test:256
select mod(234.567,10.555);
--#
-- source: t/type_newdecimal.test:259
select mod(-234.567,10.555);
--#
-- source: t/type_newdecimal.test:262
select mod(234.567,-10.555);
--#
-- source: t/type_newdecimal.test:265
select round(15.1);
--#
-- source: t/type_newdecimal.test:268
select round(15.4);
--#
-- source: t/type_newdecimal.test:271
select round(15.5);
--#
-- source: t/type_newdecimal.test:274
select round(15.6);
--#
-- source: t/type_newdecimal.test:277
select round(15.9);
--#
-- source: t/type_newdecimal.test:280
select round(-15.1);
--#
-- source: t/type_newdecimal.test:283
select round(-15.4);
--#
-- source: t/type_newdecimal.test:286
select round(-15.5);
--#
-- source: t/type_newdecimal.test:289
select round(-15.6);
--#
-- source: t/type_newdecimal.test:292
select round(-15.9);
--#
-- source: t/type_newdecimal.test:295
select round(15.1,1);
--#
-- source: t/type_newdecimal.test:298
select round(15.4,1);
--#
-- source: t/type_newdecimal.test:301
select round(15.5,1);
--#
-- source: t/type_newdecimal.test:304
select round(15.6,1);
--#
-- source: t/type_newdecimal.test:307
select round(15.9,1);
--#
-- source: t/type_newdecimal.test:310
select round(-15.1,1);
--#
-- source: t/type_newdecimal.test:313
select round(-15.4,1);
--#
-- source: t/type_newdecimal.test:316
select round(-15.5,1);
--#
-- source: t/type_newdecimal.test:319
select round(-15.6,1);
--#
-- source: t/type_newdecimal.test:322
select round(-15.9,1);
--#
-- source: t/type_newdecimal.test:325
select round(15.1,0);
--#
-- source: t/type_newdecimal.test:328
select round(15.4,0);
--#
-- source: t/type_newdecimal.test:331
select round(15.5,0);
--#
-- source: t/type_newdecimal.test:334
select round(15.6,0);
--#
-- source: t/type_newdecimal.test:337
select round(15.9,0);
--#
-- source: t/type_newdecimal.test:340
select round(-15.1,0);
--#
-- source: t/type_newdecimal.test:343
select round(-15.4,0);
--#
-- source: t/type_newdecimal.test:346
select round(-15.5,0);
--#
-- source: t/type_newdecimal.test:349
select round(-15.6,0);
--#
-- source: t/type_newdecimal.test:352
select round(-15.9,0);
--#
-- source: t/type_newdecimal.test:355
select round(15.1,-1);
--#
-- source: t/type_newdecimal.test:358
select round(15.4,-1);
--#
-- source: t/type_newdecimal.test:361
select round(15.5,-1);
--#
-- source: t/type_newdecimal.test:364
select round(15.6,-1);
--#
-- source: t/type_newdecimal.test:367
select round(15.9,-1);
--#
-- source: t/type_newdecimal.test:370
select round(-15.1,-1);
--#
-- source: t/type_newdecimal.test:373
select round(-15.4,-1);
--#
-- source: t/type_newdecimal.test:376
select round(-15.5,-1);
--#
-- source: t/type_newdecimal.test:379
select round(-15.6,-1);
--#
-- source: t/type_newdecimal.test:382
select round(-15.91,-1);
--#
-- source: t/type_newdecimal.test:385
select truncate(5678.123451,0);
--#
-- source: t/type_newdecimal.test:388
select truncate(5678.123451,1);
--#
-- source: t/type_newdecimal.test:391
select truncate(5678.123451,2);
--#
-- source: t/type_newdecimal.test:394
select truncate(5678.123451,3);
--#
-- source: t/type_newdecimal.test:397
select truncate(5678.123451,4);
--#
-- source: t/type_newdecimal.test:400
select truncate(5678.123451,5);
--#
-- source: t/type_newdecimal.test:403
select truncate(5678.123451,6);
--#
-- source: t/type_newdecimal.test:406
select truncate(5678.123451,-1);
--#
-- source: t/type_newdecimal.test:409
select truncate(5678.123451,-2);
--#
-- source: t/type_newdecimal.test:412
select truncate(5678.123451,-3);
--#
-- source: t/type_newdecimal.test:415
select truncate(5678.123451,-4);
--#
-- source: t/type_newdecimal.test:418
select truncate(-5678.123451,0);
--#
-- source: t/type_newdecimal.test:421
select truncate(-5678.123451,1);
--#
-- source: t/type_newdecimal.test:424
select truncate(-5678.123451,2);
--#
-- source: t/type_newdecimal.test:427
select truncate(-5678.123451,3);
--#
-- source: t/type_newdecimal.test:430
select truncate(-5678.123451,4);
--#
-- source: t/type_newdecimal.test:433
select truncate(-5678.123451,5);
--#
-- source: t/type_newdecimal.test:436
select truncate(-5678.123451,6);
--#
-- source: t/type_newdecimal.test:439
select truncate(-5678.123451,-1);
--#
-- source: t/type_newdecimal.test:442
select truncate(-5678.123451,-2);
--#
-- source: t/type_newdecimal.test:445
select truncate(-5678.123451,-3);
--#
-- source: t/type_newdecimal.test:448
select truncate(-5678.123451,-4);
--#
-- source: t/type_newdecimal.test:452
create table wl1612_4 (col1 int, col2 decimal(30,25), col3 numeric(30,25));
--#
-- source: t/type_newdecimal.test:454
insert into wl1612_4 values(1,0.0123456789012345678912345,0.0123456789012345678912345);
--#
-- source: t/type_newdecimal.test:456
select col2/9999999999 from wl1612_4 where col1=1;
--#
-- source: t/type_newdecimal.test:458
select col3/9999999999 from wl1612_4 where col1=1;
--#
-- source: t/type_newdecimal.test:460
select 9999999999/col2 from wl1612_4 where col1=1;
--#
-- source: t/type_newdecimal.test:462
select 9999999999/col3 from wl1612_4 where col1=1;
--#
-- source: t/type_newdecimal.test:464
select col2*9999999999 from wl1612_4 where col1=1;
--#
-- source: t/type_newdecimal.test:466
select col3*9999999999 from wl1612_4 where col1=1;
--#
-- source: t/type_newdecimal.test:468
insert into wl1612_4 values(2,55555.0123456789012345678912345,55555.0123456789012345678912345);
--#
-- source: t/type_newdecimal.test:470
select col2/9999999999 from wl1612_4 where col1=2;
--#
-- source: t/type_newdecimal.test:472
select col3/9999999999 from wl1612_4 where col1=2;
--#
-- source: t/type_newdecimal.test:474
select 9999999999/col2 from wl1612_4 where col1=2;
--#
-- source: t/type_newdecimal.test:476
select 9999999999/col3 from wl1612_4 where col1=2;
--#
-- source: t/type_newdecimal.test:478
select col2*9999999999 from wl1612_4 where col1=2;
--#
-- source: t/type_newdecimal.test:480
select col3*9999999999 from wl1612_4 where col1=2;
--#
-- source: t/type_newdecimal.test:482
drop table wl1612_4;
--#
-- source: t/type_newdecimal.test:494
select 23.4 + (-41.7), 23.4 - (41.7) = -18.3;
--#
-- source: t/type_newdecimal.test:496
select -18.3=-18.3;
--#
-- source: t/type_newdecimal.test:498
select 18.3=18.3;
--#
-- source: t/type_newdecimal.test:500
select -18.3=18.3;
--#
-- source: t/type_newdecimal.test:502
select 0.8 = 0.7 + 0.1;
--#
-- source: t/type_newdecimal.test:514
create table t1 (col1 decimal(38));
--#
-- source: t/type_newdecimal.test:516
insert into t1 values (12345678901234567890123456789012345678);
--#
-- source: t/type_newdecimal.test:542
create table t1 (col1 decimal(31,30));
--#
-- source: t/type_newdecimal.test:544
insert into t1 values (0.00000000001);
--#
-- source: t/type_newdecimal.test:561
select 7777777777777777777777777777777777777 * 10;
--#
-- source: t/type_newdecimal.test:564
select .7777777777777777777777777777777777777 *
       1000000000000000000;
--#
-- source: t/type_newdecimal.test:568
select .7777777777777777777777777777777777777 - 0.1;
--#
-- source: t/type_newdecimal.test:571
select .343434343434343434 + .343434343434343434;
--#
-- source: t/type_newdecimal.test:577
select abs(9999999999999999999999);
--#
-- source: t/type_newdecimal.test:580
select abs(-9999999999999999999999);
--#
-- source: t/type_newdecimal.test:583
select ceiling(999999999999999999);
--#
-- source: t/type_newdecimal.test:584
select ceiling(99999999999999999999);
--#
-- source: t/type_newdecimal.test:587
select ceiling(9.9999999999999999999);
--#
-- source: t/type_newdecimal.test:590
select ceiling(-9.9999999999999999999);
--#
-- source: t/type_newdecimal.test:593
select floor(999999999999999999);
--#
-- source: t/type_newdecimal.test:594
select floor(9999999999999999999999);
--#
-- source: t/type_newdecimal.test:597
select floor(9.999999999999999999999);
--#
-- source: t/type_newdecimal.test:600
select floor(-9.999999999999999999999);
--#
-- source: t/type_newdecimal.test:603
select floor(-999999999999999999999.999);
--#
-- source: t/type_newdecimal.test:604
select ceiling(999999999999999999999.999);
--#
-- source: t/type_newdecimal.test:607
select 99999999999999999999999999999999999999 mod 3;
--#
-- source: t/type_newdecimal.test:610
select round(99999999999999999.999);
--#
-- source: t/type_newdecimal.test:613
select round(-99999999999999999.999);
--#
-- source: t/type_newdecimal.test:616
select round(99999999999999999.999,3);
--#
-- source: t/type_newdecimal.test:619
select round(-99999999999999999.999,3);
--#
-- source: t/type_newdecimal.test:622
select truncate(99999999999999999999999999999999999999,31);
--#
-- source: t/type_newdecimal.test:625
select truncate(99.999999999999999999999999999999999999,31);
--#
-- source: t/type_newdecimal.test:628
select truncate(99999999999999999999999999999999999999,-31);
--#
-- source: t/type_newdecimal.test:696
create table t1 as select 0.5;
--#
-- source: t/type_newdecimal.test:715
select round(1.5),round(2.5);
--#
-- source: t/type_newdecimal.test:726
select 0.07 * 0.07;
--#
-- source: t/type_newdecimal.test:733
select 1E-500 = 0;
--#
-- source: t/type_newdecimal.test:736
select 1 / 1E-500;
--#
-- source: t/type_newdecimal.test:740
select 1 / 0;
--#
-- source: t/type_newdecimal.test:842
CREATE TABLE Sow6_2f (col1 NUMERIC(4,2));
--#
-- source: t/type_newdecimal.test:844
INSERT INTO Sow6_2f VALUES (10.55);
--#
-- source: t/type_newdecimal.test:846
INSERT INTO Sow6_2f VALUES (10.5555);
--#
-- source: t/type_newdecimal.test:848
INSERT INTO Sow6_2f VALUES (-10.55);
--#
-- source: t/type_newdecimal.test:850
INSERT INTO Sow6_2f VALUES (-10.5555);
--#
-- source: t/type_newdecimal.test:852
INSERT INTO Sow6_2f VALUES (11);
--#
-- source: t/type_newdecimal.test:855
INSERT INTO Sow6_2f VALUES (101.55);
--#
-- source: t/type_newdecimal.test:860
UPDATE Sow6_2f SET col1 = col1 * 50 WHERE col1 = 11;
--#
-- source: t/type_newdecimal.test:863
UPDATE Sow6_2f SET col1 = col1 / 0 WHERE col1 > 0;
--#
-- source: t/type_newdecimal.test:865
SELECT MOD(col1,0) FROM Sow6_2f;
--#
-- source: t/type_newdecimal.test:868
INSERT INTO Sow6_2f VALUES ('a59b');
--#
-- source: t/type_newdecimal.test:870
drop table Sow6_2f;
--#
-- source: t/type_newdecimal.test:875
select 10.3330000000000/12.34500000;
--#
-- source: t/type_newdecimal.test:882
select 0/0;
--#
-- source: t/type_newdecimal.test:887
select 9999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999 as x;
--#
-- source: t/type_newdecimal.test:888
select 9999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999 + 1 as x;
--#
-- source: t/type_newdecimal.test:892
select 0.190287977636363637 + 0.040372670 * 0 -  0;
--#
-- source: t/type_newdecimal.test:896
select -0.123 * 0;
--#
-- source: t/type_newdecimal.test:902
CREATE TABLE t1 (f1 DECIMAL (12,9), f2 DECIMAL(2,2));
--#
-- source: t/type_newdecimal.test:903
INSERT INTO t1 VALUES (10.5, 0);
--#
-- source: t/type_newdecimal.test:904
UPDATE t1 SET f1 = 4.5;
--#
-- source: t/type_newdecimal.test:907
CREATE TABLE t1 (f1 DECIMAL (64,20), f2 DECIMAL(2,2));
--#
-- source: t/type_newdecimal.test:908
INSERT INTO t1 VALUES (9999999999999999999999999999999999, 0);
--#
-- source: t/type_newdecimal.test:916
select abs(10/0);
--#
-- source: t/type_newdecimal.test:917
select abs(NULL);
--#
-- source: t/type_newdecimal.test:923
create table t1( d1 decimal(18) unsigned, d2 decimal(20) unsigned, d3 decimal (22) unsigned);
--#
-- source: t/type_newdecimal.test:925
insert into t1 values(1,-1,-1);
--#
-- source: t/type_newdecimal.test:927
create table t1 (col1 decimal(5,2), col2 numeric(5,2));
--#
-- source: t/type_newdecimal.test:929
insert into t1 values (999.999,999.999);
--#
-- source: t/type_newdecimal.test:931
insert into t1 values (-999.999,-999.999);
--#
-- source: t/type_newdecimal.test:941
create table t1 (col1 int, col2 decimal(30,25), col3 numeric(30,25));
--#
-- source: t/type_newdecimal.test:942
insert into t1 values (1,0.0123456789012345678912345,0.0123456789012345678912345);
--#
-- source: t/type_newdecimal.test:943
select col2/9999999999 from t1 where col1=1;
--#
-- source: t/type_newdecimal.test:944
select 9999999999/col2 from t1 where col1=1;
--#
-- source: t/type_newdecimal.test:945
select 77777777/7777777;
--#
-- source: t/type_newdecimal.test:953
insert into t1 values (0.00);
--#
-- source: t/type_newdecimal.test:954
select * from t1 where a > -0.00;
--#
-- source: t/type_newdecimal.test:955
select * from t1 where a = -0.00;
--#
-- source: t/type_newdecimal.test:962
create table t1 (col1 bigint default -9223372036854775808);
--#
-- source: t/type_newdecimal.test:970
select cast('1.00000001335143196001808973960578441619873046875E-10' as decimal(30,15));
--#
-- source: t/type_newdecimal.test:975
select ln(14000) c1, convert(ln(14000),decimal(5,3)) c2, cast(ln(14000) as decimal(5,3)) c3;
--#
-- source: t/type_newdecimal.test:977
select convert(ln(14000),decimal(2,3)) c1;
--#
-- source: t/type_newdecimal.test:979
select cast(ln(14000) as decimal(2,3)) c1;
--#
-- source: t/type_newdecimal.test:985
create table t1 (sl decimal(70,30));
--#
-- source: t/type_newdecimal.test:987
create table t1 (sl decimal(32,31));
--#
-- source: t/type_newdecimal.test:989
create table t1 (sl decimal(0,38));
--#
-- source: t/type_newdecimal.test:991
create table t1 (sl decimal(0,30));
--#
-- source: t/type_newdecimal.test:992
create table t1 (sl decimal(5, 5));
--#
-- source: t/type_newdecimal.test:999
create table t1 (sl decimal(65, 30));
--#
-- source: t/type_newdecimal.test:1009
create table t1 (
       f1 decimal unsigned not null default 17.49, 
       f2 decimal unsigned not null default 17.68, 
       f3 decimal unsigned not null default 99.2, 
       f4 decimal unsigned not null default 99.7, 
       f5 decimal unsigned not null default 104.49, 
       f6 decimal unsigned not null default 199.91, 
       f7 decimal unsigned not null default 999.9, 
       f8 decimal unsigned not null default 9999.99);
--#
-- source: t/type_newdecimal.test:1018
insert into t1 (f1) values (1);
--#
-- source: t/type_newdecimal.test:1028
create table t1 (
        f0 decimal (30,30) zerofill not null DEFAULT 0,
        f1 decimal (0,0) zerofill not null default 0);
--#
-- source: t/type_newdecimal_myisam.test:12
CREATE TABLE t1(f1 DECIMAL(44,24)) ENGINE=MYISAM;
--#
-- source: t/type_newdecimal_myisam.test:13
INSERT INTO t1 SET f1 = -64878E-85;
--#
-- source: t/type_ranges.test:10
CREATE TABLE t1 (
  auto int(5) unsigned NOT NULL auto_increment,
  string char(10) default "hello",
  tiny tinyint(4) DEFAULT '0' NOT NULL ,
  short smallint(6) DEFAULT '1' NOT NULL ,
  medium mediumint(8) DEFAULT '0' NOT NULL,
  long_int int(11) DEFAULT '0' NOT NULL,
  longlong bigint(13) DEFAULT '0' NOT NULL,
  real_float float(13,1) DEFAULT 0.0 NOT NULL,
  real_double double(16,4),
  utiny tinyint(3) unsigned DEFAULT '0' NOT NULL,
  ushort smallint(5) unsigned zerofill DEFAULT '00000' NOT NULL,
  umedium mediumint(8) unsigned DEFAULT '0' NOT NULL,
  ulong int(11) unsigned DEFAULT '0' NOT NULL,
  ulonglong bigint(13) unsigned DEFAULT '0' NOT NULL,
  time_stamp timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  date_field date,	
  time_field time,	
  date_time datetime,
  blob_col blob,
  tinyblob_col tinyblob,
  mediumblob_col mediumblob  not null default '',
  longblob_col longblob  not null default '',
  options enum('one','two','tree') not null ,
  flags set('one','two','tree') not null default '',
  PRIMARY KEY (auto),
  KEY (utiny),
  KEY (tiny),
  KEY (short),
  KEY any_name (medium),
  KEY (longlong),
  KEY (real_float),
  KEY (ushort),
  KEY (umedium),
  KEY (ulong),
  KEY (ulonglong,ulong),
  KEY (options,flags)
);
--#
-- source: t/type_ranges.test:53
CREATE UNIQUE INDEX test on t1 ( auto ) ;
--#
-- source: t/type_ranges.test:54
CREATE INDEX test2 on t1 ( ulonglong,ulong) ;
--#
-- source: t/type_ranges.test:55
CREATE INDEX test3 on t1 ( medium ) ;
--#
-- source: t/type_ranges.test:56
DROP INDEX test ON t1;
--#
-- source: t/type_ranges.test:58
insert into t1 values (10, 1,1,1,1,1,1,1,1,1,1,1,1,1,CURRENT_TIMESTAMP,0,0,0,1,1,1,1,'one','one');
--#
-- source: t/type_ranges.test:59
insert into t1 values (NULL,2,2,2,2,2,2,2,2,2,2,2,2,2,CURRENT_TIMESTAMP,NULL,NULL,NULL,NULL,NULL,2,2,'two','two,one');
--#
-- source: t/type_ranges.test:60
insert into t1 values (0,1/3,3,3,3,3,3,3,3,3,3,3,3,3,CURRENT_TIMESTAMP,'19970303','10:10:10','19970303101010','','','','3',3,3);
--#
-- source: t/type_ranges.test:61
insert into t1 values (0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,CURRENT_TIMESTAMP,19970807,080706,19970403090807,-1,-1,-1,'-1',-1,-1);
--#
-- source: t/type_ranges.test:62
insert into t1 values (0,-4294967295,-4294967295,-4294967295,-4294967295,-4294967295,-4294967295,-4294967295,-4294967295,-4294967295,-4294967295,-4294967295,-4294967295,-4294967295,CURRENT_TIMESTAMP,0,0,0,-4294967295,-4294967295,-4294967295,'-4294967295',0,"one,two,tree");
--#
-- source: t/type_ranges.test:63
insert into t1 values (0,4294967295,4294967295,4294967295,4294967295,4294967295,4294967295,4294967295,4294967295,4294967295,4294967295,4294967295,4294967295,4294967295,CURRENT_TIMESTAMP,0,0,0,4294967295,4294967295,4294967295,'4294967295',0,0);
--#
-- source: t/type_ranges.test:64
insert into t1 (tiny) values (1);
--#
-- source: t/type_ranges.test:66
select auto,string,tiny,short,medium,long_int,longlong,real_float,real_double,utiny,ushort,umedium,ulong,ulonglong,mod(floor(time_stamp/1000000),1000000)-mod(curdate(),1000000),date_field,time_field,date_time,blob_col,tinyblob_col,mediumblob_col,longblob_col from t1;
--#
-- source: t/type_ranges.test:92
select auto,new_field,new_blob_col,date_field from t1 ;
--#
-- source: t/type_ranges.test:97
CREATE TABLE t2 (
  auto int(5) unsigned NOT NULL auto_increment,
  string char(20),
  mediumblob_col mediumblob not null,
  new_field char(2),
  PRIMARY KEY (auto)
);
--#
-- source: t/type_ranges.test:105
INSERT INTO t2 (string,mediumblob_col,new_field) SELECT string,mediumblob_col,new_field from t1 where auto > 10;
--#
-- source: t/type_ranges.test:111
select distinct flags from t1;
--#
-- source: t/type_ranges.test:113
select flags from t1 where find_in_set("two",flags)>0;
--#
-- source: t/type_ranges.test:115
select flags from t1 where find_in_set("unknown",flags)>0;
--#
-- source: t/type_ranges.test:117
select options,flags from t1 where options="ONE" and flags="ONE";
--#
-- source: t/type_ranges.test:119
select options,flags from t1 where options="one" and flags="one";
--#
-- source: t/type_ranges.test:128
update t2 set string="changed" where auto=16;
--#
-- source: t/type_ranges.test:131
select t1.auto,t2.auto from t1,t2 where t1.auto=t2.auto and ((t1.string<>t2.string and (t1.string is not null or t2.string is not null)) or (t1.tiny<>t2.tiny and (t1.tiny is not null or t2.tiny is not null)) or (t1.short<>t2.short and (t1.short is not null or t2.short is not null)) or (t1.medium<>t2.medium and (t1.medium is not null or t2.medium is not null)) or (t1.long_int<>t2.long_int and (t1.long_int is not null or t2.long_int is not null)) or (t1.longlong<>t2.longlong and (t1.longlong is not null or t2.longlong is not null)) or (t1.real_float<>t2.real_float and (t1.real_float is not null or t2.real_float is not null)) or (t1.real_double<>t2.real_double and (t1.real_double is not null or t2.real_double is not null)) or (t1.utiny<>t2.utiny and (t1.utiny is not null or t2.utiny is not null)) or (t1.ushort<>t2.ushort and (t1.ushort is not null or t2.ushort is not null)) or (t1.umedium<>t2.umedium and (t1.umedium is not null or t2.umedium is not null)) or (t1.ulong<>t2.ulong and (t1.ulong is not null or t2.ulong is not null)) or (t1.ulonglong<>t2.ulonglong and (t1.ulonglong is not null or t2.ulonglong is not null)) or (t1.time_stamp<>t2.time_stamp and (t1.time_stamp is not null or t2.time_stamp is not null)) or (t1.date_field<>t2.date_field and (t1.date_field is not null or t2.date_field is not null)) or (t1.time_field<>t2.time_field and (t1.time_field is not null or t2.time_field is not null)) or (t1.date_time<>t2.date_time and (t1.date_time is not null or t2.date_time is not null)) or (t1.new_blob_col<>t2.new_blob_col and (t1.new_blob_col is not null or t2.new_blob_col is not null)) or (t1.tinyblob_col<>t2.tinyblob_col and (t1.tinyblob_col is not null or t2.tinyblob_col is not null)) or (t1.mediumblob_col<>t2.mediumblob_col and (t1.mediumblob_col is not null or t2.mediumblob_col is not null)) or (t1.options<>t2.options and (t1.options is not null or t2.options is not null)) or (t1.flags<>t2.flags and (t1.flags is not null or t2.flags is not null)) or (t1.new_field<>t2.new_field and (t1.new_field is not null or t2.new_field is not null)));
--#
-- source: t/type_ranges.test:132
select t1.auto,t2.auto from t1,t2 where t1.auto=t2.auto and not (t1.string<=>t2.string and t1.tiny<=>t2.tiny and t1.short<=>t2.short and t1.medium<=>t2.medium and t1.long_int<=>t2.long_int and t1.longlong<=>t2.longlong and t1.real_float<=>t2.real_float and t1.real_double<=>t2.real_double and t1.utiny<=>t2.utiny and t1.ushort<=>t2.ushort and t1.umedium<=>t2.umedium and t1.ulong<=>t2.ulong and t1.ulonglong<=>t2.ulonglong and t1.time_stamp<=>t2.time_stamp and t1.date_field<=>t2.date_field and t1.time_field<=>t2.time_field and t1.date_time<=>t2.date_time and t1.new_blob_col<=>t2.new_blob_col and t1.tinyblob_col<=>t2.tinyblob_col and t1.mediumblob_col<=>t2.mediumblob_col and t1.options<=>t2.options and t1.flags<=>t2.flags and t1.new_field<=>t2.new_field);
--#
-- source: t/type_ranges.test:138
select t1,t2,length(t3),length(t4),length(t5),length(t6),t7,t8 from t2;
--#
-- source: t/type_ranges.test:145
create table t3 select * from t1, t2;
--#
-- source: t/type_ranges.test:146
create table t3 select t1.c AS c1, t2.c AS c2,1 as "const" from t1, t2;
--#
-- source: t/type_ranges.test:150
create table t1 ( myfield INT NOT NULL, UNIQUE INDEX (myfield), unique (myfield), index(myfield));
--#
-- source: t/type_ranges.test:153
create table t1 ( id integer unsigned not null primary key );
--#
-- source: t/type_ranges.test:154
create table t2 ( id integer unsigned not null primary key );
--#
-- source: t/type_ranges.test:157
select  t1.id as id_A,  t2.id as id_B from t1 left join t2 using ( id );
--#
-- source: t/type_ranges.test:158
select  t1.id as id_A,  t2.id as id_B from t1 left join t2 on (t1.id = t2.id);
--#
-- source: t/type_ranges.test:159
create table t3 (id_A integer unsigned not null, id_B integer unsigned null  );
--#
-- source: t/type_ranges.test:160
insert into t3 select t1.id as id_A,  t2.id as id_B from t1 left join t2 using ( id );
--#
-- source: t/type_ranges.test:163
insert into t3 select t1.id as id_A,  t2.id as id_B from t1 left join t2 on (t1.id = t2.id);
--#
-- source: t/type_ranges.test:166
create table t3 select t1.id as id_A,  t2.id as id_B from t1 left join t2 using ( id );
--#
-- source: t/type_ranges.test:169
create table t3 select t1.id as id_A,  t2.id as id_B from t1 left join t2 on (t1.id = t2.id);
--#
-- source: t/type_set.test:8
create table t1 (a set (' ','a','b') not null);
--#
-- source: t/type_set.test:14
create table t1 (a set (' ','a','b ') not null default 'b ');
--#
-- source: t/type_set.test:22
create table t1 (s set ('a','A') character set latin1 collate latin1_bin);
--#
-- source: t/type_set.test:27
insert into t1 values ('a'),('a,A'),('A,a'),('A');
--#
-- source: t/type_set.test:28
select s from t1 order by s;
--#
-- source: t/type_set.test:29
select s from t1 order by concat(s);
--#
-- source: t/type_set.test:35
CREATE TABLE t1 (c set('ae','oe','ue','ss') collate latin1_german2_ci);
--#
-- source: t/type_set.test:37
INSERT INTO t1 VALUES ('ae'),('oe'),('ue'),('ss');
--#
-- source: t/type_set.test:39
INSERT INTO t1 VALUES ('ae,oe,ue,ss');
--#
-- source: t/type_set.test:40
SELECT c FROM t1 ORDER BY c;
--#
-- source: t/type_set.test:41
SELECT c FROM t1 ORDER BY concat(c);
--#
-- source: t/type_set.test:51
create table t1(f1
set('1','2','3','4','5','6','7','8','9','10','11','12','13','14','15','16','17',
'18','19','20','21','22','23','24','25','26','27','28','29','30','31','32','33',
'34','35','36','37','38','39','40','41','42','43','44','45','46','47','48','49',
'50','51','52','53','54','55','56','57','58','59','60','61','62','63','64','128'));
--#
-- source: t/type_set.test:56
create table t1(f1
set('1','2','3','4','5','6','7','8','9','10','11','12','13','14','15','16','17',
'18','19','20','21','22','23','24','25','26','27','28','29','30','31','32','33',
'34','35','36','37','38','39','40','41','42','43','44','45','46','47','48','49',
'50','51','52','53','54','55','56','57','58','59','60','61','62','63','64','1'));
--#
-- source: t/type_set.test:81
INSERT INTO t1 VALUES(9223372036854775808);
--#
-- source: t/type_set.test:90
CREATE TABLE t1 (
        set_unique_utf8 set ('a','b','c','d','e','f','g','h','i','j','k','l',
                             'm','n','o','p','q','r','s','t','u','v','w','x',
                             'y','z') CHARACTER SET utf8mb3,
        unique (set_unique_utf8)
);
--#
-- source: t/type_set.test:97
INSERT INTO t1 ( set_unique_utf8 ) VALUES ( '' );
--#
-- source: t/type_set.test:109
CREATE TABLE bar(id
set('1','2','3','4','5','6','7','8','9','10','11','12','13','14','15','16',
'17','18','19','20','21','22','23','24','25','26','27','28','29','30','31',
'32','33','34','35','36','37','38','39','40','41','42','43','44','45','46',
'47','48','49','50','51','52','53','54','55','56','57','58','59','60','61',
'62','63','64'));
--#
-- source: t/type_set.test:115
INSERT INTO bar VALUES ("100");
--#
-- source: t/type_set.test:116
SELECT * FROM bar;
--#
-- source: t/type_set.test:117
DROP TABLE bar;
--#
-- source: t/type_set.test:128
CREATE TABLE t_set (
  b set('up', 'down')
);
--#
-- source: t/type_set.test:131
INSERT IGNORE INTO t_set (b) SELECT a from t_double;
--#
-- source: t/type_set.test:132
SELECT b FROM t_set;
--#
-- source: t/type_set.test:134
DROP TABLE t_double, t_set;
--#
-- source: t/type_set_myisam.test:7
CREATE TABLE t1 (   user varchar(64) NOT NULL default '',   path varchar(255) NOT NULL default '',   privilege   set('select','RESERVED30','RESERVED29','RESERVED28','RESERVED27','RESERVED26',   'RESERVED25','RESERVED24','data.delete','RESERVED22','RESERVED21',   'RESERVED20','data.insert.none','data.insert.approve',   'data.insert.delete','data.insert.move','data.insert.propose',   'data.insert.reject','RESERVED13','RESERVED12','RESERVED11','RESERVED10',   'RESERVED09','data.update','RESERVED07','RESERVED06','RESERVED05',   'RESERVED04','metadata.delete','metadata.put','RESERVED01','RESERVED00')   NOT NULL default '',   KEY user (user)   ) ENGINE=MyISAM CHARSET=utf8mb3;
--#
-- source: t/type_temporal_fractional.test:15
SELECT CURRENT_TIME(6) RLIKE '^[0-9]{2}:[0-9]{2}:[0-9]{2}.[0-9]{6}$';
--#
-- source: t/type_temporal_fractional.test:16
SELECT CURRENT_TIMESTAMP(6) RLIKE '^[0-9]{4}-[0-9]{2}-[0-9]{2} [0-9]{2}:[0-9]{2}:[0-9]{2}.[0-9]{6}$';
--#
-- source: t/type_temporal_fractional.test:17
SELECT LEFT(CURRENT_TIME(6), 8) = CONCAT(CURRENT_TIME);
--#
-- source: t/type_temporal_fractional.test:18
SELECT LEFT(CURRENT_TIMESTAMP(6), 8) = CONCAT(CURRENT_TIMESTAMP);
